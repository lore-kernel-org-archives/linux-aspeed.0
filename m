Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C64E606A32C
	for <linux-aspeed@archiver.kernel.org>; Fri,  4 Dec 2026 00:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VkPYl11G
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgY4M1vgbz2xlw;
	Fri, 04 Dec 2026 11:57:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::633"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796345843;
	cv=none; b=ltR/gKMg0TmJBldARFWWf4bZ2aYZx3GT7iccERnt2nH8a1prwU82gERBC7tjwGmETzbp97+XJtEdJwUJRcooKyhi2cle7Tk1ABIye5ISjthb4fkc5VZh7EeuLAV4SVe8DW8908tmGDvP3AnDgq6Ons5G9Db84gne6XD/89AKWbRIvn5e8lSWgJwFs+n/6vkKur920SqQMHpHaPI6pwqsMpYr6Y4iIj2IdFguogApXXtskptiwZTnsRDP0ZO6WHlkuT6kFaR8QuWIi/6N0TWLXBmyX/m1lLhkEX5tHFIW3pGizxfeIILt/agubQ52TK/BED+83Dc7t5sCywIParQoWA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796345843; c=relaxed/relaxed;
	bh=qLbF7q3hPNhpqDYYSIbbmtqSY1/QWZrWb0kSvliYUSs=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=hmBuNjGFMxJSP46rttHhn45G4it9iHZVePDnHydAsysBNvEOqjIAqWA4Srx+y59d0Qo+c5kJxBDQTghBWlf7uArjbqqFf/m+XIvS/c/adEhnuZeEVwyJocoTozKri2G3ENf5K/i25OlfUa6cBL5xLAc8L95fS5DkQnQhptrEYazvZiqPWgJLU9q4aIbTwd1puFR1+Og9BLv6mIYRDo8TBXgpw9PvO+iBRLk0aQu/a5gROvs+rUeXKsoKjVny999JwqzhJkpjEAcFddZtv8YXmA7GpW426mflTYSg20W5qxhOmV4aDRIvHHQQCKXWjGOkABdvlJZPvOnvfeHEyEGSDA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VkPYl11G; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com; envelope-from=ericyunlinchiang@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VkPYl11G;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com; envelope-from=ericyunlinchiang@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x633.google.com (mail-pl1-x633.google.com [IPv6:2607:f8b0:4864:20::633])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgY4L270Tz2xjM
	for <linux-aspeed@lists.ozlabs.org>; Fri, 04 Dec 2026 11:57:21 +1100 (AEDT)
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f1b2d7ffa9so3052595ad.3
        for <linux-aspeed@lists.ozlabs.org>; Thu, 03 Dec 2026 16:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345839; x=1796950639; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qLbF7q3hPNhpqDYYSIbbmtqSY1/QWZrWb0kSvliYUSs=;
        b=VkPYl11G02Fgwz/Yc51wieh12rpiGZ2NXTDNxGgb8a/twao0wf9O7Y1zFgi8Nu3OqU
         GE3Kv44GDlLIauG8iXVMjmVdHKWAFb6yLul1weclbsbbqhq7//MBnGzQITJF5Q5cpALJ
         ARk3xkl+Xh8u6vhTLIT2bTOr9q6bn5ARoBAzeozbKoqpv5zLJ9XLbjupBbj5DKbueA0Y
         prJRnnvQApa91THkA8AtKz5xtRZW3CvlycRGvCZGBgHg1epHb67GOr9/nmgZZKKrinhk
         fhZK3dtLR3nFjt0Y39Qj/LTiN3GbVXHkkbYYQJndb4aXlGU5HhDKeRqH4qjJgoieAO3x
         WC0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345839; x=1796950639;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qLbF7q3hPNhpqDYYSIbbmtqSY1/QWZrWb0kSvliYUSs=;
        b=WAWPcYMEMI/be9lKBKCI2xHUIbNbDtidYVPGwOkAx7+s8+aQv1jBMUlCnUli9eKsnQ
         NFPgUH5f+z6peLu8Zco9QTukkqdy/xLe1Szv4m4qTGaAGRlUNgTtxMgijjmIFXRNwt1Z
         wGQXbWRF2OeZpmYhfjQmUNmP8JODfTp/5vDRn8qwbqK/+dDbkiygEtUOT+j3EBK1KQMA
         o0D4jpaJo5Q2Ikjoz09z7afOeLen1f4MK0rsSBcDzGtLsGMHuLjbi4znczkzI0xfUK3T
         U4rjjR1XWeDOvjIcdTfBv6wqyYTw+tmIk8woCyStiDALrhKH26ay/cmvnvLPsJME7bTL
         G2XQ==
