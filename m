Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E05CC606A32D
	for <linux-aspeed@archiver.kernel.org>; Tue,  8 Dec 2026 21:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ffx6CGj2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkXpP4XSWz2yR1;
	Wed, 09 Dec 2026 08:55:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::42a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796754257;
	cv=none; b=eybEeNUZwgYef/mB4wnGYmH8K6zjtolAmRgRRSMzz+IvuxmNLiMtT6fpRC6+gPLi+lq7yn308XKmp79SBD7peT3ls7Qb0R5VCMN+hnD5fLAo+3YJhomtyS7LZ6r1ZfLCLODp/XRgB4nJmcI3EYMRfoytmx2tiRNcvKGgrODP7d8GmwAERM5NU9xKyFQmbBoZ1G6omQqIOITPer9LOsiQ+0hO+tomZmeCSz074Q/pMT3fcNt1EFxW/gIp4r9mAccIPYiRarsizphfL/pLQ1sZ/DPB+KtNRWcO3SZlGJoiocGtStafqZh7UGRjbnn3lQAnHWObCK6WDs/TmofI/NciEw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796754257; c=relaxed/relaxed;
	bh=QzWJ4aPzK0xCRKASwRVLHtzfSFXf3yuvT5PLnLvyyFg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=mfUtVhlOtaKIMoy4jAp6oDiYUTBvXYKz+y9bdAKpCDpDYbxfjxkzep2Pj28a+yXBz5tty+Q0FfXCxC7bTX5BvE/EN6AdyU7A//wdPLpNLl/xhnh1JXAqsnGQFPCg0m5ymdEDQkl+aZx3Y195KE09OjCXerNxTSch8+rf9MgE8RcuMPahexocREUVmzW84QNkApIvNOZapqOUDIsfjIwTfh3MqCJAcw4xaZELfB099Pss9tW8IsCZmoHa/qM4bBY02AgQeiLN1PZX/h9ESmTJQxE4mo2zYr8T9JZmPwP2CjM5/TGIDbu3XiFRJysmXhWkSRZdxSfqNG22EG/tX/VYMQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ffx6CGj2; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::42a; helo=mail-pf1-x42a.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ffx6CGj2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::42a; helo=mail-pf1-x42a.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42a.google.com (mail-pf1-x42a.google.com [IPv6:2607:f8b0:4864:20::42a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkS6L4StRz2yR1
	for <linux-aspeed@lists.ozlabs.org>; Wed, 09 Dec 2026 05:24:09 +1100 (AEDT)
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8b2382bf051so79597b3a.3
        for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 10:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796754247; x=1797359047; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QzWJ4aPzK0xCRKASwRVLHtzfSFXf3yuvT5PLnLvyyFg=;
        b=ffx6CGj2IHuOcdQmNH+DtWukHWhaoBTCivJvICNzLhljSIdGDhB48T3I1CsZUWEiy8
         XBouiOW8utziuKiUIWu6OP982V2L1MbvurGoBPdPwA8FkfovBQRFHCpTmqYTBGb2lLJr
         z8VrNVWOoPck31L5TyvzfGooW4ZgMDj6guLmhZSy5YRHWIuYK1ihdzXXHxgnD8Jk9GZd
         YdfUpkAAr6W8oXqCFAdeTqY8OMIE5ul/25njym/q+UGdQjPDXprXLJOxv71Hs0PugDNJ
         QVDgpVnixkQsL5eOnTDcIxvrCt25xdOxfW5PTd8ZPq6/yB+ANSh5TtfxlxrrS4TXeqxh
         Xgqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754247; x=1797359047;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QzWJ4aPzK0xCRKASwRVLHtzfSFXf3yuvT5PLnLvyyFg=;
        b=mcoJshlbPWmY2dbElc+y6sEuuG1qASbChoSjCu8Po8x82//UcQNEtczcXdfer5Zu4l
         Y2+Pstvwi2ZDaABCz52KOD7fXjQNQY4B3GEEfWs0SH6Lzi5h+W81/T+ia3gxSFX9jVD1
         PKFWleKftBpA1PULxUbCMR67qdStURwK9EnEz/EZ2IfkynrqIi4V7ejoIMH3dVAkfQoO
         JgW9hOyMiPpH1l9z3N4YC4sHDj/YvmmHTM3NfsziwU0Cau02HVzkSRxveaLMao2IOHXl
         DEZHyqmjhXnPnAQ63BJO0U8y07WY2KaNkdh+YYQ7cDEAaytzJumeuLl/rjYGWd/IRJNK
         LaSQ==
