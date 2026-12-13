Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C37606A325
	for <linux-aspeed@archiver.kernel.org>; Sun, 13 Dec 2026 01:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ivTkn+gF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn4my05zLz309w;
	Sun, 13 Dec 2026 12:03:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797123793;
	cv=none; b=oRS+ImdxOzjwyEKURhF47rzZkFO9dTVncSCo0xhNJlHZjFSTvZu3kVH6RVLyNseeujyHs4jhDjd6G6/+YfP+ZlNmGbnbmU9qWtnDfBEZCgT1obTA8VY5uUgzywhOZR32F3GQafBveyq8bV2JsuglXeWloKEFmtk0l11zs1Sooavlltdxyl20dYALp8PhUZ5MYVwwYGX2OjmyCbGzDTsc0Pp+CdfIq4MLrqjBkWR6bZCG+Jc2SAKKb35FtUFuNYORq1cd4PkTI5bjebWDRwdB9/jWbt880tcn3ZMGrMDs6d2UsSK/j8GMoisT5r7CSHFm2lxPdjZvabTpvEDtzWJ3Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797123793; c=relaxed/relaxed;
	bh=QzWJ4aPzK0xCRKASwRVLHtzfSFXf3yuvT5PLnLvyyFg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=QiTfpwd1ArbKzHaGhbA4DXTrHwebFMjgdru5KgTh742nlb9OS5wrbvAmOKJvcceLRTMpWi4N0AGTONWy5wFjvnzuIdynGrJRYZX7LoCySqlJdr5z2RgHxVHybGS0tjn6r3aolNN4MAYMqDYOaOIN+dYJcL0/ZVCPMWdAQ6jwBqKQzMq81pQ68k+dbOvXyuMdeL8oecWOGNty3fo6C6VjVgakKtDd0r1uF6bOIsa+afRjNOP7/fRG7UwSM4wZdndTgkJ3RhXuidCcOH7v5z8sO7C3tYdVNZm/LBXl9LJhBw+dOJbFObbpoaaySMYJQdxD9VnVqQ1YrPgBywJQycwopg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ivTkn+gF; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62d; helo=mail-pl1-x62d.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ivTkn+gF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::62d; helo=mail-pl1-x62d.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62d.google.com (mail-pl1-x62d.google.com [IPv6:2607:f8b0:4864:20::62d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn4mt0Jzlz2xkr
	for <linux-aspeed@lists.ozlabs.org>; Sun, 13 Dec 2026 12:03:09 +1100 (AEDT)
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f01f296937so18387305ad.3
        for <linux-aspeed@lists.ozlabs.org>; Sat, 12 Dec 2026 17:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123787; x=1797728587; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QzWJ4aPzK0xCRKASwRVLHtzfSFXf3yuvT5PLnLvyyFg=;
        b=ivTkn+gF0nPHDL0ddxMzvPv6uQmPjdgk57xt7Y79UjBA4qGqj06NOdrcQZK9WkkKp2
         xIzFIz4f34XBqWyyng3nPxHNbIui3NenqJ3t72Ozlk+oELImzuJ6tNyqBym/G5aMuLIM
         UhbFGMhzeXIDAGh/Txu09Fex1OVgnJY7Ex8Z5E7OH02w0gHxB8Lcn1MZDNrYbLOiEeX+
         tjRo2tjGMXzFwCVjf8tu8qaDDNk3adfalbOuc1E4rpRBDNhBjfOXU+JcBFwPZ1LGjteT
         PImiZmbFLaYfq7x5QiK8sIQlOA2QZ0af3TWo6JTIQ3f8S8DTHibePYgn0QXb+KFuS1Qy
         tOLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123787; x=1797728587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QzWJ4aPzK0xCRKASwRVLHtzfSFXf3yuvT5PLnLvyyFg=;
        b=k35kdKmgo6zYf37uDM/1Nn6DnRl7yzN9ZVP9omzu77hvrbDRt+41QmVLR+Rg5W+sHj
         jU9kQsALLuji1gjdj+q0/QbV8WLgZ2lDniGmYG3WMAQx/SF+ghQSDAgm89PSvML7e5q/
         EJPpso8UKIAgfbyHFQ0flWJlz53sal9RAlWxpAMqKLggiycSRxuivzjiBxLdQAuL25WH
         7h3mqPwpkcQp85NM+Ae6e0hSJixhYuqbzKBTiHk8zyvAlZ6JB4J3102Xyub4z1aoJ+Sm
         lRGALQb8JUokUaflWVuvlq+fpUTrb3pu+63YHKxHOKndI19/517kp9tGWe5tWUQXj50/
         jK0w==
X-Forwarded-Encrypted: i=1; AL+hErF4hNd/cy8vOTchdIKAmf67RwO/xdjno0lmZY9Ir3B493+SVSZKDaRC9ioMg3EHW20+UcT36TWYTwM6CDo=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFPlb8X+AZ5JLTHO+J3Fq8K4HBzdR5jizyDrz1WuixsNt3qRrvm
	d+UbnxJBrnrMXhMJGbqfDHz4o8Tl80oevMAeBGTDUV+JCeinER0+4uLApz7zMFXIIhg=
X-Gm-Gg: AZFdTZf/xuDYaxvZfvIO3eMDa5g3K0VYq05X4QC8bgBRuDyUAqt4psOLoNy95wTevCf
	SPnv90yc0kjdiuQRL4Z739SRSkXFgnFK1SlLxPilmven7JrOOjnBrYux82SDK/Ba0MWtPPs2Ptz
	sebLXaL/vVzydATRCv5BPcb2gM0tQ+/IWFMQS/ymyp6HD8CGcthA2sifn0RxuPHDwFXe5y0uo4/
	xRrZeEShPLMvT9toj1GJpq1wScoNXmhGL7PsGIvyfAft58yGMq8ds5v40aEAekj+pXZ52hmGwVh
	NPmb21Ftl962FlhG1a7EWv/um8gsATZcm1jMC8HlXtGROaDTRXWgsaDm07qFY9nCtGQV2sDCwkz
	j4VzjQFZNxcrFRE9pTLDQGS6pnSiLsscM93sFXK+Ue0vBbSyMgfcsJhVQQzHbI0aU6BHhSDMxfQ
	AiIyc67K7+I5ngFfXqlkG3MXGM9zLNBSBvmgkZrNrOBdc8cD0nbkdEZw97jCpWqVdN/bXl+31NF
	BOasCLmsSbW/y98j5TREGei7ZskrqEyco+dbh9WRQ69dqXTL1pNlT2JRFaMOu2okqwkyUO+Xc6r
	5jTyupoUTnrhaXv0Az8xJaFGVsXQ+ppNsJ4fGgSF1yGR3xyKd2hNs9RsQeklkRZsFFaAuGMHxQR
	8P1QS+r60DFY+eHLL18oURoNDo4TV4+19V7k=
X-Received: by 2002:a17:903:1a8e:b0:2f0:6b8c:deac with SMTP id d9443c01a7336-2f49f38af5cmr24054485ad.4.1797123787454;
        Sat, 12 Dec 2026 17:03:07 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f63sm9830005ad.12.2026.12.12.17.03.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:03:06 -0800 (PST)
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
Subject: [PATCH v2 1/5] ipmi: kcs_bmc: Initialize device state before requesting shared IRQ
Date: Sun, 13 Dec 2026 01:03:00 +0000
Message-ID: <06c75c6fad17eec3b6b1322ebcd2fc0b72234d09.1796936388.git.william@wkennington.com>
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


