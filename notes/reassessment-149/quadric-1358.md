# 第 1358 轮　椭球射线判别式和一般凸内件的二次通量

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [一般矩阵通量](flux-1300.md) · [同轮径向递推](legendre-1358.md)

## 一　两类几何结论

设内件为 \(I=\{x^t A x<1\}\)，其中 A 为实正定对称阵，特征值按 \(\lambda_1\ge\lambda_2\ge\lambda_3>0\) 排列。若
\[
    \delta_A=( -\lambda_1+\lambda_2+3\lambda_3 )/3>0 ,
\]
取**任意**光滑外件 \(O\supset\bar I\)，记 \(s=\sqrt{x^t A x},\ h=|Ax|,\ n=Ax/h,\ \gamma=n\cdot\nu_O,\ \tau=|\nu_O\times n|/\gamma\)。若在整个外壁
\[
    \gamma>0,\qquad
    \tau\le \tfrac34\,\delta_A(s^2-1)/h^2,                            \tag{1}
\]
则任意 \(k>0\) 下 I 外光滑至壁的出射 Helmholtz 解不能在两壁上同时模长一。特别是原题所有指定的入射方向均排除同测。允许三轴互异，外壁可有负曲率，无需控制其二阶导数。

还有直接使用**任一双正主曲率光滑凸内件**的版本。设 I 壁两主曲率半径均在 \([a,b]\)，\(0<a\le b\)，光滑 \(O\supset\bar I\)。在外部用离 I 的距离 r、最近点 y、\(n=\nabla r=\nu_I(y)\)，取
\[
 h=r+a,\quad G(r)=\int_0^r (t+a)^2/(t+b)\,dt,\qquad
 \kappa=2G(r)/h^2\in(0,1).
\]
设外壁 \(\gamma=n\cdot\nu_O>0\)，同样定义 \(\tau\)，且 \(\tau\le3\kappa/4\)。则所有上述出射场 V 满足
\[
        \int_{\partial O}\frac{\gamma}{r+a}|V|^2\,dS
                       \le\int_{\partial I}\frac1a|V|^2\,dS .         \tag{2}
\]
直接比较两个加权面积，若左大于右就排除同测。特别地，若
\[
                     r>\max(0,b^2/a-2b)\quad\text{于外壁}             \tag{3}
\]
则面积条件自动成立。当 \(b\le2a\) 时允许任意正间隔。若 O 仅为辅助体而对手与它有公开共同片，也可只用该片的左侧权面积。

证明下文给出。两条结论仅用出射场，原题取 V 为内件散射场。没有将正频率调为本征值，也不预设可动壁族。

## 二　双源核和非负性

先假定 V 来自严格位于 I 内的紧光滑源 \(\mu\)，即 \(V=\int\Phi_y d\mu(y)\)，\(\Phi_y=e^{ik|x-y|}/(4\pi|x-y|)\)。实际外场的逼近见第五节。取 x 在 I 外或其壁上，v,w 分别为两源 y,z 指向 x 的单位方向。在该点取第三轴为 n 的正交右手标架，按 [1300 §三](flux-1300.md) 记
\[
 \zeta=(v_1+iv_2)/(1+v_3),\quad\eta=(w_1+iw_2)/(1+w_3),\quad Z=\zeta\bar\eta,
\quad B=(\zeta+\bar\eta,-i(\zeta-\bar\eta),1-Z),\quad u=1+Z .
\]
两类几何中 \(n\cdot v,n\cdot w>0\)，故两复变量模小于一。\(B\cdot B=u^2,\ v\cdot B=w\cdot B=u\)。记
\[
    Y=hn,\quad D_0=Y\cdot B=h(1-Z),\quad
    W=\frac{R B^t C B}{D_0^2},\quad D=D_0\sqrt{1-W},\qquad
    J=\iint\Phi_y\overline{\Phi_z}\Re(B/D)\,d\mu(y)d\bar\mu(z),        \tag{4}
\]
其中椭球情形 \(Y=Ax,\ R=s^2-1,\ C=A\)，距离情形 \(Y=(r+a)n,\ R=2G(r),\ C=\mathbf 1\)。取从 W 为零起的根。以下 \(\succeq\) 代表对任意有限源集的 Hermitian 核顺序，积均逐点相乘。设 \(M=(1+Z)/(1-Z)\)。

