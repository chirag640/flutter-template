import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import '../utils/platform_utils.dart';
import '../theme/app_colors.dart';

/// Platform-adaptive button that follows iOS and Android design guidelines
class AdaptiveButton extends StatelessWidget {
  const AdaptiveButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.style,
    this.isDestructive = false,
    this.isLoading = false,
    this.loadingText,
    this.type = AdaptiveButtonType.filled,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final ButtonStyle? style;
  final bool isDestructive;
  final bool isLoading;
  final String? loadingText;
  final AdaptiveButtonType type;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return _buildLoadingButton(context);
    }

    if (PlatformUtils.isIOS) {
      return _buildCupertinoButton(context);
    }
    
    return _buildMaterialButton(context);
  }

  Widget _buildLoadingButton(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: onPressed == null 
            ? (isDark ? Colors.grey[800] : Colors.grey[300])
            : (isDestructive ? AppColors.error : AppColors.primary),
        borderRadius: BorderRadius.circular(PlatformUtils.isIOS ? 8 : 12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 16,
            height: 16,
            child: PlatformUtils.isIOS
                ? CupertinoActivityIndicator(
                    color: AppColors.white,
                    radius: 8,
                  )
                : CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
                  ),
          ),
          if (loadingText != null) ...[
            const SizedBox(width: 8),
            Text(
              loadingText!,
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCupertinoButton(BuildContext context) {
    final primaryColor = isDestructive ? CupertinoColors.destructiveRed : CupertinoColors.activeBlue;
    
    switch (type) {
      case AdaptiveButtonType.filled:
        return CupertinoButton.filled(
          onPressed: onPressed,
          disabledColor: CupertinoColors.quaternarySystemFill,
          borderRadius: BorderRadius.circular(8),
          child: child,
        );
      case AdaptiveButtonType.text:
        return CupertinoButton(
          onPressed: onPressed,
          color: primaryColor,
          child: child,
        );
      case AdaptiveButtonType.outlined:
        return Container(
          decoration: BoxDecoration(
            border: Border.all(color: primaryColor),
            borderRadius: BorderRadius.circular(8),
          ),
          child: CupertinoButton(
            onPressed: onPressed,
            child: DefaultTextStyle(
              style: TextStyle(color: primaryColor),
              child: child,
            ),
          ),
        );
    }
  }

  Widget _buildMaterialButton(BuildContext context) {
    final primaryColor = isDestructive ? AppColors.error : AppColors.primary;
    
    switch (type) {
      case AdaptiveButtonType.filled:
        return ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            foregroundColor: AppColors.white,
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ).merge(style),
          child: child,
        );
      case AdaptiveButtonType.text:
        return TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            foregroundColor: primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          ).merge(style),
          child: child,
        );
      case AdaptiveButtonType.outlined:
        return OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: primaryColor,
            side: BorderSide(color: primaryColor),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ).merge(style),
          child: child,
        );
    }
  }
}

/// Adaptive text button (alias for AdaptiveButton with text type)
class AdaptiveTextButton extends StatelessWidget {
  const AdaptiveTextButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.style,
    this.isDestructive = false,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final ButtonStyle? style;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    return AdaptiveButton(
      onPressed: onPressed,
      type: AdaptiveButtonType.text,
      isDestructive: isDestructive,
      style: style,
      child: child,
    );
  }
}

/// Button type enumeration
enum AdaptiveButtonType {
  filled,
  text,
  outlined,
}

/// Platform-adaptive text field
class AdaptiveTextField extends StatelessWidget {
  const AdaptiveTextField({
    super.key,
    this.controller,
    this.placeholder,
    this.label,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
    this.validator,
    this.enabled = true,
    this.maxLines = 1,
    this.prefixIcon,
    this.suffixIcon,
    this.autofocus = false,
    this.focusNode,
  });

  final TextEditingController? controller;
  final String? placeholder;
  final String? label;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final String? Function(String?)? validator;
  final bool enabled;
  final int? maxLines;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool autofocus;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    if (PlatformUtils.isIOS) {
      return _buildCupertinoTextField(context);
    }
    
