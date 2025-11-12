import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/auth_controller.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final usernameOrEmailC = TextEditingController();
  final passwordC = TextEditingController();

  @override
  void dispose() {
    usernameOrEmailC.dispose();
    passwordC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: usernameOrEmailC,
              decoration: const InputDecoration(
                labelText: 'Username o Email',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: passwordC,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
              ),
            ),
            const SizedBox(height: 16),
            if (state.error != null)
              Text(state.error!, style: const TextStyle(color: Colors.red)),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: state.loading
                    ? null
                    : () => ref
                        .read(authControllerProvider.notifier)
                        .login(
                          usernameOrEmail: usernameOrEmailC.text.trim(),
                          password: passwordC.text,
                        ),
                child: state.loading
                    ? const SizedBox(
                        height: 20, width: 20, child: CircularProgressIndicator())
                    : const Text('Ingresar'),
              ),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: state.loading
                  ? null
                  : () => ref
                      .read(authControllerProvider.notifier)
                      .register(
                        username: 'santiano',
                        email: 'santiago@gmail.com',
                        password: '1234',
                      ),
              child: const Text('Probar registro rápido'),
            ),
          ],
        ),
      ),
    );
  }
}
