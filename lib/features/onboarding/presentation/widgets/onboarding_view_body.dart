import 'package:material_ui/material_ui.dart';

import '../../data/models/onboarding_item_model.dart';
import 'onboarding_bottom_bar.dart';
import 'onboarding_slide_item.dart';
import 'onboarding_top_bar.dart';

class OnboardingViewBody extends StatefulWidget {
  const OnboardingViewBody({
    super.key,
    required this.items,
    this.onSkip,
    this.onGetStarted,
  });

  final List<OnboardingItemModel> items;
  final VoidCallback? onSkip;
  final VoidCallback? onGetStarted;

  @override
  State<OnboardingViewBody> createState() => _OnboardingViewBodyState();
}

class _OnboardingViewBodyState extends State<OnboardingViewBody> {
  static const double _maxContentWidth = 520;
  static const Duration _pageTransitionDuration = Duration(milliseconds: 300);

  late final PageController _pageController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    if (_currentIndex == index) return;
    setState(() {
      _currentIndex = index;
    });
  }

  void _animateToPage(int index) {
    if (!_pageController.hasClients) return;
    _pageController.animateToPage(
      index,
      duration: _pageTransitionDuration,
      curve: Curves.easeOutCubic,
    );
  }

  void _handlePrevious() {
    if (_currentIndex > 0) {
      _animateToPage(_currentIndex - 1);
    }
  }

  void _handleNext() {
    if (_currentIndex < widget.items.length - 1) {
      _animateToPage(_currentIndex + 1);
    }
  }

  void _handleSkip() {
    widget.onSkip?.call();
  }

  void _handleGetStarted() {
    widget.onGetStarted?.call();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) {
      return const SizedBox.shrink();
    }

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _maxContentWidth),
        child: Column(
          children: [
            OnboardingTopBar(
              currentIndex: _currentIndex,
              totalCount: widget.items.length,
              onSkip: _handleSkip,
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: widget.items.length,
                onPageChanged: _onPageChanged,
                itemBuilder: (context, index) =>
                    OnboardingSlideItem(item: widget.items[index]),
              ),
            ),
            OnboardingBottomBar(
              currentIndex: _currentIndex,
              totalCount: widget.items.length,
              onPrevious: _handlePrevious,
              onNext: _handleNext,
              onGetStarted: _handleGetStarted,
            ),
          ],
        ),
      ),
    );
  }
}
