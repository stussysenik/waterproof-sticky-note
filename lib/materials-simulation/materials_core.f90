! AquaNote Materials Simulation Module
! Fortran 90 implementation for synthetic paper property calculations
! Uses BOPP (Biaxially Oriented Polypropylene) and PET (Polyethylene Terephthalate) models

module materials_core
  implicit none
  
  ! Material constants
  real, parameter :: PI = 3.14159265358979
  
  ! BOPP base properties (per micron thickness)
  real, parameter :: BOPP_DENSITY = 0.905  ! g/cm³
  real, parameter :: BOPP_TENSILE_MD = 130.0  ! MPa (machine direction)
  real, parameter :: BOPP_TENSILE_TD = 30.0  ! MPa (transverse direction)
  real, parameter :: BOPP_ELONGATION_MD = 60.0  ! %
  real, parameter :: BOPP_ELONGATION_TD = 400.0  ! %
  real, parameter :: BOPP_MAX_TEMP = 100.0  ! °C
  
  ! PET base properties (per micron thickness)
  real, parameter :: PET_DENSITY = 1.38  ! g/cm³
  real, parameter :: PET_TENSILE_MD = 220.0  ! MPa
  real, parameter :: PET_TENSILE_TD = 200.0  ! MPa
  real, parameter :: PET_ELONGATION_MD = 100.0  ! %
  real, parameter :: PET_ELONGATION_TD = 100.0  ! %
  real, parameter :: PET_MAX_TEMP = 150.0  ! °C
  
  ! Adhesive properties
  real, parameter :: ACRYLIC_SHEAR_STRENGTH = 8.0  ! MPa
  real, parameter :: ACRYLIC_PEEL_STRENGTH = 12.0  ! N/25mm
  real, parameter :: ACRYLIC_TACK = 8.0  ! N
  
  ! Cost parameters (USD per m² per micron)
  real, parameter :: BOPP_COST_PER_MICRON = 0.00015
  real, parameter :: PET_COST_PER_MICRON = 0.00025
  real, parameter :: ADHESIVE_COST = 0.02  ! USD/m²
  real, parameter :: COATING_COST = 0.015  ! USD/m²
  
