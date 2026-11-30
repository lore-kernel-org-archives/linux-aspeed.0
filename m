Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2501A606A699
	for <linux-aspeed@archiver.kernel.org>; Mon, 30 Nov 2026 07:25:09 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdFsb5hHjz2y1Y;
	Mon, 30 Nov 2026 18:25:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796023507;
	cv=none; b=VG9q8gdmnv7vY1Qn+uZ88VyYDgbJBoUJYc4jBemxPLwe5Rp9QuZzGQFDCszefbIfydqp3TBUSbi863koJK1Tb0ITvSue1gXfaxvBdjvbFp9oxRtlW6oQriXu5T2p531IizwzSshq0/HWSHW8MSmgxPPtsAXTG/JmgPzsURI+dUy54sPMZLsqoB3OFyn7RWbeKsEckQE91WFohGhyRM2+dxmkbeAOXLuts26e4UeQjXBwZihQQvfiWkGgaUzmBlr7MB7aBZlgQa5SaN6YdCPQZDgywaqMlS7shiCHbSQvkO7RKPPr4qXLUAtDc/4zZ/kV/UFVPaHdotBBJqKh+ySkHw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796023507; c=relaxed/relaxed;
	bh=2JJPUPIQw7iYYW1QIajBREv24QwWsfmw/qNCSYmYESE=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:References:
	 In-Reply-To:To:CC; b=OcsLtfpPlEP/ZkxM9IOrBlsL94lgZNon5SEZCsq84X+d5dNVfmcHlbHMS+de1m+/oOs0tkPoPdvYNchAftV/WJW18dCt8jVJtXKoLS23E1FYVQ2G0e0qgtZJKzov5CnaPQbI2fz96Ew2Ax8A3B9ikjllkakFHB+/+TQLZDWWdSyfkUCdPiaFSF/EKKAAl2aWrrlrrlkX+Cu/EICFsoElP9tJO4iV4fWHWlb/76BaBvhBvEwJvMNN9NvrmHFfxQzc7t20ZnYT89O8oQuOv6a4pv5Q6oBpCqu8esO8V8yubVZ2C4gIf9vnwE1VJ1Ezx1Fmry8frd73e1aLh5BwhfO2BA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdFsZ4B1Jz2xNT
	for <linux-aspeed@lists.ozlabs.org>; Mon, 30 Nov 2026 18:25:06 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 30 Nov
 2026 15:24:46 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 30 Nov 2026 15:24:46 +0800
From: Ryan Chen <ryan_chen@aspeedtech.com>
Date: Mon, 30 Nov 2026 15:24:28 +0800
Subject: [PATCH v7 01/10] EDAC/aspeed: Stop keeping driver state in global
 variables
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
Message-ID: <20261130-edac-v7-1-3aaf6d243f07@aspeedtech.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796023486; l=6172;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=SeR6Mxq+DaMJghqp8k79Z6/FxU8dHx3J1kvnuOlS+T4=;
 b=AiNVMISBwldjHTJJG85KfAviH6igBMhKDvdqWlG0ysHGCPBcMI8i7eR3ciGDl6vHVtlFJkJ+6
 Oed2oasvI81Ay8f7RUGawloJFYkei9pTPGmi5fN4Hnei6GEx01w3Nwz
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The register map and the interrupt number are global variables. The
following changes need to keep more state for the device, such as a
lock and the chip type, and adding more globals for that is not the
right way.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
 drivers/edac/aspeed_edac.c | 50 ++++++++++++++++++++++++++++------------------
 1 file changed, 31 insertions(+), 19 deletions(-)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index 610da8aa2a22..f0db0a221ce0 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -30,8 +30,10 @@
 #define ASPEED_MCR_INTR_CTRL_CNT_UNREC  GENMASK(15, 12)
 #define ASPEED_MCR_INTR_CTRL_ENABLE     (BIT(0) | BIT(1))
 
