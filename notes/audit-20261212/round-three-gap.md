# 第三轮　四维实试验空间上的秩一差项

[第三轮报告](round-three.md) · [跨壁响应](round-three-transfer.md) · [第二轮的内点秩判据](round-two-sites.md)

固定 \(k>0\)，严格嵌套光滑障碍物 \(I\Subset O\)，几何与外域连通性、全部夹层实模态 \(w_1,w_2\)、稳定线和方向归一化完全沿用[跨壁传递第 1 节](round-three-transfer.md)。本节的结论要求 \(m=2,\ r=1\)。目的是从候选双壁和实本征模态得到一个不含未知入射方向的有限检验。

## 1　先校准连续部分

沿用 \(P_p=p(\partial/(ik))\)，\(L(p)=B_{\partial O}(w_1,P_pw_2)\)。在外壁，令 \(q_j=\partial_{\nu_O}w_j\)，
\[
 b_j(\omega)=-\frac1{4\pi}\int_{\partial O}e^{-ik\omega\cdot x}q_j(x)\,dS,
 \qquad \mathcal R=\operatorname{span}_{\mathbb R}\{\Re(b_i\bar b_j)\}.
\]
对实 \(N\) 次齐次多项式 \(p,q\) 写 \(B_N(h)(p,q)=\int pqh\)。按[有限阶矩分离](round-two-moments.md)选偶数 \(N\ge2\)，使
\(\operatorname{rank}B_N(h)\ge5\) 对每个非零 \(h\in\mathcal R\) 成立。该选择依赖几何。对固定 \(h\) 可在严格同号小片和对跖片内置五对支撑不交的偶函数，多项式逼近保留 Gram 阵的定号性，用有限维单位球紧性统一阶数。取唯一 \(h_0\in\mathcal R\) 使
\[
 \operatorname{rank}\left[B_N(h_0)(p,q)-L(pq)/k\right]\le2 .
\]
这里秩指整个双线性型的秩。两种校准之差秩至多四，故解唯一。存在性来自偶阶通量。记
\[
 \tau=\int h_0,\qquad
 \mathcal V(p)=\int p^2 h_0-\frac{(\int p h_0)^2}{\tau}.
\]
证明中 \(A=c_1b_1+c_2b_2,\ \delta=\det[\Re c,\Im c]\ne0,\ t=\int |A|^2\)，且
\(h_0=(|A(\omega)|^2+|A(-\omega)|^2)/(2\delta)\)，故 \(\tau=t/\delta\ne0\)。检验定义不需要先知道 \(c\)。

## 2　只在四个方向上比较两壁响应

在实对称 \(3\times3\) 矩阵空间用 Frobenius 内积。令 \(p_B(\omega)=\omega^{\mathsf T}B\omega\)。定义
\[
 \langle M,B\rangle_F=L(p_B)/k,\qquad
 \mathcal B=\{B:\operatorname{tr} B=0,\ \langle M,B\rangle_F=0\}.
\]
每个 \(B\in\mathcal B\) 允许内、外壁数据独立提升，取[跨壁项](round-three-transfer.md) \(\mathcal C_Q(p_B)\)。设
\[
 \mathfrak g(B)=\operatorname{sign}(\tau)
  \left[\frac{\mathcal C_Q(p_B)}{k}-\mathcal V(p_B)\right],
 \qquad
 G_*=\max_{\substack{B\in\mathcal B\\\|B\|_F=1}}\mathfrak g(B).
\]
\(M\) 无迹且可逆，\(\dim_{\mathbb R}\mathcal B=4\)。在该空间上 \(\mathfrak g\) 半正定、秩至多一。因此对任一标准正交基 \(B_1,\dots,B_4\)，**只需四项对角比较**，
\[
 G_*=\sum_{j=1}^4\mathfrak g(B_j).
\]
这使用了非负秩一型最大特征值等于迹。四项是校准后的二次符号试验，并未给出统一的四次以下原始壁面导数算法。上一轮已能从完整校准矩的残差识别实谱，此处的增量在于给出具有两壁传递含义的具体差项、测试维数和定量下界。

