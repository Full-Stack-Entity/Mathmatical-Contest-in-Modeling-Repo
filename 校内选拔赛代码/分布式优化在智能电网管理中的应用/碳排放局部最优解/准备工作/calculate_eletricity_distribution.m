%本程序的目的是计算出二氧化碳总消耗量最少且二氧化碳
total_electricity_support=120+20+70+140+110+50+160+10+120+40;
total_electricity_consume=150+200+180+130+130;
recyclable_electricity_support=120+70+110+160+120;
disp("各个区域的能源总供应量为"+string(total_electricity_support)+"MWh")
disp("各个区域的能源总消耗量为"+string(total_electricity_consume)+"MWh")
disp("为了优化可再生能源的使用，全部的"+string(recyclable_electricity_support) ...
    +"MWh的可再生能源都应当被使用")

unrecyclable_electricity_consume=total_electricity_consume-recyclable_electricity_support;
total_carbon_output=500*unrecyclable_electricity_consume+100*recyclable_electricity_support;
average_carbon_output=total_carbon_output/5;
disp("因此，需要消耗的不可再生能源总量为"+string(unrecyclable_electricity_consume)+"MWh");
disp("由此计算出所有能源消耗产生的二氧化碳总量为"+string(total_carbon_output)+"kg");
disp("为了保证每个节点的能源消耗量都较少,每个节点应当均摊"+average_carbon_output+"kg的二氧化碳消耗");

coefficient_equation=[1,1;100,500];
A=[150;average_carbon_output];B=[200;average_carbon_output];
C=[180;average_carbon_output];D=[130;average_carbon_output];
E=[130;average_carbon_output];

optimal_distribution=[];
disp("因此，")
eletricity_consume=coefficient_equation\A;
optimal_distribution(end+1,1:2)=eletricity_consume;
disp("A区域应消耗"+string(eletricity_consume(1))+"MWh可再生能源和" ...
    +string(eletricity_consume(2))+"MWh不可再生能源")
eletricity_consume=coefficient_equation\B;
optimal_distribution(end+1,1:2)=eletricity_consume;
disp("B区域应消耗"+string(eletricity_consume(1))+"MWh可再生能源和" ...
    +string(eletricity_consume(2))+"MWh不可再生能源")
eletricity_consume=coefficient_equation\C;
optimal_distribution(end+1,1:2)=eletricity_consume;
disp("C区域应消耗"+string(eletricity_consume(1))+"MWh可再生能源和" ...
    +string(eletricity_consume(2))+"MWh不可再生能源")
eletricity_consume=coefficient_equation\D;
optimal_distribution(end+1,1:2)=eletricity_consume;
disp("D区域应消耗"+string(eletricity_consume(1))+"MWh可再生能源和" ...
    +string(eletricity_consume(2))+"MWh不可再生能源")
eletricity_consume=coefficient_equation\E;
optimal_distribution(end+1,1:2)=eletricity_consume;
disp("E区域应消耗"+string(eletricity_consume(1))+"MWh可再生能源和" ...
    +string(eletricity_consume(2))+"MWh不可再生能源")