    return _buildMaterialTextField(context);
  }

  Widget _buildCupertinoTextField(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: CupertinoColors.label.resolveFrom(context),
            ),
          ),
          const SizedBox(height: 8),
        ],
        CupertinoTextField(
          controller: controller,
          placeholder: placeholder,
          obscureText: obscureText,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          onChanged: onChanged,
          onSubmitted: onSubmitted,
          enabled: enabled,
          maxLines: maxLines,
          autofocus: autofocus,
          focusNode: focusNode,
          prefix: prefixIcon != null 
              ? Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: prefixIcon,
                )
              : null,
          suffix: suffixIcon != null
              ? Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: suffixIcon,
                )
              : null,
          decoration: BoxDecoration(
            color: CupertinoColors.tertiarySystemBackground.resolveFrom(context),
            border: Border.all(
              color: CupertinoColors.separator.resolveFrom(context),
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ],
    );
  }

  Widget _buildMaterialTextField(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      onChanged: onChanged,
      onFieldSubmitted: onSubmitted,
      validator: validator,
      enabled: enabled,
      maxLines: maxLines,
      autofocus: autofocus,
      focusNode: focusNode,
      decoration: InputDecoration(
        labelText: label,
        hintText: placeholder,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: Theme.of(context).colorScheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.outline,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.outline,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.primary,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.error,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }
}

/// Platform-adaptive loading indicator
class AdaptiveLoadingIndicator extends StatelessWidget {
  const AdaptiveLoadingIndicator({
    super.key,
    this.color,
    this.size,
  });

  final Color? color;
  final double? size;

  @override
  Widget build(BuildContext context) {
    if (PlatformUtils.isIOS) {
      return CupertinoActivityIndicator(
        color: color ?? CupertinoColors.activeBlue.resolveFrom(context),
        radius: size != null ? size! / 2 : 10,
      );
    }

    return SizedBox(
      width: size ?? 20,
      height: size ?? 20,
      child: CircularProgressIndicator(
        valueColor: color != null 
          ? AlwaysStoppedAnimation<Color>(color!)
          : AlwaysStoppedAnimation<Color>(Theme.of(context).colorScheme.primary),
        strokeWidth: 2,
      ),
    );
  }
}

/// Platform-adaptive switch
class AdaptiveSwitch extends StatelessWidget {
  const AdaptiveSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.activeColor,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final Color? activeColor;

  @override
  Widget build(BuildContext context) {
    if (PlatformUtils.isIOS) {
      return CupertinoSwitch(
        value: value,
        onChanged: onChanged,
        activeColor: activeColor ?? CupertinoColors.activeGreen,
      );
    }

    return Switch(
      value: value,
      onChanged: onChanged,
      activeColor: activeColor ?? Theme.of(context).colorScheme.primary,
    );
  }
}

/// Platform-adaptive slider
class AdaptiveSlider extends StatelessWidget {
  const AdaptiveSlider({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 0.0,
    this.max = 1.0,
    this.divisions,
    this.activeColor,
  });

  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;
  final int? divisions;
  final Color? activeColor;

  @override
  Widget build(BuildContext context) {
    if (PlatformUtils.isIOS) {
      return CupertinoSlider(
        value: value,
        onChanged: onChanged,
        min: min,
        max: max,
        divisions: divisions,
        activeColor: activeColor ?? CupertinoColors.activeBlue,
      );
    }

    return Slider(
      value: value,
      onChanged: onChanged,
      min: min,
      max: max,
      divisions: divisions,
      activeColor: activeColor ?? Theme.of(context).colorScheme.primary,
    );
  }
}

