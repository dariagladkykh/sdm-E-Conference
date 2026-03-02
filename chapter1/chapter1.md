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
