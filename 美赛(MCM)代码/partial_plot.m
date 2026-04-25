n=2*10^6;
b1=10^-6;%根据实际情况合理估计
b2=18:0.5:39;%2023年酒店营收额/旅客人数
Rmax=1.54*10^8;%根据b1的值和旅游业总收入计算得出


R1=Rmax*(1-exp(-b1*n));
R2=b2*n;
R=R1+R2;
plot(b2,R);
title('\beta_{comm}''s sensitivity to Revenue R(N=2*10^6)');
xlabel('Commodity-related revenue coefficient \beta_{comm}');
ylabel('Revenue R');

b1=logspace(-7,-5,101);%根据实际情况合理估计
b2=28.5;%2023年酒店营收额/旅客人数

R1=Rmax*(1-exp(-b1*n));
R2=b2*n;
R=R1+R2;
plot(b1,R);
set(gca, 'XScale', 'log');
title('\beta_{labor}''s sensitivity to Revenue R(N=2*10^6)');
xlabel('Diminishing marginal coefficient \beta_{labor}');
ylabel('Revenue R');

b3=2;%暂定
k=4;%合理给定
r=10;%合理给定
T0=0:0.1:8;%基于2024年朱诺市气温合理估计
b4=0.05;%合理给定
b5=66.13;%已知数据
a=0.02;%合理给定