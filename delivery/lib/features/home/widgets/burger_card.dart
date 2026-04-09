import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/burger_model.dart';
import '../../product_detail/screens/product_detail_screen.dart';

class BurgerCard extends StatelessWidget {
  final BurgerModel burger;

  const BurgerCard({super.key, required this.burger});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailScreen(burger: burger),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: AppColors.cardShadow,
              blurRadius: 19,
              offset: Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Hero(
                tag: 'burger_${burger.id}',
                child: Center(
                  child: Image.asset(
                    burger.imagePath,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => Container(
                      padding: const EdgeInsets.all(10),
                      child: const Icon(
                        Icons.fastfood,
                        size: 50,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              burger.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: 14,
                height: 1.2,
                fontWeight: FontWeight.w600,
                color: AppColors.textMain,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              burger.restaurant,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary.withOpacity(0.7),
                fontSize: 11,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/star.svg',
                      width: 14,
                      height: 14,
                      placeholderBuilder: (context) =>
                          const Icon(Icons.star, size: 14, color: Colors.amber),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      burger.rating.toString(),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textMain,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    // Toggle favorite
                  },
                  child: SvgPicture.asset(
                    'assets/icons/heart_outline.svg',
                    width: 18,
                    height: 18,
                    placeholderBuilder: (context) =>
                        const Icon(Icons.favorite_border, size: 18),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
