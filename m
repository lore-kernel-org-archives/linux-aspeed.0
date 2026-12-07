Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B17D606A31D
	for <linux-aspeed@archiver.kernel.org>; Mon,  7 Dec 2026 23:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScSxKIQQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjyQk1t9Qz2y71;
	Tue, 08 Dec 2026 10:06:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796661869;
	cv=none; b=oRYyqlLqzg83AtlbMDFnCm/DUiHTv2x5dfF7xDsAsYL+6gDnGX+l1i6wwt3Sh7XE90XNgZpj0jftgKASlNStdwxlmBzu1+yBwJLY1EpZs8bW3cGWLSofqtoaMoPi/0abaGlL1SwuNZ1TlEJ6u0ka97v4/TZ2Q2IlclwBPbON2CUlNuuO+MDd2nq/vgz+Ct14DLudRPElDI9vOJZ6zq3PEkLM+qrTV5Pimq4DlQZzvO8yxnWe1vGwMgr2IDkq2tgI9xtEU/RBytT6hmBJkHVgSacKeBp/PTaY75pe3HvYyOBmhCOIZUCXpyPKIT39mFBjozCQK2T6tF4YVaxHoQtvmw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796661869; c=relaxed/relaxed;
	bh=J6N4doFvJF8jHM5PxGaA6rWI8f7Cxr34QTw2BVYZlV8=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=al8ZZVfASD6apcq84kYVL9Rt4kciYrQGnEcZBN2A+Nzj5vdaEdNONpoyC0jXL5RoEvYURB1qXvIX3A00VpYhEel910ilfA8cuYBGhGr+ok2Ag14BZMFSSgrZLFwfqf6u0ufWXqumwWhtxQFVwybe3wFHvax5XDv2cHRMksedvn3PAjkZq4P2TEqBnF8b3XQoxyaqzvkDAItebBKbW7KDY5KGxX+FyVfGy7mTSLjY6/qQZE0YkQoQVk7T6V4gEybT2TzhzlNdDk98ODWz7ETjDkK9rP4pB0lac+oXv/RKh1U2Zkziri+JU1o/O8INbvz6PPHTGUasZjV22t69dTVY/w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScSxKIQQ; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=konradybcio@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScSxKIQQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=konradybcio@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjnxm1sCsz2xSS
	for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 03:44:28 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B773645554;
	Mon,  7 Dec 2026 16:44:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EC511F00A11;
	Mon,  7 Dec 2026 16:44:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661866;
	bh=J6N4doFvJF8jHM5PxGaA6rWI8f7Cxr34QTw2BVYZlV8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ScSxKIQQFUF/NV86jCA9WtadeUY/pM8FpYulvcXYivS6JvJ5xMjRkqOuc+AXkxkIV
	 Dw7hzi3shVIxIVN5cRGOG75SZJsuCvoG57LJIx20S+hehhkGHCoNch3vXg00J90gn6
	 BIs1siE23NI9aZMSsY9URqrdVpIZIK8EfODCG/xy6ES7XW3zLqYtUp6F/ICXNKFYdg
	 PadTOE/YWNoCQ461PvMPWXFxQppSxr0qcoea4lCgQhVz7Evwbe2VLA31rkTizxj7I/
	 i8h8+JscFsVVlCtHXlNVl/i+9bQ6F8eF/bS+/cZ6Hji94k2rHK/CrhAl4WXD77BjXW
	 wJHjhGPSe3V5A==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:48 +0100
Subject: [PATCH RFT 11/19] clk: imx: Pass struct device * in clock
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
Message-Id: <20261207-topic-clk_chore_nulldev-v1-11-c6e928b44ea4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=29808;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=CZ2gmSlRfL6xk83OkVp+fP0OiHL2SfN2cFkfj9zoDV4=;
 b=nfC+fWz/51T+/wt5wpX1CSoey9dGLeb8lg/SMSlqmwI7J8k86Ia8LOcZbdp6DGqdDtpapI4Pz
 d2Ki1g9AvgXCF2HcozXrxvJVpfNQkI3ekUc1SdBVOKfkmnCEW1aYMyf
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
 drivers/clk/imx/clk-composite-93.c | 10 +++++-----
 drivers/clk/imx/clk-frac-pll.c     |  7 +++----
 drivers/clk/imx/clk-fracn-gppll.c  | 18 +++++++++---------
 drivers/clk/imx/clk-imx8mm.c       | 24 ++++++++++++++++--------
 drivers/clk/imx/clk-imx8mn.c       | 24 ++++++++++++++++--------
 drivers/clk/imx/clk-imx8mp.c       | 30 ++++++++++++++++++++----------
 drivers/clk/imx/clk-imx8mq.c       | 28 +++++++++++++++++++---------
 drivers/clk/imx/clk-imx8qxp.c      | 21 ++++++++++++++-------
 drivers/clk/imx/clk-imx93.c        | 12 +++++++-----
 drivers/clk/imx/clk-scu.c          |  8 ++++----
 drivers/clk/imx/clk-scu.h          | 27 +++++++++++++++------------
 drivers/clk/imx/clk-sscg-pll.c     |  4 ++--
 drivers/clk/imx/clk.h              | 20 ++++++++++----------
 13 files changed, 140 insertions(+), 93 deletions(-)

diff --git a/drivers/clk/imx/clk-composite-93.c b/drivers/clk/imx/clk-composite-93.c
index 953f67d13978..6f9423fed6b6 100644
--- a/drivers/clk/imx/clk-composite-93.c
+++ b/drivers/clk/imx/clk-composite-93.c
@@ -182,9 +182,9 @@ static const struct clk_ops imx93_clk_composite_mux_ops = {
 	.determine_rate = imx93_clk_composite_mux_determine_rate,
 };
 
