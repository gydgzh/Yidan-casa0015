// Login screen – cyberpunk redesign. UI only; Firebase Auth wires in stage 3.

import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../shared/widgets/cyber_window.dart';
import '../../shared/widgets/glitch_background.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _isRegister = false;
  bool _obscure = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(
        backgroundColor: AppTheme.bg,
        title: const Text('ACCOUNT'),
      ),
      body: Stack(
        children: [
          const GlitchBackground(intensity: 1.4),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // ─── Branded header ────────────────────────────────
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 28),
                      decoration: BoxDecoration(
                        color: AppTheme.surface,
                        border: Border.all(
                          color: AppTheme.outlineBright,
                          width: 1.4,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.neonPink.withOpacity(.35),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: AppTheme.neonPink,
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      AppTheme.neonPink.withOpacity(.8),
                                  blurRadius: 24,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.radar_rounded,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'LOCALSCOPE',
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(
                                  letterSpacing: 4,
                                ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            '> SECURE TERMINAL ACCESS',
                            style: TextStyle(
                              color: AppTheme.softPink,
                              fontFamily: AppTheme.monoFont,
                              letterSpacing: 2,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    CyberWindow(
                      title: _isRegister
                          ? '> REGISTER_NEW_USER'
                          : '> LOGIN_PROMPT',
                      iconLeading: Icons.lock_rounded,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          TextFormField(
                            controller: _email,
                            decoration: const InputDecoration(
                              prefixIcon: Icon(Icons.email_outlined),
                              labelText: 'EMAIL',
                            ),
                            keyboardType: TextInputType.emailAddress,
                            validator: (v) => (v == null || !v.contains('@'))
                                ? 'Enter a valid email'
                                : null,
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _password,
                            obscureText: _obscure,
                            decoration: InputDecoration(
                              prefixIcon:
                                  const Icon(Icons.lock_outline_rounded),
                              labelText: 'PASSWORD',
                              suffixIcon: IconButton(
                                onPressed: () =>
                                    setState(() => _obscure = !_obscure),
                                icon: Icon(
                                  _obscure
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                ),
                              ),
                            ),
                            validator: (v) => (v == null || v.length < 6)
                                ? 'At least 6 characters'
                                : null,
                          ),
                          const SizedBox(height: 18),
                          FilledButton(
                            onPressed: () {
                              if (_formKey.currentState?.validate() ??
                                  false) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      '> AUTH MODULE ARRIVES IN STAGE 3',
                                    ),
                                  ),
                                );
                              }
                            },
                            child: Text(
                              _isRegister
                                  ? 'CREATE ACCOUNT'
                                  : 'SIGN IN',
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextButton(
                            onPressed: () =>
                                setState(() => _isRegister = !_isRegister),
                            child: Text(
                              _isRegister
                                  ? '« HAVE AN ACCOUNT? SIGN IN'
                                  : 'NEW HERE? CREATE ACCOUNT »',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