X-Forwarded-Encrypted: i=1; AL+hErFPw6atMVlsXBjeFLyT6/4otsxqJHCt9zsWWnL8T+SWyKzciRGaC3w26oRKvW262LaiZpT5Bl6b6AGAF+E=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/U/LphujoMRRKM+ZJTcA8HU95AydzJYTDc4bNu1uhWTNeJE/8o
	ATiubZlbw94lgW/leOuy3wRvE9gqZsFG4MUb+vNhUgcDe7dnduCxnnCY
X-Gm-Gg: AZFdTZfTaLG8IDkBP48/pVT6AZJ15qMHOZ0J+mQBNouoyjV9PJNW95i5zLBgnP9b2Uc
	0z+8QfvZOKGsVL30OoXfPJEULM7X2/KyyGuPlFSefWKY0P1KJVGh5pc1hQsCPEOIbQzzmBRYi5D
	gWTNwVb0uAIsw6G6m05GCSf6CQCwfiYxNDu6fSCK1Nn84RfilhO7Iw9ZpLkXeOJiDrtgGLwVIBF
	wuvYiodTPeY1iAoSzbPJ55AZGpuApQeX91UCvKigDm4Xl7kA0ps++bS9A/VTCVpxwpDZ59cNxus
	qWAvu4uy1x+EtPbYdjM3+16lnGOD8QBc8/2S7enLoRAKQwWX8g6TykCghcLLJUq7OH0hFgZsWdd
	pGkpaJakzeOMcUSv0ZZ6ydNoMmQRN1gvKsH9lrRL/nYQ9PmBCe6geN718Q1fy5KywVFttobrCtA
	f1C23X/C/Ip+0O8FxZtFNR9cQydQqO8v19N5EKA+M6IN8UQwabcIFAdYQkNJmbwMv7WFYnn9IAf
	00oPrcZJ0JRZMNaYK+HwNfTMVsW5Si7KD+fmPHo7VlyfokdfmaDMFA1X0cC3r5lF1m01TUM99RI
	q1077I/minLR0/oIOT1DVGexMymjWQFYs/Eql1uqS4NfsC+PVPis472XYfc6r/KyU5kfA8PCNBH
	lK3rC6bEt6fK2m9k=
X-Received: by 2002:a17:902:da90:b0:2ed:21fb:e764 with SMTP id d9443c01a7336-2f1ba13c22dmr2960465ad.16.1796345839243;
        Thu, 03 Dec 2026 16:57:19 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7962452sm2114405ad.60.2026.12.03.16.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:57:18 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Stefan Schaeckeler <sschaeck@cisco.com>,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-edac@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Date: Fri,  4 Dec 2026 08:56:37 +0800
Message-ID: <20261204005637.2354401-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Running an AST2600 without DRAM ECC is a normal setup, but
aspeed_probe() returns -EPERM in that case, so every such board logs
"probe with driver aspeed-edac failed with error -1" at boot.

Return -ENODEV, which the driver core does not report as a probe
failure, and lower the message to dev_info.

Fixes: 9b7e6242ee4e ("EDAC, aspeed: Add an Aspeed AST2500 EDAC driver")
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
v2:
- Shorter changelog; the AI note moved below the --- line (Ryan Chen).
- v1: https://lore.kernel.org/all/20261118151907.3949719-1-ericyunlinchiang@gmail.com/

Tested: on QEMU ast2600-evb, mainline d06ce6f1eb5e prints
"probe with driver aspeed-edac failed with error -1"; with this patch
only the info line "ECC mode is not configured in u-boot" remains.
Both kernels booted to the initramfs, which then stopped because no
flash image was attached. Not tested on hardware.

This change was prepared with the help of an AI coding assistant
(Claude); I reviewed it and stand behind it.

 drivers/edac/aspeed_edac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index 6e069b255..e6f8cf78a 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -295,8 +295,8 @@ static int aspeed_probe(struct platform_device *pdev)
 	/* bail out if ECC mode is not configured */
 	regmap_read(aspeed_regmap, ASPEED_MCR_CONF, &reg04);
 	if (!(reg04 & ASPEED_MCR_CONF_ECC)) {
-		dev_err(&pdev->dev, "ECC mode is not configured in u-boot\n");
-		return -EPERM;
+		dev_info(&pdev->dev, "ECC mode is not configured in u-boot\n");
+		return -ENODEV;
 	}
 
 	edac_op_state = EDAC_OPSTATE_INT;
-- 
2.53.0


