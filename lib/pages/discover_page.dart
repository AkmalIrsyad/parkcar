import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:parkcar/theme/app_pallete.dart';

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: bottomNavigationBar(),
      body: const SingleChildScrollView(child: Column()),
    );
  }

  BottomNavigationBar bottomNavigationBar() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppPallete.white,
      selectedItemColor: AppPallete.colorPrimary,
      unselectedItemColor: AppPallete.colorGray,
      showUnselectedLabels: true,
      selectedLabelStyle: GoogleFonts.plusJakartaSans(
        fontSize: 12,
        fontWeight: FontWeight.bold,
      ),
      unselectedLabelStyle: GoogleFonts.plusJakartaSans(
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      items: [
        bottomNavigationBarItem(
          icon: 'assets/svgs/discover.svg',
          label: 'Discover',
        ),
        bottomNavigationBarItem(
          icon: 'assets/svgs/orders.svg',
          label: 'Discover',
        ),
        bottomNavigationBarItem(
          icon: 'assets/svgs/wallet.svg',
          label: 'Discover',
        ),
        bottomNavigationBarItem(
          icon: 'assets/svgs/setting.svg',
          label: 'Discover',
        ),
      ],
    );
  }

  BottomNavigationBarItem bottomNavigationBarItem({
    required String label,
    required String icon,
  }) {
    return BottomNavigationBarItem(
      icon: SvgPicture.asset(
        icon,
        colorFilter: ColorFilter.mode(AppPallete.colorGray, BlendMode.srcIn),
      ),
      activeIcon: SvgPicture.asset(
        icon,
        colorFilter: ColorFilter.mode(AppPallete.colorPrimary, BlendMode.srcIn),
      ),
      label: label,
    );
  }
}
