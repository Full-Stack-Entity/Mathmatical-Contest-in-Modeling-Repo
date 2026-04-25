function R=Revenue(b1,b2)

number=2*10^6;
Rmax=1.84*10^8;

R1=Rmax*(1-exp(-b1*number));
R2=b2*number;
R=R1+R2;