X-Forwarded-Encrypted: i=1; AL+hErFYA61Gd/eEGOojJ73/Hlz4K0mHUPKhL3Yxfe3bbhKRRr7xJBnme37ybz5kQFQjPhoiAnhTuFNw8hI3PUU=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9ZqtktCpWMwnR3ij8LVXFMOD4nXJbuazFaz9IWt7My17obVPkV
	L6OSOIPMBVDhqLtmBtSPK384d0ue+fpN4STSUzS2xVcSOsqA6QsTE2T4vLNSrkqVQQw=
X-Gm-Gg: AZFdTZeYj7/aXJC4yoWjCtpwbiuT0gzJZE3tf6P+/Iq+DAPKc4s5fVRhODv0zDIkXFQ
	9eGI/gkiU705Kh6uvWrMc5NM/55l1NUgJdASkLJe2xUkYnGqFn4cNrRwp3yJRMUheWdsD+gCTgA
	I2rH7X//f2jN59n9JcUEXdlKXFv9x5TUr24w6hwcP9+wjK+hnNDUupk4wwGqOl9PbPaZ2iAt8qC
	iWgXS5217vwbKK1Lq5TpPjjJYsQsiCAT38TB0Vd5z+KPdZqSFCdGmPE8VXtrZCDlVTEZiaVvI0E
	kuD97vDrIpqINhh6wQnfLsH5FenGk52PdheXLxy2r2wFleAaufrC5YuxF68cFKfJB43VCVp54iq
	V9Z5cWHP4S7+3w/72CvUgBmQCCkfPRg9zD5LemkML7YoxZ71vodamyhqE1yUIkOF9j2d3ZZ1B48
	CY4VuQKTSe8TPXjrblpJvwnplr4t7vqcSGZvk1e5gEsMC6x6lcjzAAPdxBMAGcIDX8c19658sV0
	SmV6wuficRimBPrVCePWMvBQ4PKaPviXJCTi9BCVnGqoiuX+XouTV7bEs7ELwYBsEwSQEBUtmLu
	l+lHX88nunoNVMmQJrBgooA4m0YhCRxdUCc90dU/ZloZcRfaraWPNUY0khXVu/DMeTJYrTpKaiF
	qYtU3IMfH/LMDvw==
X-Received: by 2002:a05:6a00:2e91:b0:89f:37a0:b2cb with SMTP id d2e1a72fcca58-8e5004a08e5mr401287b3a.49.1796754247559;
        Tue, 08 Dec 2026 10:24:07 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm231503b3a.1.2026.12.08.10.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:24:07 -0800 (PST)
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
Subject: [PATCH 1/5] ipmi: kcs_bmc: Initialize device state before requesting shared IRQ
Date: Tue,  8 Dec 2026 18:24:00 +0000
Message-ID: <06c75c6fad17eec3b6b1322ebcd2fc0b72234d09.1796754196.git.william@wkennington.com>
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

Both kcs_bmc_npcm7xx and kcs_bmc_aspeed request their shared IRQ before
calling kcs_bmc_add_device(), which currently initializes kcs_bmc->lock
and kcs_bmc->client. A shared interrupt arriving in that window enters
kcs_bmc_handle_event() against an uninitialized spinlock, while moving
kcs_bmc_add_device() ahead of IRQ setup instead exposes client chardevs
before the IRQ is ready.

Extract kcs_bmc_init_device() to initialize kcs_bmc->lock and clear
kcs_bmc->client once before requesting IRQs in both device drivers.

