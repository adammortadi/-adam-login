import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme.dart';
import '../widgets/app_input.dart';
import '../widgets/social_button.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  Offset _mousePosition = Offset.zero;
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 1024;

    return Scaffold(
      body: Center(
        child: Container(
          width: isMobile ? size.width * 0.9 : size.width * 0.7,
          height: 600,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              // Left Section
              Expanded(
                flex: 1,
                child: MouseRegion(
                  onEnter: (_) => setState(() => _isHovering = true),
                  onExit: (_) => setState(() => _isHovering = false),
                  onHover: (event) => setState(() => _mousePosition = event.localPosition),
                  child: Stack(
                    children: [
                      // Animated Gradient Blur
                      if (_isHovering)
                        AnimatedPositioned(
                          duration: const Duration(milliseconds: 100),
                          left: _mousePosition.dx - 250,
                          top: _mousePosition.dy - 250,
                          child: Container(
                            width: 500,
                            height: 500,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: AppColors.blurGradient,
                            ),
                          ).animate().fadeIn(),
                        ),
                      
                      // Form Content
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Sign in',
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.extrabold,
                              ),
                            ),
                            const SizedBox(height: 24),
                            
                            // Social Icons
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SocialButton(
                                  icon: FontAwesomeIcons.instagram,
                                  onPressed: () {},
                                ),
                                const SizedBox(width: 16),
                                SocialButton(
                                  icon: FontAwesomeIcons.linkedinIn,
                                  onPressed: () {},
                                ),
                                const SizedBox(width: 16),
                                SocialButton(
                                  icon: FontAwesomeIcons.facebookF,
                                  onPressed: () {},
                                ),
                              ],
                            ),
                            
                            const SizedBox(height: 16),
                            const Text(
                              'or use your account',
                              style: TextStyle(fontSize: 14, color: Colors.grey),
                            ),
                            const SizedBox(height: 32),
                            
                            const AppInput(placeholder: 'Email'),
                            const SizedBox(height: 16),
                            const AppInput(placeholder: 'Password', isPassword: true),
                            
                            const SizedBox(height: 16),
                            TextButton(
                              onPressed: () {},
                              child: const Text(
                                'Forgot your password?',
                                style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w300),
                              ),
                            ),
                            
                            const SizedBox(height: 24),
                            
                            // Sign In Button
                            SizedBox(
                              width: 150,
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.textPrimary,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Text('Sign In').animate(onPlay: (controller) => controller.repeat())
                                  .shimmer(duration: 2.seconds, color: Colors.white24),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              // Right Section (Image)
              if (!isMobile)
                Expanded(
                  flex: 1,
                  child: Container(
                    height: double.infinity,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: CachedNetworkImageProvider(
                          'https://images.pexels.com/photos/7102037/pexels-photo-7102037.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
                        ),
                        fit: BoxFit.cover,
                        opacity: 0.3,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
