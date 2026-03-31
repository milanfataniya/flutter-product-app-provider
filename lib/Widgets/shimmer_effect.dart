import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerEffect extends StatelessWidget {
  const ShimmerEffect({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: 8,
        itemBuilder: (context,index){
          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: Shimmer.fromColors(baseColor:Colors.grey.shade300,
                highlightColor: Colors.grey.shade100, child: ListTile(
              leading: Container(
                width: 70,
               height: 70,
               decoration: BoxDecoration(
                 shape: BoxShape.circle,
                 color: Colors.white,
               ),
              ),
              title: Container(
                height: 10,
                width: double.infinity,
                color: Colors.white,
              ),
              subtitle: Container(
                height: 10,
                width: 100,
                color: Colors.white,
              ),
            )),
          );
        });
  }
}
