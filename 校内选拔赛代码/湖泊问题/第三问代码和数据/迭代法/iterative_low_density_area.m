%以迭代的方法找搜索点密度最小的区域

load depth_data.mat %导入各点数据，存储在变量data中 
hold on

%将初始各点绘制到屏幕上
for i=1:100
    plot(data(i,1),data(i,2),'kp');
    drawnow;
end

time=0;
while(time<10)%进行十次迭代
    data_choose=nchoosek(1:length(data),3); %确定各点排列组合可以组成的三角形个数
    density_square=[];%该变量为n*2的矩阵，第一列存储各区域点密度，第二列存储区域面积
    for i=1:length(data_choose)
        %使用海伦公式计算三角形面积
        pa=data(data_choose(i,1),1:2);
        pb=data(data_choose(i,2),1:2);
        pc=data(data_choose(i,3),1:2);
        ab=sqrt(sum((pa-pb).^2));
        bc=sqrt(sum((pb-pc).^2));
        ac=sqrt(sum((pa-pc).^2));
        p=(ab+bc+ac)/2;
        density_square(end+1,2)=sqrt(p*(p-ab)*(p-ac)*(p-bc));

        %判断位于三角形内部的点的个数
        %实现原理详见https://blog.csdn.net/zjjsd195/article/details/122385079
        n=0;
        for ii=1:length(data)
            if ii==data_choose(i,1)||ii==data_choose(i,2)||ii==data_choose(i,3)
                continue
            end
            tmp=data(ii,1:2);
            bav=[pa-pb,0];
            btv=[tmp-pb,0];
            bcv=[pc-pb,0];
            tav=[pa-tmp,0];
            cav=[pa-pc,0];
            babt=cross(bav,btv);
            btbc = cross(btv,bcv);
            bata = cross(bav,tav);
            taca = cross(tav,cav);
            if babt(3)*btbc(3)>0 && bata(3)*taca(3)>0
                n=n+1;
            end
        end
        %计算区域包含的点的总数时加上三个顶点
        density_square(end,1)=(n+3)/density_square(end,2);
    end
    sdcds=[data_choose,density_square];%把组成区域的顶点和对应的点密度、面积包含起来
    sdcds=sortrows(sdcds,4);%按照点密度的大小升序排列整个序列
    aaa=sdcds(1,:);%保留点密度最小的区域
    disp(aaa);%展示区域

    %将点密度最小的区域绘制在图像上
    x=[data(aaa(1),1),data(aaa(2),1),data(aaa(3),1),data(aaa(1),1)];
    y=[data(aaa(1),2),data(aaa(2),2),data(aaa(3),2),data(aaa(1),2)];
    plot(x,y,'r-o');
    drawnow;

    %将新选取的点放入data，并把它绘制在图像上
    data(end+1,:)=[mean(data(aaa(1:3),1)),mean(data(aaa(1:3),2)),0];
    plot(data(end,1),data(end,2),'kp');
    drawnow;
    %进行新一轮迭代
    time=time+1;
end
hold off
