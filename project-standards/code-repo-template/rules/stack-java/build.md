# 构建与版本约束（Java/Spring）

## 版本基线

- **Java 17 固定**（Spring Boot 3.x 最低要求，生产服务器不支持更高版本则禁止升级）
- Spring Boot 3.2.x + Spring Cloud Alibaba 2023.0.x（与 Spring Cloud 2023.0.x 版本对齐）+ Nacos 2.3.x
- web3j 4.9.x
- 数据库连接池：HikariCP（Spring Boot 3 自带，无需额外引入）
- 分库分表（扩展期引入）：Apache ShardingSphere-JDBC 5.4.x（第一版不引入，按需启用）

## 构建

- Maven 多模块：`backend/pom.xml` 用 `dependencyManagement` 统一依赖版本（所有 mvn 命令在 `backend/` 目录执行）
- 构建命令：`cd backend && mvn compile` / `cd backend && mvn test` / `cd backend && mvn -pl <模块> -am package`
- 构建/测试在 **WSL** 下执行（Windows npm/maven 可能遇 EPERM 文件锁）

## 启动

- 本地：先起 Nacos（8848）与 `anvil`（8545），再 `cd backend && mvn -pl <服务> spring-boot:run`
- 端口约定：网关 8080、account-service 8081、deposit-scanner 8082、withdrawal-service 8083

## 静态扫描（G1 强制 · 门禁3 前置三检第一检）

- **Checkstyle 最小规则集**（`checkstyle.xml` 在 backend 根，severity=error）：FileTabCharacter（禁 Tab）/ LineLength 140 / AvoidStarImport / UnusedImports / EmptyCatchBlock / TypeName / MethodName / MagicNumber（ignore -1,0,1,2，注解豁免，联动 `arch.md` §常量与魔法值）/ RegexpSinglelineJava 禁 `System.out.print|printStackTrace`（message 直接写替代方案「统一用 SLF4J + 规则文件路径」）
- **pom 接线（一次声明全模块生效）**：`maven-checkstyle-plugin` 绑定 **validate 阶段**（任何 compile/test 自动触发）+ `failOnViolation=true` + `includeTestSourceDirectory=false`（测试源码不扫）+ `configLocation=${session.executionRootDirectory}/checkstyle.xml`（任意模块目录跑都定位到根规则集）
- **策略三原则**：新增违例 = FAIL；**接入时先清零存量**（一次性清理提交，不与新功能混）；SpotBugs 只进门禁2 可选、SonarQube 不进提交门禁仅发布前跑
- 定位认知：**AI 生成代码的典型问题不是逻辑错而是风格漂移**——静态扫描是风格漂移的机器防线
- Go 侧对应：`golangci-lint` 同策略（最小集 + 新增即 FAIL + 存量先清零）
