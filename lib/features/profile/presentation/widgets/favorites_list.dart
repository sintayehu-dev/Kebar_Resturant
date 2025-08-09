// import 'package:flutter/material.dart';
// import 'package:hugeicons/hugeicons.dart';
// import '../../../../core/presentation/widgets/app_button.dart';

// import '../../../../core/constants/app_spacing.dart';
// import '../../../../core/constants/app_radius.dart';
// import '../../domain/entities/favorite_item.dart';

// class FavoritesList extends StatelessWidget {
//   const FavoritesList({
//     super.key,
//     required this.favorites,
//     required this.onRemoveFromFavorites,
//     required this.onQuickReorder,
//     required this.onExploreMenu,
//   });

//   final List<FavoriteItem> favorites;
//   final Function(String itemId) onRemoveFromFavorites;
//   final Function(FavoriteItem item) onQuickReorder;
//   final VoidCallback onExploreMenu;

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: EdgeInsets.all(AppSpacing.md),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(AppRadius.md),
//       ),
//       child: Padding(
//         padding: EdgeInsets.all(AppSpacing.lg),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Icon(
//                   HugeIcons.strokeRoundedFavourite,
//                   color: Theme.of(context).colorScheme.primary,
//                   size: 24,
//                 ),
//                 SizedBox(width: AppSpacing.sm),
//                 Text(
//                   'Favorite Dishes',
//                   style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                         fontWeight: FontWeight.bold,
//                         color: Theme.of(context).colorScheme.primary,
//                       ),
//                 ),
//               ],
//             ),
//             SizedBox(height: AppSpacing.lg),
//             if (favorites.isEmpty)
//               _buildEmptyState(context)
//             else
//               _buildFavoritesGrid(context),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildEmptyState(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.all(AppSpacing.xl),
//       child: Column(
//         children: [
//           Container(
//             width: 80,
//             height: 80,
//             decoration: BoxDecoration(
//               color:
//                   Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
//               shape: BoxShape.circle,
//             ),
//             child: Icon(
//               HugeIcons.strokeRoundedFavourite,
//               size: 40,
//               color:
//                   Theme.of(context).colorScheme.primary.withValues(alpha: 0.5),
//             ),
//           ),
//           SizedBox(height: AppSpacing.lg),
//           Text(
//             'No Favorites Yet',
//             style: Theme.of(context).textTheme.titleLarge?.copyWith(
//                   fontWeight: FontWeight.w600,
//                   color: Theme.of(context).colorScheme.onSurface,
//                 ),
//           ),
//           SizedBox(height: AppSpacing.sm),
//           Text(
//             'Start exploring our delicious menu and add your favorite dishes here for quick reordering!',
//             textAlign: TextAlign.center,
//             style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                   color: Theme.of(context).colorScheme.onSurfaceVariant,
//                 ),
//           ),
//           SizedBox(height: AppSpacing.xl),
//           AppButton(
//             label: 'Explore Menu',
//             onPressed: onExploreMenu,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildFavoritesGrid(BuildContext context) {
//     return GridView.builder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         childAspectRatio: 0.8, // Decreased from 1.2 to make cards wider
//         crossAxisSpacing: AppSpacing.sm,
//         mainAxisSpacing: AppSpacing.sm,
//       ),
//       itemCount: favorites.length,
//       itemBuilder: (context, index) {
//         final item = favorites[index];
//         return _buildFavoriteCard(context, item);
//       },
//     );
//   }

