%该程序用于保存569个有效数据库中的taxonomy ID数据和最老和最新两个数据库的protein数据
%该程序需要约运行半个小时以上才能得出结果，请谨慎对待

taxon_data=cell(569,1);%变量taxon_data用于存储taxonomy ID数据
protein_data=cell(2,1);%变量protein_data用于存储protein数据
y=2013;m=4;d=3;%存储年月日
n=1;%用于计算数据库版本

while(y~=2024||m~=8)%导入各个数据库的数据
    taxon_string=strings(0);
    protein_string=strings(0);
    sf=sprintf('%d-%.2d-%.2d',y,m,d);

    disp("正在尝试导入"+string(sf)+"的数据");
    fid=fopen(sf);

    d=d+1;%迭代年月日
    if(m==2)
        if(any(y==[2016 2020 2024]))
            if(d>29)
                d=mod(d,29);
                m=m+1;
            end
        else
            if(d>28)
                d=mod(d,28);
                m=m+1;
            end
        end
    elseif(any(m==[1 3 5 7 8 10 12]))
        if(d>31)
            d=mod(d,31);
            m=m+1;
        end
    else
        if(d>30)
            d=mod(d,30);
            m=m+1;
        end
    end
    if(m==13)
        y=y+1;
        m=1;
    end
    if(fid==-1)%如果该数据库不存在，进入下一个循环
        clear fid;
        continue;
    end

    s=fgetl(fid);%丢弃第一行的数据
    while ~feof(fid)%保存每个数据库的数据
        s=fgetl(fid);
        if(s==""||s=="    ")
            break
        end
        s=split(string(s),';');
        taxon_string(end+1)=s(3);
        taxon_string(end+1)=s(6);
        if(n==1||n==569)
        protein_string(end+1)=s(1);
        protein_string(end+1)=s(4);
        end
    end
    fclose(fid);
    taxon_data{n}=cell(tabulate(taxon_string));%将taxonomy ID的频数表存储在taxon_data中
    taxon_data{n}(:,3)=[];%丢弃频数表中的百分数数据
    if(n==1)
    protein_data{1}=cell(tabulate(protein_string));%将protein的频数表存储在protein_data中
    protein_data{1}(:,3)=[];%丢弃频数表中的百分数数据
    end
    if(n==569)
    protein_data{2}=cell(tabulate(protein_string));%将protein的频数表存储在protein_data中
    protein_data{2}(:,3)=[];%丢弃频数表中的百分数数据
    end
    clear taxon_string;
    clear protein_string;
    taxon_data{n}{end+1,1}=sf;%将数据库的版本存储

    n=n+1;
end