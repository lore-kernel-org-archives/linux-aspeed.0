Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF08606A32F
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 00:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=wwQ2MImG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMWm50XBz3bX3;
	Sun, 20 Dec 2026 11:21:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::633"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797663714;
	cv=none; b=dJsfKfQDGDofY0YZAAtVaSR+LH4+fe+I1tAEckIO65uwH8PCsD8y3lY4TWiWR/BxBLYm59eixhMAieQ/u1TLfdryPm4FwI7hOKSy7EsZLoR6FtlmPA1ZRe/VT6zWMST7wlRAbrJpn4Swve2mcjlPxh+vwwjPFDQQ8oG9Rmicpz3uyUimztX0243acZsa4+henjyqYcz2GR6KHHbuMNALeguorcS0bE0jhykAQ1pbtAe6OqoqSSiBiW2Nh+AvIcXVXshhYT32A2L7C3i2mMfhXHm6NHIsnlhJN3GBGrw5LT+DH6LUJETxfdUeRLAO631wWUsznwNIyOH5dnS7y9Vj8g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797663714; c=relaxed/relaxed;
	bh=ZWQtgr5GzCmWaMhOPvKN995D+3LgBJQVApVa1YlIAWk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Gp1bGPsq552h7Mk8nJxtPPQqVd1RCUbjnw05g+SSY6gagZWQxXwuq7NW1B6Ar3lTXLb2EaEeKrpXF5xRCtQEfPOXHvhot/E4SQUXZrAGyTChgQbCSjfAfWe2nJ7YMTP0Vzp8jyV0vZOa6JEjxpU0iLDn4HnistKA19arUndjrGtEoxFbDxmNx8Hg2SQjNyomkDkTQf6B6iXn2JR9jVmxYLXuozYM3VOx/GmWRFNWnnfcrclZTh6UI28NxJ1mj0uluRGuSKuqM9JFDXM9CMao8cHYNoeainYMHk+yaERwyNCn3RF1VNhQtPNQEJtbbWnIg+ufYHkQBye9WlyToFR6ZQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=wwQ2MImG; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=wwQ2MImG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x633.google.com (mail-pl1-x633.google.com [IPv6:2607:f8b0:4864:20::633])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrwS13kBzz3c86
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 18:01:53 +1100 (AEDT)
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f045b921caso15233575ad.3
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 23:01:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663711; x=1798268511; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZWQtgr5GzCmWaMhOPvKN995D+3LgBJQVApVa1YlIAWk=;
        b=wwQ2MImGmr7XnhAg3qjt9PWzb7SQiJg5HqRctyRe3F+lRw1aFOVlWOu+M8zzB/2/Do
         gum5hGId+ZiBoTR46VU2Yx2rb/Ac0SEybU0U6NYL9+qWMTnK2TWje/gPEH5mXmi3aQLf
         XQF6gARlk7FQHIQrE93Uzz5W1/MZAsHwq9yF4LR4wPhS/ojpGhqKbljGd0a7jSEbPfDR
         vZKFVduFlyDDuoJqf9s+z5I8PA7eA+Z9Vm5bCDSUZp7X4RgGA+v9ZBzbdSAZrYKXqOK6
         ktYrDY9DbJX7C41X0jKU6Fd8j85ruWwlfAU7dgO2XgWETLLmULCZO6LhIz4yJE/uQNU8
         92FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663711; x=1798268511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZWQtgr5GzCmWaMhOPvKN995D+3LgBJQVApVa1YlIAWk=;
        b=wtmrEVWHduXN8FeNQHFHMZM/wEiX0HFdEwEBCI3s0elGkwhRg19UDC0RvpuF6/NUzy
         6ZCGfOaiUFyFFIdRcbQvynUrdw28mPEfzubylwd1bQmMEJfFLPB3ceZmV2TKXBz34izI
         amw70Y0MabtuTo1PCQgiDxUss0ZjcPGqkj6ZwiHfZ0x0EFigck32QeWRKT9LEjFW2MPf
         pqyCHQwdtbcyth5R0MEUQZGGAGKEH5lmXRqVETIOH2XsGEjj8yqRdKc6jYaQxJniMVxQ
         iteD84v5bYU3Y39xHPPaSTiHPSgZNDRQwxgdvRy2o70dSHYoVEPSeovRiO/23mZEOkOE
         GvVg==
X-Forwarded-Encrypted: i=1; AL+hErHqL8HwehOEv//r3ebQG8ENdnHguTzl8o5KLMP5NNtV4it0yH2tlNBcmFrrDIxoG0tJtpTwhlSAmurx5cQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEDBrJvc16NCWLyxEhGfl37oIx6Lq0UUOkl70BAuQCRE4lHeH4e
	CYgl9vGladj+erHLkBJtRG1dY7yGK4dvci6BFhtXc5Z3U3NZFitDNJrQDzGoZyFUab8=
X-Gm-Gg: AZFdTZdlk4GXAep+Rxw2gHNDsWeud1tQuwRz0Lmz3+LhYRBKno3QGWe0TkPHFF91/on
	ehgvqCiVIhYwroW3lduWnT/WkyTQVA5aFzEwoDxr5EIERJOYE1vHFIm19DcPOcVxywJaQt8hJeA
	BqCcjLamqeHI29GUSTU+ao6M0gCiadzz+QP+5kCNyqwZjZwDXxlAw6VrRyZgi0ddCEWAQ/w+Deo
	+DFaR5Rz8zDXFrWFYCmuSaRbiGQpqmqniGyIQLlhxnmtLbbqhAWzPVVKsL9e7eDWtWKFqJBkn6p
	nKL2ClIbxZ00xO2M5gLqCOVGESvZSSod/j37b6zM8OvW+NxZppY91DGLr9gXFJMYp6FqnpZKFoB
	L9goudeOFoRRqsg6NTI6MxCff3JpI9tIhIJgG9CYrc62ZZF/kZQO+bAHrJE9vWanigdPX+F4sXO
	75+HiXzZTIcYsQd+8mrSx2/FLnlVNAe4xRh9Aikffv6u5EDSIHL1PiSvYXVbK91F3lUfD4yvE9O
	UjT1rLZ6wM5zGl2VD686x+0GC3gZ4Mk2K0irI6X42HZNAaqbsfvPCfEJfITRsdzjSHhm3wZ+uiE
	sRfkzLi7FPS0j/DM1HY0RGexYPpg+I1bZk33gSMFVsRD5FwxcidrTMocR/2mKbPEcMpslLD2RTz
	qtqSyZVUWqlX1qwz8Nvpi96q5GgAf94hKa2o=
X-Received: by 2002:a17:902:e5ca:b0:2f4:984d:5746 with SMTP id d9443c01a7336-2f58cb301f5mr7782475ad.8.1797663711554;
        Fri, 18 Dec 2026 23:01:51 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:51 -0800 (PST)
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
Subject: [PATCH net v2 03/13] net: ftgmac100: Free TX buffers in ring order and reset pointers on ring init
Date: Sat, 19 Dec 2026 07:01:37 +0000
Message-ID: <20261219070147.2228631-4-william@wkennington.com>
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


