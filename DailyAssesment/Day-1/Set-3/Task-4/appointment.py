# Queue Implementation
class Queue:
    def __init__(self):
        self.items = []

    def enqueue(self, patient):
        self.items.append(patient)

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

    def push(self, patient):
        self.items.append(patient)

    def pop(self):
        if not self.is_empty():
            return self.items.pop()
        return None

    def is_empty(self):
        return len(self.items) == 0


# Walk-in Token Queue
print("--- Walk-in Token Queue ---")

walk_in_queue = Queue()

walk_in_queue.enqueue("Patient 101")
walk_in_queue.enqueue("Patient 102")
walk_in_queue.enqueue("Patient 103")

print("Next patient:", walk_in_queue.dequeue())
print("Next patient:", walk_in_queue.dequeue())


# Recent Patients Viewed Stack
print("\n--- Recent Patients Viewed ---")

recent_patients = Stack()

recent_patients.push("Patient 101")
recent_patients.push("Patient 102")
recent_patients.push("Patient 103")

print("Recently viewed patient:", recent_patients.pop())
print("Recently viewed patient:", recent_patients.pop())
