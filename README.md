# k-iot-zigbee

K1863 · 家庭设备属性 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Zigbee ZCL 家庭设备属性帧解析，支持 Bool(0x10)/U8(0x20)/U16(0x21)/S16(0x29) 类型解码与负载长度校验。

## 架构与安装

根门面 [`iot_zigbee.k`](iot_zigbee.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import iot_zigbee;`：

```sh
k add kense-labs/k-iot-zigbee --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](iot_zigbee.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：4 种 ZCL 数据类型、不支持类型与截断帧共 16 组 Zigbee 属性验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
