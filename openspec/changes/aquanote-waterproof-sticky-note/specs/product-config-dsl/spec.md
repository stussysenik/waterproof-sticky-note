## ADDED Requirements

### Requirement: Product variant definition
The system SHALL allow definition of product variants using the DSL syntax.

#### Scenario: Define standard grade
- **WHEN** user writes DSL code defining "Standard" grade with size 3x3
- **THEN** system parses and produces valid product configuration

### Requirement: Adhesive specification
The system SHALL allow specification of adhesive type and adhesion strength in DSL.

#### Scenario: Adhesive property defined
- **WHEN** user specifies adhesive-type: acrylic and adhesion-strength: medium
- **THEN** configuration includes these properties in output

### Requirement: Coating options
The system SHALL support specification of surface coatings (matte, glossy, UV-resistant).

#### Scenario: Coating specified
- **WHEN** user specifies coating: matte
- **THEN** configuration output includes coating property

### Requirement: Price calculation
The system SHALL compute pricing based on material costs defined in configuration.

#### Scenario: Price computed
- **WHEN** configuration includes material costs and markup percentage
- **THEN** system outputs calculated retail price