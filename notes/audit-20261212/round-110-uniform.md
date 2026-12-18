# 第 110 轮　只控制内体尺度的有向超单位体积下界

[原题和室](round-109.md) · [半圈量和反模型](round-110-model.md) · [横向梯度](round-110.md) · [远球展开](round-fifty-coupling.md) · [显式模阈值](round-110-capacity.md)

## 1　结论

原题中设 \(I\Subset O\) 同测，\(U=P+s\) 为内体总场，\(P=e^{ikd\cdot x}\)，\(\Omega=O\setminus\bar I\)。若 \(I\) 可放进半径 \(L/k\) 的球，\(L\ge1\)，则对**任意**实数 \(\beta\) 有绝对常数 \(c>0\) 使
\[
 \boxed{\quad
 k^3|\Omega\cap\{\Re(e^{-i\beta}\bar P U)<0\}|
                              \ \ge\ c L^{-24/7} . \quad}              \tag{1}
\]
特别地 \(\beta=0\) 时，花括号内恰为 \(\Re(\bar P s)<-1\)。不限制外体大小、两壁间距、任何一壁的曲率或表面积、夹层重数、入射方向、壁源大小或陷获。常数未优化。第 4 节先证较弱的 12 次幂，第 6 节得到上式。由单个参考体外域中该有向集的总体积就可作逆否检验。还没有证明所有参考体都违反该必要条件。

更一般地，取[第 109 轮定义的任意有界零迹室](round-109.md)，包括非嵌套比较时的一侧差室或其并。定义
\[
  \Gamma=\{x\in\partial I:\ \exists\epsilon>0,\
                        B_\epsilon(x)\cap X_I\subset\Omega\},\qquad
  \eta=\frac{\int_\Gamma|q_I|}{\int_{\partial I}|q_I|},
       \quad q_I=\partial_{\nu_I}U .
\]
若 \(\eta>0\)，(1) 仍成立，只须把 \(L\) 换成
\(D=L+\log(1/\eta)\)。严格嵌套取整个夹层时 \(\eta=1\)。一般横交中可取 \(X_I\setminus\bar G\) 的并室，\(G\) 为公共外域的无界分支，每个 \(\partial I\) 落入另一实体内部的开片均计入 \(\Gamma\)。只要有非空开片，零 Cauchy 数据的唯一延拓保证 \(\eta>0\)。没有断言该比例一致离零。

## 2　负半圈体积小则横向梯度小

把长度乘 \(k\)，平移球心到原点（同乘常相位恢复入射），以下 \(k=1\)。记 (1) 左端为 \(m\)，
\(H=\|U\|_{L^2(\Omega)}\)，\(u=U/H\) 补零，
\(R=|u|,\ \phi=\arg(e^{-i\beta}\bar P u),\ p=\Im(\nabla u/u)\)。
记 \(E=\Omega\cap\{\cos\phi<0\}\)，零场点不计。则
\[
 W=\int_E R^2\le C m^{2/3},\quad
 T=\int R^2|p|^2\le C m^{1/2},\quad
 G_\perp=\int|\nabla_\perp u|^2\le C m^{1/6}.                        \tag{2}
\]
第一项由补零 Sobolev 与 \(\|\nabla u\|_2=1\)，第二项由[三叶稿 §2–3](round-110-model.md) 的 (2) 与 \(M\le C\sqrt e,\ e=m^{1/3}\)。只须证小 \(m\) 的第三项。

