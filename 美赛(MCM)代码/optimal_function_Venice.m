function S=optimal_function_Venice(number)
m1=0;
m2=0;
lambda1=1.5*10^8;
lambda2=1.5*10^8;

b1=8*10^-7;%根据实际情况合理估计
b2=150;%2023年酒店营收额/旅客人数
Rmax=2.43*10^9;%根据b1的值和旅游业总收入计算得出

b3=2.14*10^-4;
r=7*10^-3;%合理给定
b4=0.05;%合理给定
b5=66.13;%已知数据
a=0.5;%合理给定

A=[1,1/4,1/4,1/8;
    4,1,1,1/2;
    4,1,1,1/2;
    8,1/2,1/2,1];

k1=100;
k2=50;
k3=25;
k4=5*10^3;
M1=3*10^7;
M2=2*10^7;
M3=10^7;
%合理给定

Nr=174000;%人口

R1=Rmax*(1-exp(-b1*number));
R2=b2*number;
R=R1+R2;

E=b5*number;
deltaT=b4*log(E+1);
v=b3*deltaT+r;
B=zeros(1,length(number));
for t=1:100
BB=R.*(1-exp(-a*v))*(1+r)^-t;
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
S=-S;
end