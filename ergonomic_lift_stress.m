clear; clc;

load_mass_kg = 38;
horizontal_distance_m = 0.42;
vertical_height_m = 0.75;
torso_angle_deg = 28;
team_lift_count = 1;

gravity = 9.81;
force_n = load_mass_kg * gravity / team_lift_count;
torso_angle_rad = deg2rad(torso_angle_deg);

low_back_moment_nm = force_n * horizontal_distance_m * cos(torso_angle_rad);
shoulder_moment_nm = force_n * 0.32;
knee_moment_nm = force_n * max(0.15, vertical_height_m * 0.18);

tension_left_n = force_n * 0.52;
tension_right_n = force_n * 0.48;
cg_offset_m = abs(tension_left_n - tension_right_n) / force_n * 0.5;

risk_score = min(100, ...
    low_back_moment_nm / 2.8 + ...
    shoulder_moment_nm / 3.2 + ...
    knee_moment_nm / 3.5 + ...
    cg_offset_m * 60);

fprintf("Ergonomic Workspace & Kinetic Lift Stress Simulator\n");
fprintf("Load force: %.1f N\n", force_n);
fprintf("Low-back moment: %.1f Nm\n", low_back_moment_nm);
fprintf("Shoulder moment: %.1f Nm\n", shoulder_moment_nm);
fprintf("Knee moment: %.1f Nm\n", knee_moment_nm);
fprintf("CG offset: %.3f m\n", cg_offset_m);
fprintf("Safety risk score: %.1f / 100\n", risk_score);

if risk_score > 75
    fprintf("Recommendation: use lift assist, reduce reach distance, or convert to team lift.\n");
elseif risk_score > 50
    fprintf("Recommendation: improve lift height and reduce torso angle.\n");
else
    fprintf("Recommendation: lift is within the simulated acceptable range.\n");
end
