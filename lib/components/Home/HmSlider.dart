import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:xiaoshuang_medical_assistant/viewmodels/home.dart';

class Hmslider extends StatefulWidget {
  final List<BannerItem> bannerlist;
  int _currentIndex = 0;
  Hmslider({Key? key,required this.bannerlist}) : super(key: key);

  @override
  _HmsliderState createState() => _HmsliderState();
}

class _HmsliderState extends State<Hmslider> {
  CarouselSliderController _controller = CarouselSliderController();

  Widget _getSlider(){
    final screenWidth = MediaQuery.of(context).size.width;
    return CarouselSlider(
      carouselController: _controller,
      items: List.generate(widget.bannerlist.length, (index) {
        return Image.network(widget.bannerlist[index].imageUrl,
          fit: BoxFit.cover,
          width: screenWidth,
        );
      }),
      options: CarouselOptions(
        viewportFraction: 1.0,
        onPageChanged: (index,reason){
          setState(() {
            widget._currentIndex = index;
          });
        },
        autoPlay: true,
        autoPlayInterval: Duration(seconds: 3)),
    );
  }

  Widget _getSearch(){
    return Positioned(
      top: 10,
      left: 10,
      right: 10,
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Container(
          height: 50,
          padding: EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 226, 223, 223),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            children: [
              Icon(Icons.search,color: Colors.grey,),
              SizedBox(width: 10,),
              Text('搜索',style: TextStyle(color: Colors.grey),),
            ],
          ),
        ),
      )
      );
  }

  Widget _getDots(){ 
    return Positioned(
      bottom: 10,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(widget.bannerlist.length, (index) {
          return GestureDetector(
                onTap: () {
                  _controller.jumpToPage(index);
                },
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  margin: EdgeInsets.symmetric(horizontal: 5),
                  width: index == widget._currentIndex ? 40 : 20,
                  height: 10,
                  decoration: BoxDecoration(
                    color: index == widget._currentIndex ? Colors.white : Colors.grey,
                    borderRadius: BorderRadius.circular(5),
                ),
              ));
            })
          )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _getSlider(),
        _getSearch(),
        _getDots(),
      ],
    );
  }
}