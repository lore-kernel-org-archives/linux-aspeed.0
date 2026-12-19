Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586C7606A32F
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 00:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=dvC2M2/g
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMWd0jZdz3bY7;
	Sun, 20 Dec 2026 11:21:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::633"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797663711;
	cv=none; b=dfz+EKEJ3s1qlJmYfzhG9Br9lEm3XUqAYu4i2XzjwuKFhZYFFaAdGoIHbuj4Es6cNtiKyC1yVx8VZ2YVhqcdNoPTxZVjmTovsCIDJ77MA+oTa6h45JeQwaNhi8nRq6J4ZplgRQLi/35fE8WI7j7Kx8ebNMAgbAcSbDVip862AKylo6pJcYLdSWDaclgUOLi3nE6J2OP5DnOLlLXFFpzaj+buebCkMlXMTwc/WEoxvn+vBW4AOU4Fqz35JUykXZvBE5HWHhGrUrvMM3lp4xUF5Oor2PDgWfcu1bBMJlnnfBtAoTBFItZpp5Gw3EFsU3bmBh44iNu1zIlWkl3psBFVUw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797663711; c=relaxed/relaxed;
	bh=Ay2VwTO801L8YqHHXF8p2SbVi1TUgeVs6j4RsP1DgJI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=IPCy/ree8HvAYYunL4+hCUmfcim6mbUBbUYdCZ8dBFOmZrcfphraXaE4CdBE8iv4lSmDwG5Ge49vBRBTyPrZqrEJ5RNZxBiI7t6GAmyHo3jzOllVRsT/Le5NkPxPkBdf2zwRofEWdhLNbuCG/9V5Og+d74HIojdLfZruRJfMO/dp26AiT3hMmT5NuoWUfUZOJnrEtVZuKmiJI9VlKa053zSFf/R8xdwZjZNqSaTEY8rsK3lc8IC7aGUUgWlw6bneh/mAX4KLXH+ROO1l7JG06JAebd6AkXQBLE8nygxqfFRnHCb/c9vzaDORiiZ5yTrV+oGDVkiZrRVL1NJIXBPTyw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=dvC2M2/g; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=dvC2M2/g;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x633.google.com (mail-pl1-x633.google.com [IPv6:2607:f8b0:4864:20::633])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrwRz2TPbz3bqZ
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 18:01:51 +1100 (AEDT)
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f596345d15so483495ad.1
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 23:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663709; x=1798268509; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ay2VwTO801L8YqHHXF8p2SbVi1TUgeVs6j4RsP1DgJI=;
        b=dvC2M2/gHuqTv5HsAsaMmaKlk+F+V0HxI9RaKorzfRIQ72/P75F3D8jwsLAimRL9Sb
         a3SIjlWOsVkHTY8jv6bc75A5UFRDOdo8uyjPLYjw1rRmD1CSfCjt5nHL9NSQrx2TY4OS
         qnHajBE0wDaRykV81LqWKJGJ47XQxTkuKHpHy2MamDCh3lijxheuz4tVbwrmTU+BQXq2
         mHww6RaubSY5V5ntL2zF5eR0DKOgN3rio6QPd5kl3y8dwjXXPzELJnfE+iLO6Q7zK+5u
         RNg9UbM0fo/RLWbMqvDwZMEPyIO0kdOb9a1vr9NRG8Npe7zsZXF0tSHnO6FoL6vmZVRB
         H8Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663709; x=1798268509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ay2VwTO801L8YqHHXF8p2SbVi1TUgeVs6j4RsP1DgJI=;
        b=ssNo67EX8pbJvduur2Yg/Et5EJB+in9Kc2LkhzVkOtJFT+a6Qtvlx43Q8e0BzbBadd
         YP5S+xu/jM9vY6WzQG8Cexk+kTMIO86eKLMudtc2xzgYsBsMQ7Cl4QYUa8jNA8iplvAv
         ohxMKT/Hl8IulkwISYlEBpD3vp+s6o/fnnxN03iZdynM3y95hr33gopgdI6/98oYExX6
         9MoD46K8nV3CpeDmZS8cH6Ls0vVv6DIemDLBxqursg9wuD6zGg3pYeeG47LFl+/wntx9
         oX+ux1cg5OlBfRQwDrZaInQOPHT5nQJXWXFZKbXJ6UVEJuV4u7mMkvNT0tVXGMz4ZJ9C
         0cMg==
X-Forwarded-Encrypted: i=1; AL+hErGu5UkWQAroHF/bVHrhiW8tmbmEh3rB9PaLmnU9+bJpaNM+ne3T2X8gJ8PnyLuKvyy+jbyF+fT0v4y4MXE=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGK+gHMdrf71Z/0LQs7nVgJc6Qh5IRpiw9lWVxsskvodufF5KF8
	pnkpYsLI64aovh4J+EuXHKJbffKRcsJq3P0z5UDJ+uI+015tEo3wh62pMiJQxlCJrUI=