/// Platform-adaptive app bar
class AdaptiveAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AdaptiveAppBar({
    super.key,
    this.title,
    this.leading,
    this.actions,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation,
    this.centerTitle,
    this.automaticallyImplyLeading = true,
  });

  final Widget? title;
  final Widget? leading;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? elevation;
  final bool? centerTitle;
  final bool automaticallyImplyLeading;

  @override
  Widget build(BuildContext context) {
    if (PlatformUtils.isIOS) {
      return CupertinoNavigationBar(
        middle: title,
        leading: leading,
        trailing: actions != null && actions!.isNotEmpty
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: actions!,
              )
            : null,
        backgroundColor: backgroundColor,
        automaticallyImplyLeading: automaticallyImplyLeading,
      );
    }

    return AppBar(
      title: title,
      leading: leading,
      actions: actions,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      elevation: elevation,
      centerTitle: centerTitle ?? true,
      automaticallyImplyLeading: automaticallyImplyLeading,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

/// Platform-adaptive scaffold
class AdaptiveScaffold extends StatelessWidget {
  const AdaptiveScaffold({
    super.key,
    this.appBar,
    required this.body,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.drawer,
    this.endDrawer,
    this.backgroundColor,
    this.resizeToAvoidBottomInset,
    this.extendBody = false,
    this.extendBodyBehindAppBar = false,
  });

  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final Widget? drawer;
  final Widget? endDrawer;
  final Color? backgroundColor;
  final bool? resizeToAvoidBottomInset;
  final bool extendBody;
  final bool extendBodyBehindAppBar;

  @override
  Widget build(BuildContext context) {
    if (PlatformUtils.isIOS) {
      return CupertinoPageScaffold(
        navigationBar: appBar is CupertinoNavigationBar ? appBar as CupertinoNavigationBar? : null,
        backgroundColor: backgroundColor ?? CupertinoColors.systemBackground.resolveFrom(context),
        resizeToAvoidBottomInset: resizeToAvoidBottomInset ?? true,
        child: SafeArea(
          child: body,
        ),
      );
    }

    return Scaffold(
      appBar: appBar,
      body: body,
      bottomNavigationBar: bottomNavigationBar,
      floatingActionButton: floatingActionButton,
      drawer: drawer,
      endDrawer: endDrawer,
      backgroundColor: backgroundColor,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      extendBody: extendBody,
      extendBodyBehindAppBar: extendBodyBehindAppBar,
    );
  }
}

/// Platform-adaptive bottom navigation bar
class AdaptiveBottomNavigationBar extends StatelessWidget {
  const AdaptiveBottomNavigationBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.backgroundColor,
    this.selectedItemColor,
    this.unselectedItemColor,
    this.type,
  });

  final List<BottomNavigationBarItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final Color? backgroundColor;
  final Color? selectedItemColor;
  final Color? unselectedItemColor;
  final BottomNavigationBarType? type;

  @override
  Widget build(BuildContext context) {
    if (PlatformUtils.isIOS) {
      return CupertinoTabBar(
        items: items.map((item) => BottomNavigationBarItem(
          icon: item.icon,
          label: item.label,
          activeIcon: item.activeIcon,
        )).toList(),
        currentIndex: currentIndex,
        onTap: onTap,
        backgroundColor: backgroundColor ?? CupertinoColors.systemBackground.resolveFrom(context),
        activeColor: selectedItemColor ?? CupertinoColors.activeBlue,
        inactiveColor: unselectedItemColor ?? CupertinoColors.inactiveGray,
      );
    }

    return BottomNavigationBar(
      items: items,
      currentIndex: currentIndex,
      onTap: onTap,
      backgroundColor: backgroundColor,
      selectedItemColor: selectedItemColor,
      unselectedItemColor: unselectedItemColor,
      type: type ?? BottomNavigationBarType.fixed,
    );
  }
}

/// Platform-adaptive card
class AdaptiveCard extends StatelessWidget {
  const AdaptiveCard({
    super.key,
    required this.child,
    this.elevation,
    this.shadowColor,
    this.backgroundColor,
    this.margin,
    this.padding,
    this.borderRadius,
    this.border,
  });

  final Widget child;
  final double? elevation;
  final Color? shadowColor;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final BoxBorder? border;

  @override
  Widget build(BuildContext context) {
    final defaultBorderRadius = BorderRadius.circular(PlatformUtils.isIOS ? 12 : 16);
    final defaultPadding = const EdgeInsets.all(16);

    if (PlatformUtils.isIOS) {
      return Container(
        margin: margin,
        padding: padding ?? defaultPadding,
        decoration: BoxDecoration(
          color: backgroundColor ?? CupertinoColors.secondarySystemBackground.resolveFrom(context),
          borderRadius: borderRadius ?? defaultBorderRadius,
          border: border,
          boxShadow: elevation != null ? [
            BoxShadow(
              color: (shadowColor ?? CupertinoColors.systemGrey).withOpacity(0.1),
              blurRadius: elevation!,
              offset: Offset(0, elevation! / 2),
            ),
          ] : null,
        ),
        child: child,
      );
    }

    return Card(
      elevation: elevation ?? 2,
      shadowColor: shadowColor,
      color: backgroundColor,
      margin: margin,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius ?? defaultBorderRadius,
        side: border is Border ? (border as Border).top : BorderSide.none,
      ),
      child: Padding(
        padding: padding ?? defaultPadding,
        child: child,
      ),
    );
  }
}

