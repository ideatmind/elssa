import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carousel_slider/carousel_slider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  int _selectedNavIndex = 0; // For bottom navigation
  final CarouselSliderController _carouselController = CarouselSliderController();

  // Sample data for carousel
  final List<CarouselItem> carouselItems = [
    CarouselItem(
      title: "Professional Home Cleaning",
      subtitle: "Get your home sparkling clean",
      image: "images/carousel.svg",
      color: Colors.blue.shade100,
    ),
    CarouselItem(
      title: "Expert Handyman Services",
      subtitle: "Fix, repair, and maintain",
      image: "images/carousel.svg",
      color: Colors.green.shade100,
    ),
    CarouselItem(
      title: "Garden & Landscaping",
      subtitle: "Beautiful outdoor spaces",
      image: "images/carousel.svg",
      color: Colors.orange.shade100,
    ),
  ];
  // Popular Services data
  final List<PopularServiceItem> popularServices = [
    PopularServiceItem(
      title: "Kitchen Cleaning",
      image: "images/kitchen_cleaning.png",
      backgroundColor: Colors.blue.shade50,
    ),
    PopularServiceItem(
      title: "Sofa Cleaning",
      image: "images/sofa_cleaning.png",
      backgroundColor: Colors.green.shade50,
    ),
    PopularServiceItem(
      title: "Full House",
      image: "images/house_cleaning.png",
      backgroundColor: Colors.orange.shade50,
    ),
    PopularServiceItem(
      title: "Bathroom Cleaning",
      image: "images/home_cleaning.png",
      backgroundColor: Colors.purple.shade50,
    ),
  ];

  // Services data
  final List<ServiceItem> services = [
    ServiceItem(title: "Renovation", icon: Icons.home_repair_service),
    ServiceItem(title: "Handyman", icon: Icons.build),
    ServiceItem(title: "Home Shifting", icon: Icons.moving),
    ServiceItem(title: "Gardening", icon: Icons.local_florist),
    ServiceItem(title: "Declutter", icon: Icons.cleaning_services),
    ServiceItem(title: "Painting", icon: Icons.format_paint),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined, size: 16, color: Colors.grey.shade600),
                      SizedBox(width: 4),
                      Text('Home', style: GoogleFonts.inter(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.black
                      )),
                      Icon(Icons.arrow_drop_down, size: 16, color: Colors.grey.shade600),
                    ],
                  ),
                  Text('Inner Circle, Cannaught Place, New Delhi, Del...',
                    style: GoogleFonts.inter(fontSize: 12, color: Colors.grey.shade600),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Icon(Icons.search, size: 22, color: Colors.grey.shade700),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 16),

            // Carousel Slider
            CarouselSlider(
              carouselController: _carouselController,
              options: CarouselOptions(
                height: 180,
                aspectRatio: 16/9,
                viewportFraction: 0.9,
                initialPage: 0,
                enableInfiniteScroll: true,
                reverse: false,
                autoPlay: true,
                autoPlayInterval: Duration(seconds: 3),
                autoPlayAnimationDuration: Duration(milliseconds: 800),
                autoPlayCurve: Curves.fastOutSlowIn,
                enlargeCenterPage: true,
                scrollDirection: Axis.horizontal,
                onPageChanged: (index, reason) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
              ),
              items: carouselItems.map((item) {
                return Builder(
                  builder: (BuildContext context) {
                    return Container(
                      width: MediaQuery.of(context).size.width,
                      margin: EdgeInsets.symmetric(horizontal: 5.0),
                      decoration: BoxDecoration(
                        color: item.color,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            spreadRadius: 1,
                            blurRadius: 5,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Stack(
                          children: [
                            Container(
                              width: double.infinity,
                              height: double.infinity,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    item.color,
                                    item.color.withOpacity(0.7),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              left: 20,
                              top: 20,
                              right: 80,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.title,
                                    style: GoogleFonts.inter(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    item.subtitle,
                                    style: GoogleFonts.inter(
                                      fontSize: 14,
                                      color: Colors.black54,
                                    ),
                                  ),
                                  SizedBox(height: 16),
                                  ElevatedButton(
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white,
                                      foregroundColor: Colors.black87,
                                      elevation: 0,
                                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                    ),
                                    child: Text('Book Now', style: GoogleFonts.inter(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    )),
                                  ),
                                ],
                              ),
                            ),
                            Positioned(
                              right: 20,
                              top: 20,
                              child: Icon(
                                Icons.home_repair_service,
                                size: 40,
                                color: Colors.black26,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }).toList(),
            ),

            SizedBox(height: 16),

            // Dots Indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: carouselItems.asMap().entries.map((entry) {
                return GestureDetector(
                  onTap: () => _carouselController.animateToPage(entry.key),
                  child: Container(
                    width: _currentIndex == entry.key ? 12.0 : 8.0,
                    height: 8.0,
                    margin: EdgeInsets.symmetric(horizontal: 4.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: _currentIndex == entry.key
                          ? Colors.blue
                          : Colors.grey.shade300,
                    ),
                  ),
                );
              }).toList(),
            ),

            SizedBox(height: 24),

            // Services Grid
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 1.0,
                  crossAxisSpacing: 2,
                  mainAxisSpacing: 2,
                ),
                itemCount: services.length,
                itemBuilder: (context, index) {
                  final service = services[index];
                  return GestureDetector(
                    onTap: () {
                      // Handle service tap
                      print('Tapped: ${service.title}');
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: Colors.grey.shade200,
                          width: 0.5,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            child: Icon(
                              service.icon,
                              color: Colors.blue.shade600,
                              size: 45,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            service.title,
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 30),

            Container(
              margin: EdgeInsets.symmetric(horizontal: 25),
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Popular Services', style: GoogleFonts.inter(
                      fontSize: 24,
                      fontWeight: FontWeight.w500
                  ),
                    textAlign: TextAlign.left,)
                ],
              ),
            ),

            SizedBox(height: 20),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: popularServices.map((service) {
                  return Container(
                    margin: EdgeInsets.only(right: 16),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Container(
                        width: 155,
                        height: 120,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              width: 155,
                              height: 85,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.asset(
                                  service.image,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            SizedBox(height: 12),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              child: Text(
                                service.title,
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black87,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            SizedBox(height: 30),

            Container(
              margin: EdgeInsets.symmetric(horizontal: 25),
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Cleaning Services', style: GoogleFonts.inter(
                      fontSize: 24,
                      fontWeight: FontWeight.w500
                  ),
                    textAlign: TextAlign.left,)
                ],
              ),
            ),

            SizedBox(height: 20),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: popularServices.map((service) {
                  return Container(
                    margin: EdgeInsets.only(right: 16),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Container(
                        width: 155,
                        height: 120,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              width: 155,
                              height: 85,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.asset(
                                  service.image,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            SizedBox(height: 12),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              child: Text(
                                service.title,
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black87,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            SizedBox(height: 30,),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    child: Row(
                      children: [
                        SvgPicture.asset(
                            'images/choose.svg'
                        ),

                        SizedBox(width: 5,),

                        Text('Why Choose Us', style: GoogleFonts.inter(
                            fontSize: 18,
                            fontWeight: FontWeight.w600
                        ),)
                      ],
                    ),
                  ),

                  SizedBox(height: 26,),

                  Container(
                    width: double.infinity,
                    height: 100,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey, width: 2)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 12.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                              'images/quality.svg'
                          ),

                          SizedBox(width: 2,),

                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Quality Assurance', style: GoogleFonts.inter(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold
                                ),),
                                SizedBox(height: 4),
                                Text('Your satisfaction is guaranteed', style: GoogleFonts.inter(
                                  fontSize: 16,
                                ),
                                  softWrap: true,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,)
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 12,),

                  Container(
                    width: double.infinity,
                    height: 100,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey, width: 2)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 12.0, right: 12.0), // Added right padding
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                              'images/price.svg'
                          ),

                          SizedBox(width: 5),

                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Fixed Prices', style: GoogleFonts.inter(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold
                                )),
                                SizedBox(height: 4), // Added spacing between texts
                                Text(
                                  'No hidden costs, all the prices are known and fixed before booking',
                                  style: GoogleFonts.inter(
                                    fontSize: 16,
                                  ),
                                  softWrap: true,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 12,),

                  Container(
                    width: double.infinity,
                    height: 100,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey, width: 2)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 12.0, right: 12.0), // Added right padding
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                              'images/hand.svg'
                          ),

                          SizedBox(width: 5),

                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Hassel Free', style: GoogleFonts.inter(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold
                                )),
                                SizedBox(height: 4),
                                Text(
                                  'Convenient, time saving and convenient',
                                  style: GoogleFonts.inter(
                                    fontSize: 16,
                                  ),
                                  softWrap: true,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  )

                ],
              ),
            ),

            SizedBox(height: 20,),

            Container(
              width: double.infinity,
              height: 76,
              decoration: BoxDecoration(
                color: Color(0xff262626),
              ),
              child: Center(
                child: Text('Best-in Class Safety Measures', style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600
                ),),
              ),
            ),

            SizedBox(height: 35,),

            Container(
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.only(left: 12.0, right: 12.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'images/choose.svg',
                      height: 79,
                      width: 79,
                    ),

                    SizedBox(width: 15),

                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Usage of Masks, Gloves and Sanitizers', style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.bold
                          ),
                            softWrap: true,),
                          SizedBox(height: 10),
                          Text(
                            "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
                            style: GoogleFonts.inter(
                              fontSize: 10,
                            ),
                            softWrap: true,
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),

            SizedBox(height: 35,),

            Container(
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.only(left: 12.0, right: 12.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'images/price.svg',
                      height: 79,
                      width: 79,
                      color: Colors.black,
                    ),

                    SizedBox(width: 15),

                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Low-contact service experience', style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.bold
                          ),
                            softWrap: true,),
                          SizedBox(height: 10),
                          Text(
                            "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
                            style: GoogleFonts.inter(
                              fontSize: 10,
                            ),
                            softWrap: true,
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 115,),

            Container(
              width: double.infinity,
              child: Column(
                children: [
                  Text('HASSLE FREE', style: TextStyle(
                    color: Color(0xffC4C4C4),
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                  ),),
                  SizedBox(height: 6,),
                  Text('QUALITY SERVICE', style: TextStyle(
                    color: Color(0xffC4C4C4),
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                  ),),
                ],
              ),
            ),

            SizedBox(height: 40,),

            Text('V 1.0', style: TextStyle(
              color: Color(0xffC4C4C4),
              fontSize: 25,
            ),),

            SizedBox(height: 40,),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedNavIndex,
        onTap: (index) {
          setState(() {
            _selectedNavIndex = index;
          });
        },
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        elevation: 8,
        selectedLabelStyle: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.card_giftcard_outlined),
            activeIcon: Icon(Icons.card_giftcard),
            label: 'Rewards',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            activeIcon: Icon(Icons.shopping_bag),
            label: 'My Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today_outlined),
            activeIcon: Icon(Icons.calendar_today),
            label: 'Bookings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class CarouselItem {
  final String title;
  final String subtitle;
  final String image;
  final Color color;

  CarouselItem({
    required this.title,
    required this.subtitle,
    required this.image,
    required this.color,
  });
}

class ServiceItem {
  final String title;
  final IconData icon;

  ServiceItem({
    required this.title,
    required this.icon,
  });
}

class PopularServiceItem {
  final String title;
  final String image;
  final Color? backgroundColor;

  PopularServiceItem({
    required this.title,
    required this.image,
    this.backgroundColor,
  });
}

class CleaningServiceItem {
  final String title;
  final String image;
  final Color? backgroundColor;

  CleaningServiceItem({
    required this.title,
    required this.image,
    this.backgroundColor,
  });
}