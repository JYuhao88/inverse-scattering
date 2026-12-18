# 第 164 轮　两件完整法导、分散的隐藏壁和无对数的尺度界

[两层相减](cross-164.md) · [单件的体积下界](nested-164.md) · [有限角矩正定性](coercivity-164.md) · [第 31 轮两室](../audit-20261212/round-thirty-one-phase.md)

把同轮三项推导合用得到固定对的必要条件。频率一。设两件不同，用 \(H,G,\Gamma,T_i\) 如[隐藏层式 (2)](cross-164.md)。N 取外件 \(T_o=\varnothing\)，内件 \(T_i=\partial I\)，其余论证相同。令 \(V=\sum |D_i|,\ S=\sum|\partial D_i|,\ S_T=\sum|T_i|\)（后两者为面积）。取任意中心 \(c_i\)，\(D_i\subseteq\bar B_R(c_i)\)，记 \(w_i=(x-c_i)\cdot n_i,\ B=\sqrt{1+4R^2}\)。

## 1　各自严格星形的解析常数

若 \(w_i\ge a>0\)，同测必有
\[
 b_T:=\sum_i\int_{T_i}\frac1{w_i}>
     \frac{a^2 V}{48 B^4},\qquad
 S_T>\frac{a^3 V}{48B^4},\qquad
 \frac{S_T}{S}>\frac{a^4}{144B^4}.                                   \tag{1}
\]
若 \(R\ge1,\ \eta=a/R\)，则
\[
 S_T>\frac{\pi\eta^6}{450}R^2,\qquad
 S_T/S>\eta^4/3600,\qquad
 T_1\cup T_2\subset\bar B_r(z)
      \quad\Longrightarrow\quad r>\frac{\eta^{7/2}}{\sqrt{7200}}R .    \tag{2}
\]
允许不同星心、口袋、无统一曲率界及任意多簇。原尺度下取 \(kR\ge1\) 即可，(2) 比例不变。

用各自中心代入[单件式 (1)](nested-164.md)，\(N_i=\int_{\partial D_i} w_i|q_i|^2\)，\(N=\sum N_i\)，得
\[
 |D_i|<B\sqrt{N_i\int_{\partial D_i}1/w_i},\qquad
 \int_{\partial D_i}1/w_i\le 3|D_i|/a^2,
 \qquad N>a^2 V/(3B^2).
\]
第二步由散度定理。另一方面，[隐藏层 (2)–(3)](cross-164.md)给 \(N<4B\sqrt{b_T N}\)。这就给 (1)，其中 \(S\le3V/a\)。各体都含半径 \(a\) 的开球且 \(B^2\le5R^2\)（\(R\ge1\)），得 (2) 前两项。若 \(r\le R\)，用[球截面积分 (6)](cross-164.md)得 \(b_T\le16\pi Rr^2/a^2\)，代回即得末项，\(r>R\) 自明。此合并消掉了纯转角论证中的对数，并另给总面积约束。转角论证的非星形局部版本仍有独立用途。

## 2　非星形固定对，保留两件整个法导

每件的法导都来自两类模。对 \(\partial D_i\) 的隐藏片 \(T_i\)，取 \(Q_i=\operatorname{int}H\setminus\bar D_i\) 中邻接模的 \(\partial_{n_i}\)，即差室外法导的**负值**。在公开片 \(\partial D_i\cap X_j\cap\Gamma\)，取 \(Q_j\) 邻接模的 \(\partial_{n_i}\)，即其外法导。前者每一点附近在 \(\operatorname{int}H\)，后者是另一件的光滑外域内点。这些片覆盖两壁至差面积零的公开交线。在同一室不同片上始终用同一个模。合并后只取平方可积的元组，得到有限维复空间 \(\mathcal W\subset\bigoplus_i L^2(\partial D_i)\)。真实同测必给元 \(q=(q_1,q_2)\in\mathcal W\)。允许再加入两件整壁远幅和隐藏层远幅相等的任意有限角矩。若有非共振室可先排除。这里只在接触约化后使用。

令 \(F_i\) 为各整壁的负单层远幅，使用同一个全局坐标。用[正定性 (1)](coercivity-164.md)分别作用于两投影空间，得有限 \(L,t_i\ge0\) 使
\[
 X(q)^2:=N(q)+\sum_i t_i\|P_LF_i q_i\|^2
                    \ge c\sum_i\|q_i\|^2,\quad c>0 .
\]
平移 \(N_i\) 的原点不影响其核上正性。令 \(\tau=t_1+t_2,\ K=4B\)，以 \(X\) 定义对偶范数，取
\[
 h=\left\|\sum_i\int_{T_i}\bar p q_i\right\|_{X^*},\qquad
 g=\left\|\sum_i\int_{\partial D_i}
           (1+i(R-d\cdot(x-c_i)))\bar p q_i\right\|_{X^*}.
\]
同测必须满足
\[
  \boxed{\quad 2V<(2g+\tau h)(K+\tau)h,\qquad
  2V c< (2B\sqrt S+\tau\sqrt{S_T})(K+\tau)\sqrt{S_T} .\quad}          \tag{3}
\]
后式独立于入射方向。证明中令 \(\ell\) 为 \(h\) 对应的泛函在真元处的值。隐藏层消去和两次单件光学恒等式给
\(\|F_i q_i\|^2=-\Im\ell\)，由[隐藏层 (3) 首步](cross-164.md)有 \(N<K|\ell|\)，这一步未用星形。因而
\[
 X^2<(K+\tau)|\ell|\le(K+\tau)hX,\quad
 2V<2gX-N\le(2g+\tau h)X-X^2.
\]
删去负项即得首式。Cauchy 给 \(g\le B\sqrt{S/c},\ h\le\sqrt{S_T/c}\)。保留负项可将首式右边改为
\(\max_{0\le z\le(K+\tau)h}((2g+\tau h)z-z^2)\)。
候选空间为零时直接排除。

一般几何中 (3) 的常数依赖双壁谱，尚无仅由尺度控制的下界。若只用有限维性而省去两件的相干性，\(h\) 可能很大。在 N 中隐藏壁就是整个内件，常常不足以排除。若 X 有许多分离的隐藏簇，检验仍只用总面积或复线性泛函的实际压缩范数。
