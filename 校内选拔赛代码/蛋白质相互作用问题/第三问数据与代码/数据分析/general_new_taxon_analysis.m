%该程序用于找出近十年新出现在数据库中的蛋白质频数变化
%并给出上述出现频率较高的蛋白质对应的taxonomy ID频数图
min_proportion=input("输入taxonomy ID的出现下限的百分值\n(不需添加百分号，推荐值为10):");
load("protein&taxon_data.mat")
load("protein_taxon_relation_data.mat")

oldest_protein=protein_data{1}(:,1);%oldest_protein用于存储老数据库中的蛋白质
newest_protein=protein_data{2}(:,1);%newest_protein用于存储新数据库中的蛋白质
new_protein=string(newest_protein(~ismember(newest_protein,oldest_protein)));
%new_protein用于存储只存在于新数据库中的蛋白质

new_taxon_ind=ismember(protein_taxon_relation,newest_protein);
new_taxon_ind=flip(new_taxon_ind,2);
new_taxon=protein_taxon_relation(new_taxon_ind);
tabulate_new_taxon=cell(tabulate(new_taxon));
%找出只存在于新数据库中的蛋白质对应的taxonomy ID，将其存储于变量tabulate_new_taxon中

large_portion_taxon_ind=[];
for i=1:length(tabulate_new_taxon)%将出现频率较高的taxonomy ID的索引保存于变量large_portion_taxon_ind中
    if(tabulate_new_taxon{i,3}>5)
        large_portion_taxon_ind(end+1)=i;
    end
end
large_portion_taxon=string(tabulate_new_taxon(large_portion_taxon_ind,1));
%将出现频率较高的taxonomy ID保存于变量large_portion_taxon中

disp("近十年研究中新出现的蛋白质中出现频率高于"+string(min_proportion)+"%的物种taxonomy ID：")
disp("(注：一种蛋白质可能有多个taxonomy ID)")
disp(large_portion_taxon);
