# Smarty365 客户移动 App 功能与内部 API 初稿

版本：v0.4  
用途：用于 Smarty365 Android / iOS 客户端 App 的产品设计、Mock 开发、后端 mobile API 对齐  
建议 API 前缀：`/mobile/v1`

## 1. 产品定位

Smarty365 Mobile App 第一阶段建议定位为“客户移动工作台”，重点解决客户在手机或手持设备上的高频动作：

- 快速登录和切换账号。
- 新建寄件、查询寄件、查看运单详情。
- 快速扫码查单，并跳转到对应的售后 ticket。
- 查询报价，并基于报价创建寄件。
- 查询、转发和打印发票。
- 管理第三方店铺订单，例如 Shopify 订单。
- 提供移动优化版 Copilot，包括 Print Pilot 和 Ship Pilot。
- 快速调用相机、AirPrint、蓝牙打印机来完成扫描、OCR 识别和打印。
- 查看退件包裹是否已到 Smarty365 仓库，使用取件码从 locker 取件。

第一版不建议完整复制 Web 端后台。移动端应优先做“扫码、查单、打印、发货校验、快速下单”这些手机更适合的流程。

## 2. 目标用户与权限

| 用户类型 | 典型场景 | 主要权限 |
| --- | --- | --- |
| 客户主账号 | 管理寄件、店铺、用户、打印配置 | 查看全部订单和运单，创建寄件，管理渠道和规则 |
| 客户子账号 | 仓库或运营人员日常发货 | 查看授权订单，扫码校验，打印面单，创建售后 |
| 财务/管理账号 | 查询价格、费用、发票和历史记录 | 查看报价、发票、账单相关信息，通常不操作发货 |
| 售后/客服账号 | 处理问题订单和 ticket | 查看运单详情、创建和回复售后 ticket |

权限建议由后端控制，App 只根据接口返回的 `permissions` 和 `features` 展示功能入口。

## 3. 第一版核心模块

### 3.1 登录与扫码登录

基础功能：

- 邮箱/用户名/手机号 + 密码登录。
- token 自动续期。
- 退出登录。
- 获取当前用户信息、权限和可用功能。
- 支持扫码登录。
- 支持 Face ID、Touch ID 或 Android 生物识别，用于快速解锁 App 或确认敏感操作。

扫码登录建议流程：

1. Web 端或用户设置页面生成“用户登录二维码”。
2. 用户可以打印该二维码，贴在安全位置或随设备使用。
3. App 打开相机扫描二维码。
4. App 调用后端校验二维码并完成登录或换取登录挑战。
5. 后端返回 access token、refresh token、用户资料和权限。

安全建议：

- 打印二维码不应直接包含密码、access token 或 refresh token。
- 二维码建议只包含 `loginCode` 或 `qrToken`，由后端换取登录会话。
- 二维码应支持后台撤销、重新生成和禁用。
- 可选增加 PIN 码、设备绑定或首次登录确认，防止二维码被拍照后滥用。
- 后端应记录二维码登录的设备、时间、IP 和用户。

生物识别建议：

- iOS 使用 Face ID / Touch ID，Android 使用系统 BiometricPrompt。
- 生物识别只用于本机解锁，不应把人脸、指纹数据发送给 Smarty365 后端。
- 首次登录仍然需要密码或二维码登录，之后用户可选择开启生物识别快速登录。
- 开启生物识别时应绑定设备 ID，并允许用户在 Web 端或 App 内撤销已授权设备。
- 对打印登录二维码、重新生成二维码、查看取件码等敏感操作，可要求再次通过生物识别确认。

### 3.2 首页工作台

建议首页不是营销页，而是直接进入工作台。

核心入口：

- 扫码查单
- 新建寄件
- 查询寄件
- 报价查询
- 发票
- 退件包裹/Locker 取件
- 取件服务
- 店铺订单
- Print Pilot
- Ship Pilot
- 售后 ticket
- 最近订单/最近运单
- 待处理异常

首页可以根据权限显示不同入口，例如只有绑定了店铺订单权限的用户才显示 Shopify / 店铺订单模块。

### 3.3 新建寄件

功能：

- 新建寄件草稿。
- 选择或新增发件地址。
- 选择或新增收件地址。
- 填写包裹、重量、尺寸、品名、申报信息。
- 查询可用服务商和报价。
- 选择服务并创建运单。
- 生成面单。
- 调用打印。

移动端建议把新建寄件拆成短步骤，减少一个大表单：

1. 收发件信息
2. 包裹/商品信息
3. 报价与服务选择
4. 确认并生成面单
5. 打印或分享面单

### 3.4 查询寄件与运单详情

功能：

- 输入关键字查询：运单号、订单号、客户参考号、收件人、手机号。
- 在查询寄件功能内调用相机，扫描运单号、订单号、tracking number 或面单条码直接查询。
- 查看运单详情、订单详情、收发件信息、商品信息、面单、轨迹、费用、附件。
- 查看售后状态。
- 如果该运单有关联售后 ticket，可以一键进入 ticket。
- 支持重新打印面单。

扫码查单是移动端重点能力，应允许用户在首页或任何关键页面快速打开相机。相机不是一个单独孤立功能，而是应带着当前场景使用：

- 在查询寄件里扫码：优先查找运单、订单和 tracking number。
- 在售后模块里扫码：优先查找相关运单，并展示或创建售后 ticket。
- 在 Print Pilot 里扫码：优先识别订单并准备面单打印。
- 在 Ship Pilot 里扫码：先识别订单，再校验商品条码。
- 在补打面单里扫码：识别旧面单条码，快速打印同一张面单。

### 3.5 售后模块

功能：

- 创建售后 ticket。
- 查询售后 ticket 列表。
- 从运单详情进入相关 ticket。
- 回复 ticket。
- 上传照片、文件或截图。
- 查看处理状态和处理记录。

