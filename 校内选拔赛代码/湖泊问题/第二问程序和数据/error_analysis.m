load("depth_data.mat")
load("fitted_function.mat")

error=abs(f(data(:,1),data(:,2))-data(:,3));
average_err=mean(error);
std_err=std(error);
disp("样本点的平均误差为"+string(average_err));
disp("样本点的误差标准差为"+string(std_err));