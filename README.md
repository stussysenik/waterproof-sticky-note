# AquaNote - Waterproof Sticky Notes

Indestructible waterproof sticky notes with paper-like feel. From shower thoughts to chemical plants, AquaNote sticks when others fail.

## Product Vision

- **Target Markets**: Creative professionals, shower/bath use, industrial (chemical plants, refineries), flame-proof applications
- **Material**: BOPP/PET synthetic paper with acrylic adhesive
- **Cost Target**: <$0.10/sheet at scale
- **Grades**: Standard, Industrial, Flame-Proof

## Tech Stack

### Primary Web Application
- **Ruby on Rails 8** - Marketing website and waitlist system
- **SQLite** (dev) / PostgreSQL (prod) - Database

### Materials Science (Research & Development)
- **Fortran** (`lib/materials-simulation/`) - Materials simulation for synthetic paper formulation optimization

### Quality Control (Manufacturing)
- **Ada** (`systems/quality-control/`) - Reliability-critical quality control systems with SPARK proofs

### Product Configuration
- **Common Lisp** (`dsl/product-config/`) - Domain-specific language for product variant configuration ("Data is code" philosophy)

## Getting Started

### Prerequisites
- Ruby 3.1+
- Fortran compiler (gfortran)
- GNAT Ada compiler
- SBCL or ECL (for Common Lisp)

### Setup

```bash
# Install dependencies
bin/setup

# Run development server
bin/dev
```

### Building

```bash
# Rails server
bundle exec rails server

# Run tests
bundle exec rails test
```

## Project Structure

```
app/                    # Rails application
  controllers/          # Landing, waitlist controllers
  models/               # WaitlistEntry model
  views/                # Landing page HTML
lib/materials-simulation/  # Fortran materials engine
systems/quality-control/    # Ada QC system
dsl/product-config/        # Common Lisp DSL
openspec/                 # Project specifications
```

## Environment Variables

- `DATABASE_URL` - PostgreSQL connection (production)
- `RAILS_ENV` - Environment (development, production)

## License

Proprietary - All IP reserved