Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EE8606A31D
	for <linux-aspeed@archiver.kernel.org>; Mon,  7 Dec 2026 23:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMndvt+h
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjyQl61dWz2yPR;
	Tue, 08 Dec 2026 10:06:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796661761;
	cv=none; b=F90KobnOJSKiMG6SkF7zdVFCBup1MCOchSOUVTnUQAnohxA4F2cx5dxX+WTNdXMXFbR75SYF2qTyXxdyA2mQrfbt7pSr01nyEganMFbkqPKjTr4tExYZyyV0I49xv+1t6Ok5L8BY0qDhcRKWYhfmxycKqHn/RTkwHuScBawAUNKanute9aeLjlNDsnkDEsJu8iIFPGK/mlsAnR4SWRTKKAuGweoSMLfv/rkOFkYrQQqejv4d1ofHkP5z6Ds6FTv868jyLUEf4JzPDxLKVO8DzdGRWTS1Nz4QiAz99pwnynpDFiYJuWvlmj22AnN13BxGw9AFRJ333q88ot4b8SGjLw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796661761; c=relaxed/relaxed;
	bh=1XDFXbEqzetnfqbcv2NDLXJwKj31CdOaIchs8/BaAjA=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=VILDqHtuf09a+ivBqR3Iw0Dsc9dnQ4+Tc93Z0+lJv1WFeVl5D3CbQYvyA31lR7Z6Dxgx+H/SWG+i1yDlz90ZTtQgd+AMCmFpuwHMxWA9Ts7fXr6gVUU3dvIScVNF5edbql+cQO3PD3V+bv0bsU17EeCZkps3DVxO37QT7T9SkDuRPltTZrGAPEVYrExZF9V7vbTcy5PGngHIXI3OQ6GqsJZh0HGOmtDDKIU6exERIV/hJT/+EUUzc5UOXUrGUjU+juJKqvd7FAGBkxvlacj+IA6ioO8QjxJtfXXI8yYsZZR/1igi9A+Fog+JlgbFhsWQ35UHAMTMi7lIan8aODuzOA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMndvt+h; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=konradybcio@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMndvt+h;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=konradybcio@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjnvh5fnDz2xSS
	for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 03:42:40 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3B18441819;
	Mon,  7 Dec 2026 16:42:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 697621F00A12;
	Mon,  7 Dec 2026 16:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661759;
	bh=1XDFXbEqzetnfqbcv2NDLXJwKj31CdOaIchs8/BaAjA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XMndvt+h0EpQ68oAxY/jVIcq5ZLs00YM5SpdJ6wUqBMbt13WEhulmkv5e/dWVsI9C
	 4sJK43Gf4MicRrOROXALSWL8BSdnOEctO4TwKHB2lISBpESkDKjUhGyxmdNYws7ARQ
	 zHo2Mbqh/580QYelnix4rSZecr/rTjiM/zgBNj/s4CfjYcsvzp9egl6mUBT5JQFFvS
	 ZLxllPvrVahXDvtw/tnrCAksndZ2wXK5rY86UA1NXLfc5AA+LrNoVGv9d5pP4U34+O
	 VS3bDdxvnQcYYjRPq7YJqhTeXavBKAmXW7TQt5YVDkIXFxIoSNISDycTjiznBrbfI3
	 kWQsUzmhfd9kQ==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:42 +0100
Subject: [PATCH RFT 05/19] clk: mediatek: Pass struct device * in clock
 registration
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-topic-clk_chore_nulldev-v1-5-c6e928b44ea4@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Tan Siewert <tan.siewert@9elements.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Taichi Sugaya <sugaya.taichi@socionext.com>, 
 Takao Orito <orito.takao@socionext.com>, 
 =?utf-8?q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>, 
 Andrew Lunn <andrew@lunn.ch>, Gregory Clement <gregory.clement@bootlin.com>, 
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
 Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Martin Tuma <martin.tuma@digiteqautomotive.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Lee Jones <lee@kernel.org>, Jiawen Wu <jiawenwu@trustnetic.com>, 
 Mengyuan Lou <mengyuanlou@net-swift.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>
