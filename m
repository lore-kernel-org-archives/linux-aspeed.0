Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEA0606A31A
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 00:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=d9IiNyWW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsz2H3mcXz2yk6;
	Mon, 21 Dec 2026 11:01:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797755920;
	cv=none; b=ml/t3rkncEhx7qhKiFlldX46LH72bC5HGP8xRrEGK1vi7DYAor8OGRuq/loW6baSk+SrFSipecp20lTgKygn3k+rxNOJn1a+yAt8On69UM0tpgJJ/RfvvJvjzUvO6uIhuG0B8fpDYu1K+LTYfohfIF0TsT9s/3+eQW1+Bz2Ro1NBcFnjbdg84fpPDgsLPY51JVaFf98Dt7msPPcR14tsX2FnlMTShClLoJjpzg4HpDt2+aukDdhdnAeKOnKwR/ri9JjR5/2gC0ZS3s6nOFSf08BAxlnKAEwW/ZR3jAjPC5NvzJ2KybNkskY9L+BUZdIfgm/pN4mXZN0r/4J+hMx1qw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797755920; c=relaxed/relaxed;
	bh=/brdrM/uaFhL7sKEU/tf6hAsEG+8tV9oc6GElreyquA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=aOf97cgu7a34VoKNiHwt4iDQBMC9lehKq7xbOs8Y7HwC5fpCVREwWysPmD+fPPtloqHfHjSnWUCA8w2dNP+ZxPnHOWlM3GZhT+cWSWhVWGoYy5axr3foDEc9QmSmBma3ie/+HzKvv5gzBb95LwOCpwwSzzZQTcNZGudr2pbL8JKxF+gs3gLI04OUxmc8eAtFD9f80pRh6IRQqvZCc2qU+rgCd37N0VpiKIA9kEsSlFSY8TqACjqcOIHmX2WWJYrNW+sdQ49AXYeVcFPE8g6Cn/xQMvGAFYASXVxhVGbFieIqnFEFP2V+FbjEPiC46qb2R7lWYLA7VhSjNodF/TUTxA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=d9IiNyWW; dkim-atps=neutral; spf=pass (client-ip=209.85.214.180; helo=mail-pl1-f180.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=d9IiNyWW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.214.180; helo=mail-pl1-f180.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsZYC5nt8z30W9
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 19:38:39 +1100 (AEDT)
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f71330bc20so3640235ad.0
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 00:38:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755917; x=1798360717; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/brdrM/uaFhL7sKEU/tf6hAsEG+8tV9oc6GElreyquA=;
        b=d9IiNyWW0uXZYtMeDF3JITlQmptsOjrjVL1GI6HUzQOWvtEfeaGNI6KBbvdbZ8dMX5
         q7fLFQpPUk8MecnJud8jMKIayPmwUuVMd+hbwU14C8uXu/t+hC71ZqcRPWm9pt8v80xS
         BoCkwKul8NrxEEI71I3h72BSxbFLYIiLhafXVDmMtd8MPquCzCS7xQXHBns2PDa7AIGC
         DQuXUCNf16qa3hxeGL7QhXNQKraUCpRz2SINx2JMoH3jneRMU+hAWAvud/LUIlWGMBbf
         3foQhaOteFPL2kMwDPTHLIFSvej5f4gfeEfUx2dvTRMXGKIyytpFgS0UYdDHlkZdxJsp
         I3rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755917; x=1798360717;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/brdrM/uaFhL7sKEU/tf6hAsEG+8tV9oc6GElreyquA=;
        b=BVdsPpnPK6/QFif8A4qXxONmAzyGW4AwOX4A82E4SQULO1enPyvp3tQ4WzDuS7SuBw
         hxqmv0kgUYH6OPuydp2SFPoA8NjLLmejI9ehbTezco+ZhIwUDfRZrF3rzR1rq9VCRaLa
         wqSSZ65PEppq/OiRhJRi9iY1exuRtX8p7mS6EtoB4pzJ+lctaqvcFkY2Sh3pMbNtFNkb
         E0uA4LqInXNbdULszvFJpEr48cVN6/D/a5Amo/cW3oiirTigqveKpM+uKti+L/ai+3S7
         TBhKrdCabsJLHZLcmjRY5szKCoj2362FAsMyPz3JcwuwwMy3flIccu6D1HiNL9jB18ZP
         AlJA==
X-Forwarded-Encrypted: i=1; AL+hErGLHeF9K36jEpx3f6lHl8wW2A9JMvhCBGYg9lcrkiA2TY9B00z61oXu0vKe0vAtmLjCuAHLykdQo41nv8I=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGncIOnyzCjjF+qujOhLNyPjWTMCufKHS+0VQfnsVRGA1ypq2pX
	efsIyG3qhi3InI1SshhHNzC0V/hpMZFKLn79ecZX8dgZuOuG/8t+ydzMa5Y5ASk1h4I=
X-Gm-Gg: AZFdTZcC3HV943TjB8uGO7hyeleTEUoXHaRSRHZDK8YvPAPnjouGPJfrxB7v1kSuYC/
	zBfYoGzpaBQWXatejsMehRWsjpU+GPiewH+CBQmVny3Ht3A+RuUN31qQdGK1WMrBIyWzzSzkoYO
	e2QCpEb62//NBrTrkLMgUT/J0k7haIsCgA1GsktiCd158Q2Mip6ZQ0J1OP2e0ooETVNQrwPz+JN
	zsJ6QR9hlI0MTQF8JtUbS3Odf06Fn8IGzgNkBf6t5f9wnoLx8/JE2iDNx+uM/bddNltJGdRxGtg
	ZKDFhvI9pEAc6W+j+M5dzvAYcnBsjFftTC7mUP5HiCf2LawAHFNMQz1FcBtK4fCyv51v+YKHIFS
	Seac7xuBytd1MEVVhr9ZziiiXjCbAULskIHSQ+FQ+xmqHOrAHGIg7UesWL14rgRibYuSeGWb+6p
	ueq0ObdCOH/AtWbEVsVKpc5fzzKi9NJZrwHGqeDuVLYhHbyMX4qM7608+yZ8S9ExiDO8tPjFMFL
	pCfHXyJ6P1G71yyEuMjwiBiU7se7cREG1XiGnD7qGa2uURzguFN+vU4zkDgGNA7/NoMV25BzUKV
	iabtI2yt4N/TqfRVf1n6rYH8qkqULSBAgQQK9NG02AwJJ9nD9z6OcU32WaBlIUTPexULyxYPGe0
	LN/vrCYqCvCsK/ruwhfYbjgKl5PZ8gStr8hA=
X-Received: by 2002:a17:903:2448:b0:2f7:1c0a:2457 with SMTP id d9443c01a7336-2f71c0a2767mr8994845ad.29.1797755917611;
        Sun, 20 Dec 2026 00:38:37 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15724895ad.33.2026.12.20.00.38.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:37 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH net-next 7/7] net: ftgmac100: Use per-CPU 64-bit netstats
