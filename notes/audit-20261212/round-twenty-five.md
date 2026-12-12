# 第二十五轮　真实声软壁对复旋转的限制，以及任意重数的差室检验

2026 年 12 月 13 日，上海时间 · [上一轮](round-twenty-four.md) · [累计审计](README.md) · [完整证明依赖图](index.html) · [用量记录](round-twenty-five-usage.json)

**原题仍未解决，未构造严格反例。** 仍取任意固定 \(k>0\)、实单位方向 \(d\)，任意两个非空有界连通光滑三维域且各自外域连通。一束 \(e^{ikd\cdot x}\)，零总场 Dirichlet 迹，散射修正满足 Sommerfeld 条件，比较全观测方向复散射远场。没有增加入射或频率。

## 1　这轮真正排除了什么

**单体物理约束。** 若一个真实出射远场 \(A\) 满足
\[
 (b\times\omega)\cdot\nabla_{S^2} A+(ik a\cdot\omega+q)A=0
\]
且复常系数不全为零，则 \(q=0,\ b\parallel d,\ a=-b\times c\)，\(c\) 是物体实重心，物体必须绕 \(c+\mathbb R d\) 旋转不变。允许任意复平移、复旋转，包括 \(b\cdot b=0\) 的可能性。由[单体刚性证明](round-twenty-five-motion.md)，这最后一种可能性被排除。这里去掉了对第二张壁、跨壁解析性和重数的依赖。关键步骤是把共轭场的二阶方程限制到壁上，保留缺失的法向导数项。沿复旋转轨道若壁坐标满足代数关系，无穷远的出射因子 \(e^{ikr}/r\) 会给出不允许的留数。由此把一个标量方程传回外域，在前向 \(d\) 的一阶导数处产生矛盾。

**两模主线。** 对严格嵌套、完整重数 \(m=2\) 的夹层，取同一对真实模态在两壁上的全部 Cauchy 数据，构成[混合微分迹矩阵](round-twenty-five-rank.md)。若不存在平行于 \(d\) 的共同旋转轴，则三个秩下界分别为
\[
 \begin{array}{c|c}
 \text{中心} & \operatorname{rank} B_N^c\text{ 下界}\\ \hline
 \text{任意} &4N^2+14N+6\\
 \text{至多一个例外点外}&4N^2+16N+6\\
 \text{至多一条例外直线外}&4N^2+18N+6 .
 \end{array}
\]
例外集对所有阶数相同。上一轮中间一档需要三个不共线中心，现在两个不同中心足够。第一档无需径向临界点非共面。对应 \(m=2,r_{\rm stable}=1\) 时，违反任一适用判据可推出[第三轮校准的四维半正定型](round-three.md) \(\mathfrak g\not\equiv0\)。**没有证明每个物理候选对都会违反判据。**

