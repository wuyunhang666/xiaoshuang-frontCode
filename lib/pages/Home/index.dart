import 'package:flutter/material.dart';
import 'package:xiaoshuang_medical_assistant/api/home.dart';
import 'package:xiaoshuang_medical_assistant/components/Home/HmCategory.dart';
import 'package:xiaoshuang_medical_assistant/components/Home/HmHot.dart';
import 'package:xiaoshuang_medical_assistant/components/Home/HmMoreList.dart';
import 'package:xiaoshuang_medical_assistant/components/Home/HmSlider.dart';
import 'package:xiaoshuang_medical_assistant/components/Home/HmSuggestion.dart';
import 'package:xiaoshuang_medical_assistant/viewmodels/home.dart';

class HomeView extends StatefulWidget {
  HomeView({Key? key}) : super(key: key);

  @override
  _HomeViewStateState createState() => _HomeViewStateState();
}

class _HomeViewStateState extends State<HomeView> {  
  List<BannerItem> _banners = [
    BannerItem(id: '1', imageUrl: 'https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meituan/1.jpg'),
    BannerItem(id: '2', imageUrl: 'https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meituan/2.png'),
    BannerItem(id: '3', imageUrl: 'https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meituan/3.jpg'),
  ];

  List<Widget> _getChildren(){
    return [
      SliverToBoxAdapter(child: Hmslider(bannerlist: _banners)),
      SliverToBoxAdapter(child: SizedBox(height: 10)),
      SliverToBoxAdapter(child: Hmcategory()),
      SliverToBoxAdapter(child: SizedBox(height: 10)),
      SliverToBoxAdapter(child: Hmsuggestion()),
      SliverToBoxAdapter(child: Flex(
        direction: Axis.horizontal,
        children: [
          Expanded(child: Hmhot()),
          SizedBox(width: 10,),
          Expanded(child: Hmhot()),
        ],
      )),
      Hmmorelist(),
    ];
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getBannerList();
  }

  getBannerList() async{
    // _banners= await getBannerListApi();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers:_getChildren(),
    );
  }
}