# Tela de Login

App em Flutter com cadastro e login de usuários pelo Firebase Authentication. Valida o e-mail antes de enviar e mostra uma mensagem clara para cada erro, como senha incorreta ou conta inexistente.

**[Abrir no navegador](https://tela-login-flutter.web.app)** · **[Baixar para Android](https://github.com/Jvbmc/Tela-de-Login-FLutter/releases/latest)**

<img src="docs/tela.png" width="280" alt="Tela inicial com os botões Fazer Login e Criar Conta">

## Como usar

1. Toque em **Criar Conta** e cadastre nome, e-mail e senha.
2. Volte e entre em **Fazer Login** com os mesmos dados.

## Tecnologias

- **Flutter e Dart**
- **Firebase Authentication** para cadastro e login
- **Firebase Hosting** para a versão web
- **GitHub Actions**: roda os testes e publica no Firebase a cada mudança

## Rodar

Precisa do [Flutter](https://docs.flutter.dev/get-started/install) instalado.

```bash
cd login_local
flutter pub get
flutter run -d chrome
flutter test
```

## Estrutura

```text
login_local/lib/
  main.dart            tema e início do Firebase
  telas/inicial.dart   escolha entre entrar e criar conta
  telas/login.dart     login e mensagens de erro
  telas/cadastro.dart  cadastro de usuário
  telas/principal.dart tela depois do login
```

## Autor

João Bento · [jvbmc.github.io](https://jvbmc.github.io/)
