# 第 1315 轮　同束远场的角矩强制两实相质量行列式及波数斜率

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [单壁动量及角矩](../audit-20261212/flux.md) · [816](cost-816.md) · [第三轮](../audit-20261212/round-three-pressure.md) · [173](delay-173.md) · [1312](pauli-1312.md) · [1313](spectrum-1313.md)

## 一　结论

固定不同原题同测件，无须可变形、无口袋或大场。采用 [1032](moment-1032.md) 的 \(X_i,G,Q_i\)。W 遍历 \(Q_i=X_i\setminus\bar G\) 的非空连通分量，两份位置重叠的隐藏流体分别计。下文 \(n,H,q\) 逐面用 W 的外法向、主曲率和以及该方向法导。令
\[
 V_i=(\Re U_i,\Im U_i)^t,\quad M_W=2k^2\int_W V_i V_i^t,\quad
 c_W=\frac{2k^2}{3}-\frac32\lambda_1^{\mathrm{Robin}\ 2H/3}(W)
\]
其中 Robin 型为 \(\int|\nabla f|^2+\frac23\int H f^2\)，分母为室内二范数平方。以 \(e^{ikr}/r\) 归一共同复远幅 A，球面面积 \(4\pi\)，定义
\[
 L=k^3\int_{S^2}(\omega\omega^t-dd^t)|A(\omega)|^2\,d\omega,\qquad
                 \ell=-\lambda_{\min}(L)>0 .
\]
则所有 \(c_W>0,\ M_W\succ0\)，且
\[
 \boxed{\quad
 k^3\int_{S^2}(1-(\omega\cdot d)^2)|A|^2
    \ \le\ \ell\ <\ \sum_W c_W\sqrt{\det M_W}.\quad}                    \tag{1}
\]
左端严格正，因零远场不可能抵消真壁上的入射波。每间室的 \(M_W\) 可以直接用真压力求出，
\[
        M_W=\int_{\partial W}(x\cdot n)
                  (\Re q,\Im q)^t(\Re q,\Im q)\,dS ,
\]
这是实模 Rellich 式的极化。右端每个 \(c_W\) 只用几何和 k，未对凹曲率加符号假设。

令 \(a_W^\pm\) 为单位实相投影在 W 中的最大、最小 \(L^2\) 范数，\(a_W^-\) 取最小。那么 \(\sqrt{\det M_W}=2k^2a_W^+a_W^-\)。若强相上界已知，(1) 给弱相定量下界，甚至允许各室独立选择最弱相角。没有强相上界时仅控制乘积。对一列同测对，不可能在 \(\ell\) 一致正、\(c_W\) 一致有上界、\(\sum_W(a_W^+)^2\) 有界时让 \(\sum_W(a_W^-)^2\) 趋零。这里用一次 Cauchy 不等式即可，不要求室数一致有界。

## 二　每室独立调基，角矩保持原数值

在 W 中任取 \(C\in SL(2,\mathbb R)\)，令 \((\Re Z,\Im Z)^t=C V_i\)。以 \(p=\partial_n Z\) 写
\[
      G_q=\Im(\bar q\nabla_{\partial W}q)=\Im(\bar p\nabla_{\partial W}p).
\]
这是交替二次型的变换律。由 [1313 式 (4)](spectrum-1313.md) 取幂次一，保留严格号，记 \(R=\|\sigma\cdot\nabla Z-ik Z I_2\|_{\rm op}\)，得
\[
 \int_{\partial W}|G_q|
   <\frac{2k^2}3\int_W R^2
      -\frac32\left(\int_W|\nabla R|^2+\frac23\int_{\partial W}H|p|^2\right)
   \le c_W\int_W R^2.                                                  \tag{2}
\]
这里 \(R|_{\partial W}=|p|\)，故 \(c_W>0\)。由唯一延拓 \(M_W\succ0\)。置
\[
 T_{ab}=\nabla V_{i,a}\cdot\nabla V_{i,b}+k^2 V_{i,a}V_{i,b},
           \qquad a,b=1,2 .
\]
有 \(\int_W T=M_W\)。据 [1312 局部测度式 (3)](measures-1312.md)，
\[
 R^2=\operatorname{tr}(CTC^t)+2\sqrt{\det T}.
\]
确实行列式展开为两梯度叉积模方加 k 平方乘电流模方。取
\(C=(\det M_W)^{1/4} M_W^{-1/2}\)，则
\[
 \int_W R^2=2\sqrt{\det M_W}+2\int_W\sqrt{\det T}
                        \le 4\sqrt{\det M_W}.                         \tag{3}
\]
末步用 \(CTC^t\) 的迹至少是两倍行列式平方根。在一个非零压开片上，壁处 T 秩一非零，故近壁有严格损失。即使对每个 W 选的 C 不同，(2) 的左端仍为同一原物理量。

