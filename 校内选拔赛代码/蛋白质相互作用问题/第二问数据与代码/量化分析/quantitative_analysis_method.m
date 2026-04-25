%本程序用于计算数据库中蛋白质的重要性
%本程序要运行半个小时以上才能得出结果，具体时间与对照组的选取有关

load("protein_interaction_graph.mat")%导入蛋白质相互作用关系无向图
load("five_most_high_frequent_protein.mat")%导入第一问筛选出的前五个蛋白质
N=G_protein.Nodes;
N=N{:,1};%变量N用于储存无向图的各个节点

control_group=input("输入你想设置的对照组蛋白质，蛋白质都被用1到90905之间的一个数替代" + ...
    "\nPS:如果想要输入多个数，请用中括号括起且每个数字之间空一个格");

%将实验组和对照组蛋白质的名称存储起来
frequent_proteins=string(fts(:,1));
control_group_proteins=strings(0);
for i=1:length(control_group)
    control_group_proteins(end+1,1)=string(N{control_group(i)});
end

QI=zeros(5+length(control_group),1);%QI用于存储各个蛋白质的重要性量化指标
bins=conncomp(G_protein);%找到无向图的连通分量

for i=1:5
    for ii=1:length(N)
        disp("正在计算筛选出的第"+string(i)+"个蛋白质和全体第"+string(ii)+"个蛋白质的关联");
        if(bins(ii)==1)%仅当两个节点同属一个连通子图才进行以下计算
            P=shortestpat(G_protein,char(frequent_proteins(i))...
                ,N{ii},'Method','unweighted');%找出两个蛋白质之间的最短路径
            if(length(P)~=1)
                QI(i)=QI(i)+(1/(length(P)-1))^2;%计算蛋白质重要性量化指标
            end
        end
    end
end

for i=6:(5+length(control_group))
    for ii=1:length(N)
        disp("正在计算对照组第"+string(i-5)+"个蛋白质和全体第"+string(ii)+"个蛋白质的关联");
        if(bins(control_group(i-5))==bins(ii))%仅当两个节点同属一个连通子图才进行以下计算
            if(control_group(i-5)==ii)
                continue;
            end
            P=shortestpath(G_protein,char(control_group_proteins(i-5))...
                ,N{ii},'Method','unweighted');%找出两个蛋白质之间的最短路径
            QI(i)=QI(i)+(1/(length(P)-1))^2;%计算蛋白质重要性量化指标
        end
    end
end
disp("第一问筛选得到的蛋白质重要性：")
for i=1:5
    disp(frequent_proteins(i)+":"+string(QI(i)));
end
disp("对照组蛋白质重要性：")
for i=6:(5+length(control_group))
    disp(control_group_proteins(i-5)+":"+string(QI(i)));
end


