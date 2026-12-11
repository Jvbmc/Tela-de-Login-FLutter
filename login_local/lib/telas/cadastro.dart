import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:login_local/telas/principal.dart';

class TelaCadastro extends StatefulWidget {
  const TelaCadastro({super.key});

  @override
  State<TelaCadastro> createState() => _TelaCadastroState();
}

class _TelaCadastroState extends State<TelaCadastro> {
  final nomeController = TextEditingController();
  final emailController = TextEditingController();
  final senhaController = TextEditingController();

  @override
  void dispose() {
    nomeController.dispose();
    emailController.dispose();
    senhaController.dispose();
    super.dispose();
  }

  String validarCadastro(String nome, String email, String senha) {
    if (email.isEmpty && senha.isEmpty && nome.isEmpty) {
      return 'Preencha todos os campos!';
    }

    if (nome.isEmpty) {
      return 'Digite seu nome!';
    }

    if (email.isEmpty) {
      return 'Digite seu email!';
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
      return 'Digite sua Senha!';
    }

    if (senha.length < 6) {
      return 'A senha deve possuir ao menos 6 caracteres';
    }

    return 'Cadastro Realizado!';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastro'),
        backgroundColor: const Color.fromARGB(255, 0, 170, 255),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.8,
              child: TextField(
                controller: nomeController,
                decoration: const InputDecoration(
                  labelText: 'Nome',
                  hintText: 'Digite seu nome',
                ),
              ),
            ),
            const SizedBox(height: 15),

            SizedBox(
              width: MediaQuery.of(context).size.width * 0.8,
              child: TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'E-mail',
                  hintText: 'Digite seu e-mail',
                ),
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: MediaQuery.of(context).size.width * 0.8,
              child: TextField(
                controller: senhaController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Senha',
                  hintText: 'Digite sua senha',
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                String nome = nomeController.text.trim();
                String email = emailController.text.trim();
                String senha = senhaController.text;

                String resultado = validarCadastro(nome, email, senha);

                if (resultado != 'Cadastro Realizado!') {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(resultado)));
                  return;
                }

                try {
                  final credencial = await FirebaseAuth.instance
                      .createUserWithEmailAndPassword(
                        email: email,
                        password: senha,
                      );

                  await credencial.user?.updateDisplayName(nome);
                  await credencial.user?.reload();

                  if (!context.mounted) return;

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const TelaPrincipal(),
                    ),
                  );
                } on FirebaseAuthException catch (e) {
                  String mensagem = '';

                  switch (e.code) {
                    case 'email-already-in-use':
                      mensagem = 'Este e-mail já está cadastrado!';
                      break;
                    case 'invalid-email':
                      mensagem = 'E-mail inválido!';
                      break;
                    case 'weak-password':
                      mensagem = 'A senha é muito fraca!';
                      break;
                    default:
                      mensagem = 'Erro ao criar conta: ${e.message}';
                  }

                  if (!context.mounted) return;

                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(mensagem)));
                } catch (e) {
                  if (!context.mounted) return;

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Erro ao criar conta: $e')),
                  );
                }
              },
              child: const Text('Cadastrar'),
            ),
          ],
        ),
      ),
    );
  }
}
