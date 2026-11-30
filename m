Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2DCC606A325
	for <linux-aspeed@archiver.kernel.org>; Mon, 30 Nov 2026 07:25:13 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdFsg51TMz2yLF;
	Mon, 30 Nov 2026 18:25:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796023511;
	cv=none; b=MjRWUSMtcjs/BYwSdkLP3iPpK07g25D/eS98jT8DoLS/Et5zThGYTq1Nh5P7GAkhipzOUBya6ZPRfmO1KlP/iwhtpuNyFERMcr/L7BNTi7e4C9kg9E7E1fxiddBgedh0Q7zl6j2aGwkqUMZsUp6OF1l7trSPCGPfw5KwehzmhjP33jdtQI/lYfSJsJMDC60hihs2yhhWCvDIEf1vub9vgHG1b4DTkDMxEM4pIZHAnx638UujcECT6oh3kqpKqSLZ9Se26ANTFQPXSIAnmeFoo9Kt+sGIXCSdlsMGmLc+dPiVB0VcfXiLydtPDulWjCDdaP6b6VgNmLhOj3ivPjDGeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796023511; c=relaxed/relaxed;
	bh=woFkNG5tR29flWTLOAXGrm5xyIuukL/1oI0ceYrH8fE=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:References:
	 In-Reply-To:To:CC; b=jkzecRKNBq74BQMHlgxqTnpEn73BhZWLXL0au4HRe3p1OY+ONZvwtmwsnTrRi/p/1a0QP6wgroEVaTN6YwfTCLmBFINCn64PT7ZWih4yl/cJSvVOXTXz3CRV2ew0XoclMYmwPWR91dl59TaYZLv7+gyHl07uqukHhccdfuivwq5FQO5y9h7IRjYp6Vf2pd3566DtcccdCxVq70f9gHeESoV8FGWC9c2CaWQE0VzPSgTxfxr/P52jsgAVstDOvU5QaYcrlqkKT8cW1EHiF75xub6GU8AfXCsa04Di9KYgipre30ct+oC+o3CquqWNXO52P4MC7UfeccHxULNItp5bFg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdFsf6sDdz2xNT
	for <linux-aspeed@lists.ozlabs.org>; Mon, 30 Nov 2026 18:25:10 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 30 Nov
 2026 15:24:47 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 30 Nov 2026 15:24:47 +0800
From: Ryan Chen <ryan_chen@aspeedtech.com>
Date: Mon, 30 Nov 2026 15:24:32 +0800
Subject: [PATCH v7 05/10] EDAC/aspeed: Let each chip provide its own
 interrupt handling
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
Message-ID: <20261130-edac-v7-5-3aaf6d243f07@aspeedtech.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796023486; l=2907;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=vuCXZYBXYJGMyphzLISqOPlBhVUp/gMvm8g48yVrYo8=;
 b=LWfGupLouAQDjQ6mWi3jUXXr0W3PB6IzTAl0W8XizdZ/A9oHNY5T28iclXyjvBhM9hcFUNows
 M/Qj0Va4PKuDgXG3Tn8FxyhKxuoqRQuU6ZdpqqsCTG9Ru8DxDT1zxV9
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Prepare for the AST2700, which has separate registers to read, clear
and mask its interrupts, so it can't share the interrupt handler or the
code that enables the interrupt with the older chips.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
 drivers/edac/aspeed_edac.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index e3158265dde8..5858a15ddfac 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -30,6 +30,8 @@
 #define ASPEED_MCR_INTR_CTRL_CNT_UNREC  GENMASK(15, 12)
 #define ASPEED_MCR_INTR_CTRL_ENABLE     (BIT(0) | BIT(1))
 
+struct aspeed_edac;
+
 struct aspeed_edac_chip {
 	u32 conf_reg;
 	u32 conf_ecc;
@@ -37,6 +39,8 @@ struct aspeed_edac_chip {
 	enum mem_type dram_type[2];
 	unsigned long mtype_cap;
 	bool intr_ctrl_locked;
+	irqreturn_t (*isr)(int irq, void *arg);
+	void (*set_irq)(struct aspeed_edac *priv, bool enable);
 };
 
 struct aspeed_edac {
@@ -180,6 +184,12 @@ static irqreturn_t mcr_isr(int irq, void *arg)
 	return IRQ_HANDLED;
 }
 
+static void mcr_set_irq(struct aspeed_edac *priv, bool enable)
+{
+	mcr_update_bits(priv, ASPEED_MCR_INTR_CTRL, ASPEED_MCR_INTR_CTRL_ENABLE,
+			enable ? ASPEED_MCR_INTR_CTRL_ENABLE : 0);
+}
+
 static int config_irq(void *ctx, struct platform_device *pdev)
 {
 	struct mem_ctl_info *mci = ctx;
@@ -193,15 +203,15 @@ static int config_irq(void *ctx, struct platform_device *pdev)
 	if (irq < 0)
 		return irq;
 
-	rc = request_irq(irq, mcr_isr, IRQF_TRIGGER_HIGH, DRV_NAME, ctx);
+	rc = request_irq(irq, priv->chip->isr, IRQF_TRIGGER_HIGH, DRV_NAME,
+			 ctx);
 	if (rc)
 		return rc;
 
 	priv->irq = irq;
 
 	/* enable interrupts */
-	mcr_update_bits(priv, ASPEED_MCR_INTR_CTRL, ASPEED_MCR_INTR_CTRL_ENABLE,
-			ASPEED_MCR_INTR_CTRL_ENABLE);
+	priv->chip->set_irq(priv, true);
 
 	return 0;
 }
@@ -347,8 +357,7 @@ static void aspeed_remove(struct platform_device *pdev)
 	struct aspeed_edac *priv = mci->pvt_info;
 
 	/* disable interrupts */
-	mcr_update_bits(priv, ASPEED_MCR_INTR_CTRL,
-			ASPEED_MCR_INTR_CTRL_ENABLE, 0);
+	priv->chip->set_irq(priv, false);
 
 	free_irq(priv->irq, mci);
 
@@ -364,6 +373,8 @@ static const struct aspeed_edac_chip ast2400_edac = {
 	.dram_type = { MEM_DDR3, MEM_DDR4 },
 	.mtype_cap = MEM_FLAG_DDR3 | MEM_FLAG_DDR4,
 	.intr_ctrl_locked = true,
+	.isr = mcr_isr,
+	.set_irq = mcr_set_irq,
 };
 
 static const struct aspeed_edac_chip ast2600_edac = {
@@ -372,6 +383,8 @@ static const struct aspeed_edac_chip ast2600_edac = {
 	.conf_dram_type = ASPEED_MCR_CONF_DRAM_TYPE,
 	.dram_type = { MEM_DDR3, MEM_DDR4 },
 	.mtype_cap = MEM_FLAG_DDR3 | MEM_FLAG_DDR4,
+	.isr = mcr_isr,
+	.set_irq = mcr_set_irq,
 };
 
 static const struct of_device_id aspeed_of_match[] = {

-- 
2.34.1


