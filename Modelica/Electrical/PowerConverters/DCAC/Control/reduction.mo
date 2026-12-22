within Modelica.Electrical.PowerConverters.DCAC.Control;
function reduction
  "Calculates reduction factor of intersective PWM in overmodulation"
  extends Modelica.Icons.Function;
  import Modelica.Constants.pi;
  input Real km(final min=0, final max=1) "Modulation index w.r.t. max. theoretical voltage";
  output Real factor=if km<=sqrt(3)/2 then 1 else
    sqrt(3)/pi*(kma*asin(1/kma) + sqrt(1 - 1/kma^2))/km;
protected
  Real kma=km*2/sqrt(3);
  annotation (Documentation(info="<html>
<p>
To enable comparisons, the following definition of the modulation index ist used: <code>km=V<sub>ref</sub>/V<sub>max</sub></code> 
where <code>V<sub>max</sub></code> denotes the maximum possible space phasor length <code>V<sub>max</sub>=2/3*V<sub>DC</sub>*cos(&pi;/6)</code>.
</p>
<p>
For intersective PWM using <code>V<sub>DC</sub>/2</code> to achieve maximum possible output, the alternative defnition 
<code>kma=V<sub>ref</sub>/V<sub>max</sub>=km*2/&radic;3</code> is useful.
</p>
<p>
In the linear range <code>km&le;&radic;3/2</code> output voltage equals reference voltage. 
For <code>km&gt;&radic;3/2</code> i.e. <code>kma&gt;1</code> intersective PWM is overmodulated. 
The relationship between output voltage and reference voltage is nonlinear. 
The reduction factor can be derived with Fourier analysis of the result and can be calculated using this fucntion.
</p>
</html>"));
end reduction;