-struct clk_hw *imx93_clk_composite_flags(const char *name, const char * const *parent_names,
-					 int num_parents, void __iomem *reg, u32 domain_id,
-					 unsigned long flags)
+struct clk_hw *imx93_clk_composite_flags(struct device *dev, const char *name,
+					 const char * const *parent_names, int num_parents,
+					 void __iomem *reg, u32 domain_id, unsigned long flags)
 {
 	struct clk_hw *hw = ERR_PTR(-ENOMEM), *mux_hw;
 	struct clk_hw *div_hw, *gate_hw;
@@ -220,7 +220,7 @@ struct clk_hw *imx93_clk_composite_flags(const char *name, const char * const *p
 		clk_ro = true;
 
 	if (clk_ro) {
-		hw = clk_hw_register_composite(NULL, name, parent_names, num_parents,
+		hw = clk_hw_register_composite(dev, name, parent_names, num_parents,
 					       mux_hw, &clk_mux_ro_ops, div_hw,
 					       &clk_divider_ro_ops, NULL, NULL, flags);
 	} else {
@@ -234,7 +234,7 @@ struct clk_hw *imx93_clk_composite_flags(const char *name, const char * const *p
 		gate->lock = &imx_ccm_lock;
 		gate->flags = CLK_GATE_SET_TO_DISABLE;
 
-		hw = clk_hw_register_composite(NULL, name, parent_names, num_parents,
+		hw = clk_hw_register_composite(dev, name, parent_names, num_parents,
 					       mux_hw, &imx93_clk_composite_mux_ops, div_hw,
 					       &imx93_clk_composite_divider_ops, gate_hw,
 					       &imx93_clk_composite_gate_ops,
diff --git a/drivers/clk/imx/clk-frac-pll.c b/drivers/clk/imx/clk-frac-pll.c
index d6c59634c0c0..ed0b2bc6cf29 100644
--- a/drivers/clk/imx/clk-frac-pll.c
+++ b/drivers/clk/imx/clk-frac-pll.c
@@ -204,9 +204,8 @@ static const struct clk_ops clk_frac_pll_ops = {
 	.set_rate	= clk_pll_set_rate,
 };
 
-struct clk_hw *imx_clk_hw_frac_pll(const char *name,
-				   const char *parent_name,
-				   void __iomem *base)
+struct clk_hw *imx_clk_hw_frac_pll(struct device *dev, const char *name,
+				   const char *parent_name, void __iomem *base)
 {
 	struct clk_init_data init = {};
 	struct clk_frac_pll *pll;
@@ -228,7 +227,7 @@ struct clk_hw *imx_clk_hw_frac_pll(const char *name,
 
 	hw = &pll->hw;
 
-	ret = clk_hw_register(NULL, hw);
+	ret = clk_hw_register(dev, hw);
 	if (ret) {
 		kfree(pll);
 		return ERR_PTR(ret);
diff --git a/drivers/clk/imx/clk-fracn-gppll.c b/drivers/clk/imx/clk-fracn-gppll.c
index 376ba435a747..2769a8033dd5 100644
--- a/drivers/clk/imx/clk-fracn-gppll.c
+++ b/drivers/clk/imx/clk-fracn-gppll.c
@@ -359,8 +359,8 @@ static const struct clk_ops clk_fracn_gppll_ops = {
 	.set_rate	= clk_fracn_gppll_set_rate,
 };
 
-static struct clk_hw *_imx_clk_fracn_gppll(const char *name, const char *parent_name,
-					   void __iomem *base,
+static struct clk_hw *_imx_clk_fracn_gppll(struct device *dev, const char *name,
+					   const char *parent_name, void __iomem *base,
 					   const struct imx_fracn_gppll_clk *pll_clk,
 					   u32 pll_flags)
 {
@@ -387,7 +387,7 @@ static struct clk_hw *_imx_clk_fracn_gppll(const char *name, const char *parent_
 
 	hw = &pll->hw;
 
-	ret = clk_hw_register(NULL, hw);
+	ret = clk_hw_register(dev, hw);
 	if (ret) {
 		pr_err("%s: failed to register pll %s %d\n", __func__, name, ret);
 		kfree(pll);
@@ -397,17 +397,17 @@ static struct clk_hw *_imx_clk_fracn_gppll(const char *name, const char *parent_
 	return hw;
 }
 
-struct clk_hw *imx_clk_fracn_gppll(const char *name, const char *parent_name, void __iomem *base,
-				   const struct imx_fracn_gppll_clk *pll_clk)
+struct clk_hw *imx_clk_fracn_gppll(struct device *dev, const char *name, const char *parent_name,
+				   void __iomem *base, const struct imx_fracn_gppll_clk *pll_clk)
 {
-	return _imx_clk_fracn_gppll(name, parent_name, base, pll_clk, CLK_FRACN_GPPLL_FRACN);
+	return _imx_clk_fracn_gppll(dev, name, parent_name, base, pll_clk, CLK_FRACN_GPPLL_FRACN);
 }
 EXPORT_SYMBOL_GPL(imx_clk_fracn_gppll);
 
-struct clk_hw *imx_clk_fracn_gppll_integer(const char *name, const char *parent_name,
-					   void __iomem *base,
+struct clk_hw *imx_clk_fracn_gppll_integer(struct device *dev, const char *name,
+					   const char *parent_name, void __iomem *base,
 					   const struct imx_fracn_gppll_clk *pll_clk)
 {
-	return _imx_clk_fracn_gppll(name, parent_name, base, pll_clk, CLK_FRACN_GPPLL_INTEGER);
+	return _imx_clk_fracn_gppll(dev, name, parent_name, base, pll_clk, CLK_FRACN_GPPLL_INTEGER);
 }
 EXPORT_SYMBOL_GPL(imx_clk_fracn_gppll_integer);
diff --git a/drivers/clk/imx/clk-imx8mm.c b/drivers/clk/imx/clk-imx8mm.c
index 89d442415a01..6b052edf919e 100644
--- a/drivers/clk/imx/clk-imx8mm.c
+++ b/drivers/clk/imx/clk-imx8mm.c
@@ -334,16 +334,24 @@ static int imx8mm_clocks_probe(struct platform_device *pdev)
 	hws[IMX8MM_ARM_PLL_REF_SEL] = imx_clk_hw_mux("arm_pll_ref_sel", base + 0x84, 0, 2, pll_ref_sels, ARRAY_SIZE(pll_ref_sels));
 	hws[IMX8MM_SYS_PLL3_REF_SEL] = imx_clk_hw_mux("sys_pll3_ref_sel", base + 0x114, 0, 2, pll_ref_sels, ARRAY_SIZE(pll_ref_sels));
 
-	hws[IMX8MM_AUDIO_PLL1] = imx_clk_hw_pll14xx("audio_pll1", "audio_pll1_ref_sel", base, &imx_1443x_pll);
-	hws[IMX8MM_AUDIO_PLL2] = imx_clk_hw_pll14xx("audio_pll2", "audio_pll2_ref_sel", base + 0x14, &imx_1443x_pll);
-	hws[IMX8MM_VIDEO_PLL1] = imx_clk_hw_pll14xx("video_pll1", "video_pll1_ref_sel", base + 0x28, &imx_1443x_pll);
-	hws[IMX8MM_DRAM_PLL] = imx_clk_hw_pll14xx("dram_pll", "dram_pll_ref_sel", base + 0x50, &imx_1443x_dram_pll);
-	hws[IMX8MM_GPU_PLL] = imx_clk_hw_pll14xx("gpu_pll", "gpu_pll_ref_sel", base + 0x64, &imx_1416x_pll);
-	hws[IMX8MM_VPU_PLL] = imx_clk_hw_pll14xx("vpu_pll", "vpu_pll_ref_sel", base + 0x74, &imx_1416x_pll);
-	hws[IMX8MM_ARM_PLL] = imx_clk_hw_pll14xx("arm_pll", "arm_pll_ref_sel", base + 0x84, &imx_1416x_pll);
+	hws[IMX8MM_AUDIO_PLL1] = imx_dev_clk_hw_pll14xx(dev, "audio_pll1", "audio_pll1_ref_sel",
+							base, &imx_1443x_pll);
+	hws[IMX8MM_AUDIO_PLL2] = imx_dev_clk_hw_pll14xx(dev, "audio_pll2", "audio_pll2_ref_sel",
+							base + 0x14, &imx_1443x_pll);
+	hws[IMX8MM_VIDEO_PLL1] = imx_dev_clk_hw_pll14xx(dev, "video_pll1", "video_pll1_ref_sel",
+							base + 0x28, &imx_1443x_pll);
+	hws[IMX8MM_DRAM_PLL] = imx_dev_clk_hw_pll14xx(dev, "dram_pll", "dram_pll_ref_sel",
+						      base + 0x50, &imx_1443x_dram_pll);
+	hws[IMX8MM_GPU_PLL] = imx_dev_clk_hw_pll14xx(dev, "gpu_pll", "gpu_pll_ref_sel", base + 0x64,
+						     &imx_1416x_pll);
+	hws[IMX8MM_VPU_PLL] = imx_dev_clk_hw_pll14xx(dev, "vpu_pll", "vpu_pll_ref_sel", base + 0x74,
+						     &imx_1416x_pll);
+	hws[IMX8MM_ARM_PLL] = imx_dev_clk_hw_pll14xx(dev, "arm_pll", "arm_pll_ref_sel", base + 0x84,
+						     &imx_1416x_pll);
 	hws[IMX8MM_SYS_PLL1] = imx_clk_hw_fixed("sys_pll1", 800000000);
 	hws[IMX8MM_SYS_PLL2] = imx_clk_hw_fixed("sys_pll2", 1000000000);
-	hws[IMX8MM_SYS_PLL3] = imx_clk_hw_pll14xx("sys_pll3", "sys_pll3_ref_sel", base + 0x114, &imx_1416x_pll);
+	hws[IMX8MM_SYS_PLL3] = imx_dev_clk_hw_pll14xx(dev, "sys_pll3", "sys_pll3_ref_sel",
+						      base + 0x114, &imx_1416x_pll);
 
 	/* PLL bypass out */
 	hws[IMX8MM_AUDIO_PLL1_BYPASS] = imx_clk_hw_mux_flags("audio_pll1_bypass", base, 16, 1, audio_pll1_bypass_sels, ARRAY_SIZE(audio_pll1_bypass_sels), CLK_SET_RATE_PARENT);
diff --git a/drivers/clk/imx/clk-imx8mn.c b/drivers/clk/imx/clk-imx8mn.c
index 9d4c3064dd2c..a7a0308fc4d2 100644
--- a/drivers/clk/imx/clk-imx8mn.c
+++ b/drivers/clk/imx/clk-imx8mn.c
@@ -355,16 +355,24 @@ static int imx8mn_clocks_probe(struct platform_device *pdev)
 	hws[IMX8MN_ARM_PLL_REF_SEL] = imx_clk_hw_mux("arm_pll_ref_sel", base + 0x84, 0, 2, pll_ref_sels, ARRAY_SIZE(pll_ref_sels));
 	hws[IMX8MN_SYS_PLL3_REF_SEL] = imx_clk_hw_mux("sys_pll3_ref_sel", base + 0x114, 0, 2, pll_ref_sels, ARRAY_SIZE(pll_ref_sels));
 
-	hws[IMX8MN_AUDIO_PLL1] = imx_clk_hw_pll14xx("audio_pll1", "audio_pll1_ref_sel", base, &imx_1443x_pll);
-	hws[IMX8MN_AUDIO_PLL2] = imx_clk_hw_pll14xx("audio_pll2", "audio_pll2_ref_sel", base + 0x14, &imx_1443x_pll);
-	hws[IMX8MN_VIDEO_PLL] = imx_clk_hw_pll14xx("video_pll", "video_pll_ref_sel", base + 0x28, &imx_1443x_pll);
-	hws[IMX8MN_DRAM_PLL] = imx_clk_hw_pll14xx("dram_pll", "dram_pll_ref_sel", base + 0x50, &imx_1443x_dram_pll);
-	hws[IMX8MN_GPU_PLL] = imx_clk_hw_pll14xx("gpu_pll", "gpu_pll_ref_sel", base + 0x64, &imx_1416x_pll);
-	hws[IMX8MN_M7_ALT_PLL] = imx_clk_hw_pll14xx("m7_alt_pll", "m7_alt_pll_ref_sel", base + 0x74, &imx_1416x_pll);
-	hws[IMX8MN_ARM_PLL] = imx_clk_hw_pll14xx("arm_pll", "arm_pll_ref_sel", base + 0x84, &imx_1416x_pll);
+	hws[IMX8MN_AUDIO_PLL1] = imx_dev_clk_hw_pll14xx(dev, "audio_pll1", "audio_pll1_ref_sel",
+							base, &imx_1443x_pll);
+	hws[IMX8MN_AUDIO_PLL2] = imx_dev_clk_hw_pll14xx(dev, "audio_pll2", "audio_pll2_ref_sel",
+							base + 0x14, &imx_1443x_pll);
+	hws[IMX8MN_VIDEO_PLL] = imx_dev_clk_hw_pll14xx(dev, "video_pll", "video_pll_ref_sel",
+						       base + 0x28, &imx_1443x_pll);
+	hws[IMX8MN_DRAM_PLL] = imx_dev_clk_hw_pll14xx(dev, "dram_pll", "dram_pll_ref_sel",
+						      base + 0x50, &imx_1443x_dram_pll);
+	hws[IMX8MN_GPU_PLL] = imx_dev_clk_hw_pll14xx(dev, "gpu_pll", "gpu_pll_ref_sel", base + 0x64,
+						     &imx_1416x_pll);
+	hws[IMX8MN_M7_ALT_PLL] = imx_dev_clk_hw_pll14xx(dev, "m7_alt_pll", "m7_alt_pll_ref_sel",
+							base + 0x74, &imx_1416x_pll);
+	hws[IMX8MN_ARM_PLL] = imx_dev_clk_hw_pll14xx(dev, "arm_pll", "arm_pll_ref_sel", base + 0x84,
+						     &imx_1416x_pll);
 	hws[IMX8MN_SYS_PLL1] = imx_clk_hw_fixed("sys_pll1", 800000000);
 	hws[IMX8MN_SYS_PLL2] = imx_clk_hw_fixed("sys_pll2", 1000000000);
-	hws[IMX8MN_SYS_PLL3] = imx_clk_hw_pll14xx("sys_pll3", "sys_pll3_ref_sel", base + 0x114, &imx_1416x_pll);
+	hws[IMX8MN_SYS_PLL3] = imx_dev_clk_hw_pll14xx(dev, "sys_pll3", "sys_pll3_ref_sel",
+						      base + 0x114, &imx_1416x_pll);
 
 	/* PLL bypass out */
 	hws[IMX8MN_AUDIO_PLL1_BYPASS] = imx_clk_hw_mux_flags("audio_pll1_bypass", base, 16, 1, audio_pll1_bypass_sels, ARRAY_SIZE(audio_pll1_bypass_sels), CLK_SET_RATE_PARENT);
diff --git a/drivers/clk/imx/clk-imx8mp.c b/drivers/clk/imx/clk-imx8mp.c
index c621beb1fa0a..7532bc5037c2 100644
--- a/drivers/clk/imx/clk-imx8mp.c
+++ b/drivers/clk/imx/clk-imx8mp.c
@@ -591,16 +591,26 @@ static int imx8mp_clocks_probe(struct platform_device *pdev)
 	hws[IMX8MP_SYS_PLL2_REF_SEL] = imx_clk_hw_mux("sys_pll2_ref_sel", anatop_base + 0x104, 0, 2, pll_ref_sels, ARRAY_SIZE(pll_ref_sels));
 	hws[IMX8MP_SYS_PLL3_REF_SEL] = imx_clk_hw_mux("sys_pll3_ref_sel", anatop_base + 0x114, 0, 2, pll_ref_sels, ARRAY_SIZE(pll_ref_sels));
 
-	hws[IMX8MP_AUDIO_PLL1] = imx_clk_hw_pll14xx("audio_pll1", "audio_pll1_ref_sel", anatop_base, &imx_1443x_pll);
-	hws[IMX8MP_AUDIO_PLL2] = imx_clk_hw_pll14xx("audio_pll2", "audio_pll2_ref_sel", anatop_base + 0x14, &imx_1443x_pll);
-	hws[IMX8MP_VIDEO_PLL1] = imx_clk_hw_pll14xx("video_pll1", "video_pll1_ref_sel", anatop_base + 0x28, &imx_1443x_pll);
-	hws[IMX8MP_DRAM_PLL] = imx_clk_hw_pll14xx("dram_pll", "dram_pll_ref_sel", anatop_base + 0x50, &imx_1443x_dram_pll);
-	hws[IMX8MP_GPU_PLL] = imx_clk_hw_pll14xx("gpu_pll", "gpu_pll_ref_sel", anatop_base + 0x64, &imx_1416x_pll);
-	hws[IMX8MP_VPU_PLL] = imx_clk_hw_pll14xx("vpu_pll", "vpu_pll_ref_sel", anatop_base + 0x74, &imx_1416x_pll);
-	hws[IMX8MP_ARM_PLL] = imx_clk_hw_pll14xx("arm_pll", "arm_pll_ref_sel", anatop_base + 0x84, &imx_1416x_pll);
-	hws[IMX8MP_SYS_PLL1] = imx_clk_hw_pll14xx("sys_pll1", "sys_pll1_ref_sel", anatop_base + 0x94, &imx_1416x_pll);
-	hws[IMX8MP_SYS_PLL2] = imx_clk_hw_pll14xx("sys_pll2", "sys_pll2_ref_sel", anatop_base + 0x104, &imx_1416x_pll);
-	hws[IMX8MP_SYS_PLL3] = imx_clk_hw_pll14xx("sys_pll3", "sys_pll3_ref_sel", anatop_base + 0x114, &imx_1416x_pll);
+	hws[IMX8MP_AUDIO_PLL1] = imx_dev_clk_hw_pll14xx(dev, "audio_pll1", "audio_pll1_ref_sel",
+							anatop_base, &imx_1443x_pll);
+	hws[IMX8MP_AUDIO_PLL2] = imx_dev_clk_hw_pll14xx(dev, "audio_pll2", "audio_pll2_ref_sel",
+							anatop_base + 0x14, &imx_1443x_pll);
+	hws[IMX8MP_VIDEO_PLL1] = imx_dev_clk_hw_pll14xx(dev, "video_pll1", "video_pll1_ref_sel",
+							anatop_base + 0x28, &imx_1443x_pll);
+	hws[IMX8MP_DRAM_PLL] = imx_dev_clk_hw_pll14xx(dev, "dram_pll", "dram_pll_ref_sel",
+						      anatop_base + 0x50, &imx_1443x_dram_pll);
+	hws[IMX8MP_GPU_PLL] = imx_dev_clk_hw_pll14xx(dev, "gpu_pll", "gpu_pll_ref_sel",
+						     anatop_base + 0x64, &imx_1416x_pll);
+	hws[IMX8MP_VPU_PLL] = imx_dev_clk_hw_pll14xx(dev, "vpu_pll", "vpu_pll_ref_sel",
+						     anatop_base + 0x74, &imx_1416x_pll);
+	hws[IMX8MP_ARM_PLL] = imx_dev_clk_hw_pll14xx(dev, "arm_pll", "arm_pll_ref_sel",
+						     anatop_base + 0x84, &imx_1416x_pll);
+	hws[IMX8MP_SYS_PLL1] = imx_dev_clk_hw_pll14xx(dev, "sys_pll1", "sys_pll1_ref_sel",
+						      anatop_base + 0x94, &imx_1416x_pll);
+	hws[IMX8MP_SYS_PLL2] = imx_dev_clk_hw_pll14xx(dev, "sys_pll2", "sys_pll2_ref_sel",
+						      anatop_base + 0x104, &imx_1416x_pll);
+	hws[IMX8MP_SYS_PLL3] = imx_dev_clk_hw_pll14xx(dev, "sys_pll3", "sys_pll3_ref_sel",
+						      anatop_base + 0x114, &imx_1416x_pll);
 
 	hws[IMX8MP_AUDIO_PLL1_BYPASS] = imx_clk_hw_mux_flags("audio_pll1_bypass", anatop_base, 16, 1, audio_pll1_bypass_sels, ARRAY_SIZE(audio_pll1_bypass_sels), CLK_SET_RATE_PARENT);
 	hws[IMX8MP_AUDIO_PLL2_BYPASS] = imx_clk_hw_mux_flags("audio_pll2_bypass", anatop_base + 0x14, 16, 1, audio_pll2_bypass_sels, ARRAY_SIZE(audio_pll2_bypass_sels), CLK_SET_RATE_PARENT);
diff --git a/drivers/clk/imx/clk-imx8mq.c b/drivers/clk/imx/clk-imx8mq.c
index a1f34e05ef77..50e7308d85ca 100644
--- a/drivers/clk/imx/clk-imx8mq.c
+++ b/drivers/clk/imx/clk-imx8mq.c
@@ -329,12 +329,15 @@ static int imx8mq_clocks_probe(struct platform_device *pdev)
 	hws[IMX8MQ_AUDIO_PLL2_REF_DIV] = imx_clk_hw_divider("audio_pll2_ref_div", "audio_pll2_ref_sel", base + 0x8, 5, 6);
 	hws[IMX8MQ_VIDEO_PLL1_REF_DIV] = imx_clk_hw_divider("video_pll1_ref_div", "video_pll1_ref_sel", base + 0x10, 5, 6);
 
-	hws[IMX8MQ_ARM_PLL] = imx_clk_hw_frac_pll("arm_pll", "arm_pll_ref_div", base + 0x28);
-	hws[IMX8MQ_GPU_PLL] = imx_clk_hw_frac_pll("gpu_pll", "gpu_pll_ref_div", base + 0x18);
-	hws[IMX8MQ_VPU_PLL] = imx_clk_hw_frac_pll("vpu_pll", "vpu_pll_ref_div", base + 0x20);
-	hws[IMX8MQ_AUDIO_PLL1] = imx_clk_hw_frac_pll("audio_pll1", "audio_pll1_ref_div", base + 0x0);
-	hws[IMX8MQ_AUDIO_PLL2] = imx_clk_hw_frac_pll("audio_pll2", "audio_pll2_ref_div", base + 0x8);
-	hws[IMX8MQ_VIDEO_PLL1] = imx_clk_hw_frac_pll("video_pll1", "video_pll1_ref_div", base + 0x10);
+	hws[IMX8MQ_ARM_PLL] = imx_clk_hw_frac_pll(dev, "arm_pll", "arm_pll_ref_div", base + 0x28);
+	hws[IMX8MQ_GPU_PLL] = imx_clk_hw_frac_pll(dev, "gpu_pll", "gpu_pll_ref_div", base + 0x18);
+	hws[IMX8MQ_VPU_PLL] = imx_clk_hw_frac_pll(dev, "vpu_pll", "vpu_pll_ref_div", base + 0x20);
+	hws[IMX8MQ_AUDIO_PLL1] = imx_clk_hw_frac_pll(dev, "audio_pll1", "audio_pll1_ref_div",
+						     base + 0x0);
+	hws[IMX8MQ_AUDIO_PLL2] = imx_clk_hw_frac_pll(dev, "audio_pll2", "audio_pll2_ref_div",
+						     base + 0x8);
+	hws[IMX8MQ_VIDEO_PLL1] = imx_clk_hw_frac_pll(dev, "video_pll1", "video_pll1_ref_div",
+						     base + 0x10);
 
 	/* PLL bypass out */
 	hws[IMX8MQ_ARM_PLL_BYPASS] = imx_clk_hw_mux_flags("arm_pll_bypass", base + 0x28, 14, 1, arm_pll_bypass_sels, ARRAY_SIZE(arm_pll_bypass_sels), CLK_SET_RATE_PARENT);
@@ -354,9 +357,16 @@ static int imx8mq_clocks_probe(struct platform_device *pdev)
 
 	hws[IMX8MQ_SYS1_PLL_OUT] = imx_clk_hw_fixed("sys1_pll_out", 800000000);
 	hws[IMX8MQ_SYS2_PLL_OUT] = imx_clk_hw_fixed("sys2_pll_out", 1000000000);
-	hws[IMX8MQ_SYS3_PLL_OUT] = imx_clk_hw_sscg_pll("sys3_pll_out", sys3_pll_out_sels, ARRAY_SIZE(sys3_pll_out_sels), 0, 0, 0, base + 0x48, CLK_IS_CRITICAL);
-	hws[IMX8MQ_DRAM_PLL_OUT] = imx_clk_hw_sscg_pll("dram_pll_out", dram_pll_out_sels, ARRAY_SIZE(dram_pll_out_sels), 0, 0, 0, base + 0x60, CLK_IS_CRITICAL | CLK_GET_RATE_NOCACHE);
-	hws[IMX8MQ_VIDEO2_PLL_OUT] = imx_clk_hw_sscg_pll("video2_pll_out", video2_pll_out_sels, ARRAY_SIZE(video2_pll_out_sels), 0, 0, 0, base + 0x54, 0);
+	hws[IMX8MQ_SYS3_PLL_OUT] = imx_clk_hw_sscg_pll(dev, "sys3_pll_out", sys3_pll_out_sels,
+						       ARRAY_SIZE(sys3_pll_out_sels), 0, 0, 0,
+						       base + 0x48, CLK_IS_CRITICAL);
+	hws[IMX8MQ_DRAM_PLL_OUT] = imx_clk_hw_sscg_pll(dev, "dram_pll_out", dram_pll_out_sels,
+						       ARRAY_SIZE(dram_pll_out_sels), 0, 0, 0,
+						       base + 0x60,
+						       CLK_IS_CRITICAL | CLK_GET_RATE_NOCACHE);
+	hws[IMX8MQ_VIDEO2_PLL_OUT] = imx_clk_hw_sscg_pll(dev, "video2_pll_out", video2_pll_out_sels,
+							 ARRAY_SIZE(video2_pll_out_sels), 0, 0, 0,
+							 base + 0x54, 0);
 
 	/* SYS PLL1 fixed output */
 	hws[IMX8MQ_SYS1_PLL_40M] = imx_clk_hw_fixed_factor("sys1_pll_40m", "sys1_pll_out", 1, 20);
diff --git a/drivers/clk/imx/clk-imx8qxp.c b/drivers/clk/imx/clk-imx8qxp.c
index 20a9dea5581e..7fdab1bb58c2 100644
--- a/drivers/clk/imx/clk-imx8qxp.c
+++ b/drivers/clk/imx/clk-imx8qxp.c
@@ -132,8 +132,9 @@ static int imx8qxp_clk_probe(struct platform_device *pdev)
 	struct device_node *ccm_node = pdev->dev.of_node;
 	const struct imx_clk_scu_rsrc_table *rsrc_table;
 	int ret;
+	struct device *dev = &pdev->dev;
 
-	rsrc_table = of_device_get_match_data(&pdev->dev);
+	rsrc_table = of_device_get_match_data(dev);
 	ret = imx_clk_scu_init(ccm_node, rsrc_table);
 	if (ret)
 		return ret;
@@ -202,19 +203,25 @@ static int imx8qxp_clk_probe(struct platform_device *pdev)
 	imx_clk_scu("sdhc1_clk", IMX_SC_R_SDHC_1, IMX_SC_PM_CLK_PER);
 	imx_clk_scu("sdhc2_clk", IMX_SC_R_SDHC_2, IMX_SC_PM_CLK_PER);
 	imx_clk_scu("enet0_root_clk", IMX_SC_R_ENET_0, IMX_SC_PM_CLK_PER);
-	imx_clk_divider_gpr_scu("enet0_ref_div", "enet0_root_clk", IMX_SC_R_ENET_0, IMX_SC_C_CLKDIV);
-	imx_clk_mux_gpr_scu("enet0_rgmii_txc_sel", enet0_rgmii_txc_sels, ARRAY_SIZE(enet0_rgmii_txc_sels), IMX_SC_R_ENET_0, IMX_SC_C_TXCLK);
+	imx_clk_divider_gpr_scu(dev, "enet0_ref_div", "enet0_root_clk", IMX_SC_R_ENET_0,
+				IMX_SC_C_CLKDIV);
+	imx_clk_mux_gpr_scu(dev, "enet0_rgmii_txc_sel", enet0_rgmii_txc_sels,
+			    ARRAY_SIZE(enet0_rgmii_txc_sels), IMX_SC_R_ENET_0, IMX_SC_C_TXCLK);
 	imx_clk_scu("enet0_bypass_clk", IMX_SC_R_ENET_0, IMX_SC_PM_CLK_BYPASS);
-	imx_clk_gate_gpr_scu("enet0_ref_50_clk", "clk_dummy", IMX_SC_R_ENET_0, IMX_SC_C_DISABLE_50, true);
+	imx_clk_gate_gpr_scu(dev, "enet0_ref_50_clk", "clk_dummy", IMX_SC_R_ENET_0,
+			     IMX_SC_C_DISABLE_50, true);
 	if (!clk_on_imx8dxl(ccm_node)) {
 		imx_clk_scu("enet0_rgmii_rx_clk", IMX_SC_R_ENET_0, IMX_SC_PM_CLK_MISC0);
 		imx_clk_scu("enet1_rgmii_rx_clk", IMX_SC_R_ENET_1, IMX_SC_PM_CLK_MISC0);
 	}
 	imx_clk_scu("enet1_root_clk", IMX_SC_R_ENET_1, IMX_SC_PM_CLK_PER);
-	imx_clk_divider_gpr_scu("enet1_ref_div", "enet1_root_clk", IMX_SC_R_ENET_1, IMX_SC_C_CLKDIV);
-	imx_clk_mux_gpr_scu("enet1_rgmii_txc_sel", enet1_rgmii_txc_sels, ARRAY_SIZE(enet1_rgmii_txc_sels), IMX_SC_R_ENET_1, IMX_SC_C_TXCLK);
+	imx_clk_divider_gpr_scu(dev, "enet1_ref_div", "enet1_root_clk", IMX_SC_R_ENET_1,
+				IMX_SC_C_CLKDIV);
+	imx_clk_mux_gpr_scu(dev, "enet1_rgmii_txc_sel", enet1_rgmii_txc_sels,
+			    ARRAY_SIZE(enet1_rgmii_txc_sels), IMX_SC_R_ENET_1, IMX_SC_C_TXCLK);
 	imx_clk_scu("enet1_bypass_clk", IMX_SC_R_ENET_1, IMX_SC_PM_CLK_BYPASS);
-	imx_clk_gate_gpr_scu("enet1_ref_50_clk", "clk_dummy", IMX_SC_R_ENET_1, IMX_SC_C_DISABLE_50, true);
+	imx_clk_gate_gpr_scu(dev, "enet1_ref_50_clk", "clk_dummy", IMX_SC_R_ENET_1,
+			     IMX_SC_C_DISABLE_50, true);
 	imx_clk_scu("gpmi_io_clk", IMX_SC_R_NAND, IMX_SC_PM_CLK_MST_BUS);
 	imx_clk_scu("gpmi_bch_clk", IMX_SC_R_NAND, IMX_SC_PM_CLK_PER);
 	imx_clk_scu("usb3_aclk_div", IMX_SC_R_USB_2, IMX_SC_PM_CLK_PER);
diff --git a/drivers/clk/imx/clk-imx93.c b/drivers/clk/imx/clk-imx93.c
index 1f10833659df..d1fe04bcef7a 100644
--- a/drivers/clk/imx/clk-imx93.c
+++ b/drivers/clk/imx/clk-imx93.c
@@ -311,12 +311,14 @@ static int imx93_clocks_probe(struct platform_device *pdev)
 		goto unregister_hws;
 	}
 
-	clks[IMX93_CLK_ARM_PLL] = imx_clk_fracn_gppll_integer("arm_pll", "osc_24m",
+	clks[IMX93_CLK_ARM_PLL] = imx_clk_fracn_gppll_integer(dev, "arm_pll", "osc_24m",
 							      anatop_base + 0x1000,
 							      &imx_fracn_gppll_integer);
-	clks[IMX93_CLK_AUDIO_PLL] = imx_clk_fracn_gppll("audio_pll", "osc_24m", anatop_base + 0x1200,
+	clks[IMX93_CLK_AUDIO_PLL] = imx_clk_fracn_gppll(dev, "audio_pll", "osc_24m",
+							anatop_base + 0x1200,
 							&imx_fracn_gppll);
-	clks[IMX93_CLK_VIDEO_PLL] = imx_clk_fracn_gppll("video_pll", "osc_24m", anatop_base + 0x1400,
+	clks[IMX93_CLK_VIDEO_PLL] = imx_clk_fracn_gppll(dev, "video_pll", "osc_24m",
+							anatop_base + 0x1400,
 							&imx_fracn_gppll);
 
 	np = dev->of_node;
@@ -329,7 +331,7 @@ static int imx93_clocks_probe(struct platform_device *pdev)
 	for (i = 0; i < ARRAY_SIZE(root_array); i++) {
 		root = &root_array[i];
 		if (!root->plat || root->plat & plat)
-			clks[root->clk] = imx93_clk_composite_flags(root->name,
+			clks[root->clk] = imx93_clk_composite_flags(dev, root->name,
 								    parent_names[root->sel],
 								    4, base + root->off, 3,
 								    root->flags);
@@ -338,7 +340,7 @@ static int imx93_clocks_probe(struct platform_device *pdev)
 	for (i = 0; i < ARRAY_SIZE(ccgr_array); i++) {
 		ccgr = &ccgr_array[i];
 		if (!ccgr->plat || ccgr->plat & plat)
-			clks[ccgr->clk] = imx93_clk_gate(NULL,
+			clks[ccgr->clk] = imx93_clk_gate(dev,
 							 ccgr->name, ccgr->parent_name,
 							 ccgr->flags, base + ccgr->off, 0, 1, 1, 3,
 							 ccgr->shared_count);
diff --git a/drivers/clk/imx/clk-scu.c b/drivers/clk/imx/clk-scu.c
index 0d034e206c6b..c892bcc50cca 100644
--- a/drivers/clk/imx/clk-scu.c
+++ b/drivers/clk/imx/clk-scu.c
@@ -834,9 +834,9 @@ static const struct clk_ops clk_gpr_gate_scu_ops = {
 	.is_prepared = clk_gpr_gate_scu_is_prepared,
 };
 
-struct clk_hw *__imx_clk_gpr_scu(const char *name, const char * const *parent_name,
-				 int num_parents, u32 rsrc_id, u8 gpr_id, u8 flags,
-				 bool invert)
+struct clk_hw *__imx_clk_gpr_scu(struct device *dev, const char *name,
+				 const char * const *parent_name, int num_parents, u32 rsrc_id,
+				 u8 gpr_id, u8 flags, bool invert)
 {
 	struct imx_scu_clk_node *clk_node;
 	struct clk_init_data init = {};
@@ -889,7 +889,7 @@ struct clk_hw *__imx_clk_gpr_scu(const char *name, const char * const *parent_na
 	clk->hw.init = &init;
 
 	hw = &clk->hw;
-	ret = clk_hw_register(NULL, hw);
+	ret = clk_hw_register(dev, hw);
 	if (ret) {
 		kfree(clk);
 		kfree(clk_node);
diff --git a/drivers/clk/imx/clk-scu.h b/drivers/clk/imx/clk-scu.h
index ca82f2cce897..4073ae7c4eba 100644
--- a/drivers/clk/imx/clk-scu.h
+++ b/drivers/clk/imx/clk-scu.h
@@ -46,9 +46,9 @@ struct clk_hw *__imx_clk_lpcg_scu(struct device *dev, const char *name,
 				  void __iomem *reg, u8 bit_idx, bool hw_gate);
 void imx_clk_lpcg_scu_unregister(struct clk_hw *hw);
 
-struct clk_hw *__imx_clk_gpr_scu(const char *name, const char * const *parent_name,
-				 int num_parents, u32 rsrc_id, u8 gpr_id, u8 flags,
-				 bool invert);
+struct clk_hw *__imx_clk_gpr_scu(struct device *dev, const char *name,
+				 const char * const *parent_name, int num_parents, u32 rsrc_id,
+				 u8 gpr_id, u8 flags, bool invert);
 
 static inline struct clk_hw *imx_clk_scu(const char *name, u32 rsrc_id,
 					 u8 clk_type)
@@ -78,24 +78,27 @@ static inline struct clk_hw *imx_clk_lpcg_scu(const char *name, const char *pare
 				  bit_idx, hw_gate);
 }
 
-static inline struct clk_hw *imx_clk_gate_gpr_scu(const char *name, const char *parent_name,
-						  u32 rsrc_id, u8 gpr_id, bool invert)
+static inline struct clk_hw *imx_clk_gate_gpr_scu(struct device *dev, const char *name,
+						  const char *parent_name, u32 rsrc_id, u8 gpr_id,
+						  bool invert)
 {
-	return __imx_clk_gpr_scu(name, &parent_name, 1, rsrc_id, gpr_id,
+	return __imx_clk_gpr_scu(dev, name, &parent_name, 1, rsrc_id, gpr_id,
 				 IMX_SCU_GPR_CLK_GATE, invert);
 }
 
-static inline struct clk_hw *imx_clk_divider_gpr_scu(const char *name, const char *parent_name,
-						     u32 rsrc_id, u8 gpr_id)
+static inline struct clk_hw *imx_clk_divider_gpr_scu(struct device *dev, const char *name,
+						     const char *parent_name, u32 rsrc_id,
+						     u8 gpr_id)
 {
-	return __imx_clk_gpr_scu(name, &parent_name, 1, rsrc_id, gpr_id,
+	return __imx_clk_gpr_scu(dev, name, &parent_name, 1, rsrc_id, gpr_id,
 				 IMX_SCU_GPR_CLK_DIV, 0);
 }
 
-static inline struct clk_hw *imx_clk_mux_gpr_scu(const char *name, const char * const *parent_names,
-						 int num_parents, u32 rsrc_id, u8 gpr_id)
+static inline struct clk_hw *imx_clk_mux_gpr_scu(struct device *dev, const char *name,
+						 const char * const *parent_names, int num_parents,
+						 u32 rsrc_id, u8 gpr_id)
 {
-	return __imx_clk_gpr_scu(name, parent_names, num_parents, rsrc_id,
+	return __imx_clk_gpr_scu(dev, name, parent_names, num_parents, rsrc_id,
 				 gpr_id, IMX_SCU_GPR_CLK_MUX, 0);
 }
 #endif
diff --git a/drivers/clk/imx/clk-sscg-pll.c b/drivers/clk/imx/clk-sscg-pll.c
index f6286ec11e0c..8f57ab7c979e 100644
--- a/drivers/clk/imx/clk-sscg-pll.c
+++ b/drivers/clk/imx/clk-sscg-pll.c
@@ -497,7 +497,7 @@ static const struct clk_ops clk_sscg_pll_ops = {
 	.determine_rate	= clk_sscg_pll_determine_rate,
 };
 
-struct clk_hw *imx_clk_hw_sscg_pll(const char *name,
+struct clk_hw *imx_clk_hw_sscg_pll(struct device *dev, const char *name,
 				const char * const *parent_names,
 				u8 num_parents,
 				u8 parent, u8 bypass1, u8 bypass2,
@@ -529,7 +529,7 @@ struct clk_hw *imx_clk_hw_sscg_pll(const char *name,
 
 	hw = &pll->hw;
 
-	ret = clk_hw_register(NULL, hw);
+	ret = clk_hw_register(dev, hw);
 	if (ret) {
 		kfree(pll);
 		return ERR_PTR(ret);
diff --git a/drivers/clk/imx/clk.h b/drivers/clk/imx/clk.h
index 40bb41e353f9..bde4f06e8be5 100644
--- a/drivers/clk/imx/clk.h
+++ b/drivers/clk/imx/clk.h
@@ -92,10 +92,10 @@ struct imx_fracn_gppll_clk {
 	int flags;
 };
 
-struct clk_hw *imx_clk_fracn_gppll(const char *name, const char *parent_name, void __iomem *base,
-				   const struct imx_fracn_gppll_clk *pll_clk);
-struct clk_hw *imx_clk_fracn_gppll_integer(const char *name, const char *parent_name,
-					   void __iomem *base,
+struct clk_hw *imx_clk_fracn_gppll(struct device *dev, const char *name, const char *parent_name,
+				   void __iomem *base, const struct imx_fracn_gppll_clk *pll_clk);
+struct clk_hw *imx_clk_fracn_gppll_integer(struct device *dev, const char *name,
+					   const char *parent_name, void __iomem *base,
 					   const struct imx_fracn_gppll_clk *pll_clk);
 
 extern struct imx_fracn_gppll_clk imx_fracn_gppll;
@@ -234,10 +234,10 @@ struct clk_hw *imx_clk_hw_pllv1(enum imx_pllv1_type type, const char *name,
 struct clk_hw *imx_clk_hw_pllv2(const char *name, const char *parent,
 		void __iomem *base);
 
-struct clk_hw *imx_clk_hw_frac_pll(const char *name, const char *parent_name,
-			     void __iomem *base);
+struct clk_hw *imx_clk_hw_frac_pll(struct device *dev, const char *name,
+			     const char *parent_name, void __iomem *base);
 
-struct clk_hw *imx_clk_hw_sscg_pll(const char *name,
+struct clk_hw *imx_clk_hw_sscg_pll(struct device *dev, const char *name,
 				const char * const *parent_names,
 				u8 num_parents,
 				u8 parent, u8 bypass1, u8 bypass2,
@@ -464,14 +464,14 @@ struct clk_hw *__imx8m_clk_hw_composite(const char *name,
 			IMX_COMPOSITE_FW_MANAGED, \
 			IMX_COMPOSITE_CLK_FLAGS_CRITICAL_GET_RATE_NO_CACHE)
 
-struct clk_hw *imx93_clk_composite_flags(const char *name,
+struct clk_hw *imx93_clk_composite_flags(struct device *dev, const char *name,
 					 const char * const *parent_names,
 					 int num_parents,
 					 void __iomem *reg,
 					 u32 domain_id,
 					 unsigned long flags);
-#define imx93_clk_composite(name, parent_names, num_parents, reg, domain_id) \
-	imx93_clk_composite_flags(name, parent_names, num_parents, reg, domain_id \
+#define imx93_clk_composite(dev, name, parent_names, num_parents, reg, domain_id) \
+	imx93_clk_composite_flags(dev, name, parent_names, num_parents, reg, domain_id, \
 				  CLK_SET_RATE_NO_REPARENT | CLK_OPS_PARENT_ENABLE)
 
 struct clk_hw *imx93_clk_gate(struct device *dev, const char *name, const char *parent_name,

-- 
2.56.1