//   Widget _buildFavoriteCard(BuildContext context, FavoriteItem item) {
//     return Container(
//       decoration: BoxDecoration(
//         border: Border.all(color: Theme.of(context).colorScheme.outline),
//         borderRadius: BorderRadius.circular(AppRadius.md),
//         color: Theme.of(context).colorScheme.surface, // Light background
//       ),
//       child: Stack(
//         children: [
//           // Background image - only top portion
//           Positioned(
//             top: 0,
//             left: 0,
//             right: 0,
//             height: 80, // Fixed height for image
//             child: ClipRRect(
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(AppRadius.md),
//                 topRight: Radius.circular(AppRadius.md),
//               ),
//               child: item.imageUrl != null
//                   ? Image.network(
//                       item.imageUrl!,
//                       fit: BoxFit.cover,
//                       errorBuilder: (context, error, stackTrace) =>
//                           _buildImagePlaceholder(context),
//                     )
//                   : _buildImagePlaceholder(context),
//             ),
//           ),
          
//           // Content overlay - bottom portion with light background
//           Positioned(
//             bottom: 0,
//             left: 0,
//             right: 0,
//             child: Container(
//               padding: EdgeInsets.all(8),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   // Top row with food name and remove button
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Food name - takes most space with larger font
//                       Expanded(
//                         child: Text(
//                           item.name,
//                           style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 13, // Increased from 12
//                                 color: Theme.of(context).colorScheme.onSurface, // Dark text
//                               ),
//                           maxLines: 2, // Allow 2 lines instead of 1
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ),
                      
//                       SizedBox(width: 8), // Add spacing between text and icon
                      
//                       // Remove button - top right of content area
//                       GestureDetector(
//                         onTap: () => onRemoveFromFavorites(item.id),
//                         child: Container(
//                           padding: EdgeInsets.all(4),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             shape: BoxShape.circle,
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black.withValues(alpha: 0.2),
//                                 blurRadius: 4,
//                                 offset: const Offset(0, 2),
//                               ),
//                             ],
//                           ),
//                           child: const Icon(
//                             HugeIcons.strokeRoundedFavourite,
//                             size: 12,
//                             color: Colors.red,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
                  
//                   // Category
//                   Text(
//                     item.category,
//                     style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                           fontSize: 10,
//                           color: Theme.of(context).colorScheme.onSurfaceVariant, // Medium text
//                         ),
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                   ),
                  
//                   SizedBox(height: 4),
                  
//                   // Bottom row - price, rating, and button
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       // Price and rating
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               '\$${item.price.toStringAsFixed(2)}',
//                               style: Theme.of(context)
//                                   .textTheme
//                                   .bodySmall
//                                   ?.copyWith(
//                                     fontWeight: FontWeight.bold,
//                                     color: Theme.of(context).colorScheme.primary, // Primary color
//                                     fontSize: 11,
//                                   ),
//                             ),
//                             Row(
//                               children: [
//                                 const Icon(
//                                   HugeIcons.strokeRoundedStar,
//                                   size: 8,
//                                   color: Colors.amber,
//                                 ),
//                                 SizedBox(width: 2),
//                                 Text(
//                                   item.rating.toString(),
//                                   style: Theme.of(context)
//                                       .textTheme
//                                       .bodySmall
//                                       ?.copyWith(
//                                         color: Theme.of(context).colorScheme.onSurfaceVariant, // Medium text
//                                         fontSize: 9,
//                                       ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
                      
//                       // Quick reorder button
//                       GestureDetector(
//                         onTap: () => onQuickReorder(item),
//                         child: Container(
//                           padding: EdgeInsets.all(4),
//                           decoration: BoxDecoration(
//                             color: Theme.of(context).colorScheme.primary,
//                             borderRadius: BorderRadius.circular(4),
//                           ),
//                           child: const Icon(
//                             HugeIcons.strokeRoundedShoppingCart01,
//                             size: 10,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildImagePlaceholder(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       height: double.infinity,
//       decoration: BoxDecoration(
//         color: Theme.of(context).colorScheme.surface,
//         borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(AppRadius.md),
//           topRight: Radius.circular(AppRadius.md),
//         ),
//       ),
//       child: Icon(
//         HugeIcons.strokeRoundedRestaurant01,
//         size: 24,
//         color: Theme.of(context)
//             .colorScheme
//             .onSurfaceVariant
//             .withValues(alpha: 0.5),
//       ),
//     );
//   }
// }