沿用[方向稿 (2)](round-110.md)。在正半圈取 \(g=\tan((1-\delta)\phi)\)，在另一半圈作线性插值，\(0<\delta<1/2\)。令 \(Y^2=\int g^2R^2,\ Z=\|\partial_d R\|_2\)。因 \(|g|\le C/\delta,\ |g'|\le C/\delta^2\)，且周期导数均值为零，[相对角流量式 (5)](round-109.md) 给
\[
     \int R^2 g' p\cdot d=\int R^2g' |p|^2 .
\]
正负半圈端点没有质量，分段光滑测试亦可通过光滑化得到。由对 \(R^2 g(\phi)\) 分部，
\[
 (1-\delta)(1+Y^2)
   \le 2 Z Y+C(T+W)/\delta^2 \le Z(1+Y^2)+C(T+W)/\delta^2 .
\]
取 \(\delta=(T+W)^{1/3}\)，用 \(G_\perp\le1-Z^2\) 即得 (2)。

## 3　出射球谐与室的范围

置
\[
 Q=\frac1{4\pi}\int_{\partial I}|q_I|,\qquad N=L+\log(2+Q).
\]
以下 \(C,c\) 表示可变绝对常数。记 \(A(\omega)\) 为 \(e^{ir}/r\) 的远场系数，\(r=|x|\)。我们用
\[
  \|A\|_2\le C N,\qquad \Omega\subset B_{CN^2},
  \qquad \sup_\omega |r s(r\omega)|
           \le C\big(r N + Q e^{-cr}\big)\quad(r\ge C_0 L).           \tag{3}
\]
与[第 50 轮 §2](round-fifty-coupling.md)不同，这里须追踪任意变化内体的常数，不能调用固定几何的高频解算子增长率。

对 \(F_r(\omega)=r e^{-ir}s(r\omega)\)，单层公式中每个 \(y\in\partial I\) 的核（略去常数）是
\[
       \frac{\exp(ir(\sqrt{1-2a z+a^2}-1))}
                         {\sqrt{1-2a z+a^2}},\qquad
            a=|y|/r,\quad z=\omega\cdot\hat y .
\]
若 \(r\ge 16 L\)，则在复圆盘 \(|z|\le2\) 内取靠近一的平方根，核绝对值至多 \(C e^{C L}\)。\(y=0\) 取常数核。远场核 \(e^{-i|y|z}\) 亦同。Taylor 截到 \(n\) 阶，误差至多 \(C e^{CL}2^{-n}\)，故两种场的球谐投影 \(\Pi_n\)（次数至多 \(n\)）都满足
\[
    \|(1-\Pi_n)F\|_\infty\le C(n+2)Q e^{C L}2^{-n},
                          \qquad F=F_r,\ A .                        \tag{4}
\]
这里用球谐加法公式 \(\|\Pi_n\|_{2\to\infty}=(n+1)/\sqrt{4\pi}\)，对 Taylor 余项再投影一次即可。取 \(n=\lceil C_1 N\rceil\) 使尾部至多一。由光学定理
\(\|A\|_2^2=4\pi\Im A(d)\le C(n+1)\|A\|_2+4\pi\)
得第一式。

出射低阶满足 \(\|\Pi_n F_r\|_2\le C\|A\|_2\) 当 \(r\ge2(n+1)\)。确实，每阶 \(l\) 的径向系数乘 \(r\) 后满足 \(w''+(1-l(l+1)/r^2)w=0\)，单位出射归一时
\(|w'|^2+(1-l(l+1)/r^2)|w|^2\) 递增到 2，故所需半径上 \(|w|\le C\)。因此在 \(r\ge C N\) 有 \(|r s|\le C N^2\)。在每个室边界点皆有 \(|s|=1\)，最大半径在边界取到，得到第二式。最后改取 \(n=\lfloor r/4\rfloor\)，当 \(r\ge C_0 L\) 且 \(C_0\) 足够大时，(4) 的右端至多 \(C Q e^{-cr}\)，低阶至多 \(C r N\)，即得 (3)。


## 4　室的大小与归一化质量二择一

把 \(|U|1_\Omega\) 补零，有正测度
\[
 (\Delta+1)(|U|1_\Omega)\ \ge\
                    1_\Gamma|q_I|\,dS .                              \tag{5}
\]
确实，在室中取 \((|U|-\epsilon)_+\) 补零。其非零部分远离室边界，Kato 给 \((\Delta+1)\) 不小于 \(-\epsilon 1_\Omega\)，令 \(\epsilon\) 趋零得到全空间正性。在 \(\Gamma\) 的每点附近只隔着一个光滑内壁，平行壁极限给右边的正源，详见[屏蔽容量稿 §2](round-110-capacity.md)。由测度的局部性即得全式，无需给室的其余边界定义法导。

取固定非负光滑截断 \(\chi(x/L)\)，在 \(B_L\) 上为一，支撑于 \(B_{2L}\)。由 (5)
\[
       4\pi\eta Q \le C L^{3/2}H .                                  \tag{6}
\]
由 (3)，任意 \(b\ge C_0L\) 均有
\[
 \int_{\Omega\setminus B_b}|U|^2\le C\big(N^8+Q^2 e^{-c b}\big).        \tag{7}
\]
实际把低角阶部分粗估成 \(O(N)\) 再乘半径 \(C N^2\) 的球体积即可。高角阶的 \(r^{-2}\) 与体积元抵消。这个估计依赖真实出射，而室内任意两相模态不能使用它。

取足够大的绝对常数 \(A_0\)。

* 若 \(\log(2+Q)\le A_0 D\)，则 \(|\Omega|\le C D^6\)。由[第 109 轮半圈投影](round-109-half.md) 得 \(m\ge cD^{-6}\)，已强于所需。
* 其余情形取 \(b=B D\)。由 (6)–(7)
\[
       \int_{\Omega\setminus B_b}|u|^2
          \le C L^3\eta^{-2}
                  \left(\frac{N^8}{Q^2}+ e^{-c B D}\right)\le1/2 .    \tag{8}
\]
这里 \(L\le D,\ \eta^{-2}\le e^{2D}\)。写 \(z=\log(2+Q)>A_0D\)，则 \(N\le2z\)，首项至多 \(C z^{11}e^{-(2-2/A_0)z}\)，可先选 \(A_0\) 再选 \(B\)，二者皆为绝对常数。

因此在第二种情况下，至少一半的归一化质量在半径 \(BD\) 的球内。对每条平行于单位向量 \(e\perp d\) 的直线用一维不等式
\(\|f\|_\infty^2\le2\|f\|_2\|f'\|_2\)，再在截面上用 Cauchy 得
\[
   \tfrac12\le \int_{B_b}|u|^2\le 4 b\|\partial_e u\|_2
                             \le 4 B D\sqrt{G_\perp}.
\]
结合 (2) 便得 \(m\ge cD^{-12}\)。

## 5　检验与依赖

* 即使暂不采用三叶稿的端点估计，仍有较弱但一致的 \(m\ge cD^{-18}\)。由[方向稿 §1](round-110.md) 的 \(T\le C W^{1/4}\) 与 \(W\le C m^{2/3}\) 只给 \(G_\perp\le C m^{1/18}\)，对应 \(D^{-36}\)。要得到 \(D^{-18}\)，直接用[三叶稿 §2](round-110-model.md) 的 \(M\le C,\ T\le C m^{1/3} M\)，无需取临界权。这把核心几何结论与最敏感的幂次优化分开。
* 薄层及三叶模型可把内体放进固定球而使 \(m\to0\)，故不能兼有上述物理出射。仅有零迹、真实解析的双壁和两相均衡均不够。若允许多束入射，\(|s|=1\) 的外壁条件和按 \(A(d)\) 取值的光学等式都须重新证明。
* (1) 限制普通体积，[方向稿 §5](round-110.md) 给避开外部双法线的归一化质量下界及更强的高频幂次，但后者固定内体、间距和包围球。两种结论的量词不同。下一问题是能否强制在一个固定波长球内达到有向阈值的统一体积，或直接由出射强制有向质量和室上界冲突。


## 6　用归一化场的一次积分提高指数

不经过横向梯度的下界，直接证明
\[
                              \|u\|_1\le C D^2 .                       \tag{9}
\]
这也给出一个不依赖临界权估计的 \(D^{-4}\) 版本。

**第一支。** 若 \(\log(2+Q)\le A_0D\)，以下将第 4 节的 \(O(N^6)\) 室体积界改进到 \(O(N^4)\)。第 3 节固定截断 \(n=\lceil C_1N\rceil\) 给出 \(\|F_r\|_2\le CN\) 于 \(r\ge C_2N\)，即真实球面面积元上 \(\|s\|_{L^2(S_r)}\le CN\)。由 (3)，在从 \(2C_2N\) 到包含全室的 \(C_3N^2\) 的环域上有
\[
                    \|s\|_2+\|\nabla s\|_2\le C N^2 .
\]
第一项由径向积分，第二项取稍宽环域的光滑截断以 \(\bar s\) 乘截断平方测方程，过渡宽度至少一。令 \(\varphi(x)=(x\cdot d)\alpha(|x|/(2C_2N))\)，光滑 \(\alpha\) 在一以下为零、在二以上为一。梯度一致有界。以 \(\varphi U\) 测室内方程取虚部给
\(\int_\Omega\nabla\varphi\cdot\Im(\bar U\nabla U)=0\)。
展开 \(U=P+s\)，纯入射电流为 \(d\)，纯散射和交叉项分别用刚得的环域上界估计。写 \(V=|\Omega|\)，有
\[
 V-CN^3\le\int_\Omega\nabla\varphi\cdot d
                  \le C N^2\sqrt V+C N^4 .
\]
所以 \(V\le C N^4\)，Cauchy 即得 (9)。

**第二支。** 若 \(\log(2+Q)>A_0D\)，对 \(b=BD\) 用 (3) 的逐点式积分，并在内球用 Cauchy，得
\[
 \|u\|_1\le C b^{3/2}+\frac C H\big(N^7+ Q (b+1)e^{-c b}\big)
       \le C D^{3/2}+
        C L^{3/2}\eta^{-1}\big(N^7/Q+(b+1)e^{-cb}\big).
\]
最后两项用第 4 节同样的指数吸收法即有绝对上界。故 (9) 成立。

**代回有向投影。** 回到[第 109 轮半圈投影 §2–4](round-109-half.md)的记号，
\(a+ib=e^{-i\beta}\bar P u,\ B_E=\int_E|\partial_d b|^2\)，
\(A_+(y)=\int a_+(y+td)\,dt\)，此处 \(b\) 表示虚部。只考虑充分小的 \(m\)。由负部估计
\(Z=\|\nabla a_+\|_2^2\ge1-Cm^{2/3}\ge1/2\)，
\(Z^2\le4\|a_+\|_2^2\)，故 \(\|a_+\|_2^2\ge1/16\)。纵向 Fourier 式取 \(s_0=8\) 即得 \(\|A_+\|_2^2\ge c\)。在横向 Fourier 式 (5) 中保留第一次的 \(L^1\) 项，得
\[
     c\le\|A_+\|_2^2
       \le \tfrac{2}{\pi}\|A_+\|_1\sqrt{m B_E}
       \le C D^2\sqrt{m B_E}.
\]
由 \(B_E\le1\) 即得 \(m\ge c D^{-4}\)。再用[三叶稿 §3](round-110-model.md)
的 \(B_E\le C m^{1/6}\)，得 \(1\le C D^4 m^{7/6}\)，即 \(m\ge cD^{-24/7}\)，完成 (1)。第二支单独得到 \(m\ge cD^{-18/7}\)。这些界不使用外壁面积、室连通性、外部双法线假设或第 31 轮射线结论。


**无内壁接触的室。** 第一支证明 \(V\le CN^4\) 时未用 \(N\le C D\)，也未用 (5)。故即使 \(\eta=0\)，仍有 \(m\ge cN^{-24/7}\)，其中 \(N=L+\log(2+Q)\)。只有去掉对 \(Q\) 的依赖时才使用壁源份额。

**核验边界。** [Lean 模块](../../InverseScattering/HalfPlaneConcentration.lean)的 criticalWeight 用 \(a=1/r,\ b=\delta/r,\ P=|p|^2,\ t=p_d\) 核验三叶稿 (3) 的近端负项，取 \(r\le1/4\) 得系数上界 \(-\delta/(8r^3)+9|p|^2/(4r^2)\)。absorb、transverse、directedVolume 分别核验吸收、正切估计与最后六次方的代数。独立 AI 反查了 §2、§3–4 和 §6。没有形式化弱分部、谱分析或物理匹配，也未经外部同行评审。

