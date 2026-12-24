# 第 1043 轮　纯束必须在越来越宽的角频带上反向，外领场至少按误差倒数的对数阶增长

[1040 原子与正体积](pocket-1040.md) · [1041 选相](phase-1041.md) · [1042 围住困波区](fill-1042.md)

固定 \(k,R\)，取 [1041](phase-1041.md) 的记号。设
\[
  \Delta_0=2-|H|/v_k>0,\quad \varepsilon=D/\Delta_0^2\longrightarrow0,\quad
  L=\log(1/\varepsilon),\quad N=L/\log L,\quad F=\|A\|_2 .
\]
无需假设 \(\Delta_0\) 一致离零。方向 \(d\) 和旋相 \(\gamma\) 可以随列变，均使用实际值。\(P_n\) 是球面角阶至多 \(n\) 的正交截断，面积元未归一。定义
\[
 A_*=\frac{2\pi i}{k}(\delta_d-\bar\gamma^{\,2}\delta_{-d}),\qquad
 \mathcal S_d=\delta_d+\frac{ik}{2\pi} A .
\]
\(\mathcal S_d\) 为包含未散射项的这一列。不是把反极观测当作另一入射。

**纸笔定理。** 对每个固定 \(0<\tau<1\)，若 \(\log(2+F)=O(L)\)，则
\[
  \|P_{\lfloor(1-\tau)N\rfloor}(A-A_*)\|_2
     \le \exp(-(\tau-o(1))L).                                            \tag{1}
\]
等价地，截断的 \(\mathcal S_d\) 在同一精度内为截断的 \(\bar\gamma^{\,2}\delta_{-d}\)（差固定常数因子）。不加任何增长假定，仍有
\[
      \liminf F/N\ge\sqrt{2\pi}/k,\qquad
      \liminf\frac{\log B}{F\log F}\ge\frac{k}{\sqrt{2\pi}},\qquad
      \liminf\frac{\log B}{L}\ge1.                                       \tag{2}
\]
其中 \(B\) 可分别取下列任一项

* 任一固定完整球壳 \(R<r_1<|x|<r_2\) 上的 \(\int |V|\)；
* 公共或任一件真实壁荷总变差；
* 任一份 \(\|W_i\|_1\)。

这里的角截断及质量界均是必要条件，没有证明存在达到此阶的真实反例列。

## 一　反向相位的系数

由 [1041 (1)、(4)、(5)](phase-1041.md)，有非负 \(m\) 使
\[
 Y(x)=\Im(\gamma e^{ikd\cdot x})+(\Im G_k)*m(x)
    =\int e^{ik\omega\cdot x}\,dT(\omega),\qquad \sup_K|Y|\le C\varepsilon,
\]
\[
 T=\frac{\gamma\delta_d-\bar\gamma\delta_{-d}}{2i}
                 +\frac{k}{16\pi^2}\widehat m(k\omega)\,d\omega
   =\frac{k\gamma}{4\pi}(A-A_*)+O_{L^2}(\varepsilon).
\]
最后一个误差是普通密度。分布项和密度项都按同一面积元配对。这个符号也可独立核查，将 \(A_*\) 代入 \(\mathcal S_d\)，原子 \(+\delta_d\) 恰消失。

按 [1040 §二](pocket-1040.md) 用 Taylor 多项式和从最大点出发的正体积插值。因为 \(|K|\ge c_k>0\)，对全部整数 \(m_0\ge1\)
\[
      \sup_{B_R}|Y|\le C_0^{m_0+1}
                \left(\varepsilon+(1+F)\frac{C_0^{m_0}}{m_0!}\right).
\]
若 \(1+F\le e^{CL}\)，取 \(m_0=\lceil(C+3)N\rceil\)，得球内上界 \(\exp(-L+o(L))\)。在 \(r_0=\min(R/2,1/(2k))\) 上取平面波球谐展开。对 \(n=\lfloor(1-\tau)N\rfloor\)，除以所有 \(j\le n\) 的 \(4\pi i^j j_j(kr_0)\)，代价至多 \(\exp(n\log n+O(n))\)。由此得到 (1)。

