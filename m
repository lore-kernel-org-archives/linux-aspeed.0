Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9607606A31A
	for <linux-aspeed@archiver.kernel.org>; Sun, 13 Dec 2026 01:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=m9/I3qVc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn4n312h2z2yjs;
	Sun, 13 Dec 2026 12:03:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::529"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797123799;
	cv=none; b=NoZdgB/nQut16YZfp4Yh0m3TTlp6zCle81bJrVTEZ4q2kH1eO2wcNGgSVt1v0gkRs6pKRRxGhDkySo4/AYO0uB4j7FUWrNTkjIRrp21wNZCMQ6f4tkNp3QYKNzwF9KhbhXVW/49WXFQAz0VHFymeZNnJJwRaQKVjiEMTS10JgxOfWlJvsrksxqzFUy7q8WxBxvdpik0SWefR+jnpY5HY3Equrtb2uHGcyNxEYJjKobig8BtZCj3S/58wVJ+VnKheGKNgVEKBM0ynmDWuyq7fsosMe1Fyo7zvfExXN4hdQU8NX5xwUCOLAi2/4icpNhWKRebxWbi16Qj+cUf4hk4HYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797123799; c=relaxed/relaxed;
	bh=NNYzGCzzCp7Bpc4TCrNEqrIqI+uFnHBnSQNFD0PdjSs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=LquFj/usfFklMO+b1r0gDozf0C0Mj+tCKtQrefB1yuSrbktHvcn60oadeykckLK/kvaKL7csasBvbycbHc1rAqE6OVs73+cmOjiJM4vqpUVnJJT0WpR+5T+2I+u0qLJgdpMBUrTn9qA+aRKeP3mU9QXtdAP62kzq1JS0hJ85Ks4qYfhw3BT8kgcSKPYYfGijCMORkVqO2il9BQYYpEpVMRAabOVp2IiT3T63WY8hm7GHeFg0ZPU0PhS65gT7l9yruqqt36A45T6gd/E6POxwu7iUQQLy3FYuBERN+u+dxrO83h0fTKr2JdnHUK+8XBpBKz9kHddCkBnoaO2WnKhs3w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=m9/I3qVc; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::529; helo=mail-pg1-x529.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=m9/I3qVc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::529; helo=mail-pg1-x529.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x529.google.com (mail-pg1-x529.google.com [IPv6:2607:f8b0:4864:20::529])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn4mw4zS9z304Q
	for <linux-aspeed@lists.ozlabs.org>; Sun, 13 Dec 2026 12:03:12 +1100 (AEDT)
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-cded3aee68bso920638a12.0
        for <linux-aspeed@lists.ozlabs.org>; Sat, 12 Dec 2026 17:03:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123790; x=1797728590; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NNYzGCzzCp7Bpc4TCrNEqrIqI+uFnHBnSQNFD0PdjSs=;
        b=m9/I3qVcyqLG7PoKiilQl3gVCRX0nXPDaMWKP+lBcOOMfAUzA+nEY88zmZbIkHOkXb
         ESXAps07saVcC+2KN4Opj3Bw96hIKsoZnz8gy6jYFqVs4uesKuB6+tChPOxoY8Tv9u7X
         tuzmHdO7T30OifzR66I1T6gW7mWTJ8wr3YoOFrQ0zjEpQQTR2Q03eoFvl7ws23iv2Nt6
         hVBIxdiHe38jL/DsKzMZRd/XbvsIgjTb5hq+ZpRo9sakJ6qpU6s8jvRWbfs31YbDcjK4
         Gb8JI7kem3Q7jWe5OwcX0fnfvgmaftPiBB9TI8aFTc19Yap5sugjUcqYUeNbGtgtTONM
         QnZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123790; x=1797728590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NNYzGCzzCp7Bpc4TCrNEqrIqI+uFnHBnSQNFD0PdjSs=;
        b=1VAaNB0zWNrkr4PDuDH9w0aFvywjwXon2Neah68zRF5+pLs2DkClELpemjick5xRFM
         cvGaAtGndIrdHIT0FvEUaEoJ6AblKvHcI3ak8dXGkjyKr0Cl8JNi05QirUT6GjFNRF7u
         aGR+JdtuMU5vrkhHKbT8a+vOpzmIsq2VSYe3PERz/vkxUufShDBiL/Vx4DwWVmvjLXSw
         5bIL+cPRoY7JtB0GuObNjUoPvTYYOCM5Ol5q3ZjgspD+7x4n0u/T1Cfeb30tGR8uXJBT
         D3CG1S2K8z4sWIq0KCBxcTAe5VxFfaqYqUC+bgogXhhq+IGxssZJRcUTzqpTiCGNbEjS
         ZVSg==
