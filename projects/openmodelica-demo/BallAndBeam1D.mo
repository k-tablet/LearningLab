model BallAndBeam1D
  Modelica.Blocks.Sources.Step stepTheta(height = 0.05, startTime = 0.5)  annotation(
    Placement(transformation(origin = {-78, 26}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Sin sinTheta annotation(
    Placement(transformation(origin = {-36, 26}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Gain gainAccel(k = -7.0)  annotation(
    Placement(transformation(origin = {6, 26}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Continuous.Integrator intVel(y_start = 0.0)  annotation(
    Placement(transformation(origin = {46, 26}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Continuous.Integrator intPos(y_start = 0.2)  annotation(
    Placement(transformation(origin = {-52, -16}, extent = {{-10, -10}, {10, 10}})));
equation
  connect(stepTheta.y, sinTheta.u) annotation(
    Line(points = {{-66, 26}, {-48, 26}}, color = {0, 0, 127}));
  connect(sinTheta.y, gainAccel.u) annotation(
    Line(points = {{-24, 26}, {-6, 26}}, color = {0, 0, 127}));
  connect(gainAccel.y, intVel.u) annotation(
    Line(points = {{18, 26}, {34, 26}}, color = {0, 0, 127}));
  connect(intVel.y, intPos.u) annotation(
    Line(points = {{58, 26}, {70, 26}, {70, 2}, {-86, 2}, {-86, -15.25}, {-64, -15.25}, {-64, -16}}, color = {0, 0, 127}));

annotation(
    uses(Modelica(version = "4.1.0")));
end BallAndBeam1D;