对每件完整真壁按**实体外法向** \(\nu_i\) 写真压力 \(q_i\)。[单壁平移通量式](../audit-20261212/flux.md) 给出对任意实单位向量 e 有
\[
                   e^t L e=\int_{\partial D_i}
                        (e\cdot\nu_i)(e\cdot G_{q_i}).
\]
取最小根方向。因切向性，绝对值被积函数至多 \(|G_{q_i}|/2\)。每件给 \(2\ell\le\int_{\partial D_i}|G_{q_i}|\)。在各室整壁求和时，两件真壁恰各计一次，且改法向使压力反号但不改 \(G_q\)。故 \(4\ell\le\sum_W\int_{\partial W}|G_q|\)，与 (2)、(3) 合并即 (1)。这里必须把每件的**整壁**先作绝对值控制。若先用室外法向将有符号通量相加，就只会得到零。

## 三　把系数压低到由室的 Dirichlet 首根决定

令
\[
     \beta_W=\frac{c_W}{2}
             \left(1+\sqrt{1-(\lambda_1^D(W)/k^2)^2}\right).
\]
则 \(c_W/2<\beta_W<c_W\)，且
\[
                \boxed{\qquad \ell<\sum_W\beta_W\sqrt{\det M_W}.\qquad} \tag{4}
\]
因 W 连通、首根单重、室内有两独立实模，\(0<\lambda_1^D(W)<k^2\)。取 (3) 所选 Z 的模 \(\rho=|Z|\in H_0^1(W)\)。在非零处逐点将两列转到该点 Z 为正实方向，用的是先微分再转，不微分旋转矩阵。两份增广实向量 \((\nabla\Re Z,k\Re Z)\)、\((\nabla\Im Z,k\Im Z)\) 在这个基中的模方为
\(a=|\nabla\rho|^2+k^2\rho^2\) 与 \(h=|\nabla Z|^2-|\nabla\rho|^2\)，故 \(\det T\le a h\)。解析非零场的零集体积为零。用
\(D=\int_W|\nabla\rho|^2/\int_W\rho^2\)
及能量等式，得到
\[
 \int_W\sqrt{\det T}\le \sqrt{\int_W a\int_W h}
  =\sqrt{k^4-D^2}\int_W\rho^2
  \le\sqrt{\det M_W}\sqrt{1-(\lambda_1^D(W)/k^2)^2}.
\]
末步用了 \(k^2\int_W\rho^2=\sqrt{\det M_W}\)。把此式代回 (3) 即得 (4)。

## 四　与指定一束的频率导数相接

\(A_{X_i}(\zeta,\omega,d),A_G(\zeta,\omega,d)\) 各是相应外域的声软散射远幅，G 只取无界公共外域，固定几何。横交时后者是另一个带棱外问题。设
\[
 B_i=\partial_\zeta(A_{X_i}-A_G)|_{\zeta=k},\quad
 Y(B)=B(-d),\quad Z_*(B)=B(d)-\frac{ik}{2\pi}\int_{S^2}\bar A B .
\]
无测量斜率假设。这些导数是给定假想几何后可求解的量，题中只要求在一个频率同测。由 [173 §一](delay-173.md)、[第三轮](../audit-20261212/round-three-pressure.md) 有
\[
     Z_*(B_i)=\frac{k}{2\pi}\int_{Q_i}|U_i|^2,\qquad
        Y(B_i)=\frac{k}{2\pi}\int_{Q_i}U_i^2 .                        \tag{5}
\]
简要复算。对实际总场求波数导数，源项为 \(-2kU\)，壁迹为零。对 G 及 \(X_i\) 各自用 \(\bar U\) 或 U 作双线性 Green 配对，取后者域减前者域。G 内未微分的场相等，故体项只余 \(Q_i\)。球上导数之差是出射场，因未求导的差在整个共同外域为零。入射对出射的球面 Wronskian 为 \(-4\pi B_i(\pm d)\)，第一种测试还留 \(2ik\int\bar A B_i\)，第二种测试两出射项抵消。这正给 (5)。边界用零迹弱测试，不需对有棱的 G 作形状微分。