X-Forwarded-Encrypted: i=1; AL+hErH8E+7m3oBCssmEXMbETe2rKBs+MPLDzF+QQFocEtRN1srSWpN8chdbaCHRt89VK3zmGiePRQuQIuw5gzA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFygoHTetXHY28fFBx3Vw4tYDCacBNtSABf3/qa3fxe6cec2Gx7
	3px7QqV7voSrCucxPKbJIMUMz8n1Ko1SzEMZoSb3PIMKUWKa1oKlQRiYcL+nrf8qmLrF9Rx3R+z
	MiXVaCybigA==
X-Gm-Gg: AZFdTZeDC+Xv9UAwj4PxPK2tkKShAKf/LXiqBvrRDgkbpLSk6pU3CdYMULGaYldtmM/
	tv3ufiDJyJXHNs2A3ndQzyN8Iqgwaa5GSiMDy/K0NOqHaFb5/quae6NTSyL0kJoRKk69B/Th8cm
	nK6S+cfFzMRKy7IHMYdmsy3gTLYB6sffd1U6tQGVk6rMT39Ynacx4LuwIK7Tq6e7cUF1opJh8rU
	xe9QH8Xtg6T5ahtl5e8IZStYf4qwaPCPIdfblpvfC/r2e04o2+cjjvqK9D70I6bYfB8OLoPqG54
	Z6R0N0yhv/vb951ywl/oXggW7FAonGTOlu2rZdxRr+q52Bl6kPuNCr1tuR7GNp+VGeKS31HrCUu
	BiF4pVB4j3BN95Oob3LKEHgIWzNgic3yuHbG6zQmfXCcf2ug7lQjuh2mOu/gBZYOPrr3oGpLO6v
	Nrfik75tUECrJUqFIUm6Xfl6MQKFoMp8RPHqK1OTholaFMXmFachbGLVGewMKS5pNS4bPW6gWiW
	vUmUqmnbnUOFeEdSmWJ/WiBFUrxEQw84A/gYEDuM8wMmrleb3exWJqNBICST+V8XQ1wk4qjXxNz
	/WzlDhUXG50wwoIBHr4lrlrj1toG1D9QYH7Tbm1wZosU/ZJFS1bisrPGvq350aJZXOyxKdFyRy1
	KCZ7yceKL/iZ8qEpJoSy/SFfj82G19ZfQoGg=
X-Received: by 2002:a17:903:458e:b0:2e5:41d6:178c with SMTP id d9443c01a7336-2f49ace7d4bmr23900975ad.33.1797123790045;
        Sat, 12 Dec 2026 17:03:10 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f63sm9830005ad.12.2026.12.12.17.03.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:03:09 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH v2 4/5] ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on probe and remove
Date: Sun, 13 Dec 2026 01:03:03 +0000
Message-ID: <9a7ef18eec201c46b44ae4f2911947c06ae14c17.1796936388.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796936388.git.william@wkennington.com>
References: <cover.1796936388.git.william@wkennington.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

npcm7xx_kcs_probe() currently requests the shared IRQ before masking
core IBF/OBE interrupts and leaves the channel enabled if
kcs_bmc_add_device() fails. In addition, both probe and remove only
clear IBFIE/OBEIE in KCSnCTL and IRQE/HIRQE in KCSnIE, leaving host
SMI/SCI enables, HSTA, direct interrupt control latches in KCSnIC,
KCSnST state flags, and any buffered byte in KCSnDI behind from the
bootloader or prior binding.

Add npcm7xx_kcs_hw_quiesce() to mask IBFIE/OBEIE while preserving
SCIPOL, clear SMIE/SCIE/IRQE before zeroing KCSnIE (per the NPCM
programming notes for HSMIE/HSCIE), write KCS_IC_SMIPOL directly to
KCSnIC without RMW because reading SCIB/SMIB/IRQB returns live signal
levels, place KCSnST into ERROR_STATE with SMS_ATN cleared, and drain a
pending input byte from KCSnDI when IBF is set. Call it before
requesting the shared IRQ on probe, and after kcs_bmc_add_device()
failure or kcs_bmc_remove_device() on teardown.

