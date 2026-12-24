# 第 1468 轮　严格嵌套对的两实相外迹与有限平移的两根角界

[单列与半角检验](power-1415.md) · [负指标分解](rpower-1415.md) · [刚体一阶](n-1383.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**内部纸笔候选。** 固定原题任意合法严格嵌套 \(I\Subset O\)，频率 k，方向 d。不假设对称、凸性、原位夹层谱位或存在同测变形。用一次有限平移作辅助正问题。原位若同测，两个辅助实相在真外壁上的迹必严格独立，且其整个二阶实对称型由 O 单件算出。由此给出两根分别的角上界。横向正负两个位置还得到一个消去全部原位远幅的四角和限制。[1415 第三节](power-1415.md) 的反向列用三角不等式损失了一个半角，这里保留准确的反向交叉项。

## 一　可直接测试的结论

令 \(s\in\mathbb R^3\) 满足
\[
      0<|s|\le\pi,\qquad I_s=I-s/k\Subset O,\qquad W_s=O\setminus\bar I_s.
\]
不要求中间任何位置内含。记 \(A=F_O\delta_d\) 为原位指定束的外件远幅，球面积用普通面积，\(S_O=1+i\tau F_O,\ \tau=k/(2\pi)\)，\(C f(\omega)=\overline{f(-\omega)}\)。以 \(e^{ikr}/r\) 归一远幅。只由 O 和平移量计算
\[
 \begin{split}
 p_s(\omega)&=(\omega-d)\cdot s,\qquad
 Y=(e^{ip_s}-1)A,\quad N=\|Y\|_2^2>0,\\
 u&=-\frac2N\int_{S^2}\sin(p_s)|A|^2,\qquad
 \zeta=\frac{\langle S_OCY,Y\rangle}{N},\qquad
 B=\frac{4\pi Y(-d)}{kN}.
 \end{split}                                                     \tag{1}
\]
内积第一槽共轭。A 非恒零，故 N 正。\(S_O\) 只需另算一次由已知几何定义的光滑密度入射。原位同测必给
\[
                             |\zeta|<1.                             \tag{2}
\]
取下列二次式的两实根 \(a_1\ge a_2\)，计重，
\[
                    (a-u)^2-|B+(a+i)\zeta|^2=0,\qquad
                    \theta_j=\operatorname{arccot}a_j\in(0,\pi).   \tag{3}
\]
则 \(S_{I_s}^*S_O\) 偏离一的本征值按 \(e^{i\psi}\) 从正小角起排，至少有两根，且
\[
                      \boxed{\psi_j(s)\le 2\theta_j,\quad j=1,2.}    \tag{4}
\]
若 \(k^2\) 非 \(W_s\) 的 Dirichlet 根，两式都严格。也可不用全角算子的谱，以 [1415 (1)](power-1415.md) 的 \(Q_{s,\theta}\) 检验。对每个 \(\theta_j<\theta<\pi\)，其严格负指标至少为 \(N_s+j\)，其中 \(N_s\) 是 \(W_s\) 不高于 \(k^2\) 的 Dirichlet 根数，含等号计重。

尤其 \(s\perp d\) 时 \(B=0\)，写
\[
       \beta=\operatorname{arccot}u,\qquad
       \delta=\arcsin(|\zeta|\sin\beta)\in[0,\min(\beta,\pi-\beta)).
\]
则
\[
            \psi_1(s)\le 2(\beta-\delta),\quad
            \psi_2(s)\le 2(\beta+\delta),\quad
            \psi_1(s)+\psi_2(s)\le4\beta.                            \tag{5}
\]
旧单列给 \(2\beta\)，旧半角在 \(\beta<\pi/2\) 给第二根 \(4\beta\)。新第二根上界总严格小于 \(\min(4\beta,2\pi)\)，无须先判定 \(\beta<\pi/2\)。若正负位置都可取，\(u(-s)=-u(s)\)，因而
\[
                 \boxed{\sum_{\epsilon=\pm1}
                 [\psi_1(\epsilon s)+\psi_2(\epsilon s)]\le4\pi.}   \tag{6}
\]
任一个试验位置没有 Dirichlet 临界根即为严格小于。这个必要条件只涉及两处试验几何和 k，对所有 \(d\perp s\) 共同成立。若 \(|s|=\pi,\ s\parallel d\)，也有 \(B=0\)，同样可用 (5)(6)。这里不能把读数和角界用于任意 \(|s|>\pi\) 而不再检查迹独立性。

## 二　为什么两个实相都在试验位置留下外迹

以下只假设原位命中。令 \(U_s=U_{I_s}\) 是同一束的真解，外壁 \(\Gamma=\partial O\) 上 \(f=U_s|_\Gamma\)。在 O 外，\(U_s-U_O\) 纯出射，其远幅恰为 Y，故 \(Y=\mathcal P_O f\)，\(\mathcal P_O\) 记外 Dirichlet 到远幅。平移整份内件真场还给
\[
              U_s(x)=e^{-id\cdot s}U_I(x+s/k)=0
                       \quad \text{在 }\Gamma-s/k .
\]
若存在单位复数 b 使 \(\Re(b f)=0\)，则 \(v=\Re(bU_s)\) 在
\(L=(O-s/k)\setminus\bar O\) 的整个边界为零。L 非空，取沿 \(-s\) 方向外支撑附近的内点即得。在 L 的闭包附近 v 光滑，因为 \(I_s\Subset O\)。即使两壁任意相切或局部重合，也有 \(v|_L\in H^1_0(L)\)，用实去小值截断紧支逼近即可。

每条平行 s 的线在 L 中的任一相连段长度至多 \(|s|/k\)。否则可取同段的 x 和 \(x+s/k\)，前者属于 \(O-s/k\)，后者却不在 O。沿线 Poincaré 和有界集的横向严格性给
\[
             \int_L|\nabla v|^2>
                  \frac{\pi^2 k^2}{|s|^2}\int_L v^2
                       \quad\text{若 } v\not\equiv0 .
\]
横向严格性可对补零函数用另一正交方向的包围宽度。与方程矛盾，故 v 在开块消失，延拓至内件整个外域又违反指定束的实相在无穷远不衰减。由此 \(\Re f,\Im f\) 实线性独立。没有使用平移后两件同测，也没有把两张外壁交集里的隐藏口袋当作同场域。

有 \(\mathcal P_O\bar f=S_OCY\)。确实把出射解共轭，减去以 \(-i\tau CY\) 为角密度的 O 总场，入射球波恰相消，出射系数变为 \(S_OCY\)，边界值为 \(\bar f\)。也可由散射算子互易验证。外域映射 \(\mathcal P_O\) 单射，故 Y 与 \(S_OCY\) 复独立，酉性与严格 Cauchy–Schwarz 即 (2)。若只看 \(Y\ne0\)，并不能把交叉项模与 N 取严格不等号。

**严格性可统一。** 固定命中的 I、O、k、d，所有上述平移甚至有共同的 \(|\zeta|\le1-c\)，其中 \(c>0\)。对非零极限位置允许 \(\bar I_s\subset\bar O\) 接触。此时 \(U_s\) 在 O 外仍为外域解，迹 f 可从外侧读，\(I_s\) 壁处补零局部 Lipschitz。前段 L 在开外域，补零连续且在 L 边界为零仍足以去小值截断，故 (2) 仍成立。趋零时令 \(s/|s|\to e\)。\(Y/|s|\) 趋于 \(i(\omega-d)\cdot e\,A\)，这是出射解 \(k^{-1}(\partial_e-ikd\cdot e)U_O\) 的远幅。它的 Dirichlet 迹为 \(k^{-1}(\nu_O\cdot e)q_O\)，任一实相不能恒零，否则在 \(\nu_O\cdot e\ne0\) 的开片上该相有零 Cauchy 数据，违反指定束。故每个极限方向亦有严格不等式，紧性即得。特别当 \(\beta\le\pi/2\) 时，由正弦凹性 \(\delta\le(1-c)\beta\)，(5) 的第二上界可统一压在 \((4-2c)\beta\) 以下或相等。未给跨所有几何的 c。

## 三　完整两列压缩

沿用 1415 的外 DtN \(\Lambda\) 和型
\[
 Q_{s,\theta}(v)=\int_{W_s}(|\nabla v|^2-k^2|v|^2)
           -\langle\gamma v,\Re\Lambda\,\gamma v\rangle
           +\cot\theta\,\langle\gamma v,\Im\Lambda\,\gamma v\rangle.
\]
内壁零迹，\(\gamma\) 为外迹。实、虚部按 Hermitian 意义，互易保证两者保实。令 \(q=\partial_{\nu_O}U_O\)。在 \(\Gamma\) 有
\(\partial_{\nu_O}U_s=\Lambda f+q\)。用 \(U_s,\bar U_s\) 两列压缩，两个对角相同。Green 公式给
\[
 \begin{split}
  \int_\Gamma\bar f q
     &=4\pi\overline{Y(d)}+2ik\,\overline{\langle A,Y\rangle},\\
  \int_\Gamma f q&=4\pi Y(-d),\\
  \langle\bar f,\Im\Lambda f\rangle
     &=k\langle S_OCY,Y\rangle .
 \end{split}
\]
第一行是 [1415 复核](rpower-1415.md) 中 \(\int\bar q f\) 的共轭，且 \(Y(d)=0\)。第二行配两出射部分时无共轭，外球 Wronskian 为零，只剩平面波项。最后一行由出射通量极化。于是 \(a=\cot\theta\) 时
\[
 \begin{split}
 (kN)^{-1}Q_{s,\theta}(U_s,U_s)&=a-u,\\
 (kN)^{-1}Q_{s,\theta}(\bar U_s,U_s)&= B+(a+i)\zeta .
 \end{split}                                                       \tag{7}
\]
这里 \(Q(v,w)\) 第一槽共轭。\(a\) 项的矩阵正定，其本征值 \(1\pm|\zeta|\) 严格正，故 (3) 为实根。随 \(\theta\) 增加，每超过一个阈值便多一个严格负方向。若 \(B=0\)，乘 \(\sin\theta\) 后矩阵的两本征值为 \(\sin(\beta-\theta)/\sin\beta\pm|\zeta|\)，得到 (5)。

这些列在内壁零迹并齐次，故对全部双壁零迹函数型正交。照 1415 第二节，把双壁严格低根及临界核的迹对偶双曲对加回，负指标至少为 \(N_s+j\)。这已经证明不用全角谱的检验。

## 四　开弧计数与等号

为避免对点质量作平方可和展开，另给直接论证。写
\[
 T=F_{I_s}-F_O,\quad M=S_{I_s}^*T,\quad
 H_\theta=\Re M-\cot\theta\,\Im M,\qquad J=C S_{I_s}.
\]
由互易、酉性 \(J\) 是反幺正对合，\(JMJ=M^*\)，\(M^*-M=i\tau M^*M\)。设 \(x=\delta_d\)，\(Jx\) 是 \(\delta_{-d}\) 加光滑项。二者任一非零组合都不在 \(L^2\)。\(T x=Y\)，\(M^*x=S_O^*Y\)，故
\[
 \langle Jx,Mx\rangle=Y(-d),\qquad
 \langle MJx,Mx\rangle=\langle S_OCY,Y\rangle .
\]
利用 \(H_\theta=M+\frac\tau2(a+i)M^*M\)，\(4\pi H_\theta\) 在 \(x,Jx\) 上恰有 (7) 的压缩，亦可直接用 [1415 (8)](power-1415.md)。所有分布配对只涉及光滑核。

相对本征值 \(e^{i\psi}\) 上 \(H_\theta\) 本征值为
\[
             \frac{\cos\theta-\cos(\theta-\psi)}{\tau\sin\theta},
\]
严格负当且仅当 \(0<\psi<2\theta\)。光滑逼近两分布保留严格负空间，故任意 \(\theta>\theta_j\) 有至少 j 个该弧内本征值。每段远离一的谱有限，正小角一侧的计数有限也由 1415 复核的型分解或负指标上界得到。令角趋阈值即得 (4)。

若第 j 个角等于阈值的两倍，在阈值处取压缩的 j 维非正空间，选一非零分布组合 h 消去至多 \(j-1\) 个严格负谱列。负谱列光滑。扣掉负谱的光滑核后为非负型，在分布上仍非负，故 h 的型值只能为零，极化得 \(H_{\theta_j}h=0\)。于是 \(M h\) 是光滑函数，也在 \(H_{\theta_j}\) 核中，且正交于 \(L^2\) 的 M 核，因 M 正规且 \(M^*\) 对该核为零。故 \(Mh\) 只能在相对本征值 \(e^{2i\theta_j}\) 的有限维空间内。在此空间减去一份光滑列 \(h_1\) 使 \(M(h-h_1)=0\)。剩余分布保留至少一个原子，非零。它对应的整入射使试验位置两件同测，必给一个非零 \(W_s\) 临界模。若该模为零，延拓至内件整个外部，整入射本身出射，进而整入射为零，与球谱单射矛盾。此即严格性。

**边界。** 新条件使用外件单束的真实角分布和时间反演的准确交叉项。两侧平移都可取时 (6) 消去该读数。没有证明任一固定合法异对都有违反条件的位置。在指标很高、正小角一侧已有多根的对上，这几项仍可能全部通过。
