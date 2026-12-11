import 'package:linked_list/doubly_linked_list.dart';
import 'package:test/test.dart';

void main() {
  test('add to front', () {
    final dll = DoublyLinkedList<int>();
    dll.shift(3);
    dll.shift(2);
    dll.shift(1);

    expect(dll.head?.value, 1);
    expect(dll.head?.next?.value, 2);
    expect(dll.head?.next?.next?.value, 3);
    expect(dll.tail?.value, 3);
    expect(dll.tail?.prev?.value, 2);
    expect(dll.tail?.prev?.prev?.value, 1);
  });

  test('add to back', () {
    final dll = DoublyLinkedList<int>();
    dll.push(4);
    dll.push(5);

    expect(dll.head?.value, 4);
    expect(dll.head?.next?.value, 5);
    expect(dll.tail?.value, 5);
    expect(dll.tail?.prev?.value, 4);
    expect(dll.head?.prev, isNull);
  });

  test('remove from front', () {
    final dll = DoublyLinkedList<int>();
    dll.shift(3);
    dll.shift(2);
    dll.shift(1);

    expect(dll.unshift(), 1);
    expect(dll.head?.value, 2);
    expect(dll.head?.next?.value, 3);
    expect(dll.head?.next?.next, isNull);
    expect(dll.tail?.value, 3);
    expect(dll.tail?.prev?.value, 2);
    expect(dll.tail?.prev?.prev, isNull);
    expect(dll.head?.prev, isNull);
  });

  test('remove from back', () {
    final dll = DoublyLinkedList<int>();
    dll.push(1);
    dll.push(2);
    dll.push(3);

    expect(dll.pop(), 3);
    expect(dll.tail?.value, 2);
    expect(dll.tail?.prev?.value, 1);
    expect(dll.tail?.prev?.prev, isNull);
    expect(dll.head?.value, 1);
    expect(dll.head?.next?.value, 2);
    expect(dll.head?.next?.next, isNull);
    expect(dll.tail?.next, isNull);
  });
}
