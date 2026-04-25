x=2*10^6:100:3.5*10^6;
[S1,R1,I1,B1]=optimals_function(x,0,0);
[S2,R2,I2,B2]=optimals_function(x,0.05,0.05);
[S3,R3,I3,B3]=optimals_function(x,0.1,0.1);

close all
hold on
plot(x,S1)
plot(x,S2)
plot(x,S3)
legend({'P','Pf(m1=0.05  m2=0.05)','Pf(m1=0.1  m2=0.1)'},'Location','south')
xlabel('Numbers of visitor N')
ylabel('Profit P/Pf')
title('Feedback''s Influence to Profit')
hold off

close all
hold on
plot(x,R1)
plot(x,R2)
plot(x,R3)
legend({'P','Pf(m1=0.05  m2=0.05)','Pf(m1=0.1  m2=0.1)'},'Location','south')
xlabel('Numbers of visitor N')
ylabel('Revenue R')
title('Feedback''s Influence to R')
hold off

close all
hold on
plot(x,I1)
plot(x,I2)
plot(x,I3)
legend({'P','Pf(m1=0.05  m2=0.05)','Pf(m1=0.1  m2=0.1)'},'Location','south')
xlabel('Numbers of visitor N')
ylabel('Environment-related potential loss I')
title('Feedback''s Influence to I')
hold off

close all
hold on
plot(x,B1)
plot(x,B2)
plot(x,B3)
legend({'P','Pf(m1=0.05  m2=0.05)','Pf(m1=0.1  m2=0.1)'},'Location','east')
xlabel('Numbers of visitor N')
ylabel('Infrastructure spending B')
title('Feedback''s Influence to B')
hold off
