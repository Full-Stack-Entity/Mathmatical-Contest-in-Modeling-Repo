%本程序用于绘制出最新版数据库中蛋白质相互作用关系对应的无向图

fid=fopen('2024-07-29');%打开最新版本的数据库

ap=strings(0);
bp=strings(0);
s=fgetl(fid);%去掉文件第一行
while ~feof(fid)
    s=fgetl(fid);%逐行读取文件
    if(s=="")
        break;
    end
    s=split(string(s),';');
    ap(end+1)=s(1);%将蛋白质对的关系存储在ap，bp两个string数组中
    bp(end+1)=s(4);
end
G_protein=graph(ap,bp);%通过关系刻画无向图
plot(G_protein);%将关系图绘制出来