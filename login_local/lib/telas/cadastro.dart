
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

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
      appBar: AppBar(title: const Text('Cadastro')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: nomeController,
              decoration: const InputDecoration(
                labelText: 'Nome',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'E-mail',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: senhaController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Senha',
                border: OutlineInputBorder(),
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
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(resultado)),
                  );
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

                  final usuario = FirebaseAuth.instance.currentUser;

                  print(usuario?.displayName);

                  if (!mounted) return;

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Conta criada com sucesso!'),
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

                  if (!mounted) return;

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(mensagem)),
                  );
                } catch (e) {
                  if (!mounted) return;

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
