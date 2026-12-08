Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 646E0606A31D
	for <linux-aspeed@archiver.kernel.org>; Tue,  8 Dec 2026 22:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k3ID50wW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkXxB0ndfz2yl0;
	Wed, 09 Dec 2026 09:01:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::430"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796754258;
	cv=none; b=X3KAxf7TfSPDgJmW4H9RIqutAbROnviuUTc/LJrBU1RA7CiB1bOBf+h6Il/Uo1cITUWuj/EEUVU8P4s7U3xvmHt2bSkaxY6tnqBxX/q0Fu03e3kg/UopCL7p4CnvMeLGna5i0GhVLuCYhGd7s8D3iJKXz1GIj1JcH877d+zvRWw6nA9oD7AgBVUO4jM/JjiG/EUvV5E1qV9kqXyLfvXwctef6VLJyUOSPIWAA7XbtBRANQB32qLAGSP+o4cH6R9a4vkJddz8ptm+UfTLJrvTRgJBNqVPuN6mgWxEmIFA2SWH2qbU35dTyIltfMb6PN61gEQkEqsd0rMQDINJYe2c9w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796754258; c=relaxed/relaxed;
	bh=q5H31Yukye/ZS9YlGqxzzzCvB3X9ibxb2GhIeLCs100=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=AjKUfuYX/CRBziAGrPiJl4dHyyPnh2rRXDgdHc83XcTRjbG8RAkE2k3OCuFHM1ev4DxQ5ixklu1Oh7x0EUhBBXCO1Ua1O76gmpxLwQs3mV9GaKI3yTuZc5TpAPMO18K/sL3RsJttke+kXXFqxD0pxD7xNW2MUDLTqUlw0FqqQno5JgoW+gXhwOXTe2Z08a5nSjaGSkkBRDWjv42CPtce6oECjqFQSXEBVvBeqEhEFUPjSkSxXzFyrDtR2nG8LoSos43yNeJ7YnIZcrSF7nbL/wDeCVVLxfowuNrR+d9io7/q7CIpfB0YWq/s4ZoQvTMUsIXFezWbGdqqMnMW8wBZmA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k3ID50wW; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::430; helo=mail-pf1-x430.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k3ID50wW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::430; helo=mail-pf1-x430.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x430.google.com (mail-pf1-x430.google.com [IPv6:2607:f8b0:4864:20::430])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkS6M2wHNz2yhb
	for <linux-aspeed@lists.ozlabs.org>; Wed, 09 Dec 2026 05:24:10 +1100 (AEDT)
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8b271e573adso63331b3a.2
        for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 10:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796754249; x=1797359049; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q5H31Yukye/ZS9YlGqxzzzCvB3X9ibxb2GhIeLCs100=;
        b=k3ID50wWOUPtxXFG3iJJx8IzwNPFXOZ7ZQIzx59hZqusYVsoPlpDdljGgq9tAkmqbS
         uWcATVge4aVjV35GHNg5+NXkj4j4pq2KaV5EX43N3QCgQcpmE4zjESU5J+Iq3elP3hUp
         0tWHaSManemVAXiK+LAWQftugj0/iHSD7L7FLwmHXS9qJTjvXwIEh/mj2KzDxdEsoEMq
         I++qzbgsyQd3BeQUQS1EOlZkCY9BKQV8a4WLab9OHEwMGJN3NeRSui7JHtDZ+SNTFNjQ
         QdvVl5GMM93J1/SRWHloQ5JF6cofunY/EaQY5t2jpVCqlHglsZYKukTDwCBwD5C3Lx0A
         1thA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754249; x=1797359049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q5H31Yukye/ZS9YlGqxzzzCvB3X9ibxb2GhIeLCs100=;
        b=jvGqE7WuTXn3rXW3rdp6odPJE8OMl1AnSICmVN1SQby4vetNRRqco99pm9BZK3JaMd
         ac/EHpljdAf4l3THMSAgpPRVBduKiyQukJ3zcFGx3ALLez9Jct6aquS+LbijeZ1u7Tw6
         GDcBLOA/UoZuNCgavz9ytre77rcv/lV0EHT6tEKlRlyl/aQHQ6RzONyw+tc5RXbMxdr0
         e+lDs5/swIKcnU24oxKWn7I7k3O3QcVbjjgMm4/KHMWwiTa/lWA8RT5L6wlZTdXhdHDy
         YNnTFaz4wxFkXhd5Vuys/wwOLLVCjcpdch2GPEp5Waz+XJnctKyvY/ffHLixSB5XaAX5
         oLiQ==
X-Forwarded-Encrypted: i=1; AL+hErFSUNEegi91UpbeOHEMSjd1cFvKgx8U+gq+rFnWvbM40PJLuRGPnCCVcEvw5nvF1qLjU6tEnHqcoZuMcCg=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8nXatfEBybaKQIG6ekcuoBb05lpxUsnPSnLbkci8KmWQflOsCX
	N+i/6L0hJjXJB34fKWy8zZC/EwpaA5b98iTFPm+QPmmvXlh2qlLaE4Wh0nnV0rSHHRU=
