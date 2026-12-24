# 第 1076 轮　两处独立腔极点的精确调谐和交叉反馈

[1075 单腔调谐](ports-1075.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

固定三维波数一，纯束 \(e^{id\cdot x}\)，出射远幅按 \(e^{ir}/r\) 的系数归一。只处理双面声软壁开有限孔的分析问题。本文不负责把腔、闭合部分和孔缘做成原题的光滑实体。全篇是待复核的纸笔推导。

## 一　数据及传递矩阵

取同一球 \(B_a\) 中闭包分离的两处光滑有界连通流体腔 \(\Omega_i\)，\(i=1,2\)。各有简单 Dirichlet 特征值 1。允许各腔独立光滑微调，使对应简单特征值 \(\lambda_i=1+\delta_i\) 作为局部坐标，即可在 \(\delta_i=0\) 两侧任意小量上作连续选择。腔变化由固定光滑域上的光滑微分同胚给出，保持下述孔周邻域不动。若以光滑参数给出且根的微分非零，局部坐标条件由反函数定理满足。整体几何、球及所有非调谐选项在缩孔前固定。

每腔有非空有限组不同孔心 \(y_{ip}\in S_a=\partial B_a\)，各点在两组间也互不相同，在其固定邻域 \(\Omega_i\) 与 \(B_a\) 重合。记 \(\phi_i(\delta_i)\) 为连续选择的实归一模，\(q_i(\delta_i)=\partial_{\nu_{\Omega_i}}\phi_i(\delta_i)\)，相应孔上法向为球径向。给任意有限非零实点权
\[
 G_i=\sum_p w_{ip}\delta_{y_{ip}},\qquad
 q_{ip}=q_i(0)(y_{ip})\ne0,\qquad w_{ip}/q_{ip}>0 .
\]
末式是几何输入的符号条件，允许同一组有正、负两种权。可先按需要选择模的整体符号，孔径只负责绝对值。一般固定腔不能靠改变半径逆转个别孔的符号。取 [1075 §三](ports-1075.md) 的立体投影小圆孔，半径为
\(\epsilon l_{ip},\ l_{ip}=(w_{ip}/(C_*q_{ip}))^{1/3}\)，固定 \(l_{ip}\) 不随微调改变。

令 \(P^+\) 为球外出射 Dirichlet 解算子，\(\Lambda^+=\partial_r P^+\)，\(q_B\) 为实心球在本束下的真实外法导。配对 \([f,g]\) 双线性，积分使用实际球面面积。记
\[
 \begin{aligned}
 \Phi_i&=(P^+G_i)_\infty,\qquad b_i=[G_i,q_B]=4\pi\Phi_i(-d),\\
 M_{ij}&=\Re\int_{S^2}\overline{\Phi_i(\omega)}\Phi_j(\omega)\,d\omega,\\
 C_{ij}&=[G_i,\Lambda^+G_j]\quad(i\ne j),\qquad C_{ii}=0 .
 \end{aligned}
\]
只在不同组间对 \(\Lambda^+\) 的核逐点取值。禁止用同组点测度直接代入其对角奇性。\(C\) 复对称，\(\Im C_{ij}=M_{ij}\) 于 \(i\ne j\)。\(M\) 严格正定。

**结论。** 任取两个实数 \(t_1,t_2\)。当 \(\epsilon>0\) 充分小，可选两份正微调 \(\delta_i\asymp\epsilon^3\)，仍保持外部频率一。则真实双腔开孔解在球面上的公共孔迹 \(g\) 补零后有
\[
 \begin{split}
    g\,dS&\rightharpoonup z_1 G_1+z_2 G_2,\\
    \Big(\operatorname{diag}(t_i-i M_{ii})-C\Big)z
      &=b,\qquad z=(z_1,z_2)^{\mathsf T}.                              \tag{1}
 \end{split}
\]
等价矩阵为 \(\operatorname{diag}(t_i)-\Re C-iM\)。极限为总变差有界的测度弱星收敛。球外相对实心球的散射修正在任意外域紧集局部光滑收敛至 \(\sum_i z_i P^+ G_i\)，其远幅在全部方向按任意固定 \(C^k\) 收敛至 \(\sum_i z_i\Phi_i\)。这些结论对有界的 \(t_i\) 和单位实方向一致。调参只依赖 \(t_i\) 和几何，不依赖 d。

## 二　正则部分、跨孔核和一致逆

记 \(\mathcal V_i\subset H^{1/2}(S_a)\) 为支在第 i 组孔闭包的整球迹空间，\(\mathcal V=\mathcal V_1\oplus\mathcal V_2\)。固定截断可分开两组，范数与整球范数一致可比。下文 \(q_i\) 未注明参数时取**微调后的实际值**，在另一组上补零。腔内 Dirichlet 求解在频率一、\(\delta_i\ne0\) 时分裂为
\[
 v_i=-\phi_i\,\frac{[q_i,g_i]}{\delta_i}+w_i,\qquad
 w_i\perp\phi_i,\quad (\Delta+1)w_i=-[q_i,g_i]\phi_i,\qquad
 w_i|_{\partial\Omega_i}=g_i .
\]
这是 Green 公式，\(g_i\) 在相应壁上只在孔处非零。\(T_i g_i=\partial_{\nu_{\Omega_i}}w_i\) 为内侧正则 DtN，延至 \(\delta_i=0\)，实且双线性对称。

说明这里微调不破坏 [1075 §二](ports-1075.md) 的紧性。拉回固定域后 Dirichlet 能量和质量的系数在光滑范数连续，第一型与质量之和一致强制。其解算子由逆公式连续，紧嵌入给谱投影，孤立简单根用固定小围道积分选投影后归一取实模。边界正则性迭代给模在固定接触片连同法导光滑收敛。其余 Dirichlet 谱到一有统一正距。在该正交补上 \(-\Delta-1\) 的逆可等价改写为全腔 \(-\Delta_D-1\) 加上该简单模的正交投影后求逆再投影，因被挪动的特征值为 \(1+\delta_i\)，离零有余量。此逆从 \(L^2\) 到 \(H^2\cap H^1_0\) 一致有界，拉回后由算子逆公式连续。具体地，给迹作调和提升 h，再投影 \(h_\perp=h-[h,\phi_i]_{\Omega_i}\phi_i\) 到模正交补，体配对下 \([h,\phi_i]_{\Omega_i}=-[q_i,g_i]/(1+\delta_i)\)。则 \(w_i=h_\perp+(-\Delta_D-1)^{-1}_{\perp}h_\perp\)，即上述分解。因此 \(T_i\) 与球内 Laplace DtN 之差，在固定孔邻域上是紧算子连续族。余下调和提升之差在孔邻域调和且同迹，内部和贴壁估计与单腔相同。

写 \(\Lambda_{ij}=\Lambda^+|_{i\leftarrow j}\) 表示输入限第 j 组、测试限第 i 组。不同组的核是光滑的。可直接验证如下。球谐符号
\(\mu_n=-(n+1)/a+r_n/a\)，
\(r_n=a h_{n-1}^{(1)}(a)/h_n^{(1)}(a)=O(1/n)\)
由 [1075 §二](ports-1075.md) 给出。递推 \(r_n=a^2/(2n-1-r_{n-1})\) 逐次给任意固定阶的逆幂展开。分布核的第 n 项为
\((2n+1)\mu_n P_n(x)/(4\pi a^2)\)，\(x=y\cdot y'/a^2\)。乘 \(1-x\) 使符号变为
\[
    \mu_n-\frac{n\mu_{n-1}+(n+1)\mu_{n+1}}{2n+1}.
\]
由展开每次降两阶。迭代足够多次，得任意固定阶一致可导的级数（\(|P_n|\le1\)，多项式 Markov 估计只花固定次幂），远离对角再除回即可。这也说明 \(C_{ij}\) 的积分定义无歧义。


在 \(\mathcal V,\mathcal V_i\) 分别压缩
\[
          B=\operatorname{diag}(T_1,T_2)-\Lambda^+,\quad
          B_i=T_i-\Lambda_{ii},\quad A=B^{-1},\quad A_i=B_i^{-1}.
\]
由固定球 Laplace 内外 DtN 差的强制性及其余紧算子的缩孔范数趋零，全部逆存在，一致有界，双线性对称且连续依赖两参数。紧项的一致性也可用任意参数收敛子列，把紧族作用于支在缩孔、因而弱趋零的有界向量来验证。对各组一致有界的函数 p 有
\[
    \|Ap\|_{H^{1/2}}\le C\epsilon^{3/2}\|p\|_\infty,\qquad
    \|Ap\|_1\le C\epsilon^3\|p\|_\infty,                              \tag{2}
\]
\(A_i\) 同样成立，来自球面 \(H^{1/2}\) 到 \(L^4\) 及孔面积 \(O(\epsilon^2)\)。单组缩孔主项由 [1075 §三](ports-1075.md) 的立体投影公式与 (2) 得
\[
         f_i=A_i q_i,\qquad \epsilon^{-3} f_i\,dS
                                  \rightharpoonup G_i                 \tag{3}
\]
对 \(\delta_i\to0\) 成立。因为缩放右端中的 \(q_i(\delta_i)\) 在每个缩孔一致趋于初始点值 \(q_{ip}\)，正则部分的误差一致 \(o(1)\)。不要求调参时重开孔。

## 三　完整正则反馈的六次项

设 \(F_j=A q_j\)，\(F_{ij}\) 为其第 i 组孔上的限制，置
\(J_{ij}=[q_i,F_j]=[q_i,A q_j]\)。\(J\) 复对称。与单腔不同，需辨认 \(J_{12}\) 的第一项，它与辐射损耗同阶。完整方程分块为
\[
             F_{ij}=\mathbf1_{i=j} f_i + A_i\Lambda_{ik}F_{kj},
                      \qquad k\ne i .
\]
这一步尚未截断任何往返。由 (2) 知 \(\|F_{ij}\|_1=O(\epsilon^3)\)，不同组间 \(\|\Lambda_{ik}h\|_\infty\le C\|h\|_1\)。逐项代回给
\[
 \|F_{ij}\|_1=O(\epsilon^6)\ (i\ne j),\qquad
 \|F_{jj}-f_j\|_1=O(\epsilon^9),\qquad
 \epsilon^{-3}F_j\,dS\rightharpoonup G_j .
\]
因此对 \(\epsilon\to0,\ \delta_i\to0\)，
\[
 \begin{aligned}
   \epsilon^{-3}J_{ii}&\to c_i:=\sum_p q_{ip} w_{ip}>0,\\
   J_{ij}&=[f_i,\Lambda_{ij}F_{jj}]
          =[f_i,\Lambda_{ij}f_j]+O(\epsilon^{12}) \quad(i\ne j),\\
   \epsilon^{-6}J_{ij}&\to [G_i,\Lambda^+G_j]=C_{ij}\quad(i\ne j).
                                                                    \tag{4}
 \end{aligned}
\]
第二行的**正号**来自移到右边的 \(\Lambda_{ij}\)，并用 \(A_i\) 双线性对称。末行只在分离的两组紧邻域配对，弱星收敛及总变差有界足够，连续核可一致逼近为有限个分离变量和。对角的实部这里只计算了三次项，不能借它直接取代六次精度所需的精确值。

对任意实系数列 \(\xi=(\xi_1,\xi_2)\)，用 \(F=\sum \xi_j F_j\) 测 \(BF=\sum \xi_j q_j\)，得
\[
         \xi^{\mathsf T}(\Im J)\xi
             =\Im[\Lambda^+ F,\bar F]
             =\|(P^+F)_\infty\|_2^2 .
\]
这是实对称二次型的恒等式，第二项正号和 [1075 (5)](ports-1075.md) 相同。由于两份 \(q_i\) 在不同孔非零，\(A\) 可逆、球外远幅映射单射，\(\Im J>0\)。取极限，利用归一迹弱星收敛及球外光滑远幅核，得
\[
                        \epsilon^{-6}\Im J\longrightarrow M .         \tag{5}
\]
点测度的两组支持分离，非零实线性组合不为零，球外远幅映射在有限测度上仍单射，见 [1075 §四](ports-1075.md)。故 M 正定。将 (5) 与 (4) 比较得 \(\Im C_{ij}=M_{ij}\) 于非对角。这里取实 Gram，事实上球谐展开中实基的每一阶都只乘同一个非零复数，因此实输入的远幅 Hermite Gram 本身也为实。


## 四　两实参数和最终孔迹

给定 \(t_1,t_2\in\mathbb R\)，在实矩形
\[
            \tfrac12 c_i\epsilon^3\le\delta_i
                                \le 2c_i\epsilon^3
\]
上取连续映射 \(\delta\mapsto(\Re J_{ii}(\delta,\epsilon)+\epsilon^6 t_i)_{i=1,2}\)。按 (4) 它把该矩形映进自身内部，对有界 t 一致。由 Brouwer 不动点定理（等价地用二维介值定理），取真实参数使
\[
                      \delta_i-\Re J_{ii}=\epsilon^6 t_i .            \tag{6}
\]
每个 \(\delta_i>0\)，腔内正问题没有碰到极点。这里使用全部正则往返的对角实部，包含它对另一参数的实际依赖。没有假设两个方程能独立逐个调节或互相不影响。

球外总场为 \(U^B_d+P^+g\)。孔处法导相等和同迹给
\[
       Bg-\sum_{i=1}^2 q_i\,\frac{[q_i,g]}{\delta_i}=q_B .
\]
分解 \(\alpha_i=[q_i,g]/\delta_i\)，得精确代数系统
\[
  g=A q_B+\sum_j F_j\alpha_j,\qquad
  (\operatorname{diag}(\delta_i)-J)\alpha
               =([q_i,Aq_B])_{i=1,2}=([F_i,q_B])_{i=1,2}.              \tag{7}
\]
反向解出 (7) 便由两份腔内解和外部表示得到真实开孔解。跨孔的弱导数匹配及有限能量边缘条件与 [1075 §四](ports-1075.md) 相同。由于 \(\Im J>0\)，有限参数矩阵可逆，不会遗漏齐次模。

由 (4)–(6) 有
\[
 \epsilon^{-6}\big(\operatorname{diag}(\delta_i)-J\big)
            \longrightarrow T:=\operatorname{diag}(t_i)-\Re C-iM,
 \qquad
       \epsilon^{-3}[F_i,q_B]\longrightarrow b_i .
\]
若 \(z\ne0\)，\(\Im(z^* T z)=-z^*Mz<0\)，故 T 可逆且逆范数至多 \(1/\lambda_{\min}(M)\)。于是
\[
                 \epsilon^3\alpha\longrightarrow T^{-1} b=z .
\]
由 (2)，\(Aq_B\) 的 \(L^1\) 范数只有 \(O(\epsilon^3)\)。将归一化 \(F_j\) 的极限代回 (7) 得 (1)。球外各结论由 [1075 (4)](ports-1075.md) 及远离壁处的光滑核收敛得出，尤其 \(b_i\) 用 \(-d\)，没有共轭。各估计对所取有界 t 和实单位 d 一致，意指每次选满足 (6) 的任一参数根都具有相同的渐近误差控制，不声称连续选根。

**边界。** 两个独立窄孔共振不会简单相加。即使孔相隔固定正距，反馈项 \(\Re C_{12}\) 仍与辐射项同阶。给出目标系数 z 时须再核实能否有两实数 t 满足 (1)。该系统只说明所选有限输入在缩孔极限中产生的场，不将极限修正本身当作有限光滑同测对。
