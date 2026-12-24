# 第 1492 轮　任意临界球迹的正分布与双实列剩余

[临界填充](width-1489.md) · [真场型](pole-1490.md) · [支撑柱](angled-1489.md) · [正测度两行检验](positive-1491.md)

**纸笔推导，接触矩阵未求证书。** 波数一，单件 \(D\subset B_a,\ a=\pi\)，可贴球。对手不限。这里不作容量、小开口、场放大或几何极限假设。得到由同一 D 选定的正概率密度 p，使**每一入射**的真实迹减掉其均值乘 p 后，剩余在球面 \(H^{1/2}\) 一致有界。更具体地，剩余满足一个带交叉项的实二阶矩阵不等式，可以逐模消尽，并入 1491 的两行检验。剩余一般不趋零，故 1491 的数值证书不能直接使用。

## 一　两个支路用同一组实型

球面用概率面积，体积用 \(dx/(4\pi a^2)\)。沿用 [1490 式 (1)](pole-1490.md) 的实型 E（该处记 L）、实乘子 A、B 和实心球压力 q。对 \(X_D=\{w\in H^1(B_a):w|_D=0\}\) 和补零真实场 U 有
\[
 E(w,U)=\langle\gamma w,q+(A+iB)h\rangle,\qquad
 E(w,w)=\|\nabla w\|^2-\|w\|^2+a^{-1}\langle\gamma w,(N+1)\gamma w\rangle ,
\]
其中 \(h=\gamma U,\ N_l=l\)。迹均值为零时
\[
 E(w,w)\ge \mathcal D(\gamma w,\gamma w),\qquad
 \mathcal D(b,c)=\sum_{l\ge1}d_l\langle b_l,c_l\rangle,\quad
 d_l=j_{l-1}(a)/j_l(a),\qquad d_1=0 .
\]
正角阶正则填充给该式，余项在整球零迹，能量非负。E 在 \(X_D\) 的实零均迹子空间上对每个固定 D 强制。事实上等号零只允许球首模加一次角正则项，解析且在非空开集 D 消失，故全零。若无强制，取单位一阶范数的反例列，用弱一阶、强二范数及 E 下半连续得极限为零，再由 E 定义即矛盾。此处不声称强制常数统一。

若 \(X_D\) 的迹空间非零，对某函数取绝对值可得均迹正。按 E 在完整 \(X_D\) 上是否非负选一实函数 \(\psi\)，令 \(p=\gamma\psi\ge0,\ \int p=1\)。

* \(\rho=0\)。若 E 非负，在均迹一上最小化 E。由上段强制性可取极小元。取绝对值不增 E（N 项用球内静态调和延拓），均迹不减，重归一后 E 不增。因此可取非负极小元，满足 \(E(\psi,w)=t\int\gamma w,\ t=E(\psi,\psi)\ge0\)。
* \(\rho=1\)。若 E 有负方向，直接取该方向的绝对值再将均迹归一，得 \(E(\psi,\psi)<0\)。零均迹上 E 非负，故分母严格正。此处不需要算负根或估计谱隙。

若迹空间为零，下文可取 \(\rho=0,\ p=1\)，一切含均值项为零，无需 \(\psi\)。

取 \(|b|=1,\ b h=u+i v,\ \int u=f=|\int h|\)，于是 \(\int v=0\)。均值零时 b 任取。令
\[
 m=f p,\quad z=u-m,\quad q_1+i q_2=bq,\quad
 L_1=q_1+A u-Bv,\qquad L_2=q_2+B u+A v.
\]
令 \(Z=\Re(bU)-f\psi,\ V=\Im(bU)\)，两者均迹零。由真场测试
\[
 E(Z,V)=\langle z,L_2\rangle,\qquad E(V,V)=\langle v,L_2\rangle,\qquad
 E(Z,Z)\le\langle z-\rho m,L_1\rangle .
\]
末式在零支用 \(E(\psi,Z)=0\)，在一支展开平方并舍掉 \(f^2 E(\psi,\psi)\)。故
\[
 \boxed{
 T=\begin{pmatrix}
 \langle z-\rho m,L_1\rangle-\mathcal D(z,z)&\langle z,L_2\rangle-\mathcal D(z,v)\\
 *&\langle v,L_2\rangle-\mathcal D(v,v)
 \end{pmatrix}\succeq0,\qquad
 O=\langle u,Bu\rangle+\langle v,Bv\rangle+\langle u,q_2\rangle-\langle v,q_1\rangle=0 .}\tag{1}
\]
O 为 \(E(\Re(bU),V)=E(V,\Re(bU))\)。零支另有 \(\langle m,L_2\rangle=0\)。这里 p 与支路可对固定件的全部真束共同使用。任何球外线性接触都要同时满足 (1)。

