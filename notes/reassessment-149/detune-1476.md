# 第 1476 轮　同一光学读数控制三外域的实谱失谐及辐射量

[弱实相与两极](fixed-1475.md) · [172 复极点](width-172.md) · [1473 高频穿越](fixed-1473.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**纸笔推导。** 固定包围球、固定 k，几何和方向任取。仅取原题相异精确同测对。在一张固定球面用实自伴谱，不作复频延拓。记 G 为无界公共外域，\(X_i\) 为真外域，\(V,W_i\) 为公共场和两份差室场补零，隐藏口袋保留两份。取
\[
 a^2=\sum_i\|\Re(e^{-i\theta}W_i)\|_2^2,\quad
 b_i^2=\|\Im(e^{-i\theta}W_i)\|_2^2,\quad b^2=b_1^2+b_2^2
\]
且 a 最小。沿列设 \(a\to0,\ \log b/\log(1/a)\to1\)，并记
\[
 n\log n=\log(1/a),\quad N\log N=\log(e^2+b),\quad
 \delta_n=|N/n-1|+1/\log n .
\]
不推出这种列存在。共同远幅记 A，单位入射，球面通常面积。

## 一　三份实谱

固定大于包围球半径至少一的 r。对 \(Y=G,X_1,X_2\)，在 \(Y\cap B_r\) 取内侧 Dirichlet 条件，外球按出射 DtN \(\Lambda=R+iB\) 的**实部**取 \(\partial_r f=R f\)。记自伴算子为 \(H_Y\)，其平移后的实二次型和辐射型为
\[
 Q_Y(f)=\int_{Y\cap B_r}(|\nabla f|^2-k^2|f|^2)
                      -\int_{\partial B_r}\bar f R f,\qquad
 W(f)=\int_{\partial B_r}\bar f B f .
\]
G 上用内零迹空间，即在公共切口避开一个邻域的光滑试验在一阶范数下的闭包，外球自由。场按模长截去小值后逼近。补零到整球给紧嵌入。球上 \(R\le0\) 为一阶算子，B 严格正且光滑化。故 \(Q_Y+(1+k^2)\|\cdot\|_2^2\) 与一阶范数平方一致可比。常数与未知壁形无关，迹用固定外领。计重数的有界窗谱数由整球 Neumann 计数控制。

令
\[
 z_Y=\Im(e^{-i\theta}U_Y),\quad Z_Y=\|z_Y\|_{L^2(Y\cap B_r)},
 \quad U_G=V|_G,\quad Z_{X_i}^2=Z_G^2+b_i^2 .
\]
取 \(0<g\le1\)，令 P 是 \([k^2-g,k^2+g]\) 的实谱投影，\(v=Pz_Y\)。则一致有
\[
\begin{split}
 Z_G&\ge\exp(n\log n-Cn),\\
 0\le Z_Y^2-\|v\|_2^2&\le C/g^2,\\
 Q_Y(v)&=4\pi\Re A(d)+O(1/g),\\
 W(v)^{1/2}&=\sqrt k\,\|A\|_2+O(1/g).
\end{split}                                                       \tag{1}
\]
而且
\[
         |\Re A(d)|\le C n^2\delta_n,\qquad
    k\|A\|_2^2=(2\pi/k)n^2+O(n^2\delta_n).                          \tag{2}
\]

这些量对**同次实验**的三份实谱同时成立。取 \(g=n^{-1/2}\) 时，带内带符号失谐与相干辐射量之比趋零。若某域各带内只有一根 \(\lambda_Y\)，取其单位实模 \(\varphi_Y\)，则
\[
 \boxed{\quad
 (\lambda_Y-k^2) Z_Y^2=4\pi\Re A(d)+O(\sqrt n),\qquad
 W(\varphi_Y) Z_Y^2=k\|A\|_2^2+O(n^{3/2}).
 \quad}                                                          \tag{3}
\]
特别 \(|\lambda_Y-k^2|\le C\delta_n W(\varphi_Y)\)。若 \(X_i,G\) 均单根，则
\[
    \frac{W(\varphi_{X_i})}{W(\varphi_G)}
        =\frac{Z_G^2}{Z_G^2+b_i^2}(1+O(n^{-1/2})).
\]
\(W(\varphi)\) 是该实模的球面迹所生出射通量，未把它当作复极点虚部。

## 二　角余项与弱相

沿用[上轮固定对稿 (5) 至 (8)](fixed-1475.md)。低端 \(J=\lfloor n-C_2 n/\log n\rfloor\) 内 A 与双原子模板的球谐投影相差 \(O(e^{-cn})\)，高端 \(H=\lceil N+C_1 N/\log N\rceil+2\) 以上尾的二范数和 d 点值均为 \(O(e^{-cN})\)，可使 \(H>J\)。设中带二范数为 D。低端的二范数平方和 d 点值分别为
\[
     2\pi J^2/k^2+O(J),\qquad i J^2/(2k)+O(J).
\]
中带点值至多 \(C n\sqrt{\delta_n}D\)，因维数 \(O(n^2\delta_n)\)。由光学定理相减
\(D^2\le C(n+n\sqrt{\delta_n}D)\)，所以 \(D\le Cn\sqrt{\delta_n}\)，得 (2)。

在任意固定大球内，\(u_Y=\Re(e^{-i\theta}U_Y)\) 的二范数至多 \(a e^{Cn}\)。确实 [上轮 (7)](fixed-1475.md) 的实整解由 Taylor 及好集插值给此界，实部单层的实核余项由总变差 \(O(a)\) 及核的局部二范数控制。各差室的贡献至多 a。在固定外球领因此 \(u_Y\) 的任意固定阶范数也有此界。

在 r 内的一条固定自由球带上，取 J 或 J−1 阶中低端模板两原子相加系数绝对值至少一的那阶。该阶远幅范数至少 \(c\sqrt J\)。其散射场径向乘子模在整带上至少 \(\exp(J\log J-CJ)\)，由固定正紧自变量下球 Hankel 函数的大阶式。扣掉有界入射及上述弱相，得 (1) 首式。

## 三　前向值给出实失谐

取实正交球谐，每个指标 \((l,m)\) 记
\[
   p=4\pi i^l Y_{lm}(d),\qquad s=k i^{l+1}A_{lm},\qquad
    j=j_l(kr),\qquad h=h_l^{(1)}(kr).
\]
未转相 U 的球迹系数为 \(p j+s h\)。径导数用物理坐标，Wronskian 给
\[
 B_l=\frac1{kr^2|h|^2},\quad
       (\partial_r-\Lambda)U=-\frac{i p}{kr^2 h}
\]
（第二式逐系数）。球 Hankel 的模平方是 \(1/(kr)^2\) 乘 \(1/(kr)^2\) 的正系数多项式，故 \(R_l<0\)，也可由 [1365](stress-1365.md) 的球面估计。下文凡有 \(1/|h|\) 权的 A 可在任意固定阶球面范数中一致控制。因为低端每层至多 \(C\sqrt{2l+1}\)，其余二范数 \(O(n)\)，而 \(1/|h|\le C(C/(1+l))^l\)。

由上式
\[
 \|(\partial_r-R)U\|_{L^2(\partial B_r)}\le C.
\]
事实上除入射项外只需界 \(B(s h)\)。又
\[
 \begin{aligned}
 Q_Y(U)&=\Re\sum_{lm}-\frac{i p}{k h}
                           (\bar p j+\bar s\bar h)
       =4\pi\Re A(d)+O(1),\\
 W(U)&=k^{-1}\sum_{lm}|s+p j/h|^2=k\|A\|_2^2+O(1).
 \end{aligned}                                                     \tag{4}
\]
第一行来自内零迹 Green 公式，减去 \(iB\) 不改实部。交叉项的系数为 \(-4\pi Y_{lm}(d)\bar A_{lm}\bar h/h\)，用 \(\bar h/h=-1+2j/h\) 即可。全部含 j 的余项由上述带权界一致控制。两实型对转相后实虚部相加，\(u_Y\) 的贡献由外球 Cauchy 界趋零，因此 (4) 对 \(z_Y\) 也成立。

## 四　窗外误差与多重簇

记 \(H_Y\) 的本征系数为 \(c_j=\langle z_Y,\varphi_j\rangle\)，本征值为 \(\lambda_j\)。Green 公式及固定球领的迹界给
\[
      \sum_j\frac{|\lambda_j-k^2|^2}{1+\lambda_j}|c_j|^2\le C .
\]
这由 \((\partial_r-R)z_Y\) 作为边界泛函在上述形式范数的对偶中一致有界得到，不把 z 当成算子定义域元素。故窗外部分一阶范数至多 \(C/g\)，绝对值加权和
\(\sum_{\rm out}|\lambda_j-k^2||c_j|^2\le C/g\)。B 的平方根乘迹在一阶范数下有界，所以辐射范数之差至多 \(C/g\)，得 (1)，单根时以 \(\|v\|^2=Z_Y^2+O(n)\) 得 (3)。

多根时取 \(g=n^{-1/2}\)。若带内谱同在 k² 一侧，则还必有一根满足
\[
        |\lambda_j-k^2|\le C\delta_n W(\varphi_j).
\]
确实 \(W(v)\le M\sum_{\rm in}|c_j|^2W(\varphi_j)\)，M 为有界重数上界，且 (1)(2) 控制 \(Q_Y(v)\)，用同号即可。W 对任一非零本征模都正，否则球面值法导全零，由延拓矛盾。截球后仍连通，因外球有整环可供改路。若带中两侧均有根，则只给带符号结论，不能排除抵消。

这些结论用到了真实纯束和双相量级。把任一侧场替换成给定的抽象室模，或拿单壁光学等式而无真实场，均未给出 (4) 中的共同 Cauchy 数据。未排除任意精细的共振调谐。
