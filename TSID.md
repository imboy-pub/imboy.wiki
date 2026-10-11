# TSID V10：使用与风险摘要

> 更新：2026-10-11。Wiki仅提供短入口，完整合同见[字段与风险规范](https://imboy-pub.github.io/imboy/reference/tsid-field-convention)和[V10架构说明](https://imboy-pub.github.io/imboy/explanation/tsid-v10)。

## 使用合同

- 布局sign=0 + 42-bit相对毫秒 + 10-bit节点 + 11-bit序列，纪元2025-01-01 UTC，PostgreSQL BIGINT正整数。
- 静态业务Namespace独立游标；group/group_info共用，audit/enterprise_audit归入enterprise_audit_event。跨域数值允许相同，引用须带Domain。
- 业务使用elib_tsid:generate(Name)，未知标签报错；不能动态register或用默认入口写实体。
- Monotonic + Fixed Offset，不主动借未来毫秒；序列耗尽/CAS竞争有界失败，调用方处理错误。readiness检出偏差超限后阻断发号。
- 常规业务API保持JSON integer，显式string端点按自身合同。Admin保护大整数后用EntityId字符串，原生Flutter用64位int；Web单独保护精度。

## 部署前必须知道

所有发号实例DC+Node组合唯一，dc_bits一致；模板默认值不能复制到多个实例。V10没有持久化Cursor/Fence或跨实例锁，不需要状态目录、catalog扫描、bootstrap参数或manifest重绑。

同毫秒重启、跨重启回拨或同NodeId多实例可能产生重复ID。正常重启仅在新时间戳严格大于旧水位的场景验证零重叠。已知Node登记检查不能发现未知独立实例，数据库主键约束应保留。

不要依据旧文档删除未知旧状态或业务数据，不把本地后端测试、理论2048个序列位置/ms/域/节点当作生产容量承诺。完整五个配置变量见[环境变量参考](https://imboy-pub.github.io/imboy/reference/env-vars)。

V10 has no persistent cursor/fence. Equal IDs across domains and collisions across unsupported restarts are possible; unique NodeIds and domain-qualified references remain required.
