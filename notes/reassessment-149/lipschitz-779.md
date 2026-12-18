# 第 779 轮　无需分隔球的全频径向判据

[径向双壁](radial-777.md) · [双源微分公式](flux-650.md) · [其他全频情形](neighborhood-652.md)

## 一　只用两张真实壁的半径和斜率

保留 777 的两张严格星形图 \(a<b\)，用同一中心。记
\[
   P=1+\max(\tau_a,\tau_a^2),\quad B=1-\sigma_b,\qquad
   \tau_f=|\nabla_{S^2}\log f|,\quad \sigma_f=\tau_f/\sqrt{1+\tau_f^2}.
\]
由 \(x\ne0\) 到柱面 \(\mathbb R\times S^2\) 的坐标为 \((s,\omega)=(\log |x|,x/|x|)\)。两图在柱面上记为 \(X_a(\eta),X_b(\omega)\)。用乘积距离
\(d_c^2=(\Delta s)^2+\operatorname{dist}_{S^2}^2\)。

**若对一切 \(\eta,\omega\) 有**
\[
       \log\frac{a(\eta)P(\eta)}{b(\omega)B(\omega)}
                    \ \le\ d_c(X_a(\eta),X_b(\omega)),               \tag{1}
\]
则任意实 \(k>0\) 没有在内件外光滑至壁的出射 Helmholtz 解能在两壁上同时单位模。因此排除原题任意固定入射的一切同测。无需另知基频、曲率、对称性或间隙谱。

条件等价于存在柱面上 1-Lipschitz 实函数 \(h\) 使
\[
      h(X_a)\le\log[2/(aP)],\qquad h(X_b)\ge\log[2/(bB)].             \tag{2}
\]
必要性由三角不等式，充分性取
\(h(X)=\inf_\eta(\log[2/(aP)](\eta)+d_c(X,X_a(\eta)))\)。
777 的常数条件给 \(h=s-\log C\)。这里允许半径和角度一起变。

## 二　统一收敛只在放大的积分带上使用

置 \(\Lambda=r e^{h},\ Q=(\Lambda-1)_+\)。按 777 §四同时放大两图 \(\lambda>1\)，用
\[
        h_\lambda(s,\omega)=h(s-\log\lambda,\omega)-\log\lambda .
\]
因此 \(\Lambda_\lambda(\lambda x)=\Lambda(x)\)，且 \(h_\lambda\le h\)。以下的源仍在原始内壁上。