X-Gm-Gg: AZFdTZfydINz8LE+1yREiytH7bcXQJ1PPRNi3TtF/IUpu7k/ANuNtsyjdqSLLGA5Rqk
	X8lbVjh4lb1lPfevlih6sQkHWaHJak9Tr+63iDIlf6h1hasxK0S2abqpyX3yo9C3jPvbfAjZKwu
	Z/1YO15UGor3Usb9d6jo4MaEYoEIMmTG5+BtpOoJqQPh+G4j/zOgWd1T27ywK5aghb0ms4wvT+l
	yKK/to9mwvd9YwTLaWIL318aaNWnB9utC6rkj6i33IjKZOUE2P4XtSYTYe1jsRDs4Ey/vPJn7Bl
	twTH5cIyZOUFnouIeFEf0l+luAfRsFYy48703RZPVG+efhcEwIYpIMAbB9FOA0NQVwySvb7Wg4Z
	tHlKQYW5M3El1cNw3oe50WlUpJJTm+kxfxP6zIeoSXaTIUMsPlpA3XtPe/46pGVnIC4qePuy9lq
	0ZyyrmhQyoRalqYFf2n3xI9xY5LhREmhFC9gpAmW4HdZ7wTx8FvaZDimvR8zB4MNmt71xYj0z3J
	UI4AAD4Nl+TYYX61TyLv994jXYSi9vtpcCJSe8wYFEF01/039NwCO6Po8c7REMlKC4KCpoy57ol
	yBnAQw8oMqgjdiFrHhMFqcigRdDZxqvWhMV8DGrsOI47kZByD4Zk2lwlZIZkmCDWz5fLIeWXKtb
	Z+0/LNBZ5ZSqc8UKeVKNZbzoXD2+hoGWciaM=
X-Received: by 2002:a17:903:1a85:b0:2f0:4168:fb35 with SMTP id d9443c01a7336-2f58cca1e35mr8289645ad.11.1797663709085;
        Fri, 18 Dec 2026 23:01:49 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:48 -0800 (PST)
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
Subject: [PATCH net v2 01/13] net: ftgmac100: Program AST2600 TM register in ftgmac100_init_hw()
Date: Sat, 19 Dec 2026 07:01:35 +0000
Message-ID: <20261219070147.2228631-2-william@wkennington.com>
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

ftgmac100_probe() writes FTGMAC100_TM_DEFAULT to FTGMAC100_OFFSET_TM
(MAC58) on AST2600 to configure hardware arbitration per the AST2600
datasheet (recommended value 0x18000000). When
ftgmac100_reset_and_config_mac() pulses the SCU reset line on Aspeed
RMII interfaces, the entire MAC IP block resets and FTGMAC100_OFFSET_TM
reverts to 0.

Move the FTGMAC100_TM_DEFAULT write from ftgmac100_probe() into
ftgmac100_init_hw() alongside the other MAC configuration registers so
it is programmed once on open and reliably restored after every SCU or
MAC reset.

Fixes: af350ee72e9d ("net: ftgmac100: Add optional reset control for RMII mode on Aspeed SoCs")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 6d2fe5c2f3903..3bda9eac81530 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -349,6 +349,11 @@ static void ftgmac100_init_hw(struct ftgmac100 *priv)
 	reg |= (tfifo_sz << 27);
 	reg |= (rfifo_sz << 24);
 	iowrite32(reg, priv->base + FTGMAC100_OFFSET_TPAFCR);
+
+	/* Disable ast2600 problematic HW arbitration */
+	if (priv->mac_id == FTGMAC100_AST2600)
+		iowrite32(FTGMAC100_TM_DEFAULT,
+			  priv->base + FTGMAC100_OFFSET_TM);
 }
 
 static void ftgmac100_start_hw(struct ftgmac100 *priv)
@@ -2052,11 +2057,6 @@ static int ftgmac100_probe(struct platform_device *pdev)
 			goto err;
 	}
 
-	/* Disable ast2600 problematic HW arbitration */
-	if (priv->mac_id == FTGMAC100_AST2600)
-		iowrite32(FTGMAC100_TM_DEFAULT,
-			  priv->base + FTGMAC100_OFFSET_TM);
-
 	/* Default ring sizes */
 	priv->rx_q_entries = priv->new_rx_q_entries = DEF_RX_QUEUE_ENTRIES;
 	priv->tx_q_entries = priv->new_tx_q_entries = DEF_TX_QUEUE_ENTRIES;
-- 
2.98.0.rc2.307.g244b56dba8-goog


