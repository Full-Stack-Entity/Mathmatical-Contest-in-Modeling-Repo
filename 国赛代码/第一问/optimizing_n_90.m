function cost = optimizing_n_90(n)
%计算90%信度情况的最优样本数的函数，被其他脚本调用，无需单独运行

pm=0.13;%超参数pm，影响第二类错误发生的概率

p0=0.1;%标称值
alpha_accept=0.1;%半边检验的信度
x = binornd(n, p0);%随机生成的正态分布数

[Z_accept, Z_alpha_accept] = hypothesis_test(n, p0 , alpha_accept, x);
if Z_accept < Z_alpha_accept%进行假设检验
    cost=1000/(second_fault(Z_accept,n,p0,pm))+n;%如果x落在接受域内，计算代价函数
else
    cost=5000;%如果x落在拒绝域内，将其函数值设为一个很高的惩罚项
end
end

function [Z,Z_alpha]=hypothesis_test(n, p0, alpha, x)%假设检验函数
Z=(x-n*p0)/sqrt(p0*(1-p0)*n);%正态分布变量的标准化
Z_alpha=norminv(1-alpha);%信度决定的拒绝域与接受域边界
end

function weight=second_fault(Z_accept,n,p,pm)%计算第二类错误发生的概率
x0=Z_accept*sqrt(n*p*(1-p))+n*p;
z1=(x0-n*pm)/sqrt(n*pm*(1-pm));%第二类错误发生的概率对应的分位数的值
weight=1-normcdf(z1);%第二类错误不会发生的概率
end

