import 'package:deployslicksale/Screens/TabPages/navigator.dart';
import 'package:deployslicksale/Widgets/buttons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:deployslicksale/theme/colors.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

File? _profileImage;
String? _selectedAvatarAsset;

class OnboardingFlowPage extends StatefulWidget {
  const OnboardingFlowPage({Key? key}) : super(key: key);

  @override
  State<OnboardingFlowPage> createState() => _OnboardingFlowPageState();
}

class _OnboardingFlowPageState extends State<OnboardingFlowPage> {
  int _currentStep = 0;
  // total number of onboarding steps (0–6)
  final int maxStep = 6;

  String _fullName = 'Jonny Doe';
  // Store user’s inputs
  String _role = '';
  String _company = '';
  String _title = '';

  List<String> _selectedSkills = []; // turn to list
  String _selectedForward = '';
  String _industry = '';
  bool _customIndustry = false;
  String _customIndustryText = '';

  String _product = '';

  String _productInput = '';

  String? _errorMessage;
  final TextEditingController _productController = TextEditingController();
  final TextEditingController _companyController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();
  @override
  void dispose() {
    _productController.dispose();
    _companyController.dispose();
    _titleController.dispose();
    super.dispose();
  }

  // Helper to go to next step
  void _nextStep() {
    setState(() {
      _currentStep++;
    });
  }

  // Helper to go back one step
  void _prevStep() {
    if (_currentStep > 0) {
      setState(() {
        _errorMessage = null;
        _currentStep--;
      });
    }
  }

