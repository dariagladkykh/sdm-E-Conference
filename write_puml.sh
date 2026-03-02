#!/bin/bash
# write_puml.sh - writes all .puml diagram sources

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Create directories if they don't exist
for ch in chapter1 chapter2 chapter3; do
  mkdir -p "$SCRIPT_DIR/$ch/diagrams"
  mkdir -p "$SCRIPT_DIR/$ch/images"
done

# ===========================================================
# CHAPTER 1 - Business Modelling
# ===========================================================

# 1b. Business Use Case Diagram
cat > "$SCRIPT_DIR/chapter1/diagrams/business_use_case.puml" << 'PUML'
@startuml business_use_case
left to right direction
skinparam actorStyle awesome
skinparam packageStyle rectangle
skinparam backgroundColor #FAFAFA
skinparam usecase {
  BackgroundColor #EEF3FF
  BorderColor #5B6EAE
}

title Business Use Case Diagram - Credit Card Management System

actor "Customer" as customer
actor "Bank Employee" as employee
actor "Database System" as db <<system>>

rectangle "Credit Card Management System" {
  usecase "Apply for Credit Card" as UC1
  usecase "Manage Personal Account" as UC2
  usecase "Process Credit Card Application" as UC3
  usecase "Register Address" as UC4
  usecase "View Account Details" as UC5
  usecase "Approve / Reject Application" as UC6
}

customer --> UC1
customer --> UC2
customer --> UC5
employee --> UC3
employee --> UC6
UC1 .> UC4 : <<include>>
UC3 .> UC6 : <<include>>
UC2 .> UC4 : <<extend>>
UC3 --> db
UC2 --> db
@enduml
PUML

# 1c. Activity Diagram - Activity Decision
cat > "$SCRIPT_DIR/chapter1/diagrams/activity_decision.puml" << 'PUML'
@startuml activity_decision
skinparam backgroundColor #FAFAFA
skinparam activity {
  BackgroundColor #EEF3FF
  BorderColor #5B6EAE
  DiamondBackgroundColor #FFF3CD
  DiamondBorderColor #E6AC00
}
title Activity Diagram - Credit Card Application Decision

start
:Customer submits application;
:Employee reviews documents;
if (Documents complete?) then (yes)
  :Perform credit check;
  if (Credit score acceptable?) then (yes)
    :Approve application;
    :Issue credit card;
    :Notify customer - Approved;
  else (no)
    :Reject application;
    :Notify customer - Rejected;
  endif
else (no)
  :Request missing documents;
  :Customer resubmits;
  :Employee re-reviews;
  if (Documents complete now?) then (yes)
    :Perform credit check;
    :Approve application;
    :Issue credit card;
  else (no)
    :Close application;
  endif
endif
stop
@enduml
PUML

# 1c. Activity Diagram - Activity Review
cat > "$SCRIPT_DIR/chapter1/diagrams/activity_review.puml" << 'PUML'
@startuml activity_review
skinparam backgroundColor #FAFAFA
skinparam activity {
  BackgroundColor #EEF3FF
  BorderColor #5B6EAE
}
title Activity Diagram - Account Review Process

|Customer|
start
:Log in to system;
:Select account to review;

|System|
:Load Person data from DB;
:Load linked CreditCards;
:Load Address data;

|Customer|
:View account details;
if (Request changes?) then (yes)
  :Submit update request;
  |Employee|
  :Validate update request;
  :Update database record;
  |Customer|
  :Receive confirmation;
else (no)
  :No action required;
endif
stop
@enduml
PUML

# 1c. Activity Diagram - Activity Submission
cat > "$SCRIPT_DIR/chapter1/diagrams/activity_submission.puml" << 'PUML'
@startuml activity_submission
skinparam backgroundColor #FAFAFA
skinparam activity {
  BackgroundColor #EEF3FF
  BorderColor #5B6EAE
}
title Activity Diagram - New Person & Card Submission

start
:User opens Java application;
:User enters Person details\n(name, birthDate, job);
:User enters Address details\n(city, country);
:User enters CreditCard details\n(IBAN, amount);
fork
  :Validate Person fields;
fork again
  :Validate Address fields;
fork again
  :Validate CreditCard fields;
end fork
if (All fields valid?) then (yes)
  :Insert Address via AddressDAO;
  :Insert Person via PersonDAO\n(with address FK);
  :Insert CreditCard via CreditCardDAO\n(with person FK);
  :Confirm success to user;
else (no)
  :Show validation errors;
  :Return to input form;
endif
stop
@enduml
PUML

# 1d. Domain Model
cat > "$SCRIPT_DIR/chapter1/diagrams/domain_model.puml" << 'PUML'
@startuml domain_model
skinparam backgroundColor #FAFAFA
skinparam class {
  BackgroundColor #EEF3FF
  BorderColor #5B6EAE
  HeaderBackgroundColor #5B6EAE
  FontColor white
  HeaderFontColor white
}
title Domain Model - Credit Card Management System

class Person {
  +name: String
  +birthDate: LocalDate
  +job: String
}

class Address {
  +street: String
  +city: String
  +country: String
}

class CreditCard {
  +IBAN: String
  +amount: double
}

Person "1" --> "1" Address : lives at
Person "1" --> "0..*" CreditCard : owns
@enduml
PUML

# ===========================================================
# CHAPTER 2 - User Requirements
# ===========================================================

# 2a. Software Use Case Diagram
cat > "$SCRIPT_DIR/chapter2/diagrams/use_case.puml" << 'PUML'
@startuml use_case
left to right direction
skinparam actorStyle awesome
skinparam backgroundColor #FAFAFA
skinparam usecase {
  BackgroundColor #E8F8E8
  BorderColor #3A7A3A
}
title Software Use Case Diagram

actor "User" as user
actor "Database" as db <<system>>

rectangle "Java Application" {
  usecase "Load All Persons" as UC1
  usecase "Display Person List" as UC2
  usecase "Add New Person" as UC3
  usecase "Add Address" as UC4
  usecase "Add Credit Card" as UC5
  usecase "Validate Input" as UC6
  usecase "Persist to DB" as UC7
}

user --> UC1
user --> UC2
user --> UC3
UC3 .> UC4 : <<include>>
UC3 .> UC5 : <<include>>
UC3 .> UC6 : <<include>>
UC3 .> UC7 : <<include>>
UC1 --> db
UC7 --> db
@enduml
PUML

# 2e. System Sequence Diagram - Load Persons
cat > "$SCRIPT_DIR/chapter2/diagrams/ssd_load_persons.puml" << 'PUML'
@startuml ssd_load_persons
skinparam backgroundColor #FAFAFA
skinparam sequence {
  ActorBackgroundColor #EEF3FF
  ParticipantBackgroundColor #EEF3FF
  LifeLineBackgroundColor #D0DAFA
}
title System Sequence Diagram - Load All Persons

actor User
participant ":Application" as app
participant ":PersonDAO" as dao
database "Database" as db

User -> app : start()
app -> dao : getAllPersons()
dao -> db : SELECT * FROM person JOIN address JOIN creditcard
db --> dao : ResultSet
dao --> app : ArrayList<Person>
app --> User : display persons list
@enduml
PUML

# 2e. System Sequence Diagram - Add Person
cat > "$SCRIPT_DIR/chapter2/diagrams/ssd_add_person.puml" << 'PUML'
@startuml ssd_add_person
skinparam backgroundColor #FAFAFA
skinparam sequence {
  ActorBackgroundColor #EEF3FF
  ParticipantBackgroundColor #EEF3FF
}
title System Sequence Diagram - Add New Person

actor User
participant ":Application" as app
participant ":AddressDAO" as adao
participant ":PersonDAO" as pdao
participant ":CreditCardDAO" as cdao
database "Database" as db

User -> app : enterPersonData(name, birthDate, job)
User -> app : enterAddressData(street, city, country)
User -> app : enterCardData(IBAN, amount)
app -> app : validate(data)
app -> adao : insert(address)
adao -> db : INSERT INTO address ...
db --> adao : addressId
app -> pdao : insert(person, addressId)
pdao -> db : INSERT INTO person ...
db --> pdao : personId
app -> cdao : insert(creditCard, personId)
cdao -> db : INSERT INTO creditcard ...
db --> cdao : OK
app --> User : "Person added successfully"
@enduml
PUML

# ===========================================================
# CHAPTER 3 - Design
# ===========================================================

# 3a. Design Class Diagram
cat > "$SCRIPT_DIR/chapter3/diagrams/design_class_diagram.puml" << 'PUML'
@startuml design_class_diagram
skinparam backgroundColor #FAFAFA
skinparam class {
  BackgroundColor #FFF3E0
  BorderColor #E65100
  HeaderBackgroundColor #E65100
  HeaderFontColor white
}
title Design Class Diagram

class Person {
  -id: int
  +name: String
  +birthDate: LocalDate
  +job: String
  -address: Address
  -creditCards: List<CreditCard>
  +getAddress(): Address
  +getCreditCards(): List<CreditCard>
  +addCreditCard(card: CreditCard): void
}

class Address {
  -id: int
  +street: String
  +city: String
  +country: String
}

class CreditCard {
  -id: int
  +IBAN: String
  +amount: double
}

interface DAO<T> {
  +insert(obj: T): void
  +findById(id: int): T
  +findAll(): List<T>
  +update(obj: T): void
  +delete(id: int): void
}

