Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F113606A31A
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 23:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=MydFp/+o
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsyrF6PGPz2yk6;
	Mon, 21 Dec 2026 10:53:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797755889;
	cv=none; b=jf3u/Mc55CPy7fCx0sIpRMJeC5JFs71IAMAg4Vsxvi7roMrnfntD7WHXVf6JRDbO84fofIYKd83CTmS3qfKqsVGsuoTT1AGkyKwkxnnKJ1Vm0ThWYALTbXEAvoEtshxKeL3xCUxqujcjpLDQ3Y/yAHy+8XE0upO3/NvjkGvxGtSgMGQwnccMBHI51ALFtO3rD0KX6JRcHKGbWWrFKz/r4hFBQgcFN7bQu5e/TYZ7caKGiSWETSYQlLKVjSZufDxN4bA4ogjwKlLlRnVdWI66Vk7WzVdPj8y8xSKgEQWutacj81eO+ulg5A+E5mYyYWyxenNn2Ter+gfhC+QF1h+yyw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797755889; c=relaxed/relaxed;
	bh=aKmBQyRrTCtqfxFe4eAKmUFgjuvlk6OctHJAsri3qDo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=b47z5Mk1ZuxFNijcNfIfNcWatKVV7XnBVNgopCQn2tc1hVtng2/MvuHDP7lutsdwwY0s9NgIAznfDcUUPdvDns0Byeue4cRAjDdFh3PuAXfaN8LR51wXNdjxZRO1ppZORVUJDTArbk884QfflnxyOm3/eZNpb02ljZbJ3Epv3+K5exmNMYr7u9YZZbzpVNdgVej8/Yz0hzl6xRnGTC3frWfKqCfs7bMQV1qL6/IHgeJlSizgJrtUGwAFKQHB5JiuNjNKRK+NIOUixQpP3sgKrWd67Ts1ffgjVynF8+wWE7CqNaL0t5BBacl7YJK7lfYujaj2Ea4SFJIsd0tx7+ttDQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=MydFp/+o; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62f; helo=mail-pl1-x62f.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=MydFp/+o;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::62f; helo=mail-pl1-x62f.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62f.google.com (mail-pl1-x62f.google.com [IPv6:2607:f8b0:4864:20::62f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsZXc6T9qz30WF
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 19:38:08 +1100 (AEDT)
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f5a104417eso3327135ad.0
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 00:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755887; x=1798360687; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aKmBQyRrTCtqfxFe4eAKmUFgjuvlk6OctHJAsri3qDo=;
        b=MydFp/+oIZLBZ7CnOOXIBGM1mlylTJRPMqkspaE0xCaQStqTEppasLHXV4r6FXWvVE
         zNcUUfYtpJ1DxvTCTzhoR9r0PWn34NWyXJno8uzs1TTi0IW0CCK6vyhqaW9KWAyhE5TR
         9eg4XBbY6oSIDkahu7bsLVfO4uAuBvkdbZw8K2yIOe9wbb0uw7iQjuYTKSThNmcQCONu
         0bgVUJA5vthRqcLjnrjbHhAMKWuYPhpi3DxMbec1ISEuDNKe6QQiUQYMCGu+Zcp+aGFH
         BEKu2q9C8E0N2ZknDWr1OKJzH+kcHb+Vo3a/wHgHNCOPypT248IJqfMgKy/1uhEm3UED
         mGdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755887; x=1798360687;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aKmBQyRrTCtqfxFe4eAKmUFgjuvlk6OctHJAsri3qDo=;
        b=uY2yOctMTwgK4JGFUpjuXg0cAczO2tvYOYhoY/6UQeEFIKJeyJ9VR6ytMLQFBY4m3s
         1Vd29epI8qBmFY/FIIm9JKSFHYYGwZJLL5z5WmNa0fQ6BYZMqmiHpedchM6sbjoe67YI
         2TnURFcPuLbpuU8jDdk0xJbWAC7sqRq/GlVbt24Z0ov00/kaGsq28Pd8mSVHQdSEvAd5
         msFHKL5nXf3/Ky2hc0jVk+IWLbR8NnpeOWxnvYeqgyoxfGZ7aZNBhRDco7kjln2Xx3YR
         JptdPFv04j5jUVthIWQLwiyyhZXjggxj3uc4JxPo6F6uwpupKuAicNPAaXuU/P6E1oFN
         fAMg==
X-Forwarded-Encrypted: i=1; AL+hErGZLUckwgbBpN0DbzrJOZ0CpjIowwzPlnJb7fLB6cu5vMC61jWV/1VW+ktWT9jwk4aEn/tLKJff5AiBvdo=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFlcaM0tgdNSKYzxFcdbubtm+KRQTHdQQ+mNJGMkixXYQUasm/w
	it/TqXhdV0jSTq3zqPfOb1jrdHaNHUgX4cN0s+d0zZyynJweErUk7dWSgP17+qWvvrQ=
X-Gm-Gg: AZFdTZcdcJYmY66Atn1fisjVBjXW4Bj0s+fSklIBNPvE7X6FU3jJt9RFh5/YPuIvwp2
	9rL8BH5e8UiZ099QNG5/0fB0NlbEeShUyMOw1eBATWt8xZSkzUHAtEhrzguCJVtiV69ibfytrun
	/Ynm0Z2hVLDKqByqRPyO5q+I01Usuxrirx/n0PfowWNTR4I7lYNa4VYrm1Wkcr+o8X3NFESazmu
	pjdxgN+7JgCHv3FFOcL3WDnvqEkS9Q2WRpT2w45z7PK/vyZXyWiMVNV0SjJ5tV/gEiMpbjbdR2A
	Opro2Y0tpE3vISsSc5aR9cu0e97KU6d24nQjZ3FUjBGZ9f4kRlFtL72iFLjmHyQ0YO0JVcrO2Gy
	Lezrm91bp2ZbYJjE6bhTcCLmmLMO7irUrk2qrGGAAOdEQ6dxTAhDBWVursQxMemB24lX4oxI6+W
	ac0ZU9e/AMaaEXwPEess1Akf3qMtC0shql46bnk/LGsRvkHt7Rsi5rup3mxkyFj4PcN4Yu6tzUK
	sw2DSe6ilVUMlOgD3v+s+cnBkYCEHH9DgaeLmSlMMHpy+tHu5BhmwsGxOt0ozzEGMOb397LJegb
	TElVHgcJN+dVzyJvdMINPM9uDGSiOV+BFHvmsC9JnO4ba5dM+2OTqNZni8hOTgvdwWR8waH7h0h
	d/bAQMlJGUj5tcvn398jzIzgakaqFJ8UzUpU=
X-Received: by 2002:a17:902:e80c:b0:2f7:1927:6d66 with SMTP id d9443c01a7336-2f719277960mr7116365ad.29.1797755886932;
        Sun, 20 Dec 2026 00:38:06 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:06 -0800 (PST)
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
Subject: [PATCH net v3 06/11] net: ftgmac100: Count TX stats once per multi-fragment packet
Date: Sun, 20 Dec 2026 08:37:57 +0000
Message-ID: <20261220083800.1-7-william@wkennington.com>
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


