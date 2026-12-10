Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 089FF606A325
	for <linux-aspeed@archiver.kernel.org>; Thu, 10 Dec 2026 13:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Yd1VNORr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlY1J4SZ0z2yXj;
	Fri, 11 Dec 2026 00:08:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796908116;
	cv=none; b=T/yO+awrRH+2WovfCljv9BXnemT26SWvmF+H1qlZpCnfPwU5c2e0Z4i9YWOloLGBFxrfQAAT3N0fiBSsEzEg4D3lnT2ZOO+BC0n66a16kjm9sa1GPm6C6EexrSblIUqqJoo9K3qaFC0uCejJXbNJV8uV2ctnNVFMmnbMCKhoPwQRlBmycVS/5dV66Omr2fbrKQDoh9Bq79DbaiHRlus6EHvCWnyWRzAMsRebW7ESyLLxvjocwtvbmG8tcf24nIi8sFCTLGuVIJVADIyjVP4HcWKux3mgI4iB+W8KWiVr2b9QPKDiusCqr0URPPkBg7R7XR2VFVLl6QlZgGjsvwCX1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796908116; c=relaxed/relaxed;
	bh=oVgsVTZ4nLUvzg2aZCj1grq67aw3hi5Cf6rGfTlgkeU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=A/59qrBKJp4LSDdAwjdSgM7X/2xaiVNvyWplkW57fD0mNBK1BngaoZETkdIW292V0nZL1HAoZlwsH1OTmWLCaP7ZVQh/Orp9zhKSMa0q/wPn3ogTDFtqRhGHRpJ4qol4iLl+SyAYMN2CEqd6oY7PHq22zy+NDOFFFxIhP4IZURHQmKCvcGIieZPbhxpzVMc9fFzzvgiqpExIz0e5Do2VJBZMg6+Y/efwwTxcLv4gB+7bsW8k/2Cj4jEyzrOAMtcGGBl1ZJdZqJ35f1UEIpTF8tKOFvrcBmvtsGRazYzdlky4DRiYsg8i0c8TaxpXSJgD87NrkrHtKereafUZBJEusQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn; dkim=pass (1024-bit key; unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Yd1VNORr; dkim-atps=neutral; spf=pass (client-ip=45.254.49.197; helo=mail-m49197.qiye.163.com; envelope-from=liguangshuo@mail.sdu.edu.cn; receiver=lists.ozlabs.org) smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Yd1VNORr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=mail.sdu.edu.cn (client-ip=45.254.49.197; helo=mail-m49197.qiye.163.com; envelope-from=liguangshuo@mail.sdu.edu.cn; receiver=lists.ozlabs.org)
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlY1D2v6Rz2yhY
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 00:08:30 +1100 (AEDT)
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707723592;
	Thu, 10 Dec 2026 21:08:23 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: ryan_chen@aspeedtech.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	joel@jms.id.au,
	andrew@codeconstruct.com.au
Cc: billy_tsai@aspeedtech.com,
	linux-clk@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	masneyb@kernel.org
Subject: [PATCH v2 2/2] clk: aspeed: Manage AST2700 gate and divider clocks
Date: Thu, 10 Dec 2026 21:08:20 +0800
Message-ID: <20261210130820.210112-3-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210130820.210112-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210130820.210112-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa26011b92b03a1kunm81d65da99477b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGRgaVk0ZGB5PSRhJTEkfQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Yd1VNORrUJDEdrwCaOCHkCeogG6qIlUe9iXmFyhQzhkiEsYZm+tqc2FXYZ+rEFCut1XPycUn0jE672TqPb70vorOC9SJ1Tj7YmUz2DjdeVM+DXDqmQTMdKyFRqmMB9bwYBtDcT2/bV48OtkotYyhmP7a5HmeqqU7oe6RZ33Fhfg=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=oVgsVTZ4nLUvzg2aZCj1grq67aw3hi5Cf6rGfTlgkeU=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AST2700 driver registers the custom gates and table dividers without
arranging cleanup. They can outlive the register mapping and lock that
they use on probe failure or unbind.

Use managed registration for both clock types and allocate the gate
alongside its registration.

This issue was found by our static analysis tool under development.

Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/clk/aspeed/clk-ast2700.c | 30 +++++++++++++-----------------
 1 file changed, 13 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-ast2700.c
index 62f490d9e188..963cc271ebd8 100644
--- a/drivers/clk/aspeed/clk-ast2700.c
+++ b/drivers/clk/aspeed/clk-ast2700.c
@@ -826,10 +826,9 @@ static struct clk_hw *ast2700_clk_hw_register_gate(struct device *dev, const cha
 {
 	struct clk_init_data init = {};
 	struct clk_gate *gate;
-	struct clk_hw *hw;
-	int ret = -EINVAL;
+	int ret;
 
-	gate = kzalloc_obj(*gate);
+	gate = devm_kzalloc_obj(dev, *gate);
 	if (!gate)
 		return ERR_PTR(-ENOMEM);
 
@@ -847,14 +846,11 @@ static struct clk_hw *ast2700_clk_hw_register_gate(struct device *dev, const cha
 	gate->lock = lock;
 	gate->hw.init = &init;
 
-	hw = &gate->hw;
-	ret = clk_hw_register(dev, hw);
-	if (ret) {
-		kfree(gate);
-		hw = ERR_PTR(ret);
-	}
+	ret = devm_clk_hw_register(dev, &gate->hw);
+	if (ret)
+		return ERR_PTR(ret);
 
-	return hw;
+	return &gate->hw;
 }
 
 static void ast2700_soc1_configure_i3c_clk(struct ast2700_clk_ctrl *clk_ctrl)
@@ -994,13 +990,13 @@ static int ast2700_soc_clk_probe(struct platform_device *pdev)
 
 			reg = clk_ctrl->base + divider->reg;
 			phw = hws[divider->parent_id];
-			hws[id] = clk_hw_register_divider_table_parent_hw(dev, clk->name,
-									  phw,
-									  0, reg,
-									  divider->bit_shift,
-									  divider->bit_width, 0,
-									  divider->div_table,
-									  &clk_ctrl->lock);
+			hws[id] = devm_clk_hw_register_divider_table_parent_hw(dev, clk->name, phw,
+									       0, reg,
+									       divider->bit_shift,
+									       divider->bit_width,
+									       0,
+									       divider->div_table,
+									       &clk_ctrl->lock);
 		} else if (clk->type == CLK_GATE_ASPEED) {
 			const struct ast2700_clk_gate_data *gate = &clk->data.gate;
 

