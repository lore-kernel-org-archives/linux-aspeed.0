Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF947606A31A
	for <linux-aspeed@archiver.kernel.org>; Sun, 13 Dec 2026 01:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=JwPfDbHh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn4n145Krz2ySS;
	Sun, 13 Dec 2026 12:03:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::630"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797123797;
	cv=none; b=VPH3ESxKPs2qZCe3n6eWegUv6ZsTMifce+scwLek46F6NQvFBfKFyBVEecI3OkUZmxS9MAum8rHARjuUtP7luNuVdAIdK4i9S7HhGnW0vV2wnr24/2ZMI2BJpbH19l33/CjQQuXOvg9hGRKTuVHN8ow5oBFfOuNj/9qiFzco3B5EIGowTxndxpFcrXDt/Eq8JjJchOuVHmTMUZ7jZdLkAy8RAPhun1yazsQnMJ8PoEzKPgOboOzrERvnQFEa81icDMLnFBQ7vEOhbueGsWE2e8/vWBEjThKfIGR028k38/LmOb/k2NpujmhrFkmCfynSAITgelG+A6u8+M0Te434vA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797123797; c=relaxed/relaxed;
	bh=LDnNkmY5slcOXJEvp4koZGkyrBR5U8ipb8rEZ8wHN6s=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=hwrkWm7eFIVrk5ovORxFeP9pvfm7s5LXPFoHs7MS1VL+jtenI9K+QRpJi8T9VB1/XSnkbUaCBBC42m+6nWXFCRhMB0Ue3/u2x+s0hOyaen/SL4PWzl7vidu4bYPDi9iB8wxZMJ+Tcuztzsp7HwpeqoBS3Oth5qR7DAmmDMRECfmy+0+CK/cgiHUeSMMNhYa8FjwpKuG4YtWEvTXB40/Mzv0Hl0KoYzeKJSU9aqZgRnVOHs7+NM7LfsYQfRGf6N2KLCUOjtFPudB/AsAqbXQuXEjjgkx3a8xEQ0pXo/nkBjTcJ+l1fo7wvyDx+8n3YWHtSCeQD6DtvnGZJphc8BK6FA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=JwPfDbHh; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::630; helo=mail-pl1-x630.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=JwPfDbHh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::630; helo=mail-pl1-x630.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x630.google.com (mail-pl1-x630.google.com [IPv6:2607:f8b0:4864:20::630])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn4mv1ysxz2yjq
	for <linux-aspeed@lists.ozlabs.org>; Sun, 13 Dec 2026 12:03:11 +1100 (AEDT)
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f0481b35c9so11559295ad.0
        for <linux-aspeed@lists.ozlabs.org>; Sat, 12 Dec 2026 17:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123789; x=1797728589; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LDnNkmY5slcOXJEvp4koZGkyrBR5U8ipb8rEZ8wHN6s=;
        b=JwPfDbHhW+J5/JOqhuAHbCVUvAFZub/MGU8trxATLVlO8wxfM2cuxZ5XeRaJgpOdCP
         2H3DpqKtUF0yxeDhWPNnPuHM4YTs3SFrYhvfV43cuKv0xAIqxrIPuxVnHkWLMYZKDvrm
         5EjKIcWQYYNcjQUFGVDztNnEyUesaKbIdhbkpc43jZTBF19p7mmpIfo9qOTdpp+xFr6U
         ve09/QWW2FnI+7NhIcV7D+4JhQ82mJNeZV5GgAQH5e5UdgA7uu+gZMsGFelhgfcmAqWn
         34JPym3MbBN4RdtXi8LLip3ibvy07j962iNg9m6bCc4V3VjW90UTf2kDke4TAfOS35nP
         Pzqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123789; x=1797728589;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LDnNkmY5slcOXJEvp4koZGkyrBR5U8ipb8rEZ8wHN6s=;
        b=KBHcI3cq22pUKhRy+lTwe2blXKS2xcsXrwvPNVIKfX0vCOOBz4WNtmi5Qz9Vv0vdHP
         aik8y0S5/WQA2qyBCykP8OT5fykQSyBydvPQsjpaagQpnx0t0YOdLFyS6pjtkItRigvC
         eovdx/Eqyog88/+hG7quogPhQVNP4NSush5LmOQaHF9LTgYhghfXjniMBqWwA6n344sZ
         OW451UJv4cxvYkrNZsIdMTyejX2mrTPXRjUgLmCxHTwLgPmP//bQS9rFE2g5wbXufSSe
         MkFUnS/n5BEvXH/lHv/6X61lQkv7Q9a67o714rmDcBWNGhBHegKKW9CWuTNWty/w86nJ
         vIOQ==
