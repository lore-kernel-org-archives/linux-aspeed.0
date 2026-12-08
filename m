Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 661E3606A69B
	for <linux-aspeed@archiver.kernel.org>; Tue,  8 Dec 2026 00:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GUg8Kl+L
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk0M06pLqz2y71;
	Tue, 08 Dec 2026 11:33:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c207::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796690012;
	cv=pass; b=nX98TLvrmyrfINtl10OEsIFVBdxBMfRxKCkaCaYWdGIAtdz7ziuKxTtpMNy5bqCFi/u537EbxuMa8LajBYW7lh+AxUp3UmYPmfE0fj0V7RMnyyNFzfwpthL4qbAs0z4HGiXn8Vm+TnQ3QX2ZsVV/RySyFgGtfZKvF3CnI1WZ6dLBcfzngrd52vBuDXopnoLYXjaztgwLePSEH/wG2BKefWcjfEKv/OzUC5QGUfnk5es3eWO7Ke7b+t1awo+IHeMMf2XS5gxKZhJ2jh3GhJmizYchCBX7fS2+h4IUD17XaOuxYdpCj7l7RHy3MvwG88YvUvxigy/xaEETg9PjrIMi/g==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796690012; c=relaxed/relaxed;
	bh=goL7+cFXgsFXyZhizhx7Gu3wjHPEl2wUJsY59wOMSIU=;
	h=Date:From:To:Cc:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:In-Reply-To:MIME-Version; b=lvg7o4blj3qVDqp4FETiNUZi++8HjZMlFIONrE/kOz5fv9Ytf0FYorfW2IaSJA/xRWH9WOvmQ24ZA5IirLq7AYUQHhOHJbAivn1iBUAgj2n3lqlBoXzNSYe7lCpvkzgN8eGa8TaD07FQaCyxIXTylKtBA9U5Da14GBieyFkLbTQcBzB489fA3ofO9BovJOLD/xCi7sTg2HEUsm59Pr6vOtsgHJlsS72wZGMUH/041hqOptvoFl8ga8rBEYMGpy8JgNQGSn3UPb0Z4Sd+5pbNXNPJdlhr4EWmj+moXKz92hpoR3vXB1sYGvDww5+VxqnT3CTY3TRvbQAbYQxg6aq7ww==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GUg8Kl+L; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=peng.fan@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GUg8Kl+L;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=peng.fan@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c207::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk0M007V6z2xqL
	for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 11:33:31 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V8HG2yek5xyz1EolHzzxmgd7OY3Xyd/Jcf34ouiCvXbta3E/CLW9qj8ZXn6UYhKrwFBdzvUvbO6/TO67rerX5PG08BYGgr1dZv/lYWarQ1dRjXWqrxKbFQnaMfO7QuMuUixUNdIGe3DKc1oadtr6M+urQzdw1xoiAkILS+3E2WHnziMNqrH9HZGT8B0wSgNu6fOYXynNfpPnR2jAeCKgSbLKOerxliwV2l21c+zhiyTPedhQn0aXlt3p4fxXZJiKejXYLrWYeZX5Rn8nMKgpFlsI79oNl8Ll3dIsuHetwmBsUvimmLvSrENu7z+1wgi0p1XhPEtkqCUafqItLlyoUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=goL7+cFXgsFXyZhizhx7Gu3wjHPEl2wUJsY59wOMSIU=;
 b=k6OxskJng5+KkzzPemEUYroP/mYrh7np8TVxF5XJexxKIu0Rq5/xIy2C2gPlqv0jCrO9A/uwTbUZXgWYjplavd5r9Imd3vlt1nARHtnWetfsDc7291NwW6+99fsY7z0chp79B6ZsrCYC/KLfiGfVuJDKLGqHix+ZPMABemZNgxtLAvcC4yAyKcA/9/cdPJyr93KnginoUuVbd0uU3Dvkbi0QWGC77ldsbn/0hcDoKtEdJMPTS+ugFMBVtsOZkUr2dZ3JQjEUzOLv6/tn+Hb1hqlvTvk+KUJSQSC7BOOaKGciEdmD1eFYiWrRifMn7fCaOiz2iaqZ+BCSm77UAR8/4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=goL7+cFXgsFXyZhizhx7Gu3wjHPEl2wUJsY59wOMSIU=;
 b=GUg8Kl+Lx0i2hF9F6JjyUvutHbws/rtHgxRhB3UA6nNRgXFbPaKuI47WvDqjSKPHz8tnYp6fKw/cnerlfMTTUwh/iD8twDM6oWmODZ88jQfiRfQJdTpievaO/Amwzw4dMWFW0S5cFlgA8KZ6VwDtU6tBZIv4CyQaXRe5andip8BX4nqzZ65ls/CMrix/aWMlZ9GpPL3njGXViBnckS9hpcgbGFInkwZHNKOcrcTc1Wg7KpL2AbZt/8YmWQgPWvhE3g6ZZP0BxzcDBr9b1HVvcjnPfqEJUdajiwL32XVEcaKUIIPMl2++7nba4zCkmkEJ3zZucjjbbHWAgpNX13cfGQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by PA4PR04MB9223.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 00:33:12 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:33:12 +0000
