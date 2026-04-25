%该程序用于计算存在于近十年始终存在于数据库中的蛋白质频数变化
%并给出其中变化最剧烈的蛋白质及其对应的taxonomy ID频数图
min_increase=input("输入蛋白质增量下限(推荐值为300):");
load("protein&taxon_data.mat")
load("protein_taxon_relation_data.mat")

old_protein_frequency=protein_data{1}(:,1:2);%old_protein_frequency用于存储老数据库中的蛋白质及频数
new_protein_frequency=protein_data{2}(:,1:2);%new_protein_frequency用于存储新数据库中的蛋白质及频数

old_protein_ind=ismember(new_protein_frequency(:,1),old_protein_frequency(:,1));
old_protein_ind=find(old_protein_ind);
new_protein_frequency=new_protein_frequency(old_protein_ind,:);%只保留新数据库和老数据库中都存在的蛋白质

increase_protein_frequency=new_protein_frequency;%increase_protein_frequency用于存储蛋白质及频数的变化量
for i=1:length(increase_protein_frequency)%计算存储蛋白质的频数的变化量
    ind=find(ismember(old_protein_frequency(:,1),increase_protein_frequency(i,1)));
    increase_protein_frequency{i,2}=increase_protein_frequency{i,2}-old_protein_frequency{ind,2};
end

drama_increase_ind=[];
for i=1:length(increase_protein_frequency)%找出其中频数变化量较高的蛋白质的索引   
    if(increase_protein_frequency{i,2}>min_increase)
        drama_increase_ind(end+1)=i;
    end
end
drama_increase_protein=string(increase_protein_frequency(drama_increase_ind,1));
%将频数变化量较高的蛋白质存入drama_increase_protein中
disp("近十年始终存在于数据库中且出现频数增加值超过"+string(min_increase)+"的蛋白质：")
disp(drama_increase_protein);

drama_increase_taxon_ind=find(ismember(protein_taxon_relation(:,1),drama_increase_protein));
drama_increase_taxon=protein_taxon_relation(drama_increase_taxon_ind,2);%将drama_increase_protein中蛋白质对应的taxonomy ID存储到drama_increase_taxon中
disp("上述蛋白质对应的taxonomy ID频数图如下");
disp("(注：一种蛋白质可能有多个taxonomy ID)")
tabulate(drama_increase_taxon);


