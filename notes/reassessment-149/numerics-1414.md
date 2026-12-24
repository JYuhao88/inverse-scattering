# 第 1414 轮　有限轴距的非圆双壁驻点搜索、交叉检查和几何证书

[严格鞍点存在性](saddle-1414.md) · [径向图求解器](../../experiments/saddle_torus.py) · [相位分离](../../experiments/saddle_phase.py) · [大轴距计算](../../experiments/saddle_large.py) · [结果](../../experiments/devcloud/saddle-1414/20261222T044417Z-2816b953.txt)

## 一　有限实验的问题

本稿数值搜索用 \(k=1,\ R>0\)，子午坐标为 \(x+iy=r e^{i\theta},\ \rho=R+x\)。设 \(a,b\) 为 \(J_1\) 头两个正根。取两个独立的实径向图
\[
 r_i=a_i+u_{i0}+2\sum_{j=1}^n
       (u_{ij}\cos j\theta-v_{ij}\sin j\theta),\qquad (a_0,a_1)=(a,b).
\]
无共形图约束，轴距固定，平均间距自由。固定入射
\[
 g=p+t\sum_l c_l e^{i y t_l}J_0(\rho\sqrt{1-t_l^2}),\qquad p=e^{iy},\quad
          t_l=\sin(-1.52+3.04l/183+.0001),\quad 0\le l\le183.
\]
实际计算把生成的纬度存为 binary64，横向频率按此纬度计算。带跨两半球，与鞍点稿任意给定北带的解析存在证明分开。各 R 独立生成一次复系数 c，搜索时只调一个实 t，TV 为 \(|t|\sum_l|c_l|\)。在参考外圆 96 点以值和径导拟合 \(\sqrt{\rho/R}g\) 至 \(J_1(r)(e^{i\theta}+s_* e^{-i\theta})\)，取 \(t=1\)。用相对奇值截断 \(3\cdot10^{-14}\)。s 用[平面浮点扫描](../../experiments/saddle_scan.py)的 27 行近似。此处为定位驻点，非最小 TV 设计。

