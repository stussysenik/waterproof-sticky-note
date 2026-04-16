## ADDED Requirements

### Requirement: BOPP formula simulation
The system SHALL simulate BOPP (Biaxially-Oriented Polypropylene) film properties based on input parameters.

#### Scenario: Basic simulation runs
- **WHEN** user provides base polymer parameters
- **THEN** the simulation outputs predicted thickness, flexibility, and water resistance

### Requirement: PET film simulation
The system SHALL simulate PET (Polyethylene Terephthalate) film properties for alternative formulations.

#### Scenario: PET parameters provided
- **WHEN** user provides PET-specific parameters
- **THEN** the simulation outputs material properties including tensile strength

### Requirement: Adhesive compatibility check
The system SHALL evaluate compatibility between film substrate and adhesive formulation.

#### Scenario: Compatibility check
- **WHEN** user provides film and adhesive parameters
- **THEN** system outputs compatibility score with pass/fail indicator

### Requirement: Cost estimation
The system SHALL estimate material cost per sheet based on formulation inputs.

#### Scenario: Cost calculation
- **WHEN** user provides complete formulation parameters
- **THEN** system outputs estimated cost per square meter of material