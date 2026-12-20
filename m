Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E655A606A31A
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 00:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=OE+VKgJt
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsz2F6fBbz2yk0;
	Mon, 21 Dec 2026 11:01:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797755919;
	cv=none; b=oYE8wMqe71lHR9rsZoEzDPBbQg2WdLjnqAyFtCVvGgVOLYp5hh7bIFqYy4sn1uTKlQQIoHk6o6O2zwxKb9agbEvQ7PPKxbjuiGplY1P1bHNzrhH3nhFnll8XxOUQY8K1IE9THywfjVqflH4hZM0gKQhL25OgWmZi/9ejeYYIXSLagUsEXmRJaYAaOQesdP3utBzgv1dV7ttnW0EPKYeg4xLgkGvuLkCmvAWvje5RZHK51uZ9O1sFBoNrkuWpY4m69M1+daiUWUGatsR2aX3vGvVZ8akV3CsP6yIg4TNBF9mbwui+TmHLw6OoFwxDk0/rktPQWoBUAGhJy1JOd0wICg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797755919; c=relaxed/relaxed;
	bh=iVpur0N03Bt/7lhfq1MjP+aMmrwp3VW/+2uAz5p5tDU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=VgwpV2l2EaXcH/qiZsmzjwcQ69j2ZIHvnBwh+VAjfxct8WC6Czz6DQe478Q9wLa+sKh1CBRkVu2ivaKyxZhMf2oIvnmwKSvwaTiUSwuN9h/kIqSrKj2ifZor6qZgWOYWcfB9wOfu/sQmq2zsXjpI1Iq/1MdmR7dprxYGRH5xDOtRuq3Jw2+yCSqMLwswE1XSIf6pvy96bsdjgeTFRrMRjy3aEoblUm94RayWJi90t1igvHiZIUBghyWxmoTGqOPYv/lZBWkwoB1c1XkP3hduwGiHULbS49rk99bX78MfHsSClFwuStPwnS1eukeKzmR5U2mLl1pQd5lo9i5kyXFgpQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=OE+VKgJt; dkim-atps=neutral; spf=pass (client-ip=209.85.214.173; helo=mail-pl1-f173.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=OE+VKgJt;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.214.173; helo=mail-pl1-f173.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsZYB68Cpz30W9
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 19:38:38 +1100 (AEDT)
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f402a5e13bso19310085ad.0
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 00:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755916; x=1798360716; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iVpur0N03Bt/7lhfq1MjP+aMmrwp3VW/+2uAz5p5tDU=;
        b=OE+VKgJtXBY2xrnmCJXpVNz6/lHBidMkd+5Ct0yf7k5TvX0+CxpBMRvS3+oKWKL/Zs
         J1uZXDA3gv0lV4vvWqRRHNgvEsLNdulzoxVetcWNcWbpv5uUKKulCCfyI8ashBgeS5/T
         R1S6tmoGYvyP2iG6mika5QR4CzHlTO0K3i657TIPQzIUiYL1wiazZDD/Ywlby7ZfObsx
         +Epa2uxgGqfNX9RAbWQIWr5OGnrNaaF28kNPBzsYp1nc4fOhN/XUIm229J+Xv3ZF4Sxd
         pbt8rLpEVaKlyDj6RjrtE98jGRU8z75i3I/fDu9b+NEqe2eRhOMecLCACghzaInLYVL7
         bTtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755916; x=1798360716;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iVpur0N03Bt/7lhfq1MjP+aMmrwp3VW/+2uAz5p5tDU=;
        b=04Gp3CTSLWZkHakktraprgFarNBJyNnKxrpXK6FafOhUyym7ZedI1YQHy7Xhj3f+Bd
         3Xkrc2fyuDX85O5WFChT6bKW/qGnhqYXNWxZobxOIiFQOBUDpoJOdf0WtdsudTZro3yW
         qUQOKNPo35ls095ASD3BPI2C8Wej6raGHgcBSK3GTxE/mssBwX/rrh1DZGAc0q5eueYU
         sogpW9jSA4pSqO8XHxAcISjcQxLPu1TEpulmaVJAPgY77n/J8atiZZlAyFy6o59RiOOU
         7yYuo1nf7zVWmwMFfYmh7jh3UpqeW1TnnKKcdob7GPztX22AoIb3f1FDAMmrhQ5zn1yu
         kD9w==
X-Forwarded-Encrypted: i=1; AL+hErFLspPyttforZmChSABK9DK5RMqVacBAC8CigAKhKYy89gRz931LQZJZ0tbDXn7bFOA+WT2+IxDYhYsNHQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGcBFvrwTdB/6YP4jKKEsqTQ/YiX6oxUKIiAJsLH7xUUdxB0Zvq
	Ipv6HWhvqbX3Bmq2ymajN/8rwvG0tM9CB4aJ4DaPEQfgYNW9m543Qq5Pq4eU/WAvKCo=
X-Gm-Gg: AZFdTZdI6akQrdAf3ZJbE1Vp7iHElpd2m2pBtMXzlzcn6VqNP6DbtLiVt7B9QRT5y95
	RL5dJu1whrNZht2X9TLOU9s+/YU3t0vzqRamE92rx1SLk61QKsbWdh2XwmzCgWcQ0PN5jq1Aqu9
	h37nq/ZHhbZ5QX2hQ5LUpOdPvFVAEBc398+/LI1gXuE68+jk0yxL79TNr5UM5lMQwUjk+etKZve
	XtM5bsdqsEwKPFz2AJFX2chb5GIKFum+uXlqTd8tFt21Oj1l0FV18K6A+IOBGcQschqr2M2mbsU
	652x+UYZR2WZv6+jfiS6AdU+U3aZf7pAu4IY4aP4KuuyaKgb6ar/i1UblnYesWMhzWicTK+0R3D
	a1WKXYrTPF9/qKppo0L9YEQr74GztgNh9SAxWtI/S7VAHNvh11SvtguKJYy6I6tKAAU6ojPjI2u
	Y3ARxiLDs4gRmAQBtBsniVC9C4os4La61Y2yyyUzFrYxyYxh6jd01GVAjgaAm27e65HQEUJs2sY
	V8DVE+EW49+aDHnCekls8N+OHltZvBwdCpB9sOHlSORyXn9imlyGA3ddJEx+rRgxs7/D+gpt1CR
	5vyyJ7LQPEXIriCd5luVMrP6/6tqj6flmC65HtTa/ckz5BZpv3mK1eBiIKDoSewVCuAKQyo4kp7
	sWbMknS0UZ0BF7O89XRUk741JVT13XhzwY50=
X-Received: by 2002:a17:902:fc4f:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f590d50c16mr32032825ad.28.1797755916566;
        Sun, 20 Dec 2026 00:38:36 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15724895ad.33.2026.12.20.00.38.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:36 -0800 (PST)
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
Subject: [RFC PATCH net-next 5/7] net: ftgmac100: Handle zero-length TX segments and use napi_consume_skb()
Date: Sun, 20 Dec 2026 08:38:30 +0000
Message-ID: <20261220083900.1-6-william@wkennington.com>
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

Avoid submitting zero-length DMA mappings or zero-length TX descriptors
when a paged skb has skb_headlen(skb) == 0 or contains zero-length
fragments (for example after TC/eBPF header pop):
- Pull up to ETH_HLEN into the linear head when skb_headlen(skb) == 0.
- Skip zero-length fragments in ftgmac100_hard_start_xmit(), mark LTS on
  the final actually-mapped descriptor, and unwind only mapped
  descriptors on DMA mapping failure.

Also switch NAPI TX completion from dev_kfree_skb() to
napi_consume_skb(skb, budget) so completed TX skbs use the per-CPU NAPI
recycle cache while non-NAPI cleanup paths keep dev_kfree_skb_any().

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 82 ++++++++++++++++--------
 1 file changed, 55 insertions(+), 27 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index ba5afae03ff62..d65225b04dc96 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -707,7 +707,7 @@ static void ftgmac100_free_tx_packet(struct ftgmac100 *priv,
 				     unsigned int pointer,
 				     struct sk_buff *skb,
 				     struct ftgmac100_txdes *txdes,
-				     u32 ctl_stat)
+				     u32 ctl_stat, int budget)
 {
 	dma_addr_t map = le32_to_cpu(txdes->txdes3);
 	size_t len;
@@ -721,12 +721,16 @@ static void ftgmac100_free_tx_packet(struct ftgmac100 *priv,
 	}
 
 	/* Free SKB on last segment */
-	if (ctl_stat & FTGMAC100_TXDES0_LTS)
-		dev_kfree_skb(skb);
+	if (ctl_stat & FTGMAC100_TXDES0_LTS) {
+		if (budget >= 0)
+			napi_consume_skb(skb, budget);
+		else
+			dev_kfree_skb_any(skb);
+	}
 	priv->tx_skbs[pointer] = NULL;
 }
 
-static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv)
+static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv, int budget)
 {
 	struct net_device *netdev = priv->netdev;
 	struct ftgmac100_txdes *txdes;
@@ -746,7 +750,7 @@ static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv)
 		netdev->stats.tx_packets++;
 		netdev->stats.tx_bytes += skb->len;
 	}
-	ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat);
+	ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat, budget);
 	txdes->txdes0 = cpu_to_le32(ctl_stat & priv->txdes0_edotr_mask);
 
 	/* Ensure the descriptor config is visible before setting the tx
@@ -759,13 +763,13 @@ static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv)
 	return true;
 }
 
-static void ftgmac100_tx_complete(struct ftgmac100 *priv)
+static void ftgmac100_tx_complete(struct ftgmac100 *priv, int budget)
 {
 	struct net_device *netdev = priv->netdev;
 
 	/* Process all completed packets */
 	while (ftgmac100_tx_buf_cleanable(priv) &&
-	       ftgmac100_tx_complete_packet(priv))
+	       ftgmac100_tx_complete_packet(priv, budget))
 		;
 
 	/* Restart queue if needed */
@@ -813,9 +817,9 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 					     struct net_device *netdev)
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
-	struct ftgmac100_txdes *txdes, *first;
-	unsigned int pointer, nfrags, len, i, j;
-	u32 f_ctl_stat, ctl_stat, csum_vlan;
+	struct ftgmac100_txdes *txdes, *first, *prev = NULL;
+	unsigned int pointer, end_ptr, nfrags, len, i;
+	u32 f_ctl_stat, ctl_stat, prev_ctl_stat = 0, csum_vlan;
 	dma_addr_t map;
 
 	/* Drop packets while hardware is quiesced after a failed MAC reset */
