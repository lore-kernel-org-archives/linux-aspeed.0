Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46270606A31A
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 23:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=XI+AOzJr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsyqz00sQz2yk6;
	Mon, 21 Dec 2026 10:52:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::629"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797755891;
	cv=none; b=Blov57UBEZkiDsXvRHVvHf4mSpo1EIQ60i0vnuMlJ1t25tl7UAXSD1cQ96ViMMHLfurjIVsq4cnrxv2hpCL0pAOYsen7JS1shG4dmwx/6uZMaihJAJW7xGyvnZe338x2j9vUQVpCOR48ZcxBl9nP2yqM1Lkcco8Rk3h9wLDNia+9aGXEqA64wWDVi/R3iOAOSDtdJxRPSAZKBBq4E0dtng9JAYq8oim4OlcsHixlF0hoVVBH+lnlHY/Q0EFyBfSXN8bZkaNBaY+4W5Ju5RuuwXCUNsFNXrNuuYL3au8mP1mYeLqJ6NuDApi8zYm5GTbTI6MPA1JTf9BTbRDVYc7Seg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797755891; c=relaxed/relaxed;
	bh=rJn82vtN861SnfTDNWbdzFPG5wVvX0unocdynZbZ8a8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=JPDmTQNW7NgsLEHl3ygGvKbdxGTXSaZir7nBPjQOotCKu2JU9TWLOCclrArkvGXr4sY4e9H0BV7a1evNApbyicwawc3N8VaKkRQP1Vpvylf0C58mP3GI8z9/Xhv0JLnkoErWyXH/ZMjDcrd9dmSA0mRTSXR+Lc+JphlxKjDDh13e8s/GIT7dUfX++7MFpnjv91PepBekQZ8G8ZmpMz1ojcUqAMo+qMq0ht2/0kpAVT9cl8z9SUpb+4yjYnM2J2zTBH3gecrdVCTMVK2Gl/K2P7DySsfMwB3JDqUA9r/4awfLUZ52eALoQ55mgGKpNVVTgztEGR0Uqn1DUDV9VnOqBg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=XI+AOzJr; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=XI+AOzJr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x629.google.com (mail-pl1-x629.google.com [IPv6:2607:f8b0:4864:20::629])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsZXf5Bd4z30WF
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 19:38:10 +1100 (AEDT)
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f05b465cd1so18071695ad.3
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 00:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755888; x=1798360688; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rJn82vtN861SnfTDNWbdzFPG5wVvX0unocdynZbZ8a8=;
        b=XI+AOzJrex45XB3s8gsUixLEF/rTD9cBi5dal1b8tZU0CJokSy21ARZ9foN1vyc7lk
         NeYF9FyLIVfMac7aFbtgKyaOtvPz4wZBn4YfLbRIpUU1biIOWEzdT2ID+WWQbbZCbQQP
         +WL7fbkzEEX1bkjaO3ZqSSbdK4tpst75OO+rGfF2+XU87qyNC9be+UFvB5HFFqq40/YO
         qIkCXkNkSJNUot4ZZV3N/nq8UU+IRC+RoLpQePsg+6DdX3zT7C8WpMgYZM9QMxGfxhHD
         u9KLvhfG7m6pOghpmg8k9XExjHSEAE6SLs7CBS9QKslnUJd51jgRXehupW4Cg3vxIBrm
         aFIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755888; x=1798360688;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rJn82vtN861SnfTDNWbdzFPG5wVvX0unocdynZbZ8a8=;
        b=FFUld1txU8aEMCJIB5F7UbVfpPBiQzeuGKPKqVFUXm11OnHGpu5sr/3xh/zlYziLA7
         wMK9cgDNtqHNy2g0wC00iNlHQtGGRuI9YqJjAQ3bvpdTS7B4ECb6wyPuaamzQLgRZOs1
         8JGvZVJSnreivNvz6H0ChOI08ISLMbegnCZV8SogomsH5uUVsVJ3VPl4i1PG7AHR2p4u
         QVThRrZ9ni+cRrqfFKRTf/hJFQVw9Pmf0m+a70U/3shsxKiVQpi5iti5OpC98dQPhz1Y
         AI6M6eE3aT1i7QBl/rZlhois33QxM45f7dJSmulXWO1Wkhmvcsct8QiwesTvJgn9uyfq
         JBwQ==
X-Forwarded-Encrypted: i=1; AL+hErGjb5mFPIWDSRGdUgVbnaZvPnBhgTZLy1KKK2CZCmFDaSb1w5UTi74HVGI/7tCk6lveFTPRyB1lQmk8k28=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGxYAx2t05SViBnrVlf9gM1BEi/Z3+Cpp5ZWV38rKjqxMHjJEDw
	dJHKM5AxuA8Uy2KnH0QF5NNKJhrteCWSdPIvjIYyPCq4ckQkIH968huGFZp0QvIaHu0=
