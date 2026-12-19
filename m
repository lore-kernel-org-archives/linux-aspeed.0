Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997D7606A332
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 00:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=s4q46JLr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMWd4Mdzz3bWX;
	Sun, 20 Dec 2026 11:21:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::629"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797663715;
	cv=none; b=jozrsElUu6OtDfw5+IwQrjnT4OdY92w6jJZlzLYPvB+BY88/guyJXe+AXaUbgfHK0FSYFzxmVLdVRRQC1Ok9R1p/t4eIx3sMv01wkN36hNS8FM9FMHwCq91XMGSLU4iqYgHa65iI7aRxSPUzFzVfHuL+30ujtXpvNDuUHkcmvmGaYQh5iQTDRMkwtc/nt7VGmbIYvYWLtTeEWaS13nzKTDq1YJp+xK9GxiFYdq/PwGhWl6Bvm1ZJTF98HHTrhjlodGM60Y8nnebb7Ol/bPoVLmKUCnbSmyU8PbAAqDOC5m1rZOtbCE7EMFJZlT5MwCqNaEI0zW964FTLTdDPxg7p8w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797663715; c=relaxed/relaxed;
	bh=cvjQ/KpNtZACrY93Ni53L6wvi7XFF2WlmXBSyvduRfQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Q6B8pSnbfdBpAJmbm1mWJD8BlzAwUkv8xf19um+3go6/P3MsjsT3iZx4h43bY567C3CxSuQJxzrsA+uJUDO5M4fEevwnyAYBOUAGdXW5+ut/c8W4NIgSPYH+JD/LowAK1FimI8wTQJir76XyRkoBCqDx74uMEFCLRsBBEHoaL0qKDcan3v6XSY0V7cztsEXFRZqG/nR2P5V02ibXZsyisIsZRKOdI6E2RzM/sO71ZeaiTkZ25823e9KdaVY1R8UBxnREQJgWm3bAhqA+RTC0G1eLnFoZNCR9Fq6R7fYE+8hZSbOBLJdJpO0+T86UEI6Aw2uOIjvLJuSFtfp/lGlE0Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=s4q46JLr; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=s4q46JLr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x629.google.com (mail-pl1-x629.google.com [IPv6:2607:f8b0:4864:20::629])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrwS25QCSz2yRM
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 18:01:54 +1100 (AEDT)
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f59c999af7so170525ad.2
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 23:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663713; x=1798268513; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvjQ/KpNtZACrY93Ni53L6wvi7XFF2WlmXBSyvduRfQ=;
        b=s4q46JLr1Bd6VjM1UFr39/vRrIVZH3G3t5+IafUmvwkzAt+GzStEH32KEoU0+8vwpx
         FBX/dK0cUoOuTI0EPFhRiv4HYzfRAwymLTWUQEENxhnhD6mbCyBc2XvXvk+SoAzDURXx
         XQyNsKsbZHyzFhMxZY01PiTDqPiT0lzFcxOAY3xDo/k7qoH0ZyA3nrwiBSs47FVSs4pH
         G9+shQaDpEyt5RShvSxrfgBHawZECqKLwfLXjKh0AGCn99RUVPeGF02iuDEMwIPyJkZd
         LGVUb9y29aIzezLluJUO2BeRJmt97wTInS6DLUoGJhQD6dzLsUYXtsDIImsZA8PnwdZW
         KkLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663713; x=1798268513;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cvjQ/KpNtZACrY93Ni53L6wvi7XFF2WlmXBSyvduRfQ=;
        b=lhLqISrI6UJNBGrOOuSlVy/T5f2Ti+JoZaCn9wr2e47MEmOdSJWuS0GPHVc44PXVxW
         Bjx312oqFkd0WpmlZ/7eqXO9BR246hrvyyGiZHW3asgfP8sihjn1uE5X6y6ZJGJD5sSr
         H1ohH5bJ6LBTEAB6AKVYFImD8Ayq+ETYTO7L9Xz3sY0r9OiWCKOmmERkoTgWJ4OsqOLr
         0OCI7jmoXD5TS+D9BTiQu+dgJWC2pfoEMo/sydIgsxVQpO5Ij+YRHZRWD8hFjxav1w3m
         +PVZHMxWiaQz8jj4JtEvM/dl7H+rCR7oSpiy6UhqawHOdB8MHI9Ueh+lwqStnr4N8SMc
         hEdQ==
