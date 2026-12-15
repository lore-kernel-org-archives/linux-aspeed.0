Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 711A6606A31D
	for <linux-aspeed@archiver.kernel.org>; Tue, 15 Dec 2026 02:11:46 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpLC46H39z2y2b;
	Tue, 15 Dec 2026 13:11:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797300704;
	cv=none; b=WhcIPaew8IZdOYanuJKgNhjre22JGQq+qscYsKceGHqAZHN7xykUjfnBClaA+ykXmO6/UqTTpgQPbBkS/0h0LuxlA33UW8ZkNYLFPOOPp7s4trSbwMKhnmj/Ml0swNVSIfAvKhF2mQBbhkLwTIOJPlp0FsPp8sRe0Rn2CrqGPBhEW6nfLnCuIRTt0vS1RuSfCxRxZwKs22h93QhByqy3tUcBadZu9DxYZAufKlO/R7DDfIF72gcl2cqPIzmsA5x/exx6xZ928Y83E2CcqKT53rP4yNCTZgZq1VaZkkz18d2bz0+mwuZMJQSDJ2yl3xyKCqi8zyzZwDUiw50wJibhfg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797300704; c=relaxed/relaxed;
	bh=C66ec2IJf3JPsH7CkDoDkN9yi5tFmFYdVUnzKf4jGTI=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:To:CC; b=S9HAOFwq0x3Klo5q4XnaWfH5WPQDNBj//7ux3ejwloXAtG3GM9lmECDHqToc6OfEQntNBhIgZrIoIazWioZd9loZaFxqv/mOMOAB1mUcMoyLg8l/1jtDTpzr3ZYoviGG4NJGRiuTgQj3NtYPIV2w2INEgh9k4ZQNnrOKq7SjqVW9Umzu5zQbEU/tUaqxn0OsNZ8+xDzUEuz/pGiYDsNEatYtbWh1aWXel3N+vgcRMnIGzu9+yZQy35RA3WFlonjJoy3yefaKMZ2BlhblnVj+KiLoRcyK0FEdOTo96EgHA5cZH91QmhE0x3ct4VEVjG4B2FWU5tcy9IFtWserRMaUBg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpLC33J3xz2xGw
	for <linux-aspeed@lists.ozlabs.org>; Tue, 15 Dec 2026 13:11:42 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Tue, 15 Dec
 2026 10:11:25 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Tue, 15 Dec 2026 10:11:25 +0800
From: Ryan Chen <ryan_chen@aspeedtech.com>
Date: Tue, 15 Dec 2026 10:11:21 +0800
Subject: [PATCH v10] EDAC/aspeed: Add AST2700 support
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
Message-ID: <20261215-edac-v10-1-6cc6b1ed3f41@aspeedtech.com>
X-B4-Tracking: v=1; b=H4sIAMihIGsC/23RzW7CMAwH8FdBOa+T7Xya095j2iFNnNHDALWo2
 oR49wXooNJytOXfP1Z8VpOMg0xquzmrUeZhGg77WiC8bFTaxf2ndEOuDUVADhzZTnJMXRB2IED
 ii1d19DhKGb5vOe8ftd4N0+kw/txiZ7x27wEB6R4wYwcdaGaSLJHYv8XpKJJPknav6fClrikzr
 SSZRVKVKeTQ9461Da4p9VMyukXqKkkLS6bS58JNaVZSwyLN9U0SS65oyb4t7UMigF+krdImjSX
 ZXEwqTemeEvFPuiojRW98zzWhLf1KPrb1VeoYi8tkdIH234anJFjOOocqQyTPAaMDq5uSVxJxk
 Xy7SomMgH1v6J+8XC6/Hh/sam4CAAA=
X-Change-ID: 20260625-edac-8e960e02e7f7
To: Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, Billy Tsai <billy_tsai@aspeedtech.com>
CC: <linux-arm-kernel@lists.infradead.org>, <linux-aspeed@lists.ozlabs.org>,
	<linux-kernel@vger.kernel.org>, <linux-edac@vger.kernel.org>, Ryan Chen
	<ryan_chen@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797300685; l=5617;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=NiQ6T7zJ2daYQZUm+BzLKqU3xOtA81c55HFn6trVh8s=;
 b=i/WLQ3OPwYjWeKPotmkyRC5s01dBeTS/Za1pfNlsb8XqPkelR76YRtN689/yl5UVltXo/qjAu
 PUyIqgCjqx/Cj5+bHYZwI27m+zci/vb92SwJiitBC5bIJnCE7NqcMUt
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the memory controller in the Aspeed AST2700.

Unmask only the ECC interrupts and mask everything else, rather than
trust whatever mask was left set, since the driver doesn't handle the
other events on that line.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
This patch is based on the edac-drivers-aspeed branch of
git://git.kernel.org/pub/scm/linux/kernel/git/ras/ras.git, which has the
rest of v9.

Claude, an AI coding assistant, was used in developing this patch. It
drafted parts of the code and of the commit message. I reviewed every
change and tested it on AST2700 hardware.
---
Changes in v10:
- Rebase onto the edac-drivers-aspeed branch of ras.git, which has the
  rest of v9, and send the AST2700 patch alone.
- Link to v9: https://lore.kernel.org/r/20261211-edac-v9-0-c8fa9101bb42@aspeedtech.com
---
Changes in v10:
- Read the failure address before the error counters, as reported by
  Sashiko.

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
index 9ca7d2e8cf21..4ec35bd25826 100644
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
@@ -211,6 +228,53 @@ static void ast2400_set_irq(struct driver_priv *priv, bool enable)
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
+	fail_addr = readl(priv->regs + AST2700_ECC_FAIL_ADDR);
+	ecc_sts = readl(priv->regs + AST2700_ECC_STS);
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
@@ -411,10 +475,22 @@ static const struct aspeed_mc ast2600_mc = {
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
 

---
base-commit: cbdb63e96c8100411498941bae4a6e272492d1ee
change-id: 20260625-edac-8e960e02e7f7

Best regards,
-- 
Ryan Chen <ryan_chen@aspeedtech.com>


