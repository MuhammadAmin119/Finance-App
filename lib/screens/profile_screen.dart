import 'package:finance_app/color/app_colors.dart';
import 'package:finance_app/screens/login_screen.dart';
import 'package:finance_app/services/storage_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.green,
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  height: MediaQuery.of(context).size.height * 0.8,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: Column(
                      children: [
                        SizedBox(height: 85),
                        Text(
                          'MuhmmadAmin', // StorageService.malumotOqish('name').toString(),
                          style: GoogleFonts.poppins(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '+998 95 123 45 67', // StorageService.malumotOqish('number').toString(),
                          style: GoogleFonts.poppins(fontSize: 18),
                        ),
                        Spacer(),
                        InkWell(
                          onTap: () {},
                          child: Profile(
                            text: 'Edit Profile',
                            icon: 'assets/icons/edit_profile.svg',
                            color: AppColors.green,
                          ),
                        ),
                        InkWell(
                          onTap: () {},
                          child: Profile(
                            text: 'Security',
                            icon: 'assets/icons/security.svg',
                            color: AppColors.green,
                          ),
                        ),
                        InkWell(
                          onTap: () {},
                          child: Profile(
                            text: 'Settings',
                            icon: 'assets/icons/settings.svg',
                            color: AppColors.green,
                          ),
                        ),
                        InkWell(
                          onTap: () {},
                          child: Profile(
                            text: 'Help',
                            icon: 'assets/icons/help.svg',
                            color: AppColors.green,
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            StorageService.malumotOchirish('email');
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginScreen(),
                              ),
                              (_) => false,
                            );
                          },
                          child: Profile(
                            text: 'Logout',
                            icon: 'assets/icons/edit_profile.svg',
                            color: AppColors.green,
                          ),
                        ),
                        // IconButton(
                        //   onPressed: () {
                        //     StorageService.malumotOchirish('email');
                        //     Navigator.pushAndRemoveUntil(
                        //       context,
                        //       MaterialPageRoute(
                        //         builder: (context) => LoginScreen(),
                        //       ),
                        //       (_) => false,
                        //     );
                        //   },
                        //   icon: Icon(Icons.logout),
                        // ),
                        SizedBox(height: 50),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: MediaQuery.sizeOf(context).width * 0.4,
            top: 100,
            width: 120,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(80),
              child: Image.network(
                'https://images.unsplash.com/flagged/photo-1573740144655-bbb6e88fb18a?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                height: 120,
                width: 120,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress != null) {
                    return CircularProgressIndicator();
                  } else {
                    return SizedBox();
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Profile extends StatelessWidget {
  const Profile({
    super.key,
    required this.text,
    required this.icon,
    required this.color,
  });
  final String text;
  final String icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: ListTile(
        leading: Container(
          height: 40,
          width: 40,
          color: color,
          child: SvgPicture.asset(icon),
        ),
        title: Text(text),
      ),
    );
  }
}
