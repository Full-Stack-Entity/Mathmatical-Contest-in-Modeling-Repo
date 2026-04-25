%本程序绘制出多次模拟退火算法计算出的最优收益的图像
cal_limit=2000;%超参数cal_limit,用于控制退火的次数上限，避免函数运行时间过长
stop_limit=40;%超参数stop_limit,用于判断退火优化过程是否终止
lambda=0.995;%T为退火过程中的温度，lambda为衰减权重
many=20;

best_E=Inf;
best_operation=[];
my_axes=axes;
my_axes.XLim=[0,many+1];
my_axes.XLabel.String="退火模拟优化的次数";
my_axes.YLabel.String="退火模拟优化的收益结果";
drawnow;
hold on;
for batch=1:many
    T=10^5;
    operation=true(1,16);%operation中各个位分别反映是否进行某个特定的决策行为
    E=half_product(operation);
    %half_product为优化的目标函数，其接受operation，返回一个值


    accept_value_table=true(1,stop_limit);
    %变量accept_value_table存储logical数组，记录最近的若干轮退火过程中E的值是否发生了更新
    times=0;%存储退火的次数，
    while (times<cal_limit)&&(any(accept_value_table))%退火过程
        new_operation=xor(operation,logical(randi([0 1],1,16)));
        E_new=half_product(new_operation);
        accept_value_table(1:end-1)=accept_value_table(2:end);
        if E_new<E
            E=E_new;
            operation=new_operation;
            accept_value_table(end)=true;
        elseif rand(1)<exp((E-E_new)/T)
            E=E_new;
            operation=new_operation;
            accept_value_table(end)=true;
        else
            accept_value_table(end)=false;
        end
        T=lambda*T;%更新退火温度
        times=times+1;
        disp("正在执行第"+batch+"次模拟退火优化的第"+times+"次迭代")
    end
    %展示本轮最优决策方案即方案收益
    disp("决策方案:"+" 第"+times+"次迭代"+"，当前温度约为"+round(T))
    disp("是否检查半成品1："+operation(1)+" 是否检查半成品2："+operation(2))
    disp("是否检查半成品3："+operation(3)+" 是否检查成品："+operation(4))
    disp("是否拆解成品："+operation(5)+" 是否检查零件1："+operation(6))
    disp("是否检查零件2："+operation(7)+" 是否检查零件3："+operation(8))
    disp("是否拆解半成品1："+operation(9)+" 是否检查零件4："+operation(10))
    disp("是否检查零件5："+operation(11)+" 是否检查零件6："+operation(12))
    disp("是否拆解半成品2："+operation(13)+" 是否检查零件7："+operation(14))
    disp("是否检查零件8:"+operation(15)+" 是否拆解半成品3："+operation(16))
    disp("决策方案收益为"+-E+"元");
    disp("  ");
    disp("最新输出的决策方案为近似全局最优规划方案")
    plot(batch,-E,'ro');
    drawnow;
    if(E<best_E)
        best_E=E;
        best_operation=operation;
    end
end
hold off
disp(batch+"次模拟退火得到的近似最优方案及其收益如下：")
disp("决策方案:"+" 第"+times+"次迭代"+"，当前温度约为"+round(T))
    disp("是否检查半成品1："+best_operation(1)+" 是否检查半成品2："+best_operation(2))
    disp("是否检查半成品3："+best_operation(3)+" 是否检查成品："+best_operation(4))
    disp("是否拆解成品："+best_operation(5)+" 是否检查零件1："+best_operation(6))
    disp("是否检查零件2："+best_operation(7)+" 是否检查零件3："+best_operation(8))
    disp("是否拆解半成品1："+best_operation(9)+" 是否检查零件4："+best_operation(10))
    disp("是否检查零件5："+best_operation(11)+" 是否检查零件6："+best_operation(12))
    disp("是否拆解半成品2："+best_operation(13)+" 是否检查零件7："+best_operation(14))
    disp("是否检查零件8:"+best_operation(15)+" 是否拆解半成品3："+best_operation(16))
    disp("决策方案收益为"+-best_E+"元");