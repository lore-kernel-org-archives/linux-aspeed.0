Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3566F606A68E
	for <linux-aspeed@archiver.kernel.org>; Fri, 18 Dec 2026 08:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=PcbNvqnv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrM3Q1JNPz3brH;
	Fri, 18 Dec 2026 19:57:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::52e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797584226;
	cv=none; b=ceCcWtN43wx7ErF+wgQxAY0V3afmonSPZg/B7Bw+wGS+KaM6XFSkj4hwtUp8hSjreV9teuLEX1CCtujtKnzuP5LaoydUul1Cvy6NmGw70JO9AW3VOI7lTCbmHg4yI24P/vyBJdpW28wwfL/L48Ry0tT3KwBcqHAaiE/fJ5n7Yy4w/UaMfRiFwwpFOTIL5C6HOsAfro30zh2VpiEDdIeq2AJj6Z7Pjj1HNhAk7vZwsukl1rurKnL/gwKEupQF7kXpxkDxs2QMhwV8N14Uhtcj3JnQYn1necxzNXB+vAnWoTsDRg4zqFhJvQykX92DTT6dqwZozlf2ht03xa5FjrHHGA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797584226; c=relaxed/relaxed;
	bh=W2mH0ToOGLdaJ9w/2C3brqZqb5emKO/UzB3AFk5qjTo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ei9JAxFJw5w3VICaCskQbe20ckZHzl9lSeKWNolc0V9QmKCyUe2UGugw3VVq6QnCAZV7p5qV2G76hSTGjpJcnsg9DXQTt/HI9IG0cgFZT/YL8m0DwalPS235WihhzvLe05wp3CcVP14mCr4oWi4IRxJDBdi5uZjNWaizqf1ySP3p2w1+36uBDTLIXbQtk9YIuh9anxGgjCfmmG/LWQ6uaNf1MGfB4Y7lg/BzAmFHm0zkoyC/O85MaOPeZvObilOyuzZVlZysaDu4XKFPSyROCjMPmy9GOX14l3+A5gTBl1Y93LSNjJsCkpVE70VTtx7tkD+c4IvJRH6tQwzenZKtwg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=PcbNvqnv; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::52e; helo=mail-pg1-x52e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=PcbNvqnv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::52e; helo=mail-pg1-x52e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x52e.google.com (mail-pg1-x52e.google.com [IPv6:2607:f8b0:4864:20::52e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrM3N3h9Kz3bcy
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 19:57:04 +1100 (AEDT)
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so1027391a12.1
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 00:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584222; x=1798189022; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2mH0ToOGLdaJ9w/2C3brqZqb5emKO/UzB3AFk5qjTo=;
        b=PcbNvqnv5DPgQATC1hScW23jAMPWGmseycujpFSReJvNlXLFqzXd2Cxqi/55vW4EyP
         +udmwOkS57+c1xTFzlAtHRYIg/8WkSYsomml3IHwYJ1rn0wQMWh2iWI4sw/z+ULNLYum
         TCrGSsOrR8Wg6G1BD/3taTvUnFKWxJq5aYk3wWJR8AYKUIO7lHBIRbKgj5Pv9YpSPevN
         7Z0wNx6Zo1ep/P+Vu3V0LASvBaQ7qYl/hFMTPkNUn2W5o1cFbJhPfxyk/K9sbHYsyj9L
         QqUCUluNlnRIMPRAsqFLkVA29hx/I1uGwCmNl1rYvyV0xjgA0jfo85V4TghGF4+pUwAn
         aEtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584222; x=1798189022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W2mH0ToOGLdaJ9w/2C3brqZqb5emKO/UzB3AFk5qjTo=;
        b=GuiX1qBh2yP0t8rKbUzY6FieRhOU4eRZ1InnBqZE+66T6PBzVJxYnkYAuuzLonVERH
         xKwtNszXCQ/COkss2AWP74nyewq8A6i1HH92WU9wq141pAW2u7uCVUcYY+2OqPWlpVVS
         C24QiR8sVqTpOyXBQovD22cUULeRu3Llb7cdWjySXPKFYIB9fXAd5Ou5CkU1zM20Dtug
         dehAEzbCOOqjUand4i/DrUyGWM7BFanzwIom1HiLsNHQs4Iwqk6BlXWTFA75Rp2YbINv
         vg6kjSDYJaWNbIU7gUKvk67+FHOMERav99LOixmzDgTuB0U8IlM5cbdBWzQuRbtK4b1d
         UvuA==
X-Forwarded-Encrypted: i=1; AL+hErH7G8t1hCe9r0o8D+9VVu5tt4opksPlErSQtgycUWR+txjkTDZnqaQnuAjStIKgAqbTei/C/QU2s8xue3M=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEQ2qgeIi0e1sYSwpaDuCyfTomT+Q2JI4rS5NqDg3A+yUrcrnF1
	oB3fQJ66NLqzKl1gCjm8okf34R9MHb0zTkBVvs30Ks8CHhImovPmeATTBkQR9+vBpV8=
X-Gm-Gg: AZFdTZdflgorR3DFv/HpldjkL0SmO+aoT9ValFFmm3aiUkWzVcjXZ0mJ4KJ9QDSCB5h
	Z4XKnZcNmmmApNGLQ3n6WW8HGg6dL/DFvB0yi604wpCIbxDnLtdQ00JjcyATOpBwcJ2kvMAkIER
	4/PF+Nf1iCczZGqyqa5WgTbmhqv3pAOydEp0B/4P4UKCcTnj1qVI3d+bvAJHdQwpqNNv+r7MWih
	9O658XjjCD1fA2Zbv+u8hUezH+eNcWzgj4mnQaQhXlWBg0jFr4JEEuymp8qDXBDykHJf/ctRyqE
	p3spqH0hjP1+dZ97fgY1eN35QqlKRWZgr8Cdl6NY3uDahrzGIxw1l2Y1XxOhyF095PgYK0vqKuk
	FGU5IVoGzrboHugtkSKP/liV7GRGK0NkAxQTRRrwc1t4YESYZtUMdsgedXZEtGdwafAwJCLpQRB
	Ge0xoe0Xg+axnrXxaaO48s+1u2qRKWpoNWrMN5uAG1OID4hmkczAKTB7/hZ+qkpZLoIXBDb7md/
	NFds5ZWuyl/EIxJoU3m+keSsplRo/GxuP5tXqQjaJ4V+p+hrzk132wAcYJtbEL8EV80mmEdvifG
	DzKH8uDeBqiHO/nQlXqhi4pe11Y8xpqctEUHpUfrDbbHn41Cn/wWvAxJhX6rL5EbGvOoQjFBHGC
	9WdiieBYUzHf2oh64H9s/aiX5v/6/6rVUUBE=
X-Received: by 2002:a05:6a20:10e2:b0:423:693e:eeae with SMTP id adf61e73a8af0-42b459dd14amr1651434637.40.1797584222234;
        Fri, 18 Dec 2026 00:57:02 -0800 (PST)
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
Subject: [PATCH net 06/13] net: ftgmac100: Count TX stats once per multi-fragment packet
Date: Fri, 18 Dec 2026 08:56:49 +0000
Message-ID: <20261218085656.3904602-7-william@wkennington.com>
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

ftgmac100_tx_complete_packet() incremented netdev->stats.tx_packets
and added the full skb->len to tx_bytes for every TX descriptor
completed, overcounting packets and bytes by (1 + nr_frags) on
scatter-gather transmissions.

Only update tx_packets and tx_bytes when completing the last segment
(FTGMAC100_TXDES0_LTS).

Fixes: 6db7470445f0 ("ftgmac100: Add support for fragmented tx")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 4619678dac1d5..dde3ebe055627 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -694,8 +694,10 @@ static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv)
 		return false;
 
 	skb = priv->tx_skbs[pointer];
-	netdev->stats.tx_packets++;
-	netdev->stats.tx_bytes += skb->len;
+	if (ctl_stat & FTGMAC100_TXDES0_LTS) {
+		netdev->stats.tx_packets++;
+		netdev->stats.tx_bytes += skb->len;
+	}
 	ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat);
 	txdes->txdes0 = cpu_to_le32(ctl_stat & priv->txdes0_edotr_mask);
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog


