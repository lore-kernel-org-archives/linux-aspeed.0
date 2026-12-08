Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E7E606A32D
	for <linux-aspeed@archiver.kernel.org>; Tue,  8 Dec 2026 21:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=d7Qm79VC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkXp8403vz2yCs;
	Wed, 09 Dec 2026 08:55:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::431"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796754261;
	cv=none; b=Pld/9kBLZUqWMq8aKWMfzkpWCejPy/S0u7CZReNQWsY2miWhRGy6XPe21OiuCf/iWDYB75vEvMhrrpgLbbol1mUBIyfMq4BQ3aD34/XTdt2+7SJT1U87K6zf6hZL/yiYVRGpnq+rY6Twqc011z4J7w+6UN6u2Jt5wbCcTy3FvtLDeQ9QwJatvWtKyjwBYVB67kbi51fK91JDBGCMbUnx5lR4oEgwxkv9xm84SLZHLccT+kc0lfTueHD454eJFaYZayIlEmWiZVXULS2U0zWvrW5Q/6XGo/LtfmbrfBp1uXEQ/+sjYyS+Z6/DT3nhPUVhcRfewgE9TpPF8ahCmJ4SAg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796754261; c=relaxed/relaxed;
	bh=HsX9pmocFkHiLVWJTs1a6+yftp04E3FohqBXQOEXBNo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=f89aK4fJXrx8cjem7eMxHvDN/tKW8L5MALamcXQowZQk80zrwazaEI8AsFI6sQLM4jMO1PkmWHtfapmrDJDlycEurRJKP2c+LyMGTcfMv0vzmW0Segd075TmN7actlVQ9lR/+4EAgtN1MVgsR35EuF7Ua5KJIDDsmaoRXW7j7xUYvbcVBeoC9a9kll1/QHDgjAF0XtHiDrjpmPnaBSJTALwoYf3kctG9jY8meChjdst3tlZfa4MwgeU4yGnjAyB4zE40c0xN8maVrGr/EpQY3CpdQnFVh7WrJaRhPb3hKIlXP3Z4m0lDQV5J6h21amVp3q2CR36PlBhE9LhLKGjVZw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=d7Qm79VC; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::431; helo=mail-pf1-x431.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=d7Qm79VC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::431; helo=mail-pf1-x431.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x431.google.com (mail-pf1-x431.google.com [IPv6:2607:f8b0:4864:20::431])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkS6M6fNTz2yjR
	for <linux-aspeed@lists.ozlabs.org>; Wed, 09 Dec 2026 05:24:11 +1100 (AEDT)
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so58820b3a.2
        for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 10:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796754249; x=1797359049; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HsX9pmocFkHiLVWJTs1a6+yftp04E3FohqBXQOEXBNo=;
        b=d7Qm79VCc8DMkw5BqaTjMYa061fxaR4h09tMfOs66kQmVDiySpc7wLGaL6I+0RyCVY
         9s2Ydgl/1mzLK0LMk85g/shJhUXSUI55IIc2Pupu3i8YzpnXa5W5x6Wq1Xzne7DZ7nOJ
         0FQ3IeG9r5PMqFIvLx1tIEOSXVyWxjuQLhe/QIWz4MlRJgR0IKJuyJcozYBG0aXnceps
         H7wc8JEwTg3Xp1lyvty3JIxDe5YWmEcloNCOgk1BFGFNF4GgCmkCj8INhZU3No5sJFFL
         nsBxF0opYrUK1ixvSA2yi3vdLavkRLyQc6UaoxLhb8lFMnY2Ue8YWFqE0ENQpOEsE9mZ
         0Z7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754249; x=1797359049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HsX9pmocFkHiLVWJTs1a6+yftp04E3FohqBXQOEXBNo=;
        b=24lQ98xqKwb+odoXoHf4//m3uReMu2brzsqTbCRACFHSuzoL2L16L8nbCFVtII66ad
         D9TY1D26eYOCg0SCRF0XognRTFYcScERB+pb/wL9bIo9GuLNDB3tkZta9Pj296StWvTd
         V7iOLzg99nkilGmO+aJtfYbpZN4TOlLzP5Kv4XrIYCJ7cb9Pg6RRBd0YIveHsWYX11H9
         wrV3ANpDCOc349XzPlDdMS6ICLhJIKjjXTdlXWJHLw7Jp74HbjEnjWFqYNW8cjVTGygr
         wCmUDSTOWVPiUDswL6WwEhwDW2XF2EenVcqk64prklGluA6BRNQ+HX2kXOiOzlOam4Au
         AKxQ==
X-Forwarded-Encrypted: i=1; AL+hErGKr7K5jW56EBNZE+vALtAqt1NJMd3ox2MuvMl0otA6rRPmxQaajXIMCSXIzWUVjtXh6fglaKPwGzk7+gA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uE06Xr36y12hqYkHssmOCqOXuR06QZ2Zmhik4zuYXWR45yhs4Mn
	vcNtcSGZrkR2GolQlodDoz0wCmDDSSpzLcFBE85KTZJe7RPt3zAzp32wRScZ3cndAeg=
