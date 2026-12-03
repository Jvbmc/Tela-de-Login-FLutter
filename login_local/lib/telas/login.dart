
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:login_local/telas/principal.dart';

class TelaLogin extends StatefulWidget {
  const TelaLogin({super.key});

  @override
  State<TelaLogin> createState() => _TelaLoginState();
}

class _TelaLoginState extends State<TelaLogin> {
  final emailController = TextEditingController();
  final senhaController = TextEditingController();

  String validarLogin(String email, String senha) {
    if (email.isEmpty && senha.isEmpty) {
      return 'Preencha todos os campos!';
    }

    if (email.isEmpty) {
      return 'Digite seu e-mail!';
    }

    if (!email.contains('@') ||
        !email.contains('.') ||
        email.contains('@.') ||
        email.startsWith('@') ||
        email.startsWith('.') ||
        email.endsWith('@') ||
        email.endsWith('.')) {
      return 'Digite um e-mail válido!';
    }

    if (senha.isEmpty) {
      return 'Digite sua senha!';
    }

    return 'Login realizado!';
  }

  @override
  void dispose() {
    emailController.dispose();
    senhaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login Local'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('BEM-VINDO AO LOGIN LOCAL'),
              const SizedBox(height: 10),
              const Text('Faça o login'),
              const SizedBox(height: 20),

              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'E-mail',
                  hintText: 'Digite seu e-mail',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: senhaController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Senha',
                  hintText: 'Digite sua senha',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () async {
                  String email = emailController.text.trim();
                  String senha = senhaController.text;

                  String resultado = validarLogin(email, senha);

                  if (resultado != 'Login realizado!') {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(resultado)),
                    );
                    return;
                  }

                  try {
                    await FirebaseAuth.instance.signInWithEmailAndPassword(
                      email: email,
                      password: senha,
                    );

                    if (!mounted) return;

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TelaPrincipal(),
                      ),
                    );

                  } on FirebaseAuthException catch (e) {
                    String mensagem = '';

                    switch (e.code) {
                      case 'user-not-found':
                        mensagem = 'Nenhuma conta encontrada com esse e-mail!';
                        break;
                      case 'wrong-password':
                        mensagem = 'Senha incorreta!';
                        break;
                      case 'invalid-credential':
                        mensagem = 'E-mail ou senha incorretos!';
                        break;
                      case 'invalid-email':
                        mensagem = 'E-mail inválido!';
                        break;
                      case 'too-many-requests':
                        mensagem = 'Muitas tentativas. Tente novamente mais tarde!';
                        break;
                      default:
                        mensagem = 'Erro ao realizar login: ${e.message}';
                    }

                    if (!mounted) return;

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(mensagem)),
                    );

                  } catch (e) {
                    if (!mounted) return;

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Erro inesperado: $e')),
                    );
                  }
                },
                child: const Text('Fazer Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
