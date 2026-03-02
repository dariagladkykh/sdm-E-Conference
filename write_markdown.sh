#!/bin/bash
# write_markdown.sh - writes all chapter .md files

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ============================================================
# CHAPTER 1
# ============================================================
cat > "$SCRIPT_DIR/chapter1/chapter1.md" << 'MD'
# Chapter 1 — Business Modelling

## 1a. Agents, Actors, Processes, Business Rules

### Business Agents & Actors

| Role | Type | Description |
|---|---|---|
| **Customer** | External Actor | A person who wants to open an account or apply for a credit card |
| **Bank Employee** | Internal Actor | Processes applications, manages data, approves/rejects cards |
| **Database System** | System Actor | Stores and retrieves all persistent data (persons, addresses, credit cards) |

### Business Processes

1. **Credit Card Application Process** — A customer submits personal and financial data. An employee reviews and either approves or rejects the application.
2. **Account Management Process** — A customer or employee views and updates account information (name, address, credit card details).
3. **Data Entry Process** — The system (Java application) allows inserting new Persons, Addresses, and CreditCards via DAOs into the database.
4. **Concurrent Processing** — Background threads execute tasks asynchronously, each with a unique ID and configurable number of steps.

### Business Activities

- Submitting a credit card application
- Reviewing applicant documents
- Performing a credit check
- Approving or rejecting an application
- Inserting/updating Person, Address, CreditCard records
- Displaying account information

### Business Rules

1. A **Person** must have exactly **one Address**.
2. A **Person** may own **zero or more CreditCards** (0..\*).
3. A **CreditCard** belongs to exactly one **Person**.
4. Every **CreditCard** must have a unique **IBAN**.
5. A Person's **birthDate** must be a valid past date.
6. When inserting a new Person, an Address and at least one CreditCard must be created simultaneously.
7. **Threads** must have unique IDs and a positive number of steps; sleep duration is random between 10–1000 ms.

---

## 1b. Business Use Case Diagram

![Business Use Case Diagram](images/business_use_case.png)

**Description:**  
The diagram shows the two main actors — *Customer* and *Bank Employee* — interacting with the Credit Card Management System. The Customer applies for a card, manages their account and views details. The Bank Employee processes applications and makes approval decisions. The Database System is a supporting actor that persists all data.

---

## 1c. Activity Diagrams

### Activity Diagram — Application Decision

![Activity Decision Diagram](images/activity_decision.png)

**Description:**  
This diagram models the decision flow when a customer submits a credit card application. Documents are first checked for completeness. If complete, a credit check is performed. Depending on the credit score, the application is approved or rejected and the customer is notified. If documents are incomplete, the customer is asked to resubmit.

---

### Activity Diagram — Account Review

![Activity Review Diagram](images/activity_review.png)

**Description:**  
This swimlane diagram shows the review process across three lanes: Customer, System, and Employee. The system loads data from the database. If the customer requests changes, the employee validates and updates the record; otherwise, no action is taken.

---

### Activity Diagram — New Person Submission

![Activity Submission Diagram](images/activity_submission.png)

**Description:**  
Models the Java application flow for inserting a new Person. The user enters data for Person, Address, and CreditCard. All three groups are validated in parallel (fork). If all fields are valid, each DAO is called in sequence to persist the data. If any validation fails, errors are shown and the user returns to the form.

---

## 1d. Domain Model

![Domain Model](images/domain_model.png)

**Description:**  
The domain model captures the three core entities and their relationships:

- **Person** has a `name`, `birthDate` (LocalDate), and `job`.
- **Address** has a `street`, `city`, and `country`.
- **CreditCard** has an `IBAN` (String) and `amount` (double).
- A Person *lives at* exactly one Address (1–1).
- A Person *owns* zero or more CreditCards (1–0..\*).
MD

echo "[INFO] chapter1/chapter1.md written."

# ============================================================
# CHAPTER 2
# ============================================================
cat > "$SCRIPT_DIR/chapter2/chapter2.md" << 'MD'
# Chapter 2 — User Requirements

## 2a. Software Use Case Diagram

![Software Use Case Diagram](images/use_case.png)

**Description:**  
The software use case diagram shows the Java application boundary. The User can load all persons or add a new person. Adding a new person *includes* adding an address, a credit card, validating input, and persisting to the database. The Database actor is a secondary actor that participates in load and persist operations.

---

## 2b. Detailed Functional Requirements

