s=cell(1,5);
t=cell(1,5);
s{1}='A';s{2}='B';s{3}='C';s{4}='D';s{5}='E';
t{1}='B';t{2}='C';t{3}='D';t{4}='E';t{5}='A';
G=graph(s,t);
G.Edges.Weight = [20;35;15;20;22];
lowest_consume=distances(G);

poss=nchoosek(1:5,2);
for i=1:length(poss)
    disp("节点"+char(poss(i,1)+64)+"和节点"+char(poss(i,2)+64) ...
        +"之间的最低运输成本是"+string(lowest_consume(poss(i,1),poss(i,2)))+"K/MWh");
end
    