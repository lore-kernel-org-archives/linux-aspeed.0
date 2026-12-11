Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57FE606A329
	for <linux-aspeed@archiver.kernel.org>; Fri, 11 Dec 2026 03:06:44 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlvcJ1vG9z2yjV;
	Fri, 11 Dec 2026 14:06:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796958400;
	cv=none; b=eWh5x0oZ4MxgxlAUGVUHKf3b/2wOBxdRgnt1ovv6r2WsWIX+CKtAFOsr+3TNBuwGWaZHt5552RcbzHYWiVM105LAkVCfKJcYVJfNB8+U9cG1KuZCzpl4mk0rQJ8gdumyEGkGOFibjpZj27cN1zoVibUs/mPP2Ni6+SlzcyfRCakLhjU1ZPNm89SNRJfIrR1eCEN9RQt5/0zJK4F7uWjFcZsM+mRYfp63yqnWdlE82BF9VbJrB25b1kk+tWTi5mUn5QlIFwEyDAlQW9AHJkjrTpfvUX6YVVxfK7TVwqWmlP9WTgPBRGJ9JZhXDhFjyq+hA+F6n7AhLS7AuFPpScdALQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796958400; c=relaxed/relaxed;
	bh=DtcaJ39KJNY+cwpvsiAVGDf4kGdBovDo2fhVTJu4Hik=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:References:
	 In-Reply-To:To:CC; b=YLJiDPE2DaWzqrSRmzB3hJC6E01y0zMY7Fv8ZCfH3WL/nFoe5nGxKefylgFVhd3wLfucakZqkRSAMilLgXaIsMazv4AZ8TP05IF8larvsf/nOgvuJlFaDhG6bQ0a9Mudnajj0c4TpXBQTajHTZbVmpinbs9H7O+irOc1tazDbdilELKj0M2Wl8+EziuGs/4YMcI0dsDa80/Ok8sjbuSi6Nf3hlAVLRArloZvJ0WR5Idh8Ch1qJPz1fooM2V9RNwKiuaHs8EUhP4G81jRM27YAmlIwZ/X3c6rtSnofgKJqojA/j62YIrQa3rHfGkHBSNuiDZq0y68bDFm9yNmAcDoUw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlvcH4Pf3z2ykn
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 14:06:39 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Fri, 11 Dec
 2026 11:06:15 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Fri, 11 Dec 2026 11:06:15 +0800
From: Ryan Chen <ryan_chen@aspeedtech.com>
Date: Fri, 11 Dec 2026 11:06:21 +0800
Subject: [PATCH v9 09/10] EDAC/aspeed: Add AST2700 support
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
Message-ID: <20261211-edac-v9-9-c8fa9101bb42@aspeedtech.com>
References: <20261211-edac-v9-0-c8fa9101bb42@aspeedtech.com>
In-Reply-To: <20261211-edac-v9-0-c8fa9101bb42@aspeedtech.com>
To: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
	Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, Billy Tsai
	<billy_tsai@aspeedtech.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
	<linux-edac@vger.kernel.org>, Ryan Chen <ryan_chen@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796958374; l=4802;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=ecVjVAtQMXe1svkzTqqNCbudSdwoAYNTp4mKSyN2rC4=;
 b=3+sKHWZ/vgzZ2+W2GJBjhCCUAFodvMEG8jl6SrOGtsxitqujSDghPomS3levqZnFNE8QJR9tk
 VBhIQ/QKy7pAtwNc/am4yg48HrDcDyF258JbNEAGvhk7Vok4eP8IoXl
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the memory controller in the Aspeed AST2700.

Unmask only the ECC interrupts and mask everything else, rather than
trust whatever mask was left set, since the driver doesn't handle the
other events on that line.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
Changes in v9:
- Report errors through count_errors() and mark the AST2700 as having a
  single address register.
- Also clear the interrupt of every error whose counter is non-zero, so
  that an error counted after the status was read isn't reported twice,
  as reported by Sashiko.
- Retest and update the log below.

Tested on an AST2700 by injecting a correctable error with the memory
controller's error injection; the failure address is above 4 GiB:

  # mw 12c00000 1688a8a8; mw 12c00080 31
  EDAC MC0: 1 CE on mc#0csrow#0channel#0 (csrow:0 channel:0 page:0x406043 offset:0x510 grain:16 syndrome:0x0)

Each injected error raised one interrupt and was reported once, and
the interrupt status and error counters read back as zero afterwards.
---
 drivers/edac/aspeed_edac.c | 76 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index 94aa0f9ffff9..5642f3ebcea1 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -3,6 +3,7 @@
  * Copyright 2018, 2019 Cisco Systems
  */
 
+#include <linux/bitfield.h>
 #include <linux/edac.h>
 #include <linux/init.h>
 #include <linux/interrupt.h>
