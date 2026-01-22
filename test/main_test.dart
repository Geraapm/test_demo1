import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:test_demo/services/dni_services.dart';
import 'package:test_demo/widgets/input_widget.dart';

void main() {
  group('Validations of input <dni>', () {
    test('validation: dni has 10 characters', () {
      final dniServices = DniServices('2250180441');

      final length = dniServices.dniLenght();

      expect(length, 10);
    });

    test('validate the 3rd character is lower than 6', () {
      final dniService = DniServices( '10050180441');
      final isValid = dniService.isThirdCharacterLessThanSix();
      expect(isValid, true);
    });

    test('invalid check digit returns error', () {
       final dniService = DniServices('2250180442');
       final result = dniService.validateCheckDigit();

       expect(result, 'Cédula inválida');
});
    test('validate the two character are lower or equal than 25',() {
    final dniServices = DniServices('1050180441');
    final province = dniServices.validateProvinceCode();
    expect(province, 'Imbabura');
    });
  });

  group('validations of UI', ()=> {
    testWidgets('added dni', (WidgetTester tester)async{
    final input = find.byKey(const Key('dniInput'));

    await tester.pumpWidget(Material(home: InputWidget()));

    await tester.enterText(input, '2250180441');

    await tester.pump();

    expect(find.text('2250180441'), findsOneWidget);
    });
  }); 
}
