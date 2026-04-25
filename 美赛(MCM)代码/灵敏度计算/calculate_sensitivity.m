%先计算b1和b2
sample=300000;

b1A=10.^(0.5*randn(sample,1)-6);
b2A=3*randn(sample,1)+35;
b1B=10.^(0.5*randn(sample,1)-6);
b2B=3*randn(sample,1)+35;

RA=Revenue(b1A,b2A);
RB=Revenue(b1B,b2B);
RAB1=Revenue(b1B,b2A);
RAB2=Revenue(b1A,b2B);

R=[RA;RB];
VR=sum((R-mean(R)).^2)/sample;
VR1=sum(RB.*(RAB1-RA))/sample;
VR2=sum(RB.*(RAB2-RA))/sample;
ER1=sum((RA-RAB1).^2)/(2*sample);
ER2=sum((RA-RAB2).^2)/(2*sample);

SR1=VR1/VR
SR2=VR2/VR
STR1=ER1/VR
STR2=ER2/VR

T0A=randn(sample,1)+4;
T0B=randn(sample,1)+4;
rA=randn(sample,1)+10;
rB=randn(sample,1)+10;

BA=Loss(T0A,rA);
BB=Loss(T0B,rB);
BAB1=Loss(T0B,rA);
BAB2=Loss(T0A,rB);
B=[BA;BB];

VB=sum((B-mean(B)).^2)/sample;
VB1=sum(BB.*(BAB1-BA))/sample;
VB2=sum(BB.*(BAB2-BA))/sample;
EB1=sum((BA-BAB1).^2)/(2*sample);
EB2=sum((BA-BAB2).^2)/(2*sample);

SB1=VB1/VB
SB2=VB2/VB
STB1=EB1/VB
STB2=EB2/VB