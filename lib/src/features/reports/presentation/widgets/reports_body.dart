part of '../imports/presentation_imports.dart';

class ReportsBody extends StatelessWidget {
  const ReportsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.sp),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Statistics Cards Section
          Text(
            'الإحصائيات',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          SizedBox(height: 12.h),

          // Statistics Grid - Fixed overflow with flexible layout
          LayoutBuilder(
            builder: (context, constraints) {
              return Wrap(
                spacing: 12.w,
                runSpacing: 12.h,
                children: [
                  SizedBox(
                    width: (constraints.maxWidth - 12.w) / 2,
                    height: 120.h,
                    child: const StatisticCard(
                      title: 'الكلية الاجمالية',
                      value: '50',
                      icon: Icons.account_balance_wallet_outlined,
                      color: Colors.blue,
                    ),
                  ),
                  SizedBox(
                    width: (constraints.maxWidth - 12.w) / 2,
                    height: 120.h,
                    child: const StatisticCard(
                      title: 'عدد الوحدات',
                      value: '50',
                      icon: Icons.apartment_outlined,
                      color: Colors.orange,
                    ),
                  ),
                  SizedBox(
                    width: (constraints.maxWidth - 12.w) / 2,
                    height: 120.h,
                    child: const StatisticCard(
                      title: 'الدخل السنوي',
                      value: '515330',
                      icon: Icons.attach_money,
                      color: Colors.green,
                    ),
                  ),
                  SizedBox(
                    width: (constraints.maxWidth - 12.w) / 2,
                    height: 120.h,
                    child: const StatisticCard(
                      title: 'اجمالي المبيعات',
                      value: '50',
                      icon: Icons.trending_up,
                      color: Colors.purple,
                    ),
                  ),
                ],
              );
            },
          ),

          SizedBox(height: 20.h),

          // Additional Statistics Row - Fixed overflow with Flexible
          Row(
            children: [
              Flexible(
                child: _buildSmallStatCard('وحدات مباعة', '98', Colors.blue),
              ),
              SizedBox(width: 8.w),
              Flexible(
                child: _buildSmallStatCard('وحدات متاحة', '87', Colors.green),
              ),
              SizedBox(width: 8.w),
              Flexible(
                child: _buildSmallStatCard('وحدات محجوزة', '65', Colors.orange),
              ),
              SizedBox(width: 8.w),
              Flexible(
                child: _buildSmallStatCard('وحدات مسلمة', '54', Colors.purple),
              ),
            ],
          ),

          SizedBox(height: 24.h),

          // Line Chart Section
          Text(
            'المبيعات الشهرية',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          SizedBox(height: 12.h),

          Container(
            width: double.infinity,
            height: 220.h,
            padding: EdgeInsets.all(16.sp),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.15),
                  spreadRadius: 1,
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const SalesLineChart(),
          ),

          SizedBox(height: 24.h),

          // Charts Row - Responsive layout for small screens
          LayoutBuilder(
            builder: (context, constraints) {
              // Use column layout for narrow screens
              if (constraints.maxWidth < 600) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildPieChartSection(),
                    SizedBox(height: 16.h),
                    _buildBarChartSection(),
                  ],
                );
              }

              // Use row layout for wider screens
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _buildPieChartSection()),
                  SizedBox(width: 16.w),
                  Expanded(child: _buildBarChartSection()),
                ],
              );
            },
          ),

          SizedBox(height: 24.h),
        ],
      ),
    );
  }

  Widget _buildPieChartSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'توزيع العقارات',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        SizedBox(height: 12.h),
        Container(
          width: double.infinity,
          height: 220.h,
          padding: EdgeInsets.all(16.sp),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.15),
                spreadRadius: 1,
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: const PropertyPieChart(),
        ),
      ],
    );
  }

  Widget _buildBarChartSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'المبيعات الشهرية',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        SizedBox(height: 12.h),
        Container(
          width: double.infinity,
          height: 220.h,
          padding: EdgeInsets.all(16.sp),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.15),
                spreadRadius: 1,
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: const SalesBarChart(),
        ),
      ],
    );
  }

  Widget _buildSmallStatCard(String title, String value, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: color.withOpacity(0.3), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: color,
              ),
              maxLines: 1,
            ),
          ),
          SizedBox(height: 4.h),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              title,
              style: TextStyle(
                fontSize: 10.sp,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
