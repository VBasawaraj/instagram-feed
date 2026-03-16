import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerPost extends StatelessWidget {
  const ShimmerPost({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// Profile row
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [

                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(width: 10),

                Container(
                  width: 120,
                  height: 10,
                  color: Colors.white,
                )

              ],
            ),
          ),

          /// Post image placeholder
          Container(
            width: double.infinity,
            height: 400,
            color: Colors.white,
          ),

          const SizedBox(height: 10),

          /// Buttons placeholder
          Row(
            children: [

              const SizedBox(width: 10),

              Container(width: 25, height: 25, color: Colors.white),

              const SizedBox(width: 10),

              Container(width: 25, height: 25, color: Colors.white),

              const SizedBox(width: 10),

              Container(width: 25, height: 25, color: Colors.white),

            ],
          ),

          const SizedBox(height: 20),

        ],
      ),
    );
  }
}