/// Platform-adaptive list tile
class AdaptiveListTile extends StatelessWidget {
  const AdaptiveListTile({
    super.key,
    this.leading,
    this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.enabled = true,
    this.selected = false,
    this.backgroundColor,
    this.padding,
  });

  final Widget? leading;
  final Widget? title;
  final Widget? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool enabled;
  final bool selected;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    if (PlatformUtils.isIOS) {
      return Container(
        color: backgroundColor,
        padding: padding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: GestureDetector(
          onTap: enabled ? onTap : null,
          child: Row(
            children: [
              if (leading != null) ...[
                leading!,
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (title != null) 
                      DefaultTextStyle(
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: CupertinoColors.label.resolveFrom(context),
                        ),
                        child: title!,
                      ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      DefaultTextStyle(
                        style: TextStyle(
                          fontSize: 14,
                          color: CupertinoColors.secondaryLabel.resolveFrom(context),
                        ),
                        child: subtitle!,
                      ),
                    ],
                  ],
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: 12),
                trailing!,
              ],
            ],
          ),
        ),
      );
    }

    return ListTile(
      leading: leading,
      title: title,
      subtitle: subtitle,
      trailing: trailing,
      onTap: enabled ? onTap : null,
      enabled: enabled,
      selected: selected,
      tileColor: backgroundColor,
      contentPadding: padding,
    );
  }
}

/// Platform-adaptive checkbox
class AdaptiveCheckbox extends StatelessWidget {
  const AdaptiveCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.activeColor,
    this.checkColor,
    this.tristate = false,
  });

  final bool? value;
  final ValueChanged<bool?>? onChanged;
  final Color? activeColor;
  final Color? checkColor;
  final bool tristate;

  @override
  Widget build(BuildContext context) {
    if (PlatformUtils.isIOS) {
      return GestureDetector(
        onTap: onChanged != null ? () => onChanged!(!(value ?? false)) : null,
        child: Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: (value ?? false) 
                ? (activeColor ?? CupertinoColors.activeBlue)
                : CupertinoColors.systemBackground.resolveFrom(context),
            border: Border.all(
              color: (value ?? false)
                  ? (activeColor ?? CupertinoColors.activeBlue)
                  : CupertinoColors.separator.resolveFrom(context),
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(4),
          ),
          child: (value ?? false)
              ? Icon(
                  CupertinoIcons.checkmark,
                  size: 14,
                  color: checkColor ?? CupertinoColors.white,
                )
              : null,
        ),
      );
    }

    return Checkbox(
      value: value,
      onChanged: onChanged,
      activeColor: activeColor,
      checkColor: checkColor,
      tristate: tristate,
    );
  }
}

/// Platform-adaptive segmented control
class AdaptiveSegmentedControl<T extends Object> extends StatelessWidget {
  const AdaptiveSegmentedControl({
    super.key,
    required this.children,
    required this.groupValue,
    required this.onValueChanged,
    this.selectedColor,
    this.unselectedColor,
    this.borderColor,
    this.pressedColor,
    this.padding,
  });

  final Map<T, Widget> children;
  final T? groupValue;
  final ValueChanged<T?> onValueChanged;
  final Color? selectedColor;
  final Color? unselectedColor;
  final Color? borderColor;
  final Color? pressedColor;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    if (PlatformUtils.isIOS) {
      return CupertinoSegmentedControl<T>(
        children: children,
        groupValue: groupValue,
        onValueChanged: onValueChanged,
        selectedColor: selectedColor ?? CupertinoColors.activeBlue,
        unselectedColor: unselectedColor,
        borderColor: borderColor ?? CupertinoColors.separator.resolveFrom(context),
        pressedColor: pressedColor,
        padding: padding,
      );
    }

    // Material Design implementation using SegmentedButton
    return SegmentedButton<T>(
      segments: children.entries.map((entry) =>
        ButtonSegment<T>(
          value: entry.key,
          label: entry.value,
        ),
      ).toList(),
      selected: groupValue != null ? {groupValue!} : <T>{},
      onSelectionChanged: (Set<T> selection) {
        if (selection.isNotEmpty) {
          onValueChanged(selection.first);
        }
      },
      style: SegmentedButton.styleFrom(
        foregroundColor: unselectedColor,
        selectedForegroundColor: selectedColor,
        side: borderColor != null ? BorderSide(color: borderColor!) : null,
      ),
    );
  }
}

