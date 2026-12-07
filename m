Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1332606A31D
	for <linux-aspeed@archiver.kernel.org>; Mon,  7 Dec 2026 23:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fq3Ql0z2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjyQl5x4pz2yHD;
	Tue, 08 Dec 2026 10:06:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796661725;
	cv=none; b=Ok17cq8DMG48WIdX5vG2+mA/oxZIdy9JrGbmYnfBW4dr51UJoHdl0kUw5o/vC/3W+U+rOET3eNRTy1v/lU8xoexG1X2PcTze4Hljpb5HkAACN6dZvoXOHWe96zoFz+br+4VYTGWlOo0qF5Zq5geaN9KYTsLKKrVR/v+ATMfkPgnQ5BnDp/JLCjTfjGVFsto3rhxBfsnp4nYvJC+k4Jws/Rs98ubRKQpMik8njqg1GkmSV9CzV8RZGio9kVPK1kdJjpGSVkdYxPjDRRz9N2KGL6Qn8eNPWqi29+oPCNKn1ufLfj9i+40vxmC6b7alWCm2ym5erHh9H1Xx1i7E8qFG8g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796661725; c=relaxed/relaxed;
	bh=jqcI/C3m/pT53483HKbWDXBDH9pDKUu5UMzM6Yzhiwo=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=jDOK6gpclw0FN3fsTSoe8nen+d0wO/iHJjpKWrRe/1sLtYlNYqJW2GGohnGTMnZhcqfv0tmNWESSpC7vmyb9i067Pb0g63C893UKlEJBjf/3zqeKifi1umvNzubKovPxN/s1CIGXXRtHN07AWDJgI6/GwB+qWjLGLXHBlAih+1Fmta+fLjbx38wxEakdGm1myBHwFTh/JndGc5A7jzc/k46ebFP/GCiNmDAt7hWWcq5TJ/xAPetTgic+mdTLMjg1Vg/QlGA+6DAJUfFIVe5/fJ1r8+HqS3vDmGOJmLX7lvaVGnIJOBjwV7kZ+OBe4nX0L53K2Fm/iFiWorPW8hR8og==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fq3Ql0z2; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=konradybcio@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fq3Ql0z2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=konradybcio@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjnv069kJz2xSS
	for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 03:42:04 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3123A40D67;
	Mon,  7 Dec 2026 16:42:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 624181F00A14;
	Mon,  7 Dec 2026 16:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661723;
	bh=jqcI/C3m/pT53483HKbWDXBDH9pDKUu5UMzM6Yzhiwo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fq3Ql0z2vr+BBBD1D4GJhFhXDXkNVj0pe3D2K5svuPA8hVmJamLrooE9TyZWlbprY
	 lJNxNvN1ww+DEGMYdupSlFHSq7F8xfWv7i5Ia6Vf8z4uax9SoLtLzdcASql9TZvixk
	 +ygcBvDjyotFs5it8Lkcnf2v/s066JvmRlogdUZUBAn2sUfe7pJaoUIPkiNcPWeEG1
	 1cwWyXLDV34WfsTj/o81fzTUbbKHEdgtCWPQNakrFrM7VH4FFKTbxCQ+SbEYfC9drv
	 fbxL+hRwATFnRZQIXr3plodDZy60KKDaUjmkrJU8shdzDi8h2pFgZwZrWBCfAIy57p
	 OyHqD4IKUSghw==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:40 +0100
Subject: [PATCH RFT 03/19] clk: bm1880: Pass struct device * in clock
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
Message-Id: <20261207-topic-clk_chore_nulldev-v1-3-c6e928b44ea4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=7939;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=vbAUtR6iXvYfSyIPzbf6a+s0cEqfM9g6JdvGEDlYcDo=;
 b=PmbLRlYJZGOmj6mTQ2gRSnsg2opbSjz7Py6FP6ZqPZr4vuzTy4mSU7xXI46tq1lllH7Rk2Ojw
 q2K3SEg8ubYAqUONoZQgmx4qBiNH1hDFpVH+5EjDsLwnB050kweTWQE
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
 drivers/clk/clk-bm1880.c | 72 +++++++++++++++++++++++++++---------------------
 1 file changed, 40 insertions(+), 32 deletions(-)

diff --git a/drivers/clk/clk-bm1880.c b/drivers/clk/clk-bm1880.c
index da8ff672ee0f..128bb2673183 100644
--- a/drivers/clk/clk-bm1880.c
+++ b/drivers/clk/clk-bm1880.c
@@ -505,7 +505,8 @@ static const struct clk_ops bm1880_pll_ops = {
 	.recalc_rate	= bm1880_pll_recalc_rate,
 };
 
