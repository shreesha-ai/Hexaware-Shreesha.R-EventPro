import time

# Queue Implementation
class Queue:
    def __init__(self):
        self.items = []

    def enqueue(self, item):
        self.items.append(item)

    def dequeue(self):
        if not self.is_empty():
            return self.items.pop(0)
        return None

    def is_empty(self):
        return len(self.items) == 0


# Stack Implementation
class Stack:
    def __init__(self):
        self.items = []

    def push(self, item):
        self.items.append(item)

    def pop(self):
        if not self.is_empty():
            return self.items.pop()
        return None

    def is_empty(self):
        return len(self.items) == 0


# Queue Demonstration
print("--- Manual Review Queue ---")

review_queue = Queue()

review_queue.enqueue("Transaction 101")
review_queue.enqueue("Transaction 102")
review_queue.enqueue("Transaction 103")

print("First transaction reviewed:", review_queue.dequeue())
print("Next transaction reviewed:", review_queue.dequeue())


# Stack Demonstration
print("\n--- Reverse Last Adjustment Stack ---")

adjustment_stack = Stack()

adjustment_stack.push("Adjustment 100")
adjustment_stack.push("Adjustment 200")
adjustment_stack.push("Adjustment 300")

print("Last adjustment reversed:", adjustment_stack.pop())
print("Previous adjustment reversed:", adjustment_stack.pop())


# Queue Performance
queue = Queue()

start = time.perf_counter()

for i in range(10000):
    queue.enqueue(i)

for i in range(10000):
    queue.dequeue()

queue_time = time.perf_counter() - start


# Stack Performance
stack = Stack()

start = time.perf_counter()

for i in range(10000):
    stack.push(i)

for i in range(10000):
    stack.pop()

stack_time = time.perf_counter() - start


print("\n--- Execution Time ---")
print("Queue:", queue_time, "seconds")
print("Stack:", stack_time, "seconds")