X-Gm-Gg: AZFdTZfYwkyW+V5q0ZI4cpI2HPpH1B7yJ6gCogeaekOVxO91Z6xiJHHMXVL4kXo07zL
	FMAV3+dRfpUaG7Ix4VALphc92CkeQEhuu2C/iF0ZKIavJl8ntPG9P+Z/5VyGbA4SfHcjU53KB3w
	8wfUDrWstL+0l/5qZikCtc7KP1nx1dfjZOFL7oAdVYtsdSSCqbvmoP5vFZWDJVBASfNMs7zLJGl
	niIxWrwepeyP2WWSVxefzJ718N6RKHCM7S6YQbHhj0dZsoua1StuFRQdXppn/OoHXCwihJ7S59s
	wUPciASMN247S1+lnBvdZ6TNlIJVyr5RvXTpDDFJxqTfgSTqTWMgCdKLJzt5D4M9Ful06U9h3Et
	NR5//zLwghWNe0PTjr8JctAfUTFBpCdY6RVPlinpRk1ClYBfMruXghSO4h42nr4n0KIGY8VOt06
	x1Q/Zm3NhNCB5cUkedx1/Y16eBAe+HuSWPGxy07AZmFKz/HuGUmgVp2IucU/ZsQ6o+uqlT40N1J
	DXqcroji7Mo9ShOFQFk//ogQiIgzVWkUbEty/q9hy/y4i4EnxwE48QZD0yRU22FpndEg7Dizewh
	faB+MRiR4Zpff2B/NrKXfCwtmlhh+fUiFETg8wrKpyxubgDn3V6DcbKv9frfH4NystNERi4YteN
	Pb52lF/zTISD1XlbMC/wkwbSVE5eByHom0Mo=
X-Received: by 2002:a17:902:ec82:b0:2f7:2388:2d25 with SMTP id d9443c01a7336-2f723882eaemr3318095ad.48.1797755888500;
        Sun, 20 Dec 2026 00:38:08 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:07 -0800 (PST)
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
Subject: [PATCH net v3 08/11] net: ftgmac100: Remove obsolete ndo_poll_controller
Date: Sun, 20 Dec 2026 08:37:59 +0000
Message-ID: <20261220083800.1-9-william@wkennington.com>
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

netpoll_poll_dev() already drives all registered NAPI instances via
poll_napi() (which serializes against napi_disable() through
NAPI_STATE_NPSVC). Implementing .ndo_poll_controller by calling
ftgmac100_interrupt() directly is obsolete for NAPI drivers and can
invoke the interrupt handler outside normal IRQ serialization while
also ignoring budget == 0 semantics.

Remove ftgmac100_poll_controller() and .ndo_poll_controller, convert
the RX loop in ftgmac100_poll() from do-while to while, and guard
need_mac_restart on budget > 0 so netpoll's budget == 0 calls only
clean TX completions without polling RX or restarting the MAC.

Fixes: 030d9828703e ("ftgmac100: Add netpoll support")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 22 +++++-----------------
 1 file changed, 5 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 0801fade5ec29..41b6a5e5e4dc6 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -1320,15 +1320,17 @@ static int ftgmac100_poll(struct napi_struct *napi, int budget)
 		ftgmac100_tx_complete(priv);
 
 	/* Handle RX packets */
-	do {
+	while (work_done < budget) {
 		more = ftgmac100_rx_packet(priv, &work_done);
-	} while (more && work_done < budget);
+		if (!more)
+			break;
+	}
 
 
 	/* The interrupt is telling us to kick the MAC back to life
 	 * after an RX overflow
 	 */
-	if (unlikely(priv->need_mac_restart)) {
+	if (budget && unlikely(priv->need_mac_restart)) {
 		ftgmac100_start_hw(priv);
 		priv->need_mac_restart = false;
 
@@ -1725,17 +1727,6 @@ static int ftgmac100_set_features(struct net_device *netdev,
 	return 0;
 }
 
-#ifdef CONFIG_NET_POLL_CONTROLLER
-static void ftgmac100_poll_controller(struct net_device *netdev)
-{
-	unsigned long flags;
-
-	local_irq_save(flags);
-	ftgmac100_interrupt(netdev->irq, netdev);
-	local_irq_restore(flags);
-}
-#endif
-
 static const struct net_device_ops ftgmac100_netdev_ops = {
 	.ndo_open		= ftgmac100_open,
 	.ndo_stop		= ftgmac100_stop,
@@ -1746,9 +1737,6 @@ static const struct net_device_ops ftgmac100_netdev_ops = {
 	.ndo_tx_timeout		= ftgmac100_tx_timeout,
 	.ndo_set_rx_mode	= ftgmac100_set_rx_mode,
 	.ndo_set_features	= ftgmac100_set_features,
-#ifdef CONFIG_NET_POLL_CONTROLLER
-	.ndo_poll_controller	= ftgmac100_poll_controller,
-#endif
 	.ndo_vlan_rx_add_vid	= ncsi_vlan_rx_add_vid,
 	.ndo_vlan_rx_kill_vid	= ncsi_vlan_rx_kill_vid,
 };
-- 
2.98.0.rc2.307.g244b56dba8-goog