X-Forwarded-Encrypted: i=1; AL+hErF6L64cZ0MiG+PCRuby3MbK8Up7K4aUbOXrPYkGMOsw5iiC5i8H3JlAAonYgqPXp2v55xInsR5x5qGRnbc=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEIgnPdbhx3vVuFGLmixUOURQNWR+KLBZ5R4C7bgCuCVyWFuVIA
	qu1n2Uri/CTdR8d1B0sEKyQQcCZEQnGFCpPlUSByhzNa80/UxSLbn5DVf0UjQfykS0I/k+ek1lO
	iAFjATQr2VA==
X-Gm-Gg: AZFdTZfaxV3MZkDcKOEn6Zx47vPYkVzoeBqVnFOoQHB3FVo5/Qkw+1MaOsoYJb3YIEh
	gLVuia6wbXA5jdpLyMV/NsKqkCPLuQZtdjXxJUkMyUxRkmR9q4Y1D3Rhu7fp8SWjRO+H9syDZ5r
	D0p9xR5W9a4Vg6SrcIh6TD3ZEC8qHlFgd6FWvPEjrIeGyNTfEqU+Yng62FCw60GpniEVcz0XnDP
	QZ1Gn6VK5C+e4in+x0PKGNYwIcQ+iH8JKQMsq1RqvIZzb6BnldGU6Hkm5yJ8zgssVlOARpi/Xis
	aoprOM51hDa/hBCX3rCaZjcOgicfzgzoewgwgDZxON9kyKWY9/DVSUMQQjfp4bfWMRwGh331Tw6
	GSb70iV86KZGMyJY+tUbdUGUS2UWhBop7NzwJFXqIyoSFhuLaIioMjPxfXVP4Z/hC4I22S3s9e4
	LljTDN6duAUIxvyPfS7JxcWa9hzmVZXkkUwMV22cKSrKeF8j0UgxxZv8FhW82Vi9KvytUJfN2if
	Ldge+O7G+d/zPsSNHU4JyN9oIVKQlXNlXm7k3zY7qo9OlMHXJhSpKyZutDBpudbSAHx63DvWnCG
	jyE7/IZbhAaRS2rozHXRaTV8saaf9mE979zUd/7dcGILiuJ+jIS0P8itbJpZtfh4IfsuHc+YCes
	tGImePL7/BU3nug==
X-Received: by 2002:a17:903:184c:b0:2ef:d46a:aa2b with SMTP id d9443c01a7336-2f49f545f2emr20310535ad.38.1797123788886;
        Sat, 12 Dec 2026 17:03:08 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f63sm9830005ad.12.2026.12.12.17.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:03:08 -0800 (PST)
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
Subject: [PATCH v2 3/5] ipmi: kcs_bmc_aspeed: Mask IRQs before request and unwind probe failure
Date: Sun, 13 Dec 2026 01:03:02 +0000
Message-ID: <9247d5537a2511f28b2b0e42d9e9fa544c6dea75.1796936388.git.william@wkennington.com>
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

aspeed_kcs_probe() requests the shared downstream IRQ before configuring
the upstream IRQ and masking IBF/OBE interrupts, so the handler can run
while the interrupt enables are still whatever the bootloader or a
previous kernel left behind. When kcs_bmc_add_device() fails, probe also
returns with the channel still enabled.

Configure the upstream IRQ and mask IBF/OBE before requesting the
downstream IRQ, and share a teardown helper between the
kcs_bmc_add_device() error path and aspeed_kcs_remove() to disable the
channel, mask interrupts, and synchronously delete priv->obe.timer.

aspeed_kcs_irq_mask_update() also arms priv->obe.timer without looking
at priv->obe.remove, so a caller that arrives after teardown can restart
the timer that teardown just stopped. Check the flag under
priv->obe.lock before arming the timer.

Fixes: 28651e6c4237 ("ipmi: kcs_bmc: Allow clients to control KCS IRQ state")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc_aspeed.c | 48 ++++++++++++++++++++----------
 1 file changed, 32 insertions(+), 16 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc_aspeed.c b/drivers/char/ipmi/kcs_bmc_aspeed.c
