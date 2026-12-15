Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1296B606A31D
	for <linux-aspeed@archiver.kernel.org>; Tue, 15 Dec 2026 22:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SNSOgBo4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpsR4441kz3c1C;
	Wed, 16 Dec 2026 09:38:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1347"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797374336;
	cv=none; b=erdUrbygl8XF9wurKdJpNtATvIKpMuz+fvl1R/70xcx4xbnlrja0X855wn/xnEfUi6YUSI5cAYVhmXHEeeu2DWKTqI1U6jjpKY61fAlReGWHsFMrQD97rFUaXID3Zb23Z2q7nHwvFwi+nyezf8i8DZjp4ACsxdGdXuga6hK2S2P4Wuyo7GAszBK8M0CLVWmGDlFsdF90sLRn4XLgFEIhqsTI52XAe9Ao0yNg2vfVtovtIgts5zwggsdjZxX9AopC726jsEB5YCn6nbp/Sd3U8c4jETOeKtGFisBK5z+ZEsCrkH/8GSLRLkCA/swacdUNkJpbTVwdtatBWVoiwZj5LA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797374336; c=relaxed/relaxed;
	bh=YjnZOKK/mQ8dQuVtRG3J+7DEgErNXNVkeVNOgGRbs30=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=CXFMlaUcdHGCxc9nk+9nFZKc8sXyhRlgYDacjxJMLfwN82DY0HzRdEeo2oWPtD6akfGVktoNlhBA0r7V86MxQuba7x/Cp4DDM+7XasjU7mR+sOCM0xfmfs4510wAM1wnrEh1M83vjDGvZ0OR6eHle1xtK8wHgGBA3T2iy4Hf7TdFcprLQxiXTCwNR01trJtw4Wxop6ASHEVmp75qnJFs6txzjNEyUZfe1ApeObTCfMIGwl6BFdcRtDAwjuhFjHOq1b47+kcq/cSEmh88g7tuEXYrhC508SE7l8OltNXouokhugviLJ8WCllhV2L57xFfeHTgoIqEzxRaizJ2baucTg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SNSOgBo4; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1347; helo=mail-dy1-x1347.google.com; envelope-from=3e8ehawgkdoqkrhgjxesmuumrk.iusrotad-gyvkkjroyzy.ufrghy.uxm@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SNSOgBo4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--elbadrym.bounces.google.com (client-ip=2607:f8b0:4864:20::1347; helo=mail-dy1-x1347.google.com; envelope-from=3e8ehawgkdoqkrhgjxesmuumrk.iusrotad-gyvkkjroyzy.ufrghy.uxm@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1347.google.com (mail-dy1-x1347.google.com [IPv6:2607:f8b0:4864:20::1347])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpsR30SLGz30hq
	for <linux-aspeed@lists.ozlabs.org>; Wed, 16 Dec 2026 09:38:54 +1100 (AEDT)
Received: by mail-dy1-x1347.google.com with SMTP id 5a478bee46e88-341eff9e381so2226253eec.1
        for <linux-aspeed@lists.ozlabs.org>; Tue, 15 Dec 2026 14:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374332; x=1797979132; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YjnZOKK/mQ8dQuVtRG3J+7DEgErNXNVkeVNOgGRbs30=;
        b=SNSOgBo4nlzuWlPK6U7tUkY3P/jR31GpqAMlD5wzCR3BMLU6xIJFWN4xz4eKkpfxiI
         Xs+FnwtBkLKx3Qwl7DvXrCHJXYphEgmQiPlSHlZh6V79RDOCDhQmBJEcSpWQXOycpOek
         WYOoW1CeT+W7ohpiG7yhDKUzsN6oJMK4LQt+HW0bTkNG11/s9Q1IWzDrXs5/qmtG/kuP
         scq6JW3nztQXhW0laBLZm09VwNzdWZSeHx8yeoaUqafND7UANJ1wrSQF7nmf3ePnHWkv
         DgeNH3fnFGWzrRvs3/5tZT0wePpsdwrMnyQ3QyVsxVparFF1PIIzGnfUiC3vaQgoX/f7
         lK0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374332; x=1797979132;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YjnZOKK/mQ8dQuVtRG3J+7DEgErNXNVkeVNOgGRbs30=;
        b=fZ/7YTNjxdx4ae04SeTMcRq5YK1fwdb7i13qa5hy0JxC28GrybSLa7nDw1tYl8RNF/
         v+3MB8F8+ZHm2n2UIokvgqc8w0JWII35aPZjtxwRucYpQNI0Pxy5tlD2Cs1PaEztEN/L
         tppLYMB5PWH1O/q1ZfFrX8wmBn5RPMxcCdaIjUG8sZidRCe7uQ0SrGMsYFCcIvVpp0vD
         ROhaDhoLtOhvqzZGhQ+8wFuopecbeQGFcRBJwEytTustqkyuX4HPDMHS5rIaU07UU2zr
         xUla2/wYt5ipkcpLeI9wppG1IzGLy43z2pDt9CVZ9OTob7XD+Mxv6XiK+4E2+aCqYoAh
         4jAA==
X-Forwarded-Encrypted: i=1; AL+hErGVtZ8Y5V7fsQXTqBQOlxnF1RTSUhHpz1wJM+92DoSkU/sKJGAnaJlgTdtH0Sus6qexuQAsQe+fhqEI8Xk=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHAo/9KEKzvPvtXDRPA6J/8Tb+VbAM04SLWMagqzY8OHv9NGPKN
	qae0p3Xu/9pDxrx0ebDHj0Gzi4NI0Yo9Kn7kHSr0s8jKRldgXKEHwVjUXrgAqAvcm8mihVRF1f3
	ys8YSXuzZ/vVwbQ==
X-Received: from dlgn11-n1.prod.google.com ([2002:a05:7022:b18b:10b0:1b5:35b8:3a82])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7023:ce0:10b0:1b6:1e04:6f2 with SMTP id a92af1059eb24-1b8e706b3f7mr228290c88.3.1797374331062;
 Tue, 15 Dec 2026 14:38:51 -0800 (PST)
Date: Tue, 15 Dec 2026 22:38:23 GMT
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
Mime-Version: 1.0
Message-ID: <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com>
Subject: [PATCH v2] clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock gate parents
From: Mo Elbadry <elbadrym@google.com>
To: Ryan Chen <ryan_chen@aspeedtech.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Yongbing Chen <yongbingchen@google.com>, 
	linux-clk@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In drivers/clk/aspeed/clk-ast2700.c, SCU0_CLK_GATE_BCLK ("bclk-gate")
and SCU1_CLK_GATE_MAC{0,1,2}CLK ("mac{0,1,2}clk-gate") are registered
with parent_id = -1. Because parentless clock gates report a rate of
0 Hz in the Common Clock Framework:

1. Consumers of bclk-gate (such as PCIe root-complex clock queries)
   observe 0 Hz instead of the MPLL-divided P-Bus clock configured in
   SCU0_CLK_SEL1[22:20].
2. Ethernet MAC drivers querying mac{0,1,2}clk-gate observe 0 Hz instead
   of SCU1_CLK_MACHCLK, forcing slow fallback MDIO clock dividers during
   probe and PHY bring-up.

Register the internal SCU0 "bclk" divider clock directly via a local
struct clk_hw pointer in ast2700_soc0_register_bclk_div() parented to
hws[SCU0_CLK_MPLL] when registering SCU0_CLK_GATE_BCLK. This avoids
adding an undocumented clock ID to clk_hw_onecell_data->hws[],
preserving both the DT binding ABI and the __counted_by(num) invariant
on struct clk_hw_onecell_data. Unregister the divider through a devm
action so that it is torn down before clk_ctrl and its MMIO mapping on
probe failure or unbind. Reparent mac0clk-gate, mac1clk-gate, and
mac2clk-gate to SCU1_CLK_MACHCLK.

Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Changes in v2:
- Unregister the internal bclk divider via devm_add_action_or_reset()
  so it does not outlive clk_ctrl on probe failure or unbind (reported
  by the Sashiko AI review of v1).
- v1: https://lore.kernel.org/r/1797372954.series_2_clk_ast2700.00.elbadrym@google.com

Testing: compile-tested only against mainline (ARM64, W=1 with
-Werror, CONFIG_UBSAN_BOUNDS=y). The v1 logic was boot-tested on a
downstream 6.18 tree under QEMU; the devm unwind path and clk_summary
on AST2700 silicon have not been exercised.

An AI coding tool assisted with drafting and compile verification;
the patch was reviewed and signed off by the author.

 drivers/clk/aspeed/clk-ast2700.c | 46 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 42 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-ast2700.c
index 62f490d9e..f5ff59656 100644
--- a/drivers/clk/aspeed/clk-ast2700.c
+++ b/drivers/clk/aspeed/clk-ast2700.c
@@ -540,11 +540,11 @@ static const struct ast2700_clk_info ast2700_scu1_clk_info[] __initconst = {
 		 SCU1_CLK_STOP, 6, CLK_IS_CRITICAL),
 	GATE_CLK(SCU1_CLK_GATE_LPCHCLK, CLK_GATE_ASPEED, "lpchclk-gate", -1,
 		 SCU1_CLK_STOP, 7, CLK_IS_CRITICAL),
-	GATE_CLK(SCU1_CLK_GATE_MAC0CLK, CLK_GATE_ASPEED, "mac0clk-gate", -1,
+	GATE_CLK(SCU1_CLK_GATE_MAC0CLK, CLK_GATE_ASPEED, "mac0clk-gate", SCU1_CLK_MACHCLK,
 		 SCU1_CLK_STOP, 8, 0),
-	GATE_CLK(SCU1_CLK_GATE_MAC1CLK, CLK_GATE_ASPEED, "mac1clk-gate", -1,
+	GATE_CLK(SCU1_CLK_GATE_MAC1CLK, CLK_GATE_ASPEED, "mac1clk-gate", SCU1_CLK_MACHCLK,
 		 SCU1_CLK_STOP, 9, 0),
-	GATE_CLK(SCU1_CLK_GATE_MAC2CLK, CLK_GATE_ASPEED, "mac2clk-gate", -1,
+	GATE_CLK(SCU1_CLK_GATE_MAC2CLK, CLK_GATE_ASPEED, "mac2clk-gate", SCU1_CLK_MACHCLK,
 		 SCU1_CLK_STOP, 10, 0),
 	GATE_CLK(SCU1_CLK_GATE_UART0CLK, CLK_GATE_ASPEED, "uart0clk-gate", SCU1_CLK_UART0,
 		 SCU1_CLK_STOP, 11, CLK_IS_CRITICAL),
@@ -877,6 +877,34 @@ static inline const struct clk_hw *get_parent_hw_or_null(struct clk_hw **hws, in
 		return hws[idx];
 }
 
+static void ast2700_clk_unregister_divider(void *data)
+{
+	clk_hw_unregister_divider(data);
+}
+
+static struct clk_hw *
+ast2700_soc0_register_bclk_div(struct device *dev,
+			       struct ast2700_clk_ctrl *clk_ctrl,
+			       const struct clk_hw *mpll_hw)
+{
+	struct clk_hw *hw;
+	int ret;
+
+	hw = clk_hw_register_divider_table_parent_hw(dev, "bclk", mpll_hw, 0,
+						     clk_ctrl->base + SCU0_CLK_SEL1,
+						     20, 3, 0,
+						     ast2700_clk_div_table2,
+						     &clk_ctrl->lock);
+	if (IS_ERR(hw))
+		return hw;
+
+	ret = devm_add_action_or_reset(dev, ast2700_clk_unregister_divider, hw);
+	if (ret)
+		return ERR_PTR(ret);
+
+	return hw;
+}
+
 static int ast2700_soc_clk_probe(struct platform_device *pdev)
 {
 	const struct ast2700_clk_data *clk_data;
@@ -1004,7 +1032,17 @@ static int ast2700_soc_clk_probe(struct platform_device *pdev)
 		} else if (clk->type == CLK_GATE_ASPEED) {
 			const struct ast2700_clk_gate_data *gate = &clk->data.gate;
 
-			phw = get_parent_hw_or_null(hws, gate->parent_id);
+			if (!clk_data->scu && id == SCU0_CLK_GATE_BCLK) {
+				struct clk_hw *bclk_hw;
+
+				bclk_hw = ast2700_soc0_register_bclk_div(dev, clk_ctrl,
+									 hws[SCU0_CLK_MPLL]);
+				if (IS_ERR(bclk_hw))
+					return PTR_ERR(bclk_hw);
+				phw = bclk_hw;
+			} else {
+				phw = get_parent_hw_or_null(hws, gate->parent_id);
+			}
 			reg = clk_ctrl->base + gate->reg;
 			hws[id] = ast2700_clk_hw_register_gate(dev, clk->name, phw, reg, gate->bit,
 							       gate->flags, &clk_ctrl->lock);

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193

