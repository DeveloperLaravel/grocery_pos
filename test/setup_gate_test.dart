import 'package:grocery_pos/features/store_launch/domain/entities/workspace.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/features/store_launch/domain/repositories/workspace_repository.dart';
import 'package:grocery_pos/features/store_launch/domain/usecases/store_actions.dart';
import 'package:grocery_pos/features/store_launch/presentation/widgets/setup_form.dart';

class _Repo extends Fake implements WorkspaceRepository {
  bool empty = true;
  @override
  bool isManager = true;
  @override
  Future<bool> isEmpty() async => empty;
}

void main() {
  test('Setup blocks ordinary routes until committed', () async {
    final repo = _Repo();
    final actions = StoreActions(repo);
    for (final path in ['/home','/pos/start','/purchase-orders','/settings']) {
      expect(await actions.setupRedirect(path), StoreActions.setupPath);
    }
    expect(await actions.setupRedirect(StoreActions.setupPath), isNull);
    repo.isManager = false;
    expect(await actions.setupRedirect('/home'), '/staff');
    repo.isManager = true;
    repo.empty = false;
    expect(await actions.setupRedirect(StoreActions.setupPath), '/home');
    expect(await actions.setupRedirect('/purchase-orders'), isNull);
  });


  test('Arabic default terminal and trimmed store name', () {
    final draft = StoreActions.prepare((
      name: ' سوق البركة ', phone: '', address: '', terminal: ' ', english: false,
    ));
    expect(draft.name, 'سوق البركة');
    expect(draft.terminal, 'كاشير 1');
    expect(StoreActions.validShop('  '), isFalse);
    expect(StoreActions.validShop('س'), isFalse);
  });

  testWidgets('One required field and one submission', (tester) async {
    final sent = <Setup>[];
    await tester.pumpWidget(MaterialApp(home:Scaffold(body:SetupForm(sent.add))));
    expect(find.byType(TextField), findsOneWidget);
    final create = find.text('Create store');
    await tester.ensureVisible(create);
    await tester.tap(create);
    await tester.pumpAndSettle();
    expect(sent, isEmpty);
    expect(find.text('Enter at least two characters'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Market');
    await tester.pumpAndSettle();
    await tester.ensureVisible(create);
    await tester.tap(create);
    await tester.tap(create);
    expect(StoreActions.prepare(sent.single).terminal, 'Checkout 1');
  });

  testWidgets('Collapsing optional details keeps input', (tester) async {
    final sent = <Setup>[];
    await tester.pumpWidget(MaterialApp(home:Scaffold(body:SetupForm(sent.add))));
    await tester.enterText(find.byType(TextField), 'Market');
    final details = find.text('Optional details');
    await tester.tap(details);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(1), '12345');
    await tester.enterText(find.byType(TextField).last, 'Desk A');
    await tester.ensureVisible(details);
    await tester.tap(details);
    await tester.pumpAndSettle();
    final create = find.text('Create store');
    await tester.ensureVisible(create);
    await tester.tap(create);
    expect(sent.single.phone, '12345');
    expect(sent.single.terminal, 'Desk A');
  });
}