index 5c1ce4eec..0214cfc5f 100644
--- a/drivers/char/ipmi/kcs_bmc_aspeed.c
+++ b/drivers/char/ipmi/kcs_bmc_aspeed.c
@@ -425,8 +425,15 @@ static void aspeed_kcs_irq_mask_update(struct kcs_bmc_device *kcs_bmc, u8 mask,
 						      !(str & KCS_BMC_STR_OBF), 1, 100, false,
 						      &priv->kcs_bmc, priv->kcs_bmc.ioreg.str);
 			/* Time for the slow path? */
-			if (rc == -ETIMEDOUT)
-				mod_timer(&priv->obe.timer, jiffies + OBE_POLL_PERIOD);
+			if (rc == -ETIMEDOUT) {
+				unsigned long flags;
+
+				/* Never re-arm the timer once teardown has stopped it */
+				spin_lock_irqsave(&priv->obe.lock, flags);
+				if (!priv->obe.remove)
+					mod_timer(&priv->obe.timer, jiffies + OBE_POLL_PERIOD);
+				spin_unlock_irqrestore(&priv->obe.lock, flags);
+			}
 		} else {
 			timer_delete(&priv->obe.timer);
 		}
@@ -487,6 +494,21 @@ static int aspeed_kcs_config_downstream_irq(struct kcs_bmc_device *kcs_bmc,
 				dev_name(dev), kcs_bmc);
 }
 
+static void aspeed_kcs_teardown(struct aspeed_kcs_bmc *priv)
+{
+	struct kcs_bmc_device *kcs_bmc = &priv->kcs_bmc;
+
+	aspeed_kcs_enable_channel(kcs_bmc, false);
+	aspeed_kcs_irq_mask_update(kcs_bmc,
+				   (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
+
+	/* Make sure it's proper dead */
+	spin_lock_irq(&priv->obe.lock);
+	priv->obe.remove = true;
+	spin_unlock_irq(&priv->obe.lock);
+	timer_delete_sync(&priv->obe.timer);
+}
+
 static const struct kcs_ioreg ast_kcs_bmc_ioregs[KCS_CHANNEL_MAX] = {
 	{ .idr = LPC_IDR1, .odr = LPC_ODR1, .str = LPC_STR1 },
 	{ .idr = LPC_IDR2, .odr = LPC_ODR2, .str = LPC_STR2 },
@@ -611,11 +633,6 @@ static int aspeed_kcs_probe(struct platform_device *pdev)
 	if (rc)
 		return rc;
 
-	/* Host to BMC IRQ */
-	rc = aspeed_kcs_config_downstream_irq(kcs_bmc, pdev);
-	if (rc)
-		return rc;
-
 	/* BMC to Host IRQ */
 	if (have_upstream_irq) {
 		rc = aspeed_kcs_config_upstream_irq(priv, upstream_irq[0], upstream_irq[1]);
@@ -628,11 +645,18 @@ static int aspeed_kcs_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, priv);
 
 	aspeed_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
+
+	/* Host to BMC IRQ */
+	rc = aspeed_kcs_config_downstream_irq(kcs_bmc, pdev);
+	if (rc)
+		return rc;
+
 	aspeed_kcs_enable_channel(kcs_bmc, true);
 
 	rc = kcs_bmc_add_device(&priv->kcs_bmc);
 	if (rc) {
 		dev_warn(&pdev->dev, "Failed to register channel %d: %d\n", kcs_bmc->channel, rc);
+		aspeed_kcs_teardown(priv);
 		return rc;
 	}
 
@@ -648,15 +672,7 @@ static void aspeed_kcs_remove(struct platform_device *pdev)
 	struct kcs_bmc_device *kcs_bmc = &priv->kcs_bmc;
 
 	kcs_bmc_remove_device(kcs_bmc);
-
-	aspeed_kcs_enable_channel(kcs_bmc, false);
-	aspeed_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
-
-	/* Make sure it's proper dead */
-	spin_lock_irq(&priv->obe.lock);
-	priv->obe.remove = true;
-	spin_unlock_irq(&priv->obe.lock);
-	timer_delete_sync(&priv->obe.timer);
+	aspeed_kcs_teardown(priv);
 }
 
 static const struct of_device_id ast_kcs_bmc_match[] = {
-- 
2.56.1.987.g2ec0ab4260-goog