Date: Sun, 20 Dec 2026 08:38:32 +0000
Message-ID: <20261220083900.1-8-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083900.1-1-william@wkennington.com>
References: <20261220083900.1-1-william@wkennington.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use NETDEV_PCPU_STAT_TSTATS with dev_sw_netstats_rx_add() and
dev_sw_netstats_tx_add() for RX/TX packet and byte counters so 32-bit
ARM platforms do not wrap byte counters every 4 GiB while preserving
error counters in netdev->stats (dev_get_stats() dispatches to
dev_get_tstats64() automatically when pcpu_stat_type is
NETDEV_PCPU_STAT_TSTATS).

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 35ca544d17f5b..3757c5697e13f 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -663,8 +663,7 @@ static bool ftgmac100_rx_packet(struct ftgmac100 *priv, int *processed)
 
 	skb->protocol = eth_type_trans(skb, netdev);
 
-	netdev->stats.rx_packets++;
-	netdev->stats.rx_bytes += size;
+	dev_sw_netstats_rx_add(netdev, size);
 
 	/* push packet to protocol stack */
 	if (skb->ip_summed == CHECKSUM_NONE)
@@ -759,10 +758,8 @@ static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv, int budget)
 		return false;
 
 	skb = priv->tx_skbs[pointer];
-	if (ctl_stat & FTGMAC100_TXDES0_LTS) {
-		netdev->stats.tx_packets++;
-		netdev->stats.tx_bytes += skb->len;
-	}
+	if (ctl_stat & FTGMAC100_TXDES0_LTS)
+		dev_sw_netstats_tx_add(netdev, 1, skb->len);
 	ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat, budget);
 	txdes->txdes0 = cpu_to_le32(ctl_stat & priv->txdes0_edotr_mask);
 
@@ -2292,6 +2289,7 @@ static int ftgmac100_probe(struct platform_device *pdev)
 
 	netdev->ethtool_ops = &ftgmac100_ethtool_ops;
 	netdev->netdev_ops = &ftgmac100_netdev_ops;
+	netdev->pcpu_stat_type = NETDEV_PCPU_STAT_TSTATS;
 	netdev->watchdog_timeo = 5 * HZ;
 
 	platform_set_drvdata(pdev, netdev);
-- 
2.98.0.rc2.307.g244b56dba8-goog


