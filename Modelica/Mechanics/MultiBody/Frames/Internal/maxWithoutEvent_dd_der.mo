within Modelica.Mechanics.MultiBody.Frames.Internal;
function maxWithoutEvent_dd_der
  "First-order derivative of maxWithoutEvent_dd with respect to all inputs"
  extends Modelica.Icons.Function;

  input Real u1;
  input Real u2;
  input Real u1_d;
  input Real u2_d;
  input Real u1_dd;
  input Real u2_dd;
  input Real der_u1;
  input Real der_u2;
  input Real der_u1_d;
  input Real der_u2_d;
  input Real der_u1_dd;
  input Real der_u2_dd;
  output Real der_y_dd;
algorithm
  der_y_dd := if u1 > u2 then der_u1_dd else der_u2_dd;
  annotation (
    LateInline=true,
    Documentation(info="<html>
<p>
This is the first-order derivative of function
<a href=\"modelica://Modelica.Mechanics.MultiBody.Frames.Internal.maxWithoutEvent_dd\">maxWithoutEvent_dd</a>,
where all inputs of that function are treated as independent of each other.
It is needed to generate an analytic Jacobian.
</p>
</html>"));
end maxWithoutEvent_dd_der;
