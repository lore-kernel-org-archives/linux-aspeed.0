Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEFB606A31A
	for <linux-aspeed@archiver.kernel.org>; Fri, 11 Dec 2026 03:06:39 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlvcD2WJ6z2yYs;
	Fri, 11 Dec 2026 14:06:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796958396;
	cv=none; b=Myis9V482PAiuGlpn3y1tfL2+2l3t65e2tk8RmUU1AeWZxS+4tbHYLFSIKkDzQQSJfqEZn/1NsUqmZBwJl0ToGo3OfNo1Z0t3LU3Zq0zHljNi/gpP2ZaMkFDF2F6e8r9PczVEuLC2op6S9kZuhBDDUNaSxHEYQZnCWudI4UVYQ4O2iRorXLK7Evwp12yVZ0burdZPBCInq94hj7koow8uagG8rksPNBSmoDohdjtoHVU2JOrKBy9WXXW7Q5jMRuIdV/cNNnGNT/aHkpPo1mMSJfYWGQuqyThPrRQzktJx+BPC7/mL8ANB/fSsMMBG+ILk1+E0CfQyzLo8A1S3G0X0A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796958396; c=relaxed/relaxed;
	bh=/vpa0H4hmgNSjMA2T+wK29/47IKG0UAQ5NmVD79HSbw=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:References:
	 In-Reply-To:To:CC; b=i0yqbwkbaTduTJAxypgCz2W+fgTOGlfRCuunkLtAw2bBIIc21PvMQ79bgSjAtIWH2vdAwoYfvgDAsFAh/yvsBADpsuxvoXIlZjC0OcrLbCvuoqMErs5y0rPSP5TWnFkT4FMaOQtuc1aKEly//2zmkbQ/GV2+j4W2nb2VvFr336IsJoKDKdaUdcysxwGVh6WBYD3rwlALJ/Zb/Ikm0N8s4kYl6XURk5NuJIpw+KiIbhG2K3vcUQmcaHqxHEQprQWpSoApK38hQR52caEE5WLSfDd3KvE0yJOZgj4pY6CObC99/c/PcAUYZr8ymr73empU6UaWXL4gSItsu1M0xCWRzQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlvcC4msNz2yfR
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 14:06:35 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Fri, 11 Dec
 2026 11:06:15 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Fri, 11 Dec 2026 11:06:15 +0800
From: Ryan Chen <ryan_chen@aspeedtech.com>
Date: Fri, 11 Dec 2026 11:06:16 +0800
Subject: [PATCH v9 04/10] EDAC/aspeed: Don't unlock the interrupt control
 register on AST2600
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
Message-ID: <20261211-edac-v9-4-c8fa9101bb42@aspeedtech.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796958374; l=2732;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=gT40e/F3bfwZ8GCReQrBK6lfbr2g1HxozOohXMdsTWQ=;
 b=KJESiMlDO0JcVWBHp+We0K5m+F6B7LAoWzjWyrpMQICRUIjct2tbj2iwbdSK36dbwxDkXzaz7
 XEnPhRdZ4QpA8gcxx/5ou7VBGryxScoEjlyZOcvFuLmi3wchkhNuCGw
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the AST2600 the interrupt control register can be written without
the unlock key. Unlocking also makes the rest of the memory controller
settings writable, so skip it where it isn't needed.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
Tested on an AST2600 by injecting correctable errors with the memory
controller's error injection; the trigger is repeated because a single
one doesn't always produce an error:

  # mw 1e6e0000 fc600309
  # for i in 1 2 3 4 5 6 7 8; do mw 1e6e00b0 81; done
  EDAC MC0: 1 CE address(es) not available on mc#0csrow#0channel#0 (csrow:0 channel:0 page:0x0 offset:0x0 grain:16 syndrome:0x0)
  EDAC MC0: 1 CE on mc#0csrow#0channel#0 (csrow:0 channel:0 page:0x81818 offset:0x440 grain:16 syndrome:0x0)
---
 drivers/edac/aspeed_edac.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index d8e10df5a895..92c85fb51e50 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -36,6 +36,7 @@ struct aspeed_mc {
 	u32 conf_dram_type;
 	enum mem_type dram_type[2];
 	unsigned long mtype_cap;
+	bool unlock_needed;
 };
 
 struct driver_priv {
@@ -58,12 +59,14 @@ static void mcr_update_bits(struct driver_priv *priv, u32 reg, u32 mask,
 	tmp = (tmp & ~mask) | (val & mask);
 
 	/* enable write to MCR register set */
-	writel(ASPEED_MCR_PROT_PASSWD, priv->regs + ASPEED_MCR_PROT);
+	if (priv->mc->unlock_needed)
+		writel(ASPEED_MCR_PROT_PASSWD, priv->regs + ASPEED_MCR_PROT);
 
 	writel(tmp, priv->regs + reg);
 
 	/* disable write to MCR register set */
-	writel(~ASPEED_MCR_PROT_PASSWD, priv->regs + ASPEED_MCR_PROT);
+	if (priv->mc->unlock_needed)
+		writel(~ASPEED_MCR_PROT_PASSWD, priv->regs + ASPEED_MCR_PROT);
 
 	spin_unlock_irqrestore(&priv->lock, flags);
 }
@@ -360,12 +363,21 @@ static const struct aspeed_mc ast2400_mc = {
 	.conf_dram_type = ASPEED_MCR_CONF_DRAM_TYPE,
 	.dram_type = { MEM_DDR3, MEM_DDR4 },
 	.mtype_cap = MEM_FLAG_DDR3 | MEM_FLAG_DDR4,
+	.unlock_needed = true,
+};
+
+static const struct aspeed_mc ast2600_mc = {
+	.conf_reg = ASPEED_MCR_CONF,
+	.conf_ecc = ASPEED_MCR_CONF_ECC,
+	.conf_dram_type = ASPEED_MCR_CONF_DRAM_TYPE,
+	.dram_type = { MEM_DDR3, MEM_DDR4 },
+	.mtype_cap = MEM_FLAG_DDR3 | MEM_FLAG_DDR4,
 };
 
 static const struct of_device_id aspeed_of_match[] = {
 	{ .compatible = "aspeed,ast2400-sdram-edac", .data = &ast2400_mc },
 	{ .compatible = "aspeed,ast2500-sdram-edac", .data = &ast2400_mc },
-	{ .compatible = "aspeed,ast2600-sdram-edac", .data = &ast2400_mc },
+	{ .compatible = "aspeed,ast2600-sdram-edac", .data = &ast2600_mc },
 	{},
 };
 

-- 
2.34.1