## 二　带权消元与统一的剩余控制

以下各阶用实正交球谐，逐项求和，零阶球谐为一。写 \(s=(\Re b,\Im b)^t\)。每个正阶球谐分量令 \(x=(z,v)^t,\ W=d-A\)，此节内 m 也写作该项系数。取乘子 \(\left(\begin{smallmatrix}\alpha&\eta\\\eta&\beta\end{smallmatrix}\right)\succeq0\)，零支另可取任意实 \(\lambda\)，一支固定 \(\lambda=0\)。由 (1)
\[
 O-\alpha T_{11}-2\eta T_{12}-\beta T_{22}+\lambda\langle m,L_2\rangle\le0 .
\]
正阶每项写为
\[
 x^tJx+2m g^t x+h_*m^2+x^t F s+m c^t s ,
\]
其中
\[
\begin{split}
 J&=\begin{pmatrix}
 (1-2\eta)B+\alpha W&(\alpha-\beta)B/2+\eta W\\
 *&B+\beta W
 \end{pmatrix},\quad
 g=\tfrac12\binom{(2-2\eta+\lambda)B-\alpha(1-\rho)A}
 {-(\alpha\rho+\beta)B+\lambda A},\\
 h_*&=(1+\lambda)B+\rho\alpha A,\qquad
 F s=\binom{(1-2\eta)q_2-\alpha q_1}{-q_1-\beta q_2},\quad
 c^t s=(1+\lambda)q_2+\alpha\rho q_1.
\end{split}                                                     \tag{2}
\]
零阶只有 \(h_* f^2+ f c^t s\)，按 \(B_0=1,\ A_0=0\) 及零阶 q 取值。若 J 正定且高阶 \(J\succeq c_* l I\)，置
\[
 H_l=h_*-g^tJ^{-1}g,\quad e=c-F^t J^{-1}g,\quad
 \xi=J^{1/2}x+J^{-1/2}(mg+F s/2),\quad
 Q=\tfrac14\sum_{l\ge1,j}F^tJ^{-1}F .
\]
赋 \(H_0=1+\lambda,\ e_0=c_0\)。每项配方给
\[
       0\ge\sum|\xi|^2+\sum_{l\ge0}H_l\|m_l\|^2
                                  + f\,s^t[e]-s^t Qs,             \tag{3}
\]
其中 e 按球谐合成二列函数，方括号是以 p 平均。q 的系数衰减快于任意幂，故 e 光滑。\(A_l=O(1/l)\) 和 B 快降给 \(g^tJ^{-1}g=O(l^{-3})\)。任一正 p 有 \(\|m_l\|^2\le(2l+1)f^2\)，由加法公式和 Jensen 得出。可保留任意有限组 \(w_l\ge0,\ l\ge1\)，取
\[
 \delta=1+\lambda-\sum_{l\ge1}(2l+1)(w_l-H_l)_+,\qquad
 Y(\omega)=\big(\sqrt{w_l}\,Y_{lj}(\omega)\big)_{lj}.
\]
于是 \(\sum H_l\|m_l\|^2\ge\delta f^2+f^2\|[Y]\|^2\)。只需对高阶负部求和，不能将全部高阶的正系数也当作绝对可和。

**非空性及定量余量。** 两支均可取 \(\alpha=\beta=\tau=1/4,\ \eta=\lambda=0,\ w=0\)。此时 \(J=(B+\tau W)I\)，
\[
 H_l=
 \begin{cases}
  (\tau Bd-\tau^2(A^2+B^2)/4)/(B+\tau W),&\rho=0,\\
  (\tau Bd+\tau^2(AW-B^2))/(B+\tau W),&\rho=1 .
 \end{cases}                                                     \tag{4}
\]
由 [1489 乘子表](width-1489.md) 有 \(B_1+\tau W_1\ge0.832\)，\(A^2+B^2\le1\)，\(W_l>0,\ d_l>1\) 对 \(l\ge2\) 成立。因此一支在 \(l\ge2\) 时 \(H_l\ge0\)，仅需扣去 \(3\tau^2/0.832\)，得 \(\delta>0.77\)。零支的 \(2\le l\le4\) 同样非负，因 \(B\ge0.15\)。对 \(l\ge5\)，用 Hankel 比递推及上一阶比值模不超过一，
\[
 \sqrt{A_l^2+B_l^2}\le\frac{\pi}{2l-1-\pi}\le\frac{2.7}l,\qquad
 W_l\ge(2l+1)/\pi-0.4-2.7/l\ge l/2 .
\]
总扣除至多
\[
 \frac{3\tau^2}{4\cdot0.832}
   +\frac{\tau}{4}\,2.7^2\,2\cdot 2.2\sum_{l\ge5}l^{-2}
 <0.56 ,
\]
末和用 \(1/4\)。因此零支 \(\delta>0.44\)。

