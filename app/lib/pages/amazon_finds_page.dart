import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/amazon_finds.dart';
import '../theme/app_theme.dart';
import '../widgets/amazon_find_card.dart';

class AmazonFindsPage extends StatelessWidget {
  const AmazonFindsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final columns = width >= 1200
        ? 4
        : width >= 850
        ? 3
        : width >= 560
        ? 2
        : 1;
    final horizontalPadding = width >= 900 ? 48.0 : 16.0;

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            32,
            horizontalPadding,
            20,
          ),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'The Edit',
                  style: GoogleFonts.greatVibes(
                    color: AppColors.gold,
                    fontSize: 28,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Amazon Finds',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: width >= 700 ? 38 : 32,
                    fontWeight: FontWeight.w600,
                    color: AppColors.tealDark,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'A considered mix of home accents, thoughtful gifts, and everyday favorites.',
                  style: TextStyle(color: AppColors.muted, height: 1.5),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            0,
            horizontalPadding,
            24,
          ),
          sliver: SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              mainAxisSpacing: 18,
              crossAxisSpacing: 18,
              mainAxisExtent: 416,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) => AmazonFindCard(find: amazonFinds[index]),
              childCount: amazonFinds.length,
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            0,
            horizontalPadding,
            32,
          ),
          sliver: const SliverToBoxAdapter(
            child: Text(
              'As an Amazon Associate, Decoriyans earns from qualifying purchases.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11, color: AppColors.muted),
            ),
          ),
        ),
      ],
    );
  }
}
