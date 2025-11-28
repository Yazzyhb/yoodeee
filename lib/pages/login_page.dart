import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:google_mlkit_barcode_scanning/google_mlkit_barcode_scanning.dart';
import '../utils/constants.dart';
import '../services/auth_service.dart';
import 'home_page.dart';
import 'reset_password_page.dart';

class LoginPage extends StatefulWidget {//to swtitch between login modes and add text and verif status
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();//state object that will be responsible for the data change
}

class _LoginPageState extends State<LoginPage> {
  bool isLoginMode = true;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController fullNameController = TextEditingController();
  String errorMessage = '';
  String? selectedUniversity;
  XFile? studentCardImage;
  String verificationStatus = 'none';
  final ImagePicker _picker = ImagePicker();
  final AuthService _authService = AuthService();
  bool isLoading = false;

  final List<String> universities = [
    'Université d\'Alger 1',
    'Université d\'Alger 2',
    'Université d\'Alger 3',
    'USTHB',
    'École Nationale Polytechnique',
  ];

  @override

  void dispose() {
    emailController.dispose();//dispose is Called when widget is removed from the widget tree
    passwordController.dispose();
    fullNameController.dispose();
    super.dispose();
  }

//student Card Verification with OCR and QR code
  Future<void> verifyStudentCard(String imagePath) async {
    setState(() {
      verificationStatus = 'verifying';
      errorMessage = '';
    });

    try {
      final inputImage = InputImage.fromFilePath(imagePath);
      
      // Check for QR code
      final barcodeScanner = BarcodeScanner();
      final List<Barcode> barcodes = await barcodeScanner.processImage(inputImage);
      await barcodeScanner.close();
      
      if (barcodes.isNotEmpty) {
        setState(() {
          verificationStatus = 'verified';
        });
        return;
      }
      
      // Check for text keywords
      final textRecognizer = TextRecognizer();
      final RecognizedText recognizedText = await textRecognizer.processImage(inputImage);
      String extractedText = recognizedText.text.toLowerCase();
      await textRecognizer.close();
      
      bool isValid = extractedText.contains('étudiant') ||
                     extractedText.contains('student') ||
                     extractedText.contains('université') ||
                     extractedText.contains('university') ||
                     extractedText.contains('carte') ||
                     extractedText.contains('card') ||
                     extractedText.contains('طالب') ||
                     extractedText.contains('جامعة') ||
                     extractedText.contains('بطاقة') ||
                     extractedText.contains('طالبة');
      
      if (isValid) {
        setState(() {
          verificationStatus = 'verified';
        });
      } else {
        setState(() {
          verificationStatus = 'none';
          errorMessage = 'Carte non valide. Veuillez scanner une carte d\'étudiant.';
        });
      }
    } catch (e) {
      setState(() {
        verificationStatus = 'none';
        errorMessage = 'Erreur lors de la vérification: ${e.toString()}';
      });
    }
  }