Date: Tue, 8 Dec 2026 08:38:26 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Konrad Dybcio <konradybcio@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
	Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Taichi Sugaya <sugaya.taichi@socionext.com>,
	Takao Orito <orito.takao@socionext.com>,
	Duje =?utf-8?Q?Mihanovi=C4=87?= <duje@dujemihanovic.xyz>,
	Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
	Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Martin Tuma <martin.tuma@digiteqautomotive.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Lee Jones <lee@kernel.org>, Jiawen Wu <jiawenwu@trustnetic.com>,
	Mengyuan Lou <mengyuanlou@net-swift.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Linus Walleij <linusw@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>,
	linux-acpi@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	imx@lists.linux.dev, linux-media@vger.kernel.org,
	mfd@lists.linux.dev, netdev@vger.kernel.org,
	linux-gpio@vger.kernel.org, linux-tegra@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH RFT 11/19] clk: imx: Pass struct device * in clock
 registration
Message-ID: <axdRgpptABbVUdj9@shlinux89>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-11-c6e928b44ea4@oss.qualcomm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-11-c6e928b44ea4@oss.qualcomm.com>
X-ClientProxiedBy: SI2PR02CA0016.apcprd02.prod.outlook.com
 (2603:1096:4:194::9) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|PA4PR04MB9223:EE_