售后类型建议：

- `LABEL_ISSUE`：面单问题
- `DELIVERY_DELAY`：派送延误
- `PACKAGE_LOST`：包裹丢失
- `PACKAGE_DAMAGED`：包裹破损
- `ADDRESS_CHANGE`：地址修改
- `RETURN_REQUEST`：退件请求
- `BILLING_ISSUE`：账单问题
- `OTHER`：其他

### 3.6 报价查询

功能：

- 输入国家、邮编、重量、尺寸、包裹数量。
- 查询可用服务商和服务。
- 展示价格、预计时效、限制条件、附加费说明。
- 支持从报价创建寄件。
- 支持保存常用报价条件。

报价结果建议包含：

- 服务商
- 服务名称
- 价格和币种
- 预计时效
- 是否可追踪
- 是否支持退件
- 是否需要清关资料
- 是否支持打印面单

### 3.7 发票

发票功能建议作为客户财务相关的轻量入口，第一版以查询、转发、分享和打印为主，不建议在移动端做复杂财务报表。

功能：

- 查看发票列表。
- 按状态、日期、币种、金额范围筛选。
- 查看发票详情。
- 预览发票 PDF。
- 转发或分享发票 PDF。
- 调用 AirPrint、Android 打印或蓝牙打印机打印发票。
- 查看发票对应的运单、订单或账单明细。
- 对发票问题创建售后 ticket。

发票状态建议：

- `DRAFT`：草稿
- `PENDING`：待开票
- `ISSUED`：已开票
- `PAID`：已支付
- `VOIDED`：已作废
- `OVERDUE`：已逾期

### 3.8 退件包裹与 Locker 自助取件

当客户包裹遇到退件时，部分服务商会把包裹退到 Smarty365 仓库。移动端建议提供“退件包裹”页面，让客户看到哪些包裹已经到仓、可取，并使用取件码到 locker 取件。

第一版功能：

- 查看退件包裹列表。
- 查看退件包裹详情。
- 显示退件原因、原运单、服务商 tracking number。
- 显示包裹是否已到 Smarty365 仓库。
- 包裹可取时显示取件码。
- 显示 locker 位置、开放时间和取件说明。
- 支持取件码二维码，便于现场扫码开柜或人工核验。
- 取件完成后显示领取记录。

提醒相关：

- 到仓提醒。
- 可取提醒。
- 取件码即将过期提醒。

退件包裹状态建议：

- `RETURN_CREATED`：退件已创建
- `IN_TRANSIT_TO_WAREHOUSE`：退回仓库途中
- `ARRIVED_AT_WAREHOUSE`：已到 Smarty365 仓库
- `READY_FOR_PICKUP`：可取件
- `PICKED_UP`：已取走
- `EXPIRED`：取件码已过期
- `DISPOSED`：已处理

### 3.9 取件服务

取件服务是独立模块，不只属于退件包裹。它可以用于客户预约到仓自取、预约上门取件、预约货车取件，以及未来查看取件车辆位置。

第一版可先预留入口和接口，不一定放进 MVP。

功能：

- 创建取件预约。
- 选择取件方式：自取、locker 自助取件、货车取件、快递/司机取件。
- 选择预约时间段。
- 查看预约状态。
- 取消或改约。
- 未来查看取件货车位置和预计到达时间。

取件服务可以关联退件包裹，也可以关联普通包裹、批量包裹或客户地址。

取件预约状态建议：

- `REQUESTED`：已提交
- `CONFIRMED`：已确认
- `VEHICLE_ASSIGNED`：已分配车辆
- `EN_ROUTE`：取件车辆途中
- `ARRIVED`：车辆已到达
- `COMPLETED`：已完成
- `CANCELLED`：已取消

### 3.10 店铺订单

店铺订单是客户连接的第三方销售渠道订单，例如 Shopify。移动端建议提供一个轻量但高频的订单工作流。

功能：

- 查看已连接店铺列表。
- 查看店铺订单列表。
- 按店铺、状态、时间、订单号筛选。
- 订单详情：买家、地址、商品、数量、订单金额、履约状态。
- 同步单个订单。
- 将订单转换为 Smarty365 寄件。
- 查看订单对应的运单和面单。

订单来源建议：

- `SHOPIFY`
- `AMAZON`
- `EBAY`
- `WOOCOMMERCE`
- `MANUAL`
- `OTHER`

### 3.11 Copilot

Copilot 建议作为店铺订单和打印流程的智能工作台，第一版重点做两个移动优化能力：Print Pilot 和 Ship Pilot。

#### Print Pilot

目标：扫描订单号后，系统根据匹配规则自动选择服务商和服务，生成或获取对应面单，并调用打印。

流程：

1. 用户进入 Print Pilot。
2. App 打开相机，扫描订单号、条码或二维码。
3. 后端解析订单并加载订单信息。
4. 后端根据规则匹配服务商、服务、包裹规则和面单模板。
5. 如果订单还没有运单，则创建寄件并生成面单。
6. 如果订单已有面单，则直接获取可打印文件。
7. App 弹出打印确认。
8. 用户选择 AirPrint 或蓝牙打印机打印。

规则匹配建议放在后端，App 不应本地硬编码复杂规则。

#### Ship Pilot

目标：扫描订单号后进行发货校验。用户逐个扫描商品条码，确认订单内商品都被正确拣货。最后一件商品扫描完成后，自动生成或打印运单。

流程：

1. 用户进入 Ship Pilot。
2. 扫描订单号。
3. App 展示订单内所有商品、SKU、数量和待扫描数量。
4. 用户扫描商品条码。
5. 后端校验条码是否属于该订单、数量是否超扫。
6. App 实时更新每个商品的扫描完成状态。
7. 所有商品扫描完成后，自动触发生成运单或打印面单。
8. 如果发现错扫、少扫、超扫，App 直接提示并阻止完成发货。

