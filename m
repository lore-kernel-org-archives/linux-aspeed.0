Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524D5606A333
	for <linux-aspeed@archiver.kernel.org>; Fri, 18 Dec 2026 08:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ctA5uuKm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrM3R4yGvz3bcf;
	Fri, 18 Dec 2026 19:57:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::52d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797584227;
	cv=none; b=VjMfHzbgbA6cOxq3ZyiqhoHTd7J56ARLQZbie0wgDvVVxq1pc5yYqmzWyE9tTVy4Ro62N06vUZMqNLkCMeWil0rENLb0ZS4dGv2cVzkepAEBjMk7oVCVDoCotDZ2dXq1tzERbhHD7ncRlUAom95CxtCGq4PGSf3NmdiKmXUAzvkNb4MgGudhmjtL3rWAd2VSlgst/J5R2rcVeQ/D9OM2NsVI3dWuFeWgqiApt0UpyzZUhQFw4SabvfEQdPCKLxFxX/vRSl0i7uUjm0KfzovSmb1Whi/0nk6aChE7InZgBENXELspTHuVCqyEz+hAmmHFrFbJ+m/6oYAu8X7q5lr/ug==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797584227; c=relaxed/relaxed;
	bh=Hl6rPu7B5QRUWVEOw2DWh4928O45mjSIbW2BAQEXI1U=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=XMtwqpFALa4qq7MhSGPGPsDKEOofWpjWpztRtLREMSQWHuz/eHoBmPo/4oQKIT86+m7Iy4Bdo5MlWYIOYX2QPL5jFPt/z/KOdrYjSBaUj6FwOz3mmji38Pisfu2TdnW8GUWVl0F0+BA6Gi1EFz0baemjgFyQCSpBe+fDmLhu6vK12gSMdD/FpQm1bqnEkMkFHcQQJTQ/3BEqdfor6XEoqP3/glvqJhVS0rqiw+fpATkD9+P8PgK4H54Tnn/x9KpD2CHeB/BNd1mzebvoLfuK4k28xdiF9GXQXZMV8XwV7oKYMbm2/ZwSEvzKIE0CZ4h+pVBOAockHShOERKIcD1c4w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ctA5uuKm; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::52d; helo=mail-pg1-x52d.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ctA5uuKm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::52d; helo=mail-pg1-x52d.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x52d.google.com (mail-pg1-x52d.google.com [IPv6:2607:f8b0:4864:20::52d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrM3Q0Ty2z3blv
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 19:57:05 +1100 (AEDT)
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso1231758a12.2
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 00:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584224; x=1798189024; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hl6rPu7B5QRUWVEOw2DWh4928O45mjSIbW2BAQEXI1U=;
        b=ctA5uuKmieyBM/wb0FrfnlsqgDOvpOsTM5yy2oyT3qgtTHUP/doxKdm/KLdCwSYF6V
         FlPMQvK973lCQh9T4ggpBKTPWicbnQhJMxSO8Ql5peu0/VXdB4LAZczZn3AGcT033Ecn
         Rpc3OslBIIE36RIJsMDUD5P4bLv7UoTvHIQkvbSH/N7xe68Q0eae7cERKwfGvRkhyK7Y
         3NaN/d8X0IphXa3ujOv7GlZORrLKMoZOLmmOt1IpBMhX4bo7bReO42XNOggrVOIIYAr9
         FO72uX1VInaQ7ckX+9zidZBbJetcz6Y4EKokB+UcEa8ViRjrfrVoojuk5fRVwkLQgIE9
         sEIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584224; x=1798189024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hl6rPu7B5QRUWVEOw2DWh4928O45mjSIbW2BAQEXI1U=;
        b=IH8cVwIBVwhUt5AgEOzMzLlH/J80PEIjzfxd6KcBJUXvDQsgUKsl811532IKPpreZM
         VrelTJSaimwZR26IwpI0/k7rEJIQ6m3Oco94pf9PJLmMC6oe/5EVwv76+K5YdnKQ4sob
         dLv1YWeWgbG5fU2nqIZIWPI+M0Gn90i6f8cPiN2nW1KY2+u+NNqguTTSCPq9E5yISa+T
         GtoIuGM6PqbPTvJ1OdshokhUyujkO8ExA63qvwvv0yufu9gkkw8wMeCalM6TMjricYTX
         O38WsHafhoa8hfRVJMJmSavRhYkUyRkrm17jjesVhFSyx3vOkaXoHCDiNMX/1JSKbWcq
         Bmdg==
X-Forwarded-Encrypted: i=1; AL+hErF74xEJ2ZYU/M2aCl3bRnD1eBI/ToiYmY628M13AKGbqkdTtKmqt8r0+7GdInwlehBFVxMP3eK6boAc070=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uENQg8/aM52NPiOYg3GYJdMyNeyncLLVB5/H5OHKuwoDSMyyFOB
	MM3PRVDMs+MHP/Po2tbNlyN4lHcSizY8dnTWdBD51W8UNVA+noISiMDzR0FMvhDaa+E=
X-Gm-Gg: AZFdTZcP6IT3+SRYgZljK9ajcUfd/VO2juTNwtMSpYjHTeVpMk+w0p/GWbbYbvqZvt2
	sd75oYveT3ON4OVtSE3qUoKOMCz39k+PkUvWThKjtE9l5eaWOiPRoFGGWqyx95cYfwbRKjpEwVi
	bf3h3RL9jOF1FmP8RfDjIfTN2IVUQSD/cKzpxmuW27OQGxXVtDIGrVZHXd2+3fIqgjNrmhu0bDH
	llj9gH+oRooolyRTp3W738DH90gF5Hye11oFSUmN/3Z+Wwq77+DMFJPdQWVIEy9HCoTnQaYvH5z
	joZuvbLX4l4tIGetBtQ3tPYYnY52b/qb9HpV9rqyz2Z/AfYZlR9v1LXJEpy6cIeVWtLNtjFxnLU
	5G9jeO0y1YgWnt+Q5zfyqKreacsBvHDWZEUvnsRkf1CuEpJlYme8JBp20lgv01lSOE3em+CTHod
	elIzNf9doNaSCmhi34DmmJzFkdlLERilcw3TTF76kvWfXcOiNbqSLxkQQvKl+Vfo1oWvEPgaL+B
	4rW4yeY789qiSCnb5Dig9V/xTmOpoRuHUCsBZxOcdfKCPGAdEjOAMgMg/0SFM3cqJ30Zg2IbZXQ
	+mSVOLDhrEeT0uHzdiFRFY6jVOWz72kDn2F0uU/ZdZxF1BnsXXzPXaIzWukR3Y+ouYCJAjWceL6
	k+QkOfBc0zOG0tvoDw0gITFjbu5fMhZX8pEk=
X-Received: by 2002:a05:6a20:3ca6:b0:41a:badd:19bc with SMTP id adf61e73a8af0-429e927bbb8mr5136441637.40.1797584224037;
        Fri, 18 Dec 2026 00:57:04 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:03 -0800 (PST)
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
Subject: [PATCH net 09/13] net: ftgmac100: Serialize reset against interrupts and NAPI
Date: Fri, 18 Dec 2026 08:56:52 +0000
Message-ID: <20261218085656.3904602-10-william@wkennington.com>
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

ftgmac100_reset() did not disable the IRQ line or mask IER after
napi_disable(). An in-flight hardirq or a concurrent ftgmac100_poll()
finishing napi_complete() could access MAC registers or re-enable IER
while the MAC was stopped, held in SCU reset, or tearing down rings.
Likewise, ftgmac100_stop() and ftgmac100_open()'s err_ncsi unwind
disabled NAPI or stopped the TX queue in the wrong order, did not drain
in-flight MAC DMA before freeing buffers and rings, and err_alloc freed
DMA buffers before free_irq().

Quiesce hardirqs, NAPI, TX, and MAC DMA in strict order without adding
hot-path locks:
- In ftgmac100_reset(), call disable_irq() before napi_disable(),
  synchronize_net() (to drain any exiting ftgmac100_poll() tail after
  napi_complete_done() clears NAPI_STATE_SCHED), and netif_tx_disable(),
  then mask and flush IER and clear priv->need_mac_restart before
  stopping hardware, re-enabling the IRQ after ftgmac100_init_all().
- In ftgmac100_stop() and ftgmac100_open()'s err_ncsi unwind, call
  free_irq(), napi_disable(), netif_napi_del() (invoking
  synchronize_net()), and netif_tx_disable() in order, clear
  priv->need_mac_restart, mask and flush IER, flush MACCR in
  ftgmac100_stop_hw() and issue ftgmac100_reset_mac(priv, 0) (restoring
  a non-random MAC address under mdio_lock) to halt DMA before freeing
  buffers and rings, and clear carrier on err_ncsi.
- In ftgmac100_poll(), use napi_complete_done() before re-enabling IER.
- Drop the redundant unlocked IER writes in ftgmac100_adjust_link(),
  ftgmac100_tx_timeout(), and ftgmac100_open()'s err_hw unwind, and
  free the IRQ before buffers in err_alloc.

Fixes: 855944ce1cc4 ("ftgmac100: Add a reset task and use it for link changes")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 75 ++++++++++++++++--------
 1 file changed, 52 insertions(+), 23 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 41b6a5e5e4dc6..870fcf8f564d1 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -389,6 +389,7 @@ static void ftgmac100_start_hw(struct ftgmac100 *priv)
 static void ftgmac100_stop_hw(struct ftgmac100 *priv)
 {
 	iowrite32(0, priv->base + FTGMAC100_OFFSET_MACCR);
+	ioread32(priv->base + FTGMAC100_OFFSET_MACCR);
 }
 
 static void ftgmac100_calc_mc_hash(struct ftgmac100 *priv)
@@ -1365,11 +1366,10 @@ static int ftgmac100_poll(struct napi_struct *napi, int budget)
 			return budget;
 
 		/* deschedule NAPI */
-		napi_complete(napi);
-
-		/* enable all interrupts */
-		iowrite32(FTGMAC100_INT_ALL,
-			  priv->base + FTGMAC100_OFFSET_IER);
+		if (napi_complete_done(napi, work_done))
+			/* enable all interrupts */
+			iowrite32(FTGMAC100_INT_ALL,
+				  priv->base + FTGMAC100_OFFSET_IER);
 	}
 
 	return work_done;
@@ -1421,11 +1421,18 @@ static void ftgmac100_reset(struct ftgmac100 *priv)
 	if (!netif_running(netdev))
 		goto bail;
 
-	/* Stop the network stack */
+	/* Quiesce hardirqs first, then NAPI and TX */
+	disable_irq(netdev->irq);
 	netif_trans_update(netdev);
 	napi_disable(&priv->napi);
+	synchronize_net();
 	netif_tx_disable(netdev);
 
+	/* Mask and flush IER and clear any latched restart */
+	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
+	ioread32(priv->base + FTGMAC100_OFFSET_IER);
+	priv->need_mac_restart = false;
+
 	/* Stop and reset the MAC */
 	ftgmac100_stop_hw(priv);
 	err = ftgmac100_reset_and_config_mac(priv);
@@ -1439,6 +1446,7 @@ static void ftgmac100_reset(struct ftgmac100 *priv)
 
 	/* Setup everything again and restart chip */
 	ftgmac100_init_all(priv, true);
+	enable_irq(netdev->irq);
 
 	netdev_dbg(netdev, "Reset done !\n");
 bail:
@@ -1502,9 +1510,6 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
 	if (!new_speed)
 		return;
 
-	/* Disable all interrupts */
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
-
 	/* Release phy lock to allow ftgmac100_reset to acquire it, keeping lock
 	 * order consistent to prevent dead lock.
 	 */
@@ -1647,16 +1652,34 @@ static int ftgmac100_open(struct net_device *netdev)
 	return 0;
 
 err_ncsi:
-	phy_stop(netdev->phydev);
+	if (netdev->phydev)
+		phy_stop(netdev->phydev);
+	netif_carrier_off(netdev);
+	free_irq(netdev->irq, netdev);
 	napi_disable(&priv->napi);
-	netif_stop_queue(netdev);
-err_alloc:
+	netif_napi_del(&priv->napi);
+	netif_tx_disable(netdev);
+	priv->need_mac_restart = false;
+	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
+	ioread32(priv->base + FTGMAC100_OFFSET_IER);
+	if (priv->mii_bus)
+		mutex_lock(&priv->mii_bus->mdio_lock);
+	ftgmac100_stop_hw(priv);
+	ftgmac100_reset_mac(priv, 0);
+	if (netdev->addr_assign_type != NET_ADDR_RANDOM)
+		ftgmac100_write_mac_addr(priv, netdev->dev_addr);
+	if (priv->mii_bus)
+		mutex_unlock(&priv->mii_bus->mdio_lock);
 	ftgmac100_free_buffers(priv);
+	ftgmac100_free_rings(priv);
+	return err;
+
+err_alloc:
 	free_irq(netdev->irq, netdev);
+	ftgmac100_free_buffers(priv);
 err_irq:
 	netif_napi_del(&priv->napi);
 err_hw:
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
 	ftgmac100_free_rings(priv);
 	return err;
 }
