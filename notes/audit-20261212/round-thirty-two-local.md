# 第三十二轮　用任意内球检测入射原子

[本轮报告](round-thirty-two.md) · [双壁谱支与反向延拓](round-thirty-two-spectrum.md) · [Danus 事实 eb9a42aaddcc1a1a](../../experiments/danus/signed-runs/round32-local/eb9a42aaddcc1a1a.md) · [审稿](../../experiments/danus/signed-runs/round32-local/verification.json)

## 1　单一波数下的恢复极限

固定 \(k>0\)，三维光滑有界非空连通声软体 \(D\) 的外域 \(X\) 连通。在 \(X\) 中取任意闭包仍在 \(X\) 内的小球 \(B\)。令 \(H g\) 为总场限制到 \(B\) 的值，入射为 \(\int e^{ikd\cdot x}g(d)\,dS_d\)，总场壁上为零，散射场出射。用球面面积元及球内体积元的 \(L^2\) 范数，设
\[
 R_t(v)=\min_g\left(\|g\|^2+t^{-1}\|Hg-v\|^2\right),\qquad
 g_t(v)=(H^*H+tI)^{-1}H^*v,\quad 2N\log N=\log(1/t),\quad N>1 .
\]
这里 \(g\) 取遍 \(L^2(S^2)\)，\(t\downarrow0\) 是正则化参数。\(k\) 始终固定。对于每个给定 \(s\ge0\)，
\[
 R_t(v)=O((1+N)^{2s})\quad\Longleftrightarrow\quad
 v=Ha\text{，其中 }a\in\mathcal D'(S^2),\
 \|P_\ell a\|_2=O((1+\ell)^s).
\]
\(P_\ell\) 截至 \(\ell\) 阶球谐。延拓分布唯一。若 \(a\) 是有限复测度，还能取出全部原子及其方向，
\[
 \|g_t(Ha)-P_{\lfloor N\rfloor}a\|_2=o(N),\quad
 \frac{R_t(Ha)}{N^2}\longrightarrow\frac1{4\pi}\sum_\xi|a(\{\xi\})|^2,
 \qquad
 \frac{4\pi}{N^2}|g_t(Ha)|^2 dS
      \rightharpoonup\sum_\xi |a(\{\xi\})|^2\delta_\xi.              \tag{1}
\]
容许奇异连续部分。此极限会丢失原子的复相位及所有连续入射分量。

## 2　观察球可以任意小的原因

