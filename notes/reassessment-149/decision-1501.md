# 第 1501 轮　首碰切割与孤立捏点

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [上轮](decision-1500.md) · [接管页](../../CURRENT_STATE.md)

**原题未决。** 续查仍见[二维非连通构造](https://arxiv.org/abs/2612.35174)，外围圆盘不满足这里的三维连通条件。

[首碰切割](cutpairs-1501.md)及[反号](signedcut-1501.md)排除互不包含、非空裸交集绕轴旋转、入射不平行、各袋同一实投影非零实比例拼接。独立检查了只在首碰带选号、曲面补边和最大值原理。停止在同一假设下增加最短路矩。[有限角差](flatwall-1501.md)另防同向平坦换标、重合开片和可达反向相切。

[有限树版](forest-1501.md)替代整张零图分类。拓扑引理经原 Danus 图接受，[事实 f27fca14795f16ad](../../experiments/danus/signed-runs/round1501-forest/f27fca14795f16ad.md)及[回执](../../experiments/danus/signed-runs/round1501-forest/receipt.json)。本地缺依赖后改用临时环境。网关标出的 P+ 是和式中的相邻字符。[CornerCuts](../../InverseScattering/CornerCuts.lean)的整数式、有限求和及平面矛盾通过 orbenchtest [定向构建](../../experiments/devcloud/20261224T024617Z-3a144764/run.log)、[公理审计](../../experiments/devcloud/20261224T024617Z-3a144764/axioms.log)和哈希核对。PDE 及拓扑未形式化。

[奇异管](graphlift-1501.md)在真小跳和两色等条件下按管内自由同伦处理带顶点交线。核对了辛基拉回及森林反向边消去。[混束实例](horn-1501.md)固定光滑内环、第二三谱位、球壁及固定混束压力一致趋零，极限捏点附近无光滑零壁。复算四次调和式、角带根分离、接触球屏障及真实入射分解。此例只有局部两色。实系数 f 在远端的五维大球中由第一根比较必变号，轴外相反符号的点不能由非零路径连接。不能代替远端模趋一的平面波。

[长带](floquet-1501.md)与[逆向](reverse-1501.md)反查内侧变差能否直接换成振幅。两稿只作候选，未独立完成平均算子谱细节复核。逐窗解不共享同一全局散射数据。

优先处理保留旋转口袋的双份子午面，并回到无轴固定对的实际压力。近似列可达性仍未解决。
