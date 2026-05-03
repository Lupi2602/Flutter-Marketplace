import 'package:flutter/material.dart';
import 'package:shopluthfi/homepage.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({super.key});

  @override
  State<OnBoardingPage> createState() => _OnBoardingPageState();
}

class _OnBoardingPageState extends State<OnBoardingPage> {

  PageController page = PageController();
  int indexPage = 0;
  List <Map<String, String>> onBoardData = [
    {
      "title":"Luthfi Ecommerce",
      "subTitle":"Welcome to Our Online Shop",
      "image":"https://thumb.gadgetdiva.id/2025/01/Maudy-Ayunda.jpg",
    },
    {
      "title":"Discover Various Products",
      "subTitle":"Explore a wide range of products from trusted vendors",
      "image":"https://cdn.pixabay.com/photo/2025/08/31/23/23/professional-woman-9808402_1280.png",
    },
    {
      "title":"Easy & Secure Shopping",
      "subTitle":"Shop your favorite items quickly and safely anytime",
      "image":"https://ae-pic-a1.aliexpress-media.com/kf/Sfde9611353e7433fb31a572ba016fb1aD.jpg"
    },
    {
      "title":"Best Deals for You",
      "subTitle":"Enjoy exclusive discounts and special offers every day",
      "image":"https://i.pinimg.com/originals/d3/29/bb/d329bbd9f14e103b4367203992246256.jpg"
    },
    {
      "title":"Fast Delivery Service",
      "subTitle":"Get your orders delivered right to your doorstep",
      "image":"https://www.dreamers.id/img_editor/58467/images/Song-Hye-Kyo-suecomma-2.jpg"
    },
  ];

  @override
  void initState(){
    super.initState();
    page = PageController();
    page.addListener(() {
      setState(() {
        indexPage = page.page?.round() ?? 0;
      });
    });
  }

  @override
  void dispose(){
    page.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children:<Widget> [
          Expanded(
            child: PageView.builder(
              controller: page,
              itemCount: onBoardData.length,
              itemBuilder: (context, index) {
                return onBoardingLayout(title: "${onBoardData[index]["title"]}", subTitle: "${onBoardData[index]["subTitle"]}", image: "${onBoardData[index]["image"]}");
              }
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children:<Widget> [
                indexPage == onBoardData.length -1 ? TextButton(
                  onPressed: (){Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=> const HomePage()));}, 
                  child: const Text(
                    "Get Started", 
                    style: TextStyle(
                      fontSize: 12, 
                      fontWeight: FontWeight.bold, 
                      color: Colors.grey,
                    ),
                  ),
                )
                : const Text(""),
                Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    onBoardData.length, (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle, 
                        color: indexPage == index ? Colors.black54: Colors.blueAccent
                      ),
                    ),
                  ),
                ),),

                IconButton(
                  onPressed: () {
                    if(indexPage == onBoardData.length -1) {
                      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=> const HomePage()));
                    } else {
                      page.nextPage(duration: const Duration(microseconds: 300), curve: Curves.easeIn);
                    }
                  }, 
                  icon: const Icon(Icons.arrow_forward_ios),
                ),

              ],
            ),
          ),

        ],
      ),
    );
  }
}

class onBoardingLayout extends StatelessWidget {
  const onBoardingLayout(
    {required this.title, required this.subTitle, required this.image}
  );
  final String title;
  final String subTitle;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.network(
          image, 
          height: 350, 
          width: 300,
          fit: BoxFit.fill,
        ),

        const SizedBox(height: 20,),
        Text(
          title, 
          style: const TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold, 
            color: Colors.black
          ),
        ),

        Padding(padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Text(
          subTitle, 
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold, 
            color: Colors.grey
          ),
        ),
        ),
      ],
    );
  }
}