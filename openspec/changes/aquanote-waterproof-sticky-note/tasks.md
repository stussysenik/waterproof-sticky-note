## 1. Project Setup

- [ ] 1.1 Initialize Ruby on Rails 8 application with Vercel deployment config
- [ ] 1.2 Configure PostgreSQL database for waitlist storage
- [ ] 1.3 Set up git workflow with conventional commits and semantic versioning
- [ ] 1.4 Deploy empty Rails app to Vercel to verify infrastructure

## 2. Landing Page

- [ ] 2.1 Create root route and main controller
- [ ] 2.2 Build landing page HTML with value proposition "Waterproof sticky notes that survive anything"
- [ ] 2.3 Add product imagery section (placeholder images for shower/pool/outdoor use)
- [ ] 2.4 Implement responsive styling for mobile/tablet/desktop
- [ ] 2.5 Add call-to-action button linking to waitlist signup

## 3. Waitlist Signup

- [ ] 3.1 Create WaitlistEntry model with email and timestamp fields
- [ ] 3.2 Add email validation (format check, uniqueness)
- [ ] 3.3 Build waitlist signup form with Rails form helpers
- [ ] 3.4 Implement duplicate email handling with "already on list" message
- [ ] 3.5 Add success confirmation message on valid submission

## 4. Product Showcase

- [ ] 4.1 Create dedicated product page route
- [ ] 4.2 Display product specifications (dimensions, material, water resistance)
- [ ] 4.3 Build use cases section for 4 market segments
- [ ] 4.4 Implement grade tabs (Standard, Industrial, Flame-Proof) with dynamic content
- [ ] 4.5 Style showcase for visual appeal

## 5. Shopify Integration (Phase 2)

- [ ] 5.1 Create Shopify developer account and test store
- [ ] 5.2 Implement Shopify API client with access token authentication
- [ ] 5.3 Build product sync feature (Rails -> Shopify)
- [ ] 5.4 Implement webhook handler for order updates
- [ ] 5.5 Add inventory sync logic

## 6. Materials Simulation (Fortran)

- [ ] 6.1 Set up Fortran development environment
- [ ] 6.2 Implement BOPP film property simulation module
- [ ] 6.3 Implement PET film property simulation module
- [ ] 6.4 Add adhesive compatibility checking
- [ ] 6.5 Create cost estimation module
- [ ] 6.6 Build Ruby FFI wrapper for Fortran library integration

## 7. Quality Control System (Ada)

- [ ] 7.1 Set up Ada development environment with GNAT
- [ ] 7.2 Implement batch quality verification module
- [ ] 7.3 Create sensor data ingestion interface
- [ ] 7.4 Add quality log with tamper-evident timestamps
- [ ] 7.5 Implement alert notification system
- [ ] 7.6 Configure SPARK proofs for critical safety checks

## 8. Product Config DSL (Common Lisp)

- [ ] 8.1 Integrate ECL or SBCL with Ruby application
- [ ] 8.2 Define DSL grammar for product variant definition
- [ ] 8.3 Implement parser for DSL syntax
- [ ] 8.4 Build property extraction for adhesive/coating specs
- [ ] 8.5 Add price calculation from material costs
- [ ] 8.6 Write example product configurations for each grade

## 9. Production Readiness

- [ ] 9.1 Add comprehensive test coverage (RSpec)
- [ ] 9.2 Configure CI/CD pipeline
- [ ] 9.3 Set up monitoring and error tracking
- [ ] 9.4 Implement staging environment
- [ ] 9.5 Conduct security audit on form handling