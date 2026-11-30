Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F9C606A33B
	for <linux-aspeed@archiver.kernel.org>; Mon, 30 Nov 2026 07:25:10 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdFsc6NJ9z2yFb;
	Mon, 30 Nov 2026 18:25:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796023508;
	cv=none; b=XfVSu9cYgjb5KwsFUd44C3vZ7n3oGjBTrnrO2JDok7julxSluVy26SMx7V3ePPQviNcNyhIR6de8G6ifUFQLBHcz+dy3yjY9N+vvB2eREjj8j6zQ4ljs1zyCfaEYZEMJWNrBPBIinVyCAt9WZzy1Hl/CiJDKnpmEpDIwkLglsRygy1RjOoyv6r3VpC7ACM/cPBG2mvL+vSlfqmuIodnD1tpb+7XKRtsPN11E2/4TQzLx9dmh50a4SCCzEgn+wwi/9etWuL9gKIwxP4pYjZedQZVjxEq78tLGqMMClKGzIbxedyK2MJfikjyWrqXbGK5SLK2gLmqvDRNIr57bijKxnw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796023508; c=relaxed/relaxed;
	bh=rMG8CJsSKlqjS9AJV2B1defeoMtg7sU9cY6wJ8fpGtQ=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:References:
	 In-Reply-To:To:CC; b=cUdBEGaXV6A9oAuKgNKwwY6UVHkqbWueIK//jnX/M//Z9auYhDy5BlUPTDzlN1cawZeWDhv3nwB125BjZGxm8tsrAULpfGCsfJTbMmfuxbVTEII3mb8H01MDyKBskw5xbjXXLWzUWPtdHhX4MpQoPflzXGzaSxrA1uH78/Vw3OjCt0nsqIH7YPqywFtIOVZ0B7IJB8vpuHiVtiF7Sn/EadRAOqKsYl6ddRLXn+y0Z0w552LB2lH1BWAz0XiCHcCtFkyY3Yt7Vg4ye55Ly8Lum+8mW2ILn9Cn6KfjcTgat6MMnHhp8QBiqTX90FCLHBnphaUGFwFGVcDPbAjmWEhxXQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdFsb6wzjz2xNT
	for <linux-aspeed@lists.ozlabs.org>; Mon, 30 Nov 2026 18:25:07 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 30 Nov
 2026 15:24:46 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 30 Nov 2026 15:24:46 +0800
From: Ryan Chen <ryan_chen@aspeedtech.com>
Date: Mon, 30 Nov 2026 15:24:29 +0800
Subject: [PATCH v7 02/10] EDAC/aspeed: Replace regmap with direct register
 access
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
Message-ID: <20261130-edac-v7-2-3aaf6d243f07@aspeedtech.com>
References: <20261130-edac-v7-0-3aaf6d243f07@aspeedtech.com>
In-Reply-To: <20261130-edac-v7-0-3aaf6d243f07@aspeedtech.com>
To: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
	Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, Billy Tsai
	<billy_tsai@aspeedtech.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
	<linux-edac@vger.kernel.org>, Ryan Chen <ryan_chen@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796023486; l=7332;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=Wm6T869cVNvqbKKsQZQXnCiXa4kjh+3Ql4Bjfe2yPnE=;
 b=8HjnpXiutw8xADBTAJu2+Ayz6fw9OIk8I8jBJy0HGS8dRpowAzggBccbmI01hr2RzxxfzZzUb
 pQt9npQrT8PA+XDQ4P28zcjE+Rj97MW+lNmaMyA4iHSsLdiqt9CUve8
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The regmap doesn't do anything the driver couldn't do itself: it has no
cache, nothing else uses it, and the driver supplies its own read and
write functions anyway.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
 drivers/edac/aspeed_edac.c | 99 ++++++++++++++++------------------------------
 1 file changed, 33 insertions(+), 66 deletions(-)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index f0db0a221ce0..5bc5630b6c50 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -10,7 +10,7 @@
 #include <linux/module.h>
 #include <linux/of_address.h>
 #include <linux/platform_device.h>
-#include <linux/regmap.h>
+#include <linux/spinlock.h>
 #include "edac_module.h"
 
 #define DRV_NAME "aspeed-edac"
@@ -20,7 +20,6 @@
 #define ASPEED_MCR_INTR_CTRL   0x50 /* interrupt control/status register */
 #define ASPEED_MCR_ADDR_UNREC  0x58 /* address of first un-recoverable error */
 #define ASPEED_MCR_ADDR_REC    0x5c /* address of last recoverable error */
