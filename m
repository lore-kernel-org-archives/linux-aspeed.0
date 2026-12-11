Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3450F606A31A
	for <linux-aspeed@archiver.kernel.org>; Fri, 11 Dec 2026 03:06:40 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlvcF146Zz2yfR;
	Fri, 11 Dec 2026 14:06:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796958397;
	cv=none; b=JqjNN9whaIFOvVxCcg4bxtIMcXnaw6GJ4Cx3T1zWF/XLe8wZsfzb8r07pZIAygOL+MYK0DwxY3kuX8fAdrMwCYlQV1ZlaTnrIf3VndlH4+9P5+//B8vRJK4dAJPMuZQiYGH9bePLzBvSxrInbDIkgSy5UtqcNx4rDpK/hBDfZ2fYJ94A2VZkVKmNn59TCCcRQ/DHci94HiZ52RbtO18rQA9H8tBBkku/xNBhNisY3gdbqqSOM/EjLrS13WXDOZOzOhfd9bJsqeAw6ht34ipsJR11QuakKqc5ZycBk5caUVLbe1gwwdcSYXsk0Etj8ien25VxV8/k5bT+Fgo6mJfefA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796958397; c=relaxed/relaxed;
	bh=IlBn3ryuhW6gz6LWZQ3tvLGVTIZ2siM7s+5LiQ4de7Y=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:References:
	 In-Reply-To:To:CC; b=TFgL0WcA9IY0UiLtepF7tw194j4zDfiz1Cpof+R/NyX8gD339IWUQNM4QH/tfIoc1LRjw3E9PDYzCeXAye5IBJNsTrO4RgspHMaub+dQgar+YyB1VYQChqS12jhrfUGV0Gp+vH2shGdvAPX0bmNvdSW9iL37QqOiJVoLcrgloRuwZtmCYIVE2yJxvlOqSUAnxA0JuHNSkSQIQKYhHcUARtyacrgg1iGLOVCMzwkIsgv4Nf+q9DIDPuavyD60dYe0ryhGbACV28rmhdooO9f0tOZuNMryX9giTDYHmupsUQCSpKHa6nzqQ7xKREoToLkR+uL5P3wPWDiIcHkOHTQPMw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlvcD3Y71z2ygJ
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 14:06:36 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Fri, 11 Dec
 2026 11:06:15 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Fri, 11 Dec 2026 11:06:15 +0800
From: Ryan Chen <ryan_chen@aspeedtech.com>
Date: Fri, 11 Dec 2026 11:06:17 +0800
Subject: [PATCH v9 05/10] EDAC/aspeed: Let each chip provide its own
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
Message-ID: <20261211-edac-v9-5-c8fa9101bb42@aspeedtech.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796958374; l=3217;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=xgeIpW/gt9xpJgk4IbCWsibyhcgKJagQhQyBWGuYE5Y=;
 b=eS9zTGdwSjL7E3VU3plDI7ZX7XR/g8n8Hl/c/oBRYyii+XYH1PhOvaWQBiW34Fwg+0AC1VZFM
 4x3WS/Qki9RAzHfjcvPe2mt08IAPAspvEzCLj2U1Kg04i+9GCHjhf5/
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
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
 drivers/edac/aspeed_edac.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index 92c85fb51e50..faec30dffbcb 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -30,6 +30,8 @@
 #define ASPEED_MCR_INTR_CTRL_CNT_UNREC  GENMASK(15, 12)
 #define ASPEED_MCR_INTR_CTRL_ENABLE     (BIT(0) | BIT(1))
 
+struct driver_priv;
+
 struct aspeed_mc {
 	u32 conf_reg;
 	u32 conf_ecc;
@@ -37,6 +39,8 @@ struct aspeed_mc {
 	enum mem_type dram_type[2];
 	unsigned long mtype_cap;
 	bool unlock_needed;
+	irqreturn_t (*irq_handler)(int irq, void *arg);
+	void (*set_irq)(struct driver_priv *priv, bool enable);
 };
 
 struct driver_priv {
@@ -134,7 +138,7 @@ static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt,
 	}
 }
 
-static irqreturn_t mcr_isr(int irq, void *arg)
+static irqreturn_t ast2400_irq_handler(int irq, void *arg)
 {
 	struct mem_ctl_info *mci = arg;
 	struct driver_priv *priv = mci->pvt_info;
@@ -180,6 +184,12 @@ static irqreturn_t mcr_isr(int irq, void *arg)
 	return IRQ_HANDLED;
 }
 
+static void ast2400_set_irq(struct driver_priv *priv, bool enable)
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
+	rc = request_irq(irq, priv->mc->irq_handler, IRQF_TRIGGER_HIGH,
+			 DRV_NAME, ctx);
 	if (rc)
 		return rc;
 
 	priv->irq = irq;
 
 	/* enable interrupts */
-	mcr_update_bits(priv, ASPEED_MCR_INTR_CTRL, ASPEED_MCR_INTR_CTRL_ENABLE,
-			ASPEED_MCR_INTR_CTRL_ENABLE);
+	priv->mc->set_irq(priv, true);
 
 	return 0;
 }
@@ -347,8 +357,7 @@ static void aspeed_remove(struct platform_device *pdev)
 	struct driver_priv *priv = mci->pvt_info;
 
 	/* disable interrupts */
-	mcr_update_bits(priv, ASPEED_MCR_INTR_CTRL,
-			ASPEED_MCR_INTR_CTRL_ENABLE, 0);
+	priv->mc->set_irq(priv, false);
 
 	free_irq(priv->irq, mci);
 
@@ -364,6 +373,8 @@ static const struct aspeed_mc ast2400_mc = {
 	.dram_type = { MEM_DDR3, MEM_DDR4 },
 	.mtype_cap = MEM_FLAG_DDR3 | MEM_FLAG_DDR4,
 	.unlock_needed = true,
+	.irq_handler = ast2400_irq_handler,
+	.set_irq = ast2400_set_irq,
 };
 
 static const struct aspeed_mc ast2600_mc = {
@@ -372,6 +383,8 @@ static const struct aspeed_mc ast2600_mc = {
 	.conf_dram_type = ASPEED_MCR_CONF_DRAM_TYPE,
 	.dram_type = { MEM_DDR3, MEM_DDR4 },
 	.mtype_cap = MEM_FLAG_DDR3 | MEM_FLAG_DDR4,
+	.irq_handler = ast2400_irq_handler,
+	.set_irq = ast2400_set_irq,
 };
 
 static const struct of_device_id aspeed_of_match[] = {

-- 
2.34.1


