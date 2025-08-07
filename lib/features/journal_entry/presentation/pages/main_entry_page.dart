import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/restaurant_constants.dart';
import '../../../../core/theme/restaurant_theme_extension.dart';

class MainEntryPage extends StatefulWidget {
  const MainEntryPage({super.key});

  @override
  State<MainEntryPage> createState() => _MainEntryPageState();
}

class _MainEntryPageState extends State<MainEntryPage> {
  final List<FeaturedDish> featuredDishes = [
    FeaturedDish(
      name: 'Grilled Mediterranean Salmon',
      description: 'Fresh Atlantic salmon with herbs, lemon, and olive oil',
      price: 24.99,
      imageUrl: 'assets/images/salmon.jpg',
      isSpecial: true,
      category: 'Main Course',
    ),
    FeaturedDish(
      name: 'Truffle Mushroom Risotto',
      description: 'Creamy arborio rice with wild mushrooms and truffle oil',
      price: 22.50,
      imageUrl: 'assets/images/risotto.jpg',
      isSpecial: false,
      category: 'Main Course',
    ),
    FeaturedDish(
      name: 'Chocolate Lava Cake',
      description:
          'Warm chocolate cake with molten center and vanilla ice cream',
      price: 8.99,
      imageUrl: 'assets/images/lava_cake.jpg',
      isSpecial: false,
      category: 'Dessert',
    ),
    FeaturedDish(
      name: 'Pan-Seared Duck Breast',
      description:
          'Tender duck breast with cherry glaze and roasted vegetables',
      price: 28.99,
      imageUrl: 'assets/images/duck.jpg',
      isSpecial: true,
      category: 'Main Course',
    ),
    FeaturedDish(
      name: 'Artisan Cheese Platter',
      description: 'Selection of imported cheeses with fruits and nuts',
      price: 16.99,
      imageUrl: 'assets/images/cheese_platter.jpg',
      isSpecial: false,
      category: 'Appetizer',
    ),
  ];

  int _currentQuoteIndex = 0;
  final PageController _quoteController = PageController();

  @override
  void initState() {
    super.initState();
    _quoteController.addListener(() {
      int next = _quoteController.page!.round();
      if (_currentQuoteIndex != next) {
        setState(() {
          _currentQuoteIndex = next;
        });
      }
    });
  }