移动端优化点：

- 扫描成功后自动聚焦下一件商品。
- 支持连续扫描。
- 错扫时使用声音、震动和明显提示。
- 支持撤销上一扫。
- 支持手动调整，但需要权限控制和操作记录。

### 3.12 打印能力

打印是移动端关键能力，建议作为独立服务能力设计，而不是散落在各个页面里。

支持方式：

- iOS AirPrint。
- Android 系统打印。
- 蓝牙标签打印机。
- 可选：Wi-Fi 打印机。
- 可选：云打印或 Web 端打印代理。

打印对象：

- 面单 label。
- 面单补打 label reprint。
- 装箱单 packing slip。
- 商品拣货单 pick list。
- 用户登录二维码。

打印格式建议：

- `PDF`
- `ZPL`
- `PNG`

App 需要记录最近使用的打印机、纸张尺寸、打印格式和份数。

典型补打场景：

- 用户发现面单破损、模糊、贴错或丢失。
- 进入“补打面单”功能，App 调用相机扫描旧面单上的条码或 tracking number。
- 后端识别对应运单和 label。
- App 显示面单摘要，用户确认后调用 AirPrint、Android 打印或蓝牙打印。
- 后端记录补打次数、操作人、设备和原因。

### 3.13 设置

功能：

- 当前用户信息。
- 打印用户二维码。
- 重新生成或撤销登录二维码。
- 管理常用打印机。
- 设置默认打印方式。
- 开启或关闭 Face ID / Touch ID / Android 生物识别。
- 管理已授权设备。
- 清理缓存。
- 切换语言。
- 查看 App 版本。
- 退出登录。

### 3.14 相机与智能识别

移动端相机应作为全局输入工具，而不只是扫码工具。很多页面都可以调用相机来减少手动输入。

典型场景：

- 新建寄件时，扫描或拍摄客户 reference、采购单号、箱号、面单号，并自动填入对应字段。
- 填写地址时，拍摄地址标签、包裹标签、名片或纸质单据，识别姓名、电话、国家、邮编、城市和街道。
- 查询寄件时，扫描运单号、tracking number、订单号或面单条码。
- 售后模块中，拍摄破损照片、面单照片、包裹照片，并自动关联到 ticket。
- 发票模块中，扫描发票号或拍摄发票文件，快速查找对应发票。
- 退件包裹中，扫描取件码、tracking number 或 locker 二维码。
- Ship Pilot 中，连续扫描商品条码做发货校验。

识别方式建议：

- 条码/二维码识别可以优先在 App 本地完成，速度更快。
- 地址、reference、单据文字识别可以使用 OCR，复杂识别结果交给后端做结构化解析。
- App 应允许用户确认和修改识别结果，不能直接把 OCR 结果当成最终正确数据。
- 识别结果应返回置信度，低置信度字段需要明显提示用户检查。

## 4. Mobile API 设计原则

- App 使用专用 mobile API，不直接调用 Web 后台接口。
- 所有接口统一放在 `/mobile/v1` 下，后续通过 `/mobile/v2` 做破坏性升级。
- 移动端接口应返回移动端需要的轻量数据，不直接返回 Web 端大对象。
- 扫码解析、服务匹配、Copilot 规则、发货校验应由后端处理。
- 所有列表接口必须支持分页。
- 所有写操作必须支持幂等，避免重复创建寄件、重复生成面单或重复打印记录。
- 所有时间统一使用 ISO 8601，例如 `2026-05-28T10:30:00Z`。
- 状态和类型使用稳定枚举值，不直接依赖中文显示文案。

## 5. 通用请求约定

### 5.1 Header

```http
Authorization: Bearer <access_token>
X-Device-Id: <device_id>
X-App-Platform: ios | android
X-App-Version: 1.0.0
X-Locale: zh-CN
X-Timezone: Asia/Shanghai
Idempotency-Key: <uuid>
```

`Idempotency-Key` 只要求写操作携带，例如创建寄件、创建 ticket、生成面单、发起打印。

### 5.2 通用成功响应

```json
{
  "success": true,
  "data": {},
  "requestId": "req_123456"
}
```

### 5.3 通用失败响应

```json
{
  "success": false,
  "error": {
    "code": "ORDER_NOT_FOUND",
    "message": "Order not found",
    "details": {}
  },
  "requestId": "req_123456"
}
```

### 5.4 分页响应

```json
{
  "success": true,
  "data": {
    "items": [],
    "page": 1,
    "pageSize": 20,
    "total": 128,
    "hasMore": true
  },
  "requestId": "req_123456"
}
```

## 6. API Endpoint 初稿

### 6.1 Auth 与二维码登录

#### 普通登录

`POST /mobile/v1/auth/login`

Request:

```json
{
  "account": "customer@example.com",
  "password": "password",
  "deviceId": "device_abc",
  "platform": "ios"
}
```

#### 扫码登录

`POST /mobile/v1/auth/qr-login`

Request:

```json
{
  "qrToken": "qr_login_token",
  "deviceId": "device_abc",
  "platform": "ios",
  "pin": "optional_pin"
}
```

Response data:

```json
{
  "accessToken": "access_token",
  "refreshToken": "refresh_token",
  "expiresIn": 3600,
  "user": {
    "id": "user_001",
    "name": "Customer User",
    "accountType": "CUSTOMER_SUB_ACCOUNT",
    "customerId": "cus_001",
    "permissions": ["shipment:create", "shipment:read", "order:read", "print:label"],
    "features": ["SHIPMENTS", "STORE_ORDERS", "PRINT_PILOT", "SHIP_PILOT", "INVOICES", "RETURN_PACKAGES", "BIOMETRIC_UNLOCK", "CAMERA_RECOGNITION"]
  }
}
```

