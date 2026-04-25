function [cost,x1,x2,x3,h1] = bayes_branch_3_part(P3,operation,cost,varargin)
%本函数旨在处理三叉节点的半成品与零件的关系，在half_product中调用，无需单独启动

%设定常量
Cb1=2;Cb2=8;Cb3=12;
Cc1=1;Cc2=1;Cc3=2;
Cah=8;Cdh=6;
Ex1=P3(1);Ex2=P3(2);Ex3=P3(3);Eh1=P3(4);

if(isempty(varargin))%如果varargin内没有内容，执行"初始化"任务
    x1=logical([ones(1,ceil(1000*(1-Ex1))),zeros(1,floor(1000*Ex1))]);
    x2=logical([ones(1,ceil(1000*(1-Ex2))),zeros(1,floor(1000*Ex2))]);
    x3=logical([ones(1,ceil(1000*(1-Ex3))),zeros(1,floor(1000*Ex3))]);
    cost=cost+length(x1)*Cb1+length(x2)*Cb2+length(x3)*Cb3;
    x1=x1(randperm(1000));
    x2=x2(randperm(1000));
    x3=x3(randperm(1000));
    h1=[];
elseif(numel(varargin)==3)%如果varargin内有三个参数，执行"零件的检测与装配"任务
    x1=varargin{1};
    x2=varargin{2};
    x3=varargin{3};
    if operation(1)==true
        cost=cost+Cc1*length(x1);
        x1=remove(x1);
    end
    if operation(2)==true
        cost=cost+Cc2*length(x2);
        x2=remove(x2);
    end
    if operation(3)==true
        cost=cost+Cc3*length(x3);
        x3=remove(x3);
    end
    [h1,x1,x2,x3]=assemble(x1,x2,x3,Eh1);
    cost=cost+Cah*width(h1);

elseif(numel(varargin)==4)%如果varargin内有四个参数，执行"半成品的拆解"任务
    x1=varargin{1};
    x2=varargin{2};
    x3=varargin{3};
    hr1=varargin{4};
    if operation(4)==true
        cost=cost+Cdh*width(hr1);
        [x1,x2,x3]=disassemble(hr1,x1,x2,x3);
    end
    h1=[];
end
end

%下述函数与第二问中同名函数的本质相同，不再赘述
function [pt,pr]=remove(p)
if height(p)==4
    pt=p(:,p(4,:)==true);
    pr=p(:,p(4,:)==false);
else
    pt=p(p==true);
end
end
function [p,x1,x2,x3]=assemble(x1,x2,x3,e)
num=min(min(length(x1),length(x2)),length(x3));
tmp_x1=x1(1:num);
tmp_x2=x2(1:num);
tmp_x3=x3(1:num);
x1=x1((num+1):end);
x2=x2((num+1):end);
x3=x3((num+1):end);
p=(tmp_x1&tmp_x2)&tmp_x3;
p=[tmp_x1;tmp_x2;tmp_x3;p];
ind=find(p(4,:)==true);
ind_num=length(ind);
ind=ind(randperm(ind_num));
p(4,ind(1:floor(ind_num*e)))=false;
end

function [x1,x2,x3]=disassemble(pr,x1,x2,x3)
if ~isempty(pr)
    x1=[x1,pr(1,:)];
    x2=[x2,pr(2,:)];
    x3=[x3,pr(3,:)];
end
end