-#define ASPEED_MCR_LAST        ASPEED_MCR_ADDR_REC
 
 #define ASPEED_MCR_PROT_PASSWD          0xfc600309
 #define ASPEED_MCR_CONF_DRAM_TYPE       BIT(4)
@@ -31,58 +30,34 @@
 #define ASPEED_MCR_INTR_CTRL_ENABLE     (BIT(0) | BIT(1))
 
 struct aspeed_edac {
-	struct regmap *regmap;
+	void __iomem *regs;
+	/* serializes register updates */
+	spinlock_t lock;
 	int irq;
 };
 
-static int regmap_reg_write(void *context, unsigned int reg, unsigned int val)
+static void mcr_update_bits(struct aspeed_edac *priv, u32 reg, u32 mask,
+			    u32 val)
 {
-	void __iomem *regs = (void __iomem *)context;
+	unsigned long flags;
+	u32 tmp;
 
-	/* enable write to MCR register set */
-	writel(ASPEED_MCR_PROT_PASSWD, regs + ASPEED_MCR_PROT);
+	spin_lock_irqsave(&priv->lock, flags);
 
-	writel(val, regs + reg);
+	tmp = readl(priv->regs + reg);
+	tmp = (tmp & ~mask) | (val & mask);
 
-	/* disable write to MCR register set */
-	writel(~ASPEED_MCR_PROT_PASSWD, regs + ASPEED_MCR_PROT);
-
-	return 0;
-}
-
-static int regmap_reg_read(void *context, unsigned int reg, unsigned int *val)
-{
-	void __iomem *regs = (void __iomem *)context;
+	/* enable write to MCR register set */
+	writel(ASPEED_MCR_PROT_PASSWD, priv->regs + ASPEED_MCR_PROT);
 
-	*val = readl(regs + reg);
+	writel(tmp, priv->regs + reg);
 
-	return 0;
-}
+	/* disable write to MCR register set */
+	writel(~ASPEED_MCR_PROT_PASSWD, priv->regs + ASPEED_MCR_PROT);
 
-static bool regmap_is_volatile(struct device *dev, unsigned int reg)
-{
-	switch (reg) {
-	case ASPEED_MCR_PROT:
-	case ASPEED_MCR_INTR_CTRL:
-	case ASPEED_MCR_ADDR_UNREC:
-	case ASPEED_MCR_ADDR_REC:
-		return true;
-	default:
-		return false;
-	}
+	spin_unlock_irqrestore(&priv->lock, flags);
 }
 
-static const struct regmap_config aspeed_regmap_config = {
-	.reg_bits = 32,
-	.val_bits = 32,
-	.reg_stride = 4,
-	.max_register = ASPEED_MCR_LAST,
-	.reg_write = regmap_reg_write,
-	.reg_read = regmap_reg_read,
-	.volatile_reg = regmap_is_volatile,
-	.fast_io = true,
-};
-
 static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr)
 {
 	struct csrow_info *csrow = mci->csrows[0];
@@ -154,7 +129,7 @@ static irqreturn_t mcr_isr(int irq, void *arg)
 	u32 reg50, reg5c, reg58;
 	u8  rec_cnt, un_rec_cnt;
 
-	regmap_read(priv->regmap, ASPEED_MCR_INTR_CTRL, &reg50);
+	reg50 = readl(priv->regs + ASPEED_MCR_INTR_CTRL);
 	dev_dbg(mci->pdev, "received edac interrupt w/ mcr register 50: 0x%x\n",
 		reg50);
 
@@ -165,19 +140,18 @@ static irqreturn_t mcr_isr(int irq, void *arg)
 	dev_dbg(mci->pdev, "%d recoverable interrupts and %d unrecoverable interrupts\n",
 		rec_cnt, un_rec_cnt);
 
-	regmap_read(priv->regmap, ASPEED_MCR_ADDR_UNREC, &reg58);
+	reg58 = readl(priv->regs + ASPEED_MCR_ADDR_UNREC);
 	un_rec_addr = reg58;
 
-	regmap_read(priv->regmap, ASPEED_MCR_ADDR_REC, &reg5c);
+	reg5c = readl(priv->regs + ASPEED_MCR_ADDR_REC);
 	rec_addr = reg5c;
 
 	/* clear interrupt flags and error counters: */
-	regmap_update_bits(priv->regmap, ASPEED_MCR_INTR_CTRL,
-			   ASPEED_MCR_INTR_CTRL_CLEAR,
-			   ASPEED_MCR_INTR_CTRL_CLEAR);
+	mcr_update_bits(priv, ASPEED_MCR_INTR_CTRL,
+			ASPEED_MCR_INTR_CTRL_CLEAR, ASPEED_MCR_INTR_CTRL_CLEAR);
 
-	regmap_update_bits(priv->regmap, ASPEED_MCR_INTR_CTRL,
-			   ASPEED_MCR_INTR_CTRL_CLEAR, 0);
+	mcr_update_bits(priv, ASPEED_MCR_INTR_CTRL,
+			ASPEED_MCR_INTR_CTRL_CLEAR, 0);
 
 	/* process recoverable and unrecoverable errors */
 	count_rec(mci, rec_cnt, rec_addr);
@@ -186,7 +160,7 @@ static irqreturn_t mcr_isr(int irq, void *arg)
 	if (!rec_cnt && !un_rec_cnt)
 		dev_dbg(mci->pdev, "received edac interrupt, but did not find any ECC counters\n");
 
-	regmap_read(priv->regmap, ASPEED_MCR_INTR_CTRL, &reg50);
+	reg50 = readl(priv->regs + ASPEED_MCR_INTR_CTRL);
 	dev_dbg(mci->pdev, "edac interrupt handled. mcr reg 50 is now: 0x%x\n",
 		reg50);
 
@@ -213,9 +187,8 @@ static int config_irq(void *ctx, struct platform_device *pdev)
 	priv->irq = irq;
 
 	/* enable interrupts */
-	regmap_update_bits(priv->regmap, ASPEED_MCR_INTR_CTRL,
-			   ASPEED_MCR_INTR_CTRL_ENABLE,
-			   ASPEED_MCR_INTR_CTRL_ENABLE);
+	mcr_update_bits(priv, ASPEED_MCR_INTR_CTRL, ASPEED_MCR_INTR_CTRL_ENABLE,
+			ASPEED_MCR_INTR_CTRL_ENABLE);
 
 	return 0;
 }
