Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A857F606A31D
	for <linux-aspeed@archiver.kernel.org>; Sun, 13 Dec 2026 01:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ojRpSPlw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn4mz0kfnz30DZ;
	Sun, 13 Dec 2026 12:03:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797123794;
	cv=none; b=bnFNOppJV3hCXZNYyYnoaqQBcPAe9fb0Zf9+OLTe3q9uj08F/8ZQuEx7VbxECWfsVk5Q6cSBJj9vGaMrf48+5hmccZFu2amx5flHRkVwhPLAJMkQX95JcSI0oILEpULWV2F8Hl+NkLBOVkADaHqQFQEwESO3S734dAWndS1sBPb/UPmye4eTFMqiwPXrpmFrnKpdTFG0Ophbn1JK9apeo0iHhzN6YxTI6epoYRxP+2MEb8xHHhZen0sf3Wm2+7H1pf6fHGTMTJEiQkofizANujrkB5qznhiRPcNAG5CuvpB1Dm6tepPG6huqGaodQREQ2nosaoj8fTPJBsegglVjMw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797123794; c=relaxed/relaxed;
	bh=o4YUdK5DuusDbH9hCMUDSA2g2QBwbYbYW6py4s66WwA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=WWj4ZPPc/c0iJmVVnVBR+Xqc+dUzuJsjulLBCfRYcXwc1hQPsDx07haWtacuvtArERFJRAMg4uawY8pdV2ZQOK+Xe6tNhyZ5/kfShRDY7CIScUGoY6jeYDQRNaHX3qeZxdrLuUjnLShWhLW7Tp21iUMrWm+zNnj9S4/h0vMRrn8LE4kqL1QGjxx10XJOc0amsIZPPKJ5gw+Q5qsMn1mpG/6RFnP1merlG72lPCWVIE3AdvP4YVrUl6vV7IuCjdcClgNAC9OTaIJvwjzeVrrpOvR62d3cY5afU7wBA8MJmZz9l7AyALbW199CMEMWHWQdWOReBA3lxLA9sybXkUWq7g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ojRpSPlw; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62d; helo=mail-pl1-x62d.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ojRpSPlw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::62d; helo=mail-pl1-x62d.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62d.google.com (mail-pl1-x62d.google.com [IPv6:2607:f8b0:4864:20::62d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn4mt4WRFz2y06
	for <linux-aspeed@lists.ozlabs.org>; Sun, 13 Dec 2026 12:03:10 +1100 (AEDT)
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f0621eec70so20664745ad.2
        for <linux-aspeed@lists.ozlabs.org>; Sat, 12 Dec 2026 17:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123788; x=1797728588; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o4YUdK5DuusDbH9hCMUDSA2g2QBwbYbYW6py4s66WwA=;
        b=ojRpSPlwSEsNybbyz+atdVQCTtz2Lxqo0Tr3UFbDTkiI3DLjtP8SqVWdykKA+ylyVw
         E0/9f1JoKgnYK+Id83l6zT491k8kAyEh8hgHLHRoVEB0CwmNc7/HUygRDWGBT85tRMum
         II6Th6ZKWhJTQoi4C0GuMQbUUG8HTEoq1N8/9h7Z5z6feYWkAqKTNGTFuKDbwBnny8VS
         zKnecM13+3VA6qUBZdlBz3wAkO1q+Z6hFKG6F4NVQnLRil9OL17lB1MH0wcbcQg8Jxj+
         3rFuI/VOIp5Cs0YGF8AoZuxzKT3Z4SLN96MqHSYfgYn9lbAe3GuFCEsHK4AiXE/DNQse
         B8ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123788; x=1797728588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o4YUdK5DuusDbH9hCMUDSA2g2QBwbYbYW6py4s66WwA=;
        b=Zzae539AWhIqUkzwFGgeFf4Po2pz7RxiBIWjxOjkmZ4Z0B94ehznA/SKUvawtgYItk
         E3G6kMF2kKS48B3MB5q3UH+Vt0qHPk1RN8nRImuEbKyeZ0yBFfca+Uflmi2UNE41O5k2
         0uDPBw1yfDlTKpmPU4DYeAQNC0NAbM+gmCNalGUJ5r5BQL+UjDNA1OolpN0HsHJdpsug
         TqiWxbTl2OMythMrMSDMhv+8hlFuSJENJKBitYFg1Yh/ygCuXz/kmU85BYmJfFCP4QyE
         4C8SKonNy4lNJ+CHmoBZG1lkzuprdz3tTU8exgd3T2MT2aHxyiE+5pUl/vgga7zvUtHL
         WaNA==
X-Forwarded-Encrypted: i=1; AL+hErEG6dMwcnFaAvwAKEdtDvXzw8X3pgOZxf598spZULeC+LnOGRbQUTzk4bEEExDqWALlu/j1syWZkX1/xps=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uF/jzx8BQdsd5E+VH1BMqjveirNY67CSUZ98J2OSxWLBnGAahMs
	YdmpGN2xmIa8ym9m/jA4RPnJ77entn+ocCQgdZz+k61eN0JJlazjc62YlLrOZSDLcP0=
X-Gm-Gg: AZFdTZcAmJ6qjZnHF2N+KQQ/IV89K3oWpVBV3WI+HSP4jVC37bpitCEijVsD2pEAas7
	rg+n29YmkAurSRA8sTZTuzehBsdCZwKqwDF143nSy+yQ/xUIYSWxU8hq9Ik6hXRKPwHgTo40Zlh
	o88q5UPjSKy+BLrqjOu/C8lbP7MWTCMTe1oOkxT/Q2zfbHGE7MtQv1v9P3p96rE7C/F8m8WywX7
	kWCLpsw6X5vkBuoTe90wLYHC1uBBE3kG4e7hd6XtUHub6QRI8VGdnPG2PJ1oulfKAMa20DfMNIZ
	+EVtgU2mCNfjyjTIln2818wbhkiXqLKG7Tnef4s4LGCHrzh354yKvPw6FG8EChHkLq7hwDVO4oc
	GpRqxwhBwxBuvvS6Psj+eq6lz3vMky+C6KlP5eESJPP5RTXnDBLhB7KKy4u/7rFQSHhUw13OJIX
	Uw5S24Z+k+ApCJiyTy2UXP5PVZvV2RjA562hb6tNDMF00AEr77ZEzPzP836m/lZWnRRHrtyZf2Y
	yUA29fjbLxwXPjLJAakC94W7REz5afNbLUml3OoxsdGLphO4Az+SfSCB0Pgz5uqZrzx9AwCrjX5
	ks16zFOaYywGaXc9aRF3cIZyL/HVgcT11zHq1mu4RiJfhrIbpTAbnkLdTqMBfgsKDxFUMgdEF76
	WAtZe4S/a+c/K6w==
X-Received: by 2002:a17:903:1b06:b0:2f1:3a0e:e66a with SMTP id d9443c01a7336-2f49f597afdmr23294385ad.61.1797123788381;
        Sat, 12 Dec 2026 17:03:08 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f63sm9830005ad.12.2026.12.12.17.03.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:03:07 -0800 (PST)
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
Subject: [PATCH v2 2/5] ipmi: kcs_bmc: Roll back registration on kcs_bmc_add_device() failure
Date: Sun, 13 Dec 2026 01:03:01 +0000
Message-ID: <1ce0281fd3dd370421d0d463749bec0c1f0393e4.1796936388.git.william@wkennington.com>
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

If a client driver's add_device() callback fails in kcs_bmc_add_device(),
kcs_bmc remains linked on kcs_bmc_devices and any previously registered
client drivers keep references to it. The calling platform driver then
fails probe() and devres frees the backing kcs_bmc structure, leaving
dangling list entries and client references.

Unwind previously registered client drivers in reverse order, unlink
kcs_bmc->entry, and stop iterating on the first add_device() failure.
While here, terminate the error message with a newline.

Fixes: 7cafff991e32 ("ipmi: kcs_bmc: Decouple the IPMI chardev from the core")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc.c b/drivers/char/ipmi/kcs_bmc.c
index c821b1979..3e62e5e63 100644
--- a/drivers/char/ipmi/kcs_bmc.c
+++ b/drivers/char/ipmi/kcs_bmc.c
@@ -111,23 +111,28 @@ EXPORT_SYMBOL(kcs_bmc_init_device);
 int kcs_bmc_add_device(struct kcs_bmc_device *kcs_bmc)
 {
 	struct kcs_bmc_driver *drv;
-	int error = 0;
 	int rc;
 
 	mutex_lock(&kcs_bmc_lock);
 	list_add(&kcs_bmc->entry, &kcs_bmc_devices);
 	list_for_each_entry(drv, &kcs_bmc_drivers, entry) {
 		rc = drv->ops->add_device(kcs_bmc);
-		if (!rc)
-			continue;
-
-		dev_err(kcs_bmc->dev, "Failed to add chardev for KCS channel %d: %d",
-			kcs_bmc->channel, rc);
-		error = rc;
+		if (rc)
+			goto err_remove;
 	}
 	mutex_unlock(&kcs_bmc_lock);
 
-	return error;
+	return 0;
+
+err_remove:
+	dev_err(kcs_bmc->dev, "Failed to add chardev for KCS channel %d: %d\n",
+		kcs_bmc->channel, rc);
+	list_for_each_entry_continue_reverse(drv, &kcs_bmc_drivers, entry)
+		drv->ops->remove_device(kcs_bmc);
+	list_del(&kcs_bmc->entry);
+	mutex_unlock(&kcs_bmc_lock);
+
+	return rc;
 }
 EXPORT_SYMBOL(kcs_bmc_add_device);
 
-- 
2.56.1.987.g2ec0ab4260-goog


