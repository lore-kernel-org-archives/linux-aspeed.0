Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B455E606A31A
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 00:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=qJ9vkOgk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsz2F3Z2Wz2yf5;
	Mon, 21 Dec 2026 11:01:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::42d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797755888;
	cv=none; b=edozGImgDd229WijzuP71cbXWH1XVMLcPkxuzJXCa8F22KnNCCRlSFl5EhiCtHpmeilJAKrOL/Rsxyynja0QCKykkWYdjDdifyl6rgnbwnD6On8hGdZkdrJLEV9IdYG9vNrCR6ePgpCaSgufZtXmpy497JOj+Zs7aiSofQIFcUw4KuvCWKTtR2VDG0yIOzSq8/0kCWEjNmomVqJNiNlRJuytalCddQxzj4O1a7RRrLWTsTQW5+Sy1mBTMUF+An0ocnYJ9gJRzGhbMheNYmq4Fxhx3+Uhn+jV/1HORZ6GJhsRcEMTSMiqqiLbl9THx2fuObpRXxFr/ObRoKsbz6z2Og==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797755888; c=relaxed/relaxed;
	bh=ZWQtgr5GzCmWaMhOPvKN995D+3LgBJQVApVa1YlIAWk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=CaV8aeeeINfwSnYJP4pc8CulgpsY6IXq+JROMpYSSNYQhabDsl6+DUWAAMRodW35wVVZvINAVDKoI/lefztSWKavpqpLwtcHq7Cn7H1rfJZDbF2VtVfSq/R5APUp4RaCn0XglQ3c59MZajWWktwfF1ypLsTDXASSfruVJGiUu8kIrdEFiDh+ki6uajiaUDzmWw7VmwLvoQDhz8SM13e6K/uPOhBSh15mIj/F7SvfaeHuWQWWMNeHIriqlDC1aF0hH/0pPQ/6u8IniVbjYJrAH+spknZviKDsP8eXlqrNuzvA4GZfZFpKgFtTGldMH3AKa3oEL//3f0JgqSemTe+E7Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=qJ9vkOgk; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::42d; helo=mail-pf1-x42d.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=qJ9vkOgk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::42d; helo=mail-pf1-x42d.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42d.google.com (mail-pf1-x42d.google.com [IPv6:2607:f8b0:4864:20::42d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsZXb41yCz30W9
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 19:38:07 +1100 (AEDT)
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1542432b3a.3
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 00:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755885; x=1798360685; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZWQtgr5GzCmWaMhOPvKN995D+3LgBJQVApVa1YlIAWk=;
        b=qJ9vkOgkewZT6BOh3FS7xh+K5wlg1TTQLBIAHOjW1zzRx95zkHAV0GJS4e5Kc1hYoW
         WSFGe22P9VVSTMcPo5Kt5c1Mry357jx5mB4cWuLei5oEWw0+U9x1NpTXnE5zYm9a4N5i
         5g0GrRF8+rTPdjFPBR4XcyZMvkO0+Hl3cfK5YLI/HIPEwYUxjOfYa3z1UHmQjDHU+Rfo
         LWhifTbjqsM75kt/pes5ORo/zkkf4/YKsBhxRctKZbQky/X0BHSINBMBI0viDL7JaXXv
         SMFirrBeR7luy1xam14zjOyysbayDXQ4b0Tsm5eCcT+89gdAk+6v30oqx5EUfqDKyrmU
         SRyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755885; x=1798360685;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZWQtgr5GzCmWaMhOPvKN995D+3LgBJQVApVa1YlIAWk=;
        b=sbo0rXi36Bd/4QP4Gr/xjON50Uu0LvSirxdk6P+o1WTnrYmc0uSN3TEBsFUiqjABXd
         rlt/xuAhFpS0EqH/AkU30Na2PWKyKNubxNzQxzZnC5f4B8eG6KmyLK1AChO1guA+iFEf
         2ZjdY4djJKVsZFcWdIU8tWLPzQ5AzVzVOlwf+0m4Fo0y1l06ax7L28ETBwD0Q2EnIct9
         amovbpsz3l5mHLRfvUDiBQFQY7jlHL3mS+PsZwYbv1MD72/ChbanZ+yG6H9BxIdujQhU
         k1VRNRD5Iv4QYFOWnrnVQMdGdgLG9iytNw+zwJi5ZduX+hl8XApDuIiK2nisGgilILbF
         zGiA==
X-Forwarded-Encrypted: i=1; AL+hErGQt1QMoMuPvLtcotV3pRq29FLQbk8oPdeeJpayQw2BJk3FpGEThH1LQTSeu3+k0mgvmVuxegaxecQcy1A=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGpoXatjJ71c+MM0jAY4xqM+ppkP1OY3fnsvnpBG4fy1mlsCTH4
	CtZ8uOvgqHuYmLLXnP1sUVyU2k7ZXBiJPQQ3eJ8i17f0qMZpTfrid7Ns6nOAPXmc/LI=
