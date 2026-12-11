namespace LinkedList;

public class DoublyLinkedListTests
{
    [Fact]
    public void AddToFront()
    {
        var dll = new DoublyLinkedList<int>();
        dll.Shift(3);
        dll.Shift(2);
        dll.Shift(1);

        Assert.Equal(1, dll.Head?.Value);
        Assert.Equal(2, dll.Head?.Next?.Value);
        Assert.Equal(3, dll.Head?.Next?.Next?.Value);
        Assert.Equal(3, dll.Tail?.Value);
        Assert.Equal(2, dll.Tail?.Prev?.Value);
        Assert.Equal(1, dll.Tail?.Prev?.Prev?.Value);
    }

    [Fact]
    public void AddToBack()
    {
        var dll = new DoublyLinkedList<int>();
        dll.Push(4);
        dll.Push(5);

        Assert.Equal(4, dll.Head?.Value);
        Assert.Equal(5, dll.Head?.Next?.Value);
        Assert.Equal(5, dll.Tail?.Value);
        Assert.Equal(4, dll.Tail?.Prev?.Value);
        Assert.Null(dll.Head?.Prev);
    }

    [Fact]
    public void RemoveFromFront()
    {
        var dll = new DoublyLinkedList<int>();
        dll.Shift(3);
        dll.Shift(2);
        dll.Shift(1);

        Assert.Equal(1, dll.Unshift());
        Assert.Equal(2, dll.Head?.Value);
        Assert.Equal(3, dll.Head?.Next?.Value);
        Assert.Null(dll.Head?.Next?.Next);
        Assert.Equal(3, dll.Tail?.Value);
        Assert.Equal(2, dll.Tail?.Prev?.Value);
        Assert.Null(dll.Tail?.Prev?.Prev);
        Assert.Null(dll.Head?.Prev);
    }

    [Fact]
    public void RemoveFromBack()
    {
        var dll = new DoublyLinkedList<int>();
        dll.Push(1);
        dll.Push(2);
        dll.Push(3);

        Assert.Equal(3, dll.Pop());
        Assert.Equal(2, dll.Tail?.Value);
        Assert.Equal(1, dll.Tail?.Prev?.Value);
        Assert.Null(dll.Tail?.Prev?.Prev);
        Assert.Equal(1, dll.Head?.Value);
        Assert.Equal(2, dll.Head?.Next?.Value);
        Assert.Null(dll.Head?.Next?.Next);
        Assert.Null(dll.Tail?.Next);
    }
}
