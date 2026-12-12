# 第二十一轮　单方包围球的半径界提高到 \(kR\le5/2\)

[第十二轮半径 2 的证明](round-twelve-double.md) · [第十三轮球面单窗](round-thirteen-envelope.md) · [第二十轮回流截面谱界](round-twenty-double.md) · [最远点曲率条件](../farthest-wall-curvature.md)

## 1　定理和适用范围

**证据边界。** 下述结论结合了纸笔推导与有限区间计算。[原始 Danus 文字审稿 7963715563a13206](../../experiments/danus/signed-runs/round21-radius/original/verification.json)退回了全结论。审稿指出，给定算法和分层统计不足以在禁用程序执行的审稿环境中复核每个盒的不等式。第 5.3 节补充了初始符号和远区的手算界，第 5.4 节给出逐盒输出与重放方法。[条件归约 b404ba17720b2f62](../../experiments/danus/signed-runs/round21-radius/b404ba17720b2f62.md)通过了[独立 AI 审稿 28091a8180b2650d](../../experiments/danus/signed-runs/round21-radius/verification.json)。该审稿核对的是“给定的有限算术检验全部通过，则唯一性成立”。检验本身由第 5 节的实际运行单独完成。

固定任意 \(k>0\)、实单位方向 \(d\) 和单束平面波 \(e^{ikd\cdot x}\)。\(D,D'\) 为三维非空有界连通光滑开体，各自外域连通。物理总场满足 Helmholtz 方程和零 Dirichlet 迹，散射修正出射。只要 \(D\) 落在某个半径 \(R\) 的闭球内并且
\[
                             \boxed{kR\le5/2},
\]
则两体的全观测方向复远场相等推出 \(D=D'\)。对 \(D'\) 没有位置、尺寸、对称、嵌套或谱重数限制。结论包含真实的 \(m=2,r=1\) 嵌套分支。没有要求 \(D\) 贴满球面、接近球形或有统一的曲率控制。

将坐标原点移到球心，坐标乘 \(k\)，除去入射的常相位。以下 \(k=1\)，入射为 \(e^{id\cdot x}\)，\(D\subset\overline B_a(0)\)，其中
\[
 a=\tfrac52,\qquad b=\tfrac{449}{100}.
\]
设 \(U\) 为 \(D\) 的总场，\(H(r,\omega)=r e^{-ir}U(r\omega)\)。我们证明，对所有 \(r\ge b,\ \omega\in S^2,\ \eta\ge0\)，不可能同时有
\[
 H=0,\qquad \nabla_{S^2}H=0,\qquad H_{rr}+(2i+\eta)H_r=0.       \tag{1}
\]

[第十二轮](round-twelve-double.md)分别用过值与角导数，以及二阶径向条件。本次用同一份出射系数同时满足这三项所需的最小加权范数。先扣除前两项精确消耗的部分，再把最后一项投影到其正交补。没有把每个条件都套用一次全部能量上界。第 4 节到第 6 节的有限不等式有两份独立区间计算。证明不需要[回流截面判据](round-twenty-double.md)另外满足阈值。

## 2　真实入射的平移与能量上界

采用球面概率面积测度和实正交归一球谐基。沿用[事实 ce1b469bf5017144](../../experiments/danus/signed-runs/round12-double/ce1b469bf5017144.md)及[事实 1870ae462ccc03ce](../../experiments/danus/signed-runs/round12-two/1870ae462ccc03ce.md)的规范。在 \(r>a\) 写
\[
 U=\sum_{\ell\ge0}(A_\ell j_\ell+B_\ell h_\ell),\quad
 A_\ell(\omega)=(2\ell+1)i^\ell P_\ell(d\cdot\omega),\qquad h_\ell=j_\ell+i y_\ell .
\]
其中 \(j_\ell,y_\ell\) 为球 Bessel 与球 Neumann 函数，\(P_\ell(1)=1\)。每阶的 \(A_\ell,B_\ell\) 同时表示相应系数向量，\(\|A_\ell\|^2=2\ell+1\)。

取略大于 \(a\) 的球半径 \(s<\pi\)，用正则无障碍 Helmholtz 解填充该球面上的真实总场迹。由于球的第一 Dirichlet 特征值大于一，填充使固定迹的 \(\int(|\nabla v|^2-|v|^2)\) 最小。穿过 \(D\) 补零的总场可作竞争函数。用 Green 公式、填充导数乘子 \(j_\ell'/j_\ell\) 和恒等式 \(j_\ell y_\ell'-j_\ell' y_\ell=s^{-2}\) 得到能量差除以 \(4\pi\) 为
\[
 \sum_\ell\big[i A_\ell^*B_\ell+
         (i+y_\ell(s)/j_\ell(s))\|B_\ell\|^2\big]\in[0,\infty).
\]

取 \(\alpha=5/2\)，用上式的实部减去 \(\alpha\) 倍虚部。权 \(W_\ell(s)=\alpha-y_\ell(s)/j_\ell(s)\) 在 \(a\) 附近同时为正。确实 \(j_0>0\)，且 \(s^2<10\) 时对 \(\ell\ge1\) 由交错级数有 \(0<j_\ell\le s^\ell/(2\ell+1)!!\)。在 \(a\) 处 \(y_0>0,\ \alpha j_0>y_0,\ 0>y_1>y_2/2\)。递推 \(y_{\ell+1}=(2\ell+1)y_\ell/s-y_{\ell-1}\) 先用 \(5/s-1/2>1\)，再用 \(7/s-1>1\) 保持全部正阶负号。此处和第 6 节的固定点符号均由有理计算核对。

左边非负项先截断，再令 \(s\downarrow a\)，得到
\[
 \sum_\ell W_\ell\|B_\ell\|^2\le
       \Re\sum_\ell(-\alpha+i) A_\ell^* B_\ell,\qquad W_\ell=W_\ell(a).
\]
右边由固定外球面上出射迹光滑及 \(|r h_\ell|\ge1\) 绝对收敛。此步骤容许障碍物恰好贴到给定球。现在定义
\[
 c_\ell=\frac{2\ell+1}{W_\ell},\qquad
 Z_\ell=B_\ell-\frac{(-\alpha-i)A_\ell}{2W_\ell},\qquad
 E=\frac{1+\alpha^2}{4}\sum_\ell c_\ell .
\]
配方给出
\[
                 \sum_\ell W_\ell\|Z_\ell\|^2\le E.                  \tag{2}
\]
平移中心本身的加权范数平方也是 \(E\)，因而 \(\sum W_\ell\|B_\ell\|^2\le4E\)。

## 3　同时满足三项条件的代价

写
\[
 z=d\cdot\omega,\quad w=1-z^2,\quad e=\exp(ir(z-1)),\quad
 L_\ell=\ell(\ell+1),\quad f=(-1+i\alpha)/2,
\]
\[
 T_\ell=i^{\ell+1}r e^{-ir}h_\ell,\qquad D_\ell=r^2 T_\ell' .
\]
沿球面上 \(d\) 的单位切投影求导，在 \(z=\pm1\) 时任选单位切向。取 (1) 的第三式乘 \(r^2\)。径向方程给 \(T_\ell''+2iT_\ell'=L_\ell T_\ell/r^2\)。将入射和平移中心相加，值、上述切导、\(r^2(H_{rr}+2iH_r)\) 以及 \(r^2 H_r\) 的剩余项分别是 \(V,\sqrt w\,N,X_0,Y_0\)，其中
\[
 \begin{aligned}
 V&=r e+f\sum c_\ell T_\ell P_\ell(z),\\
 N&=i r^2 e+f\sum c_\ell T_\ell P_\ell'(z),\\
 X_0&=r^2(rw+2iz)e+f\sum L_\ell c_\ell T_\ell P_\ell(z),\\
 Y_0&=r^2(1+ir(z-1))e+f\sum c_\ell D_\ell P_\ell(z).
 \end{aligned}                                                       \tag{3}
\]
相位的号由 \((-i)^{\ell+1} i^\ell=-i\) 决定。

写
\[
 \begin{aligned}
 S&=\sum c_\ell|T_\ell|^2,\qquad
 U_j=\sum L_\ell^j c_\ell |T_\ell|^2\quad(j=1,2),\\
 M&=\sum c_\ell D_\ell\overline{T_\ell},\qquad
 H_1=\sum L_\ell c_\ell\Re(D_\ell\overline{T_\ell}),\qquad
 P=\sum c_\ell|D_\ell|^2,\\
 \rho&=U_1/S,\qquad \tau=M/S,\qquad
 A=U_2-\rho U_1,\quad B=H_1-\rho\Re M,\quad C=P-|M|^2/S.
 \end{aligned}
\]

在第 \(\ell\) 阶，值泛函和单位切导泛函正交，范数平方分别为 \(2\ell+1\) 和 \((2\ell+1)L_\ell/2\)，由球谐加法公式对两个变量求导即可。因此在 (2) 的加权范数下，值行与切向行正交，对偶范数平方分别为 \(S,U_1/2\)。第三、四行已经垂直于切向行，分别减去 \(\rho,\tau\) 倍值行，即得它们在公共正交补内的投影，范数平方变成 \(A,C\)，实交叉项变成 \(B\)。

若 (1) 成立，为抵消前两式所需的最小范数平方必须先扣除。在余下的正交补上用 Cauchy–Schwarz 不等式，令 \(X=X_0-\rho V,\ Y=Y_0-\tau V\)，得
\[
 \begin{split}
 R_*&=E-|V|^2/S-2w|N|^2/U_1\ge0,\\
 |X+\eta Y|^2&\le R_*(A+2B\eta+C\eta^2).
 \end{split}                                                       \tag{4}
\]
整个证明不需要假设径向法导非零。定义
\[
 p_0=|X|^2-R_*A,\qquad p_1=\Re(X\bar Y)-R_* B,\qquad p_2=|Y|^2-R_* C .
\]
下列条件中有一条成立就能排除 (4)。
\[
 \begin{gathered}
 E-|V|^2/S<0,\qquad\text{或}\qquad R_*<0,\\
 \text{或}\qquad p_0>0,\quad p_2>0,\quad
       \big(p_1\ge0\ \text{或}\ p_0p_2>p_1^2\big).
 \end{gathered}                                                     \tag{5}
\]
后者保证 \(p_0+2p_1\eta+p_2\eta^2>0\) 对每个实 \(\eta\ge0\) 成立。

## 4　仅需查一个紧矩形，余项有统一显式界

令 \(t=1/r,\ s=t^2\)，记
\[
 a_{\ell j}=\binom{2j}{j}\frac{(\ell+j)!}{4^j(\ell-j)!}.
\]
由[第十二轮正系数公式](round-twelve-double.md)、
\(\operatorname{Im}((rh_\ell)'\overline{rh_\ell})=1\) 及径向方程，
\[
 \begin{aligned}
 |T_\ell|^2&=\sum_{j=0}^{\ell} a_{\ell j}s^j,&
 |D_\ell|^2&=\sum_{j=1}^{\ell}\frac{L_\ell j}{j+1}a_{\ell j}s^{j-1},\\
 \Re(D_\ell\overline{T_\ell})&=-t\sum_{j=1}^{\ell} j a_{\ell j}s^{j-1},&
 \Im(D_\ell\overline{T_\ell})&=-\sum_{j=1}^{\ell}a_{\ell j}s^{j-1}.
 \end{aligned}                                                       \tag{6}
\]
由此 \(S(r)\) 随 \(r\) 不增。若 \(H=0\)，则未平移的出射项必须抵消模长 \(r\) 的入射。由第 2 节及值行的对偶范数界，
\[
                r^2\le4E S(r)\le4E S(b)<144 .
\]
最后一项由下述整数区间计算得上界 \(137.080192\)。只需在 \([4.49,12]\times[-1,1]\) 验证 (5)。

取 \(d_\ell=(2\ell-1)!!\)，\(K_\ell\) 为 \(T_\ell\) 在 \(b\) 的绝对项和。由有限展开
\[
 T_\ell=\sum_{j=0}^\ell\frac{(\ell+j)!}{2^j j!(\ell-j)!}(i t)^j
\]
得
\[
 |T_\ell|\le K_\ell,\qquad
 |D_\ell|\le b\ell K_\ell,\qquad
 1\le K_\ell\le e^b d_\ell b^{-\ell}.
\]
最后一式从最高项向前，相邻项之比至多 \(b/(\ell-j+1)\)。(6) 的最高项给出 \(|a h_\ell(a)|\ge d_\ell a^{-\ell}\)。故对 \(\ell\ge16\)，
\[
 \frac{j_\ell(a)}{|h_\ell(a)|}
 \le \frac{a^{2\ell+1}}{d_\ell(2\ell+1)!!}<\tfrac12,\qquad
 c_\ell\le 2 a^{2\ell+1}/d_\ell^2 .
\]
整数程序自动检验了 48 阶的正则解上界，中心和从 16 阶截断还需要更早的起点。直接取 \(31!!\) 和 \(33!!\) 中从 15 起的因子，得 \(31!!\,33!!\ge15^{19}>3^{38}>2(5/2)^{33}\)，即得 16 阶的第一式，之后比值递减。第二式用 \(-y_\ell\ge |h_\ell|/2\)。由 \(|P_\ell|\le1\) 和递推 \(P_{\ell+1}'-P_{\ell-1}'=(2\ell+1)P_\ell\) 的正系数展开，在 \([-1,1]\) 有
\[
 |P_\ell'|\le m_\ell,\qquad
 |P_\ell''|\le m_\ell(m_\ell-1)/2,\qquad m_\ell=L_\ell/2 .
\]

* \(S,U_1,U_2,M,H_1,P,\sum c_\ell\) 从 48 阶起的每一条尾和，模均小于 \(10^{-9}\)。用 \(c_\ell K_\ell^2 L_\ell^2\) 同时控制，各自不超过
  \[
     \sum_{\ell\ge48}2a\cdot8200(a/b)^{2\ell} L_\ell^2.
  \]
  相邻比值至多 \((a/b)^2(50/48)^2\)。
* (3) 乘 \(f\) 之前四个中心和，从 16 阶起每个尾和的模均小于 \(10^{-9}\)。用 \(c_\ell K_\ell L_\ell\) 控制，共同上界为
  \[
     \sum_{\ell\ge16}2a\cdot90(a^2/b)^\ell L_\ell/d_\ell .
  \]
  相邻比值至多 \((a^2/b)18/(16\cdot33)\)。

以上用到 \(e^b<90\)，可取 Taylor 到 30 次再加第 31 项的两倍。尾界同时给出 (3) 和各对偶泛函的收敛。不涉及把物理解在包围球内强行按球谐展开延续。

## 5　有限区间证书

两份程序独立核查 (5)，共用球面物理推导与解析尾界。它们对闭矩形递归二分两坐标。遇到区间下界不足就继续划分，只有已证明 (5) 中一个严格排除条件时才接受整盒。原始试跑中的浮点极值没有进入证书。

### 5.1　整数版本

[独立整数区间源码](../../experiments/round21_radius_integer.py)只用 Python 标准库。端点统一取为 \(2^{-512}\) 的整数倍，上下界向外舍入。每次区间乘法取四端点乘积的最小与最大值，实数平方遇到跨零区间时下界取零。正倒数互换两端后外舍入，正整数除法直接对整数端点取下整与上整。复数按实虚区间计算。

1. 在 \(a\) 处取 \(\sin,\cos\) 至 150 阶 Taylor 的有理多项式，各加减 \(a^{151}/151!\)。对四个角用有理数递推
   \[
   j_0=\sin a/a,\quad j_1=(j_0-\cos a)/a,\quad
   y_0=-\cos a/a,\quad y_1=(y_0-\sin a)/a,\quad
   u_{\ell+1}=(2\ell+1)u_\ell/a-u_{\ell-1}.
   \]
   对每一项 \(c_\ell=(2\ell+1)j_\ell/(\alpha j_\ell-y_\ell)\) 取四角最小至最大，再向外舍入。分子分母仿射且已验证分母严格正，所以四角足够。
2. 用 (6) 对 \(S,U_1,U_2,-\Re M/t,-\Im M,-H_1/t,P\) 预先合并成七个 \(s\) 多项式，取 0 至 47 阶球谐，Horner 法求值。恢复 \(t\) 因子与正负号后各实坐标加 \([-10^{-9},10^{-9}]\)。\(E\) 对 \(\sum c_\ell\) 加同一余量后乘 \(29/16\)。
3. 求 \(e^{ix}\) 时，设 \(m\) 为区间中点向下舍入，\(\delta\) 为上端点减去 \(m\)。对 \(e^{im/32}\) 用 29 阶 Taylor 及每个实坐标 \(\pm1/30!\) 余量，这里 \(|x|\le24\)。复数乘法连续自乘五次，再给实虚部各加 \(\pm\delta\)。该操作也检验 \(\sin b-b\cos b>0\)。
4. 中心和只计算 0 至 15 阶。以 \(T_0=1,T_1=1+i t,D_0=0,D_1=-i\) 起步，
   \[
    T_{\ell+1}=T_{\ell-1}+i(2\ell+1)t T_\ell,\quad
    D_{\ell+1}=D_{\ell-1}+i(2\ell+1)(t D_\ell-T_\ell).
   \]
   对 Legendre 多项式按 \(z\) 的舍入中点求值和导数。由第 4 节导数界分别加 \(\pm m_\ell\delta,\ \pm m_\ell(m_\ell-1)\delta/2\) 以覆盖整个角度区间。每个中心和的实虚部加 \(\pm10^{-9}\) 后再乘 \(f\)。
5. 按 (3) 至 (5) 顺序计算。每个父盒的两条原始有理边同时等分，作为四个闭子盒。以下四列依次由值、切导、\(p_1\ge0\) 和行列式阻断。后两列都先要求 \(p_0,p_2>0\)。

| 深度 | 值 | 切导 | \(p_1\ge0\) | \(p_0p_2>p_1^2\) |
|---|---:|---:|---:|---:|
| 4 | 0 | 51 | 0 | 0 |
| 5 | 39 | 638 | 0 | 0 |
| 6 | 93 | 303 | 24 | 0 |
| 7 | 50 | 242 | 65 | 93 |
| 8 | 0 | 104 | 0 | 330 |
| 9 | 0 | 0 | 386 | 328 |
| 10 | 0 | 0 | 252 | 0 |
| 11 | 0 | 0 | 240 | 0 |

共 3,238 个终止盒。各行计数之和乘 \(4^{-\text{深度}}\) 再相加为一。程序也检验这一等式。覆盖依据是每个未决父盒都递归检验全部四个子盒。

### 5.2　Arb 版本与复跑

[Arb 区间源码](../../experiments/round21_radius.py)用 640 位精度，直接从 \(T_\ell,D_\ell\) 的复区间乘积组装 Gram 各项，不使用 (6) 的合并多项式进行这一步。中心和计算到 47 阶，尾界也通过 \(c_\ell K_\ell^2 L_\ell^2\) 控制。全矩形共 6,007 个终止盒。第一次尝试在根盒上就要求粗区间证明 \(S,U_1>0\)，因区间太宽中止，运行号为 `20261212T152936Z-b794d443`。修正为无法证明时照常细分，后续通过。

两份脚本的首次成功快照如下。两次均已对照远端实际源文件与本地 SHA-256，退出码为零。

| 程序 | DevCloud 运行号 | SHA-256 |
|---|---|---|
| Arb | `20261212T153007Z-2b646812` | `be0471be3daa49acead8e33f21cf2ce28953371537573b69ca4d2857b0cd5ec0` |
| 整数 | `20261212T153215Z-84db2238` | `5959b42ea9555272f4ab94dbcdbdae5420f2e6f6d4c23bd32bc9666740b2a6a9` |

在仓库根目录按项目方式复跑。

```sh
python3 experiments/run_remote.py python experiments/round21_radius_integer.py
python3 experiments/run_remote.py python experiments/round21_radius.py
```

### 5.3　初始符号与远区的短有理复核

以下较宽的不等式给出独立的手算复核。对 \(x=a,b\) 取 40 阶 Taylor 多项式并加减 \(x^{41}/41!\)，即可得

| \(x\) | \(\sin x\) 所在开区间 | \(\cos x\) 所在开区间 |
|---|---|---|
| \(a\) | \((0.59847214410395,0.59847214410397)\) | \((-0.80114361554694,-0.80114361554692)\) |
| \(b\) | \((-0.97538,-0.97537)\) | \((-0.22057,-0.22055)\) |

所以 \(y_0(a)>0.32,\ -y_1(a)>0.11,\ y_1(a)-y_2(a)/2>0.11,\ \alpha j_0(a)-y_0(a)>0.27\)，且 \(\sin b-b\cos b>0.014\)。代入第 5.1 节的四角递推至六阶及 (6) 的第一个有限多项式，得下列有理上界。

| \(\ell\) | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| \(c_\ell\) | .862 | 1.085 | 1.178 | .689 | .151 | .0145 | .00084 |
| \(c_\ell\lvert T_\ell(b)\rvert^2\) | .862 | 1.138 | 1.380 | .989 | .314 | .060 | .0113 |

写 \(M_\ell=-y_\ell(a)/j_\ell(a)\)。由第六阶第一行 \(M_6>15000\)。对 \(\ell\ge6\)，由交错级数保留首项及头两项、球 Neumann 函数相邻模值递增，得到
\[
 \frac{j_{\ell+1}}{j_\ell}\le\frac a{2\ell+3-a^2/2},
 \qquad
 \frac{y_{\ell+1}}{y_\ell}\ge\frac{2\ell+1-a}{a}.
\]
特别地 \(M_\ell\) 继续递增。故第一行相邻比至多
\[
 R_\ell=\frac{2\ell+3}{2\ell+1}
 \frac{1.001\,a^2}{(2\ell+1-a)(2\ell+3-a^2/2)} .
\]
\(T_\ell\) 的递推与 (6) 中 \(|T_\ell|\) 随阶数递增的性质给第二行相邻比上界 \(R_\ell(1+(2\ell+1)/b)^2\)。两者均随阶减小，后者可把平方因子各分一个给两个线性分母看出。在六阶分别小于 \(0.06,0.89\)，所以按几何尾项求和有 \(\sum c_\ell<4,\ S(b)<4.85\)，得到 \(4E S(b)<140.65<144\)。这也单独解释了为什么证书只需覆盖到 12。

### 5.4　逐盒账表与重放

[逐盒有理证书程序](../../experiments/round21_radius_ledger.py)基于整数版，记录总的远区界和每一个接受的闭盒。给定深度 \(h\) 和格点编号 \(i,j\)，有理坐标按下式还原
\[
 r\in \frac{449}{100}+\frac{751}{100}\frac{[i,i+1]}{2^h},
 \qquad z\in-1+\frac{2[j,j+1]}{2^h}.
\]
每个界的实际值为相应有符号整数除以 \(2^{\rm bits}\)。列名后缀 `_lo` 和 `_hi` 分别代表向下或向上包围，允许端点恰好可表示。除 \(S,U_1\) 的下界和 \(E\) 的上界外，表中记录前两条排除所用的正余量下界及 \(p_0,p_1,p_2,p_0p_2-p_1^2\) 的下界。每行只要求对应排除条件成立。用 `--output FILE` 生成表，`--verify FILE` 从根盒重新构造整棵划分树并逐项对照。它与独立 Arb 检查使用不同的分盒。

[三份脚本同快照运行记录 20261212T153933Z-0723c6c5](../../experiments/devcloud/20261212T153933Z-0723c6c5/run.log)同时复核了 Arb 的 6,007 盒、整数的 3,238 盒、[逐盒 CSV](../../experiments/devcloud/20261212T153933Z-0723c6c5/radius.csv) 的生成和逐项重放。CSV 的 SHA-256 为 `bff7ef7c009c4bd67f62d7c86de67b61a52b5c34ebff92234f9103c9bf96ea96`，对应的[源码摘要](../../experiments/devcloud/20261212T153933Z-0723c6c5/source-sha256)与上表一致，逐盒程序为 `7f3d9b03b0bb73a484ec6af99d31ed8aa05a89fa558e61fda5d121d342e9f82b`。生成和重放共用整数区间模块，独立数值复核由另一个 Arb 实现完成。

## 6　回到真实最远点和任意比较体

若 \(D'\) 的最远半径 \(r\ge b\)，取最大点 \(r\omega\)。向外射线在无界公共外域内。由 Rellich 引理和唯一延拓两总场在其中一致，沿射线取外侧极限，值与二阶以内各导数相等。比较体零迹且法向为 \(\omega\)，所以 \(H=0,\nabla_{S^2}H=0\)。

令外法向主曲率之和为 \(h\)，球面取正。由最大点处
\(\Delta_{\partial D'}|x|^2=4-2rh\le0\)，知 \(\eta=h-2/r\ge0\)。零 Dirichlet 迹的壁面 Laplacian 与 Helmholtz 方程给出 \(U_{rr}+hU_r=0\)。代入 \(U=e^{ir}H/r\) 即得到 (1) 的第三式，与第 5 节矛盾。因此两体都在 \(B_b\) 内。

在 \(b\in(\pi,3\pi/2)\) 处已有 \(\sin b-b\cos b>0\)，故 \(b\) 小于 \(j_1\) 的首个正根。更高角阶的径向 Rayleigh 商含更大的离心项，零阶第二个根为 \(2\pi\)。所以 \(B_b\) 的第二 Dirichlet 特征值严格大于一。

若两体不同，由光滑性可排序为其中一个有开集突出到另一个的闭包之外。记后者外域为 \(X\)，公共外域的无界分量为 \(G\)。取 \(X\setminus\bar G\) 含突出开片的一个连通分量。它有界且在 \(B_b\) 内，整个边界上相应物理总场连续为零。其在原壁上的零迹已知，在 \(X\cap\partial G\) 则由另一壁的零迹及公共场相等给出。实虚两相均在该分量的 \(H_0^1\) 中，对实相 \(v\) 用 \(\operatorname{sign}(v)(|v|-\epsilon)_+\) 截断即可，无需差域本身光滑。两相若线性相关将延拓至无穷远并违反单束行波条件。将两者延零到球内构成二维试验空间，Rayleigh 商恒为一，矛盾。

因此单方半径限制得到加强。证明没有越过任意 \(kR\) 的物理匹配障碍，也没有把球外两阶条件当作充分可实现条件。两份区间程序只核查所列有限不等式，未形式化连续 PDE 推导或整体结论。

## 7　Lean 验证的范围

[WallJetBudget.lean](../../InverseScattering/WallJetBudget.lean) 已经通过[定向构建 20261212T153729Z-e3b89171](../../experiments/devcloud/20261212T153729Z-e3b89171/run.log)。[三项公理审计](../../experiments/devcloud/20261212T153729Z-e3b89171/lean-target-axioms.log)均只列出 `propext`、`Classical.choice` 和 `Quot.sound`。

* `wall_jet_budget` 证明一般复内积空间中两个已归一的正交评价与第三个未归一正交评价的联合范数界，允许第三行恰好为零。它对应第 3 节完成投影后的 (4)。
* `wall_jet_positive` 证明 (5) 后两种情形对整个非负曲率半轴给出严格正的二次式。
* `wall_jet_exclusion` 证明剩余量非负且满足 (4) 与相应标量排除条件相矛盾。值项已超过上界时还需先用切向代价非负得到 \(R_*<0\)。

Lean 的输入包含正交性、球面评价已经实现为内积行及标量上下界。球谐展开与所需正交性的对应、能量比较、物理最远点与差域论证、区间运算和具体分盒仍由上述数学推导与独立程序承担。这里没有把条件归约、执行回执或局部 Lean 定理表述成一般唯一性的内核证明。
