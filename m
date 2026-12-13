Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55064606A327
	for <linux-aspeed@archiver.kernel.org>; Sun, 13 Dec 2026 16:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fcW8CPAo
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnSpp14k0z3c01;
	Mon, 14 Dec 2026 03:06:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c112::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797177970;
	cv=pass; b=m0OjCkgYk+X3F1sGB+r5rAdCp+B9j3zfTeOkGL4W6JLw6/uHzpHNahZsHRHOb8fUU5DMLb4bLXdtlUU47I+10UPIaESMmRsWoQ5KqZGYYALjpf+Xg7ukteZ8CTbRr3OWAu88z96CRZLLvzajClsl3jqDqG5qbWNAHstBGTuL/nz24Xhlf3djo/+XB1t3eaX/PeQ4We10bUkGfbmtOBGgG2CGydtex+EXuSvz3C0gJ67/PuYUhqtH4H66qm+S1iN7QZrPpvuk1N/ipVFIhDMakw+7AWy7J4ey5P95PfQettL9uFFxSUui+/AZeh7spOm0k8lgS3oKYQiJJxDeSfYMlw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797177970; c=relaxed/relaxed;
	bh=QBXZgI+mdEGQy7t15aENpRWnKqPUGW37CZixVNnB5uE=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=OBGDrAkpdFjQsBhON7XZoOKK6OKD1avQ5gl555Py0mp4ZEY/jM2aRqoZ3wFrQdGKoGMYt0wdBe3wtL8TmBHPKcrjzmQoxi9x4LlMRQCdUpVxisv2n/t316TkVzTWNzIToGcQGsvvAZytxsa2FPDvZG6L/iHHr2oTtxSmuheR0GZq6pPrNNrENmqok0XwGhnA++yUS27TbsY5GtxiTx1c2LWF5e3le+6M+xTDGQ357WrUzybT1RaIQcEpzlcFdwBf/o7bQwlyDVa2oObNS4pEY42Ov9XWfAbHmXKJ7g+skJKTKRZBAmGdqEISmXlXxeGubXFNKkai/355EAuRBm67rg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com; dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fcW8CPAo; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c112::7; helo=cy3pr05cu001.outbound.protection.outlook.com; envelope-from=jackyhuang@nvidia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nvidia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fcW8CPAo;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nvidia.com (client-ip=2a01:111:f403:c112::7; helo=cy3pr05cu001.outbound.protection.outlook.com; envelope-from=jackyhuang@nvidia.com; receiver=lists.ozlabs.org)
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c112::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnSpk0V11z3bjc;
	Mon, 14 Dec 2026 03:06:05 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fpSK/CdAfzpzNY/s3VUh4eeX1L+FvkraQbBZAtZMwxioPpUL1Kg0Kh/dIycX3vBO+okXZqt+xqxb6RJ3nO9hkFBvLlQgGaCmLZjtlCYIUERuMM7cF/EIRseKPvGekSuLEfk55u/U6+1nSSzPWXH4Lioh8l6P8PmxSueJjymuARx93YBbQ5/HT+6zZKXXywBY+2hW+smHK2wt1RNUsvLH+hJt/We6vhJf03BassGyQ+NcA6ihT9IFTtraY+rksvAgMBLFy2S67ZmO/ZW67Q3OrGg30q6ENSUjGC0Xoie/+Dm6vOy6LtkIF5AWPytZhR7jJeHSzlWq8bTJdZOFulaqzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QBXZgI+mdEGQy7t15aENpRWnKqPUGW37CZixVNnB5uE=;
 b=hKJPvoq1mUBkMa13AvJzO2wbNYk6RJ6GXNaFNPJ6IxDtxpllu2Y60duh9xrIMCYe1VTJ4oJWEUGer4fdY1H3QAhsqy0tPPtVR9Tc/8FIt9Pak04Cktv9BQcjsOV/MY9J8HYByfpN+k5qhShQELEX/PxRveWO6Op8g8+Q6PjpTxdPoC+64iucfOPW2BaJ765VWYnrDcsTOLOHNHFt4uSmYFj3k+wBrilM79NmqZ+m4QTTLPi1+d7A6pwZt0CeeSbhCMKtjNqDuz7Daw3CzNJPO4KQ85hmOAYyfNDaI0TjGwDefRpDg7Wb2Y3Yn9zVSG+pswsF3hj8y/G55FGI1ZXVsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=codeconstruct.com.au
 smtp.mailfrom=nvidia.com; dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=nvidia.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QBXZgI+mdEGQy7t15aENpRWnKqPUGW37CZixVNnB5uE=;
 b=fcW8CPAowgzXyWkt779TtUAGTRW/QXovXbBYSvyyP0/3BwSiJisLImS8hVnUTCwzagySUeYA7vS26OtfgVrmfZBhLoOnl/BhBBrEIceBcZa63sG43LKKoHHsbEl7dUQK1QEA1ImmVDncjF0z1pvZhaKYc1sFPYf1YDzPFmvwbZ0WtdtEYqsJYQ0PT8NSOEyn9nv1JUUa/xalml8W0juONyX3h29HNdLav17Tkb1ZyrtDOEwqVMaIsuDFLDtNOekl3aYiRoepq3IyGJN4d0B6ncTI0fnzu38YU0SGKppA3/6R/eaLJJA4BC2KqUz5vujk8/KZwtBdRBxnhl6bYT4cTQ==
