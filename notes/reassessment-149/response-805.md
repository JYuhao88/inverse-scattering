# 第 805 轮　内向变化的真实压力下界与正测度展开

[完整英文证明](../../papers/coaxial/inward-response.tex) · [804](continuity-804.md) · [250](saturation-250.md) · [251](flux-251.md) · [253](projected-253.md)

固定光滑外比较件 \(K\)，\(I\subset K\) 任意合法件，\(\epsilon=|K\setminus I|\) 足够小，\(k\) 在紧正频带。令 \(F=A_I-A_K,\ q_d=\partial_\nu U_K(d)\)，\(\rho=\operatorname{dist}(\cdot,\bar I)\)。用与 251 相反的符号
\[
 J_d=4\pi F(d,d)-2ik\int F(\omega,d)\overline{A_K(\omega,d)}\,d\omega.
\]
球 \(B\) 包围 \(K\)。在 \(V=\{w\in H^1(B):w=0\text{ 于 }I\}\) 中用 \(H^1\) 内积表示 \(q\) 的壁荷，记代表 \(Rq\)，平方范数 \(D(q)\)。令
\(\mu=(R1)|_{\partial K}\,dS\ge0,\ m=D(1)\)。则
\[
 \begin{aligned}
 \int_{\partial K}\rho|q_d|^2&\lesssim\Re J_d\lesssim\|F(\cdot,d)\|_\infty
                                      \lesssim m\lesssim\epsilon,\\
 J_d&=D(q_d)+O(\epsilon^{2/3}D(q_d)),\\
 4\pi F(\omega,d)&=\int_{\partial K}q_d q_{-\omega}\,d\mu+O(m^{5/3}).
 \end{aligned}
\]
第一项也控制 \(\|\rho\|_\infty^{2M+3}\)，\(M\) 为真压的统一有限非平坦阶。英文稿保留了较易复算的 \(O(\epsilon^{2/3}m)\) 中间界，并给不依赖任一内谱隙的较强余项。质量 \(m\) 可比 \(\epsilon\) 小得多。固定内腔挖细管至外部，取内缩量与管半径都为 \(\tau\)，小幅调腔半径保持 \(\epsilon\) 固定，\(m=O(\tau)\)。故缺失体积本身不提供远幅差的正下界。

**去重与验证。** 250–253 的相对通量、容量饱和及内核投影在原壁薄邻域内已给相应检验。这里允许留下深处完整实心体，按缺失体积取得小量，输出原壁上对双角有效的正测度首项和压强加权距离。独立 AI 提出了变分代表、交换子和细腔样本，另一独立 AI 复算了英文稿两条余项及通量符号。现阶段小缺失量的精确唯一性已由旧谱体积界覆盖，本轮增加的是稳定性和首项。下一轮重点撤去摄动小量。
