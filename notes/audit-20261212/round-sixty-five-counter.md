# 第六十五轮　真实二重夹层可以同时通过两壁横向迹等式与任意有限阶平面波检验

[第六十三轮横向迹条件](round-sixty-three-positive.md) · [第六十四轮屏蔽与矩反例](round-sixty-four-counter.md) · [通量公式](flux.md)

## 1　结论和适用边界

给定波数 \(k>0\) 和实单位方向 \(d\)，缩放旋转后记 \(k=1,d=e_3\)。考虑有界光滑声软体 \(I\Subset O\)，实体、各自边界、各自外域及夹层 \(Q=O\setminus\bar I\) 均连通。远幅以 \(e^{ir}/r\) 归一，球面测度取普通面积。\(n\) 是**各实体向外**的法向。设夹层在 \(1\) 的实 Dirichlet 本征空间有基 \(u,v\)。在任一壁上记
\[
\begin{aligned}
 q_w&=\partial_n w,\quad q=q_u+iq_v,\quad
 B_w(\omega)=-\tfrac1{4\pi}\int e^{-i\omega\cdot x}q_w(x)\,dS_x,\quad A=B_u+iB_v,\\
 (t,M,C)&=\int_{S^2}(1,\omega,\omega\omega^t)|A|^2\,dS_\omega,\\
 P&=\int n|q|^2,\qquad
 L=\int\operatorname{sym}\{n\otimes\Im(\bar q\nabla_\Gamma q)\}.
\end{aligned}
\]
令 \(G_D\) 是实体 \(D\) 的外域 Dirichlet 边值到出射远幅的映射。对实单位方向 \(b\)，定义实二次型
\[
 W_b(w)=\int_{S^2}(b\cdot\omega)^2|B_w|^2,\qquad
 E_{D,b}(w)=\int_{S^2}|G_D((b\cdot n)q_w)|^2.
\]
本稿的迹在指定的同一组实基 \(u,v\) 中求和，未要求它们在夹层正交规范。

**真几何反模型。** 可以取 \(I=B_\epsilon\)，\(\epsilon\downarrow0\)，\(O\) 夹在两个固定的同心正半径球之间，夹层的完整重数恰为二，\(w\mapsto B_w\) 单射。在两壁同时成立
\[
 P=2(M-td),\qquad L=C-tdd^t,\qquad \Im A(d)=t/(4\pi).                 \tag{1}
\]
对每个 \(b\perp d\)，恰有
\[
 b^tLb=\operatorname{tr}W_b=\operatorname{tr}E_{I,b}
                           =\operatorname{tr}E_{O,b}.               \tag{2}
\]
于是第六十三轮的共同正定矩阵在这组基中可取单位阵，换到任意定向规范基则按该轮的公式作合同变换并校准行列式。由算术几何平均，所有横向的混合行列式下界也都通过。这里没有断言两个辐射二次型逐项相同，或混合辐射振幅及纵向导数形式都相同。

可以预先指定任意整数 \(K\ge5\)，使内壁法导 \(q\) 与内球对入射 \(e^{ix_3}\) 的真实总场法导 \(q^{pw}\) 在**全部小于 \(K\) 的球谐阶数精确相同**。这同时保证小于 \(K\) 阶的散射远幅球谐系数一致，以及内壁的正出射单层在中心的全部小于 \(K\) 阶 Taylor 系数与入射平面波一致。

然而这两个障碍物对任何实方向平面波都无法同测。内壁正单层张成的复空间中，三偏导共同不变的最大子空间仍为零。也就是说，模型具有 \(m=2,b_{\rm rad}=2,r_{\rm st}=0\)，没有构造出 \(r_{\rm st}=1\)。本轮缩小了**可以依赖的证明工具**的范围。仅用 (1)、(2) 和事先给定的有限阶中心检验，无法判别真实单原子入射。选定 \(K\) 后才取 \(\epsilon\) 小，外壁及其包围球可依赖 \(K\)。不能令 \(K\to\infty\) 后声称在同一对固定几何上得到全阶恒等。