-static struct regmap *aspeed_regmap;
-static int aspeed_irq;
+struct aspeed_edac {
+	struct regmap *regmap;
+	int irq;
+};
 
 static int regmap_reg_write(void *context, unsigned int reg, unsigned int val)
 {
@@ -147,11 +149,12 @@ static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt,
 static irqreturn_t mcr_isr(int irq, void *arg)
 {
 	struct mem_ctl_info *mci = arg;
+	struct aspeed_edac *priv = mci->pvt_info;
 	u32 rec_addr, un_rec_addr;
 	u32 reg50, reg5c, reg58;
 	u8  rec_cnt, un_rec_cnt;
 
-	regmap_read(aspeed_regmap, ASPEED_MCR_INTR_CTRL, &reg50);
+	regmap_read(priv->regmap, ASPEED_MCR_INTR_CTRL, &reg50);
 	dev_dbg(mci->pdev, "received edac interrupt w/ mcr register 50: 0x%x\n",
 		reg50);
 
@@ -162,18 +165,18 @@ static irqreturn_t mcr_isr(int irq, void *arg)
 	dev_dbg(mci->pdev, "%d recoverable interrupts and %d unrecoverable interrupts\n",
 		rec_cnt, un_rec_cnt);
 
-	regmap_read(aspeed_regmap, ASPEED_MCR_ADDR_UNREC, &reg58);
+	regmap_read(priv->regmap, ASPEED_MCR_ADDR_UNREC, &reg58);
 	un_rec_addr = reg58;
 
-	regmap_read(aspeed_regmap, ASPEED_MCR_ADDR_REC, &reg5c);
+	regmap_read(priv->regmap, ASPEED_MCR_ADDR_REC, &reg5c);
 	rec_addr = reg5c;
 
 	/* clear interrupt flags and error counters: */
-	regmap_update_bits(aspeed_regmap, ASPEED_MCR_INTR_CTRL,
+	regmap_update_bits(priv->regmap, ASPEED_MCR_INTR_CTRL,
 			   ASPEED_MCR_INTR_CTRL_CLEAR,
 			   ASPEED_MCR_INTR_CTRL_CLEAR);
 
-	regmap_update_bits(aspeed_regmap, ASPEED_MCR_INTR_CTRL,
+	regmap_update_bits(priv->regmap, ASPEED_MCR_INTR_CTRL,
 			   ASPEED_MCR_INTR_CTRL_CLEAR, 0);
 
 	/* process recoverable and unrecoverable errors */
@@ -183,7 +186,7 @@ static irqreturn_t mcr_isr(int irq, void *arg)
 	if (!rec_cnt && !un_rec_cnt)
 		dev_dbg(mci->pdev, "received edac interrupt, but did not find any ECC counters\n");
 
-	regmap_read(aspeed_regmap, ASPEED_MCR_INTR_CTRL, &reg50);
+	regmap_read(priv->regmap, ASPEED_MCR_INTR_CTRL, &reg50);
 	dev_dbg(mci->pdev, "edac interrupt handled. mcr reg 50 is now: 0x%x\n",
 		reg50);
 
@@ -192,6 +195,8 @@ static irqreturn_t mcr_isr(int irq, void *arg)
 
 static int config_irq(void *ctx, struct platform_device *pdev)
 {
+	struct mem_ctl_info *mci = ctx;
+	struct aspeed_edac *priv = mci->pvt_info;
 	int irq;
 	int rc;
 
@@ -205,10 +210,10 @@ static int config_irq(void *ctx, struct platform_device *pdev)
 	if (rc)
 		return rc;
 
-	aspeed_irq = irq;
+	priv->irq = irq;
 
 	/* enable interrupts */
-	regmap_update_bits(aspeed_regmap, ASPEED_MCR_INTR_CTRL,
+	regmap_update_bits(priv->regmap, ASPEED_MCR_INTR_CTRL,
 			   ASPEED_MCR_INTR_CTRL_ENABLE,
 			   ASPEED_MCR_INTR_CTRL_ENABLE);
 
@@ -217,6 +222,7 @@ static int config_irq(void *ctx, struct platform_device *pdev)
 
 static int init_csrows(struct mem_ctl_info *mci)
 {
+	struct aspeed_edac *priv = mci->pvt_info;
 	struct csrow_info *csrow = mci->csrows[0];
 	u32 nr_pages, dram_type;
 	struct dimm_info *dimm;
@@ -248,7 +254,7 @@ static int init_csrows(struct mem_ctl_info *mci)
 	nr_pages = resource_size(&r) >> PAGE_SHIFT;
 	csrow->last_page = csrow->first_page + nr_pages - 1;
 
-	regmap_read(aspeed_regmap, ASPEED_MCR_CONF, &reg04);
+	regmap_read(priv->regmap, ASPEED_MCR_CONF, &reg04);
 	dram_type = (reg04 & ASPEED_MCR_CONF_DRAM_TYPE) ? MEM_DDR4 : MEM_DDR3;
 
 	dimm = csrow->channels[0]->dimm;
@@ -267,7 +273,9 @@ static int aspeed_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct edac_mc_layer layers[2];
+	struct aspeed_edac *priv;
 	struct mem_ctl_info *mci;
+	struct regmap *regmap;
 	void __iomem *regs;
 	u32 reg04;
 	int rc;
@@ -276,13 +284,13 @@ static int aspeed_probe(struct platform_device *pdev)
 	if (IS_ERR(regs))
 		return PTR_ERR(regs);
 
-	aspeed_regmap = devm_regmap_init(dev, NULL, (__force void *)regs,
-					 &aspeed_regmap_config);
-	if (IS_ERR(aspeed_regmap))
-		return PTR_ERR(aspeed_regmap);
+	regmap = devm_regmap_init(dev, NULL, (__force void *)regs,
+				  &aspeed_regmap_config);
+	if (IS_ERR(regmap))
+		return PTR_ERR(regmap);
 
 	/* bail out if ECC mode is not configured */
-	regmap_read(aspeed_regmap, ASPEED_MCR_CONF, &reg04);
+	regmap_read(regmap, ASPEED_MCR_CONF, &reg04);
 	if (!(reg04 & ASPEED_MCR_CONF_ECC)) {
 		dev_err(&pdev->dev, "ECC mode is not configured in u-boot\n");
 		return -EPERM;
@@ -298,10 +306,13 @@ static int aspeed_probe(struct platform_device *pdev)
 	layers[1].size = 1;
 	layers[1].is_virt_csrow = false;
 
-	mci = edac_mc_alloc(0, ARRAY_SIZE(layers), layers, 0);
+	mci = edac_mc_alloc(0, ARRAY_SIZE(layers), layers, sizeof(*priv));
 	if (!mci)
 		return -ENOMEM;
 
+	priv = mci->pvt_info;
+	priv->regmap = regmap;
+
 	mci->pdev = &pdev->dev;
 	mci->mtype_cap = MEM_FLAG_DDR3 | MEM_FLAG_DDR4;
 	mci->edac_ctl_cap = EDAC_FLAG_SECDED;
@@ -346,12 +357,13 @@ static int aspeed_probe(struct platform_device *pdev)
 static void aspeed_remove(struct platform_device *pdev)
 {
 	struct mem_ctl_info *mci = platform_get_drvdata(pdev);
+	struct aspeed_edac *priv = mci->pvt_info;
 
 	/* disable interrupts */
-	regmap_update_bits(aspeed_regmap, ASPEED_MCR_INTR_CTRL,
+	regmap_update_bits(priv->regmap, ASPEED_MCR_INTR_CTRL,
 			   ASPEED_MCR_INTR_CTRL_ENABLE, 0);
 
-	free_irq(aspeed_irq, mci);
+	free_irq(priv->irq, mci);
 
 	/* free resources */
 	edac_mc_del_mc(&pdev->dev);

-- 
2.34.1