@@ -843,8 +847,15 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 		return NETDEV_TX_OK;
 	}
 
-	/* Read fragment count after csum prep and padding, which may
-	 * linearize or pull fragments from the skb.
+	/* Ensure the linear head is non-empty so we never submit a
+	 * zero-length DMA mapping or FTS descriptor.
+	 */
+	if (unlikely(!skb_headlen(skb)) &&
+	    !pskb_may_pull(skb, min_t(unsigned int, skb->len, ETH_HLEN)))
+		goto drop;
+
+	/* Read fragment count after csum prep, padding, and head pull,
+	 * which may linearize or consume fragments from the skb.
 	 */
 	nfrags = skb_shinfo(skb)->nr_frags;
 
@@ -867,7 +878,8 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 
 	/* Grab the next free tx descriptor */
 	pointer = priv->tx_pointer;
-	txdes = first = &priv->txdes[pointer];
+	first = &priv->txdes[pointer];
+	txdes = first;
 
 	/* Setup it up with the packet head. Don't write the head to the
 	 * ring just yet
@@ -877,8 +889,6 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 	f_ctl_stat |= FTGMAC100_TXDES0_TXDMA_OWN;
 	f_ctl_stat |= FTGMAC100_TXDES0_TXBUF_SIZE(len);
 	f_ctl_stat |= FTGMAC100_TXDES0_FTS;
-	if (nfrags == 0)
-		f_ctl_stat |= FTGMAC100_TXDES0_LTS;
 	txdes->txdes3 = cpu_to_le32(map);
 	txdes->txdes1 = cpu_to_le32(csum_vlan);
 
@@ -890,6 +900,8 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 		skb_frag_t *frag = &skb_shinfo(skb)->frags[i];
 
 		len = skb_frag_size(frag);
+		if (unlikely(!len))
+			continue;
 
 		/* Map it */
 		map = skb_frag_dma_map(priv->dev, frag, 0, len,
@@ -897,23 +909,35 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 		if (dma_mapping_error(priv->dev, map))
 			goto dma_err;
 
+		/* Flush the previous fragment's txdes0 now that we know it is
+		 * not the last descriptor, avoiding any uncached RMW.
+		 */
+		if (prev)
+			prev->txdes0 = cpu_to_le32(prev_ctl_stat);
+
 		/* Setup descriptor */
 		priv->tx_skbs[pointer] = skb;
 		txdes = &priv->txdes[pointer];
 		ctl_stat = ftgmac100_base_tx_ctlstat(priv, pointer);
 		ctl_stat |= FTGMAC100_TXDES0_TXDMA_OWN;
 		ctl_stat |= FTGMAC100_TXDES0_TXBUF_SIZE(len);
-		if (i == (nfrags - 1))
-			ctl_stat |= FTGMAC100_TXDES0_LTS;
-		txdes->txdes0 = cpu_to_le32(ctl_stat);
 		txdes->txdes1 = 0;
 		txdes->txdes3 = cpu_to_le32(map);
+		prev = txdes;
+		prev_ctl_stat = ctl_stat;
 
 		/* Next one */
 		pointer = ftgmac100_next_tx_pointer(priv, pointer);
 	}
 
