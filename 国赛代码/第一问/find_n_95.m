%该脚本用蒙特卡罗方法进行贝叶斯优化

times=100;%超参数times，决定独立进行的贝叶斯优化的次数，一般设为50左右为宜

f = @(n)optimizing_n_95(n.n);%调用优化函数的函数句柄
param = optimizableVariable('n',[10,1000],'Type','integer');%规定变量的类型和变量的取值范围
min_estimate=[];%该变量保存每次模拟给出的最优的n的值

for i=1:times%进行多次独立的贝叶斯优化
results=bayesopt(f,param,'MaxObjectiveEvaluations',200);
tmp=results.XAtMinEstimatedObjective;
min_estimate(end+1)=tmp.Variables;%将优化结果保存
end

min_estimate(min_estimate==10)=[];%剔除异常值
min_estimate(min_estimate==1000)=[];
disp("各次贝叶斯优化得到的最优样本量n剔除异常值后的结果如下：");
disp(min_estimate);
disp("求解上述n的平均值得到最优目标样本数："+ceil(mean(min_estimate)));