%该程序用于保存protein和taxonomy ID之间的键值关系
protein_taxon_relation=strings(0);%该变量用于保存protein和taxonomy ID的键值表
fid=fopen('2024-07-29');%打开最新版本的数据库
s=fgetl(fid);%丢弃第一行的数据

while(~feof(fid))%逐行读取数据库中的数据
    s=fgetl(fid);
    if(s==""||s=="    ")
        break
    end
    s=split(s,';');
    protein_taxon_relation(end+1,1)=string(s(1))+" "+string(s(3));
    protein_taxon_relation(end+1,1)=string(s(4))+" "+string(s(6));
end
protein_taxon_relation=unique( ...
    protein_taxon_relation,'stable');%把键值表唯一化
for i=1:length(protein_taxon_relation)%把键和值拆开
    tmp=strsplit(protein_taxon_relation(i,1));
    protein_taxon_relation(i,1)=tmp(1);
    protein_taxon_relation(i,2)=tmp(2);
end