  Future<void> openScanner() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
      );
      if (image != null) {
        setState(() {
          studentCardImage = image;
        });
        await verifyStudentCard(image.path);
      }
    } catch (e) {
      print('Erreur camera: $e');
      setState(() {
        errorMessage = 'Impossible d\'ouvrir la caméra';
      });
    }
  }

  Future<void> pickFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
      );
      if (image != null) {
        setState(() {
          studentCardImage = image;
        });
        await verifyStudentCard(image.path);
      }
    } catch (e) {
      print('Erreur: $e');
      setState(() {
        errorMessage = 'Erreur lors de la sélection de l\'image';
      });
    }
  }

  Future<void> handleLogin() async {
    setState(() {
      errorMessage = '';
      isLoading = true;
    });

    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      setState(() {
        errorMessage = 'Veuillez remplir tous les champs';
        isLoading = false;
      });
      return;
    }

    final result = await _authService.signIn(
      email: emailController.text.trim(),
      password: passwordController.text,
    );

    setState(() => isLoading = false);

    if (result['success']) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    } else {
      setState(() => errorMessage = result['message']);
    }
  }

  Future<void> handleSignup() async {
    setState(() {
      errorMessage = '';
      isLoading = true;
    });

    if (fullNameController.text.isEmpty ||
        selectedUniversity == null ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty ||
        verificationStatus != 'verified') {
      setState(() {
        errorMessage = 'Veuillez remplir tous les champs et vérifier votre carte';
        isLoading = false;
      });
      return;
    }

    final result = await _authService.signUp(
      email: emailController.text.trim(),
      password: passwordController.text,
      fullName: fullNameController.text.trim(),
      university: selectedUniversity!,
    );

    setState(() => isLoading = false);

    if (result['success']) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    } else {
      setState(() => errorMessage = result['message']);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,//no shoadow
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.black),
          onPressed: () {
            Navigator.pop(context);// to return to welcome page
          },
        ),
      ),



      body: SingleChildScrollView(//makes the entire page scroll
        child: Padding(
          padding: const EdgeInsets.all(24.0),//24px padding in the whole page
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,//centers everything horizontally
            children: [
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,//centers vertically
                children: [
                  Icon(
                    Icons.restaurant_menu,
                    size: 40,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'YOODEE',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),

              
              const SizedBox(height: 8),
              const Text(
                'Ton repas, ton mood, ta vie d\'étudiant.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),






              //connexion/inscription switch
              const SizedBox(height: 40),
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey[200],//grey container
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(//each one takes 50%
                        onTap: () {
                          setState(() {
                            isLoginMode = true;
                            errorMessage = '';
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: isLoginMode ? AppColors.primary : Colors.transparent,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            'Connexion',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: isLoginMode ? AppColors.white : AppColors.black,
                            ),
                          ),
                        ),
                      ),
                    ),


                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            isLoginMode = false;
                            errorMessage = '';
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: !isLoginMode ? AppColors.primary : Colors.transparent,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            'Inscription',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: !isLoginMode ? AppColors.white : AppColors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),


              const SizedBox(height: 40),
              if (!isLoginMode) ...[
                TextField(
                  controller: fullNameController,
                  decoration: InputDecoration(
                    labelText: 'Nom Complet',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.person_outline),
                  ),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: selectedUniversity,
                  decoration: InputDecoration(
                    labelText: 'Université',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.school_outlined),
                  ),
                  items: universities.map((String university) {
                    return DropdownMenuItem<String>(
                      value: university,
                      child: Text(university),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedUniversity = newValue;
                    });
                  },
                ),
                const SizedBox(height: 16),
              ],
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  hintText: 'Votre.email@gmail.com',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.email_outlined),
                ),
                keyboardType: TextInputType.emailAddress,//email opt keyboard
                textInputAction: TextInputAction.done,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Mot de passe',
                  hintText: !isLoginMode ? 'Min 8 car., 1 maj., 1 chiffre, 1 spécial' : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.lock_outline),
                ),
              ),
              if (isLoginMode) ...[
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () async {
                      final email = TextEditingController();
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Mot de passe oublié'),
                          content: TextField(
                            controller: email,
                            decoration: const InputDecoration(labelText: 'Email'),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Annuler'),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                if (email.text.isEmpty) return;
                                Navigator.pop(context);
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ResetPasswordPage(email: email.text),
                                  ),
                                );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Code envoyé à votre email')),
                                );
                              },
                              child: const Text('Continuer'),
                            ),
                          ],
                        ),
                      );
                    },
                    child: Text('Mot de passe oublié ?', style: TextStyle(color: AppColors.primary)),
                  ),
                ),
              ],
              if (!isLoginMode) ...[
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: openScanner,
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.primary,
                        width: 2,
                        style: BorderStyle.solid,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.camera_alt_outlined,
                          size: 48,
                          color: AppColors.primary,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Scanner votre carte d\'étudiant',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: verificationStatus == 'verifying' ? null : pickFromGallery,
                  icon: const Icon(Icons.photo_library),
                  label: const Text('Télécharger depuis la galerie'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: BorderSide(color: AppColors.primary),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                if (verificationStatus == 'verifying')
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.orange[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.primary, width: 2),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Vérification...',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                if (verificationStatus == 'verified')
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.green[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.green, width: 2),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: 24,
                          ),
                          SizedBox(width: 12),
                          Text(
                            'Carte vérifiée !',
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
              if (errorMessage.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Text(
                    errorMessage,
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 14,
                    ),
                  ),
                ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isLoading || (!isLoginMode && verificationStatus != 'verified')
                      ? null
                      : (isLoginMode ? handleLogin : handleSignup),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : Text(
                          isLoginMode ? 'Se connecter' : 'S\'inscrire',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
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
