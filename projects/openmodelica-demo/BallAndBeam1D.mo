model BallAndBeam1D
  Modelica.Blocks.Math.Sin sinTheta annotation(
    Placement(transformation(origin = {-36, 26}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Gain gainAccel(k = -7.0)  annotation(
    Placement(transformation(origin = {6, 26}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Continuous.Integrator intVel(y_start = 0.0)  annotation(
    Placement(transformation(origin = {82, -20}, extent = {{10, -10}, {-10, 10}}, rotation = -0)));
  Modelica.Blocks.Continuous.Integrator intPos(y_start = 0.2)  annotation(
    Placement(transformation(origin = {-72, -74}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Continuous.Der derTheta annotation(
    Placement(transformation(origin = {-46, 74}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Product prodOmegaSq annotation(
    Placement(transformation(origin = {12, 80}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Product prodCent annotation(
    Placement(transformation(origin = {-6, -68}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Gain gainCent(k = 5/7)  annotation(
    Placement(transformation(origin = {32, -68}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Add addAccel annotation(
    Placement(transformation(origin = {62, 20}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.Ramp rampTheta(height = 0.05, duration = 0.5, startTime = 0.5)  annotation(
    Placement(transformation(origin = {-84, 26}, extent = {{-10, -10}, {10, 10}})));
equation
  connect(sinTheta.y, gainAccel.u) annotation(
    Line(points = {{-24, 26}, {-6, 26}}, color = {0, 0, 127}));
  connect(intVel.y, intPos.u) annotation(
    Line(points = {{71, -20}, {-84, -20}, {-84, -74}}, color = {0, 0, 127}));
  connect(addAccel.y, intVel.u) annotation(
    Line(points = {{73, 20}, {94, 20}, {94, -20}}, color = {0, 0, 127}));
  connect(derTheta.y, prodOmegaSq.u1) annotation(
    Line(points = {{-34, 74}, {-27, 74}, {-27, 86}, {0, 86}}, color = {0, 0, 127}));
  connect(derTheta.y, prodOmegaSq.u2) annotation(
    Line(points = {{-34, 74}, {0, 74}}, color = {0, 0, 127}));
  connect(intPos.y, prodCent.u2) annotation(
    Line(points = {{-61, -74}, {-18, -74}}, color = {0, 0, 127}));
  connect(prodOmegaSq.y, prodCent.u1) annotation(
    Line(points = {{23, 80}, {23, -2}, {-18, -2}, {-18, -62}}, color = {0, 0, 127}));
  connect(prodCent.y, gainCent.u) annotation(
    Line(points = {{5, -68}, {20, -68}}, color = {0, 0, 127}));
  connect(gainAccel.y, addAccel.u1) annotation(
    Line(points = {{18, 26}, {50, 26}}, color = {0, 0, 127}));
  connect(gainCent.y, addAccel.u2) annotation(
    Line(points = {{43, -68}, {50, -68}, {50, 14}}, color = {0, 0, 127}));
  connect(rampTheta.y, sinTheta.u) annotation(
    Line(points = {{-72, 26}, {-48, 26}}, color = {0, 0, 127}));
  connect(rampTheta.y, derTheta.u) annotation(
    Line(points = {{-72, 26}, {-60, 26}, {-60, 74}, {-58, 74}}, color = {0, 0, 127}));
  annotation(
    uses(Modelica(version = "4.1.0")));
end BallAndBeam1D;