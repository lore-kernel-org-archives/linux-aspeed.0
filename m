Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC5CC606A32F
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 00:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=yiAqOgZ/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMWm1F0Qz3bgw;
	Sun, 20 Dec 2026 11:21:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797663727;
	cv=none; b=mdiT1zwlXmh0PgSOwmENk+rAVAumgWgDHoKMvpwvpfKIo9Iwr2uV2+N3yLldpeHZUwbF9SkpglNBJZ2iE2AP/u7AjrZIza6CKNzO0UmOCabSNmzke6q0N+FXfciUifw+68hLHJOFoAXHZKIOwgWby/Q7zsfVuHeiBY3sU3TwdTyXGMVkt95iStTQRTkzzQPImJ9jHxJhbsk+xwd6iN1Ia0w8GBvNlbOZ1sSo3Syts4tNyGpJZ7EHDDrjFSgC8qlvN51N/rDjmcmNpz4xk5YcOUrSym/G+DaU6Csh4geK64k52KqLjmIHTo0ZPF6+JCbhgjJDFCi6mlTbQm8XWfMKRw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797663727; c=relaxed/relaxed;
	bh=cJoAK3gtbljnXNixdnju+Famhdxkq1tRwN71AAD+Qtk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=VTobriyz0HgfbldfnUv2And+xpo2V3U3mbUxGPwWVSRS541P/iAhhbD6iM0CFTuBFcssTTcC64NKaFvrtaIv3DcHaFc9EEn28KTcZSbzX9BXsZw7dkFZH5PTKWBH2HzWTiFwCbsjAcFa8K/bTEtYTq3Sb9bI5FsM3tOcQlqIf2AFKayHddU2RGwRxhoiUnn/Vfa3CUVK/Gyng++IaRuhzEdzvcrNfV1/Ks0j07veXPXk7EdDhQORnq4RmDxXItqzhuzo7fYN5cnkmUgsn5NVSdYCXZ/9Ph3ypsLK/6r7927iekH1+V2m0XpP7D5zHt47h5wY7N7jdAH70VjFIhbBpw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=yiAqOgZ/; dkim-atps=neutral; spf=pass (client-ip=209.85.215.173; helo=mail-pg1-f173.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=yiAqOgZ/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.215.173; helo=mail-pg1-f173.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrwSG5SMgz3c86
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 18:02:06 +1100 (AEDT)
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so1154582a12.0
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 23:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663724; x=1798268524; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cJoAK3gtbljnXNixdnju+Famhdxkq1tRwN71AAD+Qtk=;
        b=yiAqOgZ/nzNs+UpAZ+40Yxd3Kpg4b5qFHToJv8VQKe/bx7DPCI0XwsbIeGhVNieIBU
         mxdI2C9gyrZsEGx0YVtGYEwvf+h+hdwUj7D1AXyPcG0V1zmDQgQljSY58vO/AcjR5tmX
         EQGLvjykYlFkRMbGRnjKRCLRvSkvmj8GmeT34esPFByicfJcE2mZoSESiUgBm0/Tvl6E
         Ilkx9lZRHzyJveBYCP0fvfGzk36XVoOzv9L0rkuG9qbZwB5h1iDSMYAHcObuv5qfECQH
         gTfxKjXSZyAEatfCKtojHcoFcL8qxViDcUVCESYXyKAp8Gv6w1Kxbpnm69aR0B7KECD9
         lAOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663724; x=1798268524;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cJoAK3gtbljnXNixdnju+Famhdxkq1tRwN71AAD+Qtk=;
        b=vaOysYojlZxXktrswguV3PFKQ8KLIYMXr3XOhmfLvaJ5YQjUOrBaiUSDkCED9RIbnm
         6okHzoru0871ywDIsF0H7Ac8BCfkp5mzSK2CifZ1ZklFkDmcw9uWfEvs+9si9cPb36k1
         LiZq1eRDuTibghBi75KAwCdmYspW36q0vtRkDC++2W1zz3clQf5O2FDYpB41EwfYGkyl
         0bcem3q163/7FbV9jKPHTH6gEYmLJWd6Exw7J2W9M14yV+DuWcoHPWlupk2eHT403LCc
         qROaaWjwMV7Ky5ThOCZHdqH3yiwBJiGMYWwCPb/CxfVHOdg5weif9S9+y2D/fYOzVg02
         1UfQ==
X-Forwarded-Encrypted: i=1; AL+hErEbDUQaYFPbNAquBHfMPUKGhYPlRxgFn96rwCxl3RD10e0zMKGT+3WBHW7uNsQ4zofv60jBq4rhZG7jWPM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGi8dSEXgEF/2ZsMRB/tjhxtCTFu2iQfexnEhOOFNgFf1k+wjZb
	CB/Q2XNNNZMntsqUi7CTjsUEZEO6zd+MCi+5SzgvwL1O9e3zOzB5oYrvfKXHLYssNDA=
X-Gm-Gg: AZFdTZeeCMPYDFwSYLTOcVlx3zRCNzzUTeHE5CP6yVcAjBAS0lgTA2f7vzvD2Yeszbs
	Q4Sfi6ZhyF4PVfXBerBPO3AIOWshgGni5vviQRa4bwdn7bZgcCRi71y1OHVM+OQ9KJnAF7bT/jd
	KNmr6B1sUymMRq5xxjWbCD4jaFTlV6H38Wia6JAqwZAoFk6t1bDlFrFSmO5e5yRi0hoCNGIU4KH
	Rbgqm5trSzeIBCLGuOWvhp1+L6Lj6Qi14IusiNkTbjZbQu2Ms/0LGO0gTTRNllQ0IqmD2quGIW/
	0NDnCrZ7auMKjuhtO57oX9YmVxNfVvzzn9KjJRINGwc8J2TGqTcYwKEqapXY0zJBONL9dIj6/F1
	9Ghcss0Tbwl7ozdKrSzrxpYa8XbXWJm/HN5ldVq6cSMA5Tl9O0SWasnI3QF2kKS3TIwjPuPlqEo
	NZg4mGDRg9L/0o20vCbA5FqGMze18dRchDCPR9aHDI95vW2YpsNynTp5IT3k6Va83P4HeQ8kP+I
	N4TEP7Bazj5GtSb5ZpuImTgMWS7FNEPYuFHQw81QQ4h9bWKMOjcHP0ea+ze3vea+xV5K0go+dhh
	+GVd3TmKyBEPjVjrXFJqMe/4lhcfxZyFUJll5wmW4pFDVrHwM8vgqc5+yR1wYGzSX4iskTjmILR
	sEb5xbCWOq9xsNXx+ZCUd508dOrel5ZwE70o=
X-Received: by 2002:a17:90a:1c09:b0:3b9:bf24:88ed with SMTP id 98e67ed59e1d1-3b9bf248be8mr121729a91.40.1797663724464;
        Fri, 18 Dec 2026 23:02:04 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm816216a12.21.2026.12.18.23.02.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:02:04 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Philipp Zabel <p.zabel@pengutronix.de>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] reset: aspeed: Add dummy read after reset deassert
