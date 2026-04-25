load("lowest_transport.mat")
load("support_consume_data.mat")

elec_diff=original_support-optimal_distribution;

total_consume=@(x)lowest_consume(1,2)*abs(x(1))+lowest_consume(1,3)*abs(x(2))...
    +lowest_consume(1,4)*abs(x(3))+lowest_consume(1,5)*abs(x(4))...
    +lowest_consume(2,3)*abs(x(5))+lowest_consume(2,4)*abs(x(6))...
    +lowest_consume(2,5)*abs(x(7))+lowest_consume(3,4)*abs(x(8))...
    +lowest_consume(3,5)*abs(x(9))+lowest_consume(4,5)*abs(x(10));

A=[1,1,1,1,0,0,0,0,0,0;
    -1,0,0,0,1,1,1,0,0,0;
    0,-1,0,0,-1,0,0,1,1,0;
    0,0,-1,0,0,-1,0,-1,0,1;
    0,0,0,-1,0,0,-1,0,-1,-1];
b=elec_diff(:,2);
ind=find(b==abs(b));
b(ind)=-b(ind);
A(ind,:)=-A(ind,:);

xs=repelem(-1000,1,10);

opts = optimoptions('fmincon','Algorithm','active-set', ...
    'MaxFunctionEvaluations',200000,'MaxIterations',30000);
x = fmincon(total_consume,xs,A,b,[],[],[],[],[],opts);