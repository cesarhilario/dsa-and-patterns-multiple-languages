class Node<T> {
  T value;
  Node<T>? next;
  Node<T>? prev;

  Node(this.value);
}

class DoublyLinkedList<T> {
  Node<T>? head;
  Node<T>? tail;

  Node<T> shift(T value) {
    throw UnimplementedError();
  }

  Node<T> push(T value) {
    throw UnimplementedError();
  }

  T? unshift() {
    throw UnimplementedError();
  }

  T? pop() {
    throw UnimplementedError();
  }
}
