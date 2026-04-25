%本程序的目的是为了画出热门的taxonomy ID在各个版本数据库中的频数变化柱状图
load("protein&taxon_data.mat")
load("popular_taxon_data.mat")

for i=1:length(popular_taxon)
    frequency_data=[];
    for ii=65:length(taxon_data)%从2014-07-27开始统计
        ind=find(ismember(taxon_data{ii}(:,1),char(popular_taxon(i))));
        frequency_data(end+1)=taxon_data{ii}{ind,2};
    end
    figure;
    bar(frequency_data);   
    xlabel('数据库版本');    
    ylabel('出现频率');   
    title(char("taxonomy ID:"+popular_taxon(i)));
end