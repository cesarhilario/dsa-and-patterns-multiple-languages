#include "doubly_linked_list.hpp"

#include <iostream>

namespace {

int g_failures = 0;

void expect(bool condition, const char* file, int line, const char* expression) {
    if (!condition) {
        std::cerr << file << ":" << line << " expected " << expression << "\n";
        ++g_failures;
    }
}

#define EXPECT(cond) expect(static_cast<bool>(cond), __FILE__, __LINE__, #cond)

template <typename Fn>
void test(const char* name, Fn body) {
    try {
        body();
        std::cout << "ok " << name << "\n";
    } catch (const std::exception& ex) {
        std::cerr << "FAIL " << name << ": " << ex.what() << "\n";
        ++g_failures;
    }
}

}  // namespace

int main() {
    test("add to front", [] {
        DoublyLinkedList<int> dll;
        dll.shift(3);
        dll.shift(2);
        dll.shift(1);

        EXPECT(dll.head != nullptr);
        EXPECT(dll.tail != nullptr);
        EXPECT(dll.head->value == 1);
        EXPECT(dll.head->next != nullptr && dll.head->next->value == 2);
        EXPECT(dll.head->next->next != nullptr && dll.head->next->next->value == 3);
        EXPECT(dll.tail->value == 3);
        EXPECT(dll.tail->prev != nullptr && dll.tail->prev->value == 2);
        EXPECT(dll.tail->prev->prev != nullptr && dll.tail->prev->prev->value == 1);
    });

    test("add to back", [] {
        DoublyLinkedList<int> dll;
        dll.push(4);
        dll.push(5);

        EXPECT(dll.head != nullptr);
        EXPECT(dll.tail != nullptr);
        EXPECT(dll.head->value == 4);
        EXPECT(dll.head->next != nullptr && dll.head->next->value == 5);
        EXPECT(dll.tail->value == 5);
        EXPECT(dll.tail->prev != nullptr && dll.tail->prev->value == 4);
        EXPECT(dll.head->prev == nullptr);
    });

    test("remove from front", [] {
        DoublyLinkedList<int> dll;
        dll.shift(3);
        dll.shift(2);
        dll.shift(1);

        auto removed = dll.unshift();
        EXPECT(removed.has_value() && *removed == 1);
        EXPECT(dll.head != nullptr && dll.head->value == 2);
        EXPECT(dll.head->next != nullptr && dll.head->next->value == 3);
        EXPECT(dll.head->next->next == nullptr);
        EXPECT(dll.tail != nullptr && dll.tail->value == 3);
        EXPECT(dll.tail->prev != nullptr && dll.tail->prev->value == 2);
        EXPECT(dll.tail->prev->prev == nullptr);
        EXPECT(dll.head->prev == nullptr);
    });

    test("remove from back", [] {
        DoublyLinkedList<int> dll;
        dll.push(1);
        dll.push(2);
        dll.push(3);

        auto removed = dll.pop();
        EXPECT(removed.has_value() && *removed == 3);
        EXPECT(dll.tail != nullptr && dll.tail->value == 2);
        EXPECT(dll.tail->prev != nullptr && dll.tail->prev->value == 1);
        EXPECT(dll.tail->prev->prev == nullptr);
        EXPECT(dll.head != nullptr && dll.head->value == 1);
        EXPECT(dll.head->next != nullptr && dll.head->next->value == 2);
        EXPECT(dll.head->next->next == nullptr);
        EXPECT(dll.tail->next == nullptr);
    });

    return g_failures == 0 ? 0 : 1;
}