@@ -30,6 +31,22 @@
 #define ASPEED_MCR_INTR_CTRL_CNT_UNREC  GENMASK(15, 12)
 #define ASPEED_MCR_INTR_CTRL_ENABLE     (BIT(0) | BIT(1))
 
+#define AST2700_INT_STS			0x04
+#define AST2700_INT_CLR			0x08
+#define AST2700_INT_MASK		0x0c
+#define   AST2700_INT_ECC_RECOVERABLE	BIT(5)
+#define   AST2700_INT_ECC_UNRECOVERABLE	BIT(4)
+#define   AST2700_INT_ECC		(AST2700_INT_ECC_RECOVERABLE | \
+					 AST2700_INT_ECC_UNRECOVERABLE)
+#define   AST2700_INT_ALL		GENMASK(16, 0)
+#define AST2700_MCFG			0x10
+#define   AST2700_MCFG_ECC		BIT(6)
+#define   AST2700_MCFG_DRAM_TYPE	BIT(0) /* 0=DDR4, 1=DDR5 */
+#define AST2700_ECC_STS			0x78
+#define   AST2700_ECC_REC_CNT		GENMASK(15, 8)
+#define   AST2700_ECC_UNREC_CNT		GENMASK(7, 0)
+#define AST2700_ECC_FAIL_ADDR		0x7c
+
 struct driver_priv;
 
 struct aspeed_mc {
@@ -214,6 +231,53 @@ static void ast2400_set_irq(struct driver_priv *priv, bool enable)
 			enable ? ASPEED_MCR_INTR_CTRL_ENABLE : 0);
 }
 
+static irqreturn_t ast2700_irq_handler(int irq, void *arg)
+{
+	struct mem_ctl_info *mci = arg;
+	struct driver_priv *priv = mci->pvt_info;
+	u32 int_sts, ecc_sts, fail_addr, clr;
+	u8 rec_cnt, un_rec_cnt;
+	phys_addr_t addr;
+
+	int_sts = readl(priv->regs + AST2700_INT_STS);
+	if (!(int_sts & AST2700_INT_ECC))
+		return IRQ_NONE;
+
+	ecc_sts = readl(priv->regs + AST2700_ECC_STS);
+	fail_addr = readl(priv->regs + AST2700_ECC_FAIL_ADDR);
+
+	rec_cnt = FIELD_GET(AST2700_ECC_REC_CNT, ecc_sts);
+	un_rec_cnt = FIELD_GET(AST2700_ECC_UNREC_CNT, ecc_sts);
+
+	clr = int_sts & AST2700_INT_ECC;
+	if (rec_cnt)
+		clr |= AST2700_INT_ECC_RECOVERABLE;
+	if (un_rec_cnt)
+		clr |= AST2700_INT_ECC_UNRECOVERABLE;
+	writel(clr, priv->regs + AST2700_INT_CLR);
+
+	/* the register holds address bits [35:4], in units of 16 bytes */
+	addr = (phys_addr_t)fail_addr << 4;
+
+	count_errors(mci, rec_cnt, addr, un_rec_cnt, addr);
+
+	if (!rec_cnt && !un_rec_cnt)
+		dev_dbg_ratelimited(mci->pdev, "received interrupt with no ECC counters set\n");
+
+	return IRQ_HANDLED;
+}
+
+static void ast2700_set_irq(struct driver_priv *priv, bool enable)
+{
+	u32 val = AST2700_INT_ALL;
+
+	/* interrupts are enabled by clearing their mask bits */
+	if (enable)
+		val &= ~AST2700_INT_ECC;
+
+	writel(val, priv->regs + AST2700_INT_MASK);
+}
+
 static int config_irq(void *ctx, struct platform_device *pdev)
 {
 	struct mem_ctl_info *mci = ctx;
@@ -414,10 +478,22 @@ static const struct aspeed_mc ast2600_mc = {
 	.set_irq = ast2400_set_irq,
 };
 
+static const struct aspeed_mc ast2700_mc = {
+	.conf_reg = AST2700_MCFG,
+	.conf_ecc = AST2700_MCFG_ECC,
+	.conf_dram_type = AST2700_MCFG_DRAM_TYPE,
+	.dram_type = { MEM_DDR4, MEM_DDR5 },
+	.mtype_cap = MEM_FLAG_DDR4 | MEM_FLAG_DDR5,
+	.single_addr_reg = true,
+	.irq_handler = ast2700_irq_handler,
+	.set_irq = ast2700_set_irq,
+};
+
 static const struct of_device_id aspeed_of_match[] = {
 	{ .compatible = "aspeed,ast2400-sdram-edac", .data = &ast2400_mc },
 	{ .compatible = "aspeed,ast2500-sdram-edac", .data = &ast2400_mc },
 	{ .compatible = "aspeed,ast2600-sdram-edac", .data = &ast2600_mc },
+	{ .compatible = "aspeed,ast2700-sdram-edac", .data = &ast2700_mc },
 	{},
 };
 

-- 
2.34.1