Fixes: 28651e6c4237 ("ipmi: kcs_bmc: Allow clients to control KCS IRQ state")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc_npcm7xx.c | 69 ++++++++++++++++++++++++-----
 1 file changed, 59 insertions(+), 10 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc_npcm7xx.c b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
index 7f8c8b09f..34b5f624b 100644
--- a/drivers/char/ipmi/kcs_bmc_npcm7xx.c
+++ b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
@@ -7,6 +7,7 @@
 #define pr_fmt(fmt) "nuvoton-kcs-bmc: " fmt
 
 #include <linux/atomic.h>
+#include <linux/bits.h>
 #include <linux/errno.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
@@ -25,6 +26,10 @@
 #define KCS1ST		0x0C
 #define KCS2ST		0x1E
 #define KCS3ST		0x30
+#define    KCS_ST_STATE_MASK	GENMASK(7, 6)
+#define    KCS_ST_STATE_ERROR	GENMASK(7, 6)
+#define    KCS_ST_SMS_ATN	BIT(2)
+#define    KCS_ST_IBF		BIT(1)
 
 #define KCS1DO		0x0E
 #define KCS2DO		0x20
@@ -40,10 +45,17 @@
 #define    KCS_CTL_IBFIE	BIT(0)
 #define    KCS_CTL_OBEIE	BIT(1)
 
+#define KCS1IC		0x1A
+#define KCS2IC		0x2C
+#define KCS3IC		0x3E
+#define    KCS_IC_SMIPOL	BIT(6)
+
 #define KCS1IE		0x1C
 #define KCS2IE		0x2E
 #define KCS3IE		0x40
 #define    KCS_IE_IRQE          BIT(0)
+#define    KCS_IE_SCIE          BIT(1)
+#define    KCS_IE_SMIE          BIT(2)
 #define    KCS_IE_HIRQE         BIT(3)
 
 /*
@@ -55,6 +67,7 @@
  * dob: KCS Channel n Data Out Buffer Register (KCSnDO).
  * dib: KCS Channel n Data In Buffer Register (KCSnDI).
  * ctl: KCS Channel n Control Register (KCSnCTL).
+ * ic : KCS Channel n Interrupt Control Register (KCSnIC).
  * ie : KCS Channel n  Interrupt Enable Register (KCSnIE).
  */
 struct npcm7xx_kcs_reg {
@@ -62,6 +75,7 @@ struct npcm7xx_kcs_reg {
 	u32 dob;
 	u32 dib;
 	u32 ctl;
+	u32 ic;
 	u32 ie;
 };
 
@@ -74,9 +88,9 @@ struct npcm7xx_kcs_bmc {
 };
 
 static const struct npcm7xx_kcs_reg npcm7xx_kcs_reg_tbl[KCS_CHANNEL_MAX] = {
-	{ .sts = KCS1ST, .dob = KCS1DO, .dib = KCS1DI, .ctl = KCS1CTL, .ie = KCS1IE },
-	{ .sts = KCS2ST, .dob = KCS2DO, .dib = KCS2DI, .ctl = KCS2CTL, .ie = KCS2IE },
-	{ .sts = KCS3ST, .dob = KCS3DO, .dib = KCS3DI, .ctl = KCS3CTL, .ie = KCS3IE },
+	{ .sts = KCS1ST, .dob = KCS1DO, .dib = KCS1DI, .ctl = KCS1CTL, .ic = KCS1IC, .ie = KCS1IE },
+	{ .sts = KCS2ST, .dob = KCS2DO, .dib = KCS2DI, .ctl = KCS2CTL, .ic = KCS2IC, .ie = KCS2IE },
+	{ .sts = KCS3ST, .dob = KCS3DO, .dib = KCS3DI, .ctl = KCS3CTL, .ic = KCS3IC, .ie = KCS3IE },
 };
 
 static inline struct npcm7xx_kcs_bmc *to_npcm7xx_kcs_bmc(struct kcs_bmc_device *kcs_bmc)
@@ -114,12 +128,12 @@ static void npcm7xx_kcs_updateb(struct kcs_bmc_device *kcs_bmc, u32 reg, u8 mask
 	WARN(rc != 0, "regmap_update_bits() failed: %d\n", rc);
 }
 
-static void npcm7xx_kcs_enable_channel(struct kcs_bmc_device *kcs_bmc, bool enable)
+static void npcm7xx_kcs_enable_channel(struct kcs_bmc_device *kcs_bmc)
 {
 	struct npcm7xx_kcs_bmc *priv = to_npcm7xx_kcs_bmc(kcs_bmc);
 
 	regmap_update_bits(priv->map, priv->reg->ie, KCS_IE_IRQE | KCS_IE_HIRQE,
-			   enable ? KCS_IE_IRQE | KCS_IE_HIRQE : 0);
+			   KCS_IE_IRQE | KCS_IE_HIRQE);
 }
 
 static void npcm7xx_kcs_irq_mask_update(struct kcs_bmc_device *kcs_bmc, u8 mask, u8 state)