以下依次给出生成二重谱的工具、屏蔽层可调性的证明、保留精确迹等式的高阶近似及精确有限阶加强。

## 2　解析实心核心的任意有限阶轴向数据

[事实 ebf960b862f2acb2](../../experiments/danus/signed-runs/round65-counter-jets/ebf960b862f2acb2.md) · [审稿 e6ef98ada33284ee](../../experiments/danus/signed-runs/round65-counter-jets/receipt.json) · [复核文字](../../experiments/danus/signed-runs/round65-counter-jets/verification.json)

给定 \(N\ge3\)，取奇数 \(\ell>N+4\)，\(n_0=\ell-1\)，\(R\) 为球 Bessel 函数 \(j_\ell\) 的首个正零。在半径 \(R\) 的球附近，取绕 \(e_3\) 转 \(2\pi/n_0\) 及关于 \(x_2=0\) 反射生成的二面体对称群。记 \(z=\theta_3\) 为单位球面高度，\(\phi\) 为方位角。可得到任意接近该球的解析严格凸径向图，恰有两维本征空间，且两列实解在中心的正则展开通过 \(N\) 阶为
\[
                      \sum_{j=0}^N (a_j,b_j)j_j(r)P_j(z).
\]
这里 \(P_j\) 是 Legendre 多项式。\((a_j,b_j)\) 可任意给定，只需前两行组成的矩阵可逆。域及有序实基可随这些数据局部光滑变化。

在球上 \(1\) 的完整谱簇来自角阶 \(\ell\)。不同阶不会有共同正零。相邻阶由三项递推和初值排除，隔阶则向下递推会给出 \(1/R\) 的非零有理系数多项式，迫使 \(R\) 代数。球 Bessel 的正弦余弦系数由 Wronskian 保证不同时为零，于是 \(e^{2iR}\) 也代数，与 Hermite–Lindemann 定理矛盾。