/// Platform-adaptive progress indicator
class AdaptiveProgressIndicator extends StatelessWidget {
  const AdaptiveProgressIndicator({
    super.key,
    this.value,
    this.backgroundColor,
    this.valueColor,
    this.strokeWidth,
    this.semanticsLabel,
    this.semanticsValue,
  });

  final double? value;
  final Color? backgroundColor;
  final Color? valueColor;
  final double? strokeWidth;
  final String? semanticsLabel;
  final String? semanticsValue;

  @override
  Widget build(BuildContext context) {
    if (PlatformUtils.isIOS) {
      if (value == null) {
        return CupertinoActivityIndicator(
          color: valueColor ?? CupertinoColors.activeBlue,
          radius: (strokeWidth ?? 4) * 2,
        );
      }
      
      // Linear progress for iOS
      return Container(
        height: strokeWidth ?? 4,
        decoration: BoxDecoration(
          color: backgroundColor ?? CupertinoColors.quaternarySystemFill.resolveFrom(context),
          borderRadius: BorderRadius.circular((strokeWidth ?? 4) / 2),
        ),
        child: FractionallySizedBox(
          alignment: Alignment.centerLeft,
          widthFactor: value,
          child: Container(
            decoration: BoxDecoration(
              color: valueColor ?? CupertinoColors.activeBlue,
              borderRadius: BorderRadius.circular((strokeWidth ?? 4) / 2),
            ),
          ),
        ),
      );
    }

    if (value == null) {
      return CircularProgressIndicator(
        backgroundColor: backgroundColor,
        valueColor: valueColor != null ? AlwaysStoppedAnimation<Color>(valueColor!) : null,
        strokeWidth: strokeWidth ?? 4.0,
        semanticsLabel: semanticsLabel,
        semanticsValue: semanticsValue,
      );
    }

    return LinearProgressIndicator(
      value: value,
      backgroundColor: backgroundColor,
      valueColor: valueColor != null ? AlwaysStoppedAnimation<Color>(valueColor!) : null,
      semanticsLabel: semanticsLabel,
      semanticsValue: semanticsValue,
    );
  }
}

/// Platform-adaptive dialog
class AdaptiveDialog extends StatelessWidget {
  const AdaptiveDialog({
    super.key,
    this.title,
    this.content,
    this.actions = const [],
  });

  final Widget? title;
  final Widget? content;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    if (PlatformUtils.isIOS) {
      return CupertinoAlertDialog(
        title: title,
        content: content,
        actions: actions,
      );
    }

    return AlertDialog(
      title: title,
      content: content,
      actions: actions,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }

  /// Show adaptive dialog
  static Future<T?> show<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    bool barrierDismissible = true,
  }) {
    if (PlatformUtils.isIOS) {
      return showCupertinoDialog<T>(
        context: context,
        builder: builder,
        barrierDismissible: barrierDismissible,
      );
    }

    return showDialog<T>(
      context: context,
      builder: builder,
      barrierDismissible: barrierDismissible,
    );
  }
}

/// Adaptive modal bottom sheet
class AdaptiveModal {
  AdaptiveModal._();

  static Future<T?> showModalBottomSheet<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    bool isScrollControlled = false,
    Color? backgroundColor,
    ShapeBorder? shape,
  }) {
    if (PlatformUtils.isIOS) {
      return showCupertinoModalPopup<T>(
        context: context,
        builder: (context) => Material(
          color: Colors.transparent,
          child: Container(
            color: backgroundColor ?? CupertinoColors.systemBackground.resolveFrom(context),
            child: builder(context),
          ),
        ),
      );
    }

    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: isScrollControlled,
      backgroundColor: backgroundColor,
      shape: shape,
      builder: builder,
    );
  }

  static Future<T?> showActionSheet<T>({
    required BuildContext context,
    required Widget title,
    Widget? message,
    required List<Widget> actions,
  }) {
    if (PlatformUtils.isIOS) {
      return showCupertinoModalPopup<T>(
        context: context,
        builder: (context) => CupertinoActionSheet(
          title: title,
          message: message,
          actions: actions,
        ),
      );
    }

    // Material equivalent using bottom sheet
    return showModalBottomSheet<T>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(padding: const EdgeInsets.all(16), child: title),
            if (message != null) Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: message),
            ...actions,
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