#### 获取当前用户

`GET /mobile/v1/me`

#### 刷新 token

`POST /mobile/v1/auth/refresh`

#### 退出登录

`POST /mobile/v1/auth/logout`

#### 绑定生物识别设备

`POST /mobile/v1/auth/biometric-devices`

Request:

```json
{
  "deviceId": "device_abc",
  "platform": "ios",
  "biometricType": "FACE_ID",
  "deviceName": "iPhone 15"
}
```

说明：后端只记录该设备允许使用本机生物识别解锁，不接收人脸或指纹数据。

#### 解绑生物识别设备

`DELETE /mobile/v1/auth/biometric-devices/{deviceId}`

### 6.2 用户二维码

#### 获取用户登录二维码

`GET /mobile/v1/me/login-qr-code`

Response data:

```json
{
  "qrToken": "qr_login_token",
  "qrImageUrl": "https://example.com/qr/user_001.png",
  "status": "ACTIVE",
  "requiresPin": true,
  "createdAt": "2026-05-28T10:30:00Z"
}
```

#### 重新生成用户登录二维码

`POST /mobile/v1/me/login-qr-code/regenerate`

#### 撤销用户登录二维码

`POST /mobile/v1/me/login-qr-code/revoke`

### 6.3 工作台

#### 获取首页数据

`GET /mobile/v1/dashboard`

Response data:

```json
{
  "counters": {
    "todayShipments": 12,
    "pendingStoreOrders": 36,
    "openTickets": 3,
    "unprintedLabels": 8,
    "pendingInvoices": 2,
    "readyForPickupReturns": 1
  },
  "quickActions": [
    "SCAN",
    "CREATE_SHIPMENT",
    "SHIPMENT_SEARCH",
    "QUOTE",
    "INVOICES",
    "RETURN_PACKAGES",
    "PICKUP_SERVICE",
    "PRINT_PILOT",
    "SHIP_PILOT"
  ],
  "recentItems": [
    {
      "type": "SHIPMENT",
      "id": "shp_001",
      "displayNo": "S365000001",
      "status": "IN_TRANSIT",
      "updatedAt": "2026-05-28T10:30:00Z"
    }
  ]
}
```

### 6.4 扫码解析

#### 解析扫码内容

`POST /mobile/v1/scan/resolve`

Request:

```json
{
  "code": "S365000001",
  "context": "GLOBAL"
}
```

Response data:

```json
{
  "objectType": "SHIPMENT",
  "objectId": "shp_001",
  "displayNo": "S365000001",
  "suggestedAction": "OPEN_SHIPMENT_DETAIL",
  "related": {
    "openTicketCount": 1,
    "latestTicketId": "ticket_001"
  }
}
```

`objectType` 建议支持：

- `SHIPMENT`
- `STORE_ORDER`
- `PRODUCT`
- `LABEL`
- `TICKET`
- `INVOICE`
- `RETURN_PACKAGE`
- `PICKUP_CODE`
- `LOGIN_QR`
- `UNKNOWN`

`context` 建议支持：

- `GLOBAL`：首页或全局扫码，后端返回最合适的跳转动作。
- `SHIPMENT_SEARCH`：寄件查询，优先匹配运单、订单、tracking number。
- `TICKET_SEARCH`：售后模块，优先匹配运单和售后 ticket。
- `PRINT_PILOT`：Print Pilot，优先匹配店铺订单并准备打印。
- `SHIP_PILOT_ORDER`：Ship Pilot 订单扫描阶段，优先匹配店铺订单。
- `SHIP_PILOT_ITEM`：Ship Pilot 商品扫描阶段，优先匹配商品条码。
- `LABEL_REPRINT`：补打面单，优先匹配已有面单、运单或 tracking number。
- `LOGIN`：扫码登录，优先匹配登录二维码。

不同功能内调用相机时，App 应传入不同 `context`。这样同一个条码在不同场景下可以得到不同的处理建议，例如在“查询寄件”中打开运单详情，在“补打面单”中直接准备打印。

### 6.5 相机 OCR 与智能识别

#### 创建识别任务

`POST /mobile/v1/camera/recognitions`

Request:

```json
{
  "recognitionType": "ADDRESS",
  "imageAttachmentId": "att_001",
  "context": {
    "targetForm": "CREATE_SHIPMENT",
    "targetField": "consigneeAddress"
  }
}
```

Response data:

```json
{
  "recognitionId": "rec_001",
  "recognitionType": "ADDRESS",
  "status": "COMPLETED",
  "fields": {
    "name": {
      "value": "John Smith",
      "confidence": 0.92
    },
    "phone": {
      "value": "+33100000000",
      "confidence": 0.88
    },
    "country": {
      "value": "FR",
      "confidence": 0.95
    },
    "postalCode": {
      "value": "75001",
      "confidence": 0.9
    },
    "city": {
      "value": "Paris",
      "confidence": 0.9
    },
    "address1": {
      "value": "1 Rue Example",
      "confidence": 0.84
    }
  },
  "requiresReview": true
}
```

`recognitionType` 建议支持：

- `REFERENCE`：reference、采购单号、客户单号等。
- `ADDRESS`：收发件地址。
- `TRACKING_NUMBER`：tracking number 或运单号。
- `INVOICE_NO`：发票号。
- `PRODUCT_BARCODE`：商品条码。
- `DOCUMENT`：通用单据。

识别结果只能用于辅助填充，App 需要让用户确认后再写入表单或提交。

### 6.6 新建寄件

#### 创建寄件草稿

`POST /mobile/v1/shipments/drafts`

Request:

