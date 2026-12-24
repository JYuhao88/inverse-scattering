# 第 1535 轮　完整压力空间到指定单束的正距离

[室模与两份源](glue-1535.md) · [三维估计](response-1535.md) · [变权平方](project-1534.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　一般固定异对和任意频率

给定任一真件 \(I=D_i\)，另一件 \(D_j\) 任意。用[拼接稿](glue-1535.md)的 \(G,Q_i,P_i\)，\(V_I=p-u_I\) 是本件实际散射波的负值。取 \(m\ge0\) 支于所选室区 Q（允许支撑闭包触壁），\(m\le C_0 e^{-2c|x|},\ c>0\)。Q 可取 \(Q_i\) 全部或其任意分支之并。设
\[
 \int_Q m|p-v|^2\ge A^2\quad\text{对每个 }v\in{\cal E}_i,\qquad
                    \int_Q m|V_I|^2\le B^2,\qquad A>B\ge0 .         \tag{11}
\]
则对任意符合外问题的 U，
\[
 \boxed{\displaystyle
 \inf_{v_i\in{\cal E}_i}{\cal N}_I\!\left(
    (\partial_{\nu_j}U-\partial_{\nu_j}v_i)dS_{P_i}\right)
         \ge \frac{A-B}{\sqrt{C_0}\, C_{I,c} K_I(k)}>0 .}            \tag{12}
\]
所有实、虚模的系数可以同时任意变化，不固定 Gram、根重数、幅度、绕数或窄谱间隔。按[响应稿 (1)](response-1535.md)，相同下界对
\[
   \inf_{v_i}\int_{P_i}
        \frac{|\partial_{\nu_j}U-\partial_{\nu_j}v_i|}{\sqrt{1+|x|^2}}dS,
    \qquad
   \inf_{v_i}\|(1+|x|^2)r_i\|_{(H_0^1(X_i))^*}
\]
都成立。严格嵌套时 \(P_i=\partial O\)，U 是真外件单束的物理解。这给出真外压到**完整夹层迹空间**的距离下界，也推出无权一范数、再除以 \(\sqrt{|\partial O|}\) 后的二范数下界。在互不包含情形，两侧可各自使用 (12)。只要一侧出现正下界，就无法同时满足两组弱拼接。

证明。取 \(W_i=U+v_i\) 作零延拓的和。\(Y=W_i-u_I\) 在 I 外零迹、远处出射，且 \((\Delta+k^2)Y=r_i\)。在 Q 内 \(p-v_i=V_I-Y\)，故
\[
       A\le\|\sqrt m(p-v_i)\|_2
          \le B+\sqrt{C_0}\,C_{I,c}K_I(k)\,{\cal N}_I(r_i)
\]
由[响应稿 (3)](response-1535.md)得到，立刻给 (12)。不必反演有腔共振的室内 Dirichlet 问题。

实际选取 A,B 时可令
\[
 m={\bf1}_{Q}\{(1+D)k^2 F^2+\tfrac12\Delta(F^2)\}_+,\qquad
  A^2=\left[\int_Q D(k^2F^2-(f')^2)+\tfrac12\Delta(F^2)\right]_+
\]
按[1534 (2)](project-1534.md)取 S 和 F，或者直接用下节指数版。[1534 有限带](slab-1534.md)适于在固定紧带内取值。若 Q 只选若干分支，\(v_i\) 限制到 Q 仍为 \(H^1_0(Q)\)，因为先以紧内支函数逼近再按分支限制，支撑到原开集边界保持正距。B 可用本件真实场，亦可由[1534 路径法](paths-1534.md)或球面正系数计算。固定俘获 I 的 \(K_I(k)\) 随 k 可变，仅在所述预解式条件下收缩为常数。

## 二　真件固定，允许对手任意接近和远伸

取[1534 反向锥第二节](cap-1534.md)的一侧 I，关于原点严格星形，\(a_*=\max_{\bar I}|x|,\ C_I^{\rm geom}=\int a^2(1+\tau^2)\le5\pi a_*^2\)。给定 d，允许任意对手使 \(Q_i\) 包含前方半环
\(a_*<|x|<8a_*,\ d\cdot x>0\) 达几乎处处，并在 \(|x|>9a_*\) 具有 \(d\cdot x\le-|x|/2\)。无任何形变或紧族假设。

取 \(m={\bf1}_{Q_i}\exp(d\cdot x/(9a_*)-1)\)，置 \(c=1/(36a_*)\)，\(C_0=e^{1/2}\)。在九倍球内 \(m\le1\)，球外由反向锥知 \(m\le e^{-2c|x|}\)，故满足所述全局权界。对任意室模，指数平方和直接给
\(A^2=75\pi a_*^3\) 可用。对本件实际散射场，无需假设同测即有 \(B^2=67.5\pi a_*^3\) 可用，具体计算见[1534](cap-1534.md)。于是
\[
 \boxed{\displaystyle
       \inf_{\substack{k>0,\ D_j,\ U\\v_i\in{\cal E}_i}}
            {\cal N}_I(r_i)
       \ \ge\ \frac{\sqrt{\pi a_*^3}(\sqrt{75}-\sqrt{67.5})}
                  {e^{1/4}C_{I,1/(36a_*)}\sup_{k>0}K_I(k)}
                          >0.}                                    \tag{13}
\]
U 只在给定几何的公共无界外域中选择。由 (1)，即使压力总变差用到原点的一加距离倒数来削弱远端贡献，仍有同一正缺口。对手的曲率、谱重数、相交角、到 I 的距离、远端长度均无统一性要求。该式仍要求前后区域的明确体积与位置条件。

## 三　另一个更显式的严格嵌套下界

在严格嵌套 \(I\Subset O\) 且 I 星形时，若 m 满足[1534 路径稿](paths-1534.md)的条件，记
\(B_0^2=\int_{S^2}a H(\log a,\theta)(1+\tau^2)dS_\theta\)。
若 (11) 左端和 \(A>B_0\) 已知，则还有
\[
  \inf_v\|\partial_{\nu_O}u_O-\partial_{\nu_O}v\|_{L^1(\partial O)}
   \ \ge\
 \frac{A-B_0}{B_0/(4\pi\delta)+
       \sup_{y\in\partial O}
               (\int_Q m(x)/(16\pi^2 |x-y|^2)\,dx)^{1/2}},
       \qquad \delta=\operatorname{dist}(\partial I,\partial O).    \tag{14}
\]
确实在外件外为 \(p-u_O\)、室中为 \(p-v\)、内芯为 p 的连续函数是两壁的出射单层势和，外层密度恰为 \(e=\partial_{\nu_O}u_O-\partial_{\nu_O}v\)。从中扣除 \(\Phi_k*(e\,dS)\)，所得 I 外出射场内壁模至多 \(1+\|e\|_1/(4\pi\delta)\)，故其加权体范数至多这个倍数乘 \(B_0\)，见[1534 (9)](paths-1534.md) 的内壁平方。外层势的加权体范数用 Minkowski 即得分母第二项，三维体内平方奇性可积。式 (14) 免去预解式常数，却随 \(\delta\downarrow0\) 退化。式 (13) 的证明不使用 (14)。
