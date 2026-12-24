# 第 1151 轮　保留同值抵消的两组压力严格包含，主入射也有显式正余量

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1141 两端的真实压力](transfer-1141.md) · [1145 方向凸集](tensor-1145.md) · [1140 相位周期](angle-1140.md) · [1150 实现检验](prescribe-1150.md)

## 一　固定 N、X 的统一结论

取 1141 的全部差室 \(Q_i\) 作不交并，沿用其记号。令 \(w_i=h_i\) 或同时令 \(w_i=1-h_i\)，也可全取一。分别读 A 端、E 端或两端的和。以下省略下标，空室略去。固定 \(\omega\in S^2\)，
\[
   f=e^{-ik\omega\cdot x}u,\quad R=|u|,\quad M=\sup R,\quad
   B=-\Delta f=2kJ\partial_\omega f,\quad Jz=iz .
\]
令 \(p\) 为向室内的法导数（未调制），\(v=e^{-ik\omega\cdot x}p/|p|\)。
定义
\[
   \mu=v_*(w|p|\,dS),\qquad m=f_*(w B\,dx),\qquad
   \nu=(dm/d|m|)_*|m|.
\]
先把同一复值处的**全部**空间原像向量按权相加，最后才取总变差。允许不同室间相消。由调和权和 1141 第 (4) 式，
\[
        b=\int v\,d\mu=\int v\,d\nu=\int dm
               =\begin{cases}
                 -4\pi a(\omega)& w=h,\\
                 +4\pi a(\omega)& w=1-h,\\
                 0 & w=1 .
                 \end{cases}                                        \tag{1}
\]
这是向量等式，复数与实二列按同一定向识别。特别地，在 \(\omega=d\) 体源 B 的入射项严格消去。各组至少有一室 \(w>0\)，因前向光学定理和 (1)。

给任意非空紧凸集 K，写 \(H(z)=\max_{y\in K}y\cdot z\)。对每种固定权有只依赖真实场和室的显式 \(c_w>0\)，同时对**全部** \(\omega,K\) 有
\[
 \boxed{\displaystyle
          \int H\,d\nu-\int H\,d\mu\ \ge\ c_w\,\operatorname{diam}K .} \tag{2}
\]
此处积分都在单位圆。它既没有舍弃同值间的抵消，也没有剔除临界角、轴向或异常方向。由 (1)，\(\mu,\nu\) 可同时加上质量 \(|b|\)、方向 \(-b/|b|\) 的一个原子配平（零时不加）。令 \(K_\mu,K_\nu\) 表示 [1145 §六](tensor-1145.md) 按配平后测度得到的凸集。用 \(\operatorname{perim}K\le\pi\operatorname{diam}K\)（周长为各方向宽度在半圆的积分）和该稿 §七的零一阶矩对偶，有一个平移 t 使
\[
          t+K_\mu+\bar B_{c_w/\pi}\ \subseteq K_\nu .                 \tag{3}
\]
平移可随 \(\omega,w\) 变化。对退化线段周长取长度两倍。直接取 \(H(z)=|e\cdot z|\) 得
\[
    \int |e\cdot dm|\ \ge\ \int|e\cdot v|\,d\mu+2c_w
        \ \ge\ |e\cdot b|+2c_w,\qquad |e|=1 .                        \tag{4}
\]
例如 A 和 E 分别承受正余量，即使原始方向正好是一个临界取值方向也如此。

## 二　常数只用一条真实闭路和全室能量

在一室 \(w>0\) 的任一有界非零分支内取弧长 L、相位绕数 \(n\ne0\) 的光滑闭路 \(\gamma\)。它必存在。否则总相位有单值实提升。在 \(\operatorname{div}j=0,\ j=\Im(\bar u\nabla u)\) 中用该提升的有界单调截断，另乘小模截断。后者的梯度项由 \(|j|\le R|\nabla u|\) 及在 \(0<R<2\eta\) 上的能量趋零而消失。故 \(R^2|\nabla\arg u|^2\) 积分为零，解析延拓给整个真实外域单相，违反纯平面波和辐射条件。调制减去单值实函数，n 对所有 \(\omega\) 不变。

取小球 \(B_\rho\) 使每条平移闭路 \(\gamma+y,\ y\in\bar B_\rho\) 均留在该分支。记其并上 \(a_0=\min R>0,\ m_0=\min wR^2>0\)。令
\[
   W=wR^2,\quad G=\int_{\{W>0\}}\frac{|\nabla W|^2}{W},\quad
   \beta=\frac{4 n^2 |B_\rho| m_0}{L^2},\qquad
   \delta=\frac{a_0}{\exp(\sqrt{1+2G/\beta})-1},\qquad
   c_w=\frac{\delta(\beta+G)}{2M^2}.                                  \tag{5}
\]
G 在所有室求和，有限。因为 \(R\le C\,\operatorname{dist}(x,\partial Q_i)\)，正调和函数有 \(|\nabla w|\le C w/\operatorname{dist}(x,\partial Q_i)\)，来自内球 Harnack 和梯度估计。恒零权略去，W 零延拓属 \(H^1_0\)。无需给不同几何的常数下界。

## 三　把凸函数的不等式用于对数测试

