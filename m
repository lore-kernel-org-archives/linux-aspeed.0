Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33428606C30B
	for <linux-aspeed@archiver.kernel.org>; Fri, 18 Dec 2026 08:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=tFFovhAJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrM3N223Hz3bZm;
	Fri, 18 Dec 2026 19:57:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::531"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797584224;
	cv=none; b=PL/Kqnguq6qDf4xwW/OZOSRazY6nyksLdFLQGZftFqsGaQPI/pgU7qEEHdO5qL9XnEDUn+a59rs28rke4KXFHhBkhlRvG/XZYWr8CeI8cfYhNBDHN3chG2sQl+LyvLyICUjTZ6CZfDijySpd+xZKOd59mjy+kDFbMuh64e74i1WlK7EZFlgWzDTMEl6UDgN8tkUxCTVtt5ppyaEFA76N+kMtM3cf1hL2LgUENcdLLqEPCKsX8sRjMYSn8rE3enWRgqPzZYUkPsfxsFyyXStKbbFbOOJLH5KwdcTpnZTw/cW+gdEA1ZeHYU15QsV1WIwegQmSWhOu3L/andRjPhL+Iw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797584224; c=relaxed/relaxed;
	bh=NnjIq9urJND3s63p3jMbC61TMNlZNfbIFTCun+NNQcc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=WJO5cyUvW516CpO4v9WH8zv6UEfxHE3k7bYFRdOYK/f02pIa7T9tlnXA14Dc1CdW2p3ORPDVnQc1JavcR8cJd5nz+iqKHs31Ma3qJXksyYE3F4GcRTioH7BldbGJzhFIkOYR2kygMUaDV3yuLhLBQkjycEN0w6Ovuy6yxwRCgbJvR5BGorkA+DanvHJqP4+UwX5ScylTw/qIBdJpAYL3nfT5W/5FLNi5gKapwr47qWXayqlxFQkq7/rAFrwaqNH02buouVBFzM8qjdow/W8nGKAaD2F1e913mjVuH2Q2cVaW1HAW4elE6G2KO4BrNDwMMuQloLOXRhSivLHFyXzrXQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=tFFovhAJ; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::531; helo=mail-pg1-x531.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=tFFovhAJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::531; helo=mail-pg1-x531.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x531.google.com (mail-pg1-x531.google.com [IPv6:2607:f8b0:4864:20::531])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrM3L67vkz3bZs
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 19:57:02 +1100 (AEDT)
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso896612a12.2
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 00:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584220; x=1798189020; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NnjIq9urJND3s63p3jMbC61TMNlZNfbIFTCun+NNQcc=;
        b=tFFovhAJvUErYV5qSe8W8tgtZEmjoJP8FWf3y+1fA2NecffDiz0u6eJOAk6r2T67FQ
         +TuPEd4kqNUroTIbWNjPWyaKe1i9Gd+j3qhLpCIN55b+wHw2PkAawdep48hU1c6InYqO
         jdxD4Et/9Nf1RGS8Fw7dckleUSPu1ovHJ2hVGHVOCm9RJV/Ia112hiInnFC8q4xHKKyb
         mMThy6kNjxJFl8EXbe8Rb/KBPOaEkvAJjDnLsLOt1QnKZjwQtxZjVVy6hahKSJMsFrqt
         OGwsdmoRI0h4XttvUHV7a8sevIqCtrLYQd5ohYi/ccc/glngQF3Zlictf51bn+2zcsSp
         LgSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584220; x=1798189020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NnjIq9urJND3s63p3jMbC61TMNlZNfbIFTCun+NNQcc=;
        b=kNU/tihpEmvVkeTterK9CqjBYfIIWtiScPGCbew3tPA7Gz3JGjU6kurQGY2o2kntGY
         Hsc0uaZAeYn3H1DjPy+Y3T7KgkdrFx0KpuVqqQSarmfyiLHwnsb7Gbzg7dn7w1DYuhBN
         KIwsblS77kWwb8LGaMvjzEf5cF3egVyY1dyOopIpvP9gIrQiy3V+tF7YyQoK0vHbHs0m
         F2mxoblCgavPMrxKyfy+k8DxfNGWOseeQApsdiUPrKy2PjGyaLhVuQIFJg4Bp2Nr0iNh
         q9czAnPHxBL4MGdvlYYNvrd/qWW8h9IZUVNPVlGZbO4JHu//W5xXJqaHKqhJB7+VbJSa
         cd/w==
X-Forwarded-Encrypted: i=1; AL+hErGiycL+tZ3UBRPXsAaGGBkK3FW7G4Jc1pHKTOPZpwv/bE6VUadZbByPq+Ri5Pc3HvU4tFpOidoi+O1Pb2Q=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGxw51JU2WP/w6KR66/LE6rD3WXt1xEOsFTMom2rVO2aLcbDekO
	SjZUFQSpPpo3t1DAllvuxOCiBT0eXHZnjQyHNBFUApNxhmCVkBpdiqZT5QNceDPlnuM=
X-Gm-Gg: AZFdTZdNyhcylDqTsXS88vjWLaH/hNl6jKhbk6Nl/ai5vMAZlrj6vdYKe7qhE4ziXs1
	6OlzoFOYA5CtHSMWroQm8fBGWE8gytnyOYRr9ogrn9XhtbJ9mbIOgfvJ207cjVuF8ThK77pfz8B
	uB7yfh0A7rinpCoL3UZKAYHm4AAehcoz+ZEl5/+7xEMbVQSjWtNl7EnbwyFR4t8A0EYZoGphgsT
	1OjRoVFlXjEE9Bp8uOV5wovDnt/2TPRUC2Yep3+eeDyC0JNXTkKvT9dCHACIEBUkU1OA4rr8pc2
	DkIeP3U9ZEm2vJmhHxRAkyq9TbJoNbhAabFOeW49Ft563EfHD+qVaVC8DAEVaNZeMkadbDk3r5F
	tYy4blFZbEtVTUcwyxGtbsti53itjN6Nw2imAMRJBn/JXYr0AqLwajj21w8YBKqivuT2xUMrN9V
	dZZ3JyYcjeM7Vreyra4uiFLIArHMdkGmDhrhH9H0lK7j5TEor8AnVDJroVFu1vUOJMm6qnJe1gi
	aSH3LgmyTYky/D0ld62iUHG0T+Cj/c1SL5zQ2bDVrhaioGIrXnwmyDxNdsCl8IJ8ur0Q8yKoxcy
	cDCQYb8q3qy91JLPAvUEZTd08M/VlhIB+pQ2jqftQCnnehKVrux82eJxP/8I3KXqLXNKCEwNVMB
	gS0Sd3YYasNGWLH1I276QxeHR56NmHZ3bXIw=
X-Received: by 2002:a05:6a21:6116:b0:3f8:d7eb:1ac5 with SMTP id adf61e73a8af0-429ea5937a5mr4908627637.55.1797584220542;
        Fri, 18 Dec 2026 00:57:00 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:00 -0800 (PST)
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
Subject: [PATCH net 03/13] net: ftgmac100: Free TX buffers in ring order and reset pointers on ring init
Date: Fri, 18 Dec 2026 08:56:46 +0000
Message-ID: <20261218085656.3904602-4-william@wkennington.com>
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
2.98.0.rc1.299.g237ac43ce3-goog