class PersonDAO {
  -connection: Connection
  +insert(p: Person): void
  +findById(id: int): Person
  +findAll(): List<Person>
  +update(p: Person): void
  +delete(id: int): void
}

class AddressDAO {
  -connection: Connection
  +insert(a: Address): void
  +findById(id: int): Address
  +findAll(): List<Address>
  +update(a: Address): void
  +delete(id: int): void
}

class CreditCardDAO {
  -connection: Connection
  +insert(c: CreditCard): void
  +findById(id: int): CreditCard
  +findAll(): List<CreditCard>
  +update(c: CreditCard): void
  +delete(id: int): void
}

class DBConnection {
  -instance: DBConnection
  -connection: Connection
  +getInstance(): DBConnection
  +getConnection(): Connection
}

class Main {
  +main(args: String[]): void
}

class StepThread {
  -threadId: long
  -totalSteps: int
  +run(): void
}

DAO <|.. PersonDAO
DAO <|.. AddressDAO
DAO <|.. CreditCardDAO
Person "1" --> "1" Address
Person "1" --> "0..*" CreditCard
PersonDAO --> DBConnection
AddressDAO --> DBConnection
CreditCardDAO --> DBConnection
Main --> PersonDAO
Main --> AddressDAO
Main --> CreditCardDAO
Main --> StepThread
StepThread --|> Thread
@enduml
PUML

# 3b. Sequence Diagram - Add Person (Design level)
cat > "$SCRIPT_DIR/chapter3/diagrams/seq_add_person.puml" << 'PUML'
@startuml seq_add_person
skinparam backgroundColor #FAFAFA
skinparam sequence {
  ParticipantBackgroundColor #FFF3E0
  LifeLineBackgroundColor #FFD9B3
}
title Sequence Diagram - Add Person (Design Level)

participant "main: Main" as main
participant "addrDAO: AddressDAO" as addrDAO
participant "personDAO: PersonDAO" as personDAO
participant "cardDAO: CreditCardDAO" as cardDAO
participant "db: DBConnection" as db

main -> addrDAO : insert(address)
addrDAO -> db : getConnection()
db --> addrDAO : connection
addrDAO -> addrDAO : prepareStatement(INSERT)
addrDAO --> main : addressId

main -> personDAO : insert(person)
personDAO -> db : getConnection()
db --> personDAO : connection
personDAO -> personDAO : prepareStatement(INSERT with addressId)
personDAO --> main : personId

main -> cardDAO : insert(creditCard)
cardDAO -> db : getConnection()
db --> cardDAO : connection
cardDAO -> cardDAO : prepareStatement(INSERT with personId)
cardDAO --> main : cardId
@enduml
PUML

# 3c. Statechart Diagram - StepThread
cat > "$SCRIPT_DIR/chapter3/diagrams/statechart_thread.puml" << 'PUML'
@startuml statechart_thread
skinparam backgroundColor #FAFAFA
skinparam state {
  BackgroundColor #EEF3FF
  BorderColor #5B6EAE
  StartColor #5B6EAE
  EndColor #5B6EAE
}
title Statechart Diagram - StepThread Object

[*] --> Created : new StepThread(id, steps)

Created --> Running : start()

Running --> Sleeping : print state\n+ sleep(random 10-1000ms)
Sleeping --> Running : wake up [currentStep < totalSteps]
Sleeping --> Stopped : wake up [currentStep == totalSteps]

Running --> Stopped : interrupted

Stopped --> [*] : print "has stopped executing"
@enduml
PUML

# 3d. Software Architecture
cat > "$SCRIPT_DIR/chapter3/diagrams/architecture.puml" << 'PUML'
@startuml architecture
skinparam backgroundColor #FAFAFA
skinparam component {
  BackgroundColor #EEF3FF
  BorderColor #5B6EAE
}
skinparam package {
  BackgroundColor #F8F8FF
  BorderColor #999
}
title Software Architecture - Layered Architecture

package "Presentation Layer" {
  component [Main.java\n(Console UI)] as main
}

package "Business / Thread Layer" {
  component [StepThread] as thread
}

package "DAO Layer" {
  component [PersonDAO] as pdao
  component [AddressDAO] as adao
  component [CreditCardDAO] as cdao
}

package "Model Layer" {
  component [Person] as person
  component [Address] as address
  component [CreditCard] as card
}

package "Infrastructure Layer" {
  component [DBConnection\n(Singleton)] as dbconn
  database [MySQL / H2\nDatabase] as db
}

main --> pdao
main --> adao
main --> cdao
main --> thread
pdao --> person
adao --> address
cdao --> card
pdao --> dbconn
adao --> dbconn
cdao --> dbconn
dbconn --> db
@enduml
PUML

echo "[INFO] All .puml files written."
