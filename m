Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF7E606A31A
	for <linux-aspeed@archiver.kernel.org>; Fri, 11 Dec 2026 03:06:43 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlvcH3RV1z2ygJ;
	Fri, 11 Dec 2026 14:06:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796958399;
	cv=none; b=Jq3LnPYHOOOYW4lXB/r/az/qtuDvq3KmebGxiDn2vmAfpJuh1MgrFyINRyQdn8wu+Adt4Cjg9bHC1XbfcZzHb33SS6nu2oxu3c3orn90flaeolNkHPvFyNp+Ys5XyDpd9F3loZezp9Tbxghz5+m844Ts8M9Ujdo0KBfriCqnhI5TnvPPxOCkr+888GXBO7GaDQvZL6+abS6dnvXgrbgIX8Mrji+/TX5axcWEFuDaTdJyWb5CziM+3r39d4ve5rOEaUzPziofjN0YVGfhfq+ny4KEX5+7VM9KEXx+Owj8Dg7Ee6VPxin9Gz2O8y94/3d28mzmlSmhNAaRp01gu5eJew==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796958399; c=relaxed/relaxed;
	bh=XrtX+LHuUQr/3hThUHcAgdimpWTDPOKt43PMR3xZYx4=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:References:
	 In-Reply-To:To:CC; b=RXiuC2K/OrBh+KXZQFCCAM0J99f3cNTUAZ4lXEjzvSeF3iCbE7D77wzeYgIyYR7joP1es3xifk7zzi3YgWdb384I+xiYR5UQLAhIsWdvfpDNXlptNvlLkLnhEqK8+bzAmYLj2rSRErfUXVVMZsFJb4hh9t6EkbJQyC7GKM7FRDt1BWeP3tiux0yTwn0g2R1PlDg6yOQQsJYJF3nQLlTRfCc1tRs6BKANNjdpqaIhLLTxEfr9hkwxuKvW/lFPyil/JcOZLp61sdxi15ah8Fh2y3TDy7VnbKcPW9nUrEXrdZvwIf3oim5uHyS2CguTMzCXQBtyTaPWnZ7e/9MLJuYLTg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlvcG5sVzz2yjV
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 14:06:38 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Fri, 11 Dec
 2026 11:06:15 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Fri, 11 Dec 2026 11:06:15 +0800
From: Ryan Chen <ryan_chen@aspeedtech.com>
Date: Fri, 11 Dec 2026 11:06:20 +0800
Subject: [PATCH v9 08/10] EDAC/aspeed: Disable interrupts before requesting
 the interrupt line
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
Message-ID: <20261211-edac-v9-8-c8fa9101bb42@aspeedtech.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796958374; l=859;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=sU4foj7pzQHAR/2F+KfWFnpzQfKmq5x1NhrHB9sgSug=;
 b=FsxHuZXNWApL3LEXEbmDT0i1MLn0bb3o0bqnDxgNFkI6f4SsbEye3w/Lygzpm/weQfYN3HOAx
 oM79ZceXLdXCwOyJY15yIF3yQ46NC0vxIfh21EIKfxXc+HHxF1kw8JC
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Prepare for the AST2700, whose interrupt line also carries memory
controller events the driver doesn't handle. They may already be
enabled when the driver loads, so turn them off before the handler is
installed.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
 drivers/edac/aspeed_edac.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index 84e7f9851b9f..94aa0f9ffff9 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -227,6 +227,9 @@ static int config_irq(void *ctx, struct platform_device *pdev)
 	if (irq < 0)
 		return irq;
 
+	/* keep interrupts off until the handler is in place */
+	priv->mc->set_irq(priv, false);
+
 	rc = request_irq(irq, priv->mc->irq_handler, IRQF_TRIGGER_HIGH,
 			 DRV_NAME, ctx);
 	if (rc)

-- 
2.34.1


