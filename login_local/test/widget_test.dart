import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:login_local/telas/login.dart';

void main() {
  testWidgets('avisa quando os campos estão vazios', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: TelaLogin()));
    await tester.tap(find.text('Fazer Login'));
    await tester.pump();
    expect(find.text('Preencha todos os campos!'), findsOneWidget);
  });

  testWidgets('recusa e-mail sem @', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: TelaLogin()));
    await tester.enterText(find.byType(TextField).first, 'joao.com');
    await tester.enterText(find.byType(TextField).last, '123456');
    await tester.tap(find.text('Fazer Login'));
    await tester.pump();
    expect(find.text('Digite um e-mail válido!'), findsOneWidget);
  });
}
