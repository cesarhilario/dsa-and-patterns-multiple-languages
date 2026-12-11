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
    Node<T> newNode = new Node<T>(value);
    newNode.next = this.head;

    if (this.head != null) {
      this.head?.prev = newNode;
    } else {
      this.tail = newNode;
    }

    this.head = newNode;
    return newNode;
  }

  Node<T> push(T value) {
    Node<T> newNode = new Node<T>(value);
    newNode.prev = this.tail;

    if (this.tail != null) {
      this.tail?.next = newNode;
    } else {
      this.head = newNode;
    }

    this.tail = newNode;

    return newNode;
  }

  T? unshift() {
    if (this.head == null) {
      return null;
    }

    T? removedValue = this.head?.value;
    this.head = this.head?.next;

    if (this.head != null) {
      this.head?.prev = null;
    } else {
      this.tail = null;
    }

    return removedValue;
  }

  T? pop() {
    if (this.tail == null) {
      return null;
    }

    T? removedValue = this.tail?.value;
    this.tail = this.tail?.prev;

    if (this.tail != null) {
      this.tail?.next = null;
    } else {
      this.head = null;
    }

    return removedValue;
  }
}
