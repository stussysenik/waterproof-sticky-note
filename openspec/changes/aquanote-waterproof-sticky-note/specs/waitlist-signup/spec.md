## ADDED Requirements

### Requirement: Email collection via waitlist form
The system SHALL provide a form for visitors to submit their email to join the waitlist.

#### Scenario: User submits valid email
- **WHEN** user enters a valid email address and clicks "Join Waitlist"
- **THEN** the email is stored and confirmation message is displayed

#### Scenario: User submits invalid email
- **WHEN** user enters an invalid email format and clicks "Join Waitlist"
- **THEN** an error message is displayed and email is not stored

### Requirement: Duplicate email handling
The system SHALL prevent duplicate waitlist entries for the same email address.

#### Scenario: Duplicate submission
- **WHEN** user submits an email that already exists in waitlist
- **THEN** a message indicating "already on list" is displayed

### Requirement: Waitlist storage
The system SHALL persist waitlist entries with email and timestamp.

#### Scenario: Data persistence
- **WHEN** waitlist submission succeeds
- **THEN** the entry is stored with timestamp in the database