# 第 136 轮　临界半径上外球延拓场的一致无零证书

[主稿 §§8–9](round-136.md) · [球面 Hankel 权](round-119-ball.md) · [区间核验程序](../../experiments/check_r136_sphere.py) · [远端回执](../../experiments/devcloud/20261216T000609Z-4d842e10/run.log)

## 1　覆盖闭区间，含可去端点

缩放到 \(k=1\)，令 \(R=\rho_1\) 为球 Bessel 函数 \(j_1\) 的首个正零点，\(b\) 为同心参考外球的半径，\(U_b\) 为单位平面波 \(e^{id\cdot x}\) 在该球外的总场及其去心真空延拓。对任意实单位 \(d,\omega\) 有
\[
             \boxed{\quad
             \left|\frac{U_b(R\omega)}{R-b}\right|>\frac1{16}
                    \qquad (R\le b\le 577/100).\quad}                \tag{1}
\]
在 \(b=R\) 商取可去值 \(\partial_r U_R(R\omega)\)。此时场值本身当然为零。区间包含 \([R,\rho_2]\)，其中 \(\rho_2\) 是 \(j_2\) 的首个正零。因而对主稿 \(J\Subset(R,\rho_2]\) 有一致的**场值**下界 \((\min J-R)/16\)。没有关于 \(b-R\to0\) 时场值的一致正下界。

先用 [浮点扫描](../../experiments/check_r136_sphere_scan.py) 划定余量，\(801\times2401\) 网格的归一最小模约为 \(0.07071007\)，见[独立回执](../../experiments/devcloud/20261216T000448Z-c912c565/run.log)。以下证明不使用该扫描的输入、根近似或输出。

## 2　径向导数和截断尾

记 \(h_l=j_l+i y_l\)，\(w_l(x)=x h_l(x)\)，\(\theta=\arccos(d\cdot\omega)\)。由 [球场的分离展开](../ball-nodal-rigidity.md)，(1) 左边取模前为 \(\sum_{l\ge0} c_l(b)P_l(\cos\theta)\)，其中
\[
 c_l(b)=\frac{(2l+1)i^l}{R-b}
      \left(j_l(R)-h_l(R)\frac{j_l(b)}{h_l(b)}\right)
       =(2l+1)i^{l-1}h_l(R)\int_0^1\frac{du}{w_l(R+u(b-R))^2}.       \tag{2}
\]
等号用 \((j_l/h_l)'=-i/w_l^2\)。这避免在估计中除以小半径差。计算节点时 \(b>R\) 用首式，\(b=R\) 用 \((2l+1)i^{l-1}/(R w_l(R))\)。

给出所用径向界。令 \(L_l=(2l-1)!!\)，约定 \(L_0=1\)。有
\[
    |w_l(x)|^2=\sum_{q=0}^l
        \frac{(l+q)!}{(l-q)!}\binom{2q}{q}(2x)^{-2q},\qquad
    L_l x^{-l}\le |w_l(x)|\le L_l x^{-l}e^x .                      \tag{3}
\]
例如从 \(w_0=-i e^{ix},\ w_1=-e^{ix}(1+i/x)\) 和 \(w_{l+1}=(2l+1)w_l/x-w_{l-1}\) 得
\(w_l=(-i)^{l+1}e^{ix}\sum_{q=0}^l\frac{(l+q)!}{q!(l-q)!}(i/(2x))^q\)。
倒着求和时第 \(n\) 步绝对值之比至多 \(x/n\)，得上界。平方模为偶次倒幂多项式，常数一。代入 \(w_l''=(l(l+1)/x^2-1)w_l\) 导出的
\[
     g'''+4(1-l(l+1)/x^2)g'+4l(l+1)g/x^3=0,\qquad g=|w_l|^2
\]
可逐项得 (3)，相邻系数比为
\((2q-1)(l(l+1)-q(q-1))/(2q)\)。
因此对正 \(x\)，\(|w_l(x)|\) 随 \(x\) 非增，随 \(l\) 非减。由 \(w_l'=w_{l-1}-l w_l/x\)，对 \(x\ge a=449/100\) 有
\[
            |w_l'/w_l|\le1+l/a
\]
（\(l=0\) 直接成立）。

取 \(B=577/100,\ N=32,\ n=N+1,\ X=B^2/a\)。由 (2)、(3) 和 \(|P_l|\le1\)，被略去的尾绝对值不超过
\[
       T=\frac{e^{9/2}}a\,\frac{(2n+1)X^n}{L_n}
                    \left(1-X\frac{2n+3}{(2n+1)^2}\right)^{-1}.       \tag{4}
\]
括号中的比值为从第 \(n\) 阶开始的几何上界，随阶数增加而减小。
## 3　两变量矩形上的统一误差

对部分和 \(S_N\) 置
\[
   H_l=(2l+1)|h_l(R)|/|w_l(B)|^2,\qquad
   M_b=\sum_{l=0}^N H_l
           \frac{6(1+l/a)^2+2(1+l(l+1)/a^2)}3,\quad
   M_\theta=\sum_{l=0}^N l^2 H_l .
\]
则 \(|\partial_b^2 S_N|\le M_b,\ |\partial_\theta^2 S_N|\le M_\theta\)。前者由 (2) 积分内二阶求导，\(w^{-2}\) 的二阶导数等于
\(w^{-2}(6(w'/w)^2-2w''/w)\)，且 \(\int_0^1 u^2du=1/3\)。后者因 \(P_l(\cos\theta)\) 的指数 Fourier 系数非负、总和一、频率模至多 \(l\)，由生成函数
\((1-ze^{i\theta})^{-1/2}(1-ze^{-i\theta})^{-1/2}\) 直接展开。

令 \(b=R+(B-R)s,\ \theta=(63/20)t\)，在 \((s,t)\in[0,1]^2\) 作二分。对边长 \(p,q\) 的子矩形，四角双线性插值的误差至多
\[
           E=\frac{M_b(B-a)^2 p^2+M_\theta(63/20)^2 q^2}{8}.
\]
先插一个变量，再插另一个变量，各插值算子保凸组合。复数值的一维误差界用实投影或 Peano 核得到，故不需要混合导数。若左下角部分和为 \(z\)，每个角的部分和 \(u\) 都通过
\[
                  \Re(\bar z u)>|z|(1/16+T+E),
\]
则插值在全矩形上的投影严格大于右边。加回插值误差及 (4) 后得 (1)。不通过则沿较大误差项对应的方向二分，超出深度限制即报错。

脚本取 \(R\) 在 \([4.49,4.5]\) 中的 Arb 符号二分包围，共 220 步。\(\sin x-x\cos x\) 的导数 \(x\sin x\) 在 \((0,\pi)\) 正，在 \((\pi,2\pi)\) 负，故确为首根。\((3-B^2)\sin B-3B\cos B<0\) 而 \(j_2\) 在零点右邻域正，所以 \(B>\rho_2\)。角区间上端 \(63/20>\pi\)。径向节点采用 \(s=0\) 的单独端点公式，其他节点以 \((B-R)s\) 直接算正步长。所有小矩形顶点的 \(s,t\) 均为精确有理数，解析量用 320 位球算术包围。

## 4　远端记录与范围

在仓库根目录用以下命令生成隔离快照及远端日志。

```sh
python3 experiments/run_remote.py --detach python experiments/check_r136_sphere_scan.py
python3 experiments/run_remote.py wait 20261216T000448Z-c912c565
python3 experiments/run_remote.py python experiments/check_r136_sphere.py
```

[正式回执](../../experiments/devcloud/20261216T000609Z-4d842e10/run.log) 给出 \(M_b<292,\ M_\theta<906,\ T<1.08\cdot10^{-14}\)，通过 7404 个矩形，最大深度 16，共用 7686 个节点，归一参数面积和恰为一。已分别从远端快照取回[正式脚本摘要](../../experiments/devcloud/20261216T000609Z-4d842e10/source-sha256)和[扫描脚本摘要](../../experiments/devcloud/20261216T000448Z-c912c565/source-sha256)，本地 SHA-256 逐项核验相符。正式程序用 python-flint 0.9.0。证书检查严格不等式、尾项和覆盖，球谐表示、导数恒等式及插值界为上述书面证明。未作 Lean 形式化。

(1) 控制参考球场。对于未知实体，只凭 \(\mathcal D_R\) 小得到的是半径 \(R\) 上的二范数误差，不能直接断言在该球面上一致无零。使用附加角权、球面本质上确界或单侧条件的传递，见[主稿 §§11、13–14](round-136.md)。
