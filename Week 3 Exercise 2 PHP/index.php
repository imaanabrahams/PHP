<?php

// =============================================================
// TODO 1: Personal Bio with Variables
// =============================================================

$name = "Imaan Abrahams";
$age = 23;
$favouriteColor = "Pink";
$favouriteHobby = "Coding";

echo "<h2>Task 1: Personal Bio</h2>";
echo "<p>Hi, I'm $name. I'm $age years old, my favourite color is $favouriteColor, and I love $favouriteHobby.</p>";

echo "<hr>";

// =============================================================
// TODO 2: BMI Calculator
// =============================================================

$height = 1.65;     // Height in metres
$weight = 49;       // Weight in kilograms

$bmi = $weight / ($height * $height);

if ($bmi < 18.5) {
  $category = "Underweight";
} elseif ($bmi >= 18.5 && $bmi < 25) {
  $category = "Normal weight";
} elseif ($bmi >= 25 && $bmi < 30) {
  $category = "Overweight";
} else {
  $category = "Obese";  
}

echo "<h2>Task 2: BMI Calculator</h2>";
echo "Height: {$height}m<br>";
echo "Weight: {$weight}kg<br>";
echo "Your BMI is : " . number_format($bmi, 1) . "($category)";

echo "<hr>";

// =============================================================
// TODO 3: Global vs Local Variables
// =============================================================

$globalVar = "I am the original global variable.";

function modifyGlobalVariable() 
{
  global $globalVar;

  echo "<strong>Inside Function (Before):</strong> $globalVar<br>";

  $globalVar = "The global variable has been modified inside the function.";
  
  $localVar = "I only exist inside this function.";

  echo "<strong>Inside Function (After):</strong> $globalVar<br>";
  echo "<strong>Local Variable:</strong> $localVar<br>";
}

echo "<h2>Task 3: Global vs Local Variables</h2>";

echo "<strong>Before Function:</strong> $globalVar<br>";
modifyGlobalVariable();

echo "<strong>After Function:</strong> $globalVar<br>";

echo "<hr>";

// =============================================================
// TODO 4: Type Conversion Experiment
// =============================================================

$floatNumber = 45.89;
$integerNumber = intval($floatNumber);

echo "<h2>Task 4: Type Conversion</h2>";
echo "Original Float Value: $floatNumber<br>";
echo "Converted Integer Value: $integerNumber<br>";

echo "<hr>";

// =============================================================
// TODO 5: Data Type Identification
// =============================================================

$integer = 100;
$float = 99.95;
$string = "Hello, PHP!";
$array = ["Apple", "Banana", "Cherry"];

echo "<h2>Task 5: Data Type Identification</h2>";

echo "Value: $integer, Type: " . gettype($integer) . "<br>";
echo "Value: $float, Type: " . gettype($float) . "<br>";
echo "Value: $string, Type: " . gettype($string) . "<br>";
echo "Array Type: " . gettype($array) . "<br>";

?>