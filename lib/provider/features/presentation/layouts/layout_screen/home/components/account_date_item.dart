import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';

class AccountDateItem extends StatelessWidget {
  final String image;
  final String text;
  final String title;
  const AccountDateItem({
    super.key,
    required this.image,
    required this.text,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: 8.w, vertical: 8.h), // تقليل المساحة الداخلية
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(
                image,
                width: 24.w,
                height: 24.h,
              ),
              SizedBox(width: 8.w), // مسافة صغيرة بين الصورة والنص
              Expanded(
                // تأكد من أن النص لا يتجاوز المساحة المتاحة
                child: MyText(
                  text: title,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h), // مسافة بين العنوان والنص
          MyText(
            text: text,
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