由 (1) 可平移 K。缩放成直径一并令直径端点为 \(0,e\)，则 K 在闭单位盘内，\(H(e)=1,\ H(-e)=0,\ H\ge0\)。设
\[
  D=\int H\,d\nu-\int H\,d\mu,\qquad H_\epsilon=H*\eta_\epsilon,
  \qquad u_\epsilon=H_\epsilon(f),
\]
取光滑径向非负单位质量平面卷积核，仍有 \(u_\epsilon\ge0\)。在室内部
\[
 -\Delta u_\epsilon=\nabla H_\epsilon(f)\cdot B-T_\epsilon,\qquad
 T_\epsilon=D^2H_\epsilon(f):(Df Df^{\mathsf T})\ge0 .
\]
记 \(l=\nabla H_\epsilon(0)\) 与尺度无关。对 \(u_\epsilon-H_\epsilon(0)\) 用 w 作 Green 第二公式，得
\[
       \int w T_\epsilon
                =\int\nabla H_\epsilon\cdot dm-l\cdot b.             \tag{6}
\]
棱管项由 1141 的梯度界、零迹和棱管面积趋零控制。同法用 f 得 (1) 中两种一阶矩相等。

令 \(\varphi_\epsilon(z)=|z|^2/(H_\epsilon(z)+\delta)\)，在整个像上 \(0\le\varphi_\epsilon\le C=M^2/\delta\)。这里至关重要的是测试只依赖值，所有室共用同一个函数。因 \(\nabla H_\epsilon\in K,\ 0\in K\)，
\[
 \int \varphi_\epsilon\nabla H_\epsilon\cdot dm
    \ \ge\ -C\left(\int H\,d\nu-\int\nabla H_\epsilon\cdot dm\right).
\]
确实每个极方向 v 上，非负差 \(H(v)-\nabla H_\epsilon(z)\cdot v\) 乘 \(\varphi_\epsilon\) 至多 C 倍该差。配合 (6)，得到
\[
 \int\frac{W}{u_\epsilon+\delta}(-\Delta u_\epsilon)
 \ \ge\ -C\left(\int H\,d\nu-l\cdot b\right)
               +\int w(C-\varphi_\epsilon(f))T_\epsilon.              \tag{7}
\]
末项的下极限至少为
\(C(\int H\,d\mu-l\cdot b)\)。在任一非零压光滑紧壁片，用内向距离 \(\epsilon t/|p|\)，先固定 \(0<t<N\) 取极限，\(\varphi_\epsilon(f)\to0\)。以 \(H_1=H*\eta_1\) 记，尺度换元后只留下
\[
 C\int d\mu_{\rm part}(v)
       \int_0^N v^{\mathsf T}D^2H_1(tv)v\,dt .
\]
令 N 增大及穷尽壁片，射线斜率趋于 \(H(v)\)，原点项为 \(l\cdot v\)。其余贡献非负。这解释了非平衡端面的两个一阶矩必须同时保留。

所以 (7) 左端下极限至少 \(-CD\)。又它经分部积分等于
\[
  \int\nabla W\cdot\nabla\log(u_\epsilon+\delta)-E_\epsilon,\qquad
  E_\epsilon=\int W|\nabla\log(u_\epsilon+\delta)|^2 .
\]
由 Cauchy 及 \(2\sqrt{GE_\epsilon}\le G+E_\epsilon\)，
\[
                     \limsup E_\epsilon\le G+2CD .                   \tag{8}
\]
这里没有把正负空间点绝对值提前移到推前内部。凸函数允许只有线段的支撑函数，故也覆盖主方向的一维实投影。

## 四　闭路给下界，无需正则等相面

每条上述平移闭路的调制角仍绕 n 周，故至少有 \(2|n|\) 段按次序交替经过方向 e 和 \(-e\)。可在 e 的一个原像处起算，将连续实提升从初值到末值依次取相差 \(\operatorname{sgn}(n)\pi\) 的首次时刻。对应 H 值交替在 \(\ge a_0\) 和零之间。卷积只改动 \(O(\epsilon)\)，此误差对所有平移一致。因此沿每条路
\[
 \int_0^L |\nabla\log(u_\epsilon+\delta)|^2(\gamma(s)+y)\,ds
 \ \ge\ \frac{4 n^2}{L}
            \left(\log(1+a_0/\delta)-o(1)\right)^2 .
\]
乘 \(m_0\) 对平移球积分，上面左边乘积不超过 \(L E_\epsilon\)。故
\[
            \liminf E_\epsilon\ge
                 \beta\log^2(1+a_0/\delta)=\beta+2G .
\]
与 (8) 合并恰给 (2)、(5)。这一步用在真室中平移的闭路，不要求相位在某个相角的层面上横截。没有把 \(\omega\) 改为第二次独立实验。

## 五　从最后一对反查

该式把两组压力分别联系到真实体流，除了固定对的可见严格余量，尚未得到矛盾。显式常数含非零管的模下界以及梯度总量。若支流被挤到极小模区，式 (5) 可以非常小。不能用一次局部回流就给所有几何的统一常数。[1150](prescribe-1150.md) 可以在无第二零面时实现任意压力周期，这些例子无所需真实差室，不可凭壁上绕数替换本稿的室内闭路。反之只用一个有界室也不能排除 1006。这里 A、E 端的向量必须各自读成全部远幅，此处使用了实体连通。

另一个较弱证明可先在 (6) 中分析取等。零的凸链缺陷迫使 H 在满秩像片上仿射。取掉该支撑平面后，非负组合在一片为零，另有一片严格正。对数测试与 Poincaré 产生矛盾。此方向已另经独立推导，正文直接使用全族平移闭路，给出常数且无需预先求等号结构。

**交叉复算。** 正文的内法向符号、壁层项、全部同值相消、平移积分和式 (5) 常数已单独复核，另核了共同配平原子及 (3) 的平移系数。第 1150 轮第六节也已追加独立核查，未发现加厚外边界、管穿外壁及零延拓能量式的问题。
