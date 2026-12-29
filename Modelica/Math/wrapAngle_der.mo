within Modelica.Math;
function wrapAngle_der "Derivative of wrapAngle"
  extends Modelica.Icons.Function;
  input Modelica.Units.SI.Angle u "Input angle";
  input Boolean positiveRange=false "Use only positive output range, if true";
  input Real der_u "Derivative of input angle";
  output Real der_y "Derivative of wrapped output angle";
algorithm
  der_y := der_u;
  annotation (Inline=true, Documentation(info="<html>
<p>
This is the derivative of function
<a href=\"modelica://Modelica.Math.wrapAngle\">wrapAngle</a>.
Wrapping only adds a multiple of 2*pi, so that the derivative is equal to the
derivative of the input angle. The jumps of the output angle are not considered.
</p>
</html>"));
end wrapAngle_der;
