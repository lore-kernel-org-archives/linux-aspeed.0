Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BD5606A32F
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 00:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=oUsE6bU4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMWd5Zdzz30Wg;
	Sun, 20 Dec 2026 11:21:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797663716;
	cv=none; b=JgcnWxhIzmr9oOX+7jER1R9EP/kx5sd0yVrgPtPclPvNTHRx2OUCjJXX1qChcv/QZQAvfvbBsVkjl9GFavNeyr6vwtO/cxMkJJ2xwNu95s2qSJLdjSdZijlCORwnZ7E2SxulVFqRzSN0GdHyFhRqLoiXWUiXomayUqkiDjjNAOHn0SPGzJ/FkZathsD5q7ePfulmU/9ct41gJqpWE42aoZ4A5fQYg8TF46I7RFB1mOWvkCBJaZQOFpu4RpFykvqv/xvlhNTQnwNs5BjVyYtCtfligSMhyQFujQpS1+O6AlfUjilqxo4ANhYsLEvZGyQYZX9T16ziU0MxB0DqxbVktQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797663716; c=relaxed/relaxed;
	bh=aayGQq4GTW0OsS7ZpHtYwKbffmxpPdE/L86aJvTtqpo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=eO6i1/Fq530Z4FsYkhbvMqF3I4ZxHNJb2SjGTDfKVQI7MYs05l5QiAIMi+7FVkMW2Is+3m1klGLC7M7TUcCBPX6IhWAtl6Ikz7aYCSU/Rnfese50qNrLa0eiJPRwI9sYDNEtIdgruCA2uEspPnPTJ5qFjkIu8IPvgw5iSkW4Jq/TsaPqczI9370uOo6du7spDTEswuGO+0d4mb+DqOzEDUIo11T/LXNYltD7+kdbcdO9mJABnMkUDxkMdc+47U5m1Mlg/BxMwLvibJ+hs5c5RerFzs4Wz27r3O7idVr+W8fYg8LlWlmWvCr3paa6e4TgXwC6DTl+Bxwx7CiK6SC9gQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=oUsE6bU4; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62c; helo=mail-pl1-x62c.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=oUsE6bU4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::62c; helo=mail-pl1-x62c.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62c.google.com (mail-pl1-x62c.google.com [IPv6:2607:f8b0:4864:20::62c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrwS3514kz2yRM
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 18:01:55 +1100 (AEDT)
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f0634667aaso7220795ad.0
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 23:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663714; x=1798268514; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aayGQq4GTW0OsS7ZpHtYwKbffmxpPdE/L86aJvTtqpo=;
        b=oUsE6bU4OCadO9bKvaRZ2yHjtMCTAriMtBywis4S2G1c8MEfNIh7x2mFYmYKpiLPdh
         WU42jkW+G9oaWQ+CUfkCNA+WEbDCeN7elWi9JxBCEJ3P9d59QQrrxv9scTUKOJhBPs4/
         W2/nCAEDDBjLxUdkcQ0jSJS26a/SEEz3IyGT3Zrxia4B3vJG3XcJNfnnJLW5olQ8v0Bp
         KHCmDgZMTptx0iJ7Giy+I/k+GC8ht4QQSEWCBZaY0rCP0/lFM6LkUBeQu8BJ+z8n+ePw
         rc2rOBRkR9MhJbZwUU9OOOdACYcOV+2MkRjDHMpZQbiEo5XP6A0hKRpAW6VOAI/rRMtK
         RX9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663714; x=1798268514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aayGQq4GTW0OsS7ZpHtYwKbffmxpPdE/L86aJvTtqpo=;
        b=mZ3btf+o0Wq1RbcNj4EyI+hVyohXnyJJlyfRHnw2cUy3ZUYRFG404oMhaEks1YcAny
         wj5xrMXBCkabHJV057RR4uIGS6bZlsYnoXzQr4UEWKyj5fnk1M+ztB3ymr1sMfxET6Tx
         AsELPeBTj9MaFgK1kBqgTlebzvH8xMcxDF4zHyWYFUq/2iEhJmXuu8P6sz7IQSWyjgFH
         eFGdqMq2gY7wm+MN8cQHWBR4EQgp08DNCcpiTs9EQKer7cnJMLvOqxY7dbKyzwzQmQiB
         T0eTuzUN5PdyohygIXQcAmxT7YQHE2r/ktuatviqU22Wyr6JqAblLqEvMADAykXUlmoX
         ZaYA==
X-Forwarded-Encrypted: i=1; AL+hErEXLoU8Sg0tV3FQGCiGBjE48UZQB8sdQt+5oYgi3A+uytwcUMd4udDtPQNQk7qLF4Wau7PUtvtUKToGdR4=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGiMFr0GmkD0Zdipc9wb82DFK+ldq8Z8P6NOAxLtkZljlMklf0V
	mWevJsUZ2wIzEJ2oAg/Pi5yIaQ+RHe3IrgV5LwP4lt3GPTT3msXodMk/+uYnBvg1JRY=
X-Gm-Gg: AZFdTZdepjUcYIXsV5UVEwlh/eeacFe3zDV46WMK0+XpIYIanmSyxaAjryZIfrZBGBO
	KDdZqdQDKTc/SyppXnGwCbnm2RaiA695t25k6Bow8vNh1hTrw/myczhgpYjaOU8KG7XQjvwjdzj
	LIieYgxeNOCYcDBVInUxObo7UwYmjY7WD4moM94AXv8oxmlr1reQxbWxMR0DnKFbJQ4nei/0VaM
	ktKvzqt6an69eqygrsQy78X8IlaNQMdFVVjAjlaiMc8mstIuMpxY1okcnSNK6SepbQQ5Hr3oExW
	gFZlVBeQLJ1x7wQBtfhAx2cI9G2d23Y6PvWK276eE7CQZ200X8W/ugAVeS7JM/vOB5MZ0quOEae
	5S3gvluXLf4BiPmIXfrVmlIIIZzGthWnlxUO2HeHOB3uJYZQPzQYYW/X2nCnv5n5P3rKoNQjQV1
	8ZZVXtz2+cRWkae+9IlxMcqqcJqNHGDOw9mlQg2tuN9LRh+lmu5t3Eha9WJYE//nV45nTUb2rY2
	VH7aS6J0wO9AAgeJ5k2PXaKS6t/KI16ICm0E6xh8qBB94HPteCzP2fmVPG4t9WjPFmIyM8AihhU
	XX3To5h53OhtqtdlxQV84d2cFvpv4YgxPbSLJLp3okXPAQyBsaT06k1Aqtq8lbccasPW7GTuwTU
	dDGxU58HKFnHOFNkITEKU4aE+0WALJAuqpl8TtVaCyIYs2ZUevH+XvWqd1w==
X-Received: by 2002:a17:902:cec1:b0:2ed:1cb7:79a2 with SMTP id d9443c01a7336-2f58ccd1a74mr5722695ad.25.1797663713455;
        Fri, 18 Dec 2026 23:01:53 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:53 -0800 (PST)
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
Subject: [PATCH net v2 05/13] net: ftgmac100: Validate IP header before reading protocol in TX csum
Date: Sat, 19 Dec 2026 07:01:39 +0000
Message-ID: <20261219070147.2228631-6-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261219070147.2228631-1-william@wkennington.com>
References: <20261219070147.2228631-1-william@wkennington.com>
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

ftgmac100_prep_tx_csum() reads ip_hdr(skb)->protocol directly without
checking that the network header offset is valid or pulled into the
linear head. On non-linear scatter-gather skbs whose IPv4 header lies
in paged fragments or on malformed frames, this can read past
skb_headlen(skb). In addition, ftgmac100_hard_start_xmit() ran
eth_skb_pad(skb) before ftgmac100_prep_tx_csum(), zero-extending short
frames to 60 bytes and hiding truncated IPv4 headers from
pskb_may_pull().

Run ftgmac100_prep_tx_csum() before eth_skb_pad(skb) (still reading
nr_frags and skb_headlen(skb) after both), and validate
skb_network_offset(skb) and pull the IPv4 header with pskb_may_pull()
before reading ip_hdr(skb)->protocol, falling back to
skb_checksum_help() otherwise.

Fixes: 69785b79ca9b ("net: add Faraday FTGMAC100 Gigabit Ethernet driver")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 28 +++++++++++++++---------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 86aaeb0b46a1e..4619678dac1d5 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -736,8 +736,14 @@ static void ftgmac100_tx_complete(struct ftgmac100 *priv)
 static bool ftgmac100_prep_tx_csum(struct sk_buff *skb, u32 *csum_vlan)
 {
 	if (skb->protocol == cpu_to_be16(ETH_P_IP)) {
-		u8 ip_proto = ip_hdr(skb)->protocol;
+		int nh_off = skb_network_offset(skb);
+		u8 ip_proto;
 
+		if (nh_off < 0 ||
+		    !pskb_may_pull(skb, nh_off + sizeof(struct iphdr)))
+			return skb_checksum_help(skb) == 0;
+
+		ip_proto = ip_hdr(skb)->protocol;
 		*csum_vlan |= FTGMAC100_TXDES1_IP_CHKSUM;
 		switch(ip_proto) {
 		case IPPROTO_TCP:
@@ -762,12 +768,6 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 	u32 f_ctl_stat, ctl_stat, csum_vlan;
 	dma_addr_t map;
 
-	/* The HW doesn't pad small frames */
-	if (eth_skb_pad(skb)) {
-		netdev->stats.tx_dropped++;
-		return NETDEV_TX_OK;
-	}
-
 	/* Reject oversize packets */
 	if (unlikely(skb->len > MAX_PKT_SIZE)) {
 		if (net_ratelimit())
@@ -775,14 +775,22 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 		goto drop;
 	}
 
-	/* Setup HW checksumming */
+	/* Setup HW checksumming before padding so header validation sees
+	 * the real unpadded packet length.
+	 */
 	csum_vlan = 0;
 	if (skb->ip_summed == CHECKSUM_PARTIAL &&
 	    !ftgmac100_prep_tx_csum(skb, &csum_vlan))
 		goto drop;
 
-	/* Read fragment count after csum prep, which may linearize
-	 * or pull fragments from the skb.
+	/* The HW doesn't pad small frames */
+	if (eth_skb_pad(skb)) {
+		netdev->stats.tx_dropped++;
+		return NETDEV_TX_OK;
+	}
+
+	/* Read fragment count after csum prep and padding, which may
+	 * linearize or pull fragments from the skb.
 	 */
 	nfrags = skb_shinfo(skb)->nr_frags;
 
-- 
2.98.0.rc2.307.g244b56dba8-goog


