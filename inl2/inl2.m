clc; clear all;

prog1 = [104; 102; 159; 168; 150; 151; 111; 105; 137; 124];   % time for Prog-1
prog2 = [71.3;110; 178; 153; 120; 174; 94.9; 86.1; 115; 175]; % time for Prog-2

idx_A_Prog1 = [1,3,4,7,9];
idx_A_Prog2 = [2,5,6,8,10];

n = numel(prog1);
TimeA = nan(n,1);
TimeB = nan(n,1);

TimeA(idx_A_Prog1) = prog1(idx_A_Prog1);
TimeB(idx_A_Prog1) = prog2(idx_A_Prog1);

TimeA(idx_A_Prog2) = prog2(idx_A_Prog2);
TimeB(idx_A_Prog2) = prog1(idx_A_Prog2);

d = TimeA - TimeB;

S.A.mean   = mean(TimeA);
S.A.median = median(TimeA);
S.A.std    = std(TimeA);
S.A.min    = min(TimeA);
S.A.max    = max(TimeA);

S.B.mean   = mean(TimeB);
S.B.median = median(TimeB);
S.B.std    = std(TimeB);
S.B.min    = min(TimeB);
S.B.max    = max(TimeB);

S.diff.mean   = mean(d);
S.diff.median = median(d);
S.diff.std    = std(d);
S.diff.min    = min(d);
S.diff.max    = max(d);


fprintf('\n=== Descriptive Statistics ===\n');
fprintf('IDE-A: mean=%.3f, median=%.3f, sd=%.3f, min=%.3f, max=%.3f\n', ...
    S.A.mean, S.A.median, S.A.std, S.A.min, S.A.max);
fprintf('IDE-B: mean=%.3f, median=%.3f, sd=%.3f, min=%.3f, max=%.3f\n', ...
    S.B.mean, S.B.median, S.B.std, S.B.min, S.B.max);
fprintf('A-B : mean=%.3f, median=%.3f, sd=%.3f, min=%.3f, max=%.3f\n', ...
    S.diff.mean, S.diff.median, S.diff.std, S.diff.min, S.diff.max);



figure('Name','Boxplot IDE-A vs IDE-B','Color','w');
boxplot([TimeA, TimeB], 'Labels', {'IDE-A','IDE-B'});
ylabel('Time (minutes)');
title('Development Time by IDE');
grid on;

figure('Name','Histogram of Paired Differences (A-B)','Color','w');
histogram(d, 'BinWidth', 10, 'FaceColor',[0.3 0.6 0.9]);
xlabel('TimeA - TimeB (minutes)');
ylabel('Count');
title('Histogram of Paired Differences');
grid on;
hold on;
xline(mean(d), 'r-', 'LineWidth', 2, 'Label','Mean','LabelHorizontalAlignment','left');
xline(median(d), 'g--', 'LineWidth', 2, 'Label','Median','LabelHorizontalAlignment','left');
hold off;

figure('Name','Scatter: IDE-A vs IDE-B','Color','w');
scatter(TimeA, TimeB, 70, 'filled','MarkerFaceColor',[0.2 0.4 0.8]); 
grid on; axis equal;
hold on;
lims = [min([TimeA;TimeB]) max([TimeA;TimeB])];
plot(lims, lims, 'k--', 'LineWidth', 1);
xlim(lims); ylim(lims);
xlabel('Time with IDE-A (minutes)');
ylabel('Time with IDE-B (minutes)');
title('Per-Programmer Times: IDE-A vs IDE-B');

plot(mean(TimeA), mean(TimeB), 'ro', 'MarkerSize', 10, 'LineWidth', 2, ...
    'MarkerFaceColor','r');
text(mean(TimeA)+2, mean(TimeB), 'Mean', 'Color','r', 'FontWeight','bold');
hold off;


figure('Name','Paired Line Plot','Color','w');
hold on;

for i = 1:length(TimeA)
    plot([1,2], [TimeA(i), TimeB(i)], '-o', ...
        'Color', [0.3 0.5 0.8], 'MarkerFaceColor', [0.3 0.5 0.8]);
end

plot([1,2], [mean(TimeA), mean(TimeB)], 'r-o', 'LineWidth', 2, ...
    'MarkerFaceColor', 'r');

xlim([0.8 2.2]);
xticks([1 2]);
xticklabels({'IDE-A','IDE-B'});
ylabel('Time (minutes)');
title('Paired Line Plot: Per-Programmer Times on IDE-A and IDE-B');
grid on;
hold off;


[h,p,ci,stats] = ttest(TimeA, TimeB);

fprintf('\nPaired t-test results:\n');
fprintf('t(%d) = %.3f, p = %.4f\n', stats.df, stats.tstat, p);
fprintf('95%% CI of difference: [%.3f, %.3f]\n', ci(1), ci(2));