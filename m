Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A146B606A31D
	for <linux-aspeed@archiver.kernel.org>; Mon,  7 Dec 2026 23:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vf34SqU9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjyK926WKz2yCQ;
	Tue, 08 Dec 2026 10:01:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796661959;
	cv=none; b=WXzy6RrKiehiY99VGyu/hyNXBnjLzq9XRRt+dXQ4kk7n/lZ6JKcohvmVQD3Qe2vIZJhPzxqVMJ5LXIUhMPFnM0D1dFPOunF/j3x/6D+ovHLT7k0MVi/bb3JO0wubVdgPmypJhgylv79zE0G/FDxaCWPJt0Z11Z5MbFa6vYoZGZ2tQVGrPIcQHUkIdN0ES7Rv5L1RdWoR8IksQcERoMNoOHq3iGG1ebyA2t3QQh3l39Zwbj84e8iZHmorrknpVFepo2Z5bqz+rsyWZ+YSBMGvpGH07gQGPP05/scOVyrCsnGSPUDv5wyggxVEEXN4ldDpDXonFSnURJ1kgwkExBo9Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796661959; c=relaxed/relaxed;
	bh=UuMlz8PO1qWejayLHN1zuUis+sXcOughY/XIajZ+dbw=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=UvR+dG+lFOp2SfbBPUq2bu64XX2U8t8dWsgsOXsWwUw1wMbNFnAgIc1GuT3mTJPqztOnA0cLwEmQCMkysXZ9zTimtjookzCqjpIPv0zGDvm1CRlavO3+3qhkmfmekiVTIi3SNWtge2uiLomLJJRdNz98/e8tcITc7Nl83LD/O1XmwPGFia1JOD4+gD9AhfX8T5PuDihg3iMqZWIQdwsEV7Zc+5M7RGkSp4MYcZr3mPHn2+XmHhjGH5rKbyTebX5XqnJhWACnj90CMs9O/72nP96Pt6TMR7/zANwTRwQite8H/hkidvHBOkOLOSkiuU4bDod9o8X2qPq3fQzrg2eHBg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vf34SqU9; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=konradybcio@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vf34SqU9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=konradybcio@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjnzW26Frz2xSS
	for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 03:45:59 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C2B8844817;
	Mon,  7 Dec 2026 16:45:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFD5A1F0093B;
	Mon,  7 Dec 2026 16:45:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661957;
	bh=UuMlz8PO1qWejayLHN1zuUis+sXcOughY/XIajZ+dbw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Vf34SqU9K8nc6YFRdniD4Lg4ycOTf3qI7lfkwwtHYAwewcvn1eqGNFLT7iCmLnrCh
	 4UQ/ZEG/af74AvSIJOJ2LFM0AdrHP1Q5nbflvBx3V+jR54uAf+ccR6sABhTkO9eK59
	 je1nRlf+f5LuKR+o9Ki9P9Xrz86xdkIgHJz4mFczAKTC5bjBnIC7UoDIXZWkZ9cqap
	 UeTxdjHeU38CGtiSMpEPt5sCMIOUfvzplL0tsINBaO95cM/h5KlssT/dj7JA9Gtend
	 AFMmf+8vgq9dWnZUiMmuXGDrwSHs5zFr1hxaSKRet+6KGOxXHeGp1fDM33FH3LlskF
	 PYLE24+g1eOYA==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:53 +0100
Subject: [PATCH RFT 16/19] clk: renesas: Pass struct device * in clock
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
Message-Id: <20261207-topic-clk_chore_nulldev-v1-16-c6e928b44ea4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=7360;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=5gCu2novwUEmbGAHi9cb5V0zQRxvIn1W9Pmyi+boMbk=;
 b=3AFNPI6hPaEhGE1kJiclmHmQhwKiMTOF+W8FfW8s0dDB71TtmsKvjwZVetpvJzcCqeAen0p9/
 VwB6BPr9NkUAFDCqNX62eNu0WleOlVerBU/wmmHf2II6fJmi/0WFhl5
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
 drivers/clk/renesas/r7s9210-cpg-mssr.c  |  2 +-
 drivers/clk/renesas/r8a77970-cpg-mssr.c |  2 +-
 drivers/clk/renesas/r9a06g032-clocks.c  | 12 +++++++-----
 drivers/clk/renesas/rcar-gen2-cpg.c     |  4 ++--
 drivers/clk/renesas/rcar-gen3-cpg.c     |  4 ++--
 drivers/clk/renesas/rcar-gen4-cpg.c     |  4 ++--
 drivers/clk/renesas/renesas-cpg-mssr.c  |  6 +++---
 7 files changed, 18 insertions(+), 16 deletions(-)