Date: Sat, 19 Dec 2026 07:02:03 +0000
Message-ID: <20261219070203.2229126-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

aspeed_reset_deassert() clears AST2700 SCU reset bits via a posted
writel() without reading back the SCU reset control register. Under
arm64 Device-nGnRE, posted writes to distinct peripheral slaves are not
ordered against each other without a readback from the first slave, so
immediate MMIO writes to a newly deasserted peripheral (such as
ftgmac100 MAC register writes) can arrive while the peripheral is still
exiting reset and be dropped.

Add a dummy readl(reg_offset) before returning from
aspeed_reset_deassert() so reset deassertion completes before returning.

Fixes: 9c50f99c1353 ("reset: aspeed: register AST2700 reset auxiliary bus device")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/reset/reset-aspeed.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/reset/reset-aspeed.c b/drivers/reset/reset-aspeed.c
index 1cb65f02fde45..b525475ed4aeb 100644
--- a/drivers/reset/reset-aspeed.c
+++ b/drivers/reset/reset-aspeed.c
@@ -182,6 +182,8 @@ static int aspeed_reset_deassert(struct reset_controller_dev *rcdev, unsigned lo
 		guard(spinlock_irqsave)(&rc->lock);
 		writel(readl(reg_offset) | rc->info->signal[id].bit, reg_offset);
 	}
+	/* Dummy read to ensure the reset clear transfer completes */
+	readl(reg_offset);
 
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog


