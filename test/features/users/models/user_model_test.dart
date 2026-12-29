import 'package:flutter_test/flutter_test.dart';
import 'package:offline_first_app/src/features/users/models/user_model.dart';

void main() {
  test('UserModel.fromJson e toJson preservam campos principais', () {
    final json = {
      'id': 1,
      'name': 'Ana',
      'username': 'ana',
      'email': 'a@b.com',
      'phone': '1',
      'website': 'x.com',
      'address': null,
      'company': null,
    };

    final user = UserModel.fromJson(json);
    expect(user.name, 'Ana');
    expect(user.toJson()['email'], 'a@b.com');
  });

  test('UserModel serializa endereço e empresa aninhados', () {
    final json = {
      'id': 2,
      'name': 'Bob',
      'username': 'bob',
      'email': 'b@c.com',
      'address': {
        'street': 'Rua',
        'suite': '1',
        'city': 'Cidade',
        'zipcode': '00000',
        'geo': {'lat': '0', 'lng': '0'},
      },
      'company': {'name': 'Co', 'catchPhrase': 'Hi', 'bs': 'bs'},
    };

    final user = UserModel.fromJson(json);
    expect(user.address?.city, 'Cidade');
    expect(user.address?.geo?.lat, '0');
    expect(user.company?.name, 'Co');

    final roundTrip = UserModel.fromJson(user.toJson());
    expect(roundTrip.company?.catchPhrase, 'Hi');
  });

  test('copyWith substitui apenas campos informados', () {
    final user = UserModel(id: 1, name: 'Old', username: 'u');
    final updated = user.copyWith(name: 'New');

    expect(updated.name, 'New');
    expect(updated.username, 'u');
    expect(updated.id, 1);
  });
}
