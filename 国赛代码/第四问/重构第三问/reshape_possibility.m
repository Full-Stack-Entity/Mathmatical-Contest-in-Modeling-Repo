function  pe= reshape_possibility(p0,n)
%该函数对概率进行贝叶斯更新，在其他函数中调用，无需单独运行

theta=0.025;
x = optimvar('x',2);
eq1 =x(1)==p0*(x(1)+x(2));
eq2 =theta^2==(x(1)*x(2)) /(((x(1)+x(2))^2)*(x(1)+x(2)+1));
prob = eqnproblem;
prob.Equations.eq1 = eq1;
prob.Equations.eq2 = eq2;
x0.x = [1 1];
[sol,~,~] = solve(prob,x0);
alpha=sol.x(1);
beta=sol.x(2);
pe=(alpha+binornd(n,p0))/(alpha+beta+n);
end

