%本程序用于筛选在最新版数据库中出现频率前五高的蛋白质

fid=fopen('2024-07-29');%打开最新版本的数据库
protein_string=strings(0);
s=fgetl(fid);%去掉文件第一行

while ~feof(fid)
    s=fgetl(fid);%逐行读取文件
    if(s=="")
        break;
    end
    s=split(string(s),';');
    protein_string(end+1)=s(1);%将每一行关于蛋白质的内容存储在protein_string中
    protein_string(end+1)=s(4);
end

ts=cell(tabulate(protein_string));%将蛋白质的频数表存储在变量ts中
fre=[];
for i=1:length(ts)
    fre(end+1)=ts{i,2};%提取蛋白质的出现频数
end
[sorted_fre,ind]=sort(fre,'descend');
ts=ts(ind,:);%对蛋白质频数表按照出现顺序排列

fts=ts(1:5,:);%提取其中出现频率前五高的蛋白质
disp("综合数据，最重要的五个蛋白质是:");
for i=1:5
    disp(string(fts{i,1}));
end