由 (3) 和 \(|s|=1\) 得 \(f+\|\xi\|_{\ell^2}\le C\)，常数绝对。因 \(\sum_{l\ge1}(2l+1)g^tJ^{-1}g<\infty\)，回代即证
\[
           \boxed{\ \|h-(\textstyle\int h)p\|_{H^{1/2}(S^2)}\le C .\ }     \tag{5}
\]
未借用 1489 的一次范数界。一支还得 \(\|h\|_{H^{-1/2}}\le C\)，因 \(H_l\sim\tau\pi/(2l)\) 且 (3) 控制正部。故该支的弱测度极限不能有点质量。具体地，m 非负，在角半径 r 的帽中取一张值一、二倍帽外零的截断，其半阶范数由二范数和一阶范数插值为 \(O(\sqrt r)\)，故帽质量 \(O(\sqrt r)\)。余项由 (5) 给出同结论。零支不能照用这一推论。

## 三　把不受控的角分布保留在两行检验里

固定任意有限组球外接触，取复线性测量行 \(\mathcal L\)，如 [1491 第一节](positive-1491.md) 或 [1489 式 (5)](angled-1489.md)。所有行乘 b 再上下堆叠为实列。令 \(D s\) 为实心球贡献 \(b\mathcal L U_{B_a}\)，\(P_{lj}\) 为球谐 \(Y_{lj}\) 的出射传播经 \(\mathcal L\) 所得的实列。正阶 \(C_{lj}\) 的两列是该项和它在原复行上乘 i 后的实列。因此若接触成立，
\[
                 D s+\sum_{l\ge0,j} P_{lj}m_{lj}+\sum_{l\ge1,j} C_{lj} x_{lj}=0 .
\]
对正阶设 \(\widetilde P=P-CJ^{-1}g,\ K=CJ^{-1/2}\)，零阶 \(\widetilde P_0=P_0\)。置 \(\widetilde D=D-\frac12\sum C J^{-1}F,\ G=\sum KK^t\)，两和限正阶。于是
\[
               \widetilde D s+f[\widetilde P]+\sum K\xi=0 .
\]
各接触点严格在球外，传播系数连同有限阶导数按角阶指数衰减，所有和收敛。高阶核只需处理 \(\widetilde P,e,G,\widetilde D,Q\) 的快速余项及 \(\delta\) 的标量扣除。

若 \(\delta>0\)，任取两行实矩阵 L、R，定义
\[
 \begin{split}
 A_* &=\operatorname{sym}(L\widetilde D)-Q
                        -\tfrac14 L G L^t-RR^t,\\
 Z(\omega)&=e(\omega)+L\widetilde P(\omega)-2R Y(\omega).
 \end{split}
\]
一条不离散真场相位的充分判别是
\[
                  \boxed{\quad 4\delta A_*-Z(\omega)Z(\omega)^t\succ0
                            \quad(\omega\in S^2).\quad}             \tag{6}
\]
确实，给 (3) 右侧加 \(s^t L\) 乘接触等式，分别将 \(\xi\) 和 \(f[Y]\) 配方，得
\[
                 0\ge s^t A_*s+ f\,s^t[Z]+\delta f^2.
\]
(6) 先平均再用 Jensen 给严格相反结论。该推导也覆盖 \(f=0\)。分别排除两支即可，不要求两支系数相同。同一件的多个接触可同时堆叠，p、s 和全部剩余只有一套。若接触用最远支撑球，只能先取 [1489](width-1489.md) 的 \(r>4.49343\)，任意单件没有理由把下端直接推到 6.43。

这里给出的是全单件可用的分相不等式及其接触充分式。没有核验 (6) 在所需接触区间可行，更没有把有界剩余按小量忽略。若在某区间找不到乘子，不能据此恢复可实现的真壁。
