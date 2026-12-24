# 第 1454 轮　可动双壁初末点及其解析邻域的排除证书

[传递条件](push-1445.md) · [全部方位反推](angular-1454.md) · [逐式审计](raudit-1454.md) · [一般物理扰动](nearby-1454.md) · [共用室模实验](measured-1454.md)

## 一　严格结论和输入

下述每个解析邻域中的每一对环体均合法、严格嵌套。在每对上

* 对任意 \(k>0\)，任何绕轴平均非零的整入射、任何含净点原子的有限测度叠加，都不可能精确同测。这包括任一实方向单平面波加任意多不取消原子本身的纬圈。
* 对 \(0<k\le97/80\)，任何非零整空间 Helmholtz 入射均不可能精确同测，包括无原子的、非轴对称的和无有限测度表示的入射。另有[反推估计](angular-1454.md)，常数按一对参考壁及正紧频段选取。
* 因此在实算波数一，即便辅助完全不受预算限制，仍不能在这些解析邻域内完成非零入射的两道真壁精确复零迹。只控制实壁物理误差时另见[三维扰动](nearby-1454.md)。

精确输入是[1453 四份回执](../../experiments/devcloud/move-1453/)中以 point、end 起始的 JSON 数组及[1450 回执](../../experiments/devcloud/triple-1450/)中以 doublepoint 起始的数组。共 13 行，两个 start 相同，计 12 组。数字按报告的十进制值解释，与迭代真实根的位置无关。下表的 T 和模比只便于找回证据，均为约数。

|回执后缀或支名|记录|T|斜率模|
|---|---|---:|---:|
|123bfd9d、c44da186|start|2.45651|0.01146|
|123bfd9d|moved|2.46554|0.01076|
|123bfd9d|projected|2.46554|0.01076|
|c44da186|final|2.48452|0.01155|
|dc9a0da2|end|2.48760|0.01154|
|cf609cd1|end|2.52193|0.01181|
|50b0 seed|负、正分裂|2.34766、2.34736|0.00671、0.00671|
|50b0 end|负、正分裂|2.45652、2.45651|0.01146、0.01146|
|50b1 seed|负、正分裂|2.41236、2.41200|0.00692、0.00691|

以零起标，令 \(d=(\operatorname{len}(z)-1)/4,\ R=z_0,\ b_0=e^{z_1},\ a=z_2\)。从 \(z_3\) 起每对实虚值按 \(m=1-d,\ldots,-1,2,\ldots,d+1\) 排列为 \(\gamma_m\)。取
\[
 F_0(w)=R+aw+\sum_m\gamma_m b_0^{-2\max(m-1,0)}w^m,\qquad
 F=F_0+H,\qquad Q=b_0^2(1+\delta).
\]
其中 \(\delta\) 实且 \(|\delta|\le10^{-8}\)，H 在 \(1/8\le|w|\le36\) 邻域全纯，模不超过 \(\eta=10^{-6}\)。改变 Q 时保持 \(F_0\) 的系数不动。将 \(F(|w|=1),F(|w|=\sqrt Q)\) 各自所围的盘绕纵轴旋转。Q 圈仅用于辅助证明。

## 二　从区间到定理

[轴程序](../../experiments/certify_moved_axis.py)与[方位程序](../../experiments/certify_moved_modes.py)采用 python-flint 的 Arb/Acb 球算术，主检验精度 192 位。普通复数用于提出试点和投影方向，浮点比较另用于选细分方向。判定依据是含舍入误差的区间严格不等式。详细余量和角点依据见[独立核对](raudit-1454.md)。

1. 在半径 1 和 Q，首项优势和 1024 等分点附二阶余量验证 \(\Re F>0,\ \Re((F-R)/w)>0,\ \Re(w F'/(F-R))>0\)。扰动导数由半径 \(1/10\) 的 Cauchy 圆控制在 \(10\eta\) 内。极小原理给整个闭环三项正性，像极角绕一次且沿定像极角半径严格增。故嵌入，实心环和外域均连通。
2. 对 \(w^{d+1}(F_0(w)+\overline{F_0(1/\bar w)})\) 在建议复中心 u 展开。圆半径 \(\eta\)，一次项模下界严格大于常数、高次项和 \(2\eta(|u|+\eta)^{d+1}\) 的和上界。Rouché 给扰动后唯一轴根 \(v=\lambda T,\ |\lambda|=1,\ 1<T<4,\ QT<35\)。以包盘矩形直接算 \(f(w)=F(\lambda w),\ g(t)=\overline{F(\lambda/\bar t)}\) 所需区间。
3. 从 1 到原 \(b_0\) 的外部性由嵌入给出，从 \(b_0\) 到 \(QT\) 直接验证正轴距及超出内盘包围圆。三角形 \(1\le t\le T,\ t\le w\le QT\) 上分格，直接验非零或将
\[
 f(w)+g(t)=\int_t^w f'(\xi)\,d\xi-\int_t^T (f'+g')(\xi)\,d\xi
\]
投影在同一实方向，两个被积项计入符号后严格正。只剩 \(w=t=T\)。另一投影验证 \(f'(T),-g'(T)\) 同在开半面，且 \(0<|f'/g'|<1/4\)。至此[1445 定理](push-1445.md)适用。
4. [方位稿 (1)](angular-1454.md) 的奇异次数表必须另验。每行对 \(1\le m\le96,\ 0\le j<2m\) 的 9312 个多项式，先用区间 Horner，若包零再把整个多项式平移至区间中心展开，常数项下界减去其余所有项模上界。对打印为 centered 的每项，最终差均严格正。外圈轴距上界验证为 \(R_*<80\)，更高方位阶在给定频段均由室能量排除。对负阶取绝对值。整个论证不使用浮点室模或谱隙。

## 三　远端复算和失败留档

从仓库根目录依次在远端运行

```sh
python3 experiments/run_remote.py --detach python experiments/certify_moved_axis.py
python3 experiments/run_remote.py --detach python experiments/certify_moved_modes.py
```

第二项在同一进程重做第一项并直接传递中心。[轴回执](../../experiments/devcloud/unified-1454/20261222T224000Z-1fa154cc.txt)和[全表回执](../../experiments/devcloud/unified-1454/20261222T224322Z-87f57754.txt)均为 13/13。[首版轴程序](../../experiments/devcloud/unified-1454/original/certify_moved_axis.py)人为把 Q 限在 6 以下，[遇双模数据退出](../../experiments/devcloud/unified-1454/20261222T223838Z-a8f3f373.failure)。放宽到 8 仍逐行显式检验 \(QT<35\)。[首版方位程序](../../experiments/devcloud/unified-1454/original/certify_moved_modes.py)只用直接 Horner，[少数区间包零](../../experiments/devcloud/unified-1454/20261222T224158Z-b7d0a637.failure)。改作中心展开后仍用同样的几何和斜率区间。未将失败视为数学反例，也未缩小目标数据集。
