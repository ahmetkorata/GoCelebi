import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}
class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  // Tailwind-like palette from the HTML
  static const Color _primary = Color(0xFF13A4EC);
  static const Color _bgLight = Color(0xFFF6F7F8);
  static const Color _bgDark = Color(0xFF101C22);
  static const Color _textLight = Color(0xFF101C22);
  static const Color _textDark = Color(0xFFF6F7F8);
  static const Color _subtleLight = Color(0xFF6B7280);
  static const Color _subtleDark = Color(0xFF9CA3AF);
  static const Color _inputLight = Color(0xFFE5E7EB);
  static const Color _inputDark = Color(0xFF1F2937);
  static const Color _primaryFocused = Color.fromARGB(128, 19, 164, 236); // 0.5 opacity
  void _submit() {
    final email = _emailController.text.trim();
    // Placeholder action; wire this to your auth flow.
    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your email.')),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Continue with: $email')),
    );
  }
  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color bg = isDark ? _bgDark : _bgLight;
    final Color text = isDark ? _textDark : _textLight;
    final Color subtle = isDark ? _subtleDark : _subtleLight;
    final Color inputFill = isDark ? _inputDark : _inputLight;
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header with help icon aligned to end
            Padding(
              padding: const EdgeInsets.all(16),
              child: Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.help_outline, color: text, size: 28),
                  tooltip: 'Help',
                ),
              ),
            ),
              // Main content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 420),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Welcome to GoCelebi',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: text,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Enter your email to sign in or create an account',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: subtle,
                          ),
                        ),
                        const SizedBox(height: 24),
                        // Email field
                        TextField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          autofillHints: const [AutofillHints.email],
                          decoration: InputDecoration(
                            hintText: 'Email',
                            hintStyle: TextStyle(color: subtle),
                            filled: true,
                            fillColor: inputFill,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 16,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: _primaryFocused,
                                width: 2,
                              ),
                            ),
                          ),
                          style: TextStyle(color: text, fontSize: 16),
                        ),
                        const SizedBox(height: 16),
                        // Continue button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _primary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                vertical: 14,
                                horizontal: 16,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: _submit,
                            child: const Text(
                              'Continue',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Footer
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: TextStyle(fontSize: 12, color: subtle),
                      children: [
                        const TextSpan(text: 'By continuing, you agree to our '),
                        TextSpan(
                          text: 'Terms of Service',
                          style: const TextStyle(
                            color: _primary,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                          ),
                          recognizer: TapGestureRecognizer()..onTap = () {},
                        ),
                        const TextSpan(text: ' and '),
                        TextSpan(
                          text: 'Privacy Policy',
                          style: const TextStyle(
                            color: _primary,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                          ),
                          recognizer: TapGestureRecognizer()..onTap = () {},
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 384), // ~max-w-sm
                      child: AspectRatio(
                        aspectRatio: 1.4,
                        child: isDark
                            ? Image.network(
                                'https://lh3.googleusercontent.com/aida-public/AB6AXuD_w_rptMCF_3LEw7EtaG_wYOuFV_bZPCCjbwxLClVlgGJICnalzBnCWvv711p0bo2RPAdLpAhSilwygrIzyJlj1HFqoUepjmCkmsfCVi7SxLy4CbwTTdTYd3oJIxZy6PhBVJFYwxpGllSPVtTJNcyUUWv7VH7eF9MeH1DKybcuzAmQ3bZ-Al44P2-SebkxEmrvam9-xWq1cZxyscve71gyf2VJAAcPlbNgIOE8rT-oswrZpejku9nShJGr_90x1dfGkkrDUq4XTGUk',
                                fit: BoxFit.contain,
                              )
                            : Image.network(
                                'https://lh3.googleusercontent.com/aida-public/AB6AXuAYix3-zSN8lespZeEynxOvCJAoGOBDMF5wWxmyS1zIajHxGxu6A6m0POUuUWjZCun6DXiAGeyTCKNJQo-5vVKsPNqJYLSOOMzmVyWyswmuBrKnaWi-p5_obVTpAMf11biT_4otmjLDWNXmgGLetrVtDXisV14Nj4LPeaOarp8Qz_-S_k3egPu0kqu9t43ODlT3i0BpVzf9ttgwXQyKaTxjgDWdhhwyeEvFDUS-LCpnPhUSgGl-tJHKptPhkbfsQYy0laOBvS1VINW9',
                                fit: BoxFit.contain,
                              ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}