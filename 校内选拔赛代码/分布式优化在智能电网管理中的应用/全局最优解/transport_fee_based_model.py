#变量排序：rab rac rad rae rba rbc rbd rbe rca rcb rcd rce rda rdb rdc rde rea reb rec red
         #uab uac uad uae uba ubc ubd ube uca ucb ucd uce uda udb udc ude uea ueb uec ued
         #s1  s2  s3  s4  s5  lra lrb lrc lrd lre lua lub luc lud lue
import torch
eta=0.01
alpha=1
renew_times=8100

def f(x):
    return c@x

def lag_function(x,lamada_):
    return f(x)+lamada_@(A@x-b)+alpha/2*((A@x-b)**2).sum()

def update_x(x):
    lag_function(x,lamada_).backward()
    new_x = x - eta * x.grad
    for i in range(len(new_x)):
        if i==20|i==22:
            if new_x[i]>0:
                new_x[i]=0
        else:
            if new_x[i]<0:
                new_x[i]=0
    x.data=new_x
    x.grad.zero_()

def update_lamada_(lamada_):
    new_lamada=lamada_+alpha*(A@x-b)
    lamada_.data=new_lamada

def pprint(i,x,lamada_):
    print(f'\n{i+1}th iter')
    print(f'f(x):{f(x)}')
    print(f'x:{x}')
    print(f'lamada: {lamada_}')
    print('constraints violation: ')
    print(A@x-b)   

def solve(x,lamada_):
    for i in range(renew_times):
        pprint(i,x,lamada_)
        update_x(x)
        update_lamada_(lamada_)


c=torch.tensor([20,35,55,35,20,15,35,55,35,15
                ,20,42,55,35,20,22,35,55,42,22
                ,0,0,0,0,0],dtype=torch.float32)
A=torch.tensor([[1,1,1,1,-1,0,0,0,-1,0
                 ,0,0,-1,0,0,0,-1,0,0,0
                 ,1,0,0,0,0],
                [-1,0,0,0,1,1,1,1,0,-1
                 ,0,0,0,-1,0,0,0,-1,0,0
                 ,0,1,0,0,0],
                [0,-1,0,0,0,-1,0,0,1,1
                 ,1,1,0,0,-1,0,0,0,-1,0
                 ,0,0,-1,0,0],
                [0,0,-1,0,0,0,-1,0,0,0
                 ,-1,0,1,1,1,1,0,0,0,-1
                 ,0,0,0,1,0],
                [0,0,0,-1,0,0,0,-1,0,0
                 ,0,-1,0,0,0,-1,1,1,1,1
                 ,0,0,0,0,1]],dtype=torch.float32)
b=torch.tensor([-10,10,-20,40,30],dtype=torch.float32)
lamada_=torch.tensor([0,0,0,0,0],dtype=torch.float32)
x=torch.tensor([100,100,100,100,100,100,100,100,100,100
                ,100,100,100,100,100,100,100,100,100,100
                ,1,1,1,1,1],dtype=torch.float32,requires_grad=True)

solve(x,lamada_)