两种情形都有
\[
                      W\succeq\kappa M^2,\qquad W(v,v)<1,             \tag{5}
\]
椭球中 \(\kappa=\delta_A R/h^2\)。距离情形第一式是等号。椭球的核下界见第三节。对角上椭球情形
\((Ax\cdot v)^2>R\,v^t A v\)，由直线 \(x-tv\) 穿过 I 内部的二次方程判别式。距离情形令 \(F=(Y\cdot v)^2-2G\) 沿入射直线向外求导，有
\[
   F'=2(Y\cdot v)\{v^t(DY)v-\lambda\},\qquad
                           \lambda=(r+a)/(r+b).
\]
\(DY\) 的法、切特征值为 \(1,(r+a)/(r+r_1),(r+a)/(r+r_2)\)，其中 \(r_i\in[a,b]\) 为最近点两曲率半径，直接微分外法坐标可见。故从射线出 I 时严格正的 F 起，F 不减，得到 (5)。

由核 Cauchy 不等式有 \(|W(v,w)|<1\)，连同导数可在任一固定紧壳及紧源支集上一致使用平方根级数。式 (4) 不依赖所选标架，因 \(B/u=(v+w+i v\times w)/(1+v\cdot w)\)，所有比值都齐次为零，分支由幂级数固定。J 是实向量，因为交换源给共轭，实部只对向量核取。核非负性用于连续源时可由求积逼近。

## 三　椭球核中的方向平均

置 \(c(\zeta)=(1-\zeta^2,i(1+\zeta^2),-2\zeta)^t/\sqrt2\)，
\(E=\operatorname{tr}(A)\mathbf1-2A\)。直接乘开得
\[
 B^t A B=c(\zeta)^t E\overline{c(\eta)},\qquad
 c(\zeta)^t\overline{c(\eta)}=u^2 .
\]
设 E 最小和次小特征值为 \(e_1,e_2\)，p 为最小根对应的实单位特征向量。故
\(E\succeq e_2\mathbf1-(e_2-e_1)pp^t\) 作为三阶矩阵。关键是以下核估计
\[
       \frac{(p^tc(\zeta))\overline{p^tc(\eta)}}{(1-Z)^2}
                    \preceq \tfrac23 M^2 .                          \tag{6}
\]
这就给 \(B^tAB/(1-Z)^2\succeq (2e_1+e_2)M^2/3=\delta_A M^2\)，不要求 \(e_1\) 非负。

为证 (6)，将核级数的幂变量 \(\zeta^j\) 依次替换为同一有限源集的矩 \(x_j\)，即取这些幂次在各源处的同一复线性组合。矩指数衰减。写
\[
 r_j=(x_j,\sqrt2 x_{j+1},x_{j+2})^t,\qquad
 Q(a_0,a_1,a_2)=((a_0-a_2)/\sqrt2,i(a_0+a_2)/\sqrt2,-a_1)^t .
\]
Q 酉，令 \(z=Q^*p\)，则要证
\[
   \sum_{j\ge0}(j+1)|z^* r_j|^2
       \le \tfrac23\sum_{j\ge0}(j+1)|r_j|^2 .
\]
取 \(S_0(a,b,c)=(a,b/\sqrt2),\ S_1(a,b,c)=(b/\sqrt2,c)\)。二者的 \(S_i^*S_i\) 之和为单位阵。直接用 p 实可知 \(\sqrt2 S_i z\) 构成二维酉基。把 \((x_j,x_{j+1})\) 在此基中的坐标记为 \(y_{j0},y_{j1}\)。于是 \(z^*r_j=(y_{j0}+y_{j+1,1})/\sqrt2\)，右边未乘 \(2/3\) 的和为 \(\sum(2j+1)(|y_{j0}|^2+|y_{j1}|^2)\)。以 \(2j+1,2j+3\) 作权用 Cauchy 不等式，每对所需因子至多
\((j+1)((2j+1)^{-1}+(2j+3)^{-1})/2\le2/3\)。求和即证。

## 四　守恒、耗散和端点

