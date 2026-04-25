%本函数用于分析企业生产过程的决策，从而优化企业的收益
times=100;%超参数times，决定每种决策方案单独计算的次数
limit=2000;%超参数limit，决定while循环的最大次数

%输入各种成本、费用
Cb1=4;
Cb2=18;
Cc1=input("请输入零配件1的检测成本:");
Cc2=input("请输入零配件2的检测成本:");
Ccp=input("请输入成品的检测成本:");
Ct=input("请输入不合格成品的调换成本:");
Cd=input("请输入不合格成品的拆解成本:");
Ca=6;
M=56;

%输入零件和成品组装的故障率
E1=input("请输入零配件1的次品率:");
E2=input("请输入零配件2的次品率:");
Ep=input("请输入成品的组装故障率:");
E1=reshape_possibility(E1,248);
E2=reshape_possibility(E2,248);
Ep=reshape_possibility(Ep,248);

proper_n=248;


operation=[];%该变量用于存放各种方案的收益
bestcost=-100;best_C=[];%bestcost用于存储最大收益，best_C存储最大收益对应的决策策略
for a1=0:1%a1代表是否检测零配件1
    for a2=0:1%a2代表是否检测零配件2
        for a3=0:1%a3代表是否检测成品
            for a4=0:1%a4代表是否拆解不合格的正品
                cost=[];
                C=logical([a1 a2 a3 a4]);%将a1到a4四个变量存储到C中，表示一种决策策略
                disp("正在计算第"+(8*a1+4*a2+2*a3+a4+1)+"种策略");
                disp(C);
                for i=1:times
                    %初始化零配件1、2的排列，存储在x1和x2中，其中true表示合格品，false表示次品
                    x1=logical([ones(1,ceil(1000*(1-E1))),zeros(1,floor(1000*E1))]);
                    x2=logical([ones(1,ceil(1000*(1-E2))),zeros(1,floor(1000*E2))]);
                    tmp_cost=-length(x1)*Cb1-length(x2)*Cb2;%tmp_cost用于存储一轮模拟中的总收益
                    x1=x1(randperm(1000));
                    x2=x2(randperm(1000));
                    time=0;%time变量用于保存while循环的次数，和limit搭配避免死循环
                    while ((~isempty(x1)&&~isempty(x2))&&(time<=limit))
                        time=time+1;
                        x1=x1(randperm(length(x1)));
                        x2=x2(randperm(length(x2)));
                        if C(1)==true%判断是否检测零配件1并更新收益
                            tmp_cost=tmp_cost-Cc1*length(x1);
                            x1=remove(x1);
                        end
                        if C(2)==true%判断是否检测零配件2并更新收益
                            tmp_cost=tmp_cost-Cc2*length(x2);
                            x2=remove(x2);
                        end
                        [p,x1,x2]=assemble(x1,x2,Ep);%组装x1和x2,将成品对应序列保存在p中并更新收益
                        tmp_cost=tmp_cost-Ca*width(p);
                        if C(3)==true%判断是否检测成本并更新收益
                            tmp_cost=tmp_cost-Ccp*width(p);
                            [p,pr]=remove(p);%不合格的成品被从p中剔除，保存在pr中
                        else
                            pr=[];
                        end
                        if C(4)==true%判断是否拆解不合格的成品并更新收益
                            tmp_cost=tmp_cost-Cd*width(pr);
                            [x1,x2]=disasemble(pr,x1,x2);%将pr拆解变回零件，存储回x1，x2中
                        end
                        [p,pr]=remove(p);%成品投入市场，强制替换不合格产品并更新收益
                        tmp_cost=tmp_cost-Ct*width(pr)+M*width(p);
                        if C(4)==true%判断是否拆解不合格的成品并更新收益
                            tmp_cost=tmp_cost-Cd*width(pr);
                            [x1,x2]=disasemble(pr,x1,x2);
                        end
                        if(time==limit&&i==times)
                            disp("提醒：决策循环直到设定的上限仍未终止，疑似陷入死循环，收益结果可信度低")
                        end
                    end
                    cost(end+1)=tmp_cost;%将该轮模拟得到的收益存储在cost中
                end
                operation(end+1)=mean(cost);%将cost中存储数据的平均数存入operation中，代表该种决策行为的收益
                if operation(end)>bestcost
                    bestcost=operation(end);%更新最大收益和最大收益对应的决策方法
                    best_C=C;
                end
                disp("决策方案：");%展示决策方案和对应收益
                disp("是否检测零件1："+C(1));
                disp("是否检测零件2："+C(2));
                disp("是否检测成品："+C(3));
                disp("对不合格成品是否拆解："+C(4));
                disp("综合收益为"+operation(end)+"元");
                disp(" ");
            end
        end
    end
end
disp("收益最大化为"+bestcost+"元");%展示最大收益和最大收益对应的决策方法
disp("利益最大化的决策方案为：");
disp("是否检测零件1："+best_C(1));
disp("是否检测零件2："+best_C(2));
disp("是否检测成品："+best_C(3));
disp("对不合格成品是否拆解："+best_C(4));
disp(" ");

function [pt,pr]=remove(p)%该函数用于将不合格的零件/成品从原数据中剔除
if height(p)==3
    pt=p(:,p(3,:)==true);
    pr=p(:,p(3,:)==false);
else
    pt=p(p==true);
end
end

function [p,x1,x2]=assemble(x1,x2,Ep)%该函数用于组装零件并随机生成组装导致的不合格成品
num=min(length(x1),length(x2));
tmp_x1=x1(1:num);
tmp_x2=x2(1:num);
x1=x1((num+1):end);
x2=x2((num+1):end);
p=tmp_x1&tmp_x2;
p=[tmp_x1;tmp_x2;p];
ind=find(p(3,:)==true);
ind_num=length(ind);
ind=ind(randperm(ind_num));
p(3,ind(1:floor(ind_num*Ep)))=false;%此处计算组装导致的不合格产品数目时向下取整，以避免死循环
end

function [x1,x2]=disasemble(pr,x1,x2)%该函数用于拆解不合格的成品
if ~isempty(pr)
    x1=[x1,pr(1,:)];
    x2=[x2,pr(2,:)];
end
end



