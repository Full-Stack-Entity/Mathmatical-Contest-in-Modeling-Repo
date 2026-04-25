%采取最小二乘法拟合三次多项式曲面
%实现原理详见https://blog.csdn.net/u012366767/article/details/82732395

load depth_data.mat %导入各点数据，存储在变量data中

%利用data中的各列数据构建系数矩阵A
xxx=data(:,1).^3;
xxy=data(:,1).*data(:,1).*data(:,2);
xyy=data(:,1).*data(:,2).*data(:,2);
yyy=data(:,2).^3;
xx=data(:,1).^2;
xy=data(:,1).*data(:,2);
yy=data(:,2).^2;
A=[xxx,xxy,xyy,yyy,xx,xy,yy,data(:,1),data(:,2),ones(100,1)];

%反解方程组得到各个未知系数，将其存储在向量a中
a=A\data(:,3);
disp(a);

%用a中的数据得到函数表达式f
syms x;
syms y;
f=a(1)*x^3+a(2)*y*x^2+a(3)*x*y^2+a(4)*y^3+a(5)*x^2+a(6)*x*y+a(7)*y^2+a(8)*x+a(9)*y+a(10);

%将f从sym函数转化为函数句柄，并绘制其图像
f=matlabFunction(f);
ezsurf(f,[-40,40,-40,40]);
