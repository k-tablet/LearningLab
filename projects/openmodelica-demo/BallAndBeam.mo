model BallAndBeam "Simple Ball and Beam model"
  // パラメータ
  parameter Real g = 9.81 "Gravity [m/s^2]";
  parameter Real m = 0.05 "Ball mass [kg]";
  parameter Real Rb = 0.02 "Ball radius [m]";
  parameter Real Jb = (2/5) * m * Rb^2 "Solid sphere inertia [kg*m^2]";

  // 状態変数・信号
  Real r(start = 0.2, fixed = true) "Ball position along beam [m]";
  Real v(start = 0.0, fixed = true) "Ball velocity along beam [m/s]";
  Real theta "Beam angle [rad]";
  Real dtheta "Beam angular velocity [rad/s]";

equation
  // 運動学の関係
  v = der(r);
  dtheta = der(theta);

  // ボールの運動方程式（回転慣性＋遠心力項を含む）
  (m + Jb / (Rb^2)) * der(v) + m * g * sin(theta) - m * r * dtheta^2 = 0;

  // テスト用入力：0.5秒後に 0.05 rad（約2.86度）へステップ傾斜
  theta = if time >= 0.5 then 0.05 else 0.0;
end BallAndBeam;