```json
{
  "source": "MOBILE",
  "shipperAddressId": "addr_001",
  "consignee": {
    "name": "John Smith",
    "phone": "+33100000000",
    "country": "FR",
    "postalCode": "75001",
    "city": "Paris",
    "address1": "1 Rue Example"
  },
  "parcels": [
    {
      "weight": { "value": 1.2, "unit": "KG" },
      "length": { "value": 20, "unit": "CM" },
      "width": { "value": 15, "unit": "CM" },
      "height": { "value": 10, "unit": "CM" }
    }
  ],
  "items": [
    {
      "name": "T-shirt",
      "sku": "SKU001",
      "quantity": 1,
      "unitValue": { "amount": 20, "currency": "EUR" }
    }
  ]
}
```

#### 获取寄件草稿

`GET /mobile/v1/shipments/drafts/{draftId}`

#### 更新寄件草稿

`PATCH /mobile/v1/shipments/drafts/{draftId}`

#### 从草稿确认创建运单

`POST /mobile/v1/shipments/drafts/{draftId}/confirm`

Request:

```json
{
  "serviceId": "svc_001",
  "printAfterCreate": false
}
```

### 6.7 寄件查询与详情

#### 寄件列表/搜索

`GET /mobile/v1/shipments?keyword=S365000001&status=IN_TRANSIT&page=1&pageSize=20`

#### 寄件详情

`GET /mobile/v1/shipments/{shipmentId}`

Response data:

```json
{
  "id": "shp_001",
  "shipmentNo": "S365000001",
  "orderNo": "SHOPIFY-1001",
  "status": "IN_TRANSIT",
  "statusText": "运输中",
  "carrierName": "Carrier A",
  "serviceName": "Express",
  "trackingNo": "TRK123456",
  "labelStatus": "GENERATED",
  "storeOrderId": "ord_001",
  "openTickets": [
    {
      "id": "ticket_001",
      "ticketNo": "CS000001",
      "status": "OPEN",
      "title": "Address issue"
    }
  ]
}
```

#### 运单轨迹

`GET /mobile/v1/shipments/{shipmentId}/tracking-events`

#### 获取面单

`GET /mobile/v1/shipments/{shipmentId}/label`

Response data:

```json
{
  "labelId": "label_001",
  "format": "PDF",
  "paperSize": "4X6",
  "url": "https://example.com/labels/label_001.pdf"
}
```

#### 重新生成面单

`POST /mobile/v1/shipments/{shipmentId}/label/regenerate`

### 6.8 报价

#### 查询报价

`POST /mobile/v1/quotes`

Request:

```json
{
  "origin": {
    "country": "CN",
    "postalCode": "200000"
  },
  "destination": {
    "country": "FR",
    "postalCode": "75001"
  },
  "parcels": [
    {
      "weight": { "value": 1.2, "unit": "KG" },
      "length": { "value": 20, "unit": "CM" },
      "width": { "value": 15, "unit": "CM" },
      "height": { "value": 10, "unit": "CM" }
    }
  ]
}
```

Response item:

```json
{
  "quoteId": "quote_001",
  "serviceId": "svc_001",
  "carrierName": "Carrier A",
  "serviceName": "Express",
  "price": {
    "amount": 12.5,
    "currency": "EUR"
  },
  "estimatedDays": "3-5",
  "supportsTracking": true,
  "supportsLabelPrint": true
}
```

### 6.9 店铺订单

#### 店铺列表

`GET /mobile/v1/stores`

#### 店铺订单列表

`GET /mobile/v1/store-orders?storeId=store_001&status=UNFULFILLED&page=1&pageSize=20`

#### 店铺订单详情

`GET /mobile/v1/store-orders/{orderId}`

Response data:

```json
{
  "id": "ord_001",
  "source": "SHOPIFY",
  "storeId": "store_001",
  "orderNo": "SHOPIFY-1001",
  "fulfillmentStatus": "UNFULFILLED",
  "buyerName": "John Smith",
  "shippingAddress": {
    "country": "FR",
    "postalCode": "75001",
    "city": "Paris",
    "address1": "1 Rue Example"
  },
  "items": [
    {
      "id": "item_001",
      "sku": "SKU001",
      "barcode": "BARCODE001",
      "name": "T-shirt",
      "quantity": 2,
      "scannedQuantity": 0
    }
  ],
  "shipmentId": null,
  "labelId": null
}
```

#### 同步店铺订单

`POST /mobile/v1/store-orders/{orderId}/sync`

#### 从店铺订单创建寄件

`POST /mobile/v1/store-orders/{orderId}/create-shipment`

### 6.10 Print Pilot

#### 扫描订单并准备打印

`POST /mobile/v1/copilot/print-pilot/prepare`

Request:

```json
{
  "code": "SHOPIFY-1001",
  "printerProfileId": "printer_profile_001",
  "autoCreateShipment": true
}
```

Response data:

```json
{
  "orderId": "ord_001",
  "orderNo": "SHOPIFY-1001",
  "matchedRuleId": "rule_001",
  "shipmentId": "shp_001",
  "label": {
    "labelId": "label_001",
    "format": "PDF",
    "paperSize": "4X6",
    "url": "https://example.com/labels/label_001.pdf"
  },
  "printRecommended": true,
  "warnings": []
}
```

#### 确认打印记录

`POST /mobile/v1/copilot/print-pilot/print-confirm`

Request:

```json
{
  "labelId": "label_001",
  "printerId": "printer_001",
  "printMethod": "AIRPRINT",
  "copies": 1,
  "result": "SUCCESS"
}
```

### 6.11 Ship Pilot

#### 开始发货校验

`POST /mobile/v1/copilot/ship-pilot/sessions`

Request:

```json
{
  "code": "SHOPIFY-1001"
}
```

Response data:

```json
{
  "sessionId": "ship_session_001",
  "orderId": "ord_001",
  "orderNo": "SHOPIFY-1001",
  "items": [
    {
      "orderItemId": "item_001",
      "sku": "SKU001",
      "barcode": "BARCODE001",
      "name": "T-shirt",
      "requiredQuantity": 2,
      "scannedQuantity": 0,
      "status": "PENDING"
    }
  ],
  "status": "IN_PROGRESS"
}
```

#### 扫描商品条码

`POST /mobile/v1/copilot/ship-pilot/sessions/{sessionId}/scan-item`

Request:

```json
{
  "barcode": "BARCODE001"
}
```

Response data:

```json
{
  "scanResult": "MATCHED",
  "message": "Item matched",
  "completed": false,
  "items": [
    {
      "orderItemId": "item_001",
      "requiredQuantity": 2,
      "scannedQuantity": 1,
      "status": "PARTIAL"
    }
  ]
}
```

#### 完成发货校验并生成/打印面单

`POST /mobile/v1/copilot/ship-pilot/sessions/{sessionId}/complete`

Request:

```json
{
  "autoPrint": true,
  "printerProfileId": "printer_profile_001"
}
```

### 6.12 打印

#### 打印机配置列表

`GET /mobile/v1/printing/printer-profiles`

#### 保存打印机配置

`POST /mobile/v1/printing/printer-profiles`

Request:

```json
{
  "name": "Warehouse Label Printer",
  "printMethod": "BLUETOOTH",
  "paperSize": "4X6",
  "labelFormat": "ZPL",
  "deviceInfo": {
    "bluetoothName": "Printer-001",
    "bluetoothMac": "00:11:22:33:44:55"
  }
}
```

#### 创建打印任务

`POST /mobile/v1/printing/jobs`

Request:

```json
{
  "objectType": "LABEL",
  "objectId": "label_001",
  "printerProfileId": "printer_profile_001",
  "copies": 1
}
```

#### 扫描面单条码准备补打

`POST /mobile/v1/printing/label-reprint/prepare`

Request:

```json
{
  "code": "TRK123456",
  "printerProfileId": "printer_profile_001",
  "reason": "LABEL_DAMAGED"
}
```

Response data:

```json
{
  "shipmentId": "shp_001",
  "shipmentNo": "S365000001",
  "trackingNo": "TRK123456",
  "label": {
    "labelId": "label_001",
    "format": "PDF",
    "paperSize": "4X6",
    "url": "https://example.com/labels/label_001.pdf"
  },
  "canReprint": true,
  "warnings": []
}
```

补打原因建议：

- `LABEL_DAMAGED`：面单损坏
- `LABEL_BLURRY`：面单模糊
- `LABEL_LOST`：面单丢失
- `WRONG_PRINTER`：打印机选择错误
- `OTHER`：其他

#### 更新打印结果

`POST /mobile/v1/printing/jobs/{printJobId}/result`

Request:

```json
{
  "status": "SUCCESS",
  "message": "Printed via AirPrint"
}
```

### 6.13 发票

#### 发票列表

`GET /mobile/v1/invoices?status=ISSUED&dateFrom=2026-05-01&dateTo=2026-05-31&page=1&pageSize=20`

Response item:

```json
{
  "id": "inv_001",
  "invoiceNo": "INV-202605-001",
  "status": "ISSUED",
  "issueDate": "2026-05-28",
  "dueDate": "2026-06-12",
  "amount": {
    "amount": 128.5,
    "currency": "EUR"
  },
  "pdfUrl": "https://example.com/invoices/inv_001.pdf"
}
```

#### 发票详情

`GET /mobile/v1/invoices/{invoiceId}`

Response data:

```json
{
  "id": "inv_001",
  "invoiceNo": "INV-202605-001",
  "status": "ISSUED",
  "issueDate": "2026-05-28",
  "billingName": "Customer Company",
  "amount": {
    "amount": 128.5,
    "currency": "EUR"
  },
  "lineItems": [
    {
      "description": "Shipping fee",
      "shipmentId": "shp_001",
      "shipmentNo": "S365000001",
      "amount": {
        "amount": 12.5,
        "currency": "EUR"
      }
    }
  ],
  "pdfUrl": "https://example.com/invoices/inv_001.pdf"
}
```

#### 转发或分享发票

`POST /mobile/v1/invoices/{invoiceId}/share`

Request:

```json
{
  "shareMethod": "EMAIL",
  "to": ["finance@example.com"],
  "message": "Please see attached invoice"
}
```

#### 获取发票 PDF

`GET /mobile/v1/invoices/{invoiceId}/pdf`

#### 创建发票打印任务

`POST /mobile/v1/invoices/{invoiceId}/print`

Request:

```json
{
  "printerProfileId": "printer_profile_001",
  "printMethod": "AIRPRINT",
  "copies": 1
}
```

### 6.14 退件包裹与 Locker 自助取件

#### 退件包裹列表

`GET /mobile/v1/return-packages?status=READY_FOR_PICKUP&page=1&pageSize=20`

Response item:

```json
{
  "id": "ret_001",
  "returnNo": "RET202605280001",
  "originalShipmentId": "shp_001",
  "originalShipmentNo": "S365000001",
  "trackingNo": "TRK123456",
  "status": "READY_FOR_PICKUP",
  "statusText": "可取件",
  "warehouseName": "Smarty365 Paris Warehouse",
  "lockerName": "Locker A",
  "pickupCodeMasked": "****56",
  "readyAt": "2026-05-28T10:30:00Z",
  "pickupDeadline": "2026-06-04T18:00:00Z"
}
```

#### 退件包裹详情

`GET /mobile/v1/return-packages/{returnPackageId}`

Response data:

```json
{
  "id": "ret_001",
  "returnNo": "RET202605280001",
  "originalShipmentId": "shp_001",
  "originalShipmentNo": "S365000001",
  "trackingNo": "TRK123456",
  "returnReason": "Carrier returned to sender",
  "status": "READY_FOR_PICKUP",
  "warehouse": {
    "name": "Smarty365 Paris Warehouse",
    "address": "Paris...",
    "openingHours": "Mon-Fri 09:00-18:00"
  },
  "locker": {
    "lockerId": "locker_001",
    "name": "Locker A",
    "slotNo": "A-12"
  },
  "pickupCode": {
    "code": "123456",
    "qrCodeUrl": "https://example.com/returns/ret_001/pickup-qr.png",
    "expiresAt": "2026-06-04T18:00:00Z"
  }
}
```

#### 获取取件码

`GET /mobile/v1/return-packages/{returnPackageId}/pickup-code`

### 6.15 取件服务

#### 创建取件预约

`POST /mobile/v1/pickup-requests`

Request:

```json
{
  "pickupMethod": "VEHICLE_PICKUP",
  "relatedObjectType": "RETURN_PACKAGE",
  "relatedObjectIds": ["ret_001"],
  "pickupAddressId": "addr_001",
  "scheduledTimeFrom": "2026-05-29T09:00:00Z",
  "scheduledTimeTo": "2026-05-29T10:00:00Z",
  "remark": "Please call before arrival"
}
```

Response data:

```json
{
  "pickupRequestId": "pickup_req_001",
  "status": "REQUESTED",
  "pickupMethod": "VEHICLE_PICKUP",
  "scheduledTimeFrom": "2026-05-29T09:00:00Z",
  "scheduledTimeTo": "2026-05-29T10:00:00Z"
}
```

#### 取件预约列表

`GET /mobile/v1/pickup-requests?status=CONFIRMED&page=1&pageSize=20`

#### 取件预约详情

`GET /mobile/v1/pickup-requests/{pickupRequestId}`

#### 修改取件预约

`PATCH /mobile/v1/pickup-requests/{pickupRequestId}`

#### 取消取件预约

`POST /mobile/v1/pickup-requests/{pickupRequestId}/cancel`

#### 查询取件货车位置

`GET /mobile/v1/pickup-requests/{pickupRequestId}/vehicle-location`

Response data:

```json
{
  "vehicleId": "vehicle_001",
  "status": "EN_ROUTE",
  "location": {
    "lat": 48.8566,
    "lng": 2.3522,
    "updatedAt": "2026-05-28T10:30:00Z"
  },
  "estimatedArrivalAt": "2026-05-28T11:10:00Z"
}
```

### 6.16 售后 Ticket

#### 售后列表

`GET /mobile/v1/tickets?status=OPEN&page=1&pageSize=20`

#### 售后详情

`GET /mobile/v1/tickets/{ticketId}`

#### 创建售后

`POST /mobile/v1/tickets`

Request:

```json
{
  "relatedObjectType": "SHIPMENT",
  "relatedObjectId": "shp_001",
  "type": "DELIVERY_DELAY",
  "title": "Delivery delayed",
  "description": "Customer reported delayed delivery",
  "attachmentIds": ["att_001"]
}
```

#### 回复售后

`POST /mobile/v1/tickets/{ticketId}/messages`

Request:

```json
{
  "message": "Please check the latest tracking update.",
  "attachmentIds": []
}
```

### 6.17 附件

#### 创建上传凭证

`POST /mobile/v1/attachments/upload-token`

Request:

```json
{
  "fileName": "photo.jpg",
  "contentType": "image/jpeg",
  "size": 1024000,
  "type": "PHOTO",
  "relatedObjectType": "TICKET",
  "relatedObjectId": "ticket_001"
}
```

#### 确认上传完成

`POST /mobile/v1/attachments/{attachmentId}/complete`

## 7. 关键状态与枚举

### 7.1 运单状态

- `DRAFT`：草稿
- `CREATED`：已创建
- `LABEL_GENERATED`：已生成面单
- `PICKED_UP`：已揽收
- `IN_TRANSIT`：运输中
- `OUT_FOR_DELIVERY`：派送中
- `DELIVERED`：已签收
- `EXCEPTION`：异常
- `CANCELLED`：已取消

### 7.2 店铺订单状态

- `UNFULFILLED`：未发货
- `PARTIALLY_FULFILLED`：部分发货
- `FULFILLED`：已发货
- `CANCELLED`：已取消
- `ON_HOLD`：暂停处理

### 7.3 Ship Pilot 扫描结果

- `MATCHED`：匹配成功
- `WRONG_ITEM`：商品不属于该订单
- `OVER_SCANNED`：扫描数量超过订单数量
- `UNKNOWN_BARCODE`：未知条码
- `ALREADY_COMPLETED`：该订单已完成校验

### 7.4 打印方式

- `AIRPRINT`
- `ANDROID_PRINT`
- `BLUETOOTH`
- `WIFI`
- `CLOUD_PRINT`

### 7.5 发票状态

- `DRAFT`：草稿
- `PENDING`：待开票
- `ISSUED`：已开票
- `PAID`：已支付
- `VOIDED`：已作废
- `OVERDUE`：已逾期

### 7.6 退件包裹状态

- `RETURN_CREATED`：退件已创建
- `IN_TRANSIT_TO_WAREHOUSE`：退回仓库途中
- `ARRIVED_AT_WAREHOUSE`：已到 Smarty365 仓库
- `READY_FOR_PICKUP`：可取件
- `PICKED_UP`：已取走
- `EXPIRED`：取件码已过期
- `DISPOSED`：已处理

### 7.7 取件预约状态

