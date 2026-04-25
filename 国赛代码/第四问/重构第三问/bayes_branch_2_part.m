function [cost,x7,x8,h3] = bayes_branch_2_part(P2,operation,cost,varargin)
%本函数旨在处理三叉节点的半成品与零件的关系，在half_product中调用，无需单独启动

%设定常量
Cb7=8;Cb8=12;
Cc7=1;Cc8=2;
Cah=8;Cdh=6;
Ex7=P2(1);Ex8=P2(2);Eh3=P2(3);

if(isempty(varargin))%如果varargin内没有内容，执行"初始化"任务
    x7=logical([ones(1,ceil(1000*(1-Ex7))),zeros(1,floor(1000*Ex7))]);
    x8=logical([ones(1,ceil(1000*(1-Ex8))),zeros(1,floor(1000*Ex8))]);
    cost=cost+length(x7)*Cb7+length(x8)*Cb8;
    x7=x7(randperm(1000));
    x8=x8(randperm(1000));
    h3=[];
elseif(numel(varargin)==2)%如果varargin内有两个参数，执行"零件的检测与装配"任务
    x7=varargin{1};
    x8=varargin{2};
    if operation(1)==true
        cost=cost+Cc7*length(x7);
        x7=remove(x7);
    end
    if operation(2)==true
        cost=cost+Cc8*length(x8);
        x8=remove(x8);
    end
    [h3,x7,x8]=assemble(x7,x8,Eh3);
    cost=cost+Cah*width(h3);
elseif(numel(varargin)==3)%如果varargin内有三个参数，执行"半成品的拆解"任务
    x7=varargin{1};
    x8=varargin{2};
    hr3=varargin{3};
    if operation(3)==true
        cost=cost+Cdh*width(hr3);
        [x7,x8]=disassemble(hr3,x7,x8);
    end
    h3=[];
end

%下述函数与第二问中同名函数的本质相同，不再赘述
    function [pt,pr]=remove(p)
        if height(p)==3
            pt=p(:,p(3,:)==true);
            pr=p(:,p(3,:)==false);
        else
            pt=p(p==true);
        end
    end

    function [p,x1,x2]=assemble(x1,x2,e)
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
        p(3,ind(1:floor(ind_num*e)))=false;
    end

    function [x1,x2]=disassemble(pr,x1,x2)
        if ~isempty(pr)
            x1=[x1,pr(1,:)];
            x2=[x2,pr(2,:)];
        end
    end
end