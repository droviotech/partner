import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// 全屏图片画廊：支持左右切换、双指缩放、拖动与双击放大。
class AppPhotoGalleryPage extends StatefulWidget {
  const AppPhotoGalleryPage({
    super.key,
    required this.photos,
    this.initialIndex = 0,
    this.isLocalFile = false,
  });

  final List<String> photos;
  final int initialIndex;

  /// 为真时 photos 是本地文件路径（报修表单拍照预览），否则按网络地址加载
  final bool isLocalFile;

  @override
  State<AppPhotoGalleryPage> createState() => _AppPhotoGalleryPageState();
}

class _AppPhotoGalleryPageState extends State<AppPhotoGalleryPage> {
  late final PageController _pageController;
  late final List<TransformationController> _transformControllers;
  late final List<bool> _zoomed;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    assert(widget.photos.isNotEmpty);
    assert(
      widget.initialIndex >= 0 && widget.initialIndex < widget.photos.length,
    );
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
    _transformControllers = List.generate(widget.photos.length, (index) {
      final controller = TransformationController();
      controller.addListener(() => _syncZoom(index));
      return controller;
    });
    _zoomed = List.generate(widget.photos.length, (_) => false);
  }

  void _syncZoom(int index) {
    final zoomed =
        _transformControllers[index].value.getMaxScaleOnAxis() > 1.01;
    if (!mounted || _zoomed[index] == zoomed) {
      return;
    }
    setState(() => _zoomed[index] = zoomed);
  }

  void _onPageChanged(int index) {
    _transformControllers[_currentIndex].value = Matrix4.identity();
    setState(() => _currentIndex = index);
  }

  void _toggleZoom(int index, Offset position) {
    final controller = _transformControllers[index];
    if (controller.value.getMaxScaleOnAxis() > 1.01) {
      controller.value = Matrix4.identity();
      return;
    }

    const scale = 2.5;
    controller.value = Matrix4.identity()
      ..translateByDouble(
        -position.dx * (scale - 1),
        -position.dy * (scale - 1),
        0,
        1,
      )
      ..scaleByDouble(scale, scale, 1, 1);
  }

  @override
  void dispose() {
    _pageController.dispose();
    for (final controller in _transformControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final closeTooltip = MaterialLocalizations.of(context).closeButtonTooltip;
    return Scaffold(
      key: const ValueKey('photo-gallery-page'),
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        automaticallyImplyLeading: false,
        leading: IconButton(
          key: const ValueKey('photo-gallery-close'),
          tooltip: closeTooltip,
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.close),
        ),
        title: Text(
          '${_currentIndex + 1} / ${widget.photos.length}',
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: PageView.builder(
        key: const ValueKey('photo-gallery-pages'),
        controller: _pageController,
        physics: _zoomed[_currentIndex]
            ? const NeverScrollableScrollPhysics()
            : const PageScrollPhysics(),
        onPageChanged: _onPageChanged,
        itemCount: widget.photos.length,
        itemBuilder: (context, index) {
          return _buildPhoto(context, index);
        },
      ),
    );
  }

  Widget _buildPhoto(BuildContext context, int index) {
    Offset doubleTapPosition = Offset.zero;
    return GestureDetector(
      onDoubleTapDown: (details) => doubleTapPosition = details.localPosition,
      onDoubleTap: () => _toggleZoom(index, doubleTapPosition),
      child: InteractiveViewer(
        key: ValueKey('photo-gallery-image-$index'),
        transformationController: _transformControllers[index],
        minScale: 1,
        maxScale: 4,
        panEnabled: _zoomed[index],
        boundaryMargin: const EdgeInsets.all(48),
        child: Center(
          child: widget.isLocalFile
              ? Image.file(
                  File(widget.photos[index]),
                  fit: BoxFit.contain,
                  width: double.infinity,
                  height: double.infinity,
                  errorBuilder: (_, _, _) => const Icon(
                    Icons.broken_image_outlined,
                    color: Colors.white54,
                    size: 56,
                  ),
                )
              : Image.network(
                  widget.photos[index],
                  fit: BoxFit.contain,
                  width: double.infinity,
                  height: double.infinity,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) {
                      return child;
                    }
                    final total = progress.expectedTotalBytes;
                    return Center(
                      child: CircularProgressIndicator(
                        value: total == null
                            ? null
                            : progress.cumulativeBytesLoaded / total,
                        color: Colors.white,
                      ),
                    );
                  },
                  errorBuilder: (_, _, _) => const Icon(
                    Icons.broken_image_outlined,
                    color: Colors.white54,
                    size: 56,
                  ),
                ),
        ),
      ),
    );
  }
}