**任意重数和交缝。** 在有界差室上使用 \(H^1/H^1_0\) 值迹和弱法向泛函。完整弱迹单射，[三个界全部加二](round-twenty-five-rank.md#5任意重数与横交配对的完整弱迹)即给出任意重数下同一物理二维平面必须满足的下界，不要求差室边界光滑。各室、双方能交换比较次序时的全部秩必须一致。高重数下物理平面未知，任取一对低秩模态不能证明排除。

**最大秩仍有定量约束。** 对两组所有次数至多 \(N\) 的纯平移列去掉常数，以球面多项式 \(L^2\) 范数归一化。每列组的维数 \(D_N=(N+1)^2-1\)。令 \(m_j\) 将次数 \(1,\ldots,N\) 分别重 \(2\ell+1\) 次降排，\(s_j\) 为双壁值迹奇异值降排。则
\[
  s_j\ge e^{-CN}m_j!,\qquad s_{2D_N+1-j}\ge e^{-CN}/m_j!\quad(1\le j\le D_N).
\]
见[双壁奇异值及固定混合组合的辐射分解](round-twenty-five-mixed.md)。若有非零不辐射实模态，相反方向也有相差至多指数因子的界。常数依赖固定几何。这一估计可排除不符合增长率的序列，单次计算得到极小奇异值仍不足以认定算子奇异。

## 2　反例尝试与交叉核查

* [总双次数三的对照模型](round-twenty-five-model.md)给出能实现远区辐射、可缩放满足指定方向光学等式的振幅，但无法以此构造真实壁。单看复球面上的增长和标量光学约束，不能排除最低剩余次数。
* [两条轴向射线的壁值和梯度](round-twenty-five-poles.md)排除了以**实中心**表示的全部
  \(\Phi((1\pm\omega_3)^p(\omega_1\pm i\omega_2)^q)\)，其中 \(\Phi\) 整，\(p\ge0,\ q\ge1\) 为整数。两符号独立。前两个轴向碰壁点必须给出实法向，进而限制横向梯度。较高次幂还用到相位量子化、\(\pi\) 的超越性和光学上界。一般仿射因子的乘积和复中心尚不能照搬。
* [同焦四次壁与真实横交](round-twenty-five-branch.md)给出任意阶消失的角点相容条件，排除共心共轴、四次项同正系数、至少一组二次系数互异且轴向差有两种符号的配对，允许非凸。对严格嵌套同焦族，证明两复壁交点处不容共同非零全纯芽。内壁到交点可能需要换支，不能断言两体已排除。由同一障碍得到的[不辐射核和外延模态直和](round-twenty-five-mixed.md)是书面合用推论。
* [公开壁逐尺度曲率界](round-twenty-five-cross.md)对固定参考体和频带给出 \(\int_E |H|^2\ge c\log(1/b)-C\)。\(E\) 只计实际公开的比较壁，\(b\) 是参考壁公开部分的最大内切盘尺度，要求参考壁公开部分非空。无需预设曲率能上界。允许曲率能发散时，该估计不足以排除出口收缩。文末的 Herglotz 双帽对照改变了入射，且比较体远场不同。

## 3　证据与纠错

本轮 [Danus 图](index.html)增加 12 个经 AI 文字审查接受的节点，累计 1,866 个、7,413 条直接依赖。审计快照之后累计 43 次退回、27 次网关未入图。本轮 16 份回执中两次退回分别涉及[命题未列全参数](../../experiments/danus/signed-runs/round25-eigen/original/verification.json)与[柱体侧面估计确有缺口](../../experiments/danus/signed-runs/round25-motion/original/verification.json)。后者在复法向导数很大时会失效，已改为先按导数界确定厚宽比的薄柱体，再缩小半径。两次网关错误为 [mixed](../../experiments/danus/signed-runs/round25-mixed/gateway-error/receipt.json) 和 [pencil](../../experiments/danus/signed-runs/round25-pencil/gateway-error/receipt.json)，均保留原回执并另行送审。多代理与 Danus 仍可能存在共同错误。

[AngularWallCorrection](../../InverseScattering/AngularWallCorrection.lean)核验 Jacobian 迹校正与前向一阶矛盾，[PolarOpticalBound](../../InverseScattering/PolarOpticalBound.lean)核验光学窗口和两个有限截断不等式。[两项](../../experiments/devcloud/20261212T181651Z-194047cc/lean-target-axioms.log)与[三项](../../experiments/devcloud/20261212T183028Z-e53c8d02/lean-target-axioms.log)公理检查仅列 propext、Classical.choice、Quot.sound。[全库构建](../../experiments/devcloud/20261212T183102Z-63413840/run.log)通过 4,128 项，保留 TwistingRimPeriod 的既有弃用警告。首次导数引理编译缺少 Deriv.Add 导入，补入后重跑通过。局部 Lean 结果未覆盖散射方程、壁面延拓、代数超越性、全阶秩计数或一般唯一性。

12 月 13 日复查 [AIM 054](https://github.com/MColbrook/AIM/blob/main/problems/054-single-wave-obstacle.md)、[Clopen OP-00559](https://clopen.solutions/OP-00559/) 和 [Shoal 单波项目](https://shoal.club/JYuhao88/single-wave-inverse-obstacle-scattering)，并按 Schiffer、单波、开源数学证明检索。未发现能核验为原量词完整解答的新成果。[平面 Schrödinger 单测量](https://arxiv.org/abs/2610.12206)是不同维数及不同模型。[局部唯一延拓资料](https://leautaud.perso.math.cnrs.fr/files/UCPApplications.pdf#page=13)用于核对非特征延拓，本轮另写了自足积分证明。上述检索不保证穷尽。

[用量快照](round-twenty-five-usage.json)中目标计数器累计 **14,420,300**，相对上一轮快照增加 **602,219**。另按 Danus 独立核验进程的 CLI 日志，本轮 **928,529**，第 4 至 25 轮合计 **19,790,210**。两种来源可能重叠，均不能解释为精确非缓存账单。主要收益是剔除所有非实轴的一阶运动特例、限制全体平移奇异值、将完整迹检验推至任意差室，并给出真实横交排除。

## 4　继续研究所缺的命题

主线目前最难的是**没有任何多项式角向一阶恒等式的最大秩分支**。它使全部 \(B_N^c\) 达到 \(6N^2+16N+6\)，不会违反上述下界。要解决双模最小分支，还需证明当候选实平面波已由 \(E_\infty\) 选出时，真实双壁的同一对 Cauchy 数据不可能同时通过[校准为零](round-three.md)和最大秩分支的全部外延检验，或反向构造两张满足完整物理条件的零迹壁。共同轴向、剩余高重数平面与一般非嵌套配对仍须处理。

下一步优先检验两壁是否允许平移迹矩阵在同一方向及其对跖方向同时达到所需的相位与大小。将固定次数投影换为相干叠加，保留由同一实平面波产生的交叉项。平行尝试反驳这种必要条件，特别检查不辐射核及未知外延平面是否可把约束全部吸收。总双次数三的分类只作为辅助，继续抬高秩下界无法关闭最大秩分支。
