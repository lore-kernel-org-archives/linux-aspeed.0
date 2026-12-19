Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A00F606A32F
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 00:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=AwKl1dqQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMWm6rDQz3bbY;
	Sun, 20 Dec 2026 11:21:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797663719;
	cv=none; b=KGzcl5NW+6tJLBVL69H3P4YzwwRVvkBTQi/YpfnFUl05m31GOmzEyZRiIv0p/gp8e0UD0Ou95lCgTJ173AcMrGh4YSseqdVfwuzB9dLvwUYl/RTPXuitMwFaeMpJtqWL0KgtEMXxVpqpzJezJhM4ti7IRsKWu5WEh6Smeaj9CuEof0/7sOqkK6bR42Za+x1Dd1Qh+JusMfLTcqlfpbwd+yfwsXeeY9RCix4bPCaHZKvM0Vp8iJwzsdOz26d47ikffzv/TqwIQiM5IruGdHm4ZhB/WIZR+8kNVpXAekioH0DURiOPSByl51vviEF5x8zdCnRqeX/J0fJmltr0X+putQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797663719; c=relaxed/relaxed;
	bh=rJn82vtN861SnfTDNWbdzFPG5wVvX0unocdynZbZ8a8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=buDUtxqOfNTh5EXahPw72QE2LOYNjeayw1xvZtdVFuqhJYZujCLfHK70e1jkPIzBuUVAoebikaq9UiWSkzb7FXDnxwLgNzvtah1AlDOf1Yuhg2I2IDnzFoU8rL+u3OtGcLOzJT/5vJ/TaOyuwxSzQ/nKo6PLDuU7eQsIetAxguCelVTdbs9OtSmugoQpoHpVNEuIsHbY2Di++SiWn28iCw367eSvLZ4s8JEDf0gEys89E6/A1NJxug8imCSDhu8E9G+9EYol+L6LsRNEnvyU9hwhXcHySo6iLZe1HQn1x4JAY7IzUVMwtGKi6GeT5e+svZOen1LGACIfLsXixnv7Iw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=AwKl1dqQ; dkim-atps=neutral; spf=pass (client-ip=209.85.214.182; helo=mail-pl1-f182.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=AwKl1dqQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.214.182; helo=mail-pl1-f182.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrwS66WVdz3bqZ
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 18:01:58 +1100 (AEDT)
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f55eda5cfbso9391855ad.3
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 23:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663716; x=1798268516; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJn82vtN861SnfTDNWbdzFPG5wVvX0unocdynZbZ8a8=;
        b=AwKl1dqQ8kGHnUT0jbulLUaP0+cOdGj+jdyprxoJlw4zlf13WX2VsXWGmbwlbMwq3A
         Eri22HpDJwLWvgdSFuXwZjH69Dn7CYH15x0/58AdWSlW8Zn+632sNsWYKG7Z60V6qpeh
         Jn4QE8KOV+COc3HqdZfXn3U4TZ7VFVhOnnj+/XHNbGC1rs+b1GRWePUzI9c8pOIeZkOw
         P0VGkpjczXU86jU0EA0jE6x7NrN8gP1gilTKeWnvQ2i5Bo+XbiNyb+t0bXUSW+g4mvLH
         eal58w+2sTRU19KRHvFC+IwYt87ld9q4PdJT27t+MVElBHbyb1vgOa7eG8rQtOofy7ki
         itmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663716; x=1798268516;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJn82vtN861SnfTDNWbdzFPG5wVvX0unocdynZbZ8a8=;
        b=fZYrpkSWpJK+We/YX/P1jCpLshQHztKAIepnG2WxOI8fTat5Bk5bjpY0ksoT1SvEW2
         TC6/uBd4idrU8YHb3i5hiVKfB1jC2V1Rjlvb/4xenM5QOlLLY+pfKuJABpMHyKapjXVA
         g31AACNlRnggyY4zj/ue2FL+Esg6RkhLvm5BhSLwuT0H6l3t65lglHuHeT/VNQ1rNk0o
         SpupZ2Cx6hMZsZPnPpVXPlsxUi6zcxMr141EO7WGWX9Zh3UP6Ime6xyU6PjpgeVhMUJB
         6r6xxX6PB19uXNMkDtyidspRvqAWKq1DHBAr/EhVddHK0xXHEzk0sWpm9rVJ7As3UmJT
         a30w==
X-Forwarded-Encrypted: i=1; AL+hErG2LPSG/NfVT5R2X8jEHAveiabAZp6BZm7L6YBy9cbAMNuZ0dln8mZgYhY3MJHs/SDwaQ6J6LVR5I3YGF8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGBCOschP+MgQpUOj4/5PIgQWrCfEJhtEAMyqHs87K6V7EPEoyi
	SX9HkbRz4VMiLOmZe6yHyGHmgfj0jMKyc1n+e+pL/vJJs0BfYmjR0pWnhJhh4JaUYR8=
X-Gm-Gg: AZFdTZdxbaZMMlnIoNiVTTekblsciBwZSxn3PWESMpKXUQ4lfY6Uz45dY03n7/4en/I
	A7iZTFe6cXUlyi4xJ4dxiDSKfjQ5HDv01nzMMwkpy2alwgpm4B/ALQG19nG7ti+xz+80pJwI0MY
	ZX+lP9VjF7APK0KrVypLdxmiXmYq/MJj/vhanS0VqJYYjkZq7ImcKPXH5LQhoGd1KPp7xOwdeJi
	NlYB60vZZhfXSngk44rZkqlGCi719cNxeWguLW+f9Gm46Gg32JFQVTlfQC33l1Hpr655suz8ED7
	FlD2uH6XqO/K+t4twjg4hwAjtIQYFQ7fiq6qF3wumtDpOoYgdXHf44xyu42vDJtLlGXxvhbNom/
	40He8l3lpKoouAJOh0U+E5P00B3TvtP3TmWYjzV1uqsqxfLhbCZVgZ1ZkJhIjU3NR1usH8Aj5Q7
	C5a7E4DRa+QkvNPwsMiGPOBW/Zf3gJYGl+wPHcika6Fi7gqHXsNWn/CuSOp3ZM7zgWcDQ/eCuJA
	QsIAm7uga9T3Y9wTl3Pny7TJDOd9zZ5vL+UpE1xHZ1cd+UbDxo0pFy8j8jnF+gw050wqaxHB2iQ
	5+05VICbl4JLH453m0hAqdxe0VMT4zvbIzK30yZHDJKDyPGmJa2eTxPf62U00rqN+Tfkg10ZB/M
	q+g5Z9HqPfmO/ket17YlJ0ocfTne/6KW1rQKE
X-Received: by 2002:a17:903:13cf:b0:2f5:63ca:fd98 with SMTP id d9443c01a7336-2f58cfdad9bmr6264455ad.65.1797663716456;
        Fri, 18 Dec 2026 23:01:56 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:56 -0800 (PST)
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
Subject: [PATCH net v2 08/13] net: ftgmac100: Remove obsolete ndo_poll_controller
Date: Sat, 19 Dec 2026 07:01:42 +0000
Message-ID: <20261219070147.2228631-9-william@wkennington.com>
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


