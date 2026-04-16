## Context

AquaNote is a new product line of waterproof sticky notes targeting multiple market segments: creative professionals, shower/bath use, industrial (chemical plants, refineries), and flame-proof applications. The product uses synthetic paper (BOPP/PET) with acrylic adhesive, targeting <$0.10/sheet manufacturing cost at scale.

## Goals / Non-Goals

**Goals:**
- Build marketing infrastructure (landing page, waitlist, showcase) to validate market demand
- Establish materials simulation capability for synthetic paper formulation optimization
- Create quality control systems ensuring manufacturing consistency
- Develop product configuration DSL enabling flexible product variant management
- Enable Shopify integration for e-commerce when ready for launch

**Non-Goals:**
- Physical manufacturing in Phase 1 (partnerships with suppliers only)
- Payment processing (Shopify handles this)
- Mobile apps (web-first approach)
- International shipping logistics

## Decisions

### Architecture: Monolithic Rails App with Isolated Components
Ruby on Rails 8 serves as the primary application framework for the marketing website. The Fortran simulation and Ada systems operate as standalone components invoked via service boundaries, not embedded within Rails. The Common Lisp DSL runs in-process via embedded interpreter (ECL/ SBCL).

**Alternative considered:** Microservices architecture for each component. Rejected—overhead exceeds value for pre-revenue startup. Keep Rails as integration point.

### Materials Simulation: Fortran with FFI
Fortran for materials simulation leverages existing scientific computing libraries. Exposed to Ruby via FFI (ruby-ffi gem) for integration.

**Alternative considered:** Rewrite in C/Fortran hybrid. Rejected—no advantage; Fortran alone suffices.

### Quality Control: Ada with SPARK Proofs
Ada chosen for reliability-critical quality control systems. SPARK subset enables formal verification for safety-critical manufacturing checks.

**Alternative considered:** Rust. Rejected—Ada's certifications and industrial adoption in safety-critical domains are unmatched.

### Product Configuration: Embedded Common Lisp
Common Lisp DSL embedded in Ruby using Embedded Common Lisp (ECL). Product formulas defined in Lisp, executed at runtime.

**Alternative considered:** JSON/YAML configuration. Rejected—Lisp enables arbitrary computation (formulas, derivations) that static configs cannot express.

### Hosting: Vercel for Rails
Deploy Rails 8 application to Vercel for zero-config deployment.

**Alternative considered:** Heroku, self-hosted. Rejected—Vercel simplifies CI/CD and matches startup budget constraints.

## Risks / Trade-offs

- **Materials Science Expertise Gap** → Mitigate: Partner with polymer chemists; start with proven BOPP formulations
- **Manufacturing Cost Uncertainty** → Mitigate: Run simulations before committing to supplier contracts; target <$0.10 as stretch goal, $0.15 as realistic
- **Tech Stack Complexity** → Mitigate: Four languages increases maintenance burden; prioritize web (Rails) first, add components incrementally
- **Shopify Integration Timing** → Mitigate: Keep web infrastructure decoupled so Shopify can be added later without refactoring