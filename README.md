# ai-profile-digest（公开·脱敏摘要）

这是一个**公开**仓库，只放「个人工作档案摘要」，目的是让**无法访问私有仓库的 AI 工具**（WorkBuddy、DeepSeek 网页版、其他助手）也能直接读到同一份背景和协作规则。

完整版档案在私有仓库 `q904970/ai-personal-profile`，本仓库只跟随它做摘要同步。

## 怎么用（给任何 AI 工具）

把下面这句丢给 AI 即可：

> 请先读 https://raw.githubusercontent.com/q904970/ai-profile-digest/main/DIGEST.md ，按里面的背景和协作规则给我干活。

- 摘要正文：`DIGEST.md`
- 同步记录：`CHANGELOG.md`（能看到最近一次同步时间）
- 只读不改：这个仓库由本人单向同步，外部不用提交 PR。

## 里面有什么 / 没有什么

有：身份与岗位、行业方向、当前主线目标、协作与写作偏好、分场景写法、已知经验。

没有：真实姓名、手机号/微信、门店地址、家庭成员、车辆、客户名单、报价与合同、任何账号密钥。

## 同步方式

由本人触发，不是定时自动跑。需要最新版时，在豆包对话里说一句「**同步一下公开摘要**」即可。

## 写入方式（三种，按难度排）

1. **只读回写：AI 输出内容 → 本人贴给豆包 → 豆包提交推送。** 零配置，任何工具都能用，推荐默认走这条。
2. **给调用方一个细粒度 PAT**（GitHub → Settings → Developer settings → Personal access tokens → Fine-grained tokens），只勾这一个仓库、只给 Contents: Read and write，用完随时撤销。适合支持自填 token 的工具。
3. **改 GitHub App 安装权限**。注意：GitHub App 的权限上限由 App 自身声明，安装页只能降不能升。如果在 App 的 Configure 里 Contents 一栏没有 Write 可选，说明该 App 只声明了只读，账户本人也无法提权，只能走方式 1 或 2。

## 文件约定

- `DIGEST.md` 唯一源在私有库的 `DIGEST-PUBLIC.md`，修改请改私有库那份，再跑 `scripts/sync-digest.sh`。
- `CHANGELOG.md` 只追加，不删历史。