从头使用同一组球谐坐标，选足够大的同心球 \(B_R\) 包住 \(D,B\)。对截断至 \(L\) 阶的角密度 \(f\) 记自由入射场 \(p\)、物理总场 \(U\)，\(M=\|p\|_{L^2(B_R)}\)。在任意固定的更大同心球中，入射质量范数至多为 \(e^{C(L+1)}M\)，且
\[
 \|P_\ell f\|\le e^{\ell\log(\ell+1)+C(\ell+1)}M,\quad\ell\le L.
\]
由[球贝塞尔的固定半径估计](round-thirty-two-spectrum.md)，比较两个大球时每阶分母中的双阶乘约去。内部正则性及固定外域解算子的连续性于是使任意固定有界流体区的总场范数至多为 \(e^{C'(L+1)}M\)。

在更远的同心环带内取一个球面。用自由出射核从该面上的 \(U\) 的 Cauchy 数据恢复 \(B_R\) 内的 \(p\)，因为散射修正在外域 Green 积分中对内点的贡献严格为零。内部估计控制球面数据，从而 \(M\le C\|U\|_{L^2(\text{环带})}\)。从 \(B\) 至闭环带用连通外域内的有限条球链传播。对调和提升 \(e^{ky}U(x)\) 用三球不等式，用内、外四维球的三维投影控制范数，中球保留半径的一半和固定比例的第四维高度作下界。得到某个固定 \(\theta>0\) 使
\[
 M\le C\|Hf\|^\theta(e^{C'(L+1)}M)^{1-\theta},\qquad
 \|P_\ell f\|\le e^{\ell\log(\ell+1)+C''(L+1)}\|Hf\| .           \tag{2}
\]
传播代价只增加 \(O(L)\) 的对数误差，未改变 \(\ell\log\ell\) 的系数。对一般 \(g\in L^2\)，有 \(\|H(1-P_L)g\|\le e^{-L\log L+O(L)}\|g\|\)。固定多项式系数增长的分布也有相同尾部量级。

## 3　为什么低阶系数真的收敛

正向设代价具有所述上界，写 \(f_N=g_t(v)\)。则 \(\|f_N\|\le C(1+N)^s\)，\(\|Hf_N-v\|\le C e^{-N\log N}(1+N)^s\)。取 \(N\le M'\le2N\)，比较两密度在 \(\lceil2N\rceil\) 阶的截断。用上面的尾部界和 (2)，得到对 \(\ell\le N\)
\[
 \|P_\ell(f_N-f_{M'})\|
       \le e^{\ell\log(\ell+1)-N\log N+C_0N}.                       \tag{3}
\]
不能直接对任意大的 \(M'\) 在这里使用同一个截断。逐次倍增后加最后一个可比步长，对固定 \(\ell\) 得到 Cauchy 性。令各系数的极限为 \(a\)。记 \(L_\pm=\lfloor N\pm N/\sqrt{\log N}\rfloor\)。同一求和在 \(\ell=L_-\) 时首项至多 \(e^{-cN\sqrt{\log N}}\)，因此 \(\|P_{L_-}(f_N-a)\|=o(1)\)。取 \(N=2\ell\) 得到分布所需的部分范数界，从而 \(Ha=v\)。若两分布给相同限制，则由延拓整入射之差出射，必为零，球谐展开恢复全部系数相同。反向用 \(P_{L_+}a\) 试探，场误差为 \(o(\sqrt t)\)。

对有限测度，除以 \(\ell^2\) 的投影核一致有界，仅在对角线上有非零极限 \(1/(4\pi)\)。故 \(\|P_\ell a\|^2/\ell^2\) 有 (1) 中的原子质量极限。下截断的低频恢复和上截断的试探给同一主项，迫使 \(g_t\) 剩余部分范数为 \(o(N)\)。单点核由 Legendre 求和集中于自身方向。有限多个原子的交叉项由不交邻域和 Cauchy–Schwarz 消去，再用任意有限原子截断和已得质量极限处理一般测度。

## 4　用于任意位置关系的障碍物

若两不同候选在原题匹配，取无界公共外域 \(G\)，对其中任一侧 \(D\) 取
\(\operatorname{int}(\mathbb R^3\setminus G)\setminus\bar D\)
的任意非空连通室 \(\Omega\)。由[差室拼接](round-thirty-one-phase.md)，真实总场在该室中是零迹模态。任取 \(B\Subset\Omega\)。实、虚两相 \(v_1,v_2\) 在此球独立。对 \(v=\alpha v_1+\beta v_2\)，原子方向为 \(d,-d\)，权重分别为 \((\alpha-i\beta)/2,(\alpha+i\beta)/2\)，另有光滑的时间反演补偿。故须同时有
\[
 \frac{4\pi}{N^2}|g_t(v)|^2dS
       \rightharpoonup\frac{\alpha^2+\beta^2}4(\delta_d+\delta_{-d}),
 \qquad
 \frac{R_t(v)}{N^2}\longrightarrow\frac{\alpha^2+\beta^2}{8\pi}.
\]
当完整重数为二，这约束全部实模态。当重数更高，只约束同一实平面。若某室每个候选平面中都能找到一个固定非零向量，代价比的下极限为零、上极限无穷或极限角测度不符合要求，则指定方向匹配排除。此判据在小球非常小时可能需要很深的截断，未给出浮点数下的鲁棒判决。