Received: from DM6P244CA0028.NAMP244.PROD.OUTLOOK.COM (2603:10b6:5:174::37) by
 SA3PR12MB7829.namprd12.prod.outlook.com (2603:10b6:806:316::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 16:05:43 +0000
Received: from DS2PEPF00007109.namprd05.prod.outlook.com
 (2603:10b6:5:174:cafe::1d) by DM6P244CA0028.outlook.office365.com
 (2603:10b6:5:174::37) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Sun, 13
 Dec 2026 16:05:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DS2PEPF00007109.mail.protection.outlook.com (10.167.23.72) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 16:05:43 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 08:05:30 -0800
Received: from nvidia.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 08:05:27 -0800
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
Subject: [PATCH v5 2/2] ARM: dts: aspeed: Add NVIDIA VR-NVL BMC
Date: Mon, 14 Dec 2026 01:05:05 +0900
Message-ID: <20261213160505.441064-3-jackyhuang@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213160505.441064-1-jackyhuang@nvidia.com>
References: <20261213160505.441064-1-jackyhuang@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00007109:EE_|SA3PR12MB7829:EE_
X-MS-Office365-Filtering-Correlation-Id: b0c5ac03-3b98-499e-4695-08df5932f0f3
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|82310400026|36860700016|7416014|18002099003|22082099003|261022113327099003|260925021911599003|260925021311599003|260925022911599003|56012099006|261102123227099003|261028144727099003|261022115727099003|261022105027099003|261026121527099003|10067099003|261026130827099003|261026140227099003|261026135527099003|261022075727099003|261021123027099003|261009221227099003|261021121427099003|261021133027099003|261021135927099003|6133799003|261021130227099003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
 41OTj+vmRJrYWNBIzP/GH2l5CjmAOFTeif3GH4/+FEYPLdslB2EMr4f4ZzN8ZRHoY1q/ITuShD3t2Yju0r2WliqE92MK+TD1Oy36OrDLmeeqVPHFQgR7vH8rc0YkDZu7oeCpNpUubhiTIbCsxk3sbHRAi1NS/qUqR+lvx09e4gCahmtxGiKrkzSAKE/Fj7VXQrr4KWOY2mkAynzsGt4zm4gf0Hd452ZGmEzP4OaoUpKytowfkA+XEsVIIm7uETgq8L8R0HDNpwy/s866LCUNy0nTI2hZwcthqiBb75lbeg7QlZwnz5ObizWp51hNhLKDYIOsAPYezT6972fasRuINpBRWllPqEu/UU63ZqwBQ/ZycjtdZgryO410xr4cKSU8DUzuP3v9zC+1JqIxd5sUyqDz+/OXUgKRtYQT3DwhMabyk1vqbBD60rtEsP3yl/UIUt/NBFJzntkuVlj6hdBrPdyrqHkT2AHHD+DyP8nPmGCqDZDm7RLV1HpWZXBLIeOF15T6OlD1HVoWmuTgib4JM9cADk7RYw8ehupyShoNynNzJPZcBfAtJOazkJwYbXb0QTIxypHfG7ENCJf4Hmzczplyk6Me1s4X06YMP09A6KQ2FZE4azNhspjz5aSZYev6pLFZAjRRcmHxNsWLmGY3+HR3qmVOCDJDdE7ZDwhoQ0Qjm30o9YNL38rNjc37ZuT+oCLb7X+l9pItnLGYW17tvg==
X-Forefront-Antispam-Report:
 CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(82310400026)(36860700016)(7416014)(18002099003)(22082099003)(261022113327099003)(260925021911599003)(260925021311599003)(260925022911599003)(56012099006)(261102123227099003)(261028144727099003)(261022115727099003)(261022105027099003)(261026121527099003)(10067099003)(261026130827099003)(261026140227099003)(261026135527099003)(261022075727099003)(261021123027099003)(261009221227099003)(261021121427099003)(261021133027099003)(261021135927099003)(6133799003)(261021130227099003)(11063799006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 QGras0BHu8ksyLjpUllu3RKBxvpskJDqi/3Bk/eGeSaUFdwXEh12JP9JX/bXRBXHjuedjDwtdPJnzeciIky53J6jvBhHB2UGedvyNaiPWFl0tzWDm4B41swmhcgcLXUQASDQNVqsd/Wx2ClB01Q9m/wskfngnszCjxwLKdONF1m5YEr2HpibuemdibClBNnQ6a4IX/BWHogq/AZRx5C4jAaq+un+7D5fVth3vE3xZzroLBN1dr8Hk3qvuB5nPGF30eu7n3okT58negCPg3qdO84VnW6bW/KuXapnSm5mCwYac7mUuHi9+X2erpl+tergRAH4d2CoSjKec64DmUT1waNZKbTU91Spxd14uRt/Nt5MmC893+/jR6nyecwXoc32/Zuk9vVdoso8qMz2ESO3lKzHdsoYR9UT804HafsxGv52cdhGoJGjgY3qUhUMtjQN
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 16:05:43.4278
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b0c5ac03-3b98-499e-4695-08df5932f0f3
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007109.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7829
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NVIDIA Vera Rubin NVL72 is a rack-scale platform for AI training and
inference. Its compute trays combine Vera CPUs and Rubin GPUs within
a rack-wide NVLink fabric.

Add the device tree for the ASPEED AST2600 BMC used for out-of-band
management of the compute tray.

Link: https://www.nvidia.com/en-us/data-center/dgx-vera-rubin-nvl72/
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Jacky Huang <jackyhuang@nvidia.com>
---
 arch/arm/boot/dts/aspeed/Makefile             |    1 +
 .../aspeed/aspeed-bmc-nvidia-vr-nvl-bmc.dts   | 1655 +++++++++++++++++
 2 files changed, 1656 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-nvl-bmc.dts

diff --git a/arch/arm/boot/dts/aspeed/Makefile b/arch/arm/boot/dts/aspeed/Makefile
index d0d8991359765..72980ece08e2a 100644
--- a/arch/arm/boot/dts/aspeed/Makefile
+++ b/arch/arm/boot/dts/aspeed/Makefile
@@ -71,6 +71,7 @@ dtb-$(CONFIG_ARCH_ASPEED) += \
 	aspeed-bmc-nvidia-gb200nvl-bmc.dtb \
 	aspeed-bmc-nvidia-msx4-bmc.dtb \
 	aspeed-bmc-nvidia-vr-c2-bmc.dtb \
+	aspeed-bmc-nvidia-vr-nvl-bmc.dtb \
 	aspeed-bmc-opp-lanyang.dtb \
 	aspeed-bmc-opp-mowgli.dtb \
 	aspeed-bmc-opp-nicole.dtb \
diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-nvl-bmc.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-nvl-bmc.dts
new file mode 100644
index 0000000000000..bead6601f2c76
--- /dev/null
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-nvl-bmc.dts
@@ -0,0 +1,1655 @@
+// SPDX-License-Identifier: GPL-2.0
+// Copyright (c) 2026 NVIDIA Corporation
+
+/dts-v1/;
+
+#include "aspeed-g6.dtsi"
+#include <dt-bindings/gpio/aspeed-gpio.h>
+#include <dt-bindings/i2c/i2c.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/leds/common.h>
+
+/ {
+	model = "AST2600 VR NVL BMC";
+	compatible = "nvidia,vr-nvl-bmc", "aspeed,ast2600";
+
+	aliases {
+		i2c16 = &i2c_usbhub;
+		i2c17 = &i2c_tpm;
+		i2c18 = &i2c_dp;
+		i2c70 = &i2c70;
+		i2c71 = &i2c71;
+		i2c73 = &i2c73;
+		i2c74 = &i2c74;
+		i2c75 = &i2c75;
+		i2c76 = &i2c76;
+		i2c77 = &i2c77;
+		i2c78 = &i2c78;
+		i2c79 = &i2c79;
+		i2c80 = &i2c80;
+		i2c81 = &i2c81;
+		serial2 = &uart3;
+		serial4 = &uart5;
+	};
+
+	chosen {
+		stdout-path = "serial4:115200n8";
+	};
+
+	leds {
+		compatible = "gpio-leds";
+
+		led-0 {
+			gpios = <&exp4 10 GPIO_ACTIVE_LOW>;
+			label = "uid_led";
+		};
+
+		led-1 {
+			gpios = <&exp4 12 GPIO_ACTIVE_LOW>;
+			label = "fault_led";
+		};
+
+		led-2 {
+			gpios = <&exp4 8 GPIO_ACTIVE_LOW>;
+			label = "power_led";
+		};
+	};
+
+	memory@80000000 {
+		device_type = "memory";
+		reg = <0x80000000 0x80000000>;
+	};
+
+	standby_power_regulator: regulator-standby-power {
+		compatible = "regulator-fixed";
+		enable-active-high;
+		gpios = <&gpio0 ASPEED_GPIO(M, 3) GPIO_ACTIVE_HIGH>;
+		regulator-always-on;
+		regulator-boot-on;
+		regulator-max-microvolt = <1800000>;
+		regulator-min-microvolt = <1800000>;
+		regulator-name = "standby_power";
+	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		framebuffer@9f000000 {
+			reg = <0x9f000000 0x01000000>; /* 16 MiB */
+			no-map;
+		};
+
+		ramoops@a0000000 {
+			compatible = "ramoops";
+			reg = <0xa0000000 0x100000>; /* 1 MiB */
+			max-reason = <2>; /* KMSG_DUMP_OOPS */
+			record-size = <0x10000>; /* 64 KiB */
+		};
+
+		framebuffer {
+			compatible = "shared-dma-pool";
+			alignment = <0x01000000>;
+			reusable;
+			size = <0x01000000>;
+		};
+
+		video_engine_memory: jpegbuffer {
+			compatible = "shared-dma-pool";
+			alignment = <0x01000000>;
+			reusable;
+			size = <0x02000000>; /* 32 MiB */
+		};
+	};
+};
+
+&ehci1 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	status = "okay";
+
+	hub@1 {
+		compatible = "usb424,2514";
+		reg = <1>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		hub@1 {
+			compatible = "usb424,2514";
+			reg = <1>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			hub@4 {
+				compatible = "usb424,2514";
+				reg = <4>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				/* BF4 SMA */
+				device@1 {
+					compatible = "usb955,cf11";
+					reg = <1>;
+					#address-cells = <2>;
+					#size-cells = <0>;
+
+					bf4_sma: interface@1 {
+						compatible = "usbif955,cf11.config1.1";
+						reg = <1 1>;
+						#address-cells = <0>;
+						#gpio-cells = <2>;
+						gpio-controller;
+						#interrupt-cells = <2>;
+						interrupt-controller;
+
+						i2c77: i2c {
+							#address-cells = <1>;
+							#size-cells = <0>;
+
+							gpio@50 {
+								compatible = "nxp,pca9555";
+								reg = <0x50>;
+								#gpio-cells = <2>;
+								gpio-controller;
+								gpio-line-names =
+									"BF4_MCU_RECOVERY_N-O",
+									"BF4_S_BMC_IO0_MCU-O",
+									"BF4_S_BMC_IO1_MCU-O",
+									"BF4_MCU_BOARD_ID0-I",
+									"BF4_S_SPI_MCU_CS0_L-O",
+									"BF4_S_WP_FRU_STBY-O",
+									"BF4_S_EXP_ENABLE_INBAND_RECOVERY-O",
+									"BF4_S_BMC_EROT_FATAL_ERROR_L-I",
+									"BF4_S_BMC_BOOT_DONE_L-I",
+									"BF4_S_EROT_CPU_FATAL_ERROR_N-I",
+									"BF4_S_EROT_RECOV_N-O",
+									"BF4_S_EXP_GRACE_EROT_RST_L-O",
+									"BF4_S_BOARD_THERM_WARN_R-I",
+									"BF4_S_DPU_BMC_PWR_OFF_R-O",
+									"BF4_S_GRACE_EROT_I2C_MUX_CNTRL-O",
+									"BF4_S_SPI_MUX_CTRL-O";
+								#interrupt-cells = <2>;
+								interrupt-controller;
+								interrupt-parent = <&bf4_sma>;
+								interrupts = <0 IRQ_TYPE_LEVEL_LOW>;
+							};
+
+							gpio@51 {
+								compatible = "nxp,pca9555";
+								reg = <0x51>;
+								#gpio-cells = <2>;
+								gpio-controller;
+								gpio-line-names =
+									"BF4_S_INT_CEC_I2C_ADDR1_STRAP_MUX-I",
+									"BF4_S_NCSI_MUX_SMBUS-O",
+									"BF4_S_CX9_BOOT_DONE_L-I",
+									"BF4_S_P_ON_COUNTER_EXPIRED-I",
+									"BF4_S_GPIO2_MCU_CPLD-I",
+									"BF4_S_GPIO0_MCU_CX9-I",
+									"BF4_S_GPIO1_MCU_CX9-I",
+									"BF4_S_GPIO0_MCU_GRACE-I",
+									"BF4_S_GPIO1_MCU_GRACE-I",
+									"BF4_S_GPIO0_MCU_BMC-I",
+									"BF4_S_GPIO1_MCU_BMC-I",
+									"BF4_S_NIC_MOD_INDICATION-I",
+									"BF4_S_NIC_MODE_LATCHED_INDICATION-I",
+									"BF4_vLeakDetect1Status0-I",
+									"BF4_vLeakDetect1Status1-I",
+									"";
+								#interrupt-cells = <2>;
+								interrupt-controller;
+								interrupt-parent = <&bf4_sma>;
+								interrupts = <1 IRQ_TYPE_LEVEL_LOW>;
+							};
+						};
+					};
+				};
+
+				device@2 {
+					compatible = "usb10c4,ea90";
+					reg = <2>;
+					#gpio-cells = <2>;
+					gpio-controller;
+					gpio-line-names =
+						"BF4_USB_MCU_RECOVERY_L",
+						"BF4_USB_MCU_RST_L",
+						"BF4_USB_FORCE_FNP_L",
+						"BF4_GLOBAL_WP",
+						"BF4_FORCE_POR_L",
+						"BF4_BMC_EROT_RST_L",
+						"BF4_BMC_EROT_RECOVERY_L",
+						"BF4_THERM_SHUTDOWN";
+					#interrupt-cells = <2>;
+					interrupt-controller;
+				};
+			};
+		};
+
+		hub@2 {
+			compatible = "usb424,2422";
+			reg = <2>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			hub@1 {
+				compatible = "usb424,2514";
+				reg = <1>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				/* HPM board 0 SMA */
+				device@1 {
+					compatible = "usb955,cf11";
+					reg = <1>;
+					#address-cells = <2>;
+					#size-cells = <0>;
+
+					hpm0_sma: interface@1 {
+						compatible = "usbif955,cf11.config1.1";
+						reg = <1 1>;
+						#address-cells = <0>;
+						#gpio-cells = <2>;
+						gpio-controller;
+						#interrupt-cells = <2>;
+						interrupt-controller;
+
+						i2c70: i2c {
+							#address-cells = <1>;
+							#size-cells = <0>;
+
+							gpio@50 {
+								compatible = "nxp,pca9555";
+								reg = <0x50>;
+								#gpio-cells = <2>;
+								gpio-controller;
+								gpio-line-names =
+									"CPU0_IROT_RECOVERY_L_3V3-I",
+									"CPU0_IROT_FATAL_ERR_L_3V3-I",
+									"CPU0_OVERT_L-I",
+									"C0_THERM_WARN_N-I",
+									"C0_SOC_THERM_OVERT_N-I",
+									"CPU0_CHIPTHROT_L-I",
+									"C0_SOCAMM_0_ID_PRSNT_N-I",
+									"C0_SOCAMM_1_ID_PRSNT_N-I",
+									"C0_SOCAMM_2_ID_PRSNT_N-I",
+									"C0_SOCAMM_3_ID_PRSNT_N-I",
+									"C0_SOCAMM_4_ID_PRSNT_N-I",
+									"C0_SOCAMM_5_ID_PRSNT_N-I",
+									"C0_SOCAMM_6_ID_PRSNT_N-I",
+									"C0_SOCAMM_7_ID_PRSNT_N-I",
+									"JTAG_BYPASS_CPU0_S_DIE-O",
+									"JTAG_BYPASS_CPU0_C_DIE-O";
+								#interrupt-cells = <2>;
+								interrupt-controller;
+								interrupt-parent = <&hpm0_sma>;
+								interrupts = <0 IRQ_TYPE_LEVEL_LOW>;
+							};
+
+							gpio@51 {
+								compatible = "nxp,pca9555";
+								reg = <0x51>;
+								#gpio-cells = <2>;
+								gpio-controller;
+								gpio-line-names =
+									"C0_UPHY0_PRSNT0_L-I",
+									"C0_UPHY0_PRSNT2_L-I",
+									"C0_UPHY_PRSNT1_L-I",
+									"C0_UPHY2_PRSNT0_L-I",
+									"C0_UPHY2_PRSNT2_L-I",
+									"C0_UPHY3_PRSNT0_L-I",
+									"C0_UPHY3_PRSNT1_L-I",
+									"GPU_THERM_WARN_N-I",
+									"JTAG_BYPASS_GPU1-O",
+									"JTAG_BYPASS_GPU2-O",
+									"C0_ALL_SOCAMM_PGOOD-I",
+									"DDR_VDDQ_PGOOD-I",
+									"CPU0_OOB_CS1_L-O",
+									"CPU0_OOB_CS0_L-O",
+									"LEAK_SELF_TEST_L-I",
+									"TRAY_FAST_SHDN_L-I";
+								#interrupt-cells = <2>;
+								interrupt-controller;
+								interrupt-parent = <&hpm0_sma>;
+								interrupts = <1 IRQ_TYPE_LEVEL_LOW>;
+							};
+
+							gpio@52 {
+								compatible = "nxp,pca9555";
+								reg = <0x52>;
+								#gpio-cells = <2>;
+								gpio-controller;
+								gpio-line-names =
+									"C0_WAKE_L-I",
+									"MCU_THERM_OVERT_N-I",
+									"MCU_THERM_WARN_N-I",
+									"PRIMARY_NODE_L-I",
+									"GLOBAL_WP-I",
+									"PCIE_CLKBUF_LOS-I",
+									"LEAK_DETECT_L-I",
+									"VLEAKDETECT1STATUS0-I",
+									"VLEAKDETECT1STATUS1-I",
+									"VLEAKDETECT2STATUS0-I",
+									"VLEAKDETECT2STATUS1-I",
+									"BMC_IOX_INT_L-I",
+									"MCU_BMC_ALERT_L-I",
+									"MCU_HMC_ALERT_L-I",
+									"MCU_USER_STRAP-I",
+									"HPM_MCU_OK-I";
+								#interrupt-cells = <2>;
+								interrupt-controller;
+								interrupt-parent = <&hpm0_sma>;
+								interrupts = <2 IRQ_TYPE_LEVEL_LOW>;
+							};
+
+							gpio@53 {
+								compatible = "nxp,pca9555";
+								reg = <0x53>;
+								#gpio-cells = <2>;
+								gpio-controller;
+								gpio-line-names =
+									"CPLD_RESET_L-I",
+									"CPLD_PSEQ_FAULT-I",
+									"CPLD_READY-I",
+									"CPLD_PROGRAM-I",
+									"MCU_12V_HSCC_PGOOD-I",
+									"RUN_PWR_EN-I",
+									"MODULE_PWR_GOOD-I",
+									"VDD_1V8_PGOOD-I",
+									"VDD_3V3_PGOOD-I",
+									"C0_CVDD_PGOOD-I",
+									"C0_5V_SOCAMM_PGOOD-I",
+									"OOB_MUX_CTRL1-O",
+									"OOB_MUX_CTRL0-O",
+									"C2CVDD_PGOOD-I",
+									"SLOT_PWR_BRAKE_EN_L-I",
+									"MCU_I2C_RTC_ALERT_L-I";
+								#interrupt-cells = <2>;
+								interrupt-controller;
+								interrupt-parent = <&hpm0_sma>;
+								interrupts = <3 IRQ_TYPE_LEVEL_LOW>;
+							};
+
+							gpio@54 {
+								compatible = "nxp,pca9555";
+								reg = <0x54>;
+								#gpio-cells = <2>;
+								gpio-controller;
+								gpio-line-names =
+									"JTAG_SEL_MCU-O",
+									"JTAG_TCK_MCU-O",
+									"JTAG_TMS_MCU-O",
+									"JTAG_TDO_MCU-I",
+									"JTAG_TDI_MCU-O",
+									"JTAG_TRST_L_MCU-O",
+									"CPU0_SSIF_ALERT_L_3V3-O",
+									"USB_HMC_TO_CPU_FORCE_EN-O",
+									"MCU_RECOVERY_L-I",
+									"V_BUS_BAR_OVERT-I",
+									"V_CPLD_AUTH_FAIL-I",
+									"",
+									"",
+									"",
+									"",
+									"";
+								#interrupt-cells = <2>;
+								interrupt-controller;
+								interrupt-parent = <&hpm0_sma>;
+								interrupts = <4 IRQ_TYPE_LEVEL_LOW>;
+							};
+						};
+					};
+				};
+
+				hub@3 {
+					compatible = "usb424,2514";
+					reg = <3>;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					/* IOB1 SMA */
+					device@1 {
+						compatible = "usb955,cf11";
+						reg = <1>;
+						#address-cells = <2>;
+						#size-cells = <0>;
+
+						iob1_sma: interface@1 {
+							compatible = "usbif955,cf11.config1.1";
+							reg = <1 1>;
+							#address-cells = <0>;
+							#gpio-cells = <2>;
+							gpio-controller;
+							#interrupt-cells = <2>;
+							interrupt-controller;
+
+							i2c79: i2c {
+								#address-cells = <1>;
+								#size-cells = <0>;
+
+								gpio@50 {
+									compatible = "nxp,pca9555";
+									reg = <0x50>;
+									#gpio-cells = <2>;
+									gpio-controller;
+									gpio-line-names =
+										"IOB1_CX0_RST_L-O",
+										"IOB1_CX1_RST_L-O",
+										"IOB1_CX0_INBAND_RECOVERY-O",
+										"IOB1_CX1_INBAND_RECOVERY-O",
+										"IOB1_CX0_BOOT_COMPLT-I",
+										"IOB1_CX1_BOOT_COMPLT-I",
+										"IOB1_CX0_TMP_WARNING-I",
+										"IOB1_CX1_TMP_WARNING-I",
+										"IOB1_CX0_OVT_SHTDN-I",
+										"IOB1_CX1_OVT_SHTDN-I",
+										"IOB1_CX0_FNP_L-O",
+										"IOB1_CX1_FNP_L-O",
+										"IOB1_MCU_STRAP_P1_0-I",
+										"IOB1_MCU_STRAP_P2_0-I",
+										"IOB1_MCU_READY-I",
+										"IOB1_MCU_RECOVERY_N-I";
+									#interrupt-cells = <2>;
+									interrupt-controller;
+									interrupt-parent = <&iob1_sma>;
+									interrupts = <0 IRQ_TYPE_LEVEL_LOW>;
+								};
+
+								gpio@51 {
+									compatible = "nxp,pca9555";
+									reg = <0x51>;
+									#gpio-cells = <2>;
+									gpio-controller;
+									gpio-line-names =
+										"IOB1_GLOBAL_WP-I",
+										"IOB1_PGOOD_12V-I",
+										"IOB1_PGOOD_VDD-I",
+										"IOB1_PGOOD_VDDP-I",
+										"IOB1_PGOOD_DVDD-I",
+										"IOB1_PGOOD_HVDD-I",
+										"IOB1_PGOOD_3V3-I",
+										"IOB1_PGOOD_5V-I",
+										"IOB1_PGOOD_1V8-I",
+										"IOB1_PGOOD_3V3_PORTS-O",
+										"IOB1_SMA_PWR_EN-O",
+										"IOB1_I2C_SWITCH_RST_L-O",
+										"IOB1_GLOBAL_ADDR_LR-O",
+										"IOB1_GLOBAL_ADDR_UD-O",
+										"IOB1_MCU_STRAP_P0_2-I",
+										"IOB1_MCU_VMON_12V_SSD-I";
+									#interrupt-cells = <2>;
+									interrupt-controller;
+									interrupt-parent = <&iob1_sma>;
+									interrupts = <1 IRQ_TYPE_LEVEL_LOW>;
+								};
+
+								gpio@52 {
+									compatible = "nxp,pca9555";
+									reg = <0x52>;
+									#gpio-cells = <2>;
+									gpio-controller;
+									gpio-line-names =
+										"",
+										"IOB1_SSD_PRSNT_L-I",
+										"",
+										"",
+										"",
+										"",
+										"",
+										"",
+										"IOB1_VLEAKDETECT1STATUS0-I",
+										"IOB1_VLEAKDETECT1STATUS1-I",
+										"",
+										"",
+										"",
+										"",
+										"",
+										"";
+									#interrupt-cells = <2>;
+									interrupt-controller;
+									interrupt-parent = <&iob1_sma>;
+									interrupts = <2 IRQ_TYPE_LEVEL_LOW>;
+								};
+							};
+						};
+					};
+
+					device@2 {
+						compatible = "usb10c4,ea90";
+						reg = <2>;
+						#gpio-cells = <2>;
+						gpio-controller;
+						gpio-line-names =
+							"IOB1_MCP_P0_2-B",
+							"IOB1_MCU_RST_L-O",
+							"IOB1_MCU_RECOVERY_L-O",
+							"IOB1_GLOBAL_WP-O",
+							"IOB1_GLOBAL_ADDR_L_R-O",
+							"IOB1_GLOBAL_ADDR_U_D-O",
+							"IOB1_PWR_EN-O",
+							"IOB1_MCU_READY_STATUS-I";
+						#interrupt-cells = <2>;
+						interrupt-controller;
+
+						/* CX9 FRU EEPROM bus */
+						i2c74: i2c {
+							#address-cells = <1>;
+							#size-cells = <0>;
+						};
+					};
+				};
+
+				hub@4 {
+					compatible = "usb424,2514";
+					reg = <4>;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					/* IOB0 SMA */
+					device@1 {
+						compatible = "usb955,cf11";
+						reg = <1>;
+						#address-cells = <2>;
+						#size-cells = <0>;
+
+						iob0_sma: interface@1 {
+							compatible = "usbif955,cf11.config1.1";
+							reg = <1 1>;
+							#address-cells = <0>;
+							#gpio-cells = <2>;
+							gpio-controller;
+							#interrupt-cells = <2>;
+							interrupt-controller;
+
+							i2c78: i2c {
+								#address-cells = <1>;
+								#size-cells = <0>;
+
+								gpio@50 {
+									compatible = "nxp,pca9555";
+									reg = <0x50>;
+									#gpio-cells = <2>;
+									gpio-controller;
+									gpio-line-names =
+										"IOB0_CX0_RST_L-O",
+										"IOB0_CX1_RST_L-O",
+										"IOB0_CX0_INBAND_RECOVERY-O",
+										"IOB0_CX1_INBAND_RECOVERY-O",
+										"IOB0_CX0_BOOT_COMPLT-I",
+										"IOB0_CX1_BOOT_COMPLT-I",
+										"IOB0_CX0_TMP_WARNING-I",
+										"IOB0_CX1_TMP_WARNING-I",
+										"IOB0_CX0_OVT_SHTDN-I",
+										"IOB0_CX1_OVT_SHTDN-I",
+										"IOB0_CX0_FNP_L-O",
+										"IOB0_CX1_FNP_L-O",
+										"IOB0_MCU_STRAP_P1_0-I",
+										"IOB0_MCU_STRAP_P2_0-I",
+										"IOB0_MCU_READY-I",
+										"IOB0_MCU_RECOVERY_N-I";
+									#interrupt-cells = <2>;
+									interrupt-controller;
+									interrupt-parent = <&iob0_sma>;
+									interrupts = <0 IRQ_TYPE_LEVEL_LOW>;
+								};
+
+								gpio@51 {
+									compatible = "nxp,pca9555";
+									reg = <0x51>;
+									#gpio-cells = <2>;
+									gpio-controller;
+									gpio-line-names =
+										"IOB0_GLOBAL_WP-I",
+										"IOB0_PGOOD_12V-I",
+										"IOB0_PGOOD_VDD-I",
+										"IOB0_PGOOD_VDDP-I",
+										"IOB0_PGOOD_DVDD-I",
+										"IOB0_PGOOD_HVDD-I",
+										"IOB0_PGOOD_3V3-I",
+										"IOB0_PGOOD_5V-I",
+										"IOB0_PGOOD_1V8-I",
+										"IOB0_PGOOD_3V3_PORTS-O",
+										"IOB0_SMA_PWR_EN-O",
+										"IOB0_I2C_SWITCH_RST_L-O",
+										"IOB0_GLOBAL_ADDR_LR-O",
+										"IOB0_GLOBAL_ADDR_UD-O",
+										"IOB0_MCU_STRAP_P0_2-I",
+										"IOB0_MCU_VMON_12V_SSD-I";
+									#interrupt-cells = <2>;
+									interrupt-controller;
+									interrupt-parent = <&iob0_sma>;
+									interrupts = <1 IRQ_TYPE_LEVEL_LOW>;
+								};
+
+								gpio@52 {
+									compatible = "nxp,pca9555";
+									reg = <0x52>;
+									#gpio-cells = <2>;
+									gpio-controller;
+									gpio-line-names =
+										"",
+										"IOB0_SSD_PRSNT_L-I",
+										"",
+										"",
+										"",
+										"",
+										"",
+										"",
+										"IOB0_VLEAKDETECT1STATUS0-I",
+										"IOB0_VLEAKDETECT1STATUS1-I",
+										"",
+										"",
+										"",
+										"",
+										"",
+										"";
+									#interrupt-cells = <2>;
+									interrupt-controller;
+									interrupt-parent = <&iob0_sma>;
+									interrupts = <2 IRQ_TYPE_LEVEL_LOW>;
+								};
+							};
+						};
+					};
+
+					device@2 {
+						compatible = "usb10c4,ea90";
+						reg = <2>;
+						#gpio-cells = <2>;
+						gpio-controller;
+						gpio-line-names =
+							"IOB0_MCP_P0_2-B",
+							"IOB0_MCU_RST_L-O",
+							"IOB0_MCU_RECOVERY_L-O",
+							"IOB0_GLOBAL_WP-O",
+							"IOB0_GLOBAL_ADDR_L_R-O",
+							"IOB0_GLOBAL_ADDR_U_D-O",
+							"IOB0_PWR_EN-O",
+							"IOB0_MCU_READY_STATUS-I";
+						#interrupt-cells = <2>;
+						interrupt-controller;
+
+						/* CX9 FRU EEPROM bus */
+						i2c73: i2c {
+							#address-cells = <1>;
+							#size-cells = <0>;
+						};
+					};
+				};
+			};
+
+			hub@2 {
+				compatible = "usb424,2514";
+				reg = <2>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				/* HPM board 1 SMA */
+				device@1 {
+					compatible = "usb955,cf11";
+					reg = <1>;
+					#address-cells = <2>;
+					#size-cells = <0>;
+
+					hpm1_sma: interface@1 {
+						compatible = "usbif955,cf11.config1.1";
+						reg = <1 1>;
+						#address-cells = <0>;
+						#gpio-cells = <2>;
+						gpio-controller;
+						#interrupt-cells = <2>;
+						interrupt-controller;
+
+						i2c71: i2c {
+							#address-cells = <1>;
+							#size-cells = <0>;
+
+							gpio@50 {
+								compatible = "nxp,pca9555";
+								reg = <0x50>;
+								#gpio-cells = <2>;
+								gpio-controller;
+								gpio-line-names =
+									"SEC_CPU0_IROT_RECOVERY_L_3V3-I",
+									"SEC_CPU0_IROT_FATAL_ERR_L_3V3-I",
+									"SEC_CPU0_OVERT_L-I",
+									"SEC_C0_THERM_WARN_N-I",
+									"SEC_C0_SOC_THERM_OVERT_N-I",
+									"SEC_CPU0_CHIPTHROT_L-I",
+									"SEC_C0_SOCAMM_0_ID_PRSNT_N-I",
+									"SEC_C0_SOCAMM_1_ID_PRSNT_N-I",
+									"SEC_C0_SOCAMM_2_ID_PRSNT_N-I",
+									"SEC_C0_SOCAMM_3_ID_PRSNT_N-I",
+									"SEC_C0_SOCAMM_4_ID_PRSNT_N-I",
+									"SEC_C0_SOCAMM_5_ID_PRSNT_N-I",
+									"SEC_C0_SOCAMM_6_ID_PRSNT_N-I",
+									"SEC_C0_SOCAMM_7_ID_PRSNT_N-I",
+									"SEC_JTAG_BYPASS_CPU0_S_DIE-O",
+									"SEC_JTAG_BYPASS_CPU0_C_DIE-O";
+								#interrupt-cells = <2>;
+								interrupt-controller;
+								interrupt-parent = <&hpm1_sma>;
+								interrupts = <0 IRQ_TYPE_LEVEL_LOW>;
+							};
+
+							gpio@51 {
+								compatible = "nxp,pca9555";
+								reg = <0x51>;
+								#gpio-cells = <2>;
+								gpio-controller;
+								gpio-line-names =
+									"SEC_C0_UPHY0_PRSNT0_L-I",
+									"SEC_C0_UPHY0_PRSNT2_L-I",
+									"SEC_C0_UPHY_PRSNT1_L-I",
+									"SEC_C0_UPHY2_PRSNT0_L-I",
+									"SEC_C0_UPHY2_PRSNT2_L-I",
+									"SEC_C0_UPHY3_PRSNT0_L-I",
+									"SEC_C0_UPHY3_PRSNT1_L-I",
+									"SEC_GPU_THERM_WARN_N-I",
+									"SEC_JTAG_BYPASS_GPU1-O",
+									"SEC_JTAG_BYPASS_GPU2-O",
+									"SEC_C0_ALL_SOCAMM_PGOOD-I",
+									"SEC_DDR_VDDQ_PGOOD-I",
+									"SEC_CPU0_OOB_CS1_L-O",
+									"SEC_CPU0_OOB_CS0_L-O",
+									"SEC_LEAK_SELF_TEST_L-I",
+									"SEC_TRAY_FAST_SHDN_L-I";
+								#interrupt-cells = <2>;
+								interrupt-controller;
+								interrupt-parent = <&hpm1_sma>;
+								interrupts = <1 IRQ_TYPE_LEVEL_LOW>;
+							};
+
+							gpio@52 {
+								compatible = "nxp,pca9555";
+								reg = <0x52>;
+								#gpio-cells = <2>;
+								gpio-controller;
+								gpio-line-names =
+									"SEC_C0_WAKE_L-I",
+									"SEC_MCU_THERM_OVERT_N-I",
+									"SEC_MCU_THERM_WARN_N-I",
+									"SEC_PRIMARY_NODE_L-I",
+									"SEC_GLOBAL_WP-I",
+									"SEC_PCIE_CLKBUF_LOS-I",
+									"SEC_LEAK_DETECT_L-I",
+									"SEC_VLEAKDETECT1STATUS0-I",
+									"SEC_VLEAKDETECT1STATUS1-I",
+									"SEC_VLEAKDETECT2STATUS0-I",
+									"SEC_VLEAKDETECT2STATUS1-I",
+									"SEC_BMC_IOX_INT_L-I",
+									"SEC_MCU_BMC_ALERT_L-I",
+									"SEC_MCU_HMC_ALERT_L-I",
+									"SEC_MCU_USER_STRAP-I",
+									"SEC_HPM_MCU_OK-I";
+								#interrupt-cells = <2>;
+								interrupt-controller;
+								interrupt-parent = <&hpm1_sma>;
+								interrupts = <2 IRQ_TYPE_LEVEL_LOW>;
+							};
+
+							gpio@53 {
+								compatible = "nxp,pca9555";
+								reg = <0x53>;
+								#gpio-cells = <2>;
+								gpio-controller;
+								gpio-line-names =
+									"SEC_CPLD_RESET_L-I",
+									"SEC_CPLD_PSEQ_FAULT-I",
+									"SEC_CPLD_READY-I",
+									"SEC_CPLD_PROGRAM-I",
+									"SEC_MCU_12V_HSCC_PGOOD-I",
+									"SEC_RUN_PWR_EN-I",
+									"SEC_MODULE_PWR_GOOD-I",
+									"SEC_VDD_1V8_PGOOD-I",
+									"SEC_VDD_3V3_PGOOD-I",
+									"SEC_C0_CVDD_PGOOD-I",
+									"SEC_C0_5V_SOCAMM_PGOOD-I",
+									"SEC_OOB_MUX_CTRL1-O",
+									"SEC_OOB_MUX_CTRL0-O",
+									"SEC_C2CVDD_PGOOD-I",
+									"SEC_SLOT_PWR_BRAKE_EN_L-I",
+									"SEC_MCU_I2C_RTC_ALERT_L-I";
+								#interrupt-cells = <2>;
+								interrupt-controller;
+								interrupt-parent = <&hpm1_sma>;
+								interrupts = <3 IRQ_TYPE_LEVEL_LOW>;
+							};
+
+							gpio@54 {
+								compatible = "nxp,pca9555";
+								reg = <0x54>;
+								#gpio-cells = <2>;
+								gpio-controller;
+								gpio-line-names =
+									"SEC_JTAG_SEL_MCU-O",
+									"SEC_JTAG_TCK_MCU-O",
+									"SEC_JTAG_TMS_MCU-O",
+									"SEC_JTAG_TDO_MCU-I",
+									"SEC_JTAG_TDI_MCU-O",
+									"SEC_JTAG_TRST_L_MCU-O",
+									"SEC_CPU0_SSIF_ALERT_L_3V3-O",
+									"SEC_USB_HMC_TO_CPU_FORCE_EN-O",
+									"SEC_MCU_RECOVERY_L-I",
+									"SEC_V_BUS_BAR_OVERT-I",
+									"SEC_V_CPLD_AUTH_FAIL-I",
+									"",
+									"",
+									"",
+									"",
+									"";
+								#interrupt-cells = <2>;
+								interrupt-controller;
+								interrupt-parent = <&hpm1_sma>;
+								interrupts = <4 IRQ_TYPE_LEVEL_LOW>;
+							};
+						};
+					};
+				};
+
+				hub@3 {
+					compatible = "usb424,2514";
+					reg = <3>;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					/* IOB2 SMA */
+					device@1 {
+						compatible = "usb955,cf11";
+						reg = <1>;
+						#address-cells = <2>;
+						#size-cells = <0>;
+
+						iob2_sma: interface@1 {
+							compatible = "usbif955,cf11.config1.1";
+							reg = <1 1>;
+							#address-cells = <0>;
+							#gpio-cells = <2>;
+							gpio-controller;
+							#interrupt-cells = <2>;
+							interrupt-controller;
+
+							i2c80: i2c {
+								#address-cells = <1>;
+								#size-cells = <0>;
+
+								gpio@50 {
+									compatible = "nxp,pca9555";
+									reg = <0x50>;
+									#gpio-cells = <2>;
+									gpio-controller;
+									gpio-line-names =
+										"IOB2_CX0_RST_L-O",
+										"IOB2_CX1_RST_L-O",
+										"IOB2_CX0_INBAND_RECOVERY-O",
+										"IOB2_CX1_INBAND_RECOVERY-O",
+										"IOB2_CX0_BOOT_COMPLT-I",
+										"IOB2_CX1_BOOT_COMPLT-I",
+										"IOB2_CX0_TMP_WARNING-I",
+										"IOB2_CX1_TMP_WARNING-I",
+										"IOB2_CX0_OVT_SHTDN-I",
+										"IOB2_CX1_OVT_SHTDN-I",
+										"IOB2_CX0_FNP_L-O",
+										"IOB2_CX1_FNP_L-O",
+										"IOB2_MCU_STRAP_P1_0-I",
+										"IOB2_MCU_STRAP_P2_0-I",
+										"IOB2_MCU_READY-I",
+										"IOB2_MCU_RECOVERY_N-I";
+									#interrupt-cells = <2>;
+									interrupt-controller;
+									interrupt-parent = <&iob2_sma>;
+									interrupts = <0 IRQ_TYPE_LEVEL_LOW>;
+								};
+
+								gpio@51 {
+									compatible = "nxp,pca9555";
+									reg = <0x51>;
+									#gpio-cells = <2>;
+									gpio-controller;
+									gpio-line-names =
+										"IOB2_GLOBAL_WP-I",
+										"IOB2_PGOOD_12V-I",
+										"IOB2_PGOOD_VDD-I",
+										"IOB2_PGOOD_VDDP-I",
+										"IOB2_PGOOD_DVDD-I",
+										"IOB2_PGOOD_HVDD-I",
+										"IOB2_PGOOD_3V3-I",
+										"IOB2_PGOOD_5V-I",
+										"IOB2_PGOOD_1V8-I",
+										"IOB2_PGOOD_3V3_PORTS-O",
+										"IOB2_SMA_PWR_EN-O",
+										"IOB2_I2C_SWITCH_RST_L-O",
+										"IOB2_GLOBAL_ADDR_LR-O",
+										"IOB2_GLOBAL_ADDR_UD-O",
+										"IOB2_MCU_STRAP_P0_2-I",
+										"IOB2_MCU_VMON_12V_SSD-I";
+									#interrupt-cells = <2>;
+									interrupt-controller;
+									interrupt-parent = <&iob2_sma>;
+									interrupts = <1 IRQ_TYPE_LEVEL_LOW>;
+								};
+
+								gpio@52 {
+									compatible = "nxp,pca9555";
+									reg = <0x52>;
+									#gpio-cells = <2>;
+									gpio-controller;
+									gpio-line-names =
+										"",
+										"IOB2_SSD_PRSNT_L-I",
+										"",
+										"",
+										"",
+										"",
+										"",
+										"",
+										"IOB2_VLEAKDETECT1STATUS0-I",
+										"IOB2_VLEAKDETECT1STATUS1-I",
+										"",
+										"",
+										"",
+										"",
+										"",
+										"";
+									#interrupt-cells = <2>;
+									interrupt-controller;
+									interrupt-parent = <&iob2_sma>;
+									interrupts = <2 IRQ_TYPE_LEVEL_LOW>;
+								};
+							};
+						};
+					};
+
+					device@2 {
+						compatible = "usb10c4,ea90";
+						reg = <2>;
+						#gpio-cells = <2>;
+						gpio-controller;
+						gpio-line-names =
+							"IOB2_MCP_P0_2-B",
+							"IOB2_MCU_RST_L-O",
+							"IOB2_MCU_RECOVERY_L-O",
+							"IOB2_GLOBAL_WP-O",
+							"IOB2_GLOBAL_ADDR_L_R-O",
+							"IOB2_GLOBAL_ADDR_U_D-O",
+							"IOB2_PWR_EN-O",
+							"IOB2_MCU_READY_STATUS-I";
+						#interrupt-cells = <2>;
+						interrupt-controller;
+
+						/* CX9 FRU EEPROM bus */
+						i2c75: i2c {
+							#address-cells = <1>;
+							#size-cells = <0>;
+						};
+					};
+				};
+
+				hub@4 {
+					compatible = "usb424,2514";
+					reg = <4>;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					/* IOB3 SMA */
+					device@1 {
+						compatible = "usb955,cf11";
+						reg = <1>;
+						#address-cells = <2>;
+						#size-cells = <0>;
+
+						iob3_sma: interface@1 {
+							compatible = "usbif955,cf11.config1.1";
+							reg = <1 1>;
+							#address-cells = <0>;
+							#gpio-cells = <2>;
+							gpio-controller;
+							#interrupt-cells = <2>;
+							interrupt-controller;
+
+							i2c81: i2c {
+								#address-cells = <1>;
+								#size-cells = <0>;
+
+								gpio@50 {
+									compatible = "nxp,pca9555";
+									reg = <0x50>;
+									#gpio-cells = <2>;
+									gpio-controller;
+									gpio-line-names =
+										"IOB3_CX0_RST_L-O",
+										"IOB3_CX1_RST_L-O",
+										"IOB3_CX0_INBAND_RECOVERY-O",
+										"IOB3_CX1_INBAND_RECOVERY-O",
+										"IOB3_CX0_BOOT_COMPLT-I",
+										"IOB3_CX1_BOOT_COMPLT-I",
+										"IOB3_CX0_TMP_WARNING-I",
+										"IOB3_CX1_TMP_WARNING-I",
+										"IOB3_CX0_OVT_SHTDN-I",
+										"IOB3_CX1_OVT_SHTDN-I",
+										"IOB3_CX0_FNP_L-O",
+										"IOB3_CX1_FNP_L-O",
+										"IOB3_MCU_STRAP_P1_0-I",
+										"IOB3_MCU_STRAP_P2_0-I",
+										"IOB3_MCU_READY-I",
+										"IOB3_MCU_RECOVERY_N-I";
+									#interrupt-cells = <2>;
+									interrupt-controller;
+									interrupt-parent = <&iob3_sma>;
+									interrupts = <0 IRQ_TYPE_LEVEL_LOW>;
+								};
+
+								gpio@51 {
+									compatible = "nxp,pca9555";
+									reg = <0x51>;
+									#gpio-cells = <2>;
+									gpio-controller;
+									gpio-line-names =
+										"IOB3_GLOBAL_WP-I",
+										"IOB3_PGOOD_12V-I",
+										"IOB3_PGOOD_VDD-I",
+										"IOB3_PGOOD_VDDP-I",
+										"IOB3_PGOOD_DVDD-I",
+										"IOB3_PGOOD_HVDD-I",
+										"IOB3_PGOOD_3V3-I",
+										"IOB3_PGOOD_5V-I",
+										"IOB3_PGOOD_1V8-I",
+										"IOB3_PGOOD_3V3_PORTS-O",
+										"IOB3_SMA_PWR_EN-O",
+										"IOB3_I2C_SWITCH_RST_L-O",
+										"IOB3_GLOBAL_ADDR_LR-O",
+										"IOB3_GLOBAL_ADDR_UD-O",
+										"IOB3_MCU_STRAP_P0_2-I",
+										"IOB3_MCU_VMON_12V_SSD-I";
+									#interrupt-cells = <2>;
+									interrupt-controller;
+									interrupt-parent = <&iob3_sma>;
+									interrupts = <1 IRQ_TYPE_LEVEL_LOW>;
+								};
+
+								gpio@52 {
+									compatible = "nxp,pca9555";
+									reg = <0x52>;
+									#gpio-cells = <2>;
+									gpio-controller;
+									gpio-line-names =
+										"",
+										"IOB3_SSD_PRSNT_L-I",
+										"",
+										"",
+										"",
+										"",
+										"",
+										"",
+										"IOB3_VLEAKDETECT1STATUS0-I",
+										"IOB3_VLEAKDETECT1STATUS1-I",
+										"",
+										"",
+										"",
+										"",
+										"",
+										"";
+									#interrupt-cells = <2>;
+									interrupt-controller;
+									interrupt-parent = <&iob3_sma>;
+									interrupts = <2 IRQ_TYPE_LEVEL_LOW>;
+								};
+							};
+						};
+					};
+
+					device@2 {
+						compatible = "usb10c4,ea90";
+						reg = <2>;
+						#gpio-cells = <2>;
+						gpio-controller;
+						gpio-line-names =
+							"IOB3_MCP_P0_2-B",
+							"IOB3_MCU_RST_L-O",
+							"IOB3_MCU_RECOVERY_L-O",
+							"IOB3_GLOBAL_WP-O",
+							"IOB3_GLOBAL_ADDR_L_R-O",
+							"IOB3_GLOBAL_ADDR_U_D-O",
+							"IOB3_PWR_EN-O",
+							"IOB3_MCU_READY_STATUS-I";
+						#interrupt-cells = <2>;
+						interrupt-controller;
+
+						/* CX9 FRU EEPROM bus */
+						i2c76: i2c {
+							#address-cells = <1>;
+							#size-cells = <0>;
+						};
+					};
+				};
+			};
+		};
+	};
+};
+
+&fmc {
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		label = "bmc";
+		spi-max-frequency = <50000000>;
+		spi-rx-bus-width = <2>;
+
+		status = "okay";
+#include "openbmc-flash-layout-64.dtsi"
+	};
+};
+
+&gpio0 {
+	gpio-line-names =
+		/* A0-A7 */ "", "", "", "", "", "", "", "",
+		/* B0-B7 */ "", "", "", "", "", "", "", "",
+		/* C0-C7 */ "", "BF4_USB_RST_L-O", "", "", "", "", "", "",
+		/* D0-D7 */ "", "", "", "", "", "FPGA_PEX_RST_L", "", "",
+		/* E0-E7 */ "RTL8221_PHY_RST_L-O", "RTL8211_PHY_INT_L-I",
+			    "", "", "", "", "", "MUX_SGPIO_SEL-O",
+		/* F0-F7 */ "", "", "", "", "", "", "", "",
+		/* G0-G7 */ "", "", "", "", "", "", "", "",
+		/* H0-H7 */ "", "", "", "", "", "", "", "",
+		/* I0-I7 */ "", "", "", "", "", "QSPI2_RST_L-O",
+			    "GLOBAL_WP_BMC-I", "BMC_DDR4_TEN-O",
+		/* J0-J7 */ "", "", "", "", "", "", "", "",
+		/* K0-K7 */ "", "", "", "", "", "", "", "",
+		/* L0-L7 */ "", "", "", "", "", "", "", "",
+		/* M0-M7 */ "USB_HUB_RST_N-O", "BMC_FRU_WP-O",
+			    "", "HMC_STBY_POWER_EN-O", "STBY_POWER_PG-I",
+			    "PCIE_EP_RST_L-O", "", "",
+		/* N0-N7 */ "", "", "", "", "", "", "", "",
+		/* O0-O7 */ "", "", "", "", "", "", "", "",
+		/* P0-P7 */ "", "", "", "", "", "", "", "",
+		/* Q0-Q7 */ "", "", "", "", "", "", "", "",
+		/* R0-R7 */ "", "SP0_AP_INTR_N-I", "", "", "", "", "", "",
+		/* S0-S7 */ "", "", "", "", "", "", "", "",
+		/* T0-T7 */ "", "", "", "", "", "", "", "",
+		/* U0-U7 */ "", "", "", "", "", "", "", "",
+		/* V0-V7 */ "", "", "", "", "", "", "", "",
+		/* W0-W7 */ "", "", "", "", "", "", "", "CPU_RST_L-I",
+		/* X0-X7 */ "", "", "", "", "", "", "", "",
+		/* Y0-Y7 */ "", "", "", "EMMC_RST-O", "", "", "", "",
+		/* Z0-Z7 */ "HMC_EROT_SPI_INT_L-I",
+			    "", "", "", "", "", "", "";
+};
+
+&gpio1 {
+	gpio-line-names =
+		/* A0-A7 */ "", "", "", "", "", "", "", "",
+		/* B0-B7 */ "", "", "", "", "AP_EROT_REQ-O",
+			    "EROT_AP_GNT-I", "IO_EXPANDER_INT_L-I", "",
+		/* C0-C7 */ "", "", "", "", "", "", "", "",
+		/* D0-D7 */ "", "", "", "", "", "", "",
+			    "I2C_SSIF_ALERT_L-I",
+		/* E0-E3 */ "", "", "", "";
+};
+
+/* SSIF (CPU0 host IPMI) */
+&i2c0 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+};
+
+/* BMC <-> HMC management (FRU proxy) */
+&i2c1 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+};
+
+&i2c2 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	gpio@20 {
+		compatible = "nxp,pca9555";
+		reg = <0x20>;
+		#gpio-cells = <2>;
+		gpio-controller;
+		gpio-line-names =
+			"B0_M0_SHDN_FORCE_L-O",
+			"B0_M0_STBY_POWER_PG-I",
+			"B0_M0_THERM_OVERT_L-I",
+			"B0_M0_THERM_WARN_L-I",
+			"B0_M0_GLOBAL_WP-O",
+			"B0_M0_USB_HUB0_RST_L-O",
+			"B0_M0_PRE_SYS_RST_L-O",
+			"B0_M0_LEAK_DETECT_ALERT_L-I",
+			"B0_M0_RUN_POWER_EN-O",
+			"B0_M0_RUN_POWER_PG-I",
+			"B0_M0_CPU_CHIPTHROT_L-O",
+			"B0_M0_SHDN_REQ_L-O",
+			"B0_M0_CPU_SHDN_OK_L-I",
+			"B0_M0_CPLD_READY-I",
+			"B0_M0_PWR_BRAKE_L-O",
+			"B0_M0_PWR_BRAKE_STATUS_L-I";
+		#interrupt-cells = <2>;
+		interrupt-controller;
+		interrupt-parent = <&gpio1>;
+		interrupts = <ASPEED_GPIO(B, 6) IRQ_TYPE_LEVEL_LOW>;
+		vcc-supply = <&standby_power_regulator>;
+	};
+
+	gpio@21 {
+		compatible = "nxp,pca9555";
+		reg = <0x21>;
+		#gpio-cells = <2>;
+		gpio-controller;
+		gpio-line-names =
+			"B0_M0_I2C_BUS_MUX_RESET_L-O",
+			"B0_M0_HPM_MCU_OK-I",
+			"B0_M0_CPU_L0_RST_IND_L-O",
+			"B0_M0_C0_SOCAMM_DAC_SEL0-O",
+			"B0_M0_C1_SOCAMM_DAC_SEL1-O",
+			"B0_M0_C0_SOCAMM_I2C_SEL_R-O",
+			"B0_M0_C1_SOCAMM_I2C_SEL_R-O",
+			"B0_M0_EEPROM_POWER_DISABLE-O",
+			"B0_M0_L0L1_RST_L-I",
+			"B0_M0_L2_RST_L-I",
+			"B0_M0_BRD_ID_0-I",
+			"B0_M0_BRD_ID_1-I",
+			"B0_M0_BMC_LEAK_TEST_L-O",
+			"B0_M0_MCU_BMC_ALERT_L-I",
+			"B0_M0_CPU_BOOT_COMPLETE_3V3-I",
+			"B0_M0_BMC_TO_GPU_MCU_I2C_EN-O";
+		#interrupt-cells = <2>;
+		interrupt-controller;
+		interrupt-parent = <&gpio1>;
+		interrupts = <ASPEED_GPIO(B, 6) IRQ_TYPE_LEVEL_LOW>;
+		vcc-supply = <&standby_power_regulator>;
+	};
+};
+
+/* HMC virtual EEPROM / sensor proxy */
+&i2c3 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+};
+
+/* MCIO expansion connector (HPM board 0) */
+&i2c4 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+};
+
+&i2c5 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	exp4: gpio@20 {
+		compatible = "nxp,pca9555";
+		reg = <0x20>;
+		#gpio-cells = <2>;
+		gpio-controller;
+		gpio-line-names =
+			"HMC_RST_R_L-O",
+			"HMC_RECOVERY_R-O",
+			"HMC_SPI_MUX_R_SEL-O",
+			"GLOBAL_WP-O",
+			"HMC_READY-I",
+			"HMC_PRSNT_R-I",
+			"BMC_SELF_PWR_CYCLE-O",
+			"1GB_NIC_ENABLE-O",
+			"PWR_LED_L-O",
+			"PWR_BTN_L-I",
+			"UID_LED_L-O",
+			"UID_BTN_L-I",
+			"FAULT_LED_L-O",
+			"USB2_HUB_RST_L-O",
+			"IOX_GPIO_P16_TP",
+			"WARN_LED_L-O";
+		#interrupt-cells = <2>;
+		interrupt-controller;
+		interrupt-parent = <&gpio1>;
+		interrupts = <ASPEED_GPIO(B, 6) IRQ_TYPE_LEVEL_LOW>;
+	};
+
+	gpio@21 {
+		compatible = "nxp,pca9555";
+		reg = <0x21>;
+		#gpio-cells = <2>;
+		gpio-controller;
+		gpio-line-names =
+			"BMC_HMC_MUX_SEL-O",
+			"BMC_TPM_MUX_SEL-O",
+			"BMC_USB2_MUX_SEL-O",
+			"HMC_PGOOD_3V3-I",
+			"BF3_AOC_NCSI_PRSNT_L-I",
+			"HDR_SPI_PRSNT_L-I",
+			"SW_NRESET_R_L-O",
+			"MUX_I2C_ESPI_SEL-O",
+			"I2C_BUS_MUX_RESET_L-O",
+			"USB_MUX_EN-O",
+			"PDB_TRAY_RST-O",
+			"USB_PWR_EN-O",
+			"RTC_CLR_L-O",
+			"I2C_RTC_ALERT_L-I",
+			"X86_TPM_RST_SEL_L-O",
+			"BMC_MUX_PI3DP_SEL-O";
+		#interrupt-cells = <2>;
+		interrupt-controller;
+		interrupt-parent = <&gpio1>;
+		interrupts = <ASPEED_GPIO(B, 6) IRQ_TYPE_LEVEL_LOW>;
+	};
+
+	rtc@6f {
+		compatible = "nuvoton,nct3018y";
+		reg = <0x6f>;
+	};
+};
+
+&i2c6 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	gpio@20 {
+		compatible = "ti,tca6408";
+		reg = <0x20>;
+		#gpio-cells = <2>;
+		gpio-controller;
+		gpio-line-names =
+			"", "",
+			"HMC_EROT_FATAL_ERROR_L-I", "",
+			"", "HMC_EROT_RECOVERY_L-O",
+			"HMC_EROT_RESET_L-O", "";
+		#interrupt-cells = <2>;
+		interrupt-controller;
+		interrupt-parent = <&gpio1>;
+		interrupts = <ASPEED_GPIO(B, 6) IRQ_TYPE_LEVEL_LOW>;
+	};
+
+	i2c-mux@70 {
+		compatible = "nxp,pca9546";
+		reg = <0x70>;
+		#address-cells = <1>;
+		i2c-mux-idle-disconnect;
+		#size-cells = <0>;
+
+		/* USB hub sideband */
+		i2c_usbhub: i2c@0 {
+			reg = <0>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		/* optional TPM mux (unused; primary TPM is SPI) */
+		i2c_tpm: i2c@1 {
+			reg = <1>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		/* DisplayPort/USB-C crossbar */
+		i2c_dp: i2c@2 {
+			reg = <2>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+	};
+};
+
+&i2c7 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	gpio@20 {
+		compatible = "nxp,pca9555";
+		reg = <0x20>;
+		#gpio-cells = <2>;
+		gpio-controller;
+		gpio-line-names =
+			"B1_M0_SHDN_FORCE_L-O",
+			"B1_M0_STBY_POWER_PG-I",
+			"B1_M0_THERM_OVERT_L-I",
+			"B1_M0_THERM_WARN_L-I",
+			"B1_M0_GLOBAL_WP-O",
+			"B1_M0_USB_HUB0_RST_L-O",
+			"B1_M0_PRE_SYS_RST_L-O",
+			"B1_M0_LEAK_DETECT_ALERT_L-I",
+			"B1_M0_RUN_POWER_EN-O",
+			"B1_M0_RUN_POWER_PG-I",
+			"B1_M0_CPU_CHIPTHROT_L-O",
+			"B1_M0_SHDN_REQ_L-O",
+			"B1_M0_CPU_SHDN_OK_L-I",
+			"B1_M0_CPLD_READY-I",
+			"B1_M0_PWR_BRAKE_L-O",
+			"B1_M0_PWR_BRAKE_STATUS_L-I";
+		#interrupt-cells = <2>;
+		interrupt-controller;
+		interrupt-parent = <&gpio1>;
+		interrupts = <ASPEED_GPIO(B, 6) IRQ_TYPE_LEVEL_LOW>;
+		vcc-supply = <&standby_power_regulator>;
+	};
+
+	gpio@21 {
+		compatible = "nxp,pca9555";
+		reg = <0x21>;
+		#gpio-cells = <2>;
+		gpio-controller;
+		gpio-line-names =
+			"B1_M0_I2C_BUS_MUX_RESET_L-O",
+			"B1_M0_HPM_MCU_OK-I",
+			"B1_M0_CPU_L0_RST_IND_L-O",
+			"B1_M0_C0_SOCAMM_DAC_SEL0-O",
+			"B1_M0_C1_SOCAMM_DAC_SEL1-O",
+			"B1_M0_C0_SOCAMM_I2C_SEL_R-O",
+			"B1_M0_C1_SOCAMM_I2C_SEL_R-O",
+			"B1_M0_EEPROM_POWER_DISABLE-O",
+			"B1_M0_L0L1_RST_L-I",
+			"B1_M0_L2_RST_L-I",
+			"B1_M0_BRD_ID_0-I",
+			"B1_M0_BRD_ID_1-I",
+			"B1_M0_BMC_LEAK_TEST_L-O",
+			"B1_M0_MCU_BMC_ALERT_L-I",
+			"B1_M0_CPU_BOOT_COMPLETE_3V3-I",
+			"B1_M0_BMC_TO_GPU_MCU_I2C_EN-O";
+		#interrupt-cells = <2>;
+		interrupt-controller;
+		interrupt-parent = <&gpio1>;
+		interrupts = <ASPEED_GPIO(B, 6) IRQ_TYPE_LEVEL_LOW>;
+		vcc-supply = <&standby_power_regulator>;
+	};
+};
+
+/* SSIF (CPU1 host IPMI) */
+&i2c8 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+};
+
+&i2c9 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	gpio@20 {
+		compatible = "nxp,pca9555";
+		reg = <0x20>;
+		#gpio-cells = <2>;
+		gpio-controller;
+		gpio-line-names =
+			"PDB_STRAP-I",
+			"STBY_POWER_EN-O",
+			"STBY_PWR_OK-I",
+			"", "",
+			"MAIN_PWR_EN-O",
+			"MAIN_PWR_OK-I",
+			"PDB_GLB_WP-O",
+			"PDB_PWR_BRK_L-I",
+			"FAN_PRSNT-I",
+			"", "",
+			"HSC4_S5_OR_S0_N-O",
+			"", "", "";
+		#interrupt-cells = <2>;
+		interrupt-controller;
+		interrupt-parent = <&gpio1>;
+		interrupts = <ASPEED_GPIO(B, 6) IRQ_TYPE_LEVEL_LOW>;
+	};
+
+	eeprom@50 {
+		compatible = "atmel,24c02";
+		reg = <0x50>;
+		pagesize = <8>;
+	};
+
+	gpio@75 {
+		compatible = "nxp,pca9539";
+		reg = <0x75>;
+		#gpio-cells = <2>;
+		gpio-controller;
+		gpio-line-names =
+			"SNN_PDB_RUN_IO0_A_R_PG-I",
+			"RST_STBY_R_L-O",
+			"SNN_PDB_RUN_IO0_B_R_EN-O",
+			"PSU1_PRSNT_R_N-O",
+			"PSU2_PRSNT_R_N-O",
+			"PSU3_PRSNT_R_N-O",
+			"PSU4_PRSNT_R_N-O",
+			"PDB_12V_PG_R-I",
+			"PDB_12V_2_PG_R-I",
+			"PDB_12V_2_EN_R-O",
+			"PDB_12V_EN_N_R-O",
+			"",
+			"HSC_PG_VIN_PG_R-I",
+			"PDB_PSU_SMB_ALERT_L_R-O",
+			"SNN_JSB2_17_R-I",
+			"TRAY_RST_L_R-I";
+		#interrupt-cells = <2>;
+		interrupt-controller;
+		interrupt-parent = <&gpio1>;
+		interrupts = <ASPEED_GPIO(B, 6) IRQ_TYPE_LEVEL_LOW>;
+	};
+};
+
+&i2c10 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	eeprom@50 {
+		compatible = "atmel,24c02";
+		reg = <0x50>;
+		pagesize = <8>;
+	};
+};
+
+/* Realtek Ethernet switch config EEPROM */
+&i2c11 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+};
+
+/* BMC EROT */
+&i2c12 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+};
+
+&i2c13 {
+	clock-frequency = <400000>;
+	mctp-controller;
+	multi-master;
+
+	status = "okay";
+
+	mctp@18 {
+		compatible = "mctp-i2c-controller";
+		reg = <(0x18 | I2C_OWN_SLAVE_ADDRESS)>;
+	};
+
+	gpio@38 {
+		compatible = "nxp,pca9554";
+		reg = <0x38>;
+		#gpio-cells = <2>;
+		gpio-controller;
+		gpio-line-names =
+			"SSD0_PRSNT_L-I",
+			"E1S_PWR_EN-O",
+			"SSD0_PWRDIS-O",
+			"I2C_PDB_ALERT_L-I",
+			"BMC_SSD0_RST_L-O",
+			"GLOBAL_WP_E1S-O",
+			"12V_SSD0_PGD-I",
+			"SSD0_LED-O";
+		#interrupt-cells = <2>;
+		interrupt-controller;
+		interrupt-parent = <&gpio1>;
+		interrupts = <ASPEED_GPIO(B, 6) IRQ_TYPE_LEVEL_LOW>;
+	};
+};
+
+/* MCIO expansion connector (HPM board 1) */
+&i2c14 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+};
+
+/* USB-C PD controller */
+&i2c15 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+};
+
+&mac0 {
+	phy-handle = <&ethphy0>;
+	phy-mode = "rgmii-id";
+	pinctrl-0 = <&pinctrl_rgmii1_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&mdio0 {
+	status = "okay";
+
+	ethphy0: ethernet-phy@0 {
+		compatible = "ethernet-phy-ieee802.3-c22";
+		reg = <0>;
+	};
+};
+
+/* BMC <-> host CPU UART */
+&uart1 {
+	status = "okay";
+};
+
+/* Serial-over-LAN */
+&uart3 {
+	status = "okay";
+};
+
+/* BMC debug console */
+&uart5 {
+	status = "okay";
+};
+
+&uart_routing {
+	status = "okay";
+};
+
+&vhub {
+	status = "okay";
+};
+
+&video {
+	memory-region = <&video_engine_memory>;
+
+	status = "okay";
+};
-- 
2.43.0


