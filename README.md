# Expense Management Database

Relational database project for managing expenses, group memberships, payments, notifications, and messages within shared expense groups.

## Overview

This project implements a relational database for an expense management application. The database is designed to manage users and groups, record expenses and their participants, handle payments between group members, and store group and private messages.

The project focuses on relational database design, data integrity, SQL querying, foreign key relationships, and database triggers.

## Main Features

- User and group management
- Group memberships and roles
- Expense registration and categorization
- Expense participation tracking
- Payments between group members
- Currency and exchange rate management
- Notifications
- Group and private messaging
- SQL queries for data analysis
- Database triggers for business rules and data validation

## Database Structure

The database is composed of the following main entities:

- `AppUser` — stores application users.
- `AppGroup` — stores expense groups.
- `Membership` — manages the relationship between users and groups.
- `Expense` — stores expenses registered within groups.
- `ParticipationExpense` — records users' participation in expenses.
- `Category` — stores expense categories for each group.
- `Currency` — stores supported currencies.
- `ExchangeRate` — stores exchange rates between currencies.
- `Payment` — records payments between group members.
- `Notification` — stores payment-related notifications.
- `MessageGroup` — stores messages sent within a group.
- `MessagePrivate` — stores private messages between group members.

## SQL Implementation

The SQL implementation is organized into separate scripts:

```text
sql/
├── 01_create_tables.sql
├── 02_define_foreign_keys.sql
├── 03_insert_sample_data.sql
├── 04_queries_and_triggers.sql
└── 05_drop_tables.sql
```


### 01 - Create Tables

Creates the database tables and defines primary keys, unique constraints, and basic check constraints.

### 02 - Define Foreign Keys

Defines the relationships between the tables using foreign key constraints.

### 03 - Insert Sample Data

Populates the database with sample data for users, groups, memberships, expenses, payments, currencies, messages, notifications, and related entities.

### 04 - Queries and Triggers

Contains six SQL queries for retrieving and analyzing information from the database, as well as four triggers implementing business rules and automatic database behavior.

### 05 - Drop Tables

Removes the database tables and the sequence used for private message identifiers.

## Queries

The project includes six SQL queries covering different aspects of the database:
1. Average expenses by user and group.
2. Average expenses by category and group within a specific date range.
3. Group and private message activity by user.
4. Payments above the average payment amount within each group.
5. Minimum and maximum expenses for a specific category.
6. Unread notifications for active group owners and administrators.
These queries demonstrate the use of joins, aggregation functions, grouping, filtering, subqueries, and ordering to retrieve meaningful information from the database.

## Triggers

Four database triggers are implemented to enforce business rules and automate database behavior:
1. **Balance validation before leaving a group**
   Prevents a member from leaving a group while their balance is not zero.
2. **Group membership validation for payments**
   Ensures that the payer and payee are active members of the corresponding group.
3. **Automatic private message ID and timestamp**
   Automatically generates the identifier and timestamp for new private messages.
4. **Currency exchange rate validation**
   Ensures that an exchange rate exists when a payment uses a currency different from the group's base currency.

## Examples

**Query 4: payments above the group's average payment**

![Payments above the group average](screenshots/04_query_payments_above_average.png)

**Trigger 4 blocking a payment with no exchange rate for its date**

![Currency trigger rejecting a payment](screenshots/10_trigger_4_test_failed.png)

More screenshots of every query and trigger are in [`screenshots/`](screenshots/).

## Data Integrity

The database uses several mechanisms to maintain data integrity, including:
- Primary keys
- Foreign key constraints
- Unique constraints
- Check constraints
- Business-rule validation through triggers
- Referential integrity between related entities
These constraints help ensure that the stored data remains consistent with the application's business rules.

## Technologies

- SQL
- Oracle Database
- Relational Database Design
- Primary and Foreign Keys
- SQL Constraints
- Database Triggers

## Project Structure

```text
expense-management-database/
│
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_define_foreign_keys.sql
│   ├── 03_insert_sample_data.sql
│   ├── 04_queries_and_triggers.sql
│   └── 05_drop_tables.sql
│
├── screenshots/
│
└── README.md
```

## How to Run

The scripts were written for Oracle Database 19c and tested on [Oracle FreeSQL](https://freesql.com/), which runs in the browser with no installation. The SQL scripts should be executed in the following order:
1. `01_create_tables.sql` — creates the database tables.
2. `02_define_foreign_keys.sql` — creates the foreign key relationships.
3. `03_insert_sample_data.sql` — inserts the sample data.
4. `04_queries_and_triggers.sql` — creates the queries and database triggers.
The `05_drop_tables.sql` script can be executed when the database objects need to be removed.


## Project Purpose

This project demonstrates the design and implementation of a relational database for an expense management application, with a focus on:
- Relational database modeling
- Data integrity
- SQL querying
- Foreign key relationships
- Business-rule enforcement
- Database triggers
- Structured SQL development
