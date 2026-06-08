import 'package:tailor_app/Src/App/util/Imports/imports.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    ItemsModel.items[1] = ItemsModel.items[1].copyWith(title: 'El Modiste');
    // ItemsModel.items[1] = ItemsModel.item01.first.copywrite();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.lightcolorstheme.onSecondary,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              expandedHeight: 100.h,
              // stretch: true,
              scrolledUnderElevation: 0,
              automaticallyImplyLeading: false,
              backgroundColor: Appcolors.lightcolorstheme.primary,
              // toolbarHeight: 70.h,
              // floating: true,//appbar can move when floating is true
              // pinned: true, //appbar cannot move when pinned is true
              title: Row(
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Image.asset(
                        'assets/machineImage.png',
                        width: 120.w,
                        height: 95.h,
                      ),
                      Positioned(
                        left: 97,
                        top: 20,
                        child: RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: ' CallMe\n',
                                style: GoogleFonts.abel(
                                  color: Colors.black,
                                  fontSize: 26.sp,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              TextSpan(
                                text: ' TAILOR',
                                style: GoogleFonts.changaOne(
                                  color: Colors.black,
                                  fontSize: 26.sp,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              actions: [
                Image.asset(
                  'assets/notifications.png',
                  width: 30.w,
                  fit: BoxFit.cover,
                ),
                SizedBox(width: 10.w),
              ],
            ),
          ];
        },
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: WalletContainer()),
            SliverToBoxAdapter(child: SizedBox(height: 80.h)),
            SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Penjahit Rekomendasi',
                    style: GoogleFonts.titilliumWeb(
                      fontWeight: FontWeight.bold,
                      fontSize: 18.sp,
                    ),
                  ),
                  Text(
                    'Lihat Semua',
                    style: GoogleFonts.titilliumWeb(
                      fontWeight: FontWeight.w500,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ).paddingHori(12.w),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 15.h)),
            SliverToBoxAdapter(
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: ItemsModel.items.length,
                itemBuilder: (context, index) {
                  final item = ItemsModel.items[index];
                  return ProfileContainer(
                    imagepath: item.image,
                    text: item.title,
                    rating: item.rating,
                  ).paddingOnly(left: 12.w, bottom: 5.h).inkonTap(() {
                    context.pushto(ClientProfileScreen(item: item));
                  });
                },
              ).sizebox(180.h, 0),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 20.h)),
            SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Berita Terkini',
                    style: GoogleFonts.titilliumWeb(
                      fontWeight: FontWeight.bold,
                      fontSize: 18.sp,
                    ),
                  ),
                  Text(
                    'Lihat Semua',
                    style: GoogleFonts.titilliumWeb(
                      fontWeight: FontWeight.w500,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ).paddingHori(12.w),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 20.h)),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 180.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: ItemsModel.item01.length,
                  itemBuilder: (context, index) {
                    final item = ItemsModel.item01[index];
                    return ProductContainer(
                      imagepath: item.image,
                      text01: item.title,
                      text02: item.subtitle,
                    ).paddingOnly(left: 12.w, bottom: 5.h).inkonTap(() {
                      context.pushto(ProductDetailsScreen(item: item));
                    });
                  },
                ),
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 30.h)),
          ],
        ),
      ),
    );
  }
}
