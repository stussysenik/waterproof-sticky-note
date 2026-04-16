## ADDED Requirements

### Requirement: Landing page displays product value proposition
The system SHALL display a landing page with clear value proposition for AquaNote waterproof sticky notes, visible within 2 seconds of navigation.

#### Scenario: Page loads successfully
- **WHEN** user navigates to the root URL
- **THEN** the landing page renders with product name, tagline, and call-to-action

#### Scenario: Value proposition is visible
- **WHEN** landing page completes loading
- **THEN** the user sees "Waterproof sticky notes that survive anything" or equivalent positioning

### Requirement: Landing page shows product imagery
The system SHALL display product photos demonstrating AquaNote in wet environments (shower, pool, outdoor).

#### Scenario: Product images load
- **WHEN** user visits the landing page
- **THEN** at least 3 product images are visible, showing notes in water/damp environments

### Requirement: Landing page is responsive
The system SHALL render correctly on mobile (375px), tablet (768px), and desktop (1280px+).

#### Scenario: Mobile viewport
- **WHEN** user views on 375px-wide device
- **THEN** all content is readable without horizontal scroll

#### Scenario: Desktop viewport
- **WHEN** user views on 1280px-wide device
- **THEN** content is centered with max-width of 1200px