Cc: linux-acpi@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 imx@lists.linux.dev, linux-media@vger.kernel.org, mfd@lists.linux.dev, 
 netdev@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-tegra@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=10582;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=VIhjnuObO4Vg0jrUj/cu6olwbLbyVOOK9AGAJhVeLuM=;
 b=+FOB0WN2dPJwqFPQsGlRS9D4pi442VjFJgqBp5adgNxNO0ksT8jf79uqPQsTcI9G5b8KOQHM0
 tilxZITZAUQDplfuIvxEvQtWIFoCxn2wNevgXVuquizSQtOm95ePzWA
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Clock registration functions allow the clocks to be associated with
their provider, e.g. to track their runtime PM state. Pass the nearby
struct device ptr to enable that.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/clk/mediatek/clk-apmixed.c           |  7 ++++---
 drivers/clk/mediatek/clk-mt6765.c            |  4 ++--
 drivers/clk/mediatek/clk-mt6795-apmixedsys.c |  2 +-
 drivers/clk/mediatek/clk-mt7629.c            |  4 ++--
 drivers/clk/mediatek/clk-mt8173-apmixedsys.c |  2 +-
 drivers/clk/mediatek/clk-mt8188-topckgen.c   |  4 ++--
 drivers/clk/mediatek/clk-mt8195-topckgen.c   |  4 ++--
 drivers/clk/mediatek/clk-mt8196-vlpckgen.c   |  2 +-
 drivers/clk/mediatek/clk-mtk.c               | 14 ++++++++------
 drivers/clk/mediatek/clk-mtk.h               | 11 +++++++----
 10 files changed, 30 insertions(+), 24 deletions(-)

diff --git a/drivers/clk/mediatek/clk-apmixed.c b/drivers/clk/mediatek/clk-apmixed.c
index 16e8a325b5bf..f09b6daedc9f 100644
--- a/drivers/clk/mediatek/clk-apmixed.c
+++ b/drivers/clk/mediatek/clk-apmixed.c
@@ -70,8 +70,9 @@ static const struct clk_ops mtk_ref2usb_tx_ops = {
 	.unprepare	= mtk_ref2usb_tx_unprepare,
 };
 
