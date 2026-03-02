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
