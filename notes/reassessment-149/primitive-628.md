# 第 628 轮　解析芽上的指数积分与指数的联合超越次数

[627 混合源](mixed-627.md) · [任意方向的应用](directions-628.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 1　要用的形式

取 \(m\) 个复变量的亚纯芽域 \(\mathscr M\)，坐标导子全体为 \(\Delta\)，共同常域为 \(\mathbb C\)。以下指数和原函数均须在所取芽存在，必要时先移动到一般正则点。固定 \(\kappa=ik\ne0\)。取有限相位表 \(P\)，其中模常数的有理线性秩为 \(r\)，选代表基 \(p_1,\ldots,p_r\)。记 \(X_v=\exp(\kappa v)\)。再取 \(P\) 中 \(n\) 个**两两不相同的非常值**芽 \(v\)，各选一个
\[
                  Y_v=F(v),\qquad F'(z)=e^{\kappa z}/z .
\]
自变量相差非零常数时仍各计一次。完全同一个自变量的不同原函数支只计一次。设域 \(L\subset\mathscr M\) 含 \(\mathbb C\)、上述相位、指数和原函数，且 \(x_j\in L\) 的坐标导数矩阵秩为 \(s\)（导数不要求属于 \(L\)），则
\[
                  \operatorname{trdeg}_{\mathbb C}L\ge r+n+s .        \tag{1}
\]
不要求 \(L\) 对 \(\Delta\) 封闭。在三维实解析面片复化后，三坐标给 \(s=2\)，而坐标生成域的超越次数至多三。多出的一个自由度不够同时抵消两条独立原函数行。

指数部分的背景为 [Ax 微分指数定理](https://annals.math.princeton.edu/1971/93-2/p03) 和 [Marker 讲义 §1 及引理 2.1](https://homepages.math.uic.edu/~marker/msri/ax.pdf)。下文直接给出所需的原函数附加项，不把 (1) 归于上述文献，也不作优先权判断。

## 2　不变微分形式

用抽象 Kähler 微分 \(\mathrm d\) 于 \(\mathscr M/\mathbb C\)，而不是只取解析坐标微分。置
\[
 \omega_v=\mathrm d X_v/X_v-\kappa\,\mathrm d v,\qquad
 \tau_v=\mathrm dY_v-X_v\,\mathrm d v/v-Y_v\omega_v .
\]
两种形式对每个实际坐标导子 \(D\) 的收缩都为零，且
\[
      \mathrm d\omega_v=0,\qquad
      \mathrm d\tau_v=\omega_v\wedge\tau_v.                           \tag{2}
\]
确实 \(\mathrm d X_v=X_v(\omega_v+\kappa\,\mathrm dv)\)，代入后两项正好合并。由 Cartan 公式，两种形式的 Lie 导数 \(\mathcal L_D\) 均为零。这里也可直接用 \(\mathcal L_D(a\,\mathrm db)=D(a)\,\mathrm db+a\,\mathrm d(D b)\)，按 Leibniz 法则展开。

因此这些形式在 \(\mathscr M\) 上的关系都由常系数关系生成。取极大独立子族，将其余形式按该族展开，分别作每个 \(\mathcal L_D\)，即知各展开系数均为常数。有限生成子域的微分扩到 \(\mathscr M\) 不丢独立性，由特征零下延拓超越基即知。

\(\omega_{p_j}\) 线性独立。否则取常系数关系 \(\sum c_j\,\mathrm d\log X_{p_j}=\mathrm d(\kappa\sum c_j p_j)\)。把 \(c_j\) 用它们的一组有理基展开，清分母后得到有理独立常数乘整数幂积的对数微分和为恰当微分。Marker 引理 2.1 给每个幂积为常数。对实际坐标求导，所涉相位的对应整组合也是常数，违反基的选法。也可在有限生成子域的正规射影模型上沿素除子取留数，整数赋值矩阵的有理核为零，故复核也为零。任意 \(\omega_v\) 按 \(v\) 模常数的有理坐标展开，因指数在清分母后满足相应幂积关系。

## 3　把原函数逐个计入

记 \(\Omega=\Omega^1_{\mathscr M/\mathbb C}\)，\(W=\sum_j\mathscr M\omega_{p_j}\)。如果 \(\tau_v\) 在 \(\Omega/W\) 有关系，按上一节可取非零常数组 \(c\) 使
\[
             \sum_v c_v\tau_v=\sum_j b_j\omega_{p_j},\quad b_j\in\mathbb C .
\]
对此式作外微分，写 \(\omega_v=\sum_j a_{jv}\omega_{p_j}\)，再把所得二形式投到
\((W\wedge\Omega)/\bigwedge^2 W\simeq W\otimes_{\mathscr M}(\Omega/W)\)。
由 (2) 和基的独立性，\(\sum_v a_{jv}c_v[\tau_v]=0\) 对每个 \(j\) 成立。新关系抬回 \(W\) 时展开系数仍为常数，由 Lie 不变性即得。因此常系数关系空间在这些对角操作下都不变。对有限个不同坐标组 \((a_{jv})_j\) 插值，能投到任一个指定组。例如对每个其他组取一个能区别它的坐标，做一次线性归一化，乘起来即可。

故存在仅涉及 \(v_i=v+\alpha_i\) 的非零关系，\(\alpha_i\) 是两两相异常数。再微分一次，得 \(\omega_v\wedge\sum_j b_j\omega_{p_j}=0\)。因 \(\omega_v\ne0\) 且展开为常系数，右端原来的一形式必为 \(B\omega_v\)，\(B\in\mathbb C\)。令
\[
 H=\frac{\sum_i c_iY_{v_i}+B}{X_v},\qquad
 \mathrm dH=
 \left(\sum_i\frac{c_i e^{\kappa\alpha_i}}{v+\alpha_i}-\kappa H\right)\mathrm dv .
\]
后一等式是直接求抽象微分。相对于 \(\mathbb C(v)\) 有 \(\mathrm dH=0\)，故 \(H\) 代数于该域，否则可把它收入相对超越基。在有限扩张 \(\mathbb C(v,H)\) 内对上式取归一化迹，因特征零下 \(\partial_v\) 唯一延拓，与各嵌入相容，得到 \(h\in\mathbb C(v)\) 满足
\[
                 h'+\kappa h=\sum_i c_i e^{\kappa\alpha_i}/(v+\alpha_i).
\]
左边任一有限极点至少二阶，右边非零项各给一个不同的单极点。矛盾。

现已得 \(r+n\) 个独立形式，均对全部坐标导子收缩为零。再取 \(s\) 个给出非零导数子式的 \(\mathrm dx_j\)，就得到 \(r+n+s\) 个独立形式，全部来自 \(L\)，证毕。

## 4　二维壁片的计数

在光滑实解析面片的局部复化上取三坐标 \(x\)。设 \(K\) 是 \(\mathbb C(x)\) 加有限个代数芽所得，所有相位均在其中。则 \(b=\operatorname{trdeg}_{\mathbb C}K\in\{2,3\}\)，且 \(s=2\)。取相位模常数所生成的**整数群的基**，这个群有限生成无挠，基代表可取相位的整组合。用基指数的形式变量 \(T_j\) 及各原函数变量 \(Y_v\) 建环
\[
       K[T_1^{\pm1},\ldots,T_r^{\pm1},Y_{v_1},\ldots,Y_{v_n}].
\]
实际取值时所有相位指数是常数乘 Laurent 单项式。按 (1)，取值核为高度至多 \(b-2\) 的素理想，用域上多项式环的超越次数公式后局部化即可。因此 \(b=2\) 时核为零，\(b=3\) 时至多容许一个不可约公共因子。完全相同的原函数参数须先统一分支，保留换支所加的常数。

本轮为纸笔证明。独立 AI 复核已检查不变性、对角投影、组内归一化迹与位移极点，尚无 Lean 或外部同行核验。