令 \(\beta_i\) 为该侧各室 \(\beta_W\) 的最大值，空侧略去。则
\[
  \boxed{\quad
  \frac{\ell}{2\pi k}
      <\sum_i\beta_i\sqrt{Z_*(B_i)^2-|Y(B_i)|^2}.\quad}              \tag{6}
\]
确实二阶正定矩阵的行列式平方根超可加。对 A、B 两阵，作合同变换令第一阵为单位阵，再用第二阵两个正特征值的算术几何均值即可。由 (5) 直接展开
\[
  \sqrt{\det\sum_{W\subset Q_i}M_W}
    =k^2\sqrt{\left(\int_{Q_i}|U_i|^2\right)^2-
                       \left|\int_{Q_i}U_i^2\right|^2}
    =2\pi k\sqrt{Z_*(B_i)^2-|Y(B_i)|^2}.
\]
与 (4) 合并。对严格嵌套 \(I\Subset O\)，G 即外件的外域，B 只用两件原远幅之差的波数导数（内件减外件），得到
\[
        Z_*(B)>\sqrt{|B(-d)|^2+
                           \left(\frac{\ell}{2\pi k\beta_W}\right)^2}. \tag{7}
\]
这增强了只由两实相独立所得的 \(Z_*(B)>|B(-d)|\)。在本点还可将 B 换成波数变化和入射方向一阶变化给出的和，波数速度取一。因只改变方向时场导数满足齐次方程、壁迹为零，外侧导数差仍为出射场，两项球面配对都为零。没有把不同频率的同测当作已知。

## 五　用包围球去掉辅助散射问题

对 X 若不求 \(A_G'\)，可取固定球 \(\mathcal B\) 严格包含两件，记
\(P_i=2k^2\int_{\mathcal B\cap X_i}V_i V_i^t\)。
球外场及其波数导数由 \(A,A_{X_i}'\) 确定，故这两个矩阵各自由原件的一列频率数据决定。具体地对每一实投影 u，用
\[
        -2k\int_{\mathcal B\cap X_i}u^2
          =\int_{\partial\mathcal B}
                    (u\,\partial_n\dot u-\dot u\,\partial_n u)
\]
及极化即可。点表示导数，先在球外根据远幅得到未求导的出射场，微分时保留径向相因子的导数。也可直接用这两个原件的边值问题算 \(P_i\)。

两侧未知的共同项是同一个半正定矩阵
\(P_0=2k^2\int_{\mathcal B\cap G}V V^t\)，且 \(P_i-P_0=\sum_{W\subset Q_i}M_W\)。若只用到球内的一片已知公共流体，可从两边扣掉在这片上的相同积分 \(P_*\)，也可取 \(P_*=0\)。于是
\[
                 \ell<\sum_i\beta_i\sqrt{\det(P_i-P_*)}.              \tag{8}
\]
由正定序、行列式平方根超可加及 (4) 得证。不允许扣去隐藏口袋，因为两场未必相同。

**适用边界。** 独立实模自身已会给出许多室内谱约束。新增的量是由同一束在无穷远的角分布给出的严格正下界和对弱相乘积的限制。它不单独控制 \(c_W\) 的上界。凹曲率大或两相质量大时检验可以很弱。特别是 (7) 允许有限而非零的频率斜率，并未排除孤立同测点。
