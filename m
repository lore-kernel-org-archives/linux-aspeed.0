Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803FC606A31D
	for <linux-aspeed@archiver.kernel.org>; Tue,  8 Dec 2026 22:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pzCLe74o
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkXxB4m8Tz2yrC;
	Wed, 09 Dec 2026 09:01:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::42e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796754256;
	cv=none; b=Qu6Y1Ge0A7F/1LauSFj2xRijrdlHso9YOjfbEeaobGwoSRw5LPa7Kc5Fr9ocTVPILPFzn/LSBwKbxeuHt4RJ5ZFyj5K4koatWIb2vhxeYllmj2rAyAncViQWasHeZ/vZMANDzWOTPGM1XKfmEVEqid4reMVi1tfn3Ft4wJA0BvmfSkFntdXBp03tTrP3DqyrxgQe4WjIr/bDU3VeEmYUCF2PWLt9XB663slOPx2bTR8Y6n9oL1uhhfzVC5t0o/Ja2nMOaSDur8z4EXyqGWszNUWSpgzcQodgjdT0uotn9yP6gz2eNHB6ft4IwzLkoD9kdRX0F80Qc02hR/lVHA/YtA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796754256; c=relaxed/relaxed;
	bh=UDzPnuBP56YZAJ+21Db3u2vX1H/bdJzol6I5SNys8pI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=K766A/YP6b3IIYVuYrig7H9oMf/TUvpcHDx3j1T8AQh5d1aTDkTnIBEJc49Tl6phlrIYFT8wm3RVCIS3wr98Y2ISRlzSmcRq/SDVAYGKf/O/sID7ButeH/OvOfUFpbPIg9Ah5ukvig6Pc0XlxcvcS5H/BoBCbq+M2kZh9jDnt75xMK14aIL49ATn9Z3BhrabzaHBNFSP6RaCcONdB6WOKwdWWWOePdQGe6lpaOC25LVrK3ycNYXCuiZcvhykUaCI1+P8x/vWBW8kixfudwSxKdaC3OklA0tt+aXolM5EJ1hyZnZGeBUwIu4CCuF/sghGjAfBA9Nn3Xu6BSlt2s5vyQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pzCLe74o; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::42e; helo=mail-pf1-x42e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pzCLe74o;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::42e; helo=mail-pf1-x42e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42e.google.com (mail-pf1-x42e.google.com [IPv6:2607:f8b0:4864:20::42e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkS6L4cmRz2yRn
	for <linux-aspeed@lists.ozlabs.org>; Wed, 09 Dec 2026 05:24:10 +1100 (AEDT)
Received: by mail-pf1-x42e.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so66889b3a.1
        for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 10:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796754248; x=1797359048; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UDzPnuBP56YZAJ+21Db3u2vX1H/bdJzol6I5SNys8pI=;
        b=pzCLe74oELMMphC8mXRG21nh1nDN3+SmhPRyDKYlnFBDl8Cm45eFhdT8PNdNOFJO55
         Gx0EasqZUZUs1DKFT9DXajxCO7JwUm4PqNgclPK42Eqw1x6LGFnc9iT5P5JjzGXGL9tN
         s22/23cJ7MxiXlyT/aYCL5W0zW/ITkfyR/9Aw4yDP94vkZ2C2xOurNfMqAmTIjfaN9Ba
         PsxUk5+g78G9wyDI99J4gWOT2GtkbrI8HSyLyFwNCk+2FF8Seeci+vLjiQjemEgeT8Jx
         Fp4fwHemv0pkZiDfMfUcQqYu1xCi0vAbAp/N3FIdZxfLaDIz7frwqk0kAkDYiiEGQI3F
         4P/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754248; x=1797359048;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UDzPnuBP56YZAJ+21Db3u2vX1H/bdJzol6I5SNys8pI=;
        b=YX7MSzBXruffl207Dchh+3EUkKiqP5eBeidRIZ3i2aBrQ2GLg2TIr0a+t4lVa1f+Ml
         uOziuC81UdrLM63aafLiqbM+QUcb4lCIFeV1KhEBDcJTWnbWOingGnDYkYUOd2yK/PGm
         PT0KO4YXQp1yIuzR3oqUfT+Sf+npsmM+mmWnBDlLb4SqAuzn49DhVm8kU9i1z8cXXi9f
         rfKyuNNNvluwcZNmqjB+XuQvt2MI/Wvf3Y0XNv0fzCVWonMMwKItONUM/+//SxYFZB7o
         T91DDpvbCSY7UmRqFHBKv8SKm8MEhdIUxgXfNDt6xUT62JoMKKpzZ8Z03vMXfAfYAWBj
         kOjA==
X-Forwarded-Encrypted: i=1; AL+hErF8UFb7Rby8Wnij4Xp8l0+9hyP2H7cPoRX+5DMqOgxUbXwfJSct4pv2c12g37mmy7n3LaCJgPfvXiQ+srw=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+oGFfg5iX57xcLOXLCtaAx7GGpDShx89MEmlJ2vnY9UlYjHMaJ
	eg0kRxOyvz96QMHKEjTNKYUagp2BSa+CUOiRzxwGsyP9QN0KdGq9O9zNCaP1H/TfEeA=
X-Gm-Gg: AZFdTZd9InxtRpvktBT2TY2Qyk1fPUblEnEY1/cXgEjg7vjk3aoOG1sna5u6Y3/eat6
	/Ybk3+m7ueotEoe0Xlgte1+GUmWJrAIkqCxjtaVZKu1cNmnkmT/ECgxmedguOBSL9qCQHpykR0b
	pURTsVn+8bQfH5SJaIvRBd3nr4Q6T7E+Eyp7oVN5cjw5XFOrQ1SLuEm3TG7zb3B5Gu0LK72MWuu
	HeGdZhyFVnvBNk+zbFjHVjzUSpOnYz5HoDN4I0tgKgNUYPPoOg2RpYyaB0ERUfkMo++4jOraJu0
	lNh81iXm46Un12QDsobCUNfY8tEs+PeXkXvzLnJRTT4PC8YqLmO6eLN2QLKgksI+mLgbc7CRAft
	i9AuyzXGBal/AABITdWGL45QtDLYG0R/MCQ2aak27NgP1HSAQkuRtGA6e5TgVkjDVvPOD6S9REe
	MZtmmLERFFtqKfoTS1gMKYgJeRW4EJryUzXjTIyE7V4HPWCgVUpcehel3PZRtKcfhhmo0fzuvcb
	9/vFOr2qP4jpBCO6yWiVf2x9xJ4NUbIjsoIYEFptyNOFae+IAvp0DBblaiPftlwIvVQ7oku24vU
	htEhiStnaACAQ4X7OhVd33Zd/4PeJPmTKOv9JYQaQTd47QLBVWjhzde652riFpCebqgGFM5sWQ0
	5wjyyHOtgRgZbOw==
X-Received: by 2002:a05:6a00:8d0:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8e4ff5e0759mr418243b3a.33.1796754248080;
        Tue, 08 Dec 2026 10:24:08 -0800 (PST)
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
Subject: [PATCH 2/5] ipmi: kcs_bmc: Roll back registration on kcs_bmc_add_device() failure
Date: Tue,  8 Dec 2026 18:24:01 +0000
Message-ID: <f6512e14e94a72eabdac31ae5399d06f8eeb2416.1796754196.git.william@wkennington.com>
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

If a client driver's add_device() callback fails in kcs_bmc_add_device(),
kcs_bmc remains linked on kcs_bmc_devices and any previously registered
client drivers keep references to it. The calling platform driver then
fails probe() and devres frees the backing kcs_bmc structure, leaving
dangling list entries and client references.

Unwind previously registered client drivers in reverse order, unlink
kcs_bmc->entry, and stop iterating on the first add_device() failure.

Fixes: 7cafff991e32 ("ipmi: kcs_bmc: Decouple the IPMI chardev from the core")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/char/ipmi/kcs_bmc.c b/drivers/char/ipmi/kcs_bmc.c
index c821b1979..93c0086d5 100644
--- a/drivers/char/ipmi/kcs_bmc.c
+++ b/drivers/char/ipmi/kcs_bmc.c
@@ -123,7 +123,11 @@ int kcs_bmc_add_device(struct kcs_bmc_device *kcs_bmc)
 
 		dev_err(kcs_bmc->dev, "Failed to add chardev for KCS channel %d: %d",
 			kcs_bmc->channel, rc);
+		list_for_each_entry_continue_reverse(drv, &kcs_bmc_drivers, entry)
+			drv->ops->remove_device(kcs_bmc);
+		list_del(&kcs_bmc->entry);
 		error = rc;
+		break;
 	}
 	mutex_unlock(&kcs_bmc_lock);
 
-- 
2.56.1.987.g2ec0ab4260-goog


