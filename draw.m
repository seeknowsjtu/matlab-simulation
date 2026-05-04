clear; clc; close all;

% 参数
N = 6000;
t = linspace(0, 18*pi, N);

% 螺旋半径
r = linspace(0, 1, N).^1.4;

% 加一点扰动，让它像星云
noise = 0.04 * randn(1, N);

x = r .* cos(t) + noise;
y = r .* sin(t) + noise;

% 颜色随角度和半径变化
c = sin(0.3*t) + r * 3;

% 点大小随半径变化
s = 8 + 40 * (1 - r).^2;

figure('Color','k');
scatter(x, y, s, c, 'filled', ...
    'MarkerFaceAlpha', 0.55, ...
    'MarkerEdgeAlpha', 0.05);

axis equal off;
colormap(turbo);
colorbar;
set(gca, 'Color', 'k');

title('A MATLAB Spiral Galaxy', ...
    'Color', 'w', ...
    'FontSize', 18, ...
    'FontWeight', 'bold');

% 加一些随机星星背景
hold on;
Ns = 800;
xs = 2.4 * (rand(1, Ns) - 0.5);
ys = 2.4 * (rand(1, Ns) - 0.5);
ss = 2 + 10 * rand(1, Ns).^3;

scatter(xs, ys, ss, 'w', 'filled', ...
    'MarkerFaceAlpha', 0.35);

% 中心亮核
theta = linspace(0, 2*pi, 300);
for k = 1:18
    rr = 0.015 * k;
    plot(rr*cos(theta), rr*sin(theta), ...
        'Color', [1, 0.85, 0.25, 0.08], ...
        'LineWidth', 2);
end
