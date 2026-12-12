# k-error-multi

K0066 · 批量错误聚合 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按输入顺序聚合结构化错误森林，将输入局部原因索引重定位到已有批次。帧内复制错误码、消息、文件和行列，允许未知位置。拒绝无效帧、非前向存储的原因和总帧数超限，失败不追加。消息与文件分别限 255 和 127 字节，不进行去重。

## 使用与验证

在消费项目运行 `k add kense-labs/k-error-multi` 和 `k lock`，然后在源码中使用 `import error_multi;`。

[实现](error_multi.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

链深 1–5、已有帧 0–2、预算 0–7，分别验证正常、自环和错误码缺失。检查原因重定位、根因、已存帧及失败状态。端到端另测位置缺失、三层链、输入修改隔离与重放。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
