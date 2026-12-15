Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDDF606A31D
	for <linux-aspeed@archiver.kernel.org>; Tue, 15 Dec 2026 22:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FuNzqMzt
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jprxB23Lqz3c1D;
	Wed, 16 Dec 2026 09:16:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1345"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797372990;
	cv=none; b=C1PE+sHNlwWQbs5MO+MrnN/oUUGVDHRiaq3XS5AnnKk9WP/+6o3SjXbzcuhQGavGpV8R2/8S0PGaWXjL1E4WbuVR/eSG108ZJHhlqS16B37V27ueMbBuCzWA2ryrJ7QJVhqAxFZGjLOC7Ws6po+mufxxbN8MkK/6/pXBKta8abl8NjytMkLyJwHOWTbwEEUSgyKLpFDgpXkcjCBRlbxjGnHAvhydHTx9GfTd6fV6+TMimckoqrU8F+A/nMz4nLaDrMvEogheAbM9xUoS+VQTX6ePYrsG1zeeCn9q+gxzzbpFR/2OERGizChf9bhljeDPUrxXSWX2A0+bBn2O/OWzjw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797372990; c=relaxed/relaxed;
	bh=CY0vnKhkRarywexlRGt6dCZQGHHnntvqoaLIKEupV6E=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=cEz1IaTVgs5RWES4dKxEJjPyOwPBdIGPm1EgMMy++wvXuOMsH3jJHRrtW2uUc9bmOYHpbw0BywrqlZdJOR4i6YOtmR6AAuLcLbBzNkXKVf6XgclDwm4OQxO2QtJTQXGwl+B4yK9HJh+wIT8VSLge+pk5MfLjO0LoYGzBbee21pxHmiW+mzK1AG/9mecGG9WTr+nGNCS5nE8fC0lHdEVZw9G799VQkRwGxgZj2Z2N3cGI4XoEcx7/JBV//htzrojKu15lF7lVtV1ZRlPB+QZL1EtN+ZpG9MmzQo2iVqhINYMtsmWPt8EV1EKMgEj26XxB7AJOIfvv0/bZDGT1QD4IHw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FuNzqMzt; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1345; helo=mail-dy1-x1345.google.com; envelope-from=3orwhawgkdjk7e436krf9hh9e7.5hfebgnq-3li776eblml.hse34l.hk9@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FuNzqMzt;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--elbadrym.bounces.google.com (client-ip=2607:f8b0:4864:20::1345; helo=mail-dy1-x1345.google.com; envelope-from=3orwhawgkdjk7e436krf9hh9e7.5hfebgnq-3li776eblml.hse34l.hk9@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1345.google.com (mail-dy1-x1345.google.com [IPv6:2607:f8b0:4864:20::1345])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jprx92gXKz3c1C
	for <linux-aspeed@lists.ozlabs.org>; Wed, 16 Dec 2026 09:16:28 +1100 (AEDT)
Received: by mail-dy1-x1345.google.com with SMTP id 5a478bee46e88-38a486ff73aso2449021eec.0
        for <linux-aspeed@lists.ozlabs.org>; Tue, 15 Dec 2026 14:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797372987; x=1797977787; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CY0vnKhkRarywexlRGt6dCZQGHHnntvqoaLIKEupV6E=;
        b=FuNzqMztuvOh2zuhCtGIwEPEWmJaHIUj5orTHgCu33s69p3JZQ2wRbmnM4eT+yWwHs
         wUIxJivbfK8H2UovqPocdE4ihMm40m7yzb9TzQbkIuxfmTMVoyNHt1i5KjLZc6k/fb6R
         n4VSP07Bxy5aZNYpyF/SHAqOLfGd472OHG+d3BmtgrnzNqkL19+QNoHgxJC7/2ERCQRk
         MA4QylWJN4W/DwRWMCaG8DYWpRgxGCZjgOOqWFVNs0o97YEUyzWd1+61uP2uK9XwStKE
         7s+80ATtA2g4xXPlugrnjMrZS8TFf8KOb9Kn973Fom7pQ1djHy2fKW4Ob8mH+D7pa02v
         WEqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372987; x=1797977787;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CY0vnKhkRarywexlRGt6dCZQGHHnntvqoaLIKEupV6E=;
        b=NJPIFt88NMOF4AAeUj/3yRKHfBntIN7MFD7seBUANmDN0yKLJTN0H9Bw74e0ihzSux
         vBoWS6Stkw+D8kT0W/a9ZJNYJkCzLmygeGsTyUO1jKiKPxcRZiaRGFurJnee8Pdb0Oou
         a625p25wbN7JZLUNnh8qq5y9s5gPxDO827+FCe9tTRlxfbKDZkhPJDok+XuYRNscym4G
         x6UHNS6AOyoZpYZ3k4r9sHK9sv5z2WcyzIv/X1wqpG8Q+52XPb3TQGg+RC5u+3pzFjV2
         XYFzJOnc4TnXSI69eurGgwXJawn5kuFSpjGzuttJ1lcb7OLb+SQ7ofPKGRzRLSKBcWg+
         g0kA==
