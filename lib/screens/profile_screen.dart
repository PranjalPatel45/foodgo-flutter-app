import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/app_colors.dart';
import '../core/snackbar.dart';
import '../core/validators.dart';
import '../services/order_history.dart';
import '../services/user_session.dart';
import '../widgets/profile_field.dart';
import 'login_screen.dart';
import 'order_history_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const _side = 19.0;
  static const _headerHeight = 170.0;
  static const _avatarSize = 110.0;

  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController(text: UserSession.name ?? 'Sophia Patel');
  final _email = TextEditingController(
    text: UserSession.email ?? 'sophiapatel@gmail.com',
  );
  final _address = TextEditingController(
    text: '123 Main St Apartment 4A,New York, NY',
  );
  final _password = TextEditingController(text: 'password1');

  bool _editing = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _address.dispose();
    _password.dispose();
    super.dispose();
  }

  void _onEditPressed() {
    if (!_editing) {
      setState(() => _editing = true);
      return;
    }
    if (!_formKey.currentState!.validate()) return;
    UserSession.name = _name.text.trim();
    UserSession.email = _email.text.trim();
    setState(() => _editing = false);
    showAppSnackBar(context, 'Profile updated', isError: false);
  }

  void _openOrderHistory() => Navigator.of(
    context,
  ).push(MaterialPageRoute(builder: (_) => const OrderHistoryScreen()));

  void _logout() {
    UserSession.clear();
    OrderHistory.clear();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  void _comingSoon() => showAppSnackBar(context, 'Coming soon', isError: false);

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Stack(
                children: [
                  _Header(height: _headerHeight + topInset),
                  Positioned(
                    top: topInset + 4,
                    left: 4,
                    right: 4,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          tooltip: 'Back',
                          icon: const Icon(
                            Icons.arrow_back_rounded,
                            color: Colors.white,
                          ),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        IconButton(
                          tooltip: 'Settings',
                          icon: const Icon(
                            Icons.settings_rounded,
                            color: Colors.white,
                          ),
                          onPressed: _comingSoon,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      top: _headerHeight + topInset - 30,
                    ),
                    child: Material(
                      color: Colors.white,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(30),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          _side,
                          _avatarSize / 2 + 30,
                          _side,
                          16,
                        ),
                        child: _buildForm(),
                      ),
                    ),
                  ),
                  Positioned(
                    top: _headerHeight + topInset - 30 - _avatarSize / 2,
                    left: 0,
                    right: 0,
                    child: const Center(child: _Avatar(size: _avatarSize)),
                  ),
                ],
              ),
            ),
          ),
          ColoredBox(color: Colors.white, child: _buildButtons()),
        ],
      ),
    );
  }

  Widget _buildForm() {
    final tileStyle = GoogleFonts.roboto(
      fontSize: 16,
      color: AppColors.textGrey,
    );

    return Form(
      key: _formKey,
      child: Column(
        children: [
          ProfileField(
            label: 'Name',
            controller: _name,
            editable: _editing,
            keyboardType: TextInputType.name,
            validator: Validators.name,
          ),
          const SizedBox(height: 24),
          ProfileField(
            label: 'Email',
            controller: _email,
            editable: _editing,
            keyboardType: TextInputType.emailAddress,
            validator: Validators.email,
          ),
          const SizedBox(height: 24),
          ProfileField(
            label: 'Delivery address',
            controller: _address,
            editable: _editing,
            keyboardType: TextInputType.streetAddress,
          ),
          const SizedBox(height: 24),
          ProfileField(
            label: 'Password',
            controller: _password,
            obscure: true,
            labelIcon: Icons.lock,
          ),
          const SizedBox(height: 28),
          const Divider(
            indent: 16,
            endIndent: 16,
            color: AppColors.fieldBorder,
          ),
          const SizedBox(height: 8),
          for (final (title, onTap) in [
            ('Payment Details', _comingSoon),
            ('Order history', _openOrderHistory),
          ])
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              title: Text(title, style: tileStyle),
              trailing: const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.textDark,
              ),
              onTap: onTap,
            ),
        ],
      ),
    );
  }

  Widget _buildButtons() {
    final label = GoogleFonts.roboto(fontSize: 16, fontWeight: FontWeight.w500);

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(_side, 8, _side, 20),
        child: Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 70,
                child: ElevatedButton.icon(
                  onPressed: _onEditPressed,
                  iconAlignment: IconAlignment.end,
                  icon: Icon(
                    _editing ? Icons.check_rounded : Icons.edit_note_rounded,
                  ),
                  label: Text(_editing ? 'Save Profile' : 'Edit Profile'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.buttonDark,
                    foregroundColor: Colors.white,
                    elevation: 6,
                    shadowColor: Colors.black38,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    textStyle: label,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: SizedBox(
                height: 70,
                child: OutlinedButton.icon(
                  onPressed: _logout,
                  iconAlignment: IconAlignment.end,
                  icon: const Icon(Icons.logout_rounded),
                  label: const Text('Log out'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary, width: 2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    textStyle: label,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    Widget burger(String asset) => Opacity(
      opacity: 0.35,
      child: Image.asset(asset, width: 130, fit: BoxFit.contain),
    );

    return SizedBox(
      height: height,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(gradient: AppColors.primaryGradient),
            ),
          ),
          Positioned(
            left: -40,
            bottom: -10,
            child: burger('assets/img/image 6.png'),
          ),
          Positioned(
            right: -40,
            bottom: -10,
            child: burger('assets/img/image 2.png'),
          ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [AppColors.cardShadow],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Image.asset('assets/img/Mask group.png', fit: BoxFit.cover),
      ),
    );
  }
}