-struct clk_hw *mtk_clk_register_ref2usb_tx(const char *name,
-			const char *parent_name, void __iomem *reg)
+struct clk_hw *mtk_clk_register_ref2usb_tx(struct device *dev,
+			const char *name, const char *parent_name,
+			void __iomem *reg)
 {
 	struct mtk_ref2usb_tx *tx;
 	struct clk_init_data init = {};
@@ -89,7 +90,7 @@ struct clk_hw *mtk_clk_register_ref2usb_tx(const char *name,
 	init.parent_names = &parent_name;
 	init.num_parents = 1;
 
-	ret = clk_hw_register(NULL, &tx->hw);
+	ret = clk_hw_register(dev, &tx->hw);
 
 	if (ret) {
 		kfree(tx);
diff --git a/drivers/clk/mediatek/clk-mt6765.c b/drivers/clk/mediatek/clk-mt6765.c
index 71956a528fa4..c2e7961da673 100644
--- a/drivers/clk/mediatek/clk-mt6765.c
+++ b/drivers/clk/mediatek/clk-mt6765.c
@@ -773,9 +773,9 @@ static int clk_mt6765_top_probe(struct platform_device *pdev)
 	if (!clk_data)
 		return -ENOMEM;
 
-	mtk_clk_register_fixed_clks(fixed_clks, ARRAY_SIZE(fixed_clks),
+	mtk_clk_register_fixed_clks(&pdev->dev, fixed_clks, ARRAY_SIZE(fixed_clks),
 				    clk_data);
-	mtk_clk_register_factors(top_divs, ARRAY_SIZE(top_divs),
+	mtk_clk_register_factors(&pdev->dev, top_divs, ARRAY_SIZE(top_divs),
 				 clk_data);
 	mtk_clk_register_muxes(&pdev->dev, top_muxes,
 			       ARRAY_SIZE(top_muxes), node,
diff --git a/drivers/clk/mediatek/clk-mt6795-apmixedsys.c b/drivers/clk/mediatek/clk-mt6795-apmixedsys.c
index a2b2deb68990..79d1a140f298 100644
--- a/drivers/clk/mediatek/clk-mt6795-apmixedsys.c
+++ b/drivers/clk/mediatek/clk-mt6795-apmixedsys.c
@@ -156,7 +156,7 @@ static int clk_mt6795_apmixed_probe(struct platform_device *pdev)
 	if (ret)
 		goto free_clk_data;
 
-	hw = mtk_clk_register_ref2usb_tx("ref2usb_tx", "clk26m", base + REG_REF2USB);
+	hw = mtk_clk_register_ref2usb_tx(dev, "ref2usb_tx", "clk26m", base + REG_REF2USB);
 	if (IS_ERR(hw)) {
 		ret = PTR_ERR(hw);
 		dev_err(dev, "Failed to register ref2usb_tx: %d\n", ret);
diff --git a/drivers/clk/mediatek/clk-mt7629.c b/drivers/clk/mediatek/clk-mt7629.c
index e154771b1b8b..b1ed2dc6dcce 100644
--- a/drivers/clk/mediatek/clk-mt7629.c
+++ b/drivers/clk/mediatek/clk-mt7629.c
@@ -558,10 +558,10 @@ static int mtk_topckgen_init(struct platform_device *pdev)
 	if (!clk_data)
 		return -ENOMEM;
 
-	mtk_clk_register_fixed_clks(top_fixed_clks, ARRAY_SIZE(top_fixed_clks),
+	mtk_clk_register_fixed_clks(&pdev->dev, top_fixed_clks, ARRAY_SIZE(top_fixed_clks),
 				    clk_data);
 
-	mtk_clk_register_factors(top_divs, ARRAY_SIZE(top_divs),
+	mtk_clk_register_factors(&pdev->dev, top_divs, ARRAY_SIZE(top_divs),
 				 clk_data);
 
 	mtk_clk_register_composites(&pdev->dev, top_muxes,
diff --git a/drivers/clk/mediatek/clk-mt8173-apmixedsys.c b/drivers/clk/mediatek/clk-mt8173-apmixedsys.c
index 51f51dd6aa18..c44ed0c38e0a 100644
--- a/drivers/clk/mediatek/clk-mt8173-apmixedsys.c
+++ b/drivers/clk/mediatek/clk-mt8173-apmixedsys.c
@@ -161,7 +161,7 @@ static int clk_mt8173_apmixed_probe(struct platform_device *pdev)
 	if (r)
 		goto free_clk_data;
 
-	hw = mtk_clk_register_ref2usb_tx("ref2usb_tx", "clk26m", base + REGOFF_REF2USB);
+	hw = mtk_clk_register_ref2usb_tx(dev, "ref2usb_tx", "clk26m", base + REGOFF_REF2USB);
 	if (IS_ERR(hw)) {
 		r = PTR_ERR(hw);
 		dev_err(dev, "Failed to register ref2usb_tx: %d\n", r);
diff --git a/drivers/clk/mediatek/clk-mt8188-topckgen.c b/drivers/clk/mediatek/clk-mt8188-topckgen.c
index 4abc8161cf51..c51d9b6dd1ce 100644
--- a/drivers/clk/mediatek/clk-mt8188-topckgen.c
+++ b/drivers/clk/mediatek/clk-mt8188-topckgen.c
@@ -1270,12 +1270,12 @@ static int clk_mt8188_topck_probe(struct platform_device *pdev)
 		goto free_top_data;
 	}
 
-	r = mtk_clk_register_fixed_clks(top_fixed_clks, ARRAY_SIZE(top_fixed_clks),
+	r = mtk_clk_register_fixed_clks(&pdev->dev, top_fixed_clks, ARRAY_SIZE(top_fixed_clks),
 					top_clk_data);
 	if (r)
 		goto free_top_data;
 
-	r = mtk_clk_register_factors(top_divs, ARRAY_SIZE(top_divs), top_clk_data);
+	r = mtk_clk_register_factors(&pdev->dev, top_divs, ARRAY_SIZE(top_divs), top_clk_data);
 	if (r)
 		goto unregister_fixed_clks;
 
diff --git a/drivers/clk/mediatek/clk-mt8195-topckgen.c b/drivers/clk/mediatek/clk-mt8195-topckgen.c
index f91d7f1aecd6..51fac853621c 100644
--- a/drivers/clk/mediatek/clk-mt8195-topckgen.c
+++ b/drivers/clk/mediatek/clk-mt8195-topckgen.c
@@ -1274,12 +1274,12 @@ static int clk_mt8195_topck_probe(struct platform_device *pdev)
 		goto free_top_data;
 	}
 
-	r = mtk_clk_register_fixed_clks(top_fixed_clks, ARRAY_SIZE(top_fixed_clks),
+	r = mtk_clk_register_fixed_clks(&pdev->dev, top_fixed_clks, ARRAY_SIZE(top_fixed_clks),
 					top_clk_data);
 	if (r)
 		goto free_top_data;
 
-	r = mtk_clk_register_factors(top_divs, ARRAY_SIZE(top_divs), top_clk_data);
+	r = mtk_clk_register_factors(&pdev->dev, top_divs, ARRAY_SIZE(top_divs), top_clk_data);
 	if (r)
 		goto unregister_fixed_clks;
 
diff --git a/drivers/clk/mediatek/clk-mt8196-vlpckgen.c b/drivers/clk/mediatek/clk-mt8196-vlpckgen.c
index 814709db2924..9f5ecca3c87c 100644
--- a/drivers/clk/mediatek/clk-mt8196-vlpckgen.c
+++ b/drivers/clk/mediatek/clk-mt8196-vlpckgen.c
@@ -654,7 +654,7 @@ static int clk_mt8196_vlp_probe(struct platform_device *pdev)
 	if (IS_ERR(regmap))
 		return PTR_ERR(regmap);
 
-	r = mtk_clk_register_factors(vlp_divs, ARRAY_SIZE(vlp_divs), clk_data);
+	r = mtk_clk_register_factors(dev, vlp_divs, ARRAY_SIZE(vlp_divs), clk_data);
 	if (r)
 		goto free_clk_data;
 
diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 26e5e177929f..f460a9d2f4f9 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -85,7 +85,8 @@ void mtk_free_clk_data(struct clk_hw_onecell_data *clk_data)
 }
 EXPORT_SYMBOL_GPL(mtk_free_clk_data);
 
-int mtk_clk_register_fixed_clks(const struct mtk_fixed_clk *clks, int num,
+int mtk_clk_register_fixed_clks(struct device *dev,
+				const struct mtk_fixed_clk *clks, int num,
 				struct clk_hw_onecell_data *clk_data)
 {
 	int i;
@@ -102,7 +103,7 @@ int mtk_clk_register_fixed_clks(const struct mtk_fixed_clk *clks, int num,
 			continue;
 		}
 
-		hw = clk_hw_register_fixed_rate(NULL, rc->name, rc->parent, 0,
+		hw = clk_hw_register_fixed_rate(dev, rc->name, rc->parent, 0,
 					      rc->rate);
 
 		if (IS_ERR(hw)) {
@@ -151,7 +152,8 @@ void mtk_clk_unregister_fixed_clks(const struct mtk_fixed_clk *clks, int num,
 }
 EXPORT_SYMBOL_GPL(mtk_clk_unregister_fixed_clks);
 
-int mtk_clk_register_factors(const struct mtk_fixed_factor *clks, int num,
+int mtk_clk_register_factors(struct device *dev,
+			     const struct mtk_fixed_factor *clks, int num,
 			     struct clk_hw_onecell_data *clk_data)
 {
 	int i;
@@ -168,7 +170,7 @@ int mtk_clk_register_factors(const struct mtk_fixed_factor *clks, int num,
 			continue;
 		}
 
-		hw = clk_hw_register_fixed_factor(NULL, ff->name, ff->parent_name,
+		hw = clk_hw_register_fixed_factor(dev, ff->name, ff->parent_name,
 				ff->flags, ff->mult, ff->div);
 
 		if (IS_ERR(hw)) {
@@ -531,14 +533,14 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 	}
 
 	if (mcd->fixed_clks) {
-		r = mtk_clk_register_fixed_clks(mcd->fixed_clks,
+		r = mtk_clk_register_fixed_clks(&pdev->dev, mcd->fixed_clks,
 						mcd->num_fixed_clks, clk_data);
 		if (r)
 			goto unregister_plls;
 	}
 
 	if (mcd->factor_clks) {
-		r = mtk_clk_register_factors(mcd->factor_clks,
+		r = mtk_clk_register_factors(&pdev->dev, mcd->factor_clks,
 					     mcd->num_factor_clks, clk_data);
 		if (r)
 			goto unregister_fixed_clks;
diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
index 11939e3e0b38..8d56a9559b1c 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -58,7 +58,8 @@ struct mtk_fixed_clk {
 		.rate = _rate,				\
 	}
 
-int mtk_clk_register_fixed_clks(const struct mtk_fixed_clk *clks, int num,
+int mtk_clk_register_fixed_clks(struct device *dev,
+				const struct mtk_fixed_clk *clks, int num,
 				struct clk_hw_onecell_data *clk_data);
 void mtk_clk_unregister_fixed_clks(const struct mtk_fixed_clk *clks, int num,
 				   struct clk_hw_onecell_data *clk_data);
@@ -84,7 +85,8 @@ struct mtk_fixed_factor {
 #define FACTOR(_id, _name, _parent, _mult, _div)	\
 	FACTOR_FLAGS(_id, _name, _parent, _mult, _div, CLK_SET_RATE_PARENT)
 
-int mtk_clk_register_factors(const struct mtk_fixed_factor *clks, int num,
+int mtk_clk_register_factors(struct device *dev,
+			     const struct mtk_fixed_factor *clks, int num,
 			     struct clk_hw_onecell_data *clk_data);
 void mtk_clk_unregister_factors(const struct mtk_fixed_factor *clks, int num,
 				struct clk_hw_onecell_data *clk_data);
@@ -236,8 +238,9 @@ struct clk_hw_onecell_data *mtk_devm_alloc_clk_data(struct device *dev,
 						    unsigned int clk_num);
 void mtk_free_clk_data(struct clk_hw_onecell_data *clk_data);
 
-struct clk_hw *mtk_clk_register_ref2usb_tx(const char *name,
-			const char *parent_name, void __iomem *reg);
+struct clk_hw *mtk_clk_register_ref2usb_tx(struct device *dev,
+			const char *name, const char *parent_name,
+			void __iomem *reg);
 void mtk_clk_unregister_ref2usb_tx(struct clk_hw *hw);
 
 struct mtk_clk_desc {

-- 
2.56.1


