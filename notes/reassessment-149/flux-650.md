# 第 650 轮　调和层上允许外法向偏转的出射通量

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [630 的固定面恒等式](convex-630.md) · [几何结论](slope-650.md) · [逆审](strategy-650.md)

## 一　假设及结论

在光滑凸体 \(I\Subset B\) 间取内零外一的调和函数 \(h\)，
\(w=|\nabla h|>0,\ n=\nabla h/w,\ H=dn|_{T},\ A=(\kappa_1+\kappa_2)/2,\ D=(\kappa_1-\kappa_2)/2,\ m=A-|D|\)。
球的主曲率取正。用 [630](ring-630.md) 的凸层性，故 \(m\ge0\)。有 \(a=\partial_n n=\nabla_T\log w,\ \partial_n\log w=-2A\)，由 Hessian 对称和调和性。

在待积分的闭层带上写
\[
 V=\int \Phi_y\,d\mu(y),\qquad \Phi_y=\frac{e^{ikr_y}}{4\pi r_y},
 \qquad r_y=|x-y|,\quad (x-y)/r_y=p_y+c_y n .
\]
\(\mu\) 为紧支撑有限复测度，\(p_y\) 切向。取光滑非负函数 \(\psi(h)\)，令
\[
 s=w\psi(h),\quad Q=\frac{1+s}{1-s},\quad \rho=\frac{w}{1-s},
 \quad K=\frac{\partial_n s}{1-s}=\frac{w^2\psi'-2As}{1-s}.
\]
要求对带上每点及所有源
\[
                    0\le s<c_y,\qquad K\le 2m .                    \tag{1}
\]
以下构造实向量场 \(J\) 满足
\[
 \operatorname{div}J\le0,\qquad J\cdot n=w|V|^2\quad(s=0).
\]
若单位向量 \(\nu\) 满足 \(\nu\cdot n>0,\ |\nu\times n|\le s\)，则
\[
                J\cdot\nu\ \ge\ \frac{w(n\cdot\nu)}{1-s^2}|V|^2 .    \tag{2}
\]
结论与频率无关，保留所有源的相干叠加。

## 二　双源核

实切平面用复数编码，内积取 \(\Re(u\bar v)\)。对源 \(y,z\) 记
\[
 \zeta=\zeta_y=\frac{p_y}{1+c_y},\quad\eta=\zeta_z,\quad Z=\zeta\bar\eta,
 \quad b=(1-QZ)^{-1},\quad f=(1-Z)b,\quad U=\zeta b+\eta\bar b.
\]
因 \(Q|\zeta_y|^2=Q(1-c_y)/(1+c_y)<1\)，所用级数连同一阶微分在每个这样的紧带一致绝对收敛。令
\[
 J=\iint \Phi_y\overline{\Phi_z}\ \rho\left[(\Re f)n+U\right]
                d\mu(y)\,d\bar\mu(z).
\]
实向量核在交换源时不变，换标架不改变向量。向量的实分量分别与复测度积分，结果实。出射相位与切向编码不能混用。由
\(p_y=2\zeta/(1+|\zeta|^2),\ c_y=(1-|\zeta|^2)/(1+|\zeta|^2)\) 得
\[
 c_y\Re f+p_y\cdot U=c_z\Re f+p_z\cdot U=\Re[(1+Z)b].
\]
这里 \(p_y\cdot U=2\Re[(|\zeta|^2+Z)b]/(1+|\zeta|^2)\)。所以散度中两势的 \(ik\) 项消失，径向衰减贡献
\(-(1/r_y+1/r_z)\Re[(1+Z)b]\)，已提出公共因子 \(\rho\Phi_y\overline{\Phi_z}\)。

在计算点取正交切标架，使投影联络在三方向均为零，并在此点以 \(1,i\) 表示两主方向。可先任取标架再旋转指定点值和一阶联络。方向导数为
\[
 D_e\zeta=\frac{e-\zeta^2\bar e}{2r_y}
            -\frac{He+\zeta^2\overline{He}}2,\qquad
 D_n\zeta=-\frac{\zeta}{r_y}-\frac{a+\zeta^2\bar a}2 .
\]
第一式见 630，第二式由
\(D_n p_y=-c_y p_y/r_y-c_y a,\ \partial_n c_y=(1-c_y^2)/r_y+p_y\cdot a\)。
在 \(Q\) 固定时
\[
 D_e U=b^2(D_e\zeta+Q\zeta^2\overline{D_e\eta})+
             \bar b^2(D_e\eta+Q\eta^2\overline{D_e\zeta}),\qquad
 f_Z=(Q-1)b^2 .
\]
计算 \(\sum_{e=1,i}\Re(\bar eD_eU)+2A\Re f+\partial_n\Re f\)。

* \(1/r_y\) 的系数是 \(\Re[b^2(1-QZ^2-(Q-1)Z)]=\Re[(1+Z)b]\)。另一源同理，恰抵消径向衰减。
* 曲率项用 \(\sum\bar e He=2A,\ \sum\bar e\overline{He}=2D\)，在取实部前为
\[
 2Af-b^2\{2A(1+QZ^2)+(Q+1)D(\zeta^2+\bar\eta^2)\}
 =-(Q+1)b^2[2AZ+D(\zeta^2+\bar\eta^2)].
\]
* 法向微分还含标架转动
\[
 (D_n Z)_{\rm turn}=-(1+Z)(\zeta\bar a+\bar\eta a)/2 .
\]
另有 \(\operatorname{div} U-\operatorname{div}_T U=-a\cdot U\)、密度的切导以及 \(Q\) 的切导。记 \(g=\nabla_T\log\rho-a=(Q-1)a/2,\ l=\nabla_T Q=(Q^2-1)a/2\)。这三项之和是
\[
 \Re[(\zeta\bar g+\bar\eta g)b+(\zeta\bar l+\bar\eta l)Z b^2].
\]
由 \(b+(Q+1)Z b^2=(1+Z)b^2\)，与 \(\Re[f_Z(D_nZ)_{\rm turn}]\) 抵消。仅把 \(Q\) 取作层号的函数通常做不到。

还要保留 \(Q,\rho\) 的法导。它们满足 \(\partial_n Q=(Q+1)K,\ \partial_n\log\rho=-2A+K\)。

## 三　散度符号

令 \(\zeta_y^+=\zeta_y,\ \zeta_y^-=\overline{\zeta_y}\)，定义
\[
 L_j^\pm=\int\Phi_y(\zeta_y^\pm)^j\,d\mu(y),\quad
 F_0=1,\ P_0=0,\quad F_j=(Q-1)Q^{j-1},\quad P_j=j(Q+1)Q^{j-1}\quad(j\ge1).
\]
两列共用原复测度。展开 \(f=\sum F_jZ^j,\ (Q+1)b^2=\sum P_{j+1}Z^j\) 后
\[
 \frac{\operatorname{div}J}{\rho}=\frac12\sum_{\pm}\sum_{j\ge0}
 \left[(\partial_n F_j+(-2A+K)F_j-2A P_j)|L_j^\pm|^2
       -2D P_{j+1}\Re(L_{j+2}^\pm\overline{L_j^\pm})\right].        \tag{3}
\]
交叉项来自 \(\zeta^2+\bar\eta^2\) 的两项，取核实部给出两个符号各半。用
\(2|L_{j+2}L_j|\le Q|L_{j+2}|^2+Q^{-1}|L_j|^2\)。
对 \(j\ge1\)，对角系数至多增加 \(|D|(P_{j+1}/Q+QP_{j-1})=2|D|P_j\)。又
\[
 \partial_nF_j=K P_j\left(1-\frac{j-1}{jQ}\right)\le 2m P_j
\]
包括 \(K<0\) 在内。用 \(-2A+K\le0\) 即得非正。对 \(j=0\) 至多为
\(-2A+K+|D|(Q+1)/Q\le K-2m\le0\)。实际上若有余量 \(2m-K\)，则
\[
                 \operatorname{div}J\le-\rho(2m-K)|V|^2.           \tag{4}
\]

## 四　外法向

法向和切向分量为
\[
 J_n/\rho=\tfrac12\sum_{\pm,j}F_j |L_j^\pm|^2,\qquad
 J_T/\rho=\sum_{j\ge0} Q^j
 \big(L_{j+1}^+\overline{L_j^+}+L_j^-\overline{L_{j+1}^-}\big).
\]
后式编码两个实分量。\(s=0\) 时 \(J_n=w|V|^2\)。否则令 \(\tau=|\nu\times n|/(\nu\cdot n)\le(Q-1)/(2\sqrt Q)\)。固定一个符号取 \(a_j=\sqrt{F_j}|L_j|\)。则 \(J\cdot\nu/(\rho\, n\cdot\nu)\) 至少是两列下式的平均
\[
 \sum_{j\ge0}a_j^2-\frac{2\tau}{\sqrt{Q-1}}a_0a_1
          -\frac{2\tau\sqrt Q}{Q-1}\sum_{j\ge1}a_j a_{j+1}.
\]
从 \(j=1\) 起的平方和减去相邻积和至少为 \(a_1^2/2\)，用相邻差平方展开即可。配方得
\[
 \frac{J\cdot\nu}{\rho\,n\cdot\nu}\ge
 \left(1-\frac{2\tau^2}{Q-1}\right)|V|^2
 \ge\frac{Q+1}{2Q}|V|^2 .
\]
由于 \(\rho(Q+1)/(2Q)=w/(1-s^2)\)，即得 (2)。这一步需整张积分壁满足倾角条件，即使只对其中一片使用已知模长。