内壁内部放 104 个方位环源，子午位置 \(0.69 a e^{2\pi i j/104}\)。出射环源的权用 \(-m,\ldots,m,\ m=n+5\) 的 Fourier 列合成，在内参考圆按同阶读数归一。环核用[1413 式 (6)](jet-1413.md)的两个竖直端点，整体乘常数不影响列归一。设端点为 \(p_0\)，用 \(v=16(1+x)^2,\ x\in[-1,1]\) 作 64 点 Gauss 积分，\(dv/\sqrt v=8dx\)。这截到 64。远端大相位先拆出 \(e^{2iR}\)，以
\(D-2R=x+x'+(y-y')^2/(D+2R+x+x')\)
读余相。入射的 \(R\sqrt{1-t_l^2}\) 用 192 位 Arb 取正余弦再转双精度。极大自变量的缩放 Hankel 只留两项
\[
    e^{-iz}H_j^{(1)}(z)\simeq \sqrt{2/(\pi z)}\,e^{-i\pi(2j+1)/4}
                                 (1+i(4j^2-1)/(8z)),\quad j=0,1.
\]
极大轴距是子午坐标中的数学模型，所有小位移用局部坐标存放。直接把位移加到全局 R 会失去精度。这里并未用 Arb 包围全场。

## 二　零迹和驻点怎样求解

对源和入射的半密度场 F 用
\[
  r^2 F_{rr}+r F_r+F_{\theta\theta}
        +r^2\left(1+\frac1{4(R+r\cos\theta)^2}\right)F=0
\]
从两参考圈的值、径导生出 11 阶径向 Taylor 多项式。角导数用 FFT，在两条新径图上按 Horner 同时读值和导数。内端复 Fourier 取 \([-m,m]\) 的方块，消掉源强。外端对半密度值 V 取
\[
 \Re(\overline{\tilde q}V),\quad\Im(\bar q V),\qquad
 q=e^{i\theta}+s_*e^{-i\theta},\quad
 \tilde q=\cos\theta/(1+s_*)+i\sin\theta/(1-s_*).
\]
各取实三角行至 n，第二组删均值，余 \(4n+1\) 条。删行只在无限维完整方程中有通量保证，有限系统不自动保证，后面重新读全部值。令 \((u_{00},v_{01})\) 为两个参数，其余图列和 t 共 \(4n+1\) 个变量。对内消元方程作精确的离散隐微分。牛顿校正外端方程，记其余变量块为 K，两参数列为 B，则 t 的梯度为 \(-K^{-1}B\) 的末行。差分梯度得 Hessian，再求梯度零点。停止按步长，以下均指离散候选。投影和权改变奇值，不能从小奇值直接认定完整线性算子的核维数。

复算时对最终候选和两侧探针，用原源强在偏移的 208 点直接取两壁位置，84 点积分，不再作 Taylor 展开、不删行、不经过 Fourier 拟合。它与主算共享端点公式和入射相位求法，故不能代替严格求积余项或真解残差估计。

## 三　结果

对 \(R=2^{56}\) 得下表。误差列为复半密度总场的错位加密最大样点模，Hessian 为对称化后两根。

|n|内壁|外壁|负根|正根|
|---|---:|---:|---:|---:|
|15|\(5.68\cdot10^{-9}\) 以下|\(1.83\cdot10^{-12}\) 以下|−.0014593|.0014675|
|17|\(4.02\cdot10^{-9}\) 以下|\(7.33\cdot10^{-13}\) 以下|−.0014611|.0014649|
|19|\(2.19\cdot10^{-9}\) 以下|\(3.49\cdot10^{-13}\) 以下|−.0014648|.0014631|

n 为 19 时，内平均位移约 \(-1.24\cdot10^{-7}\)，第一谐波虚部 \(2.78\cdot10^{-5}\)，\(t\approx.999999999999285\)。内径导采样实虚列的奇值比 .000266，非夹层的 \(\chi\)。K 最小奇值约 \(4.86\cdot10^{-9}\)，极小与极大之比 \(1.15\cdot10^{-11}\)，删去 t 列后几何全块的最小奇值 \(3.72\cdot10^{-16}\)。沿两参数增量 \(\sigma(2\cdot10^{-4},\pm6\cdot10^{-6})\) 各取 \(\sigma=.25,.5,.75,1\)，从中心重新校正。末点 t 变化分别约 \(1.73\cdot10^{-12},-1.80\cdot10^{-12}\)。两条离散探针未经路径验证。内迹误差大于所报参数变化，且 K 病态，因此不能据此认证下降符号或两个有限 R 真分支。

对 \(R=2^{64},2^{72},2^{82}\) 的三档截断，Hessian 仍各有正负两根。到最后一档初始圆已经满足停机条件，不能解读为该有限轴距处圆本身已同测。四档初始 TV 约 \(1.60\cdot10^9,\ 1.61\cdot10^{10},\ 2.40\cdot10^{11},\ 8.73\cdot10^{12}\)，搜索只引起很小相对变化。未接近纯束。

[另一次独立区间计算](../../experiments/certify_saddle_geometry.py)读取[上述回执](../../experiments/devcloud/saddle-1414/20261222T044417Z-2816b953.txt)内 result 行印出的十进制图，参考半径取精确 a、b。[几何回执](../../experiments/devcloud/saddle-1414/20261222T045024Z-a836b058.txt)给 12 个中心图全角位移界 .002 和斜率界 .02，方法是逐项相加 Fourier 模及频率乘模。故两圈正半径、解析正则且严格分离，源圈完全在内，旋转后给两件合法实心环及连通外域。\(R=2^{56},n=19\) 的内径第三谐波振幅严格大于 .00004。任一包含中心的平移圆的径图奇部是一次谐波，由圆方程正根立得，故这一内壁截面非圆。几何证书不覆盖求解误差，不能对未给出距离界的真根作同一断言。该次另重跑鞍点稿并断言 phase 等于 1 和 i 的两项均通过。

## 四　探索次序与失败记录

1. [半径扫描](../../experiments/devcloud/saddle-1414/20261222T043425Z-5f94b967.txt)在 \(a=3.83170597\) 读到 .999468601093，与上一轮严格区间相容。极近 1 的根可能是机器消去，不能据表排列所有根。变半径时该表按径向压力消相后的入射坐标读主束，若要固定 \(J_1q\) 的入射相位则还应同转主束。在第一零点处只差实符号。
2. [初版](../../experiments/devcloud/saddle-1414/20261222T043937Z-6aafab58.txt)在 \(10^3,10^4,10^5\) 上多处迭代失败。相位分离[首次](../../experiments/devcloud/saddle-1414/20261222T044120Z-2cb4f7e2.failure)缺少 pi 导入，补入 from math import pi 后[第二次](../../experiments/devcloud/saddle-1414/20261222T044239Z-8a4b1eb4.txt)仍有大参数非有限值和信赖步不足。没有认定这些情形无根。第三版大参数单独使用渐近式。
3. 所有运行用仓库快照发至 orbenchtest。依次执行下列命令，最后一项需已保存的第三版大参数回执。

        python3 experiments/run_remote.py --detach python experiments/saddle_scan.py
        python3 experiments/run_remote.py --detach python experiments/saddle_torus.py
        python3 experiments/run_remote.py --detach python experiments/saddle_phase.py
        python3 experiments/run_remote.py --detach python experiments/saddle_large.py
        python3 experiments/run_remote.py --detach python experiments/certify_saddle_geometry.py

四份浮点源码的核归一、递推、微分和删行已交叉审读。不存在整套非线性球的区间认证。鉴于[位置代价定理](window-1414.md)，不把这一批大 R 褶皱小位移候选继续用作纯束求根的中心。