contains

  ! Calculate water vapor transmission rate (g/m²/day)
  function calculate_wvtr(material_type, thickness) result(wvtr)
    character(len=3), intent(in) :: material_type  ! 'BPP' or 'PET'
    real, intent(in) :: thickness  ! microns
    real :: wvtr
    
    if (material_type == 'BPP' .or. material_type == 'bpp') then
      ! BOPP has very low WVTR - approximately 5-10 g/m²/day per 25 microns
      wvtr = 7.5 * (25.0 / thickness)
    else
      ! PET has even lower WVTR - approximately 2-5 g/m²/day per 25 microns
      wvtr = 3.5 * (25.0 / thickness)
    end if
  end function calculate_wvtr

  ! Calculate tensile strength at given thickness
  function calculate_tensile_strength(material_type, thickness, direction) result(strength)
    character(len=3), intent(in) :: material_type
    real, intent(in) :: thickness  ! microns
    character(len=2), intent(in) :: direction  ! 'MD' or 'TD'
    real :: strength
    
    if (material_type == 'BPP' .or. material_type == 'bpp') then
      if (direction == 'MD' .or. direction == 'md') then
        strength = BOPP_TENSILE_MD * (thickness / 25.0)
      else
        strength = BOPP_TENSILE_TD * (thickness / 25.0)
      end if
    else
      if (direction == 'MD' .or. direction == 'md') then
        strength = PET_TENSILE_MD * (thickness / 25.0)
      else
        strength = PET_TENSILE_TD * (thickness / 25.0)
      end if
    end if
  end function calculate_tensile_strength

  ! Calculate temperature performance rating (0-100)
  function calculate_temp_rating(material_type, min_temp, max_temp) result(rating)
    character(len=3), intent(in) :: material_type
    real, intent(in) :: min_temp  ! °C
    real, intent(in) :: max_temp  ! °C
    real :: rating, working_range
    
    if (material_type == 'BPP' .or. material_type == 'bpp') then
      working_range = min(BOPP_MAX_TEMP - 20.0, max_temp - min_temp)
      rating = min(100.0, (working_range / 80.0) * 100.0)
    else
      working_range = min(PET_MAX_TEMP - 20.0, max_temp - min_temp)
      rating = min(100.0, (working_range / 130.0) * 100.0)
    end if
  end function calculate_temp_rating

  ! Calculate total material cost per sheet
  function calculate_sheet_cost(material_type, thickness, sheet_size_cm2) result(cost)
    character(len=3), intent(in) :: material_type
    real, intent(in) :: thickness  ! microns
    real, intent(in) :: sheet_size_cm2  ! cm²
    real :: cost, material_cost, area_m2
    
    area_m2 = sheet_size_cm2 / 10000.0  ! Convert cm² to m²
    
    if (material_type == 'BPP' .or. material_type == 'bpp') then
      material_cost = BOPP_COST_PER_MICRON * thickness
    else
      material_cost = PET_COST_PER_MICRON * thickness
    end if
    
    cost = (material_cost + ADHESIVE_COST + COATING_COST) * area_m2
  end function calculate_sheet_cost

  ! Calculate chemical resistance score (0-100)
  function calculate_chemical_resistance(material_type, chemical_type) result(resistance)
    character(len=3), intent(in) :: material_type
    character(len=20), intent(in) :: chemical_type
    real :: resistance
    
    ! Base resistance varies by material and chemical
    resistance = 50.0  ! Default baseline
    
    if (material_type == 'PET') then
      select case (trim(chemical_type))
        case ('water', 'WATER')
          resistance = 95.0
        case ('alcohol', 'ALCOHOL')
          resistance = 90.0
        case ('oil', 'OIL')
          resistance = 85.0
        case ('acid', 'ACID')
          resistance = 70.0
        case ('solvent', 'SOLVENT')
          resistance = 60.0
        case default
          resistance = 75.0
      end select
    else  ! BOPP
      select case (trim(chemical_type))
        case ('water', 'WATER')
          resistance = 95.0
        case ('alcohol', 'ALCOHOL')
          resistance = 80.0
        case ('oil', 'OIL')
          resistance = 75.0
        case ('acid', 'ACID')
          resistance = 50.0
        case ('solvent', 'SOLVENT')
          resistance = 30.0
        case default
          resistance = 65.0
      end select
    end if
  end function calculate_chemical_resistance

  ! Calculate overall product score for a given configuration
  subroutine calculate_product_score(material_type, thickness, min_temp, max_temp, &
                                      chemical_env, score, breakdown)
    character(len=3), intent(in) :: material_type
    real, intent(in) :: thickness  ! microns
    real, intent(in) :: min_temp, max_temp  ! °C
    character(len=20), intent(in) :: chemical_env
    real, intent(out) :: score
    real, dimension(5), intent(out) :: breakdown
    
    ! Water resistance (30% weight)
    breakdown(1) = 100.0 - (calculate_wvtr(material_type, thickness) * 2.0)
    if (breakdown(1) < 0.0) breakdown(1) = 0.0
    
    ! Durability/Tensile (25% weight)
    breakdown(2) = min(100.0, calculate_tensile_strength(material_type, thickness, 'MD') / 2.5)
    
    ! Temperature performance (20% weight)
    breakdown(3) = calculate_temp_rating(material_type, min_temp, max_temp)
    
    ! Chemical resistance (15% weight)
    breakdown(4) = calculate_chemical_resistance(material_type, chemical_env)
    
    ! Cost efficiency (10% weight)
    ! Lower cost = higher score, target < $0.10/sheet (100mm x 100mm)
    if (material_type == 'BPP') then
      breakdown(5) = max(0.0, 100.0 - (calculate_sheet_cost('BPP', thickness, 10000.0) / 0.10 * 100.0))
    else
      breakdown(5) = max(0.0, 100.0 - (calculate_sheet_cost('PET', thickness, 10000.0) / 0.15 * 100.0))
    end if
    
    ! Weighted total score
    score = breakdown(1) * 0.30 + breakdown(2) * 0.25 + breakdown(3) * 0.20 + &
            breakdown(4) * 0.15 + breakdown(5) * 0.10
    
  end subroutine calculate_product_score

end module materials_core

! Main program for testing
program materials_test
  use materials_core
  real :: score, breakdown(5)
  real :: wvtr, cost
  
  print *, "=========================================="
  print *, "AquaNote Materials Simulation - Test Run"
  print *, "=========================================="
  print *, ""
  
  ! Test BOPP at 80 micron thickness
  print *, "--- BOPP 80 micron ---"
  wvtr = calculate_wvtr('BPP', 80.0)
  print '(A, F6.2)', " WVTR: ", wvtr
  
  cost = calculate_sheet_cost('BPP', 80.0, 10000.0)  ! 100mm x 100mm sheet
  print '(A, F6.4)', " Cost: $", cost
  
  call calculate_product_score('BPP', 80.0, 0.0, 60.0, 'water', score, breakdown)
  print '(A, F6.2)', " Overall Score: ", score
  print *, "  Water:", breakdown(1), " Durability:", breakdown(2), &
           " Temp:", breakdown(3), " Chemical:", breakdown(4), " Cost:", breakdown(5)
  print *, ""
  
  ! Test PET at 100 micron thickness (Industrial grade)
  print *, "--- PET 100 micron (Industrial) ---"
  wvtr = calculate_wvtr('PET', 100.0)
  print '(A, F6.2)', " WVTR: ", wvtr
  
  cost = calculate_sheet_cost('PET', 100.0, 10000.0)
  print '(A, F6.4)', " Cost: $", cost
  
  call calculate_product_score('PET', 100.0, -20.0, 100.0, 'oil', score, breakdown)
  print '(A, F6.2)', " Overall Score: ", score
  print *, "  Water:", breakdown(1), " Durability:", breakdown(2), &
           " Temp:", breakdown(3), " Chemical:", breakdown(4), " Cost:", breakdown(5)
  print *, ""
  
  print *, "=========================================="
  print *, "Simulation complete."
  print *, "=========================================="
  
end program materials_test