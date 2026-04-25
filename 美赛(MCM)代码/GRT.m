b1=10^-6;%根据实际情况合理估计
b2=28.5;%2023年酒店营收额/旅客人数
Rmax=1.54*10^8;%根据b1的值和旅游业总收入计算得出
n=2*10^4;

b3=2;%暂定
k=4;%合理给定
r=10;%合理给定
T0=0:0.1:8;
b4=0.05;%合理给定
b5=66.13;%已知数据
a=0.02;%合理给定

R1=Rmax*(1-exp(-b1*n));
R2=b2*n;
R=R1+R2;

E=b5*n;
T=T0+b4*log(E+1);
GR=k*T.^b3+r;
B=zeros(1,length(T0));
for t=1:100
BB=R*(1-exp(-a*GR))*(1+r)^-t;
B=B+BB;
end
plot(T0,B);
title("T0's sensitivity to C_{GAR}");
xlabel('baseline temperature T0(℃)');
ylabel('Glacier receding costs C_{GAR}');

r=2:0.1:8;
T0=4;
T=T0+b4*log(E+1);
GR=k*T.^b3+r;
B=zeros(1,length(T0));
for t=1:100
BB=R.*t*(1-exp(-a*GR)).*((1+r).^-t);
B=B+BB;
end
plot(r,B);
title("\gamma's sensitivity to C_{GAR}");
xlabel('Baseline melt rate \gamma');
ylabel('Glacier receding costs C_{GAR}');