@@ -135,6 +149,41 @@ static void npcm7xx_kcs_irq_mask_update(struct kcs_bmc_device *kcs_bmc, u8 mask,
 				   !!(state & KCS_BMC_EVENT_TYPE_IBF) * KCS_CTL_IBFIE);
 }
 
+static void npcm7xx_kcs_hw_quiesce(struct npcm7xx_kcs_bmc *priv)
+{
+	u32 val;
+
+	/* Mask core IBF/OBE interrupts while preserving SCIPOL */
+	regmap_update_bits(priv->map, priv->reg->ctl,
+			   KCS_CTL_IBFIE | KCS_CTL_OBEIE, 0);
+
+	/*
+	 * Clear host interrupt output enables before clearing HSMIE/HSCIE,
+	 * as required by the NPCM KCSnIE programming notes, then clear the
+	 * remaining host control bits (including HIRQE and HSTA).
+	 */
+	regmap_update_bits(priv->map, priv->reg->ie,
+			   KCS_IE_SMIE | KCS_IE_SCIE | KCS_IE_IRQE, 0);
+	regmap_write(priv->map, priv->reg->ie, 0);
+
+	/*
+	 * Clear PLMM and the direct output latches. Write SMIPOL as 1 rather
+	 * than preserving it: the NPCM7xx and NPCM8xx datasheets say it should
+	 * always be 1, which is also its reset value. Avoid RMW because reading
+	 * SCIB, SMIB, and IRQB returns live levels.
+	 */
+	regmap_write(priv->map, priv->reg->ic, KCS_IC_SMIPOL);
+
+	/* Put channel into ERROR_STATE (0b11) and clear SMS_ATN */
+	regmap_update_bits(priv->map, priv->reg->sts,
+			   KCS_ST_STATE_MASK | KCS_ST_SMS_ATN,
+			   KCS_ST_STATE_ERROR);
+
+	/* Drain any pending input byte to clear IBF */
+	if (!regmap_read(priv->map, priv->reg->sts, &val) && (val & KCS_ST_IBF))
+		regmap_read(priv->map, priv->reg->dib, &val);
+}
+
 static irqreturn_t npcm7xx_kcs_irq(int irq, void *arg)
 {
 	struct kcs_bmc_device *kcs_bmc = arg;
@@ -199,16 +248,18 @@ static int npcm7xx_kcs_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, priv);
 
+	npcm7xx_kcs_hw_quiesce(priv);
+
 	rc = npcm7xx_kcs_config_irq(kcs_bmc, pdev);
 	if (rc)
 		return rc;
 
-	npcm7xx_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
-	npcm7xx_kcs_enable_channel(kcs_bmc, true);
+	npcm7xx_kcs_enable_channel(kcs_bmc);
 
 	rc = kcs_bmc_add_device(kcs_bmc);
 	if (rc) {
 		dev_warn(&pdev->dev, "Failed to register channel %d: %d\n", kcs_bmc->channel, rc);
+		npcm7xx_kcs_hw_quiesce(priv);
 		return rc;
 	}
 
@@ -225,9 +276,7 @@ static void npcm7xx_kcs_remove(struct platform_device *pdev)
 	struct kcs_bmc_device *kcs_bmc = &priv->kcs_bmc;
 
 	kcs_bmc_remove_device(kcs_bmc);
-
-	npcm7xx_kcs_enable_channel(kcs_bmc, false);
-	npcm7xx_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
+	npcm7xx_kcs_hw_quiesce(priv);
 }
 
 static const struct of_device_id npcm_kcs_bmc_match[] = {
-- 
2.56.1.987.g2ec0ab4260-goog