@@ -1673,19 +1696,28 @@ static int ftgmac100_stop(struct net_device *netdev)
 	 * anything special to do.
 	 */
 
-	/* disable all interrupts */
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
-
-	netif_stop_queue(netdev);
+	free_irq(netdev->irq, netdev);
 	napi_disable(&priv->napi);
 	netif_napi_del(&priv->napi);
+	netif_tx_disable(netdev);
+	priv->need_mac_restart = false;
+
+	/* disable and flush all interrupts before stopping MAC */
+	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
+	ioread32(priv->base + FTGMAC100_OFFSET_IER);
+	if (priv->mii_bus)
+		mutex_lock(&priv->mii_bus->mdio_lock);
+	ftgmac100_stop_hw(priv);
+	ftgmac100_reset_mac(priv, 0);
+	if (netdev->addr_assign_type != NET_ADDR_RANDOM)
+		ftgmac100_write_mac_addr(priv, netdev->dev_addr);
+	if (priv->mii_bus)
+		mutex_unlock(&priv->mii_bus->mdio_lock);
+
 	if (netdev->phydev)
 		phy_stop(netdev->phydev);
 	if (priv->use_ncsi)
 		ncsi_stop_dev(priv->ndev);
-
-	ftgmac100_stop_hw(priv);
-	free_irq(netdev->irq, netdev);
 	ftgmac100_free_buffers(priv);
 	ftgmac100_free_rings(priv);
 
@@ -1696,9 +1728,6 @@ static void ftgmac100_tx_timeout(struct net_device *netdev, unsigned int txqueue
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
 
-	/* Disable all interrupts */
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
-
 	/* Do the reset outside of interrupt context */
 	schedule_work(&priv->reset_task);
 }
-- 
2.98.0.rc1.299.g237ac43ce3-goog


