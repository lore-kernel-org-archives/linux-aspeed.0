Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5ED6606A32F
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 00:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=NYM/8j6o
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMl36m1nz30YZ;
	Sun, 20 Dec 2026 11:31:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797663717;
	cv=none; b=OCGLnOHCxPi85C1jih+LZ5xNDvjDXaoiFa/x790OKjm/X7orenfBHcY+ti6b1cWmst3pFWt63tEWXxFN568yjeILVT91ry2qb9l3kbHegdfNKc+oSBnXeF3nqP9hgHFkk9hmhjV16it/Oz0jaK0cAwKi0vuEbyvMi/ljjDVu9BbF/qO4DIzFaUcVgYRQI6uXtHXjcGVnKB5h7EnTmuiXZztkkJ1Q7j1zOG7axxw7eVWc3+qyyfFXCf/PQlDy7ZgWQraIyCn9RWiBKW8myMJ3neoINbGhRzvSWNwlYDt8iPU+oefAAntbjdGm01yjtqRs6SgwZZ3CWm+BijN6rkPU6A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797663717; c=relaxed/relaxed;
	bh=aKmBQyRrTCtqfxFe4eAKmUFgjuvlk6OctHJAsri3qDo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=cL/rWBomK/d3zkt/FvKcwiJt0svZjFLsYRit35ZF0pFXFLXrTS9AE19oh4AcWly1EmhbCLu+fD0c5uUXVTgD7mvcm+oBOaCdvD9C8awSsLp3fHLVCQpOCsXkJ0oMoc/049FKNLEEWODbCO2iJy0TadbQW22+ms1di9tAWxZHv+xGxSHdZD3Wo1bX/Be7Xbc67bZ7ABqeGGr5Iu6E+oSgyn7bX+kRb4nwTDVHRtjJoE4iXhGENp6p6jibHGI8esxcQJDEd0Tp8V5HSSWSltiESa5hmAN/ZoJS9zAtdZwyKZnzeNFTEqlhseAAAJHar1qA2DEEv1Ye1yiHrl626HmRbg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=NYM/8j6o; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=NYM/8j6o;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62e.google.com (mail-pl1-x62e.google.com [IPv6:2607:f8b0:4864:20::62e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrwS50jq1z2yRM
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 18:01:56 +1100 (AEDT)
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f52b18e6d0so13157335ad.0
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 23:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663715; x=1798268515; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aKmBQyRrTCtqfxFe4eAKmUFgjuvlk6OctHJAsri3qDo=;
        b=NYM/8j6o2tSgU3u1tPMAIuBh+aZGGQx1U7dSKUdfjDiIf9VDd4kp8tIQSn6ku3tAmW
         ul60NKpitLXsej0gsOVk+XTyC8FD2lOWfJ4dIB3/IVhTCHb7I+KO/P9rYD7uRpv3Y2IK
         Lxr5g9W/zgQVLK9BoJopo2ryFZ1LW5G0XUAOnRwnw7mjgNtiOkRIoc3oIpNyEMFUqra9
         xjfYmNOjE7dryeKU8oQPXAgxJCPvIyRHmdHtc9to/vCdr1evQC/FGcpiUmV8Y8CyZfEK
         kjgSJ5gKNwPW+LS4yf1TRDNHwnL4G4jFD9QY/zXTsvL1w69w4QXrHvU7D2LOopCN00dy
         nKDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663715; x=1798268515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aKmBQyRrTCtqfxFe4eAKmUFgjuvlk6OctHJAsri3qDo=;
        b=D9gdDkfFjnOvMD5qVHwKm5UsgI8faVjlUNgpyzpad76nEGpLq+fiBk1nP2xZIicDRb
         CxKsmKxz2DSIHsCxkaohOVWwQ3xSduubR943pEC+VZ4ekv18kpFZ60w0Yoe6ic9EGgHd
         WT5PP5KzYefnbPQisO/aZYVGwx96NuB+cVnb2yAphadlWhZAEVKnZL3fAkfbI46ASdHP
         gceNmQiz0r+YSp1Ykm4EVb8Wbl49WQznlfwjZlVPZst7Au42FOochYcqSNHuY4v0UMg4
         YxEOu4qt15mHlL6kZeZZWAAAaRvcH6QKul9Kr3BvQvrnhbNkyv8ytTJlQ8VdCKlCpxEV
         jkqg==
X-Forwarded-Encrypted: i=1; AL+hErEQc1pCft3Ny2Pt13ongJ3pkRc1cU25ChRtRtWy0VQpxyGk+CDnzVLwl/AWHwhC32ReL/EkUmdbazImaUQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uF2IVjCwvPODECA/SSmB95o+cu9FD5HW217VJvk9QalLRwevrpv
	RCn4rmKzx6BZcN/uiYb2MTbYl5x0jJiSYOLkYXEr/Hl+GmusPYljAGVMcIAROSf+TuE=
X-Gm-Gg: AZFdTZfPaozWb5X9l+QkfPm6nEvm6Mtj5KqL/63idg2/BqGvC8cTnBNdechogdkr88N
	AFej4O2EZ1t65koFuazdbya4UnihkMqK0Mdms7Q7/EsrIQTWUCccEmT9H5yGQsRsC4I7qfcEDuI
	Flw9aYBxCIWcnPNZlVrPA7Ah8bSCFC/Ernpj/QhMBs13lL6NHyBEhheZJGpmNX/Cc/i7DAYdGF1
	Am/TzchQjtSqlNDNukVrHV5QzV94xc0TR1cP54JQibJ+lOgoMt4jCma4Dq0jHOghggijp0qYEjv
	67OrtNqDufU7mdHQXgars1oe2wR6PnK/DtK1Vh+fzhTAoWTCh6ngGSvswNDjihIF7pO7uE7uI5M
	IHmM1Q/i1Y+htQlZt090AUKCOaMYBQLd26cfFLFsSZQGZNfOWSSRDJAGXeBE9Qj1XllLRX+SQ6n
	vk+AJ414SRxkl9LViDYPcWG9cHBC0q3JW96PfnVPvfe0Vbtx+N2d0erVx2k2f3w6YrrgnzdqHGF
	rU35mD+r3bmYLHZH1ObWl2YKVOvHrLTXY9GWOx3zEm1AVhAKqGKf3nLkijbpgFyjiOdWsPJZMAv
	eNzrG0W8rz+sYzw3XZ4FxYt+JLEK4K7j/LSI8zYoPCm06rxRAOqM7d1OCYuGe+toEDkXX3oy3M/
	k6GX4yOZTeHlQ+dLpRtlzDssGxw8dbBU+QRzk
X-Received: by 2002:a17:902:ec8d:b0:2f5:3a4b:e051 with SMTP id d9443c01a7336-2f58cca1a85mr8493155ad.11.1797663714938;
        Fri, 18 Dec 2026 23:01:54 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:54 -0800 (PST)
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
Subject: [PATCH net v2 06/13] net: ftgmac100: Count TX stats once per multi-fragment packet
Date: Sat, 19 Dec 2026 07:01:40 +0000
Message-ID: <20261219070147.2228631-7-william@wkennington.com>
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
2.98.0.rc2.307.g244b56dba8-goog


