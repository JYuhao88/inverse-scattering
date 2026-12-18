# 第 320 轮补充　完整差室谱、单束相位与两个静态问题

[逐弦投影及二倍相位](chords-320.md) · [完整 eigenspace 投影](dominant-159.md) · [早期半体积](../traveling-chamber-scattered-mass.md)

固定任意有界非空开室 \(\Omega\subset\mathbb R^3\)。以下所有量只用 \(\Omega\)、\(k>0\) 和入射方向 \(d\)，记 \(z=d\cdot x,\ P=e^{ikz},\ V=|\Omega|\)。令 \(E\) 为 \(k^2\) 的完整复 Dirichlet 本征空间（允许为零），\(\Pi\) 为 \(L^2\) 正交投影到 \(E\)。记
\[
  H-P^2\in H^1_0(\Omega),\qquad \Delta H=0,\qquad
  \mathcal H=\frac{\|\nabla H\|^2}{4k^2}.
\]
用 \(\lambda_j=\kappa_j^2\) 表示全部 Dirichlet 本征值计重，\(u_j\) 为实 \(L^2\) 标准正交基，\(\kappa_j>0\) 按非降排列。第一条加强为
\[
 2\|(1-\Pi)P\|^2
 \ \ge\ V+\mathcal H+
   \frac{\|\partial_d H\|_{-1}^2}{(1+k/\kappa_1)^2}
 \ >\ V+\mathcal H .                                                        \tag{1}
\]
负一范数是以 \(\|\nabla\cdot\|_2\) 为能量范数的对偶。新项可解一次零迹 Poisson 问题，或只用有限个内紧支试验函数作下界。无需计算共振重数，\(\kappa_1\) 可取任何正下界。第二条给出可累加的全谱恒等式
\[
 \begin{split}
 2\|(1-\Pi)P\|^2-V-\mathcal H
   &=\sum_{\substack{j,\ \varepsilon=\pm1\\
                         \varepsilon\kappa_j\ne k}}
          \frac{k^2}{2\kappa_j^2}
          \left|\int_\Omega u_j(x)e^{i(2k-\varepsilon\kappa_j)z}\,dx\right|^2 .
 \end{split}                                                               \tag{2}
\]
正频共振的整块略去，负号支在同一重根上仍保留。各有限子和都给下界。即使几何不规则，未使用无穷多个室外场的观测值，所有频率均是静态区域中算得的数。

## 1　一次方向导数的紧自伴算子

令 \(D=-\Delta_D,\ B=-i\partial_d\)，视作 \(H^1_0\to H^{-1}\) 的弱算子。复内积第一槽共轭。在 \(H^1_0\) 的 Dirichlet 内积下
\[
                             T=D^{-1}B
\]
紧自伴。分部积分给对称性，紧性由 \(H^1_0\hookrightarrow L^2\) 紧及 \(B:L^2\to H^{-1}\) 有界。紧嵌入可先补零到大球；其余输入为 Hilbert 空间中的 Riesz 表示及紧自伴谱定理。若 \(Tw=0\)，补零的方向导数恒零，故 \(w=0\)。

对任意实 \(\beta\ne0\)，
\[
        (D-2\beta B)e^{i\beta z}u
                        = e^{i\beta z}(D-\beta^2)u .                         \tag{3}
\]
对 \(H^1_0\) 函数按弱式成立，乘相位保留零迹。于是非零谱恰为 \((2\varepsilon\kappa_j)^{-1}\)，各本征子空间均由 (3) 给出。取
\[
            w_{j,\varepsilon}
               =\frac{e^{i\varepsilon\kappa_j z}u_j}{\sqrt2\,\kappa_j}.
\]
这是 \(H^1_0\) 在能量内积下的标准正交基。重根内部的归一化用 \(\int u_l\partial_d u_j=0\)（\(\kappa_l=\kappa_j\)），由 \(D(zu_j)=z Du_j-2\partial_d u_j\) 与 \(u_l\) 配对得到。注意 \(zu_j\in H^1_0\)。不同特征值间用自伴性，完备性用核为零。特别 \(\|T\|=1/(2\kappa_1)\)。

## 2　严格余量及全谱分解

对任意 \(f\in E\) 置 \(Y=P^2-H,\ R_f=Pf-Y/2\)，均有零迹。由[逐弦稿 (6)](chords-320.md) 的能量展开（也适用于非物理的 \(f\)），
\[
                   2\|f-P\|^2=V+\mathcal H+k^{-2}\|\nabla R_f\|^2 .
\]
由 (3) 及调和性，
\[
          (1-2kT)R_f=-kD^{-1} B H .
\]
右侧按内点分布看，\(\partial_d H\in L^2\)，无边界分布。取范数，利用 \(\|1-2kT\|=1+k/\kappa_1\) 并令 \(f=\Pi P\)，便得 (1) 的第一步。

若 \(\partial_d H=0\)，沿几乎每条平行于 \(d\) 的直线的各开弦，\(H\) 恒定，且两端取 \(P^2\) 值。零迹的逐弦解释见[逐弦稿 §2](chords-320.md)。于是 \(|H|=1\) 几乎处处，由 \(\Delta|H|^2=2|\nabla H|^2\) 知每个分支上 \(H\) 恒定。再沿一个垂直于 \(d\) 的方向取弦，两端共同值为该弦上的 \(P^2\)，推出 \(H=P^2\) 在室内成立。与 \(k>0\) 矛盾。这证明了不靠真实入射在室外的延拓就有的严格性。

最后 \(Pf\) 属于 \(T\) 的 \(1/(2k)\) 本征空间，而 \(Y/2\) 在该空间的能量投影恰是 \(P\Pi P\)。事实上 \(DY=4k^2P^2\)，故
\[
  (w_{j,\varepsilon},Y/2)_\nabla
       =\frac{\sqrt2\,k^2}{\kappa_j}
          \int_\Omega u_j e^{i(2k-\varepsilon\kappa_j)z}\,dx .
\]
取 \(\varepsilon=1,\kappa_j=k\) 与 \(P\Pi P\) 的系数相同。Parseval 给 (2)。

## 3　可分别使用的误差证书

若仅解少数模态，可以把 (1) 的剩余量只用于 (2) 已选项目的正交补。令 \(J\) 为若干非共振指标，\(Q_J\) 为其能量正交投影。因 \(Q_J\) 与 \(T\) 交换，得到比 (1) 右侧最后一项更细的下界
\[
       \sum_{J}\frac{k^2}{2\kappa_j^2}
          \left|\int_\Omega u_j e^{i(2k-\varepsilon\kappa_j)z}\right|^2
           +\frac{\|(1-Q_J)D^{-1}BH\|_\nabla^2}{(1+k/\kappa_1)^2} .
\]
不能把所有项和未作正交扣除的原始负一范数项直接相加。

若 \(U=P+s\) 来自一个同测对在此差室中的实际场，还需支付 \(2\|\Pi s\|^2\)，因为 \(s=\Pi s-(1-\Pi)P\)。式 (1) 及有限和改进可代入逐弦稿 (2) 的正部判据。这些下界方便在不解完整重根时使用；若精确 \(\Pi P\) 已知，(2) 只是它的正分解。它们仍未证明实际 \(s\) 无法支付全部代价。没有使用几何可变性或向任意入射的外推。以上为项目内纸笔推导，未作 Lean 或外部同行评审。
