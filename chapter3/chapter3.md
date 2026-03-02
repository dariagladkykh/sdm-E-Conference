# Chapter 3 — Design

## 3a. Design Class Diagram

![Design Class Diagram](images/design_class_diagram.png)

**Description:**  
The design class diagram expands the domain model with full implementation detail:

- **`DAO<T>`** is a generic interface implemented by `PersonDAO`, `AddressDAO`, and `CreditCardDAO`, enforcing a consistent CRUD contract.
- **`DBConnection`** follows the Singleton pattern, ensuring a single shared database connection throughout the application.
- **`PersonDAO`**, **`AddressDAO`**, **`CreditCardDAO`** each hold a `Connection` reference obtained from `DBConnection` and implement all CRUD operations using prepared statements.
- **`Person`** holds a reference to its `Address` and a `List<CreditCard>`.
- **`StepThread`** extends `java.lang.Thread` and carries a `threadId` and `totalSteps`.
- **`Main`** is the entry point; it wires together all DAOs and starts the threads.

---

## 3b. Sequence Diagrams

### Add Person — Design Level

![Sequence Diagram - Add Person](images/seq_add_person.png)

**Description:**  
Shows the object-level message flow when the user adds a new Person. `Main` sequentially calls `AddressDAO.insert()`, `PersonDAO.insert()`, and `CreditCardDAO.insert()`. Each DAO retrieves the connection from `DBConnection` (Singleton), creates a prepared statement, executes it, and returns the generated key to `Main`.

---

## 3c. Statechart Diagram — StepThread

![Statechart Diagram - StepThread](images/statechart_thread.png)

**Description:**  
Models the lifecycle of a single `StepThread` object:

1. **Created** — object instantiated with `new StepThread(id, steps)`
2. **Running** — after `start()` is called; thread prints its current step
3. **Sleeping** — thread calls `Thread.sleep(random)` after printing
4. **Transition back to Running** — when sleep ends and `currentStep < totalSteps`
5. **Stopped** — when all steps are completed or thread is interrupted; prints "has stopped executing"

This cycle ensures interleaved, non-blocking execution across all 5 thread instances.

---

## 3d. Software Architecture

![Software Architecture](images/architecture.png)

**Description:**  
The application follows a classic **Layered Architecture** with four layers:

| Layer | Components | Responsibility |
|---|---|---|
| **Presentation** | `Main.java` (Console UI) | User interaction, input/output, orchestration |
| **Business / Thread** | `StepThread` | Concurrent logic independent of UI |
| **DAO** | `PersonDAO`, `AddressDAO`, `CreditCardDAO` | All database access; translate between objects and SQL |
| **Model** | `Person`, `Address`, `CreditCard` | Pure data containers |
| **Infrastructure** | `DBConnection` (Singleton), MySQL/H2 DB | Connection management and persistence |

**Design Decisions:**
- **Singleton** `DBConnection` avoids multiple redundant connections and centralises configuration.
- **DAO pattern** decouples business logic from SQL, making it easy to swap the database engine.
- **Generic `DAO<T>` interface** enforces a uniform API and enables future use of generics/reflection.
- **Thread layer** is intentionally separated from the DAO/Main layer so concurrency concerns do not bleed into data access code.