X-Forwarded-Encrypted: i=1; AL+hErHjbcuhDzsFCiKD+4JUVk5h/o//D0kGbZLYvdn8uoEZ5TtmPIX7LAn2twQdAcUDmMkXJfa7jtIO7ZT6wKw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFTUJ4e8EMeYSoff/TyzoabdTpe1JN16rvqX4f8wC0/qRhAFGE+
	/MX0LebjZ5E+WHLOhORB7MtDZ2QsNGcuRSFBJEE7z5yv4aJYi0x3uiGZqiOpMt3L1PM=
X-Gm-Gg: AZFdTZcXWV4i6z3s9bTPQRvGp8NowH3iEjHCZZFy1moRwAPTO4VkgEp4Ae+CiF9oQsY
	uFeRwRrvo3ocxLD0HmqW2IFvYiY39Lmq/PYmhY/tnv+in3mdKFErjn2FW/8reOpJGhTvzJT3/cu
	3vWD/XSBA3qgA98PZr/OgFIF2ibFZSPwCIFBf72pnKUzBmNcy7AhupSUFK9vTtzQZvVHOs+8WxA
	75XxHMTOGsR429ggkzarkreWPEH+ttABYVWnNJ1hOg9UFqYTImjm5UaeUcD2YgEiXnkF8OaCSXL
	yzwn/I6K6SYlqdNKdlOdf0Py0dUEshymUy6SH3pUY6jM3tPgGjcht6CE6tnhYlXu2TEk37Owwcw
	QZEiKQvVgW8oytWjDYo1EwG0UT6bqoidhU+7XBH1PWYswXOBfRywZ1V3BqkF0wU2LdPvzV8wuxj
	XSsN69uOLLU5XeGVs5Q4urJPFytw8sKKEEcZoqfETX5bgGfJpeoCKMcFJU7k+WdxPLp9LkKYqEd
	gcsvtFaGTgCyELt2hgsMRHEGNftIt7Mlh+RQ0qf902eMblo5rXbRY81IsfHfTiZhtZu0WV4dTHw
	P6xDFIV+Vy8vnzrKiVBZGCZasDcGLW5fC9pn8k5k6AMKQ8HxkY0iABiYAYqbjZONAJVnG65zo81
	5Icq9XALfEdTB8tnCuEJF6vHfrnmXryA3pmkM
X-Received: by 2002:a17:903:26c5:b0:2f5:2d2f:dc06 with SMTP id d9443c01a7336-2f58cccd104mr7171855ad.42.1797663712508;
        Fri, 18 Dec 2026 23:01:52 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.51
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
Subject: [PATCH net v2 04/13] net: ftgmac100: Reload nr_frags after TX checksum preparation
Date: Sat, 19 Dec 2026 07:01:38 +0000
Message-ID: <20261219070147.2228631-5-william@wkennington.com>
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

ftgmac100_hard_start_xmit() cached skb_shinfo(skb)->nr_frags before
calling ftgmac100_prep_tx_csum(). When TX checksum preparation falls
back to skb_checksum_help() (which linearizes the skb, for example on
IPv6 checksums or non-TCP/UDP IPv4) or pulls header bytes, nr_frags
shrinks or becomes 0.

Using the stale nfrags count then iterates past the valid entries in
skb_shinfo(skb)->frags[], mapping garbage or freed pages and corrupting
TX descriptors or hanging TX DMA.

Read skb_shinfo(skb)->nr_frags after ftgmac100_prep_tx_csum().

Fixes: 05690d633f30 ("ftgmac100: Upgrade to NETIF_F_HW_CSUM")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 8994c06cd8d2e..86aaeb0b46a1e 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -775,17 +775,17 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 		goto drop;
 	}
 
-	/* Do we have a limit on #fragments ? I yet have to get a reply
-	 * from Aspeed. If there's one I haven't hit it.
-	 */
-	nfrags = skb_shinfo(skb)->nr_frags;
-
 	/* Setup HW checksumming */
 	csum_vlan = 0;
 	if (skb->ip_summed == CHECKSUM_PARTIAL &&
 	    !ftgmac100_prep_tx_csum(skb, &csum_vlan))
 		goto drop;
 
+	/* Read fragment count after csum prep, which may linearize
+	 * or pull fragments from the skb.
+	 */
+	nfrags = skb_shinfo(skb)->nr_frags;
+
 	/* Add VLAN tag */
 	if (skb_vlan_tag_present(skb)) {
 		csum_vlan |= FTGMAC100_TXDES1_INS_VLANTAG;
-- 
2.98.0.rc2.307.g244b56dba8-goog