| ID | Requirement |
|---|---|
| FR-01 | The system shall connect to a relational database on startup |
| FR-02 | The system shall load all Persons (with their Address and CreditCards) into an `ArrayList<Person>` on startup |
| FR-03 | The system shall display the loaded list of Persons to the user |
| FR-04 | The system shall allow the user to input data for a new Person (name, birthDate, job) |
| FR-05 | The system shall allow the user to input data for a new Address (street, city, country) |
| FR-06 | The system shall allow the user to input data for a new CreditCard (IBAN, amount) |
| FR-07 | The system shall validate all input fields before any database operation |
| FR-08 | The system shall persist the new Address via `AddressDAO` |
| FR-09 | The system shall persist the new Person via `PersonDAO`, linked to the new Address |
| FR-10 | The system shall persist the new CreditCard via `CreditCardDAO`, linked to the new Person |
| FR-11 | The system shall confirm success or display error messages to the user |
| FR-12 | The system shall create and start 5 `StepThread` instances, each with a unique ID and random step count |
| FR-13 | Each thread shall print its current step at every step, then sleep 10–1000 ms |
| FR-14 | Each thread shall print a "stopped executing" message when finished |

---

## 2c. Non-Functional Requirements

| ID | Category | Requirement |
|---|---|---|
| NFR-01 | **Reliability** | The application must handle SQL exceptions gracefully without crashing |
| NFR-02 | **Maintainability** | All database access must go through DAO classes; no SQL in Main |
| NFR-03 | **Usability** | Console prompts must be clear and self-explanatory |
| NFR-04 | **Performance** | Initial data load must complete in under 2 seconds on a local database |
| NFR-05 | **Concurrency** | Thread execution must be truly parallel (not sequential); `Thread.sleep` must not block main thread |
| NFR-06 | **Portability** | The application must run on any OS with JDK 11+ |
| NFR-07 | **Data Integrity** | Foreign key constraints must be enforced at the database level |

---

## 2d. Use Case Descriptions

### UC1 — Load All Persons

| Field | Detail |
|---|---|
| **Name** | Load All Persons |
| **Actor** | User, Database |
| **Precondition** | Database is reachable and contains data |
| **Main Flow** | 1. User starts the application. 2. Application calls `PersonDAO.findAll()`. 3. DAO executes JOIN query. 4. Results are mapped to `ArrayList<Person>`. 5. List is displayed. |
| **Postcondition** | An `ArrayList<Person>` exists in memory |
| **Exceptions** | If DB is unreachable → display connection error |

### UC2 — Add New Person

| Field | Detail |
|---|---|
| **Name** | Add New Person |
| **Actor** | User, Database |
| **Precondition** | Application is running and DB is connected |
| **Main Flow** | 1. User inputs Person, Address, CreditCard data. 2. System validates all fields. 3. AddressDAO.insert(). 4. PersonDAO.insert(). 5. CreditCardDAO.insert(). 6. Confirm success. |
| **Postcondition** | New Person, Address, and CreditCard rows exist in DB |
| **Exceptions** | Duplicate IBAN → show error. Invalid date format → show error. |

---

## 2e. System Sequence Diagrams

### Load All Persons

![SSD Load Persons](images/ssd_load_persons.png)

### Add New Person

![SSD Add Person](images/ssd_add_person.png)

---

## 2f. Operation Contracts

### Operation: `PersonDAO.insert(person: Person)`

| Field | Detail |
|---|---|
| **Operation** | `insert(person: Person)` |
| **Cross-references** | UC2 — Add New Person |
| **Preconditions** | `person.address` has already been inserted and has a valid `id`. All fields of `person` are non-null. |
| **Postconditions** | A new row was created in the `person` table. `person.id` was set to the generated key. The Person is associated with its Address via FK. |

### Operation: `CreditCardDAO.insert(card: CreditCard, personId: int)`

| Field | Detail |
|---|---|
| **Operation** | `insert(card: CreditCard, personId: int)` |
| **Cross-references** | UC2 — Add New Person |
| **Preconditions** | A Person with `personId` exists in the database. `card.IBAN` is unique. `card.amount >= 0`. |
| **Postconditions** | A new row was created in the `creditcard` table. `card.id` was set to the generated key. CreditCard is linked to the Person via FK. |
MD

echo "[INFO] chapter2/chapter2.md written."

# ============================================================
# CHAPTER 3
# ============================================================
cat > "$SCRIPT_DIR/chapter3/chapter3.md" << 'MD'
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
MD

echo "[INFO] chapter3/chapter3.md written."
echo "[INFO] All Markdown files written."
