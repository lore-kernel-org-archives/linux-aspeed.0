Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169DA606A339
	for <linux-aspeed@archiver.kernel.org>; Fri, 18 Dec 2026 08:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=SY2rpU2J
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrM3Q0kS3z3bqZ;
	Fri, 18 Dec 2026 19:57:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::52f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797584226;
	cv=none; b=NVTOZRrnU+qckwVsCvQLLB9YbHZXIi3RnFRdsfeSFMdk9kpnWMZBo1rW2GCaf4qHRTRRnsjv0G5gEtrswruHNmc1bOC/+HYmIKdB6j9gdYYWHkqxwRDbFIVP1ZnbpQ9wUek3IuosRSS6vJS3TvkJ3PQ1XOxQzJNybQqaTHnad1srsN51lBEBAFk8UqN0L6Mq0XLNEjNulsTdqyDXXnOwFqlLdXOPrBGE/7MSxK2HOKNylVez0Wypbg0HnHXxuyEhYIxYuYYAnDIYurQ1HrgXyMtP7fVd6pxr3mNIOAzZwUtYfaxFCEPYJNDw8UjpDm9sfpmO9+sA0Oa0uu0WCNv5PA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797584226; c=relaxed/relaxed;
	bh=2PDjCPKBaTJKPHBEIqYuSG1wR4QP2upCWay1Z/dh9zw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=VGzKIDhnr7qsOatxLs8k5/3F1jf/iJLIcWd9jFpqD31S63DNHRbdEp4oIKc0gEc2fdYZuJY1gm45fvV4XCcXCp/JHtmiaUtQFLfUuU1pHj9h7F7VERRYYIZZqKx8ij8wE/WRgUZywEOgyibmqXfZpDMFJDjoyszBwqDJNbDRxmiro290GBoPDW2AaNVFFA/rx0n55Ikte7erYJq1JwH/cV2n5igOwGHeaWKb/3+RUTd6P3OyO9Lik5KfzfscgRzZv78lFntRK87zgV6Ir1C8lYYLYyqceIiQjg6xqZfPZ+C1nZ91p2RtJ/hhhgw8w/vWXwz1ROGJMUUaI/u4vC48vA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=SY2rpU2J; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::52f; helo=mail-pg1-x52f.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=SY2rpU2J;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::52f; helo=mail-pg1-x52f.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x52f.google.com (mail-pg1-x52f.google.com [IPv6:2607:f8b0:4864:20::52f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrM3N21kmz30Vb
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 19:57:03 +1100 (AEDT)
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so749612a12.0
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 00:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584222; x=1798189022; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2PDjCPKBaTJKPHBEIqYuSG1wR4QP2upCWay1Z/dh9zw=;
        b=SY2rpU2JCnLIe6FcwORBh62wHPyfjyuY8rOQigYJvtb81RpCJjw9Dd3cpJXnnhpC58
         MuBWhlbCDEOs2BbAizqvX8hy7eVuY4PNS8NVLTKR2D6Ow4Qoj8ftCs+dobs+a+9aiPPY
         NFRXFj4szb3YvhmGsNwqoU44HNkiA5wzkS76ApOWAHJml1E+4Lu6/Hc09H7XRdarz93d
         D0JHst/+LcH8m6LV6KPNbVWf4rxtLQavxvmPr3Pvnj2Ye73ZRrgA5v5VvSfocOlzPGCL
         lf6HS/FEt7brlDVJ61L2fBvz+J1/dcdGULA9kDhExqF6Cr9C/Jtop7deOEOZCDzLRsDA
         fGNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584222; x=1798189022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2PDjCPKBaTJKPHBEIqYuSG1wR4QP2upCWay1Z/dh9zw=;
        b=yjTH0qwYn8t5ifmpFGGYj4Ox4FikWSy8sMAqL+5EJ3r4JNyGGW3oorcPr4Ywq3R7ld
         cU2x3Qf4GMMBOCq3GVppA0cnheMFtM9+zDw+uLJWywtHx6u8wFgks5pEa1P/cSvo+395
         bork2n7UhKAEuEzkI1C+sloqMkDdLst3Bi0/GiOSi9OGHZ7Ianq6uH7O47YN3tU6Pzl+
         ytmMvRr9Q0OQ4O5Ttuq0oCJ/fhslsv/mprScXBNb449lPIchY5mJZoA0QhpNkAUrwqIH
         aTCQBD6YVxYHRgUzIJXR/0178zgUChQNDkjBvZIu3MAPzcjf4Vzd+lAR1AxEBWHq2zZq
         8oag==
X-Forwarded-Encrypted: i=1; AL+hErGfbFL25hwCeLExuxhcboWC+DwKMBJ23avzoZRSdT2U0qjMcYXu/RAa8Oku4m8cpFd5tMR67J9yxpgBcfQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGFKJNC8e2pOoGbsIbuBSH2iCIbDNW3nobytsl1FHWgA3os6Oa1
	aLH+yQ2vcUIQFNwmc3+0p9u7NtUmpFn7lcoSnyR3oIge2f3qtuA3GXyfUFdsrssx4wM=
X-Gm-Gg: AZFdTZciqx7k/R0ZpJVn/Ld0qKl70S6zOKpn4+LNUKiqgCbORDh9xsrNjDEQ3wqv1l8
	fDAAAAR7CK/2hL1RxxXa+UG9St+frzBX8YePNH0SiE2TBO1sPBRC3P9xNWHQ4L3J2/3toGNeQQZ
	+SE1ksE22XdxTOq6V4wR2gXFZATAkTVx5unxlZklbdn5EUg8NuD/Ph22/pndrMPpq2qWsVZTJ8H
	49Z3j7l6Z5IzpJP4iin8qNIcDIGFO/uE5pO9vBZnYOTOxJqV0ZXc0UCJ6a+72SB5PfIEQTCGNh1
	0WUDQFgvsaROe9Nkekswk5hQtK6mhG0KRvyDwr++07e06Z66HTPAjprLSxgZvvU/GdklLmSFDjj
	SgvC48ntcdxfZ+cRQRRbc2eUSfwStHd4dxK/8/xWGWX3k+bGH42f+HzUqTUQIzrxlCTRwX4WtXs
	gYLtDXrzzTY/Zy/bxzt9P21eTmyuAlIU46+i/GWOHXMAyZV4vNwAACMojFc9bjVI7eM6pRFJc46
	sxMdJX+xiswHV3WUN8Je+868e99fXAdOoVo7k51uEI+s9PYy6+Cj5lzbaPtJ8nL+L3KpVbCbwdy
	un/Q7nc+zKXWiiZYHVxT3NQRb6qYSk9U1mZLtXBCSWMXZmBPfqxtBDyqcNCG0cL/7PjjWhiJQPp
	dRnhdPL2PtlYOqzMX/XB5koskpAUDCSrS7Wg=
X-Received: by 2002:a05:6a20:a11b:b0:3fa:10b3:c8f1 with SMTP id adf61e73a8af0-42b448d4ab1mr1518772637.41.1797584221695;
        Fri, 18 Dec 2026 00:57:01 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:01 -0800 (PST)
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
Subject: [PATCH net 05/13] net: ftgmac100: Validate IP header before reading protocol in TX csum
Date: Fri, 18 Dec 2026 08:56:48 +0000
Message-ID: <20261218085656.3904602-6-william@wkennington.com>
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
skb_network_offset(skb) and pull the IPv4 header with
pskb_may_pull() before reading ip_hdr(skb)->protocol, falling back to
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
2.98.0.rc1.299.g237ac43ce3-goog


