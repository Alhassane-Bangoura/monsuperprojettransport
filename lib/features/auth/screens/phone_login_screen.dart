import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class PhoneLoginScreen extends StatefulWidget {
  const PhoneLoginScreen({super.key});

  @override
  State<PhoneLoginScreen> createState() => _PhoneLoginScreenState();
}

class _PhoneLoginScreenState extends State<PhoneLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _phoneController = TextEditingController();
  bool _isLogin = true;
  bool _obscurePassword = true;

  // Controllers pour l'inscription
  final _confirmPasswordController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isLogin ? 'Connexion' : 'Créer un compte'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text(
                _isLogin ? 'Connectez-vous' : 'Créez votre compte',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textDarkGray,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _isLogin 
                    ? 'Entrez vos informations pour vous connecter'
                    : 'Remplissez les informations pour créer votre compte',
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 30),
              
              // Champs pour l'inscription uniquement
              if (!_isLogin) ..._buildSignupFields(),
              
              // Email
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer votre email';
                  }
                  if (!value.contains('@')) {
                    return 'Email invalide';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Mot de passe
              TextFormField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  labelText: 'Mot de passe',
                  prefixIcon: const Icon(Icons.lock_outlined),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer votre mot de passe';
                  }
                  if (value.length < 6) {
                    return 'Le mot de passe doit contenir au moins 6 caractères';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Confirmation mot de passe (inscription uniquement)
              if (!_isLogin)
                TextFormField(
                  controller: _confirmPasswordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Confirmer le mot de passe',
                    prefixIcon: Icon(Icons.lock_outlined),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Veuillez confirmer votre mot de passe';
                    }
                    if (value != _passwordController.text) {
                      return 'Les mots de passe ne correspondent pas';
                    }
                    return null;
                  },
                ),
              if (!_isLogin) const SizedBox(height: 16),
              
              // Numéro de téléphone
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Numéro de téléphone',
                  prefixText: '+224 ',
                  prefixIcon: Icon(Icons.phone_outlined),
                  hintText: '123 456 789',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer votre numéro';
                  }
                  if (value.length < 9) {
                    return 'Numéro invalide';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),
              
              // Bouton principal
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _showVerificationMethodDialog();
                    }
                  },
                  child: Text(_isLogin ? 'Se connecter' : 'Créer le compte'),
                ),
              ),
              const SizedBox(height: 20),
              
              // Bouton pour basculer entre connexion et inscription
              Center(
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      _isLogin = !_isLogin;
                      _clearForm();
                    });
                  },
                  child: Text(
                    _isLogin 
                        ? 'Pas de compte ? Créer un compte'
                        : 'Déjà un compte ? Se connecter',
                    style: TextStyle(
                      color: AppTheme.primaryRoyalBlue,
                      fontWeight: FontWeight.w600,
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

  List<Widget> _buildSignupFields() {
    return [
      // Prénom
      TextFormField(
        controller: _firstNameController,
        decoration: const InputDecoration(
          labelText: 'Prénom',
          prefixIcon: Icon(Icons.person_outlined),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Veuillez entrer votre prénom';
          }
          return null;
        },
      ),
      const SizedBox(height: 16),
      
      // Nom
      TextFormField(
        controller: _lastNameController,
        decoration: const InputDecoration(
          labelText: 'Nom',
          prefixIcon: Icon(Icons.person_outlined),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Veuillez entrer votre nom';
          }
          return null;
        },
      ),
      const SizedBox(height: 16),
    ];
  }

  void _showVerificationMethodDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Code de vérification'),
          content: const Text('Comment souhaitez-vous recevoir votre code de vérification ?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _sendVerificationCode('SMS');
              },
              child: const Text('SMS'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _sendVerificationCode('WhatsApp');
              },
              child: const Text('WhatsApp'),
            ),
          ],
        );
      },
    );
  }

  void _sendVerificationCode(String method) {
    // Mock - Ici vous intégreriez l'envoi du code
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Code envoyé par $method au ${_phoneController.text}'),
        backgroundColor: AppTheme.accentGreen,
      ),
    );
    
    // Redirection vers la sélection de rôle (mock)
    Future.delayed(const Duration(seconds: 2), () {
      context.go('/role-selection');
    });
  }

  void _clearForm() {
    _emailController.clear();
    _passwordController.clear();
    _phoneController.clear();
    _confirmPasswordController.clear();
    _firstNameController.clear();
    _lastNameController.clear();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    _confirmPasswordController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    super.dispose();
  }
}