import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:xiaoshuang_medical_assistant/viewmodels/home.dart';

class Hmslider extends StatefulWidget {
  final List<BannerItem> bannerlist;
  Hmslider({Key? key,required this.bannerlist}) : super(key: key);

  @override
  _HmsliderState createState() => _HmsliderState();
}

class _HmsliderState extends State<Hmslider> {

  Widget _getSlider(){
    final screenWidth = MediaQuery.of(context).size.width;
    return CarouselSlider(
      items: List.generate(widget.bannerlist.length, (index) {
        return Image.network(widget.bannerlist[index].imageUrl,
          fit: BoxFit.cover,
          width: screenWidth,
        );
      }),
      options: CarouselOptions(
        viewportFraction: 1.0,
        autoPlay: true,
        autoPlayInterval: Duration(seconds: 3)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _getSlider(),
      ],
    );
  }
}