- `REQUESTED`：已提交
- `CONFIRMED`：已确认
- `VEHICLE_ASSIGNED`：已分配车辆
- `EN_ROUTE`：取件车辆途中
- `ARRIVED`：车辆已到达
- `COMPLETED`：已完成
- `CANCELLED`：已取消

### 7.8 取件方式

- `SELF_PICKUP`：客户自取
- `LOCKER_PICKUP`：locker 自助取件
- `VEHICLE_PICKUP`：预约货车取件
- `COURIER_PICKUP`：快递/司机取件

## 8. App Mock 开发建议

在 mobile API 正式完成前，App 可以先按以下方式开发：

- 建立 `ApiClient` 接口，页面不要直接依赖真实 HTTP 请求。
- 建立 `MockApiClient`，返回上面约定的数据结构。
- 先把扫码、订单详情、Ship Pilot、Print Pilot、打印结果做成可交互 mock。
- 发票和退件包裹可以先做列表、详情、转发/打印、取件码展示的 mock。
- 相机识别可以先用 mock 返回 reference、地址、发票号等结构化结果。
- 所有页面先按真实接口字段命名开发。
- 状态枚举、错误码、分页结构提前固定。
- 后续接真实接口时，只替换数据源和认证逻辑。

建议 App 内部保留以下层次：

```text
UI Screen
-> ViewModel / Controller
-> UseCase / Service
-> Repository
-> ApiClient
```

## 9. 离线与弱网策略

第一版至少考虑：

- 最近查询的订单、运单、ticket 可以缓存。
- Ship Pilot 扫描过程需要本地暂存，避免页面关闭后丢失。
- 打印失败需要允许重新打印。
- 创建寄件、生成面单、完成发货校验必须使用幂等键。
- 蓝牙打印失败时，应保留面单并允许用户切换打印方式。
- 退件包裹取件码可以缓存展示，但每次开柜或核验前应尽量重新校验有效性。

## 10. 安全与权限

- access token 不应长期有效，使用 access token + refresh token。
- 二维码登录必须可撤销、可重新生成、可审计。
- 打印二维码不要直接包含用户密码或长期有效 token。
- 后端必须按客户、店铺、用户角色过滤数据。
- Copilot 规则匹配和发货校验必须由后端做最终判断。
- 所有创建寄件、生成面单、打印、发货校验完成动作都要记录操作人和设备信息。
- 取件码和 locker 开柜能力必须可过期、可撤销、可审计，避免截图长期流转造成风险。

## 11. 第一阶段 MVP 建议范围

建议第一阶段先做：

- 登录、扫码登录。
- 用户设置页打印/管理登录二维码。
- 首页工作台。
- 扫码查单。
- 新建寄件。
- 查询寄件与运单详情。
- 售后 ticket 查看、创建、回复。
- 报价查询。
- 发票列表、详情、转发、打印。
- Face ID / Touch ID / Android 生物识别快速解锁。
- 相机识别 reference、地址、发票号等常用字段。
- 退件包裹列表、详情、取件码。
- 店铺订单列表与详情。
- Print Pilot。
- Ship Pilot。
- AirPrint / Android 系统打印。
- 蓝牙打印机可以作为第一版增强项，如果设备型号已经明确，也可以提前做。

建议第二阶段再做：

- 多平台店铺深度管理。
- 更复杂的 Copilot 规则编辑。
- 完整离线发货。
- 云打印。
- 账单、报表和更复杂的财务功能。
- 取件服务预约。
- 取件服务货车位置查询。
- 多语言完整适配。

## 12. 待确认问题

需要产品、App、后端一起确认：

- 第一版 App 主要给客户主账号用，还是仓库发货子账号用？
- 二维码登录是否需要 PIN 码或设备绑定？
- 用户二维码是长期有效，还是可以设置有效期？
- 扫码查单要支持哪些码：运单号、订单号、服务商 tracking number、商品条码、面单条码？
- 店铺订单第一版只做 Shopify，还是要预留 Amazon/eBay 等渠道？
- Print Pilot 的匹配规则现在 Web 端如何配置，移动端是否只执行不编辑？
- Ship Pilot 最后一件商品扫描完成后，是自动创建运单，还是只自动打印已生成面单？
- 面单格式第一版是 PDF 为主，还是必须支持 ZPL？
- 蓝牙打印机是否已有指定型号？
- 售后 ticket 是否使用现有 Web 端 ticket 系统？
- 报价查询是否允许未登录用户使用，还是必须登录后才能查？
- 发票功能第一版支持哪些动作：查看、转发、系统分享、AirPrint/Android 打印、蓝牙打印？
- 发票数据来自现有账单系统，还是需要新的 mobile invoice API 聚合？
- 生物识别第一版用于快速解锁，还是也用于确认敏感操作？
- 相机 OCR 第一版先支持哪些场景：reference、地址、发票号、单据、商品条码？
- OCR 识别在 App 本地完成，还是上传图片由后端识别和结构化？
- 退件包裹是否已经有现成的退件状态和仓库入库状态？
- locker 是否已有供应商或设备 API？
- 取件码是 Smarty365 系统生成，还是 locker 系统生成？
- 取件服务是否第一版只预留，还是要支持预约取件？
- 取件货车位置查询是否有现成车辆定位数据源？

## 13. 建议下一步

1. 先确认第一版是“客户移动 App”，还是还要包含内部司机/仓库操作端。
2. 确认 MVP 是否以 Print Pilot / Ship Pilot 为核心卖点。
3. 确认二维码登录的安全策略。
4. 确认第一版打印方式：AirPrint、Android 系统打印、蓝牙打印的优先级。
5. 把本文档中 API endpoint 转成 OpenAPI/Swagger。
6. App 端按 OpenAPI 先做 mock 开发，后端按同一份 contract 开发 mobile API。
