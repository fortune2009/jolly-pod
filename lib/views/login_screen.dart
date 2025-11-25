import 'package:flutter/material.dart';
import 'package:jolly_podcast/views/podcast_list_screen.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../providers/auth_provider.dart';
import '../widgets/custom_input_field.dart';
import '../widgets/custom_button.dart';
import '../constants/app_colors.dart';
import '../constants/app_images.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneController = TextEditingController(text: '08114227399');
  final _passwordController = TextEditingController(text: 'Development@101');
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImages.loginBackground),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImages.sprinkleOverlay),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(24.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLogo(),
                  32.verticalSpace,
                  _buildTitle(),
                  28.verticalSpace,
                  _buildLoginForm(),
                  Spacer(flex: 2),

                  _buildLoginButton(),
                  2.verticalSpace,

                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Image.asset(
      AppImages.logo,
      height: 60.h,
    );
  }

  Widget _buildTitle() {
    return Text(
      'Welcome Back',
      style: GoogleFonts.nunito(
        fontSize: 28.sp,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryText,
      ),
    );
  }

  Widget _buildLoginForm() {
    return Column(
      children: [
        CustomInputField(
          label: 'Phone number',
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          // prefixIcon: Container(
          //   padding: EdgeInsets.all(12.w),
          //   child: Row(
          //     mainAxisSize: MainAxisSize.min,
          //     children: [
          //       Container(
          //         width: 24.w,
          //         height: 16.h,
          //         decoration: BoxDecoration(
          //           color: AppColors.primaryGreen,
          //           borderRadius: BorderRadius.circular(2.r),
          //         ),
          //         child: Center(
          //           child: Text(
          //             'NG',
          //             style: GoogleFonts.nunito(
          //               color: AppColors.primaryText,
          //               fontSize: 10.sp,
          //               fontWeight: FontWeight.bold,
          //             ),
          //           ),
          //         ),
          //       ),
          //       8.horizontalSpace,
          //       Icon(Icons.keyboard_arrow_down, color: AppColors.primaryText),
          //       8.horizontalSpace,
          //     ],
          //   ),
          // ),
        ),
        18.verticalSpace,
        CustomInputField(
          label: 'Password',
          controller: _passwordController,
          obscureText: _obscurePassword,
          suffixIcon: IconButton(
            icon: Icon(
              _obscurePassword ? Icons.visibility : Icons.visibility_off,
              color: AppColors.primaryText,
            ),
            onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
          ),
        ),
      ],
    );
  }

  Widget _buildLoginButton() {
    return Consumer<AuthProvider>(
      builder: (context, auth, child) {
        return Column(
          children: [
            if (auth.error != null) ...[
              Container(
                padding: EdgeInsets.all(12.w),
                margin: EdgeInsets.only(bottom: 16.h),
                decoration: BoxDecoration(
                  color: AppColors.errorColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(color: AppColors.errorColor),
                ),
                child: Text(
                  auth.error!,
                  style: GoogleFonts.nunito(
                    color: AppColors.errorColor,
                    fontSize: 14.sp,
                  ),
                ),
              ),
            ],
            CustomButton(
              text: 'Login',
              onPressed: () => _handleLogin(),
              isLoading: auth.isLoading,
              backgroundColor: AppColors.deepGreen,
            ),
          ],
        );
      },
    );
  }

  void _handleLogin() async {
    final auth = Provider.of<AuthProvider>(context, listen: false);
    await auth.login(_phoneController.text, _passwordController.text);

    if (auth.isAuthenticated && auth.error == null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => PodcastListScreen()),
      );
    }
  }
}