  // MAIN BUILD
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.currentBackground,
      // If _currentStep == 0 (landing), no back button
      // Otherwise, show a back arrow
      appBar: AppBar(
        elevation: 0,
        leading: _currentStep > 0
            ? IconButton(
                icon: const Icon(CupertinoIcons.back),
                onPressed: _prevStep,
              )
            : null,
        actions: [
          CupertinoButton(
            padding: EdgeInsets.zero,
            child: const Text('Skip',
                style: TextStyle(color: AppColors.testbrandStart)),
            onPressed: () {
              showCupertinoDialog(
                context: context,
                builder: (_) => CupertinoAlertDialog(
                  title: const Text('Skip onboarding?'),
                  content: const Text(
                      'Are you sure you want to skip setup and go to the dashboard?'),
                  actions: [
                    CupertinoDialogAction(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel',  style: TextStyle(color: AppColors.testbrandStart)),
                    ),
                    CupertinoDialogAction(
                      isDestructiveAction: true,
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => const TabPages()),
                        );
                      },
                      child: const Text('Skip', style: TextStyle(color: AppColors.testbrandStart)),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          //** PROGRESS INDICATOR   */
      Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: List.generate(maxStep + 1, (i) {
    bool isActive = i == _currentStep;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 10 : 6,
      height: isActive ? 10 : 6,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive
            ? AppColors.testbrandStart
            : Colors.transparent,
        border: Border.all(
          color: isActive
              ? AppColors.testbrandStart
              : Colors.grey.shade300,
          width: 1.5,
        ),
      ),
    );
  }),
),
          Expanded(child: _buildStepContent()),
        ],
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildLandingStep();
      case 1:
        return _buildIndustryStep();
      case 2:
        return _buildProductStep();
      case 3:
        return _buildRoleStep();
      case 4:
        return _buildForwardStep();
      case 5:
        return _buildSkillStep();
      case 6:
        return _buildProfilePictureStep();
      default:
        return _buildCompletionOrNextSteps();
    }
  }

  // STEP 0: Landing page
  Widget _buildLandingStep() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Example illustration (you can replace with your own image)
        const Icon(Icons.shopping_bag, size: 100, color: Colors.blueAccent),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 0.0),
          child: const Text(
            "SlickSale can customize practice to ensure you improve your selling ability drastically",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
        ),
        const SizedBox(height: 40),
        // buildGradientButton(gradient: gradient, text: text, onPressed: onPressed, border: border)
        //** INTRO PAGE - I MAY TURN INTO A  POPOVER */
        DecoratedBox(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.testbrandStart, width: 1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: CupertinoButton(
            color: Colors.transparent, sizeStyle: CupertinoButtonSize.medium,
            onPressed: _nextStep, // Move to next step
            child: const Text("Set up your profile",
                style: TextStyle(color: AppColors.testbrandStart)),
          ),
        ),
        SizedBox(height: 12),
        InkWell(
          onTap: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => const TabPages()));
          },
          child: Text(
            "Do this later",
            style: TextStyle(color: AppColors.testbrandStart),
          ),
        )
      ],
    );
  }

  // STEP 1: Choose an industry
  Widget _buildIndustryStep() {
    final bool industryValid = _industry.isNotEmpty || (_customIndustry && _customIndustryText.trim().isNotEmpty);
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 16),
                child: Text(
                  "Choose an industry below",
                  style:
                      TextStyle(fontSize: 28, color: AppColors.activeElements),
                ),
              ),
              if (_errorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      const Icon(CupertinoIcons.exclamationmark_triangle,
                          color: CupertinoColors.destructiveRed),
                      const SizedBox(width: 6),
                      Expanded(
                          child: Text(_errorMessage!,
                              style: const TextStyle(
                                  color: CupertinoColors.destructiveRed))),
                    ],
                  ),
                ),
              const SizedBox(height: 64),
              _buildIndustryOption("Financial", "Lending, insurance"),
              const SizedBox(height: 16),
              _buildIndustryOption("Technology", "Software, IT"),
              const SizedBox(height: 16),
              _buildIndustryOption("Real Estate", "etc"),
              const SizedBox(height: 16),
              _buildIndustryOption("Custom", "Enter a custom industry"),
            ],
          ),
        ),
        Positioned(
          bottom: 30,
          right: 30,
          child: FloatingActionButton(
            shape: const CircleBorder(),
            backgroundColor: industryValid ? AppColors.testbrandStart : CupertinoColors.inactiveGray,
            onPressed: industryValid
              ? () {
                  if (_industry.isEmpty && _customIndustryText.trim().isEmpty) {
                    setState(() { _errorMessage = 'Please select an industry'; });
                  } else {
                    if (_customIndustry) _industry = _customIndustryText.trim();
                    setState(() { _errorMessage = null; });
                    _nextStep();
                  }
                }
              : null,
            child: const Icon(CupertinoIcons.arrow_right, color: Colors.white),
          ),
        )
      ],
    );
  }

  // Helper for listing an industry option
  Widget _buildIndustryOption(String label, String subtitle) {
    bool isCustomSelected = label == "Custom" && _customIndustry;
    bool isSelected =
        (!isCustomSelected && _industry == label) || isCustomSelected;

    return Container(
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.primaryAction.withOpacity(0.1)
            : Colors.white,
        borderRadius: const BorderRadius.only(topRight: Radius.circular(36)),
        border:
            Border.all(width: 0.75, color: const Color.fromARGB(50, 0, 0, 0)),
      ),
      child: ListTile(
        subtitle: isCustomSelected
            ? TextField(
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: "Enter a custom industry",
                ),
                onChanged: (val) {
                  setState(() {
                    _customIndustryText = val;
                  });
                },
              )
            : Text(
                subtitle,
                style: const TextStyle(
                    color: AppColors.emphasizedText, fontSize: 18),
              ),
        title: Text(
          label,
          style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 20,
              color: AppColors.primaryAction),
        ),
        onTap: () {
          setState(() {
            if (label == "Custom") {
              _customIndustry = true;
              _industry = ''; // Wait until user types
            } else {
              _industry = label;
              _customIndustry = false;
              _customIndustryText = '';
            }
          });
        },
      ),
    );
  }

  // STEP 2: Choose a product
  Widget _buildProductStep() {
    final bool productValid = _productInput.trim().isNotEmpty;
    return Stack(
      children: [
        // Main content
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Choose a product",
                style: TextStyle(fontSize: 28, color: AppColors.activeElements),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _productController,
                onChanged: (val) {
                  setState(() {
                    _productInput = val;
                    if (_errorMessage != null) _errorMessage = null;
                  });
                },
                decoration: InputDecoration(
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  labelText: "Product",
                  labelStyle: const TextStyle(color: Colors.grey),
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(CupertinoIcons.mail),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(
                        color: Color.fromRGBO(9, 8, 8, 0.279), width: 0.35),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(
                        color: Color.fromRGBO(9, 8, 8, 0.597), width: 1),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (_errorMessage != null)
          Positioned(
            top: 56,
            left: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: CupertinoColors.systemGrey6,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(CupertinoIcons.exclamationmark_triangle, color: CupertinoColors.destructiveRed, size: 18),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(_errorMessage!, style: const TextStyle(color: CupertinoColors.destructiveRed)),
                  ),
                ],
              ),
            ),
          ),
        Positioned(
          bottom: 30,
          right: 30,
          child: FloatingActionButton(
            shape: const CircleBorder(),
            backgroundColor: productValid ? AppColors.testbrandStart : CupertinoColors.inactiveGray,
            onPressed: productValid
                ? () {
                    setState(() {
                      _product = _productInput.trim();
                      _productController.clear(); // Optional reset
                      _errorMessage = null;
                    });
                    _nextStep();
                  }
                : null,
            child: const Icon(CupertinoIcons.arrow_right, color: Colors.white),
          ),
        ),
      ],
    );
  }

  Widget _buildRoleStep() {
    final bool roleValid = _company.trim().isNotEmpty && _title.trim().isNotEmpty;
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "What role are you in currently?",
                style: TextStyle(fontSize: 28, color: AppColors.activeElements),
              ),
              const SizedBox(height: 32),
              TextField(
                controller: _companyController,
                onChanged: (val) {
                  setState(() {
                    _company = val;
                    if (_errorMessage != null) _errorMessage = null;
                  });
                },
                decoration: InputDecoration(
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  labelText: "Company",
                  labelStyle: const TextStyle(color: Colors.grey),
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(CupertinoIcons.mail),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(
                        color: Color.fromRGBO(9, 8, 8, 0.279), width: 0.35),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(
                        color: Color.fromRGBO(9, 8, 8, 0.597), width: 1),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _titleController,
                onChanged: (val) {
                  setState(() {
                    _title = val;
                    if (_errorMessage != null) _errorMessage = null;
                  });
                },
                decoration: InputDecoration(
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  labelText: "Title",
                  labelStyle: const TextStyle(color: Colors.grey),
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(CupertinoIcons.mail),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(
                        color: Color.fromRGBO(9, 8, 8, 0.279), width: 0.35),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(
                        color: Color.fromRGBO(9, 8, 8, 0.597), width: 1),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (_errorMessage != null)
          Positioned(
            top: 85,
            left: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: CupertinoColors.systemGrey6,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(CupertinoIcons.exclamationmark_triangle, color: CupertinoColors.destructiveRed, size: 18),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(_errorMessage!, style: const TextStyle(color: CupertinoColors.destructiveRed)),
                  ),
                ],
              ),
            ),
          ),
        Positioned(
          bottom: 30,
          right: 30,
          child: FloatingActionButton(
            shape: const CircleBorder(),
            backgroundColor: roleValid ? AppColors.testbrandStart : CupertinoColors.inactiveGray,
            onPressed: roleValid
                ? () {
                    setState(() {
                      _role = "$_company | $_title";
                      _companyController.clear();
                      _titleController.clear();
                      _errorMessage = null;
                    });
                    _nextStep();
                  }
                : null,
            child: const Icon(CupertinoIcons.arrow_right, color: Colors.white),
          ),
        ),
      ],
    );
  }

  Widget _buildForwardStep() {
    final skills = {
      "Product Knowledge": "Become -THE- trusted expert of your field",
      "Experience": "Get used to high stakes conversations",
      "Fear": "Come into every call fearlessly",
      "Skill": "Know what to say and when to say it",
    };
    final bool forwardValid = _selectedForward.isNotEmpty;

    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "What would you like to improve next?",
                style: TextStyle(fontSize: 28, color: AppColors.activeElements),
              ),
              const SizedBox(height: 32),
              ...skills.entries.map((entry) {
                final isSelected = _selectedForward == entry.key;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedForward = entry.key;
                      if (_errorMessage != null) _errorMessage = null;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primaryAction.withOpacity(0.1)
                          : Colors.white,
                      borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(36)),
                      border: Border.all(color: Colors.black12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(entry.key,
                            style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 20,
                                color: AppColors.primaryAction)),
                        const SizedBox(height: 4),
                        Text(entry.value,
                            style: const TextStyle(
                                color: AppColors.emphasizedText, fontSize: 18)),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
        if (_errorMessage != null)
          Positioned(
            top: 2,
            left: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: CupertinoColors.systemGrey6,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(CupertinoIcons.exclamationmark_triangle, color: CupertinoColors.destructiveRed, size: 18),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(_errorMessage!, style: const TextStyle(color: CupertinoColors.destructiveRed)),
                  ),
                ],
              ),
            ),
          ),
        Positioned(
          bottom: 30,
          right: 30,
          child: FloatingActionButton(
            shape: const CircleBorder(),
            backgroundColor: forwardValid ? AppColors.testbrandStart : CupertinoColors.inactiveGray,
            onPressed: forwardValid
                ? () {
                    setState(() {
                      _errorMessage = null;
                    });
                    _nextStep();
                  }
                : null,
            child: const Icon(CupertinoIcons.arrow_right, color: Colors.white),
          ),
        )
      ],
    );
  }

  Widget _buildSkillStep() {
    final skills = {
      "Influence": "Guide your prospect’s mind",
      "Objection-Handling": "Overcome blocks",
      "Qualifying": "Uncover needs & painpoints",
      "Closing": "Negotiate and win",
    };
    final bool skillsValid = _selectedSkills.isNotEmpty;

    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Choose the skills you'd like to improve on",
                style: TextStyle(fontSize: 28, color: AppColors.activeElements),
              ),
              const SizedBox(height: 32),
              ...skills.entries.map((entry) {
                final isSelected = _selectedSkills.contains(entry.key);
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      if (isSelected) {
                        _selectedSkills.remove(entry.key);
                      } else {
                        _selectedSkills.add(entry.key);
                      }
                      if (_errorMessage != null) _errorMessage = null;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primaryAction.withOpacity(0.1)
                          : Colors.white,
                      borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(36)),
                      border: Border.all(
                          color: isSelected
                              ? AppColors.primaryAction
                              : Colors.black12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(entry.key,
                            style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 22,
                                color: AppColors.primaryAction)),
                        const SizedBox(height: 4),
                        Text(entry.value,
                            style: const TextStyle(
                                color: AppColors.emphasizedText, fontSize: 20)),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
        if (_errorMessage != null)
          Positioned(
            top: 56,
            left: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: CupertinoColors.systemGrey6,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(CupertinoIcons.exclamationmark_triangle, color: CupertinoColors.destructiveRed, size: 18),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(_errorMessage!, style: const TextStyle(color: CupertinoColors.destructiveRed)),
                  ),
                ],
              ),
            ),
          ),
        Positioned(
          bottom: 30,
          right: 30,
          child: FloatingActionButton(
            shape: const CircleBorder(),
            backgroundColor: skillsValid ? AppColors.testbrandStart : CupertinoColors.inactiveGray,
            onPressed: skillsValid
                ? () {
                    setState(() {
                      _errorMessage = null;
                    });
                    _nextStep();
                  }
                : null,
            child: const Icon(CupertinoIcons.arrow_right, color: Colors.white),
          ),
        ),
        // No BACK button on Skill step
      ],
    );
  }

  Widget _buildProfilePictureStep() {
    final picker = ImagePicker();

    Future<void> _pickImage() async {
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        setState(() {
          _profileImage = File(pickedFile.path);
          _selectedAvatarAsset = null; // clear avatar selection
        });
      }
    }

    // Avatar asset list
    final List<String> defaultAvatars = [
      'assets/avatars/avatar1.png',
      'assets/avatars/avatar2.png',
      'assets/avatars/avatar3.png',
    ];

    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "Add a profile picture (optional)",
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.activeElements),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

              // Main Avatar Preview
              CircleAvatar(
                radius: 60,
                backgroundImage: _profileImage != null
                    ? FileImage(_profileImage!)
                    : _selectedAvatarAsset != null
                        ? AssetImage(_selectedAvatarAsset!) as ImageProvider
                        : null,
                backgroundColor: Colors.grey[300],
                child: (_profileImage == null && _selectedAvatarAsset == null)
                    ? const Icon(Icons.person, size: 60, color: Colors.white)
                    : null,
              ),

              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _pickImage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.testbrandStart,
                ),
                child: const Text("Choose Photo"),
              ),
              const SizedBox(height: 32),

              // Default Avatars Grid
              const Text(
                "Or choose an avatar:",
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                children: defaultAvatars.map((avatar) {
                  final isSelected = _selectedAvatarAsset == avatar;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedAvatarAsset = avatar;
                        _profileImage = null; // clear custom image
                      });
                    },
                    child: CircleAvatar(
                      radius: 32,
                      backgroundColor: isSelected
                          ? AppColors.primaryAction.withOpacity(0.2)
                          : Colors.grey[300],
                      child: CircleAvatar(
                        radius: 28,
                        backgroundImage: AssetImage(avatar),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
        if (_errorMessage != null)
          Positioned(
            top: 56,
            left: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: CupertinoColors.systemGrey6,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(CupertinoIcons.exclamationmark_triangle, color: CupertinoColors.destructiveRed, size: 18),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(_errorMessage!, style: const TextStyle(color: CupertinoColors.destructiveRed)),
                  ),
                ],
              ),
            ),
          ),
        // NEXT
        Positioned(
          bottom: 30,
          right: 30,
          child: FloatingActionButton(
            shape: const CircleBorder(),
            backgroundColor: AppColors.testbrandStart,
            onPressed: _nextStep,
            child: const Icon(CupertinoIcons.arrow_right, color: Colors.white),
          ),
        ),
        // No BACK button on ProfilePicture step
      ],
    );
  }

  // AFTER the final step
  Widget _buildCompletionOrNextSteps() {
    String _getSkillDescription(String skill) {
      switch (skill) {
        case "Influence":
          return "Mastered the art of guiding prospect's thought-processes";
        case "Objection-Handling":
          return "Master of lowering resistance and turning objections into revenue";
        case "Qualifying":
          return "Discovers the real pain points every time";
        case "Closing":
          return "Unstoppable negotiator - with clarity and control";
        default:
          return "Will improve in $skill";
      }
    }

    String _getForwardSummary() {
      switch (_selectedForward) {
        case "Product Knowledge":
          return "$_fullName, the trusted expert of $_industry";
        case "Experience":
          return "$_fullName, a calm force in high-stakes sales conversations";
        case "Fear":
          return "$_fullName, the fearless salesperson";
        case "Skill":
          return "$_fullName, a technician of timing — knowing what to say and when to say it";
        default:
          return "$_fullName, growing into a sharper seller";
      }
    }

    var _estimatedIncome;
    return SingleChildScrollView(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.only(left: 20.0, right: 20.0, top: 24.0),
          child: Column(
            children: [
              const Text(
                "You're all set!",
                style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppColors.activeElements),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

              // Avatar
              Row(
                spacing: 5,
                children: [
                  CircleAvatar(
                    radius: 45,
                    backgroundImage: _profileImage != null
                        ? FileImage(_profileImage!)
                        : _selectedAvatarAsset != null
                            ? AssetImage(_selectedAvatarAsset!) as ImageProvider
                            : null,
                    backgroundColor: Colors.grey[300],
                    child:
                        (_profileImage == null && _selectedAvatarAsset == null)
                            ? const Icon(Icons.person,
                                size: 45, color: Colors.white)
                            : null,
                  ),

                  const SizedBox(height: 16),

                  // Full Name & Role

                  Column(
                    children: [
                      if (_fullName.isNotEmpty)
                        Text(_fullName,
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w400)),
                      if (_role.isNotEmpty)
                        Text(_role, style: const TextStyle(fontSize: 18)),
                      Text("$_industry Industry: Selling $_product"),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 48),
              const Text(
                "Your AI blueprint is ready to shape who you’re becoming:",
                style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: AppColors.activeElements),
                textAlign: TextAlign.left,
              ),
              const SizedBox(height: 24),

              // 🔹 Checklist Summary Section 🔹
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🟢 Top Forward Fix
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.check_circle,
                          color: Colors.green, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _getForwardSummary(),
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // 🟢 List of Skills
                  ..._selectedSkills.map((skill) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.check_circle,
                              color: Colors.green, size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _getSkillDescription(skill),
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),

              const SizedBox(height: 24),

              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Your headline, checklist, etc.
                    HoldToConfirmButton(
                      onComplete: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const TabPages()),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
