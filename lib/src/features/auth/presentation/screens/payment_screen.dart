part of '../imports/presentaion_imports.dart';

class PaymentScreen extends StatelessWidget {
  final ComingFrom comingFrom;
  const PaymentScreen({super.key, required this.comingFrom});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: comingFrom == ComingFrom.signUp
          ? const CustomAppBar()
          : const MainAppBar(),
      body: PaymentBody(
        comingFrom: comingFrom,
      ),
    );
  }
}

class PaymentBody extends StatelessWidget {
  final ComingFrom comingFrom;
  const PaymentBody({super.key, required this.comingFrom});

  @override
  Widget build(BuildContext context) {
    context.locale;

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
            child: Column(spacing: 10.sp, children: [
              Visibility(
                  visible: comingFrom == ComingFrom.settings,
                  child: SettingContainerWidget(
                    showLine: true,
                    subTitle: LocaleKeys.paymentMethod,
                  )),
              const _HeaderWidget(),
              const PaymentForm(),
            ]),
          ),
        ),
        const BottomWaves(),
      ],
    );
  }
}

class PaymentForm extends StatelessWidget {
  const PaymentForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.appBarBackground,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: const PaymentFormBody());
  }
}

class PaymentFormBody extends StatelessWidget {
  const PaymentFormBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(12.sp),
      padding: EdgeInsets.all(12.sp),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primary, width: 0.3),
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 20.sp,
        children: [
          const PriceWidget(),
          UnderLineTextWidget(text: LocaleKeys.paymentMethod),
          const PaymentFormWidget(),
          const PaymentSelector(),
          const PaymentButton(),
        ],
      ),
    );
  }
}

class PaymentButton extends StatelessWidget {
  const PaymentButton({super.key});

  @override
  Widget build(BuildContext context) {
    return LoadingButton(
      title: LocaleKeys.buyNow,
      onTap: () {},
    );
  }
}

class UnderLineTextWidget extends StatelessWidget {
  final String text;
  final Color textColor;
  final Color lineColor;
  final bool showLine;
  const UnderLineTextWidget(
      {super.key,
      required this.text,
      this.showLine = true,
      this.textColor = AppColors.primary,
      this.lineColor = AppColors.primary});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text,
          style: TextStyle(
            color: textColor,
          ).medium,
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            // Measure the text width
            final textPainter = TextPainter(
              text: TextSpan(
                text: text,
                style: const TextStyle(
                  color: AppColors.primary,
                ).setPrimaryColor.medium,
              ),
              textDirection: context.textDirection,
            )..layout();

            return showLine
                ? Container(
                    width: textPainter.width,
                    height: 1.h,
                    color: lineColor,
                  )
                : const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}

class PaymentFormWidget extends StatelessWidget {
  const PaymentFormWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    context.locale;

    return Container(
      padding: EdgeInsets.all(12.sp),
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.appBarBackground,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        spacing: 10.sp,
        children: [
          DefaultTextField(
            label: LocaleKeys.firstName,
            title: LocaleKeys.firstName,
          ),
          Row(
            spacing: 10.sp,
            children: [
              Expanded(
                  child: DefaultTextField(
                title: 'CVV',
                label: LocaleKeys.cardNumber,
              )),
              Expanded(
                  child: DefaultTextField(
                label: LocaleKeys.cardExpiryDate,
                title: "MM/YY",
              )),
            ],
          )
        ],
      ),
    );
  }
}

class PaymentSelector extends StatefulWidget {
  const PaymentSelector({super.key});

  @override
  State<PaymentSelector> createState() => _PaymentSelectorState();
}

class _PaymentSelectorState extends State<PaymentSelector> {
  String _selectedMethod = 'gpay';

  Widget paymentOption(
    String value,
    Widget icon,
  ) {
    return Container(
      height: 30.h,
      padding: EdgeInsets.symmetric(
        horizontal: 4.w,
      ),
      margin: EdgeInsets.symmetric(horizontal: 6.h),
      decoration: BoxDecoration(
        color: AppColors.appBarBackground,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        spacing: 4.sp,
        mainAxisSize: MainAxisSize.min,
        children: [
          icon,
          CupertinoRadio<String>(
            focusColor: AppColors.primary,
            activeColor: AppColors.primary,
            value: value,
            groupValue: _selectedMethod,
            onChanged: (val) {
              setState(() {
                _selectedMethod = val!;
              });
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        paymentOption(
          'gpay',
          CachedImage(
              fit: BoxFit.cover,
              height: 20.h,
              width: 50.w,
              url:
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR2Y4YIlyTnPZd8dH_b8rFcaRyynuDcedw5KuNhsBTPQekBrc9oab87aoP4VHI9E6iRqN4&usqp=CAU'),
        ),
        paymentOption(
          'card',
          CachedImage(
              fit: BoxFit.cover,
              height: 20.h,
              width: 50.w,
              url:
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCyRqtVjg3ZaXKThGwkzjdCfkkU_ixg9W76w&s'),
        ),
        paymentOption(
          'paypal',
          CachedImage(
              fit: BoxFit.cover,
              height: 20.h,
              width: 50.w,
              url:
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQCgqc5DXj8SXVPiXfpIma_mYX1f6jC7xHXGwenmn25jOfdqomT4wB3RP0T5-_UyVQxsp4&usqp=CAU'),
        ),
      ],
    );
  }
}

class PriceWidget extends StatelessWidget {
  const PriceWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    context.locale;

    return Container(
      height: 40.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.lightBlue,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        children: [
          Text(LocaleKeys.price,
              style: const TextStyle(color: Colors.white).medium),
          const Spacer(),
          Container(
            height: 30.h,
            padding: EdgeInsets.all(6.h),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(4.r),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: 10.sp,
              children: [
                Text('102',
                    style: const TextStyle(color: AppColors.primary).bold.s16),
                AppAssets.icons.price
                    .svg(color: AppColors.primary, height: 10.h),
              ],
            ),
          ),
        ],
      ).paddingSymmetric(horizontal: 10.w),
    );
  }
}

class _HeaderWidget extends StatelessWidget {
  const _HeaderWidget();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Align(
        alignment:
            context.isArabic ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          height: 40.h,
          width: 100.w,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Align(
            alignment: Alignment.center,
            child: Text(LocaleKeys.details,
                style: const TextStyle(color: Colors.white).medium.s18),
          ),
        ),
      ),
    );
  }
}
