import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/presentation/widgets/app_text_field.dart';

/// Search bar widget with real-time filtering and debouncing
class MenuSearchBar extends StatefulWidget {
  const MenuSearchBar({
    super.key,
    required this.onSearchChanged,
    this.hintText = 'Search menu items...',
    this.debounceDelay = const Duration(milliseconds: 300),
    this.initialValue,
  });

  final Function(String) onSearchChanged;
  final String hintText;
  final Duration debounceDelay;
  final String? initialValue;

  @override
  State<MenuSearchBar> createState() => _MenuSearchBarState();
}

class _MenuSearchBarState extends State<MenuSearchBar> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  Timer? _debounceTimer;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
    _focusNode = FocusNode();
    _hasText = widget.initialValue?.isNotEmpty ?? false;

    _controller.addListener(_onTextChanged);
    _focusNode.addListener(_onFocusChanged);
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _controller.removeListener(_onTextChanged);
    _focusNode.removeListener(_onFocusChanged);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    final hasText = _controller.text.isNotEmpty;
    if (_hasText != hasText) {
      setState(() {
        _hasText = hasText;
      });
    }

    // Cancel previous timer
    _debounceTimer?.cancel();

    // Start new timer for debounced search
    _debounceTimer = Timer(widget.debounceDelay, () {
      widget.onSearchChanged(_controller.text.trim());
    });
  }

  void _onFocusChanged() {
    setState(() {});
  }

  void _clearSearch() {
    _controller.clear();
    _focusNode.unfocus();
    widget.onSearchChanged('');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: AppSpacing.horizontalMd,
      child: Semantics(
        label: 'Search menu items',
        child: TextField(
        controller: _controller,
        focusNode: _focusNode,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: AppColors.deepBrown,
        ),
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: theme.textTheme.bodyMedium?.copyWith(
            color: AppColors.mediumGray,
          ),
          prefixIcon: Icon(
            Icons.search,
            color: _focusNode.hasFocus
                ? AppColors.primaryOrange
                : AppColors.mediumGray,
            size: 20.sp,
          ),
          suffixIcon: _hasText
              ? IconButton(
                  onPressed: _clearSearch,
                  icon: Icon(
                    Icons.clear,
                    color: AppColors.mediumGray,
                    size: 20.sp,
                  ),
                  tooltip: 'Clear search',
                  splashRadius: 20.r,
                )
              : null,
          filled: true,
          fillColor: AppColors.surfaceColor,
          border: OutlineInputBorder(
            borderRadius: AppRadius.textField,
            borderSide: BorderSide(
              color: AppColors.lightGray,
              width: 1.5,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: AppRadius.textField,
            borderSide: BorderSide(
              color: AppColors.lightGray,
              width: 1.5,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: AppRadius.textField,
            borderSide: BorderSide(
              color: AppColors.primaryOrange,
              width: 2.0,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: AppRadius.textField,
            borderSide: BorderSide(
              color: AppColors.errorRed,
              width: 1.5,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: AppRadius.textField,
            borderSide: BorderSide(
              color: AppColors.errorRed,
              width: 2.0,
            ),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.md,
          ),
          ),
          textInputAction: TextInputAction.search,
          onSubmitted: (value) {
            _debounceTimer?.cancel();
            widget.onSearchChanged(value.trim());
          },
        ),
      ),
    );
  }
}

/// Alternative search bar widget using the existing AppTextField
class MenuSearchBarAlt extends StatefulWidget {
  const MenuSearchBarAlt({
    super.key,
    required this.onSearchChanged,
    this.hintText = 'Search menu items...',
    this.debounceDelay = const Duration(milliseconds: 300),
    this.initialValue,
  });

  final Function(String) onSearchChanged;
  final String hintText;
  final Duration debounceDelay;
  final String? initialValue;

  @override
  State<MenuSearchBarAlt> createState() => _MenuSearchBarAltState();
}

class _MenuSearchBarAltState extends State<MenuSearchBarAlt> {
  late TextEditingController _controller;
  Timer? _debounceTimer;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
    _hasText = widget.initialValue?.isNotEmpty ?? false;
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _controller.removeListener(_onTextChanged);
    _controller.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    final hasText = _controller.text.isNotEmpty;
    if (_hasText != hasText) {
      setState(() {
        _hasText = hasText;
      });
    }

    // Cancel previous timer
    _debounceTimer?.cancel();

    // Start new timer for debounced search
    _debounceTimer = Timer(widget.debounceDelay, () {
      widget.onSearchChanged(_controller.text.trim());
    });
  }

  void _clearSearch() {
    _controller.clear();
    widget.onSearchChanged('');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: AppSpacing.horizontalMd,
      child: AppTextField(
        controller: _controller,
        hintText: widget.hintText,
        suffixIcon: _hasText
            ? IconButton(
                icon: const Icon(Icons.clear),
                onPressed: _clearSearch,
              )
            : null,
        onChanged: (value) {
          _debounceTimer?.cancel();
          _debounceTimer = Timer(widget.debounceDelay, () {
            widget.onSearchChanged(value.trim());
          });
        },
      ),
    );
  }
}