## 3　证明与严格性

令 \(z=X+iY,\ C=4\pi A(\bar z)/k,\ \Im C=t>0\)。通量表示给出
\[
 \delta M=\int \omega\omega^{\mathsf T}|A|^2
              -\Im(C\bar z\bar z^{\mathsf T}).
\]
取迹为零，因 \(z\cdot z=1\)。在 \(X^\perp\) 上，第一项严格正定，减去的项为 \(-tYY^{\mathsf T}\) 对该平面的限制，故 \(\delta M\) 至少两个正特征值。由无迹性，第三个严格负，\(M\) 可逆。故两项线性约束独立。

设
\[
 R=\Im(\bar z\bar z^{\mathsf T})=-XY^{\mathsf T}-YX^{\mathsf T}.
\]
由 \(X\perp Y,\ |X|^2-|Y|^2=1\)，\(R\) 无迹、奇异，\(\|R\|_F^2=2|X|^2|Y|^2\)。用[跨壁方差公式](round-three-transfer.md)得到
\[
 \mathfrak g(B)=\frac{|C|^2}{|\delta|t}\langle R,B\rangle_F^2,\qquad
 G_*=\frac{|C|^2}{|\delta|t}
       \left\|R-\frac{\langle R,M\rangle_F}{\|M\|_F^2}M\right\|_F^2 .
\]
当 \(Y\ne0\)，取 \(R'=R/\|R\|_F\)。对 \(R'\) 的单位核向量作用，得到
\[
 \|M\|_F^2-\langle M,R'\rangle_F^2
 =\|M-\langle M,R'\rangle_F R'\|_F^2\ge s_{\min}(M)^2 .
\]
因此
\[
 \boxed{\quad G_*\ge
  2|\tau|\,|X|^2 |Y|^2\,s_{\min}(M)^2/\|M\|_F^2 .\quad}
\]
若 \(Y=0\) 则 \(R=0\)。结合三点判据，得到
\[
 G_*>0 \iff Y\ne0 \iff \mathcal J\not\equiv0
 \iff \text{该对候选无任何实方向匹配}.
\]
所以一次严格超过校准方差的跨壁响应就够了。**下界含有尚待证明非零的 \(|Y|^2\)**，不能用此式证明每一对候选都严格超过方差。若证明先假定 \(Y\ne0\) 才选出试验方向，就仍然没有解决原题。

## 4　核验

[Danus 事实 c63da9488f6a20d4](../../experiments/danus/signed-runs/round3-quadratic-gap/c63da9488f6a20d4.md) · [回执 34d0b3610bf90f78](../../experiments/danus/signed-runs/round3-quadratic-gap/receipt.json)。首次调用验证服务返回 HTTP 500，未写入事实图。以相同提交文本重审通过，图中只计实际落盘记录。四个对角值求和是对已审秩结论的直接推论。

[TwoWallQuadraticGap.lean](../../InverseScattering/TwoWallQuadraticGap.lean) 验证正交投影、单位试验上的上界与达到、行列式排除非零比例关系、收缩求值给定的反向距离界。这里 Lean 的矩阵嵌入记为 \(J\)，与内场的 Gram 行列式 \(\mathcal J(x)\) 无关。内积空间及矩阵表示、正系数、正交性、奇异性与物理代入仍须由书面论证提供。

补充界（未另送审）。令 \(H=\operatorname{sign}(\tau)\int\omega\omega^{\mathsf T}h_0\succ0\)。在 \(X^\perp\) 上，\(\operatorname{sign}(\tau)M\) 的二次型不小于 \(H\)，故其降序第二特征值至少为 \(\lambda_{\min}(H)>0\)。由无迹性第三个特征值不大于 \(-2\lambda_{\min}(H)\)。因此 \(s_{\min}(M)\ge\lambda_{\min}(H)\)，给出另一项只使用校准二阶矩的估计，依然无法排除 \(Y=0\)。
