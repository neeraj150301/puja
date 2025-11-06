import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:practice/presentation/providers/language_provider.dart';
import 'package:practice/utils/enum.dart';
import 'package:practice/utils/images.dart';
import '../../domain/models/pooja.dart';

class PoojaCard extends ConsumerStatefulWidget {
  final Pooja pooja;
  final VoidCallback onTap;
  const PoojaCard({super.key, required this.pooja, required this.onTap});

  @override
  ConsumerState<PoojaCard> createState() => _PoojaCardState();
}

class _PoojaCardState extends ConsumerState<PoojaCard> {
  @override
  Widget build(BuildContext context) {
    final language = ref.watch(languageProvider);
    String getText(String en, String hi) {
      return language == AppLanguage.en
          ? (en.isNotEmpty ? en : hi)
          : (hi.isNotEmpty ? hi : en);
    }

    final title = getText(widget.pooja.title.en, widget.pooja.title.hi);
    final color = Theme.of(context).colorScheme.primary;
    return InkWell(
      onTap: widget.onTap,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [color.withOpacity(0.12), color.withOpacity(0.04)],
              ),
            ),
            padding: const EdgeInsets.all(16),

            child: Row(
              children: [
                // Container(
                //   width: 56,
                //   height: 56,
                //   decoration: BoxDecoration(
                //     color: color.withOpacity(0.02),
                //     borderRadius: BorderRadius.circular(14),
                //   ),
                //   child: Image.asset(Images.ganeshPuja),
                // ),
                // const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        getText(
                          'Samagri • Steps • Mantras',
                          'सामग्री • स्टेप्स • मंत्रास',
                        ),
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(color: Colors.black54),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                // Icon(Icons.arrow_forward_ios_rounded,
                //     size: 18, color: Colors.black54),
              ],
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            top: 0,
            child: Opacity(
              opacity: 0.70,
              child: Image.asset(widget.pooja.image, fit: BoxFit.contain),
            ),
          ),
        ],
      ),
    );
  }
}