X-Gm-Gg: AZFdTZcTumzEKMnklWrxvmp60u38LRHBoAz23aj0o66Lpv6zQPIpbyyG4OHvGIc8zq3
	D67Zv4GAiaAaKU4TrpkGKlbVmgx1t0UtCrJCBEgua3KSd/PYrO2PBUSZXXW9daqsL10wvsU69sP
	s+sHg8oqks8qUuC+zhse44XZAZrxdtj3YahWQlOKMV5mO2OwmxRLWiYwp6Ub92JSfh/aGFM3Hun
	gQ2D4lxZpnV0qhxRX5GFbxizlky7HXoOhJZQiQ/+tcfIXwN2YuVSRM5PFhShwwO0wHGVdwrsngm
	VLMenXJMGvBwe2PvM41+7rQj7gUYVrYczMixsXSH2U1S/Ih7CW0DlJNhO1KpoCs8i6+Yy9bycBR
	W599EiJ3BMPhLJLg7iJnqNM+Fa5rC+X32w6WoSTku8rggsazcFfzN19TU+FzEJsv2BS6JA106sM
	hIyNjEAFsgip/yb+pKaQOvNszkS3nwbI1+14nQ6Z+LRZ9zS0mpsFJOu3JRIYqUdjQSfHFZWVUjI
	vihsCBhoUBWeclR5KtV0WbGdteDg18Fi6FQIqEtBlnFnkOUk/VDxD6QDCg1pZKTRS2bS71WGP8w
	XUGWVZtrKpuqVnfhPXnEyQi1puJoih1iqRagyPxrxAV38SboHYMtLmK8251WNTTV0rByL4ctO7E
	sMMSHU90w9TtHqTC21OC/4UG7nIdtu18nsao=
X-Received: by 2002:a05:6a00:1304:b0:8e2:eb33:2640 with SMTP id d2e1a72fcca58-8e4ff9ca619mr389511b3a.24.1796754248818;
        Tue, 08 Dec 2026 10:24:08 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm231503b3a.1.2026.12.08.10.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:24:08 -0800 (PST)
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
Subject: [PATCH 3/5] ipmi: kcs_bmc_aspeed: Mask IRQs before request and unwind probe failure
Date: Tue,  8 Dec 2026 18:24:02 +0000
Message-ID: <6235a845b51a6ad99609c984d362dccc5da8822d.1796754196.git.william@wkennington.com>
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

aspeed_kcs_probe() currently requests the shared downstream IRQ before
configuring the upstream IRQ and masking IBF/OBE interrupts. It also
returns without disabling the channel, masking interrupts, freeing the
IRQ, or stopping priv->obe.timer when kcs_bmc_add_device() fails, which
can leave the channel enabled or the OBE polling timer racing with
devres teardown.

Configure the upstream IRQ and mask IBF/OBE before requesting the
downstream IRQ, and share a teardown helper between the
kcs_bmc_add_device() error path and aspeed_kcs_remove() to disable the
channel, mask interrupts, release the shared IRQ, and synchronously
delete priv->obe.timer.

Fixes: 28651e6c4237 ("ipmi: kcs_bmc: Allow clients to control KCS IRQ state")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc_aspeed.c | 42 ++++++++++++++++++++----------
 1 file changed, 28 insertions(+), 14 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc_aspeed.c b/drivers/char/ipmi/kcs_bmc_aspeed.c
index 5c1ce4eec..a1ce4c15e 100644
--- a/drivers/char/ipmi/kcs_bmc_aspeed.c
+++ b/drivers/char/ipmi/kcs_bmc_aspeed.c
@@ -114,6 +114,7 @@ struct aspeed_kcs_bmc {
 	struct kcs_bmc_device kcs_bmc;
 
 	struct regmap *map;
+	int irq;
 
 	struct {
 		enum aspeed_kcs_irq_mode mode;
@@ -476,6 +477,7 @@ static irqreturn_t aspeed_kcs_irq(int irq, void *arg)
 static int aspeed_kcs_config_downstream_irq(struct kcs_bmc_device *kcs_bmc,
 			struct platform_device *pdev)
 {
+	struct aspeed_kcs_bmc *priv = to_aspeed_kcs_bmc(kcs_bmc);
 	struct device *dev = &pdev->dev;
 	int irq;
 
@@ -483,10 +485,28 @@ static int aspeed_kcs_config_downstream_irq(struct kcs_bmc_device *kcs_bmc,
 	if (irq < 0)
 		return irq;
 
+	priv->irq = irq;
 	return devm_request_irq(dev, irq, aspeed_kcs_irq, IRQF_SHARED,
 				dev_name(dev), kcs_bmc);
 }
 
+static void aspeed_kcs_teardown(struct aspeed_kcs_bmc *priv,
+				struct platform_device *pdev)
+{
+	struct kcs_bmc_device *kcs_bmc = &priv->kcs_bmc;
+
+	aspeed_kcs_enable_channel(kcs_bmc, false);
+	aspeed_kcs_irq_mask_update(kcs_bmc,
+				   (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
+	devm_free_irq(&pdev->dev, priv->irq, kcs_bmc);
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
@@ -611,11 +631,6 @@ static int aspeed_kcs_probe(struct platform_device *pdev)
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
@@ -628,11 +643,18 @@ static int aspeed_kcs_probe(struct platform_device *pdev)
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
+		aspeed_kcs_teardown(priv, pdev);
 		return rc;
 	}
 
@@ -648,15 +670,7 @@ static void aspeed_kcs_remove(struct platform_device *pdev)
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
+	aspeed_kcs_teardown(priv, pdev);
 }
 
 static const struct of_device_id ast_kcs_bmc_match[] = {
-- 
2.56.1.987.g2ec0ab4260-goog