-static struct clk_hw *bm1880_clk_register_pll(struct bm1880_pll_hw_clock *pll_clk,
+static struct clk_hw *bm1880_clk_register_pll(struct device *dev,
+					      struct bm1880_pll_hw_clock *pll_clk,
 					      void __iomem *sys_base)
 {
 	struct clk_hw *hw;
@@ -514,14 +515,15 @@ static struct clk_hw *bm1880_clk_register_pll(struct bm1880_pll_hw_clock *pll_cl
 	pll_clk->base = sys_base;
 	hw = &pll_clk->hw;
 
-	err = clk_hw_register(NULL, hw);
+	err = devm_clk_hw_register(dev, hw);
 	if (err)
 		return ERR_PTR(err);
 
 	return hw;
 }
 
-static int bm1880_clk_register_plls(struct bm1880_pll_hw_clock *clks,
+static int bm1880_clk_register_plls(struct device *dev,
+				    struct bm1880_pll_hw_clock *clks,
 				    int num_clks,
 				    struct bm1880_clock_data *data)
 {
@@ -532,7 +534,7 @@ static int bm1880_clk_register_plls(struct bm1880_pll_hw_clock *clks,
 	for (i = 0; i < num_clks; i++) {
 		struct bm1880_pll_hw_clock *bm1880_clk = &clks[i];
 
-		hw = bm1880_clk_register_pll(bm1880_clk, pll_base);
+		hw = bm1880_clk_register_pll(dev, bm1880_clk, pll_base);
 		if (IS_ERR(hw)) {
 			pr_err("%s: failed to register clock %s\n",
 			       __func__, bm1880_clk->pll.name);
@@ -551,7 +553,8 @@ static int bm1880_clk_register_plls(struct bm1880_pll_hw_clock *clks,
 	return PTR_ERR(hw);
 }
 
-static int bm1880_clk_register_mux(const struct bm1880_mux_clock *clks,
+static int bm1880_clk_register_mux(struct device *dev,
+				   const struct bm1880_mux_clock *clks,
 				   int num_clks,
 				   struct bm1880_clock_data *data)
 {
@@ -560,13 +563,13 @@ static int bm1880_clk_register_mux(const struct bm1880_mux_clock *clks,
 	int i;
 
 	for (i = 0; i < num_clks; i++) {
-		hw = clk_hw_register_mux(NULL, clks[i].name,
-					 clks[i].parents,
-					 clks[i].num_parents,
-					 clks[i].flags,
-					 sys_base + clks[i].reg,
-					 clks[i].shift, 1, 0,
-					 &bm1880_clk_lock);
+		hw = devm_clk_hw_register_mux(dev, clks[i].name,
+					      clks[i].parents,
+					      clks[i].num_parents,
+					      clks[i].flags,
+					      sys_base + clks[i].reg,
+					      clks[i].shift, 1, 0,
+					      &bm1880_clk_lock);
 		if (IS_ERR(hw)) {
 			pr_err("%s: failed to register clock %s\n",
 			       __func__, clks[i].name);
@@ -666,7 +669,8 @@ static const struct clk_ops bm1880_clk_div_ops = {
 	.set_rate = bm1880_clk_div_set_rate,
 };
 
-static struct clk_hw *bm1880_clk_register_div(struct bm1880_div_hw_clock *div_clk,
+static struct clk_hw *bm1880_clk_register_div(struct device *dev,
+					      struct bm1880_div_hw_clock *div_clk,
 					      void __iomem *sys_base)
 {
 	struct clk_hw *hw;
@@ -677,14 +681,15 @@ static struct clk_hw *bm1880_clk_register_div(struct bm1880_div_hw_clock *div_cl
 	div_clk->lock = &bm1880_clk_lock;
 
 	hw = &div_clk->hw;
-	err = clk_hw_register(NULL, hw);
+	err = devm_clk_hw_register(dev, hw);
 	if (err)
 		return ERR_PTR(err);
 
 	return hw;
 }
 
-static int bm1880_clk_register_divs(struct bm1880_div_hw_clock *clks,
+static int bm1880_clk_register_divs(struct device *dev,
+				    struct bm1880_div_hw_clock *clks,
 				    int num_clks,
 				    struct bm1880_clock_data *data)
 {
@@ -695,7 +700,7 @@ static int bm1880_clk_register_divs(struct bm1880_div_hw_clock *clks,
 	for (i = 0; i < num_clks; i++) {
 		struct bm1880_div_hw_clock *bm1880_clk = &clks[i];
 
-		hw = bm1880_clk_register_div(bm1880_clk, sys_base);
+		hw = bm1880_clk_register_div(dev, bm1880_clk, sys_base);
 		if (IS_ERR(hw)) {
 			pr_err("%s: failed to register clock %s\n",
 			       __func__, bm1880_clk->div.name);
@@ -715,7 +720,8 @@ static int bm1880_clk_register_divs(struct bm1880_div_hw_clock *clks,
 	return PTR_ERR(hw);
 }
 
-static int bm1880_clk_register_gate(const struct bm1880_gate_clock *clks,
+static int bm1880_clk_register_gate(struct device *dev,
+				    const struct bm1880_gate_clock *clks,
 				    int num_clks,
 				    struct bm1880_clock_data *data)
 {
@@ -724,12 +730,12 @@ static int bm1880_clk_register_gate(const struct bm1880_gate_clock *clks,
 	int i;
 
 	for (i = 0; i < num_clks; i++) {
-		hw = clk_hw_register_gate(NULL, clks[i].name,
-					  clks[i].parent,
-					  clks[i].flags,
-					  sys_base + clks[i].gate_reg,
-					  clks[i].gate_shift, 0,
-					  &bm1880_clk_lock);
+		hw = devm_clk_hw_register_gate(dev, clks[i].name,
+					       clks[i].parent,
+					       clks[i].flags,
+					       sys_base + clks[i].gate_reg,
+					       clks[i].gate_shift, 0,
+					       &bm1880_clk_lock);
 		if (IS_ERR(hw)) {
 			pr_err("%s: failed to register clock %s\n",
 			       __func__, clks[i].name);
@@ -748,7 +754,8 @@ static int bm1880_clk_register_gate(const struct bm1880_gate_clock *clks,
 	return PTR_ERR(hw);
 }
 
-static struct clk_hw *bm1880_clk_register_composite(struct bm1880_composite_clock *clks,
+static struct clk_hw *bm1880_clk_register_composite(struct device *dev,
+						    struct bm1880_composite_clock *clks,
 						    void __iomem *sys_base)
 {
 	struct clk_hw *hw;
@@ -818,7 +825,7 @@ static struct clk_hw *bm1880_clk_register_composite(struct bm1880_composite_cloc
 		div_ops = &bm1880_clk_div_ops;
 	}
 
-	hw = clk_hw_register_composite(NULL, clks->name, parent_names,
+	hw = clk_hw_register_composite(dev, clks->name, parent_names,
 				       num_parents, mux_hw, mux_ops, div_hw,
 				       div_ops, gate_hw, gate_ops,
 				       clks->flags);
@@ -838,7 +845,8 @@ static struct clk_hw *bm1880_clk_register_composite(struct bm1880_composite_cloc
 	return ERR_PTR(ret);
 }
 
-static int bm1880_clk_register_composites(struct bm1880_composite_clock *clks,
+static int bm1880_clk_register_composites(struct device *dev,
+					  struct bm1880_composite_clock *clks,
 					  int num_clks,
 					  struct bm1880_clock_data *data)
 {
@@ -849,7 +857,7 @@ static int bm1880_clk_register_composites(struct bm1880_composite_clock *clks,
 	for (i = 0; i < num_clks; i++) {
 		struct bm1880_composite_clock *bm1880_clk = &clks[i];
 
-		hw = bm1880_clk_register_composite(bm1880_clk, sys_base);
+		hw = bm1880_clk_register_composite(dev, bm1880_clk, sys_base);
 		if (IS_ERR(hw)) {
 			pr_err("%s: failed to register clock %s\n",
 			       __func__, bm1880_clk->name);
@@ -901,23 +909,23 @@ static int bm1880_clk_probe(struct platform_device *pdev)
 
 	clk_data->hw_data.num = num_clks;
 
-	bm1880_clk_register_plls(bm1880_pll_clks,
+	bm1880_clk_register_plls(dev, bm1880_pll_clks,
 				 ARRAY_SIZE(bm1880_pll_clks),
 				 clk_data);
 
-	bm1880_clk_register_divs(bm1880_div_clks,
+	bm1880_clk_register_divs(dev, bm1880_div_clks,
 				 ARRAY_SIZE(bm1880_div_clks),
 				 clk_data);
 
-	bm1880_clk_register_mux(bm1880_mux_clks,
+	bm1880_clk_register_mux(dev, bm1880_mux_clks,
 				ARRAY_SIZE(bm1880_mux_clks),
 				clk_data);
 
-	bm1880_clk_register_composites(bm1880_composite_clks,
+	bm1880_clk_register_composites(dev, bm1880_composite_clks,
 				       ARRAY_SIZE(bm1880_composite_clks),
 				       clk_data);
 
-	bm1880_clk_register_gate(bm1880_gate_clks,
+	bm1880_clk_register_gate(dev, bm1880_gate_clks,
 				 ARRAY_SIZE(bm1880_gate_clks),
 				 clk_data);
 

-- 
2.56.1


