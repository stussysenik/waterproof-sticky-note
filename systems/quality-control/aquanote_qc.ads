-- AquaNote Quality Control System
-- Ada implementation for manufacturing quality assurance
-- Uses SPARK subset for formal verification of critical safety checks

package AquaNote_QC is
   
   -- Type definitions for quality metrics
   type Temperature is range -50 .. 150;  -- Celsius
   type Thickness is range 0 .. 500;      -- microns
   type QualityScore is range 0 .. 100;
   type BatchStatus is (Pending, In_Progress, Passed, Failed, Quarantined);
   
   -- Record types for product specifications
   type MaterialType is (BOPP, PET, PVC);
   type GradeLevel is (Standard, Industrial, Flame_Proof);
   
   type ProductSpec is record
      Material      : MaterialType;
      Grade         : GradeLevel;
      Thickness_Min : Thickness;
      Thickness_Max : Thickness;
      Temp_Min      : Temperature;
      Temp_Max      : Temperature;
   end record;
   
   type QCResult is record
      Batch_ID      : Positive;
      Inspection_Time : Natural;
      Temperature_Reading : Temperature;
      Thickness_Reading   : Thickness;
      Visual_Inspection_Pass : Boolean;
      Adhesion_Test_Pass    : Boolean;
      Overall_Score      : QualityScore;
      Status             : BatchStatus;
   end record;
   
   -- Constants for product specifications
   Standard_Grade : constant ProductSpec := 
     (Material => BOPP, Grade => Standard,
      Thickness_Min => 60, Thickness_Max => 100,
      Temp_Min => 0, Temp_Max => 60);
   
   Industrial_Grade : constant ProductSpec :=
     (Material => PET, Grade => Industrial,
      Thickness_Min => 80, Thickness_Max => 150,
      Temp_Min => -20, Temp_Max => 100);
   
   Flame_Proof_Grade : constant ProductSpec :=
     (Material => PET, Grade => Flame_Proof,
      Thickness_Min => 100, Thickness_Max => 200,
      Temp_Min => -20, Temp_Max => 120);
   
   -- Function to validate thickness against specification
   function Validate_Thickness 
     (Actual : Thickness; Spec : ProductSpec) return Boolean;
   
   -- Function to validate temperature range
   function Validate_Temperature 
     (Reading : Temperature; Spec : ProductSpec) return Boolean;
   
   -- Function to calculate quality score from test results
   function Calculate_Score 
     (Thickness_Ok, Adhesion_Ok, Visual_Ok : Boolean) return QualityScore;
   
   -- Procedure to generate QC result
   procedure Perform_Inspection
     (Batch_ID      : Positive;
      Thickness_Val : Thickness;
      Temp_Val      : Temperature;
      Visual_Ok     : Boolean;
      Adhesion_Ok   : Boolean;
      Spec          : ProductSpec;
      Result        : out QCResult);
   
   -- Function to determine if batch passes quality gates
   function Passes_Quality_Gates (Result : QCResult) return Boolean
     with Post => Passes_Quality_Gates'Result = (Result.Overall_Score >= 70);

end AquaNote_QC;

package body AquaNote_QC is
   
   function Validate_Thickness 
     (Actual : Thickness; Spec : ProductSpec) return Boolean is
   begin
      return (Actual >= Spec.Thickness_Min and then Actual <= Spec.Thickness_Max);
   end Validate_Thickness;
   
   function Validate_Temperature 
     (Reading : Temperature; Spec : ProductSpec) return Boolean is
   begin
      return (Reading >= Spec.Temp_Min and then Reading <= Spec.Temp_Max);
   end Validate_Temperature;
   
   function Calculate_Score 
     (Thickness_Ok, Adhesion_Ok, Visual_Ok : Boolean) return QualityScore is
      Score : QualityScore := 0;
   begin
      -- Weight: Thickness 35%, Adhesion 35%, Visual 30%
      if Thickness_Ok then
         Score := Score + 35;
      end if;
      
      if Adhesion_Ok then
         Score := Score + 35;
      end if;
      
      if Visual_Ok then
         Score := Score + 30;
      end if;
      
      return Score;
   end Calculate_Score;
   
   procedure Perform_Inspection
     (Batch_ID      : Positive;
      Thickness_Val : Thickness;
      Temp_Val      : Temperature;
      Visual_Ok     : Boolean;
      Adhesion_Ok   : Boolean;
      Spec          : ProductSpec;
      Result        : out QCResult) is
   begin
      Result.Batch_ID := Batch_ID;
      Result.Inspection_Time := 0;  -- Would use Ada.Calendar in real implementation
      Result.Temperature_Reading := Temp_Val;
      Result.Thickness_Reading := Thickness_Val;
      Result.Visual_Inspection_Pass := Visual_Ok;
      Result.Adhesion_Test_Pass := Adhesion_Ok;
      
      -- Calculate overall score
      Result.Overall_Score := Calculate_Score
        ((Thickness_Val >= Spec.Thickness_Min and Thickness_Val <= Spec.Thickness_Max),
         Adhesion_Ok, Visual_Ok);
      
      -- Determine status
      if Result.Overall_Score >= 80 then
         Result.Status := Passed;
      elsif Result.Overall_Score >= 70 then
         Result.Status := In_Progress;  -- Conditional pass
      elsif Result.Overall_Score >= 50 then
         Result.Status := Quarantined;
      else
         Result.Status := Failed;
      end if;
   end Perform_Inspection;
   
   function Passes_Quality_Gates (Result : QCResult) return Boolean is
   begin
      return (Result.Overall_Score >= 70);
   end Passes_Quality_Gates;

end AquaNote_QC;

-- Test program
with AquaNote_QC; use AquaNote_QC;

procedure QC_Test is
   Result : QCResult;
begin
   Put_Line ("==========================================");
   Put_Line ("AquaNote Quality Control System - Test");
   Put_Line ("==========================================");
   
   -- Test Standard Grade inspection
   Put_Line ("Testing Standard Grade (BOPP 80 micron)...");
   Perform_Inspection
     (Batch_ID      => 1001,
      Thickness_Val => 82,
      Temp_Val      => 25,
      Visual_Ok     => True,
      Adhesion_Ok   => True,
      Spec          => Standard_Grade,
      Result        => Result);
   
   Put_Line ("  Batch:" & Positive'Image(Result.Batch_ID));
   Put_Line ("  Score:" & QualityScore'Image(Result.Overall_Score));
   Put_Line ("  Status:" & BatchStatus'Image(Result.Status));
   
   -- Test Industrial Grade
   Put_Line ("Testing Industrial Grade (PET 120 micron)...");
   Perform_Inspection
     (Batch_ID      => 2001,
      Thickness_Val => 118,
      Temp_Val      => 85,
      Visual_Ok     => True,
      Adhesion_Ok   => True,
      Spec          => Industrial_Grade,
      Result        => Result);
   
   Put_Line ("  Batch:" & Positive'Image(Result.Batch_ID));
   Put_Line ("  Score:" & QualityScore'Image(Result.Overall_Score));
   Put_Line ("  Status:" & BatchStatus'Image(Result.Status));
   
   Put_Line ("==========================================");
   Put_Line ("QC Test Complete");
   Put_Line ("==========================================");
end QC_Test;