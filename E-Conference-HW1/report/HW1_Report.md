# HW 1: Business Analysis and Modeling
## Project: E-Conference Management System

**Student Name:** Gladkykh Daria
**Date:** 23.02.26

---

## 1. Business System Identification

### 1.1 Business Actors
- **Author:** Researcher submitting papers.
- **Reviewer:** Expert evaluating papers.
- **Conference Organizer:** Institute staff managing the event.

### 1.2 Business Agents
- **System Automation Agent:** Handles logic (matching, emails, grades).
- **Conference Organizer Agent:** Human operator (oversight, exceptions).

### 1.3 Business Processes
1. User Registration
2. Paper Submission
3. Paper Allocation
4. Peer Review
5. Decision Making

### 1.4 Business Activities
- Login/Authentication
- Upload Paper
- Match Track
- Grade Paper
- Calculate Average
- Send Notification

### 1.5 Business Rules
- **BR-01:** Submission deadline: June 15th.
- **BR-05:** Main author limit: Max 1 paper per track.
- **BR-08:** Rejection threshold: Average grade < 3.
- **BR-09:** Acceptance limit: Top 20 papers per track.
- **BR-10:** Conflict of interest: Reviewers cannot review own papers.

---

## 2. Business Use Case Diagram

![Use Case Diagram](../assets/use_case.png)

---

## 3. Business Activity Diagrams

### 3.1 Paper Submission Process

![Submission Activity](../assets/activity_submission.png)

### 3.2 Paper Review Process

![Review Activity](../assets/activity_review.png)

### 3.3 Decision Making Process

![Decision Activity](../assets/activity_decision.png)

---

## 4. Business Domain Model

![Domain Model](../assets/domain_model.png)

---

## 5. Automation Proposal

Based on the business analysis, the following components are proposed for full automation:
1. **Track Matching & Allocation:** Algorithm to filter reviewers by track.
2. **Deadline Enforcement:** System clock checks to disable uploads.
3. **Grade Aggregation:** Automated script to compute averages.
4. **Communication Workflow:** SMTP integration for triggered emails.
