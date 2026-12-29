import 'package:material_ui/material_ui.dart';

import '../core/icons.dart';
import '../core/motion.dart';
import '../core/signs.dart';
import '../core/state.dart';
import '../core/text.dart';
import '../core/theme.dart';
import 'grow.dart';
import 'surfaces.dart';

/// One of several answers that need a line of explanation. The chosen one is
/// white with a border and the words "In use".
class ChoiceCard extends StatelessWidget {
  const ChoiceCard({
    required this.title,
    required this.note,
    required this.chosen,
    required this.onTap,
    super.key,
    this.leading,
    this.tags = const [],
    this.trailing,
  });

  final String title;
  final String note;
  final bool chosen;

  /// Null for a card that only tells what is in use.
  final VoidCallback? onTap;
  final Widget? leading;

  /// Small words behind the title.
  final List<String> tags;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Semantics(
      button: onTap != null,
      selected: chosen,
      child: Pressable(
        color: chosen ? Hue.white : Hue.bone,
        shape: RoundedRectangleBorder(
          borderRadius: Radii.card,
          side: BorderSide(color: chosen ? Hue.carbon : Hue.bone),
        ),
        scale: 0.985,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(Gap.x18),
          child: Row(
            spacing: Gap.x13,
            children: [
              if (!context.largeText) ?leading,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: Gap.x4,
                  children: [
                    // The tag may need a line of its own.
                    Grow(
                      duration: Motion.quick,
                      alignment: AlignmentDirectional.topStart.resolve(
                        Directionality.of(context),
                      ),
                      child: Wrap(
                        spacing: Gap.x9,
                        runSpacing: Gap.x4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(title, style: context.text.titleMedium),
                          if (chosen || tags.isEmpty)
                            AnimatedSwitcher(
                              duration: Motion.of(context, Motion.quick),
                              child: chosen
                                  ? Tag(context.l.inUse, color: Hue.bone)
                                  : const SizedBox.shrink(),
                            ),
                          for (final t in tags)
                            Tag(t, color: chosen ? Hue.bone : Hue.white),
                        ],
                      ),
                    ),
                    Text(note, style: context.text.bodySmall),
                  ],
                ),
              ),
              ?trailing,
            ],
          ),
        ),
      ),
    ),
  );
}

/// A sign on a white circle: the logo of a provider, or the phone.
class VendorLogo extends StatelessWidget {
  const VendorLogo(this.icon, {super.key, this.checked = false});

  VendorLogo.of(AiVendor? v, {super.key, this.checked = false})
    : icon = v == null ? AppIcons.phone : vendorSign(v);

  final IconData icon;

  /// A small check on the edge, for one that is in use.
  final bool checked;

  @override
  Widget build(BuildContext context) => Stack(
    clipBehavior: Clip.none,
    children: [
      Container(
        width: Gap.x42,
        height: Gap.x42,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Hue.white,
          border: Border.fromBorderSide(hairline),
        ),
        child: Icon(icon),
      ),
      PositionedDirectional(
        end: -Gap.x4,
        bottom: -Gap.x4,
        child: AnimatedScale(
          scale: checked ? 1 : 0,
          duration: Motion.of(context, Motion.quick),
          child: Container(
            width: Gap.x18,
            height: Gap.x18,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Hue.carbon,
            ),
            child: const Icon(AppIcons.check, size: 12, color: Hue.white),
          ),
        ),
      ),
    ],
  );
}