X-MS-PublicTrafficType: Email
client-request-id: cc3c2b05-94bf-4ee7-9c68-94cd3d77d7de
request-id: 1ab3242d-bcb3-41d7-973d-08df54c2d752
X-MS-Office365-Filtering-Correlation-Id: 1ab3242d-bcb3-41d7-973d-08df54c2d752
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|19092799006|376014|7416014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261009223027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	tsQKbeAvWSgjwSzu0F/SOCXSn3IzQClFdHOIng4EWgGdzVjuUV+hDNmgZ5YJPAPEQSUfupIwED/bQNxsKNQ3YTNWQX03JUut71MAuRtgWVZhb1fSQeDfOxXVhmrzBp5MwBHqCmgknnwSWAgtS++M3UcBe1ieboyexF7yuDoBniyHjSwocrl5lfrmzqFQBJgPuimvHYi9iMCuG6Bcx/XGnvlJLOU5ztA28MfSA3er9HLi2FVxBzzC+B92zZvSiOymNukiCsVfgAnDYuHeMTBYXEi+DCkmdPJcgZH/KbC8aoMubCS+hyQCbuialT7HQMWqHaPPlrWehCuJ220z37e6RJJec115Z59TrxV4pMHTWu8l60fCA/DMxvKOTJ7v7D31rXVSks3N2F0GoPvkfyHCrpi0EzE1XqqbuHjP0JrHW4b2TYcRZh1LWn0bxzeyMphwT4pQDMPscFcBN6UmzHr/+FfwZElZtBLht/yGoOLmcuuaGD6hb8l96/7M0X2zaE4164vUWocP6HLwbxTMhYDeLWFga+aZRhRMOZlGHnTO/Vr7sCNbCDdsaRucDmyS2pT2R9VaVIvE1yNQT4lT32b2Ld+tbRhOIG3Xj6hCecWNrIHlh7dzfdLB/Q6HRf9NfZKxC7iSfSaPgMr97Hu/wWXKEQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(19092799006)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?oGNNH7chYtCjoS4b95lXs3O9elCubD3l/tcmUwbx4JcDTWIM3Lh25QsecI3P?=
 =?us-ascii?Q?nHr49xBvzizfUIfBEhdUBCxuADj2PQe3A5Cg/B2CC2UI1j4gfhBPF7aaKvkx?=
 =?us-ascii?Q?hvm+7jU03JhPjDg8G1425VIBtC2tKlSgHr6QB2YHKgrFRcv3NwzB8wy3vkeg?=
 =?us-ascii?Q?zrvTiCikxkfT+BfYk/G9TPEIyAtIt/HKQx/tHugVuyFeCt/FBQRBNnh0GlYc?=
 =?us-ascii?Q?8GA0NBYlQKfIK0lBB0dXhxvsGPI224ItgXAfHw2mIUDBrYyMtzBlzTbsgQ8g?=
 =?us-ascii?Q?MacX42b/uuG0tLH8pqoGgaCEzqE+Z8M5eH7LL2tRyRMtc6+spNk5mCEFYPMp?=
 =?us-ascii?Q?dFROphrnRpvtF2QcRhBIhFw+iMGLLYvaNFWPkiEhSQbIhE8Rn+kQS8ZVMqAl?=
 =?us-ascii?Q?WhmJ784XWN7qdjpCEpU12lqdu1PWMq9G6a+d/C5euy06cx++GSTypWlLiOK6?=
 =?us-ascii?Q?sFMHlOba/5yR1B2LfhaiiID0PLa9sTAxrOObB9/fsqm2qp4Z+2/miQ3bfUZc?=
 =?us-ascii?Q?1Hjrrpcp7AzWSb5WCqJMGCMCcNLWIm8GCNiaKW31nTKyvT1cWrcTCHx57rZ6?=
 =?us-ascii?Q?A3+JKV8HwUWUMRhQJaEGaLJPlqMXpazqsDJ7WEORclL8kMGxJWPMbp2eh4zi?=
 =?us-ascii?Q?zEXvp5W7vWYGjExPjzDVHUEeQVz5fZY6bOqOVD/XQmqTONgkFbEFIRzicUvH?=
 =?us-ascii?Q?aSXSIkCVeI2EW875up2XA9wX2x94PqtRqpLabQS7Rp+eQK6wyEYpJvLByG16?=
 =?us-ascii?Q?rcaqCMw116mVRh7b1nR3SN//lo9aYb9aTacwsuM02x0RyE426DNPaZGrEsIL?=
 =?us-ascii?Q?ULE6K9eSuUp7qtT6R+nktjYgT5pImQL85d7bSugzjxKrb3E+nIhQU4J5F0Lq?=
 =?us-ascii?Q?eGNaWYbG+5kbVVuniu/tBRw3dl4mBGhRzcZpwmIpi4q7KAKhZUPcClWpRBxk?=
 =?us-ascii?Q?d9KaSvx39mr2fccjgJnnGQqPbpqweT0ZkhWwL8+mAaLnnFx7+uBxbBXnBgwm?=
 =?us-ascii?Q?qkuMg3JuJk0z8Lp56UMoBaYfS5JVZGf+z00f4X3AWz6/xgj3czlnjhTRAQgx?=
 =?us-ascii?Q?UbYf+Po9mbUk5VPlVzz0laAsjW5m6uZlWtrw8BcS2H9hR1qrO+k5t5kB0FSg?=
 =?us-ascii?Q?CpFPMMNT/n+z2oTTSgcRYH5GVo86lChl93NYhlWnvKjKBQFmYDeapfgd/yJ0?=
 =?us-ascii?Q?P4JnmQWNb6esVPikwAA8G1Gyl3ufDdx02EhWC8JMoTY6lI2Nec9qgSSsMIFX?=
 =?us-ascii?Q?/D7DLZXhgGQzf0RbTg86d8xDRyn54DlwPDZm6PAL9NOR94cfUQGKGMxFvdok?=
 =?us-ascii?Q?goZlTjrGFdm/LLWmm7dB/w4HRDtMfM3VFq+RrOmPk71pmpAom/05+dY77PHm?=
 =?us-ascii?Q?AocZMffeIui1/x3LPyACjZYJUecwT6/wEkoY77GXwytkePYdTuW4ks2dPxYE?=
 =?us-ascii?Q?/8S3slMCAF/MuBaFRG6uy9yMo3AhCSev+kPcUWR3GQyICrprnmhv9eCF8yRE?=
 =?us-ascii?Q?8CwpBVcGNq05ECfRV7HnLKJH9/ZKMnrug573sFIIssZVzEXtgm/YoObeP9rB?=
 =?us-ascii?Q?WoI5NZWBCs3LLJuFyEBW/IsuzJA5FLoL+OBqGLToOYYz/PznPLAO0PRzj8lS?=
 =?us-ascii?Q?r8ypPv/npwCo4KjuFKbSPir8qFWWI0tvxyuRdJe7WRDtqaaZ6+RASlbK3/jx?=
 =?us-ascii?Q?CKML9UFBQ5n9MNx+FduIDXKLxT5vbfgyvEvdWooeehNiJ6BKfmy7QnghHQ9c?=
 =?us-ascii?Q?ioUxvQ9u0Lp6iurgEBcsMS1FEfGHpL48VaZGrWEgzCm3yBV1vsCV?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ab3242d-bcb3-41d7-973d-08df54c2d752
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:33:12.4281
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CVASnHraYBjfyWIBX0ZV/SzZCRqsQ/YZmOZ38RWPjU82tnW25pdDTwbCU8kd5CVifKI//3pL1uFT2rqb0Qj52GHwsUXJxF+RmjhR8ZZne//D8kLLL3OBscO74ZQF97MB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB9223
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 05:40:48PM +0100, Konrad Dybcio wrote:
>From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>
>Clock registration functions allow the clocks to be associated with
>their provider, e.g. to track their runtime PM state. Pass the nearby

For the SoCs listed below, there is no runtime for clock generator, they
are always on when SoC is powered up.

Not sure whether there are other benifits.

>struct device ptr to enable that.
>
>Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>---
> drivers/clk/imx/clk-composite-93.c | 10 +++++-----
> drivers/clk/imx/clk-frac-pll.c     |  7 +++----
> drivers/clk/imx/clk-fracn-gppll.c  | 18 +++++++++---------
> drivers/clk/imx/clk-imx8mm.c       | 24 ++++++++++++++++--------
> drivers/clk/imx/clk-imx8mn.c       | 24 ++++++++++++++++--------
> drivers/clk/imx/clk-imx8mp.c       | 30 ++++++++++++++++++++----------
> drivers/clk/imx/clk-imx8mq.c       | 28 +++++++++++++++++++---------

For i.MX8M, seems composite clks are not handled in your changes.

Thanks
Peng

