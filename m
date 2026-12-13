Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC85606A31D
	for <linux-aspeed@archiver.kernel.org>; Sun, 13 Dec 2026 16:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GMC9bU3i
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnSpj4Xj8z3bQm;
	Mon, 14 Dec 2026 03:06:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c105::5" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797177965;
	cv=pass; b=kQSzAYvGnd3g28mFWclnRl+wtSgZk/X+YL49HmW/yKd/uJEDa2utMvCxCLS9ANQoQzAmIDsJ9QnZGJxx54RTbfYiZZPt+e38GrbKcrWCDf+xZ0tpD997dR654fYbe52TjDfESeAxB/RAks9Rim9MQXG6lJmZCAEFh9DpYDRdMJ9X1RAfhHKwQ47iD+3xHilEvacInvgeBa5nqWr+cJJgkbSh7YRMMMrM+WZPtFQNhaBusKspSG8wTGY+0WqvIP2Pm44VDfDvKckZJobak1copZWYS+4L9jm82LGEJYAEpqXdbLtc3+ZJDNvJGURHKLm00sT7LpGUW5fbPilz3uDVUg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797177965; c=relaxed/relaxed;
	bh=vZev7Rc304wQFIfVuz1zmKe4w+rd4rZVsAYTOQn/nvw=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:Content-Type; b=Fleq3ChyQHtH/lG5R5ZcnV6y7EeVnUiJajpogjstwgyK266Tcj8/POY+uYZaBzEBQ3kV/Cczk8F7ki9iSPtLKRJmdYnQqTrHCXyQ/ZOFcQksq5ybFnthczzmNu90qxTyEIeyHWbO9egdB3bvW1PvmIpfL6zLjSfQusQliVKZPEnZKyjvnIpx2wfvF7psG3oo3zpmqkXZ/4n0CxJSQO9W6LIK1CSEfJ0KoLqGbGudyyd8qMChDSt5Dw8I7eCqu/sBfvhaxRB8zHKntoNCUgGjTvMaU8XSZU3RYAGpKNJWjE8bVNUUx+tifwZEVIjwH9xuX5TwnvN7EkYUmWaDp8oU6w==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com; dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GMC9bU3i; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c105::5; helo=ch5pr02cu005.outbound.protection.outlook.com; envelope-from=jackyhuang@nvidia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nvidia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GMC9bU3i;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nvidia.com (client-ip=2a01:111:f403:c105::5; helo=ch5pr02cu005.outbound.protection.outlook.com; envelope-from=jackyhuang@nvidia.com; receiver=lists.ozlabs.org)
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazlp170120005.outbound.protection.outlook.com [IPv6:2a01:111:f403:c105::5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnSph2dc6z2yks;
	Mon, 14 Dec 2026 03:06:03 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HZhdW61xvi75btdQgHULOFUNnxoQx05BTfRFyOCHxERDYIvAWra7M3Po4rHUrLL5YNhM18fDEQsmI6L1G2dlGPEY27AQXyc8bfuyTCUzDhPANxqKh8pXw9fX3FfhEEgvoHOpvIBmThP7P7GYuL5pnUkSvOn3Ul2eCRR9HK08rmVtwJpAntw1GzGaqnUJ5z4bi31VKdvdLJUcYSjQ+goeJIICLVRJ91+m0xXEV5AhT7Tf+ZbpokHFEv45tx0bl3mmlilG4vxD62MFvnN4MgY3PWmRuQecMTs6B2V1/IY2Eniq9J9xuag6Id+iiyCK1wCoLtgwQ3bgknsEc1kg1WcB4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vZev7Rc304wQFIfVuz1zmKe4w+rd4rZVsAYTOQn/nvw=;
 b=bR9eyhAsjox+ZUVBHA6MTmIiXOIPZbcXPRqlwVjGwMo+MJ60xLtZfgjIwwWhYATsWzLlL8tkP2K++5etykTlCuicUwHyac8AfaCSRTtLrOdiWcTSwiSftxXrxXDivbDf2o/juRYaOa5NhKN0TiV9BTEX5jgXNSyZU8JBy3CwBAmTFHeEfmZDdA0Ng3WLgsAayxpX+rwEEp/V7qh1ztYsGSwMZb4zZ5ERG2WSSJ/alQLNnAyj+W7PwZboEj74CItsS5N5bGTpiTCVdRmXI+499joGoKDeyJGz5MTkFiWZoeNDO1Gqs6zcs0u74ddoTiezIVQM8fMEy7HcJ7XhQkyhbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=codeconstruct.com.au
 smtp.mailfrom=nvidia.com; dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=nvidia.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vZev7Rc304wQFIfVuz1zmKe4w+rd4rZVsAYTOQn/nvw=;
 b=GMC9bU3iO3HbBFj0g3eQ4O7GcJr66uZ6Sz5z5Y3afF8Lr/ifb9QJJ2340nB1kFsxvq6XlGDesEtFeogEj0TD0m446qOjrpK9srRfvHJ8lx0kJs1iCZnyqd+HfUljaehhSJ2Q2tl1jY2Pn88QJDpX6M+T6ECRVtDBREOAbFol5FDEIHtRdCXngIeLcWTayHDD+aUQTLy1Ih0AwXmeXF0afU85Bw91r3WAmYVbGiaIkRCHbNvA1DJK5ZGQdj0pNXqAWK03LTpFFvLm/A5zjg7V1nb+6M6SxaWrnbWBVIpwzGqMDrlboxXMrnfzpH6kT8LKaL0OQIeLu2N0bqRgFCbnRg==
Received: from MW4P222CA0026.NAMP222.PROD.OUTLOOK.COM (2603:10b6:303:114::31)
 by SJ2PR12MB9211.namprd12.prod.outlook.com (2603:10b6:a03:55e::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 16:05:39 +0000
Received: from PH7PEPF0000000F.namprd21.prod.outlook.com
 (2603:10b6:303:114:cafe::53) by MW4P222CA0026.outlook.office365.com
 (2603:10b6:303:114::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 16:05:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 PH7PEPF0000000F.mail.protection.outlook.com (10.167.243.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.0 via Frontend Transport; Sun, 13 Dec 2026 16:05:38 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 08:05:25 -0800
Received: from nvidia.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 08:05:22 -0800
From: Jacky Huang <jackyhuang@nvidia.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>, Joel Stanley
	<joel@jms.id.au>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andrew Lunn
	<andrew@lunn.ch>
CC: Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	<billy_tsai@aspeedtech.com>, Tan Siewert <tan.siewert@9elements.com>,
	<devicetree@vger.kernel.org>, <linux-aspeed@lists.ozlabs.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<openbmc@lists.ozlabs.org>, <jackyhuang@nvidia.com>
Subject: [PATCH v5 0/2] ARM: dts: aspeed: Add NVIDIA VR-NVL BMC support
Date: Mon, 14 Dec 2026 01:05:03 +0900
Message-ID: <20261213160505.441064-1-jackyhuang@nvidia.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-aspeed@lists.ozlabs.org
List-Id: <linux-aspeed.lists.ozlabs.org>
List-Help: <mailto:linux-aspeed+help@lists.ozlabs.org>
List-Owner: <mailto:linux-aspeed+owner@lists.ozlabs.org>
List-Post: <mailto:linux-aspeed@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linux-aspeed/>,
  <https://lists.ozlabs.org/pipermail/linux-aspeed/>
List-Subscribe: <mailto:linux-aspeed+subscribe@lists.ozlabs.org>,
  <mailto:linux-aspeed+subscribe-digest@lists.ozlabs.org>,
  <mailto:linux-aspeed+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000F:EE_|SJ2PR12MB9211:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a0d7a87-b55b-42a7-7f92-08df5932ede2
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|7416014|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261022105027099003|261009223027099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
 jlMmdHAthT4tQBA3DKCjbApMs/YTibrt5/Ay2ULc4HQVg+hRGydyIjV8Tnuhsn6uL/oIjHX9RfIPG316ePktyGPorbbgCPuNOjTlrVSc8yUkKzb8m4+Dfrd5nO/rHSW/S+3Vi2cd/I6qRG67UibiEMbb93czqsbYgKVcqbSuxLvd46x6V9IKowbMTimJWLKpd6ScOKoJ1yxwYpycFkOvhyVXBNQb8fS4MsqhIYWIiJoOU2GjNubwVRgxKO1tN1DlbJ+poJEkNvx7QRSIHx4h736l7XwnDfSI0T9UlTm4Cvvp6FJSzsqA1syWRWa2x2pCHzAPjqzHM1ho/LJH7zhAczw3G9ORqcm4bcwEN6mtxhaRPE5t4cXPsTU+vcWikWBKnoDxJAYWZG08r8BB8ey+jSaH+vO0+OFJ6DN0Epx7f/09zJCcx9Ll13Io3OxSP5zlfJoCFLsibMybWGJZNB7j1TyhKTxbCQBkEA87AHFTZFH+SPVHZkZC48Zhxj97YVAWczt+7kudcJDBfTgVuN40qwxTy7VnF7N4JPu8MtireyFqy6UqxOkgiymkYUd3mZqnjjXtEErpMBBFubCXjZoUIamU9QFAGofoQYU6F5xyNvsKNTC5FeJIGH1Ku4OCTVK4EsJpweBx1yEDZFyXoZsUJwmVMDFzWG0+t3rWI9eaP5i67NC2wQUNvMr3zCCsDorO/SoOfmjgOrBviPwM2Vjtkw==
X-Forefront-Antispam-Report:
 CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(7416014)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 JG4LWaVVw6DKDpGoqmySDv02mWas9/LbbyTm4NE6cHLyDBKb2Pq96iKuDcKaY3WW0H6PSm/xjipVMdyb0V6Dfd1ouUtmDFUEWV9Z4r3f3Lcmzff9+a2ODXMM1TfATa+5nc5qlmI2prda2OgUQfLAYAlHZKk26qYzOh6F2GgJR5w+RuXVTNbN2Pm+ppQn92Ru7jL04bnp4H1eWKec0PdbGofCA6mkfnT2oP4LDIvrcqKeL6znij/JrhYC6wNFdGVcjatVjrOprvxZAotthk1XQUvhBn1QdC+b9Dncvqq3cN4lMLKMLU4h3oub9PRtomzFSlRQArjZpy9N8adl+j/E1oO1uVAmvBdKVp6knl4dqidfMum3WbGfWwQf0iNopxQw4B8H69nKc2pbDVVp28j9gQNTepHHM/Jl2gj3Mru58pHN8DaIV3nQFyON3Ah/BDWx
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 16:05:38.3188
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a0d7a87-b55b-42a7-7f92-08df5932ede2
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF0000000F.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9211
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NVIDIA Vera Rubin NVL72 is a rack-scale platform for AI training and
inference. Its compute trays combine Vera CPUs and Rubin GPUs within
a rack-wide NVLink fabric. This series adds the board compatible and
device tree for the ASPEED AST2600 BMC that manages each compute tray.

Changes in v5:
- Use the standard OpenBMC 64 MiB flash layout.
- Add USB compatible strings, I2C buses and SMA GPIO expanders.
- Add the NCT3018Y RTC.
- Update GPIO line names and array length.

Changes in v4:
- Update property and node ordering, spacing and line wrapping.

Changes in v3:
- Reword the &mac0 comment per Andrew Lunn's feedback.

Changes in v2:
- Correct the compatible of the PDB I/O expander at 0x75 from
  nxp,pca9555 to nxp,pca9539 to match the actual part.
- Pick up Acked-by from Krzysztof Kozlowski on the binding.
- Pick up Reviewed-by from Andrew Lunn on the &mac0 and &mdio0 nodes.

v4: https://lore.kernel.org/all/20260728085640.1001890-1-jackyhuang@nvidia.com/
v3: https://lore.kernel.org/all/20260710054849.3178747-1-jackyhuang@nvidia.com/
v2: https://lore.kernel.org/all/20260706101526.2556226-1-jackyhuang@nvidia.com/
v1: https://lore.kernel.org/all/20260702165524.2168091-1-jackyhuang@nvidia.com/

Jacky Huang (2):
  dt-bindings: arm: aspeed: Add NVIDIA VR-NVL BMC
  ARM: dts: aspeed: Add NVIDIA VR-NVL BMC

 .../bindings/arm/aspeed/aspeed.yaml           |    1 +
 arch/arm/boot/dts/aspeed/Makefile             |    1 +
 .../aspeed/aspeed-bmc-nvidia-vr-nvl-bmc.dts   | 1655 +++++++++++++++++
 3 files changed, 1657 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-nvl-bmc.dts


base-commit: 5b5aef54019395591f2dd98b2fd60c947b8840b1
-- 
2.43.0