diff --git a/drivers/clk/renesas/r7s9210-cpg-mssr.c b/drivers/clk/renesas/r7s9210-cpg-mssr.c
index a8ed87c11ba1..3595e89555a6 100644
--- a/drivers/clk/renesas/r7s9210-cpg-mssr.c
+++ b/drivers/clk/renesas/r7s9210-cpg-mssr.c
@@ -187,7 +187,7 @@ static struct clk * __init rza2_cpg_clk_register(struct device *dev,
 		return ERR_PTR(-EINVAL);
 	}
 
-	return clk_register_fixed_factor(NULL, core->name,
+	return clk_register_fixed_factor(dev, core->name,
 					 __clk_get_name(parent), 0, mult, div);
 }
 
diff --git a/drivers/clk/renesas/r8a77970-cpg-mssr.c b/drivers/clk/renesas/r8a77970-cpg-mssr.c
index e2bda2c10730..62628ca1c897 100644
--- a/drivers/clk/renesas/r8a77970-cpg-mssr.c
+++ b/drivers/clk/renesas/r8a77970-cpg-mssr.c
@@ -244,7 +244,7 @@ static struct clk * __init r8a77970_cpg_clk_register(struct device *dev,
 	if (IS_ERR(parent))
 		return ERR_CAST(parent);
 
-	return clk_register_divider_table(NULL, core->name,
+	return clk_register_divider_table(dev, core->name,
 					  __clk_get_name(parent), 0,
 					  base + CPG_SD0CKCR,
 					  shift, 4, 0, table, &cpg_lock);
diff --git a/drivers/clk/renesas/r9a06g032-clocks.c b/drivers/clk/renesas/r9a06g032-clocks.c
index 77c6ac903bbf..03bb46b43958 100644
--- a/drivers/clk/renesas/r9a06g032-clocks.c
+++ b/drivers/clk/renesas/r9a06g032-clocks.c
@@ -677,6 +677,7 @@ static const struct r9a06g032_clkdesc r9a06g032_clocks[] = {
 
 struct r9a06g032_priv {
 	struct clk_onecell_data data;
+	struct device *dev;
 	spinlock_t lock; /* protects concurrent access to gates */
 	void __iomem *reg;
 };
@@ -916,7 +917,7 @@ r9a06g032_register_gate(struct r9a06g032_priv *clocks,
 		pr_debug("%s was enabled, making read-only\n", desc->name);
 	}
 
-	clk = clk_register(NULL, &g->hw);
+	clk = clk_register(clocks->dev, &g->hw);
 	if (IS_ERR(clk)) {
 		kfree(g);
 		return NULL;
@@ -1085,7 +1086,7 @@ r9a06g032_register_div(struct r9a06g032_priv *clocks,
 		div->table[div->table_size++] = desc->div.table[i];
 	}
 
-	clk = clk_register(NULL, &div->hw);
+	clk = clk_register(clocks->dev, &div->hw);
 	if (IS_ERR(clk)) {
 		kfree(div);
 		return NULL;
@@ -1167,7 +1168,7 @@ r9a06g032_register_bitsel(struct r9a06g032_priv *clocks,
 	g->selector = desc->dual.sel;
 	g->hw.init = &init;
 
-	clk = clk_register(NULL, &g->hw);
+	clk = clk_register(clocks->dev, &g->hw);
 	if (IS_ERR(clk)) {
 		kfree(g);
 		return NULL;
@@ -1266,7 +1267,7 @@ r9a06g032_register_dualgate(struct r9a06g032_priv *clocks,
 		pr_debug("%s was enabled, making read-only\n", desc->name);
 	}
 
-	clk = clk_register(NULL, &g->hw);
+	clk = clk_register(clocks->dev, &g->hw);
 	if (IS_ERR(clk)) {
 		kfree(g);
 		return NULL;
@@ -1325,6 +1326,7 @@ static int __init r9a06g032_clocks_probe(struct platform_device *pdev)
 
 	spin_lock_init(&clocks->lock);
 
+	clocks->dev = dev;
 	clocks->data.clks = clks;
 	clocks->data.clk_num = R9A06G032_CLOCK_COUNT;
 
@@ -1360,7 +1362,7 @@ static int __init r9a06g032_clocks_probe(struct platform_device *pdev)
 
 		switch (d->type) {
 		case K_FFC:
-			clk = clk_register_fixed_factor(NULL, d->name,
+			clk = clk_register_fixed_factor(dev, d->name,
 							parent_name, 0,
 							d->ffc.mul,
 							d->ffc.div);
diff --git a/drivers/clk/renesas/rcar-gen2-cpg.c b/drivers/clk/renesas/rcar-gen2-cpg.c
index 484b27edf863..f5e6fb2a2705 100644
--- a/drivers/clk/renesas/rcar-gen2-cpg.c
+++ b/drivers/clk/renesas/rcar-gen2-cpg.c
@@ -366,10 +366,10 @@ struct clk * __init rcar_gen2_cpg_clk_register(struct device *dev,
 	}
 
 	if (!table)
-		return clk_register_fixed_factor(NULL, core->name, parent_name,
+		return clk_register_fixed_factor(dev, core->name, parent_name,
 						 0, mult, div);
 	else
-		return clk_register_divider_table(NULL, core->name,
+		return clk_register_divider_table(dev, core->name,
 						  parent_name, 0,
 						  base + CPG_SDCKCR, shift, 4,
 						  0, table, &cpg_lock);
diff --git a/drivers/clk/renesas/rcar-gen3-cpg.c b/drivers/clk/renesas/rcar-gen3-cpg.c
index bbb76e4fa333..e8978b05665c 100644
--- a/drivers/clk/renesas/rcar-gen3-cpg.c
+++ b/drivers/clk/renesas/rcar-gen3-cpg.c
@@ -488,7 +488,7 @@ struct clk * __init rcar_gen3_cpg_clk_register(struct device *dev,
 		break;
 
 	case CLK_TYPE_GEN3_RPCSRC:
-		return clk_register_divider_table(NULL, core->name,
+		return clk_register_divider_table(dev, core->name,
 						  __clk_get_name(parent), 0,
 						  base + CPG_RPCCKCR, 3, 2, 0,
 						  cpg_rpcsrc_div_table,
@@ -533,7 +533,7 @@ struct clk * __init rcar_gen3_cpg_clk_register(struct device *dev,
 		return ERR_PTR(-EINVAL);
 	}
 
-	return clk_register_fixed_factor(NULL, core->name,
+	return clk_register_fixed_factor(dev, core->name,
 					 __clk_get_name(parent), 0, mult, div);
 }
 
diff --git a/drivers/clk/renesas/rcar-gen4-cpg.c b/drivers/clk/renesas/rcar-gen4-cpg.c
index dd973e4feb1b..3d0327557c65 100644
--- a/drivers/clk/renesas/rcar-gen4-cpg.c
+++ b/drivers/clk/renesas/rcar-gen4-cpg.c
@@ -510,7 +510,7 @@ struct clk * __init rcar_gen4_cpg_clk_register(struct device *dev,
 		break;
 
 	case CLK_TYPE_GEN4_RPCSRC:
-		return clk_register_divider_table(NULL, core->name,
+		return clk_register_divider_table(dev, core->name,
 						  __clk_get_name(parent), 0,
 						  base + CPG_RPCCKCR, 3, 2, 0,
 						  cpg_rpcsrc_div_table,
@@ -528,7 +528,7 @@ struct clk * __init rcar_gen4_cpg_clk_register(struct device *dev,
 		return ERR_PTR(-EINVAL);
 	}
 
-	return clk_register_fixed_factor(NULL, core->name,
+	return clk_register_fixed_factor(dev, core->name,
 					 __clk_get_name(parent), 0, mult, div);
 }
 
diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renesas/renesas-cpg-mssr.c
index 42236917a830..7fbe570456dd 100644
--- a/drivers/clk/renesas/renesas-cpg-mssr.c
+++ b/drivers/clk/renesas/renesas-cpg-mssr.c
@@ -469,14 +469,14 @@ static void __init cpg_mssr_register_core_clk(const struct cpg_core_clk *core,
 						priv->pub.base0 + core->offset,
 						&priv->pub.notifiers);
 		} else {
-			clk = clk_register_fixed_factor(NULL, core->name,
+			clk = clk_register_fixed_factor(dev, core->name,
 							parent_name, 0,
 							core->mult, div);
 		}
 		break;
 
 	case CLK_TYPE_FR:
-		clk = clk_register_fixed_rate(NULL, core->name, NULL, 0,
+		clk = clk_register_fixed_rate(dev, core->name, NULL, 0,
 					      core->mult);
 		break;
 
@@ -569,7 +569,7 @@ static void __init cpg_mssr_register_mod_clk(const struct mssr_mod_clk *mod,
 		}
 	}
 
-	clk = clk_register(NULL, &clock->hw);
+	clk = clk_register(dev, &clock->hw);
 	if (IS_ERR(clk))
 		goto fail;
 

-- 
2.56.1


