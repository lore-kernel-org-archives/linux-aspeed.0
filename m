Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C11606A32F
	for <linux-aspeed@archiver.kernel.org>; Wed, 16 Dec 2026 03:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=FIj9Hia+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpzdV5ZQFz3cPN;
	Wed, 16 Dec 2026 14:18:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.28.197
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797390592;
	cv=none; b=mU4q92/cRMcLluU1r40wbIIv3NbxR3z78Q5eosyUqhBt5E4+96Pr+2RiLSiwqHxY+l9f0y3o55gWfQB6Kph1TCx0RghyyS6xWX1+XbJlA/3sZr1ehovyTznMooq0i0sxRK74h1roktjAFGJkw7C8sswHGE372boHZj3Svm2Eo7ee/k6Weu/v1XTqmyMEdfl+hX0be9OoRKzyBikYomZDJN4OHMeG41wiZgRwFzXBGwg/P+IX0c0iPfrSAByOrcCxXB7bAEkTyZ8ahv2OZkhkpQo5TfBjHzWpne+9BnIABtopyTc7G/z0dEVE1twOOnn8FiBKEhgp/Dr5L5WtBUwE2w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797390592; c=relaxed/relaxed;
	bh=WMOEYWEqMek3iTsxP9arRGlIUlq/MnwOmPwEjXOlMMU=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=YKLvozO8TjXYfcBNySpCZAaIkTKQY0EUxal4KykwzV8u52dze88AOReYw49rYf6PSsuQBJukluPvfjSt+3ojea00EnrHoMExlCeNuu0rvdKuIOk/LIiw/wm4CaC/WFuc+Rzg4A/dxlPQam5TJ7Q3SxDF4EenNfptTUvg16RcUhNIjmSymNMOh92RH/5s/WizR68TCnOXCpESzAohupJrmveXLpyXqIoJKc37d9pP3V49bfVOjzDkfwxf/6bxm2YKq8J+ryUQSJh94Lqq2g4ppyCc1qYO/DB+sWZIVma+Aq7rAzox2VbVe9bp1MoiFjrIqwYVHRzs7xI8JM4PcG85Ww==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com; dkim=pass (1024-bit key; unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=FIj9Hia+; dkim-atps=neutral; spf=pass (client-ip=115.124.28.197; helo=out28-197.mail.aliyun.com; envelope-from=zhugl3@xiaopeng.com; receiver=lists.ozlabs.org) smtp.mailfrom=xiaopeng.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=FIj9Hia+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=xiaopeng.com (client-ip=115.124.28.197; helo=out28-197.mail.aliyun.com; envelope-from=zhugl3@xiaopeng.com; receiver=lists.ozlabs.org)
Received: from out28-197.mail.aliyun.com (out28-197.mail.aliyun.com [115.124.28.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpzRd6j8Jz30TY
	for <linux-aspeed@lists.ozlabs.org>; Wed, 16 Dec 2026 14:09:46 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797390581; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=WMOEYWEqMek3iTsxP9arRGlIUlq/MnwOmPwEjXOlMMU=;
	b=FIj9Hia+sIux/LAmXxgXKQJzPdXj/2TpqbUqanYUaw9YGZOI1Q+NLFS9BsGvCll2s2cJFD0ggm5S6l7tXC0qoqviv4/8CRxuWVXMgoqdETs9D3ZRjNYjl9tr2Z3IrUl7MmRU0zfJ0ZzO1T7cuF2gLT5DpCsTnM+olOn13ASHyx0=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07697665|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00795561-0.00029129-0.991753;FP=8530621797223264051|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kP0aFmW_1797390580;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kP0aFmW_1797390580 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 11:09:40 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	stable@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Liu Chao <liuc63@xiaopeng.com>
Subject: [PATCH] watchdog: aspeed: fit the pretimeout in the interrupt field
Date: Wed, 16 Dec 2026 11:09:39 +0800
Message-ID: <20261216030939.283441-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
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
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver stores the pretimeout of the watchdog in the interrupt field
of the control register as a number of 1MHz ticks:

    u32 actual = pretimeout * WDT_RATE_1MHZ;
    ...
    wdt->ctrl |= ((actual << s) & m) | WDT_CTRL_WDT_INTR;

The field is narrower than the register: 20 bits on the AST2500 and 22
bits on the AST2600 and the AST2700. The pretimeout comes from user
space, and the core only checks that it stays below the timeout of the
watchdog. The timeout itself may be as large as UINT_MAX / 1000
seconds, because the driver advertises max_hw_heartbeat_ms.

A pretimeout that does not fit the field is truncated by the shift and
the mask. On the AST2500 any value of 2 seconds or more programs a
threshold below 1.05 seconds, while wdd->pretimeout still reports the
value that was asked for, so the interrupt fires much earlier than the
user asked for. The bound added by commit 62d7bde5363b ("watchdog:
aspeed: bound the pretimeout before scaling it") keeps the
multiplication from wrapping, but max_hw_heartbeat_ms is wider than the
field: on the AST2500 the clamped value of 4294 seconds is still
truncated to a threshold of 81 ms.

Reject a pretimeout that the field cannot hold, as the watchdog API
expects, instead of programming a truncated threshold.

Fixes: 9ec0b7e06835 ("watchdog: aspeed: Enable pre-timeout interrupt")
Cc: stable@vger.kernel.org
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/watchdog/aspeed_wdt.c | 12 ++++++++++--

Replaces v2 of "watchdog: aspeed: bound the pretimeout before
scaling it", which was sent as a follow-up although v1 had been
applied as commit 62d7bde5363b:
https://lore.kernel.org/linux-watchdog/20261214084556.59287-1-zhugl3@xiaopeng.com/

Compiled in an arm64 allmodconfig build (zero warnings).  The thresholds
written for a range of pretimeouts were replayed with the expressions of
the function in a userspace program.  No AST2500 board was available and
the change was not exercised at runtime.

diff --git a/drivers/watchdog/aspeed_wdt.c b/drivers/watchdog/aspeed_wdt.c
index 09cc4ff2bc2e..e5c5633af5c4 100644
@@ -234,8 +234,16 @@
 	u32 s = wdt->cfg->irq_shift;
 	u32 m = wdt->cfg->irq_mask;
 
-	if (pretimeout > wdd->max_hw_heartbeat_ms / 1000)
-		pretimeout = wdd->max_hw_heartbeat_ms / 1000;
+	/*
+	 * The pretimeout is stored in the interrupt field of the control
+	 * register as a number of 1MHz ticks, and the field is narrower
+	 * than the register: 20 bits on the AST2500 and 22 bits on the
+	 * AST2600 and AST2700.  The shift and the mask below truncate
+	 * anything wider, and the interrupt then fires much earlier than
+	 * the user asked for.
+	 */
+	if (pretimeout > ((m >> s) / WDT_RATE_1MHZ))
+		return -EINVAL;
 
 	actual = pretimeout * WDT_RATE_1MHZ;
 	wdd->pretimeout = pretimeout;