X-Gm-Gg: AZFdTZcZPWvEV4jcgx79mNsp6a4VmsRCSQemw0X7LIWqMdpwZ0WWzC11feEJJE89U7Z
	vQ8SiJkCn6AQFNJzp36eEhq+Ck2aAYRGduRiMwkTdfmHFbzIaw7SVwJ2qJNBMZrrNYm/6e+r1Rh
	u6+N9vWKrBwBHm58uyO8tOL8QvyHWZfokmlENrt9CwD8C5qW5NHnE55FNzrnvPe4fitPrBezn76
	5kASt8a9VGA14MW+qtYFglqsb6RlrApiCIFm2GXTr5mBADnQjIriPqZfoe7gASUcpbtCMq8hR3M
	vo+ol2snFGvTAnFiXDZeSVgjwDTXeZYHQ4RzQhHYrD90igH74ZpMg8p/m6xMktnUqUcuoj4eogo
	52uHsO/iPo+TQYZq+5Y0UepJjO1mwUjjRG2/qfm9Wi7Aci2kVsBORUVeCZ4pUpG4If2pl/cnqZS
	n1zbc5ZrlZMA7PATymOvpCxgp/eznwPizlDNbdQK+NujIIdWOAQ9/h3h/uZXhIdOvMKJZLHkLKK
	YHzxkjzGXJTedyP/Ci6K3/2bKLBcXbMuYu9ZABW22bNcyV0S2YV5CtnAUtiR5ORN/Jj/CXU8niF
	2f4zfytprRAeAIw28GSRhd8Z2BAnu68vJtuoCDYIR41xUscfiwthL3u+UyaQf6/v2D1wvtCmTFb
	rRoJeqba+Eqqznd2ewj6cspW7IFNfcRp5IWzLI2tm9+twr5kXr5ewMsgS
X-Received: by 2002:a17:90b:4b8d:b0:3bb:72e8:60b3 with SMTP id 98e67ed59e1d1-3bb72e86410mr825884a91.36.1797755885026;
        Sun, 20 Dec 2026 00:38:05 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:04 -0800 (PST)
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
Subject: [PATCH net v3 03/11] net: ftgmac100: Free TX buffers in ring order and reset pointers on ring init
Date: Sun, 20 Dec 2026 08:37:54 +0000
Message-ID: <20261220083800.1-4-william@wkennington.com>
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

ftgmac100_free_buffers() iterates TX descriptors from index 0 to
tx_q_entries - 1. When a multi-fragment scatter-gather packet wraps
around the end of the ring, its LTS descriptor at a low index is
visited before its FTS descriptor at a high index: dev_kfree_skb()
frees the skb on LTS, and visiting FTS later dereferences the freed
skb in skb_headlen(skb) (use-after-free).

In addition, ftgmac100_reset_and_config_mac() zeroed rx_pointer,
tx_clean_pointer, and tx_pointer before ftgmac100_free_buffers() ran,
so tx_clean_pointer was already lost, and an early error return from
ftgmac100_reset_and_config_mac() skipped pointer zeroing altogether.

Walk TX descriptors in ring order starting from priv->tx_clean_pointer
in ftgmac100_free_buffers(), and zero the ring pointers at the end of
ftgmac100_free_buffers() and in ftgmac100_init_rings().

Fixes: 6db7470445f0 ("ftgmac100: Add support for fragmented tx")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 26 +++++++++++++++---------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index b1e850abab660..8994c06cd8d2e 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -199,11 +199,6 @@ static int ftgmac100_reset_and_config_mac(struct ftgmac100 *priv)
 		break;
 	}
 
-	/* (Re)initialize the queue pointers */
-	priv->rx_pointer = 0;
-	priv->tx_clean_pointer = 0;
-	priv->tx_pointer = 0;
-
 	/* The doc says reset twice with 10us interval */
 	if (ftgmac100_reset_mac(priv, maccr))
 		return -EIO;
@@ -935,16 +930,24 @@ static void ftgmac100_free_buffers(struct ftgmac100 *priv)
 		dev_kfree_skb_any(skb);
 	}
 
-	/* Free all TX buffers */
+	/* Free all TX buffers in ring order so multi-fragment SKBs are
+	 * unmapped from FTS before dev_kfree_skb() runs on LTS.
+	 */
 	for (i = 0; i < priv->tx_q_entries; i++) {
-		struct ftgmac100_txdes *txdes = &priv->txdes[i];
-		struct sk_buff *skb = priv->tx_skbs[i];
+		unsigned int pointer = (priv->tx_clean_pointer + i) &
+				       (priv->tx_q_entries - 1);
+		struct ftgmac100_txdes *txdes = &priv->txdes[pointer];
+		struct sk_buff *skb = priv->tx_skbs[pointer];
 
 		if (!skb)
 			continue;
-		ftgmac100_free_tx_packet(priv, i, skb, txdes,
+		ftgmac100_free_tx_packet(priv, pointer, skb, txdes,
 					 le32_to_cpu(txdes->txdes0));
 	}
+
+	priv->rx_pointer = 0;
+	priv->tx_clean_pointer = 0;
+	priv->tx_pointer = 0;
 }
 
 static void ftgmac100_free_rings(struct ftgmac100 *priv)
@@ -1033,7 +1036,10 @@ static void ftgmac100_init_rings(struct ftgmac100 *priv)
 	struct ftgmac100_txdes *txdes = NULL;
 	int i;
 
-	/* Update entries counts */
+	/* Reset queue pointers and update entry counts */
+	priv->rx_pointer = 0;
+	priv->tx_clean_pointer = 0;
+	priv->tx_pointer = 0;
 	priv->rx_q_entries = priv->new_rx_q_entries;
 	priv->tx_q_entries = priv->new_tx_q_entries;
 
-- 
2.98.0.rc2.307.g244b56dba8-goog


