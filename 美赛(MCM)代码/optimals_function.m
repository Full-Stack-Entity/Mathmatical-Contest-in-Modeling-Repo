function [S,R,I,B]=optimals_function(number,m1,m2)
lambda1=10^7;
lambda2=10^7;

b1=10^-6;%根据实际情况合理估计
b2=35;%2023年酒店营收额/旅客人数
Rmax=1.84*10^8;%根据b1的值和旅游业总收入计算得出

b3=2;%暂定
k=4;%合理给定
r=10;%合理给定
T0=4;%基于2024年朱诺市气温合理估计
b4=0.05;%合理给定
b5=66.13;%已知数据
a=0.02;%合理给定

A=[1,1/3,3/2,1/5;
    3,1,9/2,1/5;
    2/3,2/9,1,1/5;
    5,5,5,1];%根据朱诺市2024年财报构建重要性矩阵A

k1=100;
k2=50;
k3=25;
k4=5*10^3;
M1=1.5*10^7;
M2=10^7;
M3=5*10^6;
%合理给定

Nr=31700;%小镇人口

R1=Rmax*(1-exp(-b1*number));
R2=b2*number;
R=R1+R2;

E=b5*number;
T=T0+b4*log(E+1);
GR=k*T.^b3+r;
B=zeros(1,length(number));
for t=1:100
BB=R*t.*(1-exp(-a*GR))*(1+r)^-t;
B=B+BB;
end

A1=A./sum(A);
A2=sum(A1,2)/sum(sum(A1));
I1=exp((k1*(number+Nr)-M1)/M1);
I2=exp((k2*(number+Nr)-M2)/M2);
I3=exp((k3*(number+Nr)-M3)/M3);
I4=k4*log(number+Nr+1);
I=[I1',I2',I3',I4']*A2;

S=(1-m1-m2)*R-exp(-m1*R/lambda1).*I'-exp(-m2*R/lambda2).*B;
I=exp(-m1*R/lambda1).*I';
B=exp(-m2*R/lambda2).*B;
R=(1-m1-m2)*R;
end