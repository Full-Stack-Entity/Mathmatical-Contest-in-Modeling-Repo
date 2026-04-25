%该程序用于通过数据库的版本数确认数据库文件的名称
y=2013;m=4;d=3;
n=1;
version=char(input("输入你要寻找的数据库版本："));

if(version<=569)
    while((n-1)~=version&&(y~=2024||m~=8))
        sf=sprintf('%d-%.2d-%.2d',y,m,d);
        fid=fopen(sf);
        d=d+1;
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
        if(fid==-1)
            clear fid;
            continue;
        end
        fclose(fid);
        n=n+1;
    end
    disp("第"+string(n-1)+"个版本的数据库是"+string(sf));
else
    disp("数据库不存在");
end