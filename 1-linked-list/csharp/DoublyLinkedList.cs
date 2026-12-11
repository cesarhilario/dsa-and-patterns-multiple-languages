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
        Node<T> newNode = new(value);
        newNode.Next = this.Head;

        if (this.Head != null)
        {
            this.Head.Prev = newNode;
        } else {
            this.Tail = newNode;
        }

        this.Head = newNode;

        return newNode;
    }

    public Node<T> Push(T value)
    {
        Node<T> newNode = new(value);
        newNode.Prev = this.Tail;

        if (this.Tail != null)
        {
            this.Tail.Next = newNode;
        } else {
            this.Head = newNode;
        }

        this.Tail = newNode;
        return newNode;
    }

    public T? Unshift()
    {
        if(this.Head == null)
        {
            return default;
        }

        T removedValue = this.Head.Value;
        this.Head = this.Head.Next;

        if(this.Head != null)
        {
            this.Head.Prev = null;
        } else {
            this.Tail = null;
        }

        return removedValue;
    }

    public T? Pop()
    {
        if(this.Tail == null)
        {
            return default;
        }

        T removedValue = this.Tail.Value;
        this.Tail = this.Tail.Prev;

        if(this.Tail != null)
        {
            this.Tail.Next = null;
        } else {
            this.Tail = null;
        }

        return removedValue;
    }
}
