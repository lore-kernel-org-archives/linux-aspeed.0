Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1319606A322
	for <linux-aspeed@archiver.kernel.org>; Sat,  5 Dec 2026 00:54:06 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jh8y41rqFz2yrN;
	Sat, 05 Dec 2026 11:54:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796432044;
	cv=none; b=jCt3AuS5dcJ+lS8NIBAHlWkJ3O3xFvrEEeep4Xvqyk0Y5kOShkmjbbrCLESGpU926Ce0Jm3L+AeUWnGWmchrVXTfCrBC1eb18MOw86pzzcOSULuZNOpeSggUCF0fCZslMtWAYCT9B25XrHO9t+kapEjsMkhbPAdOcfw6H59C+MZzn2NbQkKbZQ4LJa/Agr0OGp6pPAmFcL/S3U0ICG6zal7hSSuR/FkaJ0zlnWqa9Q/+cf2R4Qk2e4rtbnzgEzr933iCEbzUP1CkkO2Jj96XkOR1l6/o9L1IiNDqBF73Eu0ZdCN7tSlkvqH++oS0mDg+UtmW78Vvkci5hwqU8T2cTw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796432044; c=relaxed/relaxed;
	bh=y0gaEvferKQJh871nOt7/H1lddKgksCnZwfhpVj9038=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:References:
	 In-Reply-To:To:CC; b=gCu6bZ+pvnNoVQDEVZheJVseVSP6JxMqhJ/GFCHtf4xZjsV3i3vzogTior4p6EaETbHx0auLKg6P5AC4yxyVlQeZ/dVGdMOLeQA/CACDPZhxu0RcYskxLb8vxaf4WhBlnVFnPAUR6aCVMduKvYFT43+DQ+kdynlT26DB0RRB7U/PuyoZFHgYDiPa9idAbPfba73Lxo0U9Nqiz/MM0y6OxXRwQPhv2W88oZZW4T6fUAUzS05SQvuAyul0X3cnORQ8r4IpQLoThPdZQAIIpZUs22EKbVffYazFkmnyuzyKb4sTzOrTq+/LmX29rOhBdQNn1qbzUNw+4X2/kK78MJOoEA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jh8y33gV2z2yMk
	for <linux-aspeed@lists.ozlabs.org>; Sat, 05 Dec 2026 11:54:03 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Sat, 5 Dec
 2026 08:53:35 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Sat, 5 Dec 2026 08:53:35 +0800
From: Ryan Chen <ryan_chen@aspeedtech.com>
Date: Sat, 5 Dec 2026 08:53:41 +0800
Subject: [PATCH v8 09/10] EDAC/aspeed: Add AST2700 support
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
Message-ID: <20261205-edac-v8-9-8a27981a6053@aspeedtech.com>
References: <20261205-edac-v8-0-8a27981a6053@aspeedtech.com>
In-Reply-To: <20261205-edac-v8-0-8a27981a6053@aspeedtech.com>
To: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
	Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, Billy Tsai
	<billy_tsai@aspeedtech.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
	<linux-edac@vger.kernel.org>, Ryan Chen <ryan_chen@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796432014; l=4676;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=J1bCRQgN5ccNBBbFV8OqUpLJBJfKqEo6f+d9zq0XQSA=;
 b=WhghplDI1izlrsrctVV+Yzu5qSJfFO/SBGJEXRgWgtQS6v0c3FRFjhytbN4qWOLofGq7Glg9P
 aZvayzNEmv8BT8cw6t78MhMFPptmo9yXYJhZdEpxd4oTP0oA8t+r6R5
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the memory controller in the Aspeed AST2700.

When corrected and uncorrected errors are pending at the same time,
give the failure address to the uncorrected ones, since they matter
more.

Unmask only the ECC interrupts and mask everything else, rather than
trust whatever mask was left set, since the driver doesn't handle the
other events on that line.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
Tested on an AST2700 by injecting a correctable error with the memory
controller's error injection; the failure address is above 4 GiB:

  # mw 12c00000 1688a8a8; mw 12c00080 31
  EDAC MC0: 1 CE on mc#0csrow#0channel#0 (csrow:0 channel:0 page:0x40ac10 offset:0xb10 grain:16 syndrome:0x0)
---
 drivers/edac/aspeed_edac.c | 80 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index 4435820b2091..12c7d770afa6 100644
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
@@ -198,6 +215,58 @@ static void ast2400_set_irq(struct driver_priv *priv, bool enable)
 			enable ? ASPEED_MCR_INTR_CTRL_ENABLE : 0);
 }
 
+static irqreturn_t ast2700_irq_handler(int irq, void *arg)
+{
+	struct mem_ctl_info *mci = arg;
+	struct driver_priv *priv = mci->pvt_info;
+	u32 int_sts, ecc_sts, fail_addr;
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
+	/* clear only the ECC interrupts */
+	writel(int_sts & AST2700_INT_ECC, priv->regs + AST2700_INT_CLR);
+
+	rec_cnt = FIELD_GET(AST2700_ECC_REC_CNT, ecc_sts);
+	un_rec_cnt = FIELD_GET(AST2700_ECC_UNREC_CNT, ecc_sts);
+
+	/* the register holds address bits [35:4], in units of 16 bytes */
+	addr = (phys_addr_t)fail_addr << 4;
+
+	/*
+	 * Only the address of the latest failure is recorded, shared by both
+	 * error types. When both occurred, attribute it to the uncorrectable
+	 * errors and report the corrected ones without an address.
+	 */
+	if (un_rec_cnt) {
+		count_un_rec(mci, un_rec_cnt, addr, true);
+		count_rec(mci, rec_cnt, 0, false);
+	} else if (rec_cnt) {
+		count_rec(mci, rec_cnt, addr, true);
+	} else {
+		dev_dbg_ratelimited(mci->pdev, "received interrupt with no ECC counters set\n");
+	}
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
@@ -398,10 +467,21 @@ static const struct aspeed_mc ast2600_mc = {
 	.set_irq = ast2400_set_irq,
 };
 
+static const struct aspeed_mc ast2700_mc = {
+	.conf_reg = AST2700_MCFG,
+	.conf_ecc = AST2700_MCFG_ECC,
+	.conf_dram_type = AST2700_MCFG_DRAM_TYPE,
+	.dram_type = { MEM_DDR4, MEM_DDR5 },
+	.mtype_cap = MEM_FLAG_DDR4 | MEM_FLAG_DDR5,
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