取固定直角标架微分，在计算点使第三轴等于 n。按 [1300 §三](flux-1300.md) 的立体投影导数，\(B\cdot\nabla\zeta=B\cdot\nabla\bar\eta=0\)，两个势的相位导数相消，距离因子恰与 \(\operatorname{div}B\) 抵消。对共轭向量核也成立。故负散度只需将 (4) 的向量核换成标量
\[
               \Re\frac{B\cdot\nabla(D^2)}{2D^3}.
\]
椭球情形 \(B\cdot\nabla D_0=B^tAB,\ B\cdot\nabla R=2D_0\)，故散度恒零。距离情形 \(\nabla R=2\lambda Y\)，所需核取实部前为
\[
      \frac{B^t(DY-\lambda\mathbf1)B}{D_0^2}
                    (1-W)^{-3/2}.                                  \tag{7}
\]
末因子由幂级数为正半定核。前一阵在主切标架上对角为 \(l_1,l_2,l_3\)，其中
\(0\le l_i\le1-\lambda=l_3\)。除去正常数 \(1/h^2\)，第一因子的矩二次型为
\[
 l_3|x_0|^2+2(l_1+l_2)\sum_{j\ge1}j|x_j|^2
       +2(l_1-l_2)\Re\sum_{j\ge0}(j+1)x_{j+2}\bar x_j .
\]
用 \(2|x_{j+2}x_j|\le |x_j|^2+|x_{j+2}|^2\) 后，零阶至多损失 \(|l_1-l_2|\)，正阶至多损失 \(2j|l_1-l_2|\)，均可吸收。故两种情形都有 \(\operatorname{div}J\le0\)。

内壁 \(R=0,\ n=\nu_I\)，故 \(J\cdot\nu_I=|V|^2/h\)。在外壁将第一切轴沿 \(\nu_O\) 的切投影，置 \(T=(\zeta+\bar\eta)/(1-Z)\)，\(H=(1-W)^{-1/2}\)。外法向核为 \((\gamma/h)\Re((1+\tau T)H)\)。由幂级数，
\[
   1-\sqrt{1-W}+\tau T
       \succeq \kappa M^2/2+\tau T\succeq0
       \quad\text{若}\quad
                  \tau/\kappa\le(\sqrt{17}-1)/4 .                    \tag{8}
\]
最后一步，\(M^2\) 系数为 \(1,4,8,12,\ldots\)，T 为紧邻两副对角为一的三对角型。置 \(t=2\tau/\kappa>0\)，按对角权 \(1,1/t,1/t,\ldots\) 检查行对角占优，即第一行恰等，第二行要求 \(4\ge t^2+t\)，其后只需 \(8\ge2t\)，由加权配方即得。t 为零时直接成立。把 (8) 乘正核 H 得 \((1+\tau T)H\succeq1\)。对实部取核，遂有 \(J\cdot\nu_O\ge(\gamma/h)|V|^2\)。

## 五　外场极限和面积

椭球将 I 稍放大为 \(s<1+\epsilon\)，相应替换 \(A\mapsto A/(1+\epsilon)^2\)。距离情形则将 I 改为外平行体 \(r<\epsilon\)，同时 \(a,b\) 加 \(\epsilon\)。在新旧壁间用平滑截断场生成紧源，外侧仍是原 V。外壁的 n 不变，\(\kappa\) 一致趋于原值，原外壁 \(\kappa\) 有严格正下界，且 \(3/4<(\sqrt{17}-1)/4\)，故可应用 (8)。用散度定理并令 \(\epsilon\to0\)，即得
\[
                \int_{\partial O}\gamma |V|^2/h
                       \le \int_{\partial I}|V|^2/h .
\]

椭球取向量场 \(x/s^3\)，壳中散度为零，内壁向外分量为 \(1/h\)。写 \(\nu_O=\gamma(n+\eta),\ |\eta|=\tau\)，\(d_0=h^2/s^2\ge\lambda_3\)。则
\[
   \nu_O\cdot x/s^3=\frac{\gamma}{hs}(1+T_0),\quad
   |T_0|\le\tau\sqrt{d_0/\lambda_3-1}
       \le\frac{\delta_A(1-s^{-2})}{d_0}\sqrt{d_0/\lambda_3-1}
       \le(1-s^{-2})/2<s-1.
\]
这里用了 \(x\cdot n=s^2/h,\ |x|\le s/\sqrt{\lambda_3}\)，以及 \(\delta_A\le\lambda_3\)。故外壁左侧权面积严格较大。

距离情形下每条外法射线从 I 出发，穿 O 壁时因 \(\gamma>0\) 只能由内向外穿，故恰穿一次。在此图上 \(\gamma dS_O=\prod_i(1+r/r_i)dS_I\)，于是 (3) 保证
\(a\prod_i(1+r/r_i)\ge a(1+r/b)^2>r+a\)，得严格面积差。两类几何结论证毕。

**范围。** 利用了凸体外部的唯一最近点及出射源线的方向条件。椭球的判别式守恒不要求外壁凸，(1) 仍然要求整壁的倾角。一般凸内件的曲率半径上界、外壁角条件及面积比较尚不能从一次同测推出。