-	/* Order the previous packet and descriptor udpates
+	/* Mark the final actually-mapped descriptor with LTS */
+	if (prev)
+		prev->txdes0 = cpu_to_le32(prev_ctl_stat |
+					   FTGMAC100_TXDES0_LTS);
+	else
+		f_ctl_stat |= FTGMAC100_TXDES0_LTS;
+
+	/* Order the previous packet and descriptor updates
 	 * before setting the OWN bit on the first descriptor.
 	 */
 	dma_wmb();
@@ -948,17 +972,21 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 	if (net_ratelimit())
 		netdev_err(netdev, "map tx fragment failed\n");
 
-	/* Free head */
+	/* Free head and all mapped fragments up to end_ptr */
+	if (prev)
+		prev->txdes0 = cpu_to_le32(prev_ctl_stat);
+	end_ptr = pointer;
 	pointer = priv->tx_pointer;
-	ftgmac100_free_tx_packet(priv, pointer, skb, first, f_ctl_stat);
+	ftgmac100_free_tx_packet(priv, pointer, skb, first, f_ctl_stat, -1);
 	first->txdes0 = cpu_to_le32(f_ctl_stat & priv->txdes0_edotr_mask);
 
-	/* Then all fragments */
-	for (j = 0; j < i; j++) {
-		pointer = ftgmac100_next_tx_pointer(priv, pointer);
+	for (pointer = ftgmac100_next_tx_pointer(priv, pointer);
+	     pointer != end_ptr;
+	     pointer = ftgmac100_next_tx_pointer(priv, pointer)) {
 		txdes = &priv->txdes[pointer];
 		ctl_stat = le32_to_cpu(txdes->txdes0);
-		ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat);
+		ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat,
+					 -1);
 		txdes->txdes0 = cpu_to_le32(ctl_stat & priv->txdes0_edotr_mask);
 	}
 
@@ -1004,7 +1032,7 @@ static void ftgmac100_free_buffers(struct ftgmac100 *priv)
 		if (!skb)
 			continue;
 		ftgmac100_free_tx_packet(priv, pointer, skb, txdes,
-					 le32_to_cpu(txdes->txdes0));
+					 le32_to_cpu(txdes->txdes0), -1);
 	}
 
 	priv->rx_pointer = 0;
@@ -1439,7 +1467,7 @@ static int ftgmac100_poll(struct napi_struct *napi, int budget)
 
 	/* Handle TX completions */
 	if (ftgmac100_tx_buf_cleanable(priv))
-		ftgmac100_tx_complete(priv);
+		ftgmac100_tx_complete(priv, budget);
 
 	/* Handle RX packets */
 	while (work_done < budget) {
-- 
2.98.0.rc2.307.g244b56dba8-goog


