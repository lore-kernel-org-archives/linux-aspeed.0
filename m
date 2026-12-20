Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD43606A31A
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 00:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=H0PMF3+h
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsz2D6KTNz2ynW;
	Mon, 21 Dec 2026 11:01:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797755888;
	cv=none; b=NMd+4AitzlWQeDhJsrSTNCQWX5IHqRtCoj8o9N+HAe/VRDIFBL3hCifoCnVhsG88xpKcE+Kkfu8450uSK9hLUMN/wc+G8/OeNqH6e9ycjSA2DUj/745nBRV1KBsTI2yRmOaczNaE+rHZt2NlRS53xwKlty/b3fHvCFnOlShdZj22zrH5pGIPgqETZSPFlTFrwM6k0ErdOjXPUYSw1MWYAVsYZLK2AnLEhFuSxtWWjf/o+bPftzoy9zYZ/nsZS16GabHAbUBxkXLneuUlewtgg0XSI571WdV/+2P85ALOb24QIDIHmSLjxZeR/3zqNkNWHtSHWmY2JdjeogkMEfredA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797755888; c=relaxed/relaxed;
	bh=aayGQq4GTW0OsS7ZpHtYwKbffmxpPdE/L86aJvTtqpo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=ObL7HLlKhn/tVnWcOAEm18WbPcU8z2QcNy0d2N4ebD4CISmHRcD38Hg+IHEj0O4l3xpGQCoXe6CFWwWCuVoMmCtCoPeFKrHzqn6VcRaW0Q8XmfZiXWf1uLvZBlM41pQ91dW+3v9mXq5d6RchJmK4qpWei6zkYNChIv1W1LIitm7xx+h8Le8juoL9RKO72H3eO0/VLz1J6HS6esmK69tfaLJ/LUWgLFCW8ldWwRiw06aaCaTHVrc2impvTfuDocxFx/vkbgR3nUeAAQKWA29TI9AXqbyNKszcBmhbIGe1tnhFwALmET2Q2Un062vlqBGegHm5A1itbCCESU26+XLRpA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=H0PMF3+h; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62d; helo=mail-pl1-x62d.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=H0PMF3+h;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::62d; helo=mail-pl1-x62d.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62d.google.com (mail-pl1-x62d.google.com [IPv6:2607:f8b0:4864:20::62d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsZXc22NNz3bbx
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 19:38:08 +1100 (AEDT)
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f5298ef30cso29613015ad.1
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 00:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755886; x=1798360686; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aayGQq4GTW0OsS7ZpHtYwKbffmxpPdE/L86aJvTtqpo=;
        b=H0PMF3+hyoohKAooDVaR3ORvlEnvW2UmVpMMXL0PZi3oa4ed80tvLlZvGFgaKLbyax
         q7ovIQE/tnb9oRzI1Ui6CBXc8vSUpzwz/PdSJ4Ay+vNLhJ54Pjj96oqTEuw3cRTO5Xh3
         q+Z3zmuYZh/Pflh+O4Z/OusblsNgaJr3fnS3s2qtHJUd59tW1s6p93SAzRrduo3Ake8r
         rKEaKn4W5r0rJCyu/sOb9snczOsTcjiPln9Uze+2+TPCmp7R+bsP0HnvRX+32q+mUwBI
         4YWkkzWWK/IyBAqOMWA6ubd3cfSGVoEjbh7uM++8lZejaiPAeKm9KKIWNoXZ1KyjXpYr
         qoFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755886; x=1798360686;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aayGQq4GTW0OsS7ZpHtYwKbffmxpPdE/L86aJvTtqpo=;
        b=Bh5SUihlNy+ZRmbwrKE31r7YTc3Qn5206IGsOoifvkV4aXf6ngP3COxdbyL6ky3dCU
         y/0Yx/Ntv0xmn8kAa04TJA494weCU8G1ObEj7BKCXOuQV+PmqHlaQrubRbcr57E5iKdM
         1c82yt6cAo9eXCwqYnOkvD6Z4f9hGXw/W9v8f//39neHq35aDUHZlqGUoIwOJ2t5rbYK
         izH/VFFvzTTBexDIfXJxLWdRGcRyVxu7wJmFMrCEHmBH1/ZWm1e/JnbjIMYNY6hjfeq8
         S69fcSVT6rAnJl9FR3TcI+tCydwmaZhWACgVj2RzaSWHJTzBguUPr5mnSeiMJA+0I9Ey
         qsjw==
X-Forwarded-Encrypted: i=1; AL+hErE2DnR1YMqulyWffF+wZnpPe8c/cHozAixTjevykj3u3GLIqREur/xJsOcB19al6mvXShMQWTF4JRYhXDM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGlOvI0j3dgQ0F5FjyKymOeD6VMNki7Em+yiykEZ3vcuIqCfaHf
	qMdtRGAm+R6zjKdLYamIpqdoSf9ORiJe2fPnx53hUxkOslY8/jEmKPczWE2XdeNJySg=
X-Gm-Gg: AZFdTZfmLh3BAOxPoMRtjUV5r159S3Gb8NTHADHjc99yjiNKIsDfGWgpjv4jP+wr5Q6
	IyHWvoZjaFEXAw/OyF6PnXBbnaq0Pl+EDoN2BWdF8ZvZGWMpzizN7w3pTcnlnLbwFmYxtO1/U+e
	3LDHcd0b9zv0LH5207dN6aFzpqPWS2MUatXHv/RY1u7X3s4FcXiqRw7OI2B0k/RYYJ6ELDcGKfG
	HfNcYwSMge2zjiozjxzlMcPxntWhfzOmSX5udwVTUgGW9j/inNLo17/POgSnwx5alPW5DWPGAAF
	imC8A3QrFXq4Rd9WOwyeb+pFdgDaGh798+jg/WNIzmvuLOXMjo43K13DhnfxLXqj4zTObKrB0lZ
	aoHZ/BYA9eYWQnwO53uF0mGFHypcQGdQm9UD8SKXS+EZ6+iUU1xHwcQTEy7zVKLUJjpHOMFoaub
	hHq35Q9ibBrV2pM90uxCZei2dU+skxRU9IFxpLSCI7ixfd6z88XwIVTI/IU8u+gkQ3KIR7op0IL
	P9EBvZ0fNjfGoXaVYABey9h5P1SNr0yIJqO25w42dNLQV8T0rKkI7rTmqaiX7ewUt5a/e1bD0Mq
	i02Xped2ZKcx+yXAkG+9Hb9Mtk2vJlqQKNgFQgzlIW+e36c1UHD8RtwT47imSP9CAI5baBgBie5
	zC2sdTh208NLWNUPtDe8aU160iFAX4fwShC4=
X-Received: by 2002:a17:902:cf05:b0:2ed:8bce:aa38 with SMTP id d9443c01a7336-2f58cb334d7mr28875905ad.3.1797755886001;
        Sun, 20 Dec 2026 00:38:06 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:05 -0800 (PST)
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
Subject: [PATCH net v3 05/11] net: ftgmac100: Validate IP header before reading protocol in TX csum
Date: Sun, 20 Dec 2026 08:37:56 +0000
Message-ID: <20261220083800.1-6-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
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


