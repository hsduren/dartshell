# Mac 上 PostgreSQL 客户端怎么选？

在 Mac 上连接 PostgreSQL，工具多不多不是重点，关键在于每天要做什么：临时查表、执行 SQL、维护数据库权限，还是在管理服务器时顺手查数据库？不妨先用一张只有六条记录的订单表，验证最常见的操作。

| 使用场景 | 可以优先考虑 |
| --- | --- |
| 日常查看表格、编辑查询 | Postico |
| 管理 PostgreSQL 对象、角色和权限 | pgAdmin |
| 经常在主机、终端与不同数据库连接间切换 | DartShell Pro |

Postico 的产品文档主打 Mac 上的表格和 SQL 查询体验；pgAdmin 是面向 PostgreSQL 管理的开源工具。DartShell Pro 将主机和 PostgreSQL、MySQL、Redis 连接集中在同一界面。本次只在 DartShell Pro 里实测下面的查询，不是三款产品的速度或价格横评。

## 先确认连的是哪一个数据库

这次使用独立的 PostgreSQL 16.6 测试库，不涉及真实业务数据。在 DartShell Pro 左侧进入「数据库」，点击加号，选择 PostgreSQL。

连接名称取一个自己能识别的名字，例如「订单演示」。服务与客户端在同一台测试 Mac，因此主机填 `127.0.0.1`，端口 `5432`，数据库名填 `studio`，用户名使用仅查询的 `reader`。真实环境请填管理员提供的地址、端口和认证信息；连接名称不等于数据库名。

如果客户端提示需要 SSL，先核对服务端配置和管理员要求。本次测试库启用 SSL 后重试成功，不建议为了消除错误直接关闭传输加密。连接成功后展开 `demo → tables → orders`，双击表查看数据。

![PostgreSQL 测试库中的六条订单](../assets/macos-postgres-client/table.jpg)

## 第一个查询：只统计已发货的商品

六条订单里，编号 102 的鼠标订单有五件，但状态为「待发货」。如果直接把数量列全加起来，会得到 16 件，而非已经发出去的件数。

在连接上右键打开查询控制台，核对当前数据库为 `studio`，然后执行：

```sql
SELECT product, SUM(qty) AS total
FROM demo.orders
WHERE status = '已发货'
GROUP BY product
ORDER BY total DESC;
```

WHERE 先筛选已发货的行，GROUP BY 将同商品的行分在一起，SUM 累加每组的数量。最后按件数降序显示。

![实际 SQL 查询结果：支架四件、鼠标三件、键盘两件](../assets/macos-postgres-client/result.jpg)

## 第二个查询：独立核对订单数与件数

```sql
SELECT COUNT(*) AS orders,
       SUM(qty) AS shipped
FROM demo.orders
WHERE status = '已发货';
```

COUNT(*) 统计符合条件的记录数；SUM(qty) 计算数量总和。结果是三条已发货记录、九件商品，正好等于 4 + 3 + 2。实际业务若一笔订单有多条明细，应按业务定义统计去重后的订单编号，不能套用这里的一行一单模型。

![第二次 SQL 查询结果为三条记录、九件](../assets/macos-postgres-client/total.jpg)

## 怎么决定用哪个客户端？

测试时别光看能不能登录。用自己的非生产数据库验证四件事：连接和 SSL 是否符合要求、能否找到正确的 schema 和表、能否清晰运行查询、结果是否方便核对。涉及生产系统时用最小权限账号，查询结果与写入权限是两回事。

如果只处理 PostgreSQL 的日常数据工作，专用客户端通常更直接。对象管理和角色授权较多，则优先看管理工具；若同时维护多台服务器和不同类型数据库，统一入口的价值才更明显。不必因为产品支持更多功能就更换现有习惯。

本次例子来自 DartShell Pro 的真实测试环境，DartShell 是我参与开发的产品。


## 复现实验

在可丢弃的 PostgreSQL 测试库中运行[示例 SQL](../assets/macos-postgres-client/example.sql)，事务最后回滚。[官网中文版](https://dartshell.com/zh-CN/blogs/macos-postgres-client) · [English version](macos-postgres-client.en.md)
