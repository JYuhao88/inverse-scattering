# 第 1468 轮　二相与刚体谱界复核，两项等号要占两维临界核

[二相稿](nested-1468.md) · [刚体稿](rigid-1468.md) · [弧计数](rpower-1415.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**内部纸笔复核。** 在所引弧计数输入下，未见影响两个主张的漏洞。等号还可以同时计数。固定试验位置 \(D=gI\Subset O\)，置
\[
 m=\dim_{\mathbb C}\ker(-\Delta_{O\setminus\bar D}^{\rm Dir}-k^2),
 \qquad h=\dim_{\mathbb C}\ker_{L^2(S^2)}(S_D^*S_O-1).
\]
则 \(h\le m\)。若两项角上界同时等号，必有 \(m-h\ge2\)。特别是保持入射的镜面反射或半转，若
\[
                     m-h<2,\qquad \psi_1+\psi_2\ge2\pi,               \tag{1}
\]
就排除原位同测。只用 \(m\le1\) 足以应用第一条件。这把刚体稿的单临界根检验推进到了角和等于 \(2\pi\)。下文还给多方向总计数。原位不必嵌套，只需试验位置严格内含。

## 一　酉性、相位与测试方向

用 \(\tau=k/(2\pi)\)、第一槽共轭。Herglotz 密度 a 给入球波系数 \(ia(-\omega)/\tau\)，出球波系数 \(-ia(\omega)/\tau\)。故共轭出射解减去密度 \(-i\tau CY\) 的 D 或 O 总场（按所取边界），入球波正好消失，剩余出射系数 \(S CY\)。这是 \(\mathcal P\bar f=S C Y\) 的符号。酉性来自通量，互易给 \(C F C=F^*\)，反线性使 \(C S C=S^*\)，从而 \(S C F=F C\)。最后一式可先对光滑输入验算，继而对点质量用光滑核。特别 \(S_O C A=F_O\delta_{-d}\)。

令 \(T=F_D-F_O,\ M=S_D^*T,\ U=S_D^*S_O,\ J=CS_D\)，则
\[
 M=(1-U)/(i\tau),\quad M^*=S_O^*T,\quad
 M^*-M=i\tau M^*M,\quad J^2=1,\quad JMJ=M^* .
\]
所以 M 正规，\(H_\theta=M+\tau(\cot\theta+i)M^*M/2\) 与 J 交换。在 \(U=e^{i\psi}\) 的谱空间上，M 的实部为 \(-\sin\psi/\tau\)，虚部为 \(-(1-\cos\psi)/\tau\)，故严格负弧确实从 1 **逆时针**到 \(e^{2i\theta}\)，不含端点。这里的 U 是试验内件的逆散射矩阵乘原外件的散射矩阵，交换次序后不能沿用相同角界。

取 \(x=\delta_d,\ A=F_O x,\ Y=Tx\)。有
\[
 T Jx=S_O C Y,\quad
 \langle Jx,Mx\rangle=Y(-d),\quad
 \langle MJx,Mx\rangle=\langle S_O C Y,Y\rangle .
\]
当 \(Y(d)=0\)，\(\Re\langle A,Y\rangle=-N/2\) 时，
\(\langle x,Mx\rangle=-i\tau\langle A+Y,Y\rangle\)。
因此在 \(x,Jx\) 上压缩 \(4\pi H_\theta/(kN)\) 得对角 \(a-u\)，左下角 \(B+(a+i)\zeta\)。物理 Q 的同一结果可由外球 Green 式核对：无共轭平面波项取 \(4\pi Y(-d)\)，共轭项取 \(4\pi Y(d)-2ik\langle A,Y\rangle\) 后再共轭，外迹虚通量极化取 \(k\langle S_OCY,Y\rangle\)。三项符号一致。\(|\zeta|<1\) 时 a 项矩阵正定，故随 \(\theta\) 递增，两根按 \(a_1\ge a_2\) 依次进入负区。\(B=0\) 时两阈值为 \(\beta\mp\delta\)，因 \(\delta<\min(\beta,\pi-\beta)\)，没有绕过端点的另一组根。

二相稿的短平移严格性不依赖夹层单连通。外露块 L 的每条 s 向开截段长度至多 \(|s|/k\)，补零后再用一条正交方向的有界宽度即得严格性，含 \(|s|=\pi\)。接触极限中 \(\bar I_s\subset\bar O\)，L 开集仍在内件外部，\(U_s\) 只在其闭包与内件接触处需要连续补零。对假设消失的实迹作截断后支撑紧含 L。趋零方向的导数迹由 \(k^{-1}(\partial_e-ikd\cdot e)U_O\) 给出，任一实相不能在整个壁上消失，否则在 \(\nu\cdot e\ne0\) 的开片得到零 Cauchy 数据。

## 二　反向点与无界刚体

刚体作用是 \(T_g A(\omega)=e^{ik(d-\omega)\cdot b}A(R^{-1}\omega)\)，由 \(Rd=d\) 直接核对乘法次序。反射时球面积无符号，仍酉。\(Y(d)=0\)，而 \(Y(-d)=(e^{2ikd\cdot b}-1)A(-d)\)。互易给
\[
             (S_OCY)(-d)=i\tau\int A(-\eta)\overline{Y(-\eta)}\,d\eta
                        =i\tau\langle Y,A\rangle .
\]
故保持反向相位且 \(Y\ne0\) 时，以反向点即知两列独立。此步未用 \(Y\) 在 \(\mathcal P_O\) 的值域中。

趋稳定子时，右乘稳定元逆确实不改变 \(T_gA\)。局部轴向离散平移为零，余下为平面运动的单位分支。沿其李代数，\(X\cdot d=0\) 使入射不变，\(-X\cdot\nabla U_O\) 为纯出射。其壁迹为 \(-(X\cdot\nu)q_O\)。若归一导数极限与时间反演成比例，非平凡的 \(X\cdot\nu\) 开片给原总场某一实相零 Cauchy 数据，矛盾。补空间内导数单位球范数离零，由有限维紧性；不要求跨不同 O 或 d 统一。

若 \(|b|\to\infty\)，写 \(Z=T_g A\)，则 \(Z\rightharpoonup0\)。不能把 \(\langle S_OCZ,Z\rangle\) 本身判成趋零，因为反向共轭可保住相位。仅用模至多 \(\|A\|^2\) 即可，其他两个交叉项趋零，常项 \(|\langle S_OCA,A\rangle|<\|A\|^2\) 由相反入射独立给出。这样正好得到刚体稿的统一严格常数。

若 \(g^2=1\)，则 \(R^2=1,\ (1+R)b=0\)。对任何 \(Rd=d\)，自动 \(d\cdot b=0\) 且 \(T_g=T_g^*\)，故 \(u=0\)。仿射镜面反射可用的方向为**平行于镜面**的全部单位向量，半转可用平行轴的两向。一般 g 与逆元同时可用时由 \(T_{g^{-1}}=T_g^*\) 得 u 变号。原位只在 \(F_I\delta_d=F_O\delta_d\) 这一步使用，并未延拓任何隐藏分支的场。

## 三　两项等号的独立性与临界核总计数

所有分布均在角球上，平滑核算子作用于分布取光滑函数。令
\[
 \mathcal Z=\{p\in\mathcal D'(S^2):Mp=0\}.
\]
存在单射 \(\mathcal Z\to\ker(-\Delta_{O\setminus\bar D}^{\rm Dir}-k^2)\)。确实分布 p 给整 Herglotz 入射，\(Mp=0\) 等价于 \(Tp=0\)。限制内件总场到试验夹层，外壁零值由外域同测给出。若限制为零则延拓至 D 的整个连通外域，整入射在无穷远出射，故为零。整 Herglotz 映射对分布单射，可把 p 看成支于半径 k 球上的紧支分布后用 Fourier 单射。故
\[
        \dim\mathcal Z\le m,\qquad
        \dim\big(\mathcal Z/(\mathcal Z\cap L^2)\big)\le m-h .        \tag{2}
\]

对 \(Y\ne0\)，令 \(L=\operatorname{span}_{\mathbb C}\{x,Jx\}\)。这两列的原子部分分别为 \(\delta_d,\delta_{-d}\)，故 \(L\cap L^2=0\)。\(M|_L\) 单射，因 \(Y,S_OCY\) 独立。若第 j 个角恰等于 \(2\theta_j\)，则严格负弧内按重数至多有 \(j-1\) 列。取压缩的 j 维非正空间与这些负列的正交补相交，得非零 \(p_j\in L\)。从 \(H_{\theta_j}\) 减去严格负特征值乘相应光滑谱投影后，余算子有光滑核且非负。分布近似传递非负性，因为光滑核可直接配两槽的分布张量。故余型在 \(p_j\) 上为零，极化给
\[
                     H_{\theta_j}p_j=0 .                            \tag{3}
\]
由正规性 \(M p_j\) 属同一核且正交于 \(\ker_{L^2}M\)。正交可在光滑近似列上作再用 \(M p_{j,n}\to M p_j\) 传极限，无需假定 \(\ker_{L^2}M\) 中的向量光滑。故 \(Mp_j\) 是 \(U=e^{2i\theta_j}\) 处的光滑谱列。取
\[
               z_j=p_j-\frac{i\tau}{1-e^{2i\theta_j}}Mp_j .
\]
则 \(z_j\in\mathcal Z\)，原子部分与 \(p_j\) 相同。

若两个等号成立而阈值不同，\(Mp_1,Mp_2\) 为不同特征角的非零正交列，故 \(p_1,p_2\) 独立。若两阈值相同且两个等号成立，严格负弧为空，整个二维压缩为零，(3) 对 L 中每一列成立，任选一组基即可。因此两个等号给 \(\mathcal Z\) 模 \(L^2\) 中两独立列。更具体地，\(M L\) 本身就是由两个阈值处的本征列张成的二维不变空间。若 \(Y=0\)，则 \(Mx=0\)，由 \(TJx=S_OCY=0\) 亦有 \(MJx=0\)，同样贡献两独立原子列。

对固定试验几何，可在允许方向中按每对反向至多取一向，取任一有限集 E，其中每个方向都假设原位命中。置 \(r_d=2\) 若 \(Y=0\)，否则为两项角上界取等的项数。不同 d 给不相交的原子支撑，故
\[
                         \sum_{d\in E} r_d\le m-h .                \tag{4}
\]
在镜面或半转下若首两角和至少 \(2\pi\)，命中方向无论 \(Y=0\) 与否一律贡献两维，证得 (1)，且允许命中的反向等价类至多 \(\lfloor(m-h)/2\rfloor\) 个。若正角不足两项，则非零 Y 分支已经不可能，计数同样成立。对 g 与逆元试验，任一侧 \(m-h<2\) 时，命中迫使两处均 \(Y\ne0\)，且至少一处两项不能同时取等，故四角和严格小于 \(4\pi\)。

(4) 限制等号及真零支，不能禁止某单独方向的两个严格角不等式同时成立。未得到每对都有一个违反条件的试验位置。
