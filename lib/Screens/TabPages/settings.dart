import 'package:deployslicksale/Widgets/buttons.dart';
import 'package:deployslicksale/theme/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

// Import your new pages if placed in separate files:
// import 'profile_settings.dart';
// import 'ai_simulation_settings.dart';
// import 'data_usage_page.dart';
// import 'privacy_policy_page.dart';
// import 'support_page.dart';
// import 'about_slicksale_page.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
     backgroundColor: AppColors.currentBackground,
   
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [ SizedBox(height: 16,),
              // ===================== Account Section =====================
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text( 
                    "Account",
                    style: TextStyle( color: CupertinoColors.label, decoration: TextDecoration.none,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  decoration: BoxDecoration(
                    color: CupertinoColors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      _buildSettingsItem(
                        title: "Profile",
                        subtitle: "Update your details",
                        onTap: () {
                          Navigator.of(context).push(
                            CupertinoPageRoute(
                              builder: (_) => const ProfileSettingsPage(),
                            ),
                          );
                        },
                      ),
                      const Divider(height: 1, thickness: 0.5),
                      _buildSettingsItem(
                        title: "Sign Out",
                        onTap: () {
                        showSignOutActionSheet(context);
                        },
                      ),
                    ],
                  ),
                ),
              ),
               SizedBox(height: 16,),
              // ===================== Preferences Section =====================
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Preferences",
                    style: TextStyle( color: CupertinoColors.label, decoration: TextDecoration.none,
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  decoration: BoxDecoration(
                    color: CupertinoColors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      _buildSwitchSettingsItem(
                        title: "Notifications",
                        value: _notificationsEnabled,
                        onChanged: (value) {
                          setState(() {
                            _notificationsEnabled = value;
                          });
                        },
                      ),
                      const Divider(height: 1, thickness: 0.5),
                      _buildSwitchSettingsItem(
                        title: "Dark Mode",
                        value: _darkModeEnabled,
                        onChanged: (value) {
                          setState(() {
                            _darkModeEnabled = value;
                          });
                        },
                      ),
                      const Divider(height: 1, thickness: 0.5),
                      _buildSettingsItem(
                        title: "AI Simulation Mode",
                        subtitle: "Practice vs. Training",
                        onTap: () {
                          Navigator.of(context).push(
                            CupertinoPageRoute(
                              builder: (_) => const AISimulationSettingsPage(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
               SizedBox(height: 16,),
              // ===================== About Section (Data Usage & Privacy) =====================
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "About",
                    style: TextStyle( color: CupertinoColors.label, decoration: TextDecoration.none,
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  decoration: BoxDecoration(
                    color: CupertinoColors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      _buildSettingsItem(
                        title: "App Review",
                        subtitle: "Leave us a review on the App Store",
                        onTap: () {
                          Navigator.of(context).push(
                            CupertinoPageRoute(
                              builder: (_) => const AppReviewTab(),
                            ),
                          );
                        },
                      ),
                      const Divider(height: 1, thickness: 0.5),
                      _buildSettingsItem(
                        title: "Privacy Policy",
                        onTap: () {
                          Navigator.of(context).push(
                            CupertinoPageRoute(
                              builder: (_) => const PrivacyPolicyPage(),
                            ),
                          );
                        },
                      ),
                      const Divider(height: 1, thickness: 0.5),
                      _buildSettingsItem(
                        title: "Support",
                        onTap: () {
                          Navigator.of(context).push(
                            CupertinoPageRoute(
                              builder: (_) => const SupportPage(),
                            ),
                          );
                        },
                      ),
                      const Divider(height: 1, thickness: 0.5),
                      _buildSettingsItem(
                        title: "About SlickSale",
                        onTap: () {
                          Navigator.of(context).push(
                            CupertinoPageRoute(
                              builder: (_) => const AboutSlickSalePage(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable settings item with optional subtitle.
  Widget _buildSettingsItem({
    required String title,
    String? subtitle,
    VoidCallback? onTap,
  }) {
    return CupertinoButton(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      onPressed: onTap,
      color: CupertinoColors.white,
      pressedOpacity: 0.6,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Title & Subtitle Column
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  color: CupertinoColors.black,
                ),
              ),
              if (subtitle != null)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: CupertinoColors.systemGrey,
                    ),
                  ),
                ),
            ],
          ),
          const Icon(
            CupertinoIcons.right_chevron,
            color: CupertinoColors.systemGrey,size: 16,
          ),
        ],
      ),
    );
  }

  // Reusable settings item with a switch.
  Widget _buildSwitchSettingsItem({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return CupertinoButton(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
      onPressed: () {
        onChanged(!value);
      },
      color: CupertinoColors.white,
      pressedOpacity: 0.6,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              color: CupertinoColors.black,
            ),
          ),
          CupertinoSwitch(
            value: value,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

// ===================== Settings Pages =====================


class ProfileSettingsPage extends StatefulWidget {
  const ProfileSettingsPage({Key? key}) : super(key: key);

  @override
  _ProfileSettingsPageState createState() => _ProfileSettingsPageState();
}

class _ProfileSettingsPageState extends State<ProfileSettingsPage> {
  final _firstNameCtrl = TextEditingController();
  final _lastNameCtrl  = TextEditingController();
  final _emailCtrl     = TextEditingController();
  final _phoneCtrl     = TextEditingController();
  final _companyCtrl   = TextEditingController();
  final _titleCtrl     = TextEditingController();
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    // TODO: load your user’s existing values here
    // _firstNameCtrl.text = …
  }

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _companyCtrl.dispose();
    _titleCtrl.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    setState(() => _isSaving = true);
    try {
      // TODO: call your API / AuthService.updateProfile(...)
      await Future.delayed(const Duration(seconds: 1));
      // show success
      if (mounted) {await showCupertinoDialog(
        context: context,
        builder: (savecontext) => CupertinoAlertDialog(
          title: const Text('Saved'),
          content: const Text('Your profile has been updated.'),
          actions: [
            CupertinoDialogAction(
              child: const Text('OK'),
              onPressed: () { Navigator.pop(context);
              Navigator.pop(savecontext);}
            )
          ],
        ),
      );}
    } finally {
      setState(() => _isSaving = false); //put this after api call when you do it
    }
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold( backgroundColor: AppColors.currentBackground,
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Profile'),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: _isSaving ? null : _saveProfile,
          child: _isSaving
              ? const CupertinoActivityIndicator()
              : const Text('Save'),
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 16),
          child: Column(
            children: [
              CupertinoFormSection.insetGrouped(backgroundColor:AppColors.currentBackground,
              // CupertinoColors.systemBackground.resolveFrom( context),
                header: const Text('Name'),
                children: [
                  CupertinoTextFormFieldRow(
                    controller: _firstNameCtrl,
                    prefix: const Text('First'),
                    placeholder: 'John',
                  ),
                  CupertinoTextFormFieldRow(
                    controller: _lastNameCtrl,
                    prefix: const Text('Last'),
                    placeholder: 'Appleseed',
                  ),
                ],
              ),
                CupertinoFormSection.insetGrouped(backgroundColor: AppColors.currentBackground,
                header: const Text('Work'),
                children: [
                  CupertinoTextFormFieldRow(
                    controller: _companyCtrl,
                    prefix: const Text('Company'),
                    placeholder: 'Acme Inc.',
                  ),
                  CupertinoTextFormFieldRow(
                    controller: _titleCtrl,
                    prefix: const Text('Job Title'),
                    placeholder: 'Sales Manager',
                  ),
                   CupertinoTextFormFieldRow(
                    controller: _titleCtrl,
                    prefix: const Text('Industry'),
                    placeholder: 'Real Estate',
                  ),
                ],
              ),
              CupertinoFormSection.insetGrouped(backgroundColor: AppColors.currentBackground,
                header: const Text('Contact'),
                children: [
                  CupertinoTextFormFieldRow(
                    controller: _emailCtrl,
                    prefix: const Text('Email'),
                    placeholder: 'you@domain.com',
                    keyboardType: TextInputType.emailAddress,
                    
                  ),
                      CupertinoTextFormFieldRow(
                    controller: _phoneCtrl,
                    prefix: const Text('Phone'),
                    placeholder: '(123) 456-7890',
                    keyboardType: TextInputType.phone,
                  ),
                ],
              ),
              // …add more sections (Company, Phone, etc.) as needed
            ],
          ),
        ),
      ),
    );
  }
}

class AISimulationSettingsPage extends StatelessWidget {
  const AISimulationSettingsPage({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text("AI Simulation Mode"),
      ),
      child: SafeArea(
        child: Center(
          child: Text(
            "Customize your AI simulation settings here.",
            style: CupertinoTheme.of(context).textTheme.textStyle,
          ),
        ),
      ),
    );
  }
}

class AppReviewTab extends StatelessWidget {
  const AppReviewTab({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      // Navigation title is "About" as requested.
      navigationBar: const CupertinoNavigationBar(
        middle: Text("About"),
      ),
      child: SafeArea(
        child: Center(
          child: Text(
            "Probably replace this page with a popup to link to app store for review",
            style: CupertinoTheme.of(context).textTheme.textStyle,
          ),
        ),
      ),
    );
  }
}



class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      // Navigation title as "About"
      navigationBar: const CupertinoNavigationBar(
        middle: Text("About"),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Text(
            "Privacy Policy\n\nYour privacy is important to us. [Place your detailed privacy policy here.]",
            style: CupertinoTheme.of(context).textTheme.textStyle,
          ),
        ),
      ),
    );
  }
}

class SupportPage extends StatelessWidget {
  const SupportPage({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text("Support"),
      ),
      child: SafeArea(
        child: Center(
          child: Text(
            "Contact support or provide feedback here.",
            style: CupertinoTheme.of(context).textTheme.textStyle,
          ),
        ),
      ),
    );
  }
}

class AboutSlickSalePage extends StatelessWidget {
  const AboutSlickSalePage({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text("About SlickSale"),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Text(
            "SlickSale is your AI-powered sales simulation tool. [Add more detailed information about SlickSale here.]",
            style: CupertinoTheme.of(context).textTheme.textStyle,
          ),
        ),
      ),
    );
  }
}