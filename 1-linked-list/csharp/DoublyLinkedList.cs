namespace LinkedList;

public sealed class Node<T>
{
    public T Value { get; set; }
    public Node<T>? Next { get; set; }
    public Node<T>? Prev { get; set; }

    public Node(T value)
    {
        Value = value;
    }
}

public sealed class DoublyLinkedList<T>
{
    public Node<T>? Head { get; set; }
    public Node<T>? Tail { get; set; }

    public Node<T> Shift(T value)
    {
        throw new NotImplementedException();
    }

    public Node<T> Push(T value)
    {
        throw new NotImplementedException();
    }

    public T? Unshift()
    {
        throw new NotImplementedException();
    }

    public T? Pop()
    {
        throw new NotImplementedException();
    }
}