不变扇区恰由
\[
                   A_0=P_\ell(z),\qquad B_0=z(1-z^2)^{n_0/2}\cos(n_0\phi)
\]
张成。用谱投影和 Gram 逆平方根取光滑标架，记归一标架上的谱矩阵减单位为 \(\mathscr K\)。拉回仅改动领圈，内部固定小球上可在谱条件之外也读取低阶投影并除以 \(j_j(r_0)\)。形变速度 \(H\) 在球上的谱导数是
\[
                      -\int H(\partial_n w_i\partial_n w_j)_{i,j}.
\]
从 \(j_\ell Y\) 出发的低阶系数导数为
\[
                    -\,\frac{j'_\ell(R)\langle H Y P_j\rangle}
                                    {j_j(R)\langle P_j^2\rangle}.
\]
这是因为微分后的方程右端仅含角阶 \(\ell\)，低阶满足齐次方程，边值为 \(-Hj'_\ell(R)Y\)。测试函数 \(A_0^2,A_0B_0,B_0^2,A_0P_j,B_0P_j\) 独立。依次取方位 \(2n_0,n_0,0\) 的投影，再用 \(j<\ell\) 即可。因此这组输出的导数有右逆。

还需移走其余谱。归一球谐 \(Y_{\ell m}\) 的 \(1,z^2,z^4\) 矩张成 \(m^2\) 的至多二次多项式。由
\[
 zY_{\ell m}=c_\ell Y_{\ell-1,m}+c_{\ell+1}Y_{\ell+1,m},\qquad
 c_j^2=\frac{j^2-m^2}{(2j-1)(2j+1)}
\]
可知二阶矩为 \(c_\ell^2+c_{\ell+1}^2\)，四阶矩为其平方加 \(c_\ell^2c_{\ell-1}^2+c_{\ell+1}^2c_{\ell+2}^2\)。缺失的项按零计。选轴向四次多项式给出矩 \(m^2(m^2-n_0^2)\)，它对全部低阶配对为零，也保持不变扇区的一阶谱。余下只有正弦 \(n_0\) 模未移走。加小倍数 \((1-z^2)^{n_0}\cos(2n_0\phi)\)，正弦和余弦的矩改变量非零且相反，随后再用轴向多项式归零不变扇区的两个对角改变量。正弦 \(n_0\) 与其余模没有一阶耦合，因为 \(3n_0>\ell\)。小量扰动保持其余已分离谱的非零一阶变化。

沿这样得到的核速度移动 \(\eta\)，再用隐函数定理调节右逆控制，使谱矩阵为零且低阶系数为 \(\eta^2(a_j,b_j)\)。所加控制为 \(O(\eta^2)\)，不影响一阶分裂。取两列除以 \(\eta^2\)。在离两极一片上另取三个光滑控制，压缩谱导数可逆。否则两法导乘积有线性关系，法导比值在小片为常数，与边界 Cauchy 唯一性冲突。有限群平均保持这些配对，因两列均不变。

## 3　开孔薄壳和外壁等式

[主事实 44bd94dac58eeaf0](../../experiments/danus/signed-runs/round65-counter/44bd94dac58eeaf0.md) · [审稿 5850df551a5c4b6b](../../experiments/danus/signed-runs/round65-counter/receipt.json) · [复核文字](../../experiments/danus/signed-runs/round65-counter/verification.json)

核心两实列按复数合并，取前两阶正则系数 \(1,3i\)，第 \(2\) 至 \(N\) 阶取
\[
                         (2j+1)(i^j+\tau_j).
\]
\(\tau_j\) 是小的复参数。三个附加实谱控制记为 \(y\)。在中心开半径 \(\epsilon\) 的球孔作为内体。外体使用[第六十四轮的穿孔薄壳和细杆](round-sixty-four-counter.md)。距未作 \(y\) 调节的核心表面 \(h\) 至 \(2h\) 放薄壳，南极开宽度参数 \(\alpha\) 的通道，北极以半径 \(\rho\) 的实心杆接合。令 \(h>0\) 小而固定，保证壳及壳间隙第一能量都大于一，再令 \(y\) 取值足够小。所有圆角保持二面体对称。只在 \(\alpha,\rho>0\) 取最终解。

零延拓的极小极大比较给出核心开内孔的谱簇收敛，因点截断的梯度平方成本为 \(O(\epsilon)\)。固定 \(\epsilon\) 和通道紧区间 \([\alpha_{\min}(\epsilon),\alpha_0]\subset(0,\infty)\)，令 \(\rho\to0\)，得到开孔核心与薄壳的不交并谱。薄壳不共振。取 \(\rho=\rho(\epsilon)\) 足够小，让谱矩阵及 \(r_0\) 小球面标架与开孔核心的误差一致趋零。极限可以沿任一收敛参数列取，故比较对紧参数集一致。凡 \(\mathscr K=0\) 都有 \(y\to0\)，且完整谱重数保持二。

在内壁附近，原始实标架在角阶 \(j\) 的解和法导为
\[
 a_j\left(j_j(r)-\frac{j_j(\epsilon)}{y_j(\epsilon)}y_j(r)\right),
       \qquad (q_w)_j=-\frac{a_j}{\epsilon^2 y_j(\epsilon)}.
\]
此处 \(y_j\) 是球 Neumann 函数，与控制参数 \(y\) 无关。\(a_j\) 在每固定阶趋于选定核心的系数。由小半径的 \(j_j(r)\asymp r^j/(2j+1)!!\)、\(-y_j(r)\asymp(2j-1)!!r^{-j-1}\)，原始法导高于 \(N\) 的尾在每个固定角向 \(C^a\) 范数为 \(O(\epsilon^N)\)。确切地，在 \(r_0\) 读取系数后，第 \(j\) 阶界仅有常数、角导数的多项式损失和 \((2j+1)\epsilon^{j-1}r_0^{-j}\) 因子。对称性保证 \(j\le N\) 只有 \(P_j(z)\) 分量，记系数为 \([q]_j\)。

原始两列的 \(w\mapsto(\epsilon[q_w]_0,[q_w]_1)\) 趋于 \(\operatorname{diag}(1,3)\)。选择复组合使其法导均值为一，且偶极系数为 \(3i\epsilon+O(\epsilon^2)\)。故两列原始坐标除以 \(\epsilon\) 趋于单位阵。法导高阶尾改进到 \(O(\epsilon^{N+1})\)。内球真实压力 \(q^{pw}\) 及其归一化 \(q^*\) 满足
\[
 [q^{pw}]_j=\frac{(2j+1)i^j}{i\epsilon^2 h_j(\epsilon)},\qquad
 [q^{pw}]_0=\frac{e^{-i\epsilon}}{\epsilon},\qquad
 d_j=[q^*]_j=\frac{(2j+1)i^j e^{i\epsilon}}{i\epsilon h_j(\epsilon)}
        \sim \frac{(2j+1)i^j\epsilon^j}{(2j-1)!!}.
\]
其中 \(h_j=j_j+i y_j\)。式子来自外域球解的径向 Wronskian，\(q^*\) 也有上述角向尾界。

对 \(b=e_1\)，在归一化下 \(\operatorname{tr} W_b\sim (4\pi/3)\epsilon^4\)。固定通道 \(\alpha_0>0\) 时，退杆极限的外响应来自不交实体的完整外域 Dirichlet 问题，薄壳数据为零，核心上为 \((b\cdot n)q_w\)。开孔保证外域连通。由 Rellich 和核心壁的 Cauchy 唯一性，原始两列上的外辐射形式正定，极限核心紧性给统一正下界。故归一化后外迹至少为 \(c\epsilon^2\)。反过来，固定 \(\epsilon\)，先令 \(\rho\to0\) 再令 \(\alpha\to0\)，封闭间隙不共振，外域测试总场在核心壁光滑趋零。由第六十四轮的互易配对收敛，原始两列外辐射平方可压至 \(\epsilon^6\) 以下。该前驱在接头上使用可求和的 \(O(r^{2\gamma})\) 环带估计，在杆身上使用 \(O(\rho^\gamma)\) 估计，避免仅凭表面积趋零传递配对。

这样先定 \(\alpha_{\min}(\epsilon)>0\)，再定 \(\rho\)，可使谱和内壁条件已满足时，\(\operatorname{tr} E_{O,b}-\operatorname{tr}W_b\) 在通道区间两端分别严格负、正。无需假定沿区间有连续的双重谱调节路径。第 5 节用联合拓扑度取一组同时满足所有条件的几何。

## 4　先看任意固定阶的逼近

本节概括[主稿](../../experiments/danus/signed-runs/round65-counter/proposal.json)的三个控制量。下一节将改变控制位置，把有限阶逼近提升为完全一致。两种取法的 (1)、(2) 都是精确等式。

取 \(N\ge5\)，对 \([q]_0=1\) 的列设
\[
 [q]_1=\epsilon^2a+\frac{3i\epsilon}{1+\epsilon^2},\quad
 [q]_2=\epsilon^2Q_2+i\epsilon^3\lambda/3,\quad
 [q]_j=d_j\quad(3\le j\le N).
\]
偶极条件直接通过选基达到。其余每一阶除以 \(\epsilon^j\) 后用 \(\tau_j\) 调节，极限线性部分均为 \((2j+1)/(2j-1)!!\)。在谱条件和这些低阶约束下，取三个内壁剩余量
\[
 \left(
 \frac{P_z-2M_z+2t}{4\pi\epsilon^4},\
 \frac{L_{11}-C_{11}}{4\pi\epsilon^4},\
 \frac{\operatorname{tr}(E_{I,e_1}-W_{e_1})}{(4\pi/3)\epsilon^6}
 \right)
 \longrightarrow
 (2a/3+2,\ -\lambda/15-1/3,\ -2Q_2/5-2/3).
\]
这是因为 \(A\sim-\epsilon^2\)，\(\langle \theta_1^2P_2(z)\rangle=-1/15\)，\(\langle\theta_1 e_1\cdot\nabla_{S^2}P_2\rangle=-1/5\)。内球辐射的主项是一次谐投影 \((1-\epsilon^2 Q_2/5)\theta_1\) 乘模长 \(\epsilon^2/\sqrt{1+\epsilon^2}\) 的远场因子。层势的主项则含 \(\sin\epsilon/\epsilon\)。因此三个参数的极限零点为 \((-3,-5/3,-5)\)，导数可逆。

截去高于 \(N\) 的项仅改变这三个剩余量 \(O(\epsilon^{N-2})\)。截断后剩余量关于三参数是至多二次的多项式，导数一致趋于可逆矩阵。真实球压 \(q^*\) 本身满足三条等式。比较调节解和真实解的对应参数，差为 \(O(\epsilon^{N-2})\)，故归一化压力在任一固定角向 \(C^a\) 中相差 \(O(\epsilon^N)\)。最后调一次相位和幅度，乘 \(e^{i\varphi}/\epsilon\) 使 \(\Im A(d)=t/(4\pi)\)。归一化光学残差在 \(\varphi=-\epsilon\) 为 \(O(\epsilon^{N+2})\)，附近相位导数渐近 \(-\epsilon^2\)，故 \(\varphi=-\epsilon+O(\epsilon^N)\)。最终压力差为 \(O(\epsilon^{N-1})\)。正单层与 \(e^{ix_3}\) 在闭内球的空间 \(C^a\) 误差为 \(O(\epsilon^{N-a})\)，\(0\le a<N\)。将球缩放到单位球，单层有 \(\epsilon\) 前因子，边界转动导数可移到密度上，内部再用光滑球上的椭圆估计，每步物理坐标求导损失 \(\epsilon^{-1}\)。

## 5　精确有限阶加强

[事实 8a46f8ec31e8a385](../../experiments/danus/signed-runs/round65-counter-exact/8a46f8ec31e8a385.md) · [审稿 61fa72afa866ae87](../../experiments/danus/signed-runs/round65-counter-exact/receipt.json) · [复核文字](../../experiments/danus/signed-runs/round65-counter-exact/verification.json)

### 5.1　把四个调节量全部移到第 \(K\) 阶以上

取 \(K\ge5,\ T=2K+6,\ N=4K+6\)。本节全程固定真实偶极 \(d_1\)，最后也固定真实缩放 \(e^{-i\epsilon}/\epsilon\)，所以要在原有三个条件之外再解一条光学等式。在 \([q]_0=1\) 的尺度中，令
\[
 H=\sum_{j=K}^{K+2}i^{j-1}\epsilon^{T-j}r_j P_j(z)
                  +i^K\epsilon^{T-K}sP_K(z)
\]
其中 \(r_K,r_{K+1},r_{K+2},s\) 是四个有界实参数。要求
\[
                   [q]_j/\epsilon^j=[q^*+H]_j/\epsilon^j
                   \qquad (2\le j\le N).                           \tag{3}
\]
因 \(T-2(K+2)=2\)，(3) 的残差极限仍是 \((2j+1)\tau_j/(2j-1)!!\)。满足 \(\mathscr K=0\) 与 (3) 时
\[
                        q=q^*+H+O_{C^a}(\epsilon^{N+1}).
\]
写 \(b=e_1\)。取四个剩余量
\[
 \mathcal O=\frac{\Im(e^{-i\epsilon}A(d))-t/(4\pi\epsilon)}{\epsilon^{T+2}},
 \quad\mathcal P=\frac{P_z-2M_z+2t}{8\pi\epsilon^{T+1}},
 \quad\mathcal L=\frac{L_{zz}-C_{zz}+t}{4\pi\epsilon^{T-1}},
 \quad\mathcal E=\frac{\operatorname{tr}(E_{I,b}-W_b)}{\epsilon^{T+2K-2}}.  \tag{4}
\]
真实 \(q^*\) 使这四量同时为零，依据为[物理动量恒等式](flux.md)、[横向辐射通量](round-sixty-three-positive.md)及球解光学定理。光学定理也可用球解的实际远幅展开 \(i(2j+1)j_j(\epsilon)P_j(\omega_3)/h_j(\epsilon)\) 逐阶核对。

高阶尾对 (4) 没有极限贡献。球上层势远场的算子范数为 \(O(\epsilon^2)\)，乘 \(\theta_1\) 的压力数据无均值，Dirichlet 到远场映射在此部分亦为 \(O(\epsilon^2)\)。\(P,L\) 分别有 \(\epsilon^2,\epsilon\) 前因子。又 \(H=O(\epsilon^{K+4})\)，\(\theta_1H\) 最低角阶为 \(K-1\)，故该项的 Dirichlet 远场因子为 \(O(\epsilon^K)\)，\(H\) 的层势远场因子为 \(O(\epsilon^{K+2})\)。于是 \(\mathcal E\) 分子中的纯二次差至多 \(O(\epsilon^{4K+8})\)，小于所需的 \(\epsilon^{4K+4}\) 量级。其他三式的纯二次项同样可丢去。

### 5.2　四维导数确实满秩

记 \(\delta_j=[H]_j\)，\(x_j=j(2j-1)\)。负单层远幅的对应变化为
\(-\epsilon^2(-i)^j j_j(\epsilon)\delta_j P_j(\omega_3)\)。
故振幅改变量为 \(O(\epsilon^{T+2})\)，而 \(t,M,C\) 的改变量仅为 \(O(\epsilon^{T+4})\)。光学极限来自 \((-i)^j i^{j-1}=-i\)。

对 \(P_z=\epsilon^2\int z|q|^2\)，\(\delta_j\) 只与 \(j\pm1\) 阶相配，首项用
\[
                     \int z P_{j-1}P_j=\frac{4\pi j}{(2j-1)(2j+1)}.
\]
对轴向部分 \(L_{zz}=\epsilon\int z(1-z^2)\Im(\bar q\partial_z q)\)，由 Legendre 方程分部积分，
\[
 \int z(1-z^2)(P_mP'_j-P_jP'_m)
  =\tfrac12[j(j+1)-m(m+1)]\int z^2P_mP_j .
\]
只有 \(m=j\pm2\) 有贡献，\(m=j-2\) 时右边为 \(4\pi j(j-1)/((2j+1)(2j-3))\)。结合 \(d_m\) 的渐近式得到
\[
  (\mathcal O,\mathcal P,\mathcal L)\ \longrightarrow\
   \sum_{j=K}^{K+2} \frac{r_j}{(2j+1)!!}
                  (1,x_j,x_jx_{j-1}).                             \tag{5}
\]
相差 \(i\) 的 \(s\) 项不出现。曲线点 \((x_j,x_jx_{j-1})\) 的相邻弦斜率 \(x_j(8j-2)/(4j+1)\) 严格增加，故前三列独立。

对 \(\mathcal E\)，实虚两列的迹可直接由复能量计算。Dirichlet 远场映射在每一球谐阶有标量乘子，模长为 \(1/|h_j(\epsilon)|\)，不同阶正交且投影保实。\(W_b\) 使用偶权和共轭对跖对称性。令 \(x=\theta_1\)，则 \(xP_j\) 仅含 \(j\pm1\) 阶，故两能量都只配对 \(m=j,j\pm2\)。在 \(m=j-2\) 处，分子的混合项恰为
\[
 2\Re(\overline{d_{j-2}}\delta_j)I_j
 \left(|h_{j-1}(\epsilon)|^{-2}
                  +\epsilon^4j_{j-2}(\epsilon)j_j(\epsilon)\right),
 \qquad I_j=\int x^2P_{j-2}P_j=-\tfrac12\int z^2P_{j-2}P_j\ne0 .
\]
第一项只来自共有的 \(j-1\) 阶，第二项的**加号**来自两阶远幅的相对因子 \((-i)^2=-1\) 和减去 \(W_b\)。括号渐近正数乘 \(\epsilon^{2j}\)，另两种配对的算子系数至多同阶，而 \(d_m\) 多出至少两次幂。因此仅 \(j=K\) 的上述混合项留下来。\(r_K\) 的相对相位为 \(i\)，\(s\) 的相对相位为 \(-1\)。从而 \(\mathcal E\to c_Ks,\ c_K\ne0\)。与 (5) 合并就得到可逆实四阶块。

### 5.3　联合取零

在小谱控制球、复参数盒、四实参数盒、正通道闭区间的乘积上依次考虑 \(\mathscr K\)、(3) 的残差、(4)、外壁迹差。首个映射在全乘积上连续。每一后续映射只需在先前映射的共同零集上连续，逐项用 Tietze 定理延到整个乘积。这样不会产生假的共同零点。

先把最后一项直线同伦到端点为 \(-1,1\) 的通道仿射坐标。第 3 节的严格端点符号排除这两张边界面。再将 (4) 同伦到可逆极限，(3) 同伦到对角极限，最后谱矩阵同伦到实心核心的谱矩阵。每步所需的一致估计仅在此前各项不变的共同零集上使用。谱控制球中极限谱零点唯一且简单，其他盒均以相应极限零点为内部点，所以无共同零点穿越边界。最终映射有唯一简单零点，Brouwer 度非零，原映射遂有共同零点。第 4 节的三实参数版本同理，将实参数盒取得足够小，使其所有参数对应的极限 \(\tau\) 零点均留在复参数盒内。

二面体对称迫使 \(P,M\) 竖直，\(C,L\) 对角且横向两元相同，\(\operatorname{tr}L=0,\operatorname{tr}C=t\)，每个横向能量迹与单位 \(b\perp d\) 的选取无关。由[第六十四轮夹层 Green 配对](../../experiments/danus/signed-runs/round64-counter-moments/b6df8d6eaa502e50.md)，\(B,P,L\) 均在两壁相同。式 (4) 和外壁迹差的零点于是给出全部横向条件。乘 \(e^{-i\epsilon}/\epsilon\) 使光学条件也按物理尺度满足，并把 (3) 中低于 \(K\) 的各阶恰好恢复成 \(q^{pw}\)。球谐远幅乘子为标量，内部正则角阶 \(j\) 从空间 Taylor 的 \(j\) 阶起始，故第 1 节的精确有限阶结论全部成立。

## 6　失效机制及验证边界

内球的真实压力对每个方向都一致为 \(O(\epsilon^{-1})\)。外壁离中心有正下界，真散射修正作为负单层在外壁一致为 \(O(\epsilon)\)，无法抵消模长一的平面波。若远幅相同，Rellich 和外域唯一延拓却要求内球总场在整个外壁为零，矛盾。\(B\) 单射则来自内球非共振、外域 Rellich、单层跳量和夹层 Cauchy 唯一性。

若两内壁正单层有非零共同微分不变子空间，交换的偏导在其上有共同特征向量，即一个复指数。二面体的非平凡旋转逐列固定该指数，故横向指数必须为零。Helmholtz 方程迫使轴向指数为 \(\pm i\)。此时内层势等于全空间平面波在内球中的限制。用夹层 Green 表示，外壁正层势在内球与它相同，再向整个外体内部延拓，两个层势给出该平面波的真实匹配，与上段矛盾。

另一个可直接读出的推论是，对任意预先指定的整数 \(J\)，可取 \(K>J+1\)，使这列内层势 \(F\) 的三个残差 \((\partial_j-i e_3\cdot e_j)F\) 在中心的全部不高于 \(J\) 阶导数为零，但没有非零全局稳定线。这个推论没有单独送审。因而由复残差所有阶消失推出单原子仍然有效，若想截成统一有限阶，需要新的全局输入或额外几何控制。

三项事实均由本地 Danus 独立模型审查后写入原项目，各自的提案、核验意见、回执、入图结果和 SHA256 清单见上文链接所在目录。本轮三次均为首次通过。实心核心一项的审稿端未能在线检索 Hermite–Lindemann 定理的外部出处，改用已有事实 f398edd6de215f86 核对定理原文和复指数用法，详见该项的复核文字。它们是纸笔推导与 AI 审查记录，未作 Lean 内核形式化。构造中使用的维数、谱分裂及联合度没有给出几何参数的统一有效下界。
