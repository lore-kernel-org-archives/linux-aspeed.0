Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 106E1606A31A
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 23:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=oZe0581N
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsyrR5WZcz2yk0;
	Mon, 21 Dec 2026 10:53:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797755888;
	cv=none; b=Fh621ZeZgd4oA2OyBx44g2ci4Z3LoyBrMGKXHXOM8aQYFX8cwy6WP+LYxiurBH4Q5xgth8YxCa+Nvw1u/EdRXD7QuWMUoOK2v/SlPh8kw1yBENx4hA5pwaCWXnMt2Y34+VlT1gxcn+bJiHLF6YWnNWSETJIgLtx7cCYJi0A8+FZ7xE1zHRdRYXGmmprMHgIJqfKzUeBvbCSy2NXQGeEikqxL9rdJBKdNRoOwD/+L017cdNLLUMC0utYW34W0SeYTF8L34uPenuj5wLvaJ3tN/1pZeAW112oVavBtTAzNOwl5VFF4KyEN3B9MrFy36Aiv3G/tsmRv1AWItfSRLmAvtg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797755888; c=relaxed/relaxed;
	bh=cvjQ/KpNtZACrY93Ni53L6wvi7XFF2WlmXBSyvduRfQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=izbdZI0sCWXakSRPIDchYf8+RwCKKHcBoRlO9omCQOdj6v3U89wzW+cSCjir4+jP3Kv/UV2VeKPLe2Pl1vluzPs3yJni2L08skb7GQPUg5KA/CZrCRdrRv64q3qz4yGI2h+v3RVLNlEv6zu02lH6ahqSwqmYZZW165rXzzkvr8FTHE0SH68z0bcbUW7y3xFjPtYDm/iOlbgE4BfVOCS8A+ZyixIN1cPkw+sOTg4Og7WPYjOJHREEaEzcThBsy/3/yzW+TCt+aPy48veXXQhP1rEi9QeqjIy8JW9Q/ABmvPkHfShGFLGnJvYcTKJTJ9JauGRwDmwgR6CbVpsXiEjcbQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=oZe0581N; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62f; helo=mail-pl1-x62f.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=oZe0581N;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::62f; helo=mail-pl1-x62f.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62f.google.com (mail-pl1-x62f.google.com [IPv6:2607:f8b0:4864:20::62f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsZXb6DLGz30WF
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 19:38:07 +1100 (AEDT)
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f715bcb8fcso2023635ad.0
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 00:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755885; x=1798360685; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cvjQ/KpNtZACrY93Ni53L6wvi7XFF2WlmXBSyvduRfQ=;
        b=oZe0581NoEBd9nRVFx+4OZ8ELVpv4pG64/K8NslrY+HXICGliRRsoi6bMtewWluYsk
         MSRELenprKhVkY4hud80tyYt26Nc7txzJExHBK2AS1MdRd96NUG3Q0uS8YwzFmbFuX7P
         uS2Ffd9e/+3eTMcqryBXl9J+3+FaFxDNNh2c7tZhRXxPwg8NdpBp3uNZVyI7SPSx9/QO
         6pG7IDkcTwkYnVZxKZb/QhyvI8+/QVDLosWBt53Ppmx3Q8ZE7+q13yy1vdDZRJ5e5xtA
         Zvo7Nf82IAgL+mNordvlQG9A3HcSidNPMtb3Oy2RXhLlRNooSNML/038z34HDhUqM/Fn
         1h4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755885; x=1798360685;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvjQ/KpNtZACrY93Ni53L6wvi7XFF2WlmXBSyvduRfQ=;
        b=22Qjpp6NelcYN47HEmWWoqTU8WeE5ijFmnCiF69vYU1XvA9SCpNwlaawZ05ANhhaZe
         ltLP2kkDBvMdymb0ka1o+p3Vf5f7E1N13fZBOyvrmxIMBkxZfv01FQXU92e0hvthmdQe
         y3c74HX/k6rn5K5F7t34Pciqk731l7/BTL4/q6QDPGtsM4nUFcpqOHJDr+co4Lq5sTyA
         GxaOMIk6xdnO04ZWvK0DX7eaUNR0NaDKfoKE9Mak1kADciAfbuHcgv5SkTD/LjN3b1LD
         tcks6vKMsWbnKE+KzgwzrakywmwQ8L8sBv9ISVswIh1/phqtsmkfcvUIBcwuC/9YoquH
         fSJA==
X-Forwarded-Encrypted: i=1; AL+hErHxRoWGJwgkksozBwb8HJ7PwqLVjn4KYbSrjgHwTIQigU0xhGMg1R7YDX8JfaqdfuVQWZ3z23aF0n8ZMgY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEsPILY6jcku2SSs19QccaMqXKHqfV+7YaLUIlCxjfCEgVNVLC6
	MgmfQSpIrO3dxyAsuJ4axXfxfkxEd2pJcF8iHRNoAOtCTfmm4v5Qnpg1YI6l688r4+8=
X-Gm-Gg: AZFdTZc4zGf+OcV4gf7ZDfE6iJBh2HbZlEq0sNZXSOmcYQelPZMqAQGt02oxL6ZXHSH
	vGyP5jXa5hQgn7xK3dQxOODLfEE1mKZDmCwGWWhB1c6zo6VmGznD1YEFzKUF2SI446q3toFOZ8R
	I25IySXAKJNfwkY683M5hNW9v2MFsPA2QjBzvzJxibTy/r3Pa3OoPR9oJp05gAwUMEHOPlxQxYr
	c2JqHIIZAmD5f1NrfWGXT6DZxGz+b8k2QgWB2rF+BSVlSEFcRPq0Vr4EEXiyw2waU8tA5/xJIGW
	43OLcMu1BT44KOmYWwN9E+/n1WJ9XAyOjx7nBvZbeUn3H4bdQpr+Nz7arOg/eSvyukZf1lSDGDR
	Q8SQgtPVaP9ofk9KlU4LjNWCBF7kuNmQtYu/PMIfOHIN5XZQQoRyV52EFi/c7ZJ+OtlGWr1PowI
	GmFFNG83YSMZ0xDAZJwaPi1edGpi59jusyK9IGs/nYa0YNknj3Pg/M3RF1RmsIGXQhEG2WGoccV
	5o8ZSyshZZEpeQjZBb/W1Wnbw1IQupJAyOFcOudZd7TVlrrTmOPsQZ/SzevZwbxzarT2V2eFyAe
	/Lfv1lf4iCZzbGOak5dKGIrklkUMOsHkMCsYUMamNFGwcsJPLal+h6YTVXx2F0QZYCfFMHZMjcn
	qjovEg7x+BK2BngNh6WYOcBvuHVFDABy6j24=
X-Received: by 2002:a17:903:2986:b0:2f7:1764:8889 with SMTP id d9443c01a7336-2f7176489bamr10219565ad.37.1797755885511;
        Sun, 20 Dec 2026 00:38:05 -0800 (PST)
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
Subject: [PATCH net v3 04/11] net: ftgmac100: Reload nr_frags after TX checksum preparation
Date: Sun, 20 Dec 2026 08:37:55 +0000
Message-ID: <20261220083800.1-5-william@wkennington.com>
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