Fixes: 7cafff991e32 ("ipmi: kcs_bmc: Decouple the IPMI chardev from the core")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc.c         | 10 +++++++---
 drivers/char/ipmi/kcs_bmc_aspeed.c  |  1 +
 drivers/char/ipmi/kcs_bmc_device.h  |  1 +
 drivers/char/ipmi/kcs_bmc_npcm7xx.c |  1 +
 4 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc.c b/drivers/char/ipmi/kcs_bmc.c
index 8b1161d51..c821b1979 100644
--- a/drivers/char/ipmi/kcs_bmc.c
+++ b/drivers/char/ipmi/kcs_bmc.c
@@ -101,15 +101,19 @@ void kcs_bmc_disable_device(struct kcs_bmc_device *kcs_bmc, struct kcs_bmc_clien
 }
 EXPORT_SYMBOL(kcs_bmc_disable_device);
 
+void kcs_bmc_init_device(struct kcs_bmc_device *kcs_bmc)
+{
+	spin_lock_init(&kcs_bmc->lock);
+	kcs_bmc->client = NULL;
+}
+EXPORT_SYMBOL(kcs_bmc_init_device);
+
 int kcs_bmc_add_device(struct kcs_bmc_device *kcs_bmc)
 {
 	struct kcs_bmc_driver *drv;
 	int error = 0;
 	int rc;
 
-	spin_lock_init(&kcs_bmc->lock);
-	kcs_bmc->client = NULL;
-
 	mutex_lock(&kcs_bmc_lock);
 	list_add(&kcs_bmc->entry, &kcs_bmc_devices);
 	list_for_each_entry(drv, &kcs_bmc_drivers, entry) {
diff --git a/drivers/char/ipmi/kcs_bmc_aspeed.c b/drivers/char/ipmi/kcs_bmc_aspeed.c
index c99e6ac64..5c1ce4eec 100644
--- a/drivers/char/ipmi/kcs_bmc_aspeed.c
+++ b/drivers/char/ipmi/kcs_bmc_aspeed.c
@@ -595,6 +595,7 @@ static int aspeed_kcs_probe(struct platform_device *pdev)
 	kcs_bmc->channel = channel;
 	kcs_bmc->ioreg = ast_kcs_bmc_ioregs[channel - 1];
 	kcs_bmc->ops = &aspeed_kcs_ops;
+	kcs_bmc_init_device(kcs_bmc);
 
 	priv->map = syscon_node_to_regmap(pdev->dev.parent->of_node);
 	if (IS_ERR(priv->map)) {
diff --git a/drivers/char/ipmi/kcs_bmc_device.h b/drivers/char/ipmi/kcs_bmc_device.h
index 17c572f25..f4f0d92a8 100644
--- a/drivers/char/ipmi/kcs_bmc_device.h
+++ b/drivers/char/ipmi/kcs_bmc_device.h
@@ -15,6 +15,7 @@ struct kcs_bmc_device_ops {
 	void (*io_updateb)(struct kcs_bmc_device *kcs_bmc, u32 reg, u8 mask, u8 b);
 };
 
+void kcs_bmc_init_device(struct kcs_bmc_device *kcs_bmc);
 irqreturn_t kcs_bmc_handle_event(struct kcs_bmc_device *kcs_bmc);
 int kcs_bmc_add_device(struct kcs_bmc_device *kcs_bmc);
 void kcs_bmc_remove_device(struct kcs_bmc_device *kcs_bmc);
diff --git a/drivers/char/ipmi/kcs_bmc_npcm7xx.c b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
index 75c2efd91..7f8c8b09f 100644
--- a/drivers/char/ipmi/kcs_bmc_npcm7xx.c
+++ b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
@@ -195,6 +195,7 @@ static int npcm7xx_kcs_probe(struct platform_device *pdev)
 	kcs_bmc->ioreg.odr = priv->reg->dob;
 	kcs_bmc->ioreg.str = priv->reg->sts;
 	kcs_bmc->ops = &npcm7xx_kcs_ops;
+	kcs_bmc_init_device(kcs_bmc);
 
 	platform_set_drvdata(pdev, priv);
 
-- 
2.56.1.987.g2ec0ab4260-goog