从内壁源 \(y\) 到放大带内任一点 \(x\) 的射线方向为 \(v\)。取最后一个原内壁接触点 \(u\)，令 \(c=n\cdot v,\ n=x/r\)（沿线取值）。由 (2) 及 \(P\ge1+\sigma_a\)，
\(\Lambda_\lambda(u)(1-c(u))\le 2\)。
严格星形排除 \(c=-1\)。\(c=1\) 时结论直接成立。非径向时，以欧氏弧长 \(\ell\) 计算
\[
    \frac{d}{d\ell}\log(r(1-c))=-1/r,\qquad
    d\ell_c=d\ell/r ,
\]
其中 \(\ell_c\) 为柱面弧长。射线在柱面上的长度严格大于两端距离，因以 \(\ell_c\) 参数化有 \(s'=c,\ s''=1-c^2>0\)，最短测地线的实坐标必仿射。故 \(h_\lambda\) 增量严格小于这段弧长，得到
\[
       \Lambda_\lambda(x)(1-c(x))<2,\qquad Q_\lambda|\zeta_y|^2<1 .
\]
闭带和源面紧致，固定放大倍数有统一余量。这也处理 (1) 取等及 \(Q=1\) 的问题。双层势按实际源分布
\(\mu(g)=\int_{\Gamma_a}(V\partial_\nu g-g\partial_\nu V)\)
及 \(\bar\mu(g)=\overline{\mu(\bar g)}\) 作双重配对。在固定紧带上，源变量各一次及场变量一次的混合求导至多给几何级数增加阶数的多项式因子。

## 三　Lipschitz 常数使相邻两项恰好配方

先省略放大下标。仍取径向标架和 \(\rho=1\)。令
\[
        \alpha=1+\partial_s h,\quad L=|\nabla_{S^2} h|.
\]
几乎处处 \(0\le\alpha\le2,\ L^2\le\alpha(2-\alpha)\)。在 \(Q>0\) 处 \(Q_r=\Lambda\alpha/r,\ |\nabla_T Q|=\Lambda L/r\)。用 [650 §二](flux-650.md) 的微分式。相对 777，多出的切向核恰为
\[
  \Re[(\zeta\bar l+\bar\eta l)Z(1-QZ)^{-2}],\qquad l=\nabla_T Q .
\]
这里 \(\eta\) 是第二个源的切向复坐标。按 \(Z\) 展开，两个符号各取一半。令 \(u_j=|L_j^\pm|\)，则每列的散度贡献至多为
\[
 \frac{\Lambda}{r}\sum_{j\ge1}jQ^{j-1}
       \big(-(2-\alpha)u_j^2+2L u_j u_{j+1}-\alpha u_{j+1}^2\big)
 \le0 .                                                               \tag{3}
\]
确实第 \(j\) 阶的对角系数除以 \(\Lambda/r\) 为
\(-(2-\alpha)j Q^{j-1}-\alpha(j-1)Q^{j-2}\)，第一阶省去后一项。切向项由 \(\zeta Z^j,\bar\eta Z^j\) 和共轭分别给相邻两阶。\(Q=0\) 的水平集上其导数几乎处处为零，沿用 777 常段。核级数在每条放大闭带上局部 Lipschitz，故可用弱散度积分，没有分片界面的额外项。

## 四　比较和严格性

用 777 (3) 的最小代价 \(M\)，其 (4) 原样成立，壁值 \(q=(f e^{h(X_f)}-1)_+\)。对内侧若 \(\Lambda_a\le1\)，用 \(M_a=\tau_a^2\)。若 \(\Lambda_a>1\)，用 \(M_a\le(2-\Lambda_a)/\Lambda_a\)，因为 (2) 给 \(\tau_a\le(2-\Lambda_a)/\Lambda_a\)，右边可作配方代价。外侧 \(\Lambda_b\ge2\)，如 777 有 \(1-M_b\ge\Lambda_b/[2(\Lambda_b-1)]\ge2/\Lambda_b\)。于是逐条同角射线
\[
 a^2(1+M_a)\le2a e^{-h(X_a)}
             \le 2b e^{-h(X_b)}\le b^2(1-M_b).                       \tag{4}
\]
中间一步只用 Lipschitz 性。在内壁半径最小点 \(M_a=0\)，若第一项取等则 \(\Lambda_a=2\)。末项取等要求 \(\Lambda_b=2\)。两端都取等时首尾即 \(a^2,b^2\)，严格分离。故总有正面积严格差，和积分不等式冲突。

## 五　没有任何球可放在两壁之间的例子

取 \(\omega_3\) 为高度，
\[
 u(\omega)=\tfrac13\sqrt{1/100+(\arcsin(0.99\omega_3))^2},\qquad
                 a=e^u,\quad b=\tfrac32 a.
\]
则 \(|\nabla u|\le1/3\)。取
\(h=(3/4)s-(7/4)u+\log(40/27)\)。
有 \( (3/4)^2+(7/12)^2<1\)，且
\[
    P\le4/3<27/20<(3/2)^{7/4}(1-1/\sqrt{10})\le (b/a)^{7/4}B .
\]
这给 (2) 的严格版本。在赤道的子午方向 \(u'=0,\ u''=0.99^2/(3\cdot0.1)>1\)，两壁均有负曲率。极点与赤道的 \(u\) 差大于 \((1.4-0.1)/3>\log(3/2)\)，因为 \(\sin(1.4)<0.99\)。记内极半径 \(A\)，外赤道半径 \(B_0\)，则 \(A>B_0\)。包住两个内极点的球心 \(z\) 和半径 \(R\) 满足 \(R^2\ge |z|^2+A^2\)，放在外件内却要求 \(R^2\le |z|^2+B_0^2\)，由赤道对径点即得。故连偏心分隔球也没有。全部严格余量允许小的非对称 \(C^1\) 扰动。该例用于区分 777 和 779 的条件，未主张相对全部历史判据的新颖性。

## 六　边界

若取 \(\eta=\omega\)，(1) 已要求 \(a^2 P\le b^2 B\)。两张接近但倾角大的径向图可在此失败。任意见不到射线出口的几何也不在证法内。用到的只是纯束的恒模，尚未用相位的完整方向。独立 AI 参与推导并分别复算射线、切项与端点。777 的 Lean 回执没有覆盖本轮可变权。

## 七　可在局部改用两个正弦

在任意选定的一部分方向，把 (1)–(2) 的 \(P,B\) **同时**换为
\[
          P=1+\sigma_a,\qquad B=1-\max(\sigma_a,\sigma_b).
\]
其余方向保持原值，逐对检查 (1)。下包络同样有效。尤其 \(\tau_a\le\tau_b\) 时只会放宽。对于位似两壁，内外分别用自身的正弦即可。

此时 (4) 的中间两项同时乘 \(D=1+\tau_a^2\)。事实上内侧 \(\Lambda_a\le1\) 时显然有 \(\Lambda_a(1+M_a)\le2D\)。若 \(q=\Lambda_a-1>0\)，则最小根满足 \(\tau_a^2=M_a(1-q-qM_a)\)，且
\[
 2D-(1+q)(1+M_a)=(1+M_a)(1-q-2qM_a)\ge0 .
\]
外侧 \(q=\Lambda_b-1\) 时
\(\Lambda_b(1-M_b)/2\ge(q+1)^2/(4q)\ge 1+\tau_a^2\)。
内半径最小点的严格性仍成立。若选择的方向集合不闭，使用原始连续的 \(M_a,M_b\) 比较 (4) 首尾即可，不需 \(P,B\) 连续。