X-Forwarded-Encrypted: i=1; AL+hErHI55lGdSrL+I+Bi2ogBKjCdR56nbTOWzS3Qbl0AcYFP+BmT4zpRcnKoQdNqyXgLtJDIVMdx93yo2oMGWg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH18nZ5GNN9mOdQ1mFu0WhDRe+UY0R8RnNc51ytHy3XFobztI+Q
	KdoR9ZSDrpwUY57gt+akRu6Z+1EPaVjI68Q43JuMM1r8MTAcK+osA2hn0k7DyT3Nxc+XA2UIpRP
	ymaAnicpmQifQ3A==
X-Received: from dloo27-n1.prod.google.com ([2002:a05:7023:a5b:10b0:1b6:109:3d9e])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cbc5:10b0:1b5:58d:fd9b with SMTP id a92af1059eb24-1b8ee2cfebbmr141980c88.31.1797372986456;
 Tue, 15 Dec 2026 14:16:26 -0800 (PST)
Date: Tue, 15 Dec 2026 22:15:54 GMT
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
Message-ID: <1797372954.series_2_clk_ast2700.00.elbadrym@google.com>
Subject: [PATCH] clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock gate parents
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
on struct clk_hw_onecell_data. Reparent mac0clk-gate, mac1clk-gate, and
mac2clk-gate to SCU1_CLK_MACHCLK.

Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Notes (not for commit message):
- Cross-compiled cleanly on ARM64 (W=1 KCFLAGS="-Werror",
  CONFIG_UBSAN_BOUNDS=y) and boot-verified on an AST2700 QEMU model;
  clk_summary verification on physical AST2700 silicon against mainline
  HEAD has not yet been performed.
- Assisted by an AI coding tool (drafting and compile verification),
  reviewed and signed off by the author (per
  Documentation/process/coding-assistants.rst).

 drivers/clk/aspeed/clk-ast2700.c | 30 ++++++++++++++++++++++++++----
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-ast2700.c
index 62f490d9e..eb06a41bd 100644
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
@@ -877,6 +877,18 @@ static inline const struct clk_hw *get_parent_hw_or_null(struct clk_hw **hws, in
 		return hws[idx];
 }
 
+static struct clk_hw *
+ast2700_soc0_register_bclk_div(struct device *dev,
+			       struct ast2700_clk_ctrl *clk_ctrl,
+			       const struct clk_hw *mpll_hw)
+{
+	return clk_hw_register_divider_table_parent_hw(dev, "bclk", mpll_hw, 0,
+						       clk_ctrl->base + SCU0_CLK_SEL1,
+						       20, 3, 0,
+						       ast2700_clk_div_table2,
+						       &clk_ctrl->lock);
+}
+
 static int ast2700_soc_clk_probe(struct platform_device *pdev)
 {
 	const struct ast2700_clk_data *clk_data;
@@ -1004,7 +1016,17 @@ static int ast2700_soc_clk_probe(struct platform_device *pdev)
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

