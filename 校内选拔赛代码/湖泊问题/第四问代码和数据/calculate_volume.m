number_of_splice=3000;%给出要切片的数量
load("depth_data.mat")%导入各点数据，存储在变量data中

%对x,y区域进行切片
xn=linspace(-30,30,number_of_splice+1);
yn=linspace(-30,30,number_of_splice+1);
v=0;%v用于保存容积

[X,Y]=meshgrid(xn,yn);%对xn，yn进行二维拓展
Z=griddata(data(:,1),data(:,2),data(:,3),X,Y,'v4');%以data各列数据为样本，X,Y为区域进行插值处理

%计算各个切片区域的体积，进行求和
for m=1:number_of_splice
    for n=1:number_of_splice
        if(Z(m,n)>0 && Z(m+1,n)>0 && Z(m,n+1)>0 && Z(m+1,n+1)>0)
            v=v+((Z(m,n)+Z(m+1,n)+Z(m,n+1)+Z(m+1,n+1))/4)*(60000/number_of_splice)^2;
        end
    end
end
mesh(X,Y,Z);%绘制出插值图像
disp("容积为"+string(v)+"立方米");
