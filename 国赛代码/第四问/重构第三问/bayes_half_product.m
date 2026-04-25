function E = bayes_half_product(operation)
%该函数为模拟退火算法的目标函数，在SSA_operation中调用，无需单独启动
%该函数与第二问的函数有许多相似之处，因此只在存在重大区别的地方添加注释，其余部分内容请参考问题二中的注释
%该函数和第二问函数的最大区别在于其只执行某个特定决策方案下的函数的值，而不会遍历整个解空间
times=100;
limit=5000;

Cap=8;
Cch=4;Ccp=6;
Cdp=10;

P=0.1;
P3=[reshape_possibility(P,248),reshape_possibility(P,248),reshape_possibility(P,248),reshape_possibility(P,248)];
P2=[reshape_possibility(P,248),reshape_possibility(P,248),reshape_possibility(P,248)];

m=200;t=40;
cost=[];
Ep=reshape_possibility(P,248);

for i=1:times
    time=0;
    tmp_cost=0;
    %本函数只负责处理半成品的检测、成品的组装、检测与拆解等
    %涉及零件与半成品之间的关系的部分由branch_3_part和branch_2_part完成

    %初始化零件的状态
    [tmp_cost,x1,x2,x3,h1]=bayes_branch_3_part(P3,operation(6:9),tmp_cost);
    [tmp_cost,x4,x5,x6,h2]=bayes_branch_3_part(P3,operation(10:13),tmp_cost);
    [tmp_cost,x7,x8,h3]=bayes_branch_2_part(P2,operation(14:16),tmp_cost);

    %记录零件的使用情况
    empty_status=[~isempty(x1),~isempty(x2),~isempty(x3),~isempty(x4)...
        ,~isempty(x5),~isempty(x6),~isempty(x7),~isempty(x8)];
    while (time<=limit)&all(empty_status)
        %实现零件的装配
        [tmp_cost,x1,x2,x3,h1]=bayes_branch_3_part(P3,operation(6:9),tmp_cost,x1,x2,x3);
        [tmp_cost,x4,x5,x6,h2]=bayes_branch_3_part(P3,operation(10:13),tmp_cost,x4,x5,x6);
        [tmp_cost,x7,x8,h3]=bayes_branch_2_part(P2,operation(14:16),tmp_cost,x7,x8);
        time=time+1;
        %operation各个位具体含义已经在SSA_operation.m脚本中阐明，不再赘述
        if(operation(1)==true)
            tmp_cost=tmp_cost+Cch*width(h1);
            [h1,hr1]=remove(h1);
        else 
            hr1=[];
        end
        if(operation(2)==true)
            tmp_cost=tmp_cost+Cch*width(h2);
            [h2,hr2]=remove(h2);
        else 
            hr2=[];
        end
        if(operation(3)==true)
            tmp_cost=tmp_cost+Cch*width(h3);
            [h3,hr3]=remove(h3);
        else
            hr3=[];
        end

        [p,h1,h2,h3]=assemble(h1,h2,h3,Ep);
        tmp_cost=tmp_cost+Cap*width(p);

        if(operation(4)==true)
            tmp_cost=tmp_cost+Ccp*width(p);
            [p,pr]=remove(p);
        else
            pr=[];
        end
        [p,tmp_pr]=remove(p);
        tmp_cost=tmp_cost+t*width(tmp_pr)-m*width(p);
        pr=[pr,tmp_pr];

        if(operation(5)==true)
        tmp_cost=tmp_cost+Cdp*width(pr);
        [h1,h2,h3]=disassemble(pr,h1,h2,h3);
        end
        %实现对半成品的拆解
        [tmp_cost,x1,x2,x3]=bayes_branch_3_part(P3,operation(6:9),tmp_cost,x1,x2,x3,hr1);
        [tmp_cost,x4,x5,x6]=bayes_branch_3_part(P3,operation(10:13),tmp_cost,x4,x5,x6,hr2);
        [tmp_cost,x7,x8]=bayes_branch_2_part(P2,operation(14:16),tmp_cost,x7,x8,hr3);
        empty_status=[~isempty(x1),~isempty(x2),~isempty(x3),~isempty(x4)...
            ,~isempty(x5),~isempty(x6),~isempty(x7),~isempty(x8)];
    end
    cost(end+1)=mean(tmp_cost);
end
E=mean(cost);%计算多轮模拟的平均值
end

%下述函数与第二问中同名函数的本质相同，不再赘述
function [ht,hr]=remove(h)
if height(h)==4
    ht=h(:,h(4,:)==true);
    hr=h(:,h(4,:)==false);
elseif height(h)==3
    ht=h(:,h(3,:)==true);
    hr=h(:,h(3,:)==false);
elseif height(h)==12
    ht=h(:,h(12,:)==true);
    hr=h(:,h(12,:)==false);
else
    ht=h;
    hr=[];
end
end

function [p,h1,h2,h3]=assemble(h1,h2,h3,Ep)
num=min(width(h1),min(width(h2),width(h3)));
tmp_h1=h1(:,1:num);
tmp_h2=h2(:,1:num);
tmp_h3=h3(:,1:num);
h1=h1(:,(num+1):end);
h2=h2(:,(num+1):end);
h3=h3(:,(num+1):end);
p=(tmp_h1(4,:)&tmp_h2(4,:))&tmp_h3(3,:);
p=[tmp_h1;tmp_h2;tmp_h3;p];
ind=find(p(12,:)==true);
ind_num=length(ind);
ind=ind(randperm(ind_num));
p(3,ind(1:floor(ind_num*Ep)))=false;
end

function [h1,h2,h3]=disassemble(pr,h1,h2,h3)
if ~isempty(pr)
    h1=[h1,pr(1:4,:)];
    h2=[h2,pr(5:8,:)];
    h3=[h3,pr(9:11,:)];
end
end