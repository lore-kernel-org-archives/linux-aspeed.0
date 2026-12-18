Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8336060A5BD7
	for <linux-aspeed@archiver.kernel.org>; Fri, 18 Dec 2026 08:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=rKJxTC5H
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrM3M3KDDz3bZf;
	Fri, 18 Dec 2026 19:57:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::52e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797584223;
	cv=none; b=ZgNIBwFODKX3Xat0nh5RkLZlEimUDDvXrXA6/NXwc3ldqvqEsb4R1pZt/yATGnluaXuh2wZOVj3iTLsl9QiNuD90Xw4xOEriUiK0CMtCBGazwKE5nlHLgDyEJwJWlJj4mmM1iMcwjplU6oabk3ru2rPy4PjnSMxLZqGOEU8/bmmsJ01x3chiJftE9NQNUGGffFlU3pHV+iHbE9EBjCqSP2Wi70kP30ISoYh//JfvLcxNM3ClYu7HYuNIXiV1ch7pqMdlx3jvWTdimHD1oEymX10hmKN+xWv+iMPllXMkYTILWnE0seF0IoHiNvOBxvylnb4NX+XNoxgLNta5nvo8NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797584223; c=relaxed/relaxed;
	bh=5nQMNgYQmXprgSoTScPae+tv2+7NVzA0mWamcEkRLDw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=I1QRJO1E1atdrj5K9+SKSQ9YrtXtgyC7XVwECiiI0Uvzzb8ROFRYJ/w9yi8tB2GCse9yItFla7VvZDg6OrEvCfIgVG13HmThcWmzz6eyT79RzDA/xY7wARPgZixPI1yx8Cqd68KP6k+70TQkbszhAr5S+DsB9B1xrSevK/QtTKXWL50eXH+4u2KV18OY4mGefowEBDS2yfHEAyNX9K7seRJUgB0SVP3UR3dE+rQu7zR7nINY+xG05OscOFmnoJ4YJ1BoDpdTZeHsXlmrIeszGjJySr5+fcdJLi4NAk5g2QlVnIz3DPoYxenw+wfuUxLDcAzbFtpDXfiYb1t1SR39Vg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=rKJxTC5H; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::52e; helo=mail-pg1-x52e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=rKJxTC5H;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::52e; helo=mail-pg1-x52e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x52e.google.com (mail-pg1-x52e.google.com [IPv6:2607:f8b0:4864:20::52e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrM3L1k0Wz3bZm
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 19:57:02 +1100 (AEDT)
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so1548542a12.0
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 00:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584220; x=1798189020; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5nQMNgYQmXprgSoTScPae+tv2+7NVzA0mWamcEkRLDw=;
        b=rKJxTC5HLCYQf7cVyzCwJW5S6cFYYs9KUAX1YB7vDJVbQ2xuTu8gjuDZuwiGUPVPet
         9tbvLEIyMRq6mjxtNKFKPaNeQFgzu3UbqcwNOODfWrpnWyU9n1ddRx6o0mIkR04WRUyU
         WO8t/W9Kof7rCtAVONDHksLz4mGt9Pixz/FJ7EFfIc2ggphg8vo0PCJ7PldM2Xwwu4tp
         kEq/wt343CthYIdFQPHLH+HzD5OG+viQkDIWObla0RUNTrg6UWwUApLzHd1dlrvfjRTs
         r+zeexHxbBKr4t7OnKI8lnEQ6vbSF52XZLAp+HUYu3qHnp3U2NI3H5wxP7MR+265h94k
         TPrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584220; x=1798189020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5nQMNgYQmXprgSoTScPae+tv2+7NVzA0mWamcEkRLDw=;
        b=E0bOnu3tc0NbeBSU3yYSN2u77Pm0obfbkMnt59/fMndEJDBIFdYL10pQznCxkeoj2t
         mwpneiDTiDgFG/jYQNwQ1yoTAFKP2HOMXz0pAPssS7ea7J9K5H02pzU/B08Lfzp44F8C
         5xAbfEk6H9LJG35PhDTCuAiaqzxcTiPKCv9Ui76DImn4wy1myJBhx0V30mRN59pOVQRh
         ZBmOsEFXo249LSUSPHAc8kYT6NaIuT3pMpatXWPdqXK5iQI0pKJ/ODnPqxPkcrnrvVB+
         db+Ewtxxh/lzr6RQrWba49xBfx8BTDFGQHifm+5IyGWiOOio4RzXrgYJl1y3cjAUctWM
         +bAQ==
X-Forwarded-Encrypted: i=1; AL+hErEd0NOvThKsSyaCCBJlgfw/W4k1AR6fqR1Uwsiwu1YQDeYGiXZhxnNJ+DbGDwmf4vK8dzthFpmlOflPsFQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHPLqDjQBIjuhBMF6mSC71MGmiIqged9oOrUPNM0vJc2cXzjLYM
	qt+OEf42PqEd+lc7r8qKHRp1lh17a6pnocmE216Qw64ksZfzxWYUR65ecnqggGGKj7k=
X-Gm-Gg: AZFdTZe1zzUIu40Aj7sn4R9IcWkkToVkj3ccQ3jDUJngzfqGrexm3LSEEbbgJbj8ZiZ
	0ODPWRRFRUSeKR8JWeCUPfgU92hadhD9uSmcqWTv4Z6nMnpeuHXhOs91zL4If+gCsTuhVqWP1uj
	4XFdQM4GvjCVedMJ4THVGocb7j0Lybr80IkgF6pwBUmufh4fPesct0fJ2OIVV8KbvkYo7AQqkwB
	cei60LZPQknDbaRbORQRjxOheNW2DTz315mOmwcXqNydmeyzPm2Ht7z67LKY6lD0qmCxc4QK24M
	HV1OmStuAkT4AGjsGnCJNNYT+HUzLhi2wmJb9RxiM6k185f4YeQLm8lKspZelYlIqg14MiGaKIB
	vWJnDZQNl/OVRSjPLzxkC0P2D5s7Ckh8w4RYr0hKQg75RJEVNVv8jFVHpxlN2h/RtSE4IioSEJV
	Xp6aQchpn1uaGBDfeVXF8tps2TK9x9X5x00cQG0l84meDuCqsx7rFlYnYdFEt5dPVSJh/5BI6O9
	dVbL/A/iRysSFtH99f4o2IyQDmbAZSnSnp/lwKNlxrYi6oLhKVCBu30Iz2oGqCXXSddVQXvzKjB
	NbVasJZYihHH+oMGtArKnhgAL6HbZNDDIy4fJYOqK5kmIK7Diie0+b3HV1yFOyTwlZK6Vl4qgYg
	uWc4HfHls8Nmlzj9piwEz627nCI0HQ11Ve7bS
X-Received: by 2002:a05:6a21:6116:b0:426:6a79:e674 with SMTP id adf61e73a8af0-42b453d80f9mr1374396637.39.1797584219841;
        Fri, 18 Dec 2026 00:56:59 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:56:59 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 02/13] net: ftgmac100: Honor gfp argument in ftgmac100_alloc_rx_buf()
Date: Fri, 18 Dec 2026 08:56:45 +0000
Message-ID: <20261218085656.3904602-3-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218085656.3904602-1-william@wkennington.com>
References: <20261218085656.3904602-1-william@wkennington.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ftgmac100_alloc_rx_buf() takes a gfp_t parameter so callers in process
context (ftgmac100_alloc_rx_buffers() during open and reset) can pass
GFP_KERNEL while NAPI RX replenishment passes GFP_ATOMIC. However, it
calls netdev_alloc_skb_ip_align(), which hardcodes GFP_ATOMIC and
ignores gfp.

Use __netdev_alloc_skb_ip_align() so process-context callers can
reclaim memory instead of failing under memory pressure.

Fixes: 7b49cd1c9eca ("ftgmac100: Directly receive into sk_buffs")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 3bda9eac81530..b1e850abab660 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -440,7 +440,7 @@ static int ftgmac100_alloc_rx_buf(struct ftgmac100 *priv, unsigned int entry,
 	dma_addr_t map;
 	int err = 0;
 
-	skb = netdev_alloc_skb_ip_align(netdev, RX_BUF_SIZE);
+	skb = __netdev_alloc_skb_ip_align(netdev, RX_BUF_SIZE, gfp);
 	if (unlikely(!skb)) {
 		if (net_ratelimit())
 			netdev_warn(netdev, "failed to allocate rx skb\n");
-- 
2.98.0.rc1.299.g237ac43ce3-goog