加法公式给
\[
         \|P_n A_*\|_2^2
              =\frac{2\pi}{k^2}
                \left[(n+1)^2-(-1)^n(n+1)\Re\gamma^2\right] .             \tag{3}
\]
若 \(F/N\) 沿某子列有界，该子列自动满足第一节增长条件。对每个 \(\tau\) 用 (1)、(3) 再令 \(\tau\downarrow0\)，即得 (2) 第一式，亦覆盖下极限无穷的情形。

## 二　真实外领的压力和双点光学约束

取 (2) 第一项球壳读数为 \(B\)，球面 Green 公式与内估计给球壳中一个固定球面上的散射 Cauchy 数据由 \(C(1+B)\) 控制。对复远幅的角核 Taylor 截断，得次数 \(\le n\) 球多项式 \(p_n\) 且
\[
          \|A-p_n\|_\infty\le(1+B)C_1^{n+1}/n!.
\]
法导项多一个一次角因子，指数少取一次，乘出的 \(n\) 可并入 \(C_1^{n+1}\)。同式对各壁荷由单层直接得出。后两份室场读数由 \(\|\nu\|_{\rm TV}\le k^2\sum_i\|W_i\|_1\) 及两份范数差至多 \(D\) 得出。

任意此类球多项式有
\[
 \big(|p_n(d)|^2+|p_n(-d)|^2\big)^{1/2}
            \le \sqrt{(n+1)(n+2)/(4\pi)}\,\|p_n\|_2 .                     \tag{4}
\]
确实两点评价 Gram 阵对角为 \((n+1)^2/(4\pi)\)，非对角为 \((-1)^n(n+1)/(4\pi)\)。真实列由 [1041 (4)](phase-1041.md) 有 \(\big||A(-d)|-|A(d)|\big|\le C\varepsilon\)，同一束光学定理给 \(\Im A(d)=k F^2/(4\pi)\)。因此 (4) 的左侧换成真远幅后至少 \(\sqrt2\, kF^2/(4\pi)-C\varepsilon\)。

若 (2) 中间式失败，沿子列取
\(n=\lfloor(1-\eta)kF/\sqrt{2\pi}\rfloor\)，固定小 \(\eta>0\) 使 \(\log(1+B)\) 比 \(n\log n\) 小固定比例。则 Taylor 误差趋零，(4) 右侧至多 \((1-\eta+o(1))\sqrt2\, k F^2/(4\pi)\)，矛盾。合用前两式及 \(N\log N/L\to1\) 得 (2) 末式。即使 \(F\) 增长到不适用 (1) 的程度，(2) 仍成立。

## 三　等阶反查

若 \(F/N\to\sqrt{2\pi}/k\)，则
\[
                  \|A-P_{\lfloor N\rfloor}A_*\|_2=o(N).
\]
对 \(n=\lfloor(1-\tau)N\rfloor\)，(1) 控低阶；两者各自剩余部分由 (3) 和正交分解至多 \(C\sqrt\tau N+o_\tau(N)\)，最后使 \(\tau\to0\)。若某项 \(B\) 满足 \(\log B/L\to1\)，(2) 已迫此等阶。更一般地，若 \(F=O(N^p)\) 对固定有限 \(p\)，则 \(\mathcal S_d-\bar\gamma^2\delta_{-d}\) 在光滑角测试下趋零，因为高阶测试系数比任何逆幂衰减快。没有声称对点质量作二范数极限。

以下纯角算子阻止从这个结论直接宣称矛盾。令 \(Jf(\omega)=f(-\omega)\)，任意 \(|\zeta|=1\)，
\[
          S_n=I-P_n+\zeta JP_n,\qquad
          A_n=\frac{2\pi}{ik}(S_n-I)\delta_d .
\]
\(S_n\) 在 \(L^2\) 酉。散射部分是光滑有限秩核，满足核互易 \(A_n(\omega,d)=A_n(-d,-\omega)\) 及光学定理。取 \(\zeta=\bar\gamma^2\) 时恰给 \(A_n=P_n A_*\)。因此仅凭酉性、互易和光学定理，所有有限阶目标都可以精确实现。此模型没有验证任意真实壁、出射近场、半轴压力或所有高阶通道的物理响应。