X-Gm-Gg: AZFdTZcOlHAFD4EKd1y+cvPDJ9ah/5DXQDKnw0OqLXBHwpqDlkW+fl09oWnkfn5Fkme
	dhOPaNM3FaIrVaeihBvbid7vN38HLLk0lEUyfjIloC7bcAoz6Au2+usWOzHaMbzV2K/nzPePpqr
	WEGehXwdU8EBfP+heXnIU+B6HcJKgPAEfCu/bEVjNymhHdOkMmkNjRhc/Ozovb/D7GXNx8svOdT
	jyTYZVmeZc9DbfW374iuEJgf6Jf8QK01pxY8Mw+/f6ubpcGhxhrD2QJISf66yHC7qo6KfY+gxI+
	nfwpPPjCQV7L2QWqEurI84l+2I6tzJu6eyklP+Mems1QZTM/EVrXotrxihrcEJxOWQSFPwIIf89
	RczDrw58PTB/1QTokuA9rNQtnZaHFV56yUEutnV0e5ObbQtWx2MdFgLdyxDb/aQAkWd+rpLGRe+
	my4A9ffEy//m3DJMUrA/yA0dFIIwBqc9rEOGunkRAr2u99Q9w2hY6C5t2hCm607Xy9joGxEkC2a
	721K/KW6c0AYnJtOUbGwn/3U616hqHZakxgJBuRjmuNOn2QACiFr4iwLp9rt7bR60LieUWWBy1Z
	Lx2NOzB04kVnvxDEdjXMsuDFjinIiCm1jh3kbC/kfj96s18Og1bF8FV+hL6pGPV+KekEZZVedTB
	b7nxDJ7IpUx0dTCWuYAALu35/AwYFMKm8n7E=
X-Received: by 2002:a05:6a00:1d89:b0:8e0:8137:5277 with SMTP id d2e1a72fcca58-8e4f8803051mr492891b3a.0.1796754249400;
        Tue, 08 Dec 2026 10:24:09 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm231503b3a.1.2026.12.08.10.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:24:09 -0800 (PST)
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
Subject: [PATCH 4/5] ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on probe and remove
Date: Tue,  8 Dec 2026 18:24:03 +0000
Message-ID: <211cdf480838c074d8a885d14988e6e3e5523a8a.1796754196.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796754196.git.william@wkennington.com>
References: <cover.1796754196.git.william@wkennington.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

npcm7xx_kcs_probe() currently requests the shared IRQ before masking
core IBF/OBE interrupts, leaves the channel enabled if
kcs_bmc_add_device() fails, and defers shared IRQ release to devres
after npcm7xx_kcs_remove() returns. In addition, both probe and remove
only clear IBFIE/OBEIE in KCSnCTL and IRQE/HIRQE in KCSnIE, leaving host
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
failure or kcs_bmc_remove_device() (before devm_free_irq()) on teardown.

Fixes: 28651e6c4237 ("ipmi: kcs_bmc: Allow clients to control KCS IRQ state")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc_npcm7xx.c | 72 +++++++++++++++++++++++++----
 1 file changed, 62 insertions(+), 10 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc_npcm7xx.c b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
index 7f8c8b09f..23f83832e 100644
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
 
@@ -69,14 +83,15 @@ struct npcm7xx_kcs_bmc {
 	struct kcs_bmc_device kcs_bmc;
 
 	struct regmap *map;
+	int irq;
 
 	const struct npcm7xx_kcs_reg *reg;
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
@@ -114,12 +129,12 @@ static void npcm7xx_kcs_updateb(struct kcs_bmc_device *kcs_bmc, u32 reg, u8 mask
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
@@ -135,6 +150,39 @@ static void npcm7xx_kcs_irq_mask_update(struct kcs_bmc_device *kcs_bmc, u8 mask,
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
+	 * Keep SMIPOL set while clearing PLMM and direct output latches.
+	 * Avoid RMW because reading SCIB, SMIB, and IRQB returns live levels.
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
@@ -145,6 +193,7 @@ static irqreturn_t npcm7xx_kcs_irq(int irq, void *arg)
 static int npcm7xx_kcs_config_irq(struct kcs_bmc_device *kcs_bmc,
 				  struct platform_device *pdev)
 {
+	struct npcm7xx_kcs_bmc *priv = to_npcm7xx_kcs_bmc(kcs_bmc);
 	struct device *dev = &pdev->dev;
 	int irq;
 
@@ -152,6 +201,7 @@ static int npcm7xx_kcs_config_irq(struct kcs_bmc_device *kcs_bmc,
 	if (irq < 0)
 		return irq;
 
+	priv->irq = irq;
 	return devm_request_irq(dev, irq, npcm7xx_kcs_irq, IRQF_SHARED,
 				dev_name(dev), kcs_bmc);
 }
@@ -199,16 +249,19 @@ static int npcm7xx_kcs_probe(struct platform_device *pdev)
 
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
+		devm_free_irq(&pdev->dev, priv->irq, kcs_bmc);
 		return rc;
 	}
 
@@ -225,9 +278,8 @@ static void npcm7xx_kcs_remove(struct platform_device *pdev)
 	struct kcs_bmc_device *kcs_bmc = &priv->kcs_bmc;
 
 	kcs_bmc_remove_device(kcs_bmc);
-
-	npcm7xx_kcs_enable_channel(kcs_bmc, false);
-	npcm7xx_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
+	npcm7xx_kcs_hw_quiesce(priv);
+	devm_free_irq(&pdev->dev, priv->irq, kcs_bmc);
 }
 
 static const struct of_device_id npcm_kcs_bmc_match[] = {
-- 
2.56.1.987.g2ec0ab4260-goog