@@ -254,7 +227,7 @@ static int init_csrows(struct mem_ctl_info *mci)
 	nr_pages = resource_size(&r) >> PAGE_SHIFT;
 	csrow->last_page = csrow->first_page + nr_pages - 1;
 
-	regmap_read(priv->regmap, ASPEED_MCR_CONF, &reg04);
+	reg04 = readl(priv->regs + ASPEED_MCR_CONF);
 	dram_type = (reg04 & ASPEED_MCR_CONF_DRAM_TYPE) ? MEM_DDR4 : MEM_DDR3;
 
 	dimm = csrow->channels[0]->dimm;
@@ -271,11 +244,9 @@ static int init_csrows(struct mem_ctl_info *mci)
 
 static int aspeed_probe(struct platform_device *pdev)
 {
-	struct device *dev = &pdev->dev;
 	struct edac_mc_layer layers[2];
 	struct aspeed_edac *priv;
 	struct mem_ctl_info *mci;
-	struct regmap *regmap;
 	void __iomem *regs;
 	u32 reg04;
 	int rc;
@@ -284,13 +255,8 @@ static int aspeed_probe(struct platform_device *pdev)
 	if (IS_ERR(regs))
 		return PTR_ERR(regs);
 
-	regmap = devm_regmap_init(dev, NULL, (__force void *)regs,
-				  &aspeed_regmap_config);
-	if (IS_ERR(regmap))
-		return PTR_ERR(regmap);
-
 	/* bail out if ECC mode is not configured */
-	regmap_read(regmap, ASPEED_MCR_CONF, &reg04);
+	reg04 = readl(regs + ASPEED_MCR_CONF);
 	if (!(reg04 & ASPEED_MCR_CONF_ECC)) {
 		dev_err(&pdev->dev, "ECC mode is not configured in u-boot\n");
 		return -EPERM;
@@ -311,7 +277,8 @@ static int aspeed_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	priv = mci->pvt_info;
-	priv->regmap = regmap;
+	priv->regs = regs;
+	spin_lock_init(&priv->lock);
 
 	mci->pdev = &pdev->dev;
 	mci->mtype_cap = MEM_FLAG_DDR3 | MEM_FLAG_DDR4;
@@ -360,8 +327,8 @@ static void aspeed_remove(struct platform_device *pdev)
 	struct aspeed_edac *priv = mci->pvt_info;
 
 	/* disable interrupts */
-	regmap_update_bits(priv->regmap, ASPEED_MCR_INTR_CTRL,
-			   ASPEED_MCR_INTR_CTRL_ENABLE, 0);
+	mcr_update_bits(priv, ASPEED_MCR_INTR_CTRL,
+			ASPEED_MCR_INTR_CTRL_ENABLE, 0);
 
 	free_irq(priv->irq, mci);
 

-- 
2.34.1