  @override
  void dispose() {
    _quoteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final restaurantTheme = Theme.of(context).restaurantTheme;

    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: 280.h,
            decoration: BoxDecoration(
              gradient: restaurantTheme.heroSectionGradient,
            ),
          ),
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                _buildRestaurantHeroSection(),
                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.only(
                      top: 16.h,
                      bottom: 100.h,
                    ),
                    children: [
                      _buildFeaturedDishesSection(),
                      _buildQuickOrderActions(),
                      _buildRestaurantInfoSection(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRestaurantHeroSection() {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Restaurant branding header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    RestaurantConstants.restaurantName,
                    style: GoogleFonts.outfit(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    RestaurantConstants.restaurantSlogan,
                    style: GoogleFonts.outfit(
                      fontSize: 14.sp,
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Icon(
                  Icons.restaurant_menu,
                  color: Colors.white,
                  size: 28.sp,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),

          // Daily special banner
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: AppColors.warmYellow,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    Icons.star,
                    color: Colors.white,
                    size: 20.sp,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Today\'s Special',
                        style: GoogleFonts.outfit(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        'Grilled Salmon with Mediterranean Herbs',
                        style: GoogleFonts.outfit(
                          fontSize: 14.sp,
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '\$24.99',
                  style: GoogleFonts.outfit(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.warmYellow,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 12.h),

          // Restaurant information row
          Row(
            children: [
              Expanded(
                child: _buildInfoChip(
                  icon: Icons.access_time,
                  label: 'Open Now',
                  subtitle: '11:00 AM - 10:00 PM',
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: _buildInfoChip(
                  icon: Icons.location_on,
                  label: 'Location',
                  subtitle: '123 Culinary St',
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: _buildInfoChip(
                  icon: Icons.phone,
                  label: 'Call Us',
                  subtitle: '(555) 123-4567',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip({
    required IconData icon,
    required String label,
    required String subtitle,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: Colors.white,
            size: 18.sp,
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: GoogleFonts.outfit(
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 2.h),
          Text(
            subtitle,
            style: GoogleFonts.outfit(
              fontSize: 9.sp,
              color: Colors.white.withValues(alpha: 0.8),
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedDishesSection() {
    final restaurantTheme = Theme.of(context).restaurantTheme;

    return Container(
      margin: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [restaurantTheme.restaurantCardShadow],
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: AppColors.primaryOrange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(24.r),
                topRight: Radius.circular(24.r),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Icon(
                        Icons.restaurant,
                        color: AppColors.primaryOrange,
                        size: 24.sp,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      'Featured Dishes',
                      style: GoogleFonts.outfit(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.deepBrown,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      '${_currentQuoteIndex + 1}/${featuredDishes.length}',
                      style: GoogleFonts.outfit(
                        fontSize: 14.sp,
                        color: AppColors.deepBrown.withValues(alpha: 0.6),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Icon(
                      Icons.swipe_left,
                      color: AppColors.primaryOrange,
                      size: 20.sp,
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            height: 200.h,
            child: PageView.builder(
              controller: _quoteController,
              physics: const BouncingScrollPhysics(),
              itemCount: featuredDishes.length,
              itemBuilder: (context, index) {
                final dish = featuredDishes[index];
                return Padding(
                  padding: EdgeInsets.all(20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Dish image placeholder
                          Container(
                            width: 80.w,
                            height: 80.w,
                            decoration: BoxDecoration(
                              color: AppColors.lightGray,
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(
                                color: AppColors.primaryOrange
                                    .withValues(alpha: 0.2),
                                width: 2,
                              ),
                            ),
                            child: Icon(
                              Icons.restaurant_menu,
                              color: AppColors.primaryOrange,
                              size: 32.sp,
                            ),
                          ),
                          SizedBox(width: 16.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        dish.name,
                                        style: GoogleFonts.outfit(
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.deepBrown,
                                        ),
                                      ),
                                    ),
                                    if (dish.isSpecial)
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8.w,
                                          vertical: 4.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.accentRed,
                                          borderRadius:
                                              BorderRadius.circular(8.r),
                                        ),
                                        child: Text(
                                          'SPECIAL',
                                          style: GoogleFonts.outfit(
                                            fontSize: 10.sp,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  dish.category,
                                  style: GoogleFonts.outfit(
                                    fontSize: 12.sp,
                                    color: AppColors.primaryOrange,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(height: 8.h),
                                Text(
                                  '\$${dish.price.toStringAsFixed(2)}',
                                  style: GoogleFonts.outfit(
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.deepBrown,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        dish.description,
                        style: GoogleFonts.outfit(
                          fontSize: 14.sp,
                          color: AppColors.mediumGray,
                          height: 1.4,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 12.h),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                // Handle add to cart
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryOrange,
                                padding: EdgeInsets.symmetric(vertical: 8.h),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                elevation: 0,
                              ),
                              child: Text(
                                'Add to Cart',
                                style: GoogleFonts.outfit(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppColors.primaryOrange,
                                width: 1,
                              ),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: IconButton(
                              onPressed: () {
                                // Handle view details
                              },
                              icon: Icon(
                                Icons.info_outline,
                                color: AppColors.primaryOrange,
                                size: 20.sp,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.only(bottom: 16.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                featuredDishes.length,
                (index) => Container(
                  width: 8.w,
                  height: 8.w,
                  margin: EdgeInsets.symmetric(horizontal: 4.w),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentQuoteIndex == index
                        ? AppColors.primaryOrange
                        : AppColors.primaryOrange.withValues(alpha: 0.2),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickOrderActions() {
    final restaurantTheme = Theme.of(context).restaurantTheme;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [restaurantTheme.restaurantCardShadow],
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: AppColors.primaryOrange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(24.r),
                topRight: Radius.circular(24.r),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    Icons.flash_on,
                    color: AppColors.primaryOrange,
                    size: 24.sp,
                  ),
                ),
                SizedBox(width: 12.w),
                Text(
                  'Quick Actions',
                  style: GoogleFonts.outfit(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.deepBrown,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              children: [
                // First row of quick actions
                Row(
                  children: [
                    Expanded(
                      child: _buildQuickActionButton(
                        icon: Icons.restaurant_menu,
                        label: 'Browse Menu',
                        subtitle: 'Explore our dishes',
                        color: AppColors.primaryOrange,
                        onTap: () {
                          // Handle browse menu
                        },
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: _buildQuickActionButton(
                        icon: Icons.favorite,
                        label: 'Reorder Favorites',
                        subtitle: 'Your usual orders',
                        color: AppColors.accentRed,
                        onTap: () {
                          // Handle reorder favorites
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                // Second row of quick actions
                Row(
                  children: [
                    Expanded(
                      child: _buildQuickActionButton(
                        icon: Icons.shopping_cart,
                        label: 'View Cart',
                        subtitle: '3 items',
                        color: AppColors.warmYellow,
                        onTap: () {
                          // Handle view cart
                        },
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: _buildQuickActionButton(
                        icon: Icons.event_seat,
                        label: 'Make Reservation',
                        subtitle: 'Book a table',
                        color: AppColors.deepBrown,
                        onTap: () {
                          // Handle make reservation
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                // Special offers banner
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        AppColors.primaryOrange.withValues(alpha: 0.1),
                        AppColors.warmYellow.withValues(alpha: 0.1),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: AppColors.primaryOrange.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8.w),
                        decoration: BoxDecoration(
                          color: AppColors.accentRed,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Icon(
                          Icons.local_offer,
                          color: Colors.white,
                          size: 20.sp,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Special Offer',
                              style: GoogleFonts.outfit(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.deepBrown,
                              ),
                            ),
                            SizedBox(height: 2.h),
                            Text(
                              'Free delivery on orders over \$25',
                              style: GoogleFonts.outfit(
                                fontSize: 14.sp,
                                color: AppColors.mediumGray,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        color: AppColors.primaryOrange,
                        size: 16.sp,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionButton({
    required IconData icon,
    required String label,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: color.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: 24.sp,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.deepBrown,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 2.h),
            Text(
              subtitle,
              style: GoogleFonts.outfit(
                fontSize: 12.sp,
                color: AppColors.mediumGray,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRestaurantInfoSection() {
    final restaurantTheme = Theme.of(context).restaurantTheme;

    return Container(
      margin: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [restaurantTheme.restaurantCardShadow],
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: AppColors.deepBrown.withValues(alpha: 0.1),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(24.r),
                topRight: Radius.circular(24.r),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    Icons.info_outline,
                    color: AppColors.deepBrown,
                    size: 24.sp,
                  ),
                ),
                SizedBox(width: 12.w),
                Text(
                  'Restaurant Information',
                  style: GoogleFonts.outfit(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.deepBrown,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              children: [
                // Operating Hours Section
                _buildInfoSection(
                  icon: Icons.access_time,
                  title: 'Operating Hours',
                  content: Column(
                    children: [
                      _buildHoursRow(
                          'Today', 'Monday', '11:00 AM - 10:00 PM', true),
                      _buildHoursRow(
                          'Tomorrow', 'Tuesday', '11:00 AM - 10:00 PM', false),
                      _buildHoursRow('Wednesday', 'Wednesday',
                          '11:00 AM - 10:00 PM', false),
                    ],
                  ),
                ),
                SizedBox(height: 16.h),

                // Special Events Section
                _buildInfoSection(
                  icon: Icons.event,
                  title: 'Special Events',
                  content: Column(
                    children: [
                      _buildEventItem(
                        'Live Jazz Night',
                        'Every Friday 7:00 PM - 10:00 PM',
                        Icons.music_note,
                        AppColors.primaryOrange,
                      ),
                      SizedBox(height: 8.h),
                      _buildEventItem(
                        'Wine Tasting',
                        'Saturday, March 15th at 6:00 PM',
                        Icons.wine_bar,
                        AppColors.accentRed,
                      ),
                      SizedBox(height: 8.h),
                      _buildEventItem(
                        'Chef\'s Table Experience',
                        'Available by reservation',
                        Icons.restaurant,
                        AppColors.deepBrown,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16.h),

                // Contact Information Section
                _buildInfoSection(
                  icon: Icons.contact_phone,
                  title: 'Contact & Location',
                  content: Column(
                    children: [
                      _buildContactItem(
                        Icons.phone,
                        'Phone',
                        RestaurantConstants.restaurantPhone,
                        () {
                          // Handle phone call
                        },
                      ),
                      SizedBox(height: 8.h),
                      _buildContactItem(
                        Icons.location_on,
                        'Address',
                        RestaurantConstants.restaurantAddress,
                        () {
                          // Handle open maps
                        },
                      ),
                      SizedBox(height: 8.h),
                      _buildContactItem(
                        Icons.email,
                        'Email',
                        RestaurantConstants.restaurantEmail,
                        () {
                          // Handle send email
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection({
    required IconData icon,
    required String title,
    required Widget content,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.lightGray.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: AppColors.mediumGray.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: AppColors.primaryOrange,
                size: 20.sp,
              ),
              SizedBox(width: 8.w),
              Text(
                title,
                style: GoogleFonts.outfit(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.deepBrown,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          content,
        ],
      ),
    );
  }

  Widget _buildHoursRow(
      String dayLabel, String dayName, String hours, bool isToday) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(
                dayLabel,
                style: GoogleFonts.outfit(
                  fontSize: 14.sp,
                  fontWeight: isToday ? FontWeight.bold : FontWeight.w500,
                  color:
                      isToday ? AppColors.primaryOrange : AppColors.deepBrown,
                ),
              ),
              if (isToday) ...[
                SizedBox(width: 8.w),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    color: AppColors.successGreen,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    'OPEN',
                    style: GoogleFonts.outfit(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ],
          ),
          Text(
            hours,
            style: GoogleFonts.outfit(
              fontSize: 14.sp,
              color: AppColors.mediumGray,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEventItem(
      String title, String subtitle, IconData icon, Color color) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Icon(
            icon,
            color: color,
            size: 16.sp,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.outfit(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.deepBrown,
                ),
              ),
              Text(
                subtitle,
                style: GoogleFonts.outfit(
                  fontSize: 12.sp,
                  color: AppColors.mediumGray,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildContactItem(
      IconData icon, String label, String value, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: AppColors.primaryOrange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              icon,
              color: AppColors.primaryOrange,
              size: 16.sp,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.outfit(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.mediumGray,
                  ),
                ),
                Text(
                  value,
                  style: GoogleFonts.outfit(
                    fontSize: 14.sp,
                    color: AppColors.deepBrown,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios,
            color: AppColors.mediumGray,
            size: 14.sp,
          ),
        ],
      ),
    );
  }
}

class FeaturedDish {
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final bool isSpecial;
  final String category;

  FeaturedDish({
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.isSpecial,
    required this.category,
  });
}
