Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38759606A31A
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 23:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=fGyEaOer
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsyqM6RlGz2yk0;
	Mon, 21 Dec 2026 10:52:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797755918;
	cv=none; b=cXXSLXHx/at28blXpYTtXA4dB3qn//qwD741Jc1ZwKwfIugNw9cPNzCYtkkQG7ZBa3DzqO7LwFa+IsHr73GSKeKCEZz3Rx050ua7ntTmKpTFNIH3hI8EGwCBcAFxGLt+W6qygaBLAf9F+fBRRZOGXvWQRT25+bvl7RG09+EyXEswpzaBcWuiq3OKz8w9f8Ndqw1UROU5/emWQApAc29Pyx43DdTIbg7DrzjLAjRKlyZasvKPxqRF82rGFH8nFJHFw7xfs82lkHyz5Cb+gaTD0m3UTQkP33/hngSimpZW+AvmWvHYhAf8i4/pU9b7cjUr2k2fXeVcU4/iLbevqUvWlA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797755918; c=relaxed/relaxed;
	bh=GYnEBNdKTs6j3VmqWgui+sJPjznPphWLCJWISNE4cAs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=GnupqjlnWWqrUvKiajQ0F7BD4oZbGBdclZLiTF9hCFKSBLB+0a/F3JboKUMqkSXbVDvaxXVJKVV3owC5MvouVStvQgNbJLMJmux8/0tuL0Bbvqc/g02FKooZcCV0Opw+JjMOk2icX3PR7SHmPUMPQbHgH5f7rOWlGZKnjw+wj7lPNhP7W7h27U2QSf8Rh7rb7znGR8pWdZn8G0OCX3QbpJ0438mpv7AGjnQW9EDEQHAgPEKQecwam9VIXp3Wp+dPYlk86GFOSBrM511IQm5S26hZXt9B/ZXiFu0z88uhrcD2kCMbATaOZhJZS/LDrMZGWL0kJ/IkePiGHWeWZH5dCA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=fGyEaOer; dkim-atps=neutral; spf=pass (client-ip=209.85.214.174; helo=mail-pl1-f174.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=fGyEaOer;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.214.174; helo=mail-pl1-f174.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsZY91rd0z30W9
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 19:38:37 +1100 (AEDT)
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f53ed6a424so21410005ad.2
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 00:38:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755915; x=1798360715; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GYnEBNdKTs6j3VmqWgui+sJPjznPphWLCJWISNE4cAs=;
        b=fGyEaOerZj11R/f6pu/5zLIPBn0jivTScngZ72db8jT5fZinirqErhQdkw/RZpdDRu
         XR777FzfV+5jB1ljarpifUjzPEmqmpFXhVmTGLM7NCrm4FH38FZpQtY20yQfloVN41SP
         6neRQzBpn+/6IIE6SB2ZD6+Wb6xPlNtU5+fPxcQv3gHZgNOwJIWnQaBltJB12a64+PVC
         QKlEuimDqyYquEYddP0Zfpda4V8zlx4PhHQn2b0caz6VkFuo/ivC79nBGb5r6ACqLI5u
         7mO9OkalxGtrXtjTMIH3HcA4fj9Eb5AVnixHbblpNbO7bQaSSXI1Rh7q25HszeeE3KBn
         S8tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755915; x=1798360715;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GYnEBNdKTs6j3VmqWgui+sJPjznPphWLCJWISNE4cAs=;
        b=hrZBJlLkBTQXHezlBEdNcjwXj1OzgQqNX6FN9LXHsbkB6DCHj7yDekZ4gmw6WvChWF
         pw0ZqBDsJlMUbdWKMr0i4R47K91S7lcLLRy2463Oq5o5whPtm6b1iKSBrYwCA4ZUrl0j
         n8O/Gn4r4z+vn3ukXU5isQZtc4hTxITtMZmbl/hAB2MwdvXG7Hu4IS6onsWC1z6b1WoX
         cC1mLTiNGBOTrLh0wqr9IKvAVRWmOs5/vxQJLsWMK36VE4DjgkH3X/QXnMw2gj/IDKbu
         4uzIF+zTJzxPtHO9nd2SNsn44bzDJS9EsHNR75SUyXu4plQfDwivcqgLEb3V52T0P247
         nzqw==
X-Forwarded-Encrypted: i=1; AL+hErHCiKkbg8Oz8yEQwaGual0HI5bm55qVUpMI3KDd2Rva2D3xcuAILChryZK7CkVI/RlkmNcncmw4sqtup8M=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uG/n+v63qWZrblXSBu0GEWFph4eEO9icnwRf2lm64oXk1U+RWXm
	Cg+Z6+6HMZwRUkoQCdlno4p3V3pWI3bkkMZ6n5Gp7y543B3AqVaUjGWK0y1k37K0NWQ=
X-Gm-Gg: AZFdTZcUzrrH5XxvNku+mvL8z5iaKUmZxkoRAXBdG912F3N7PUXp3/pOvDu+2AncT89
	/X85cNKKZ2tJsVgLY+tRO91UtLzZFwVVgTtKkU+vBkypFPioGiN0t88pRrxmUzbMkO/vg+43fFM
	K6oqVisvaQlW9UgijZ0fRIzCOtrIehIMEq3w8RMQqmPLNuGOI7lVQNAToEf3loC1ici54ytEbBY
	I4uvJ2P8qTWtbzLbaSyjfk+7gdy/udL1FQeHZURdzYxo1rcRw5FbT4mEEtXnGt1QeoU2G0o/JXe
	Zf7UKFvqYTpcFjTpPpMrUB6mQEhxwC+33zcGWC0pzuysw9hpf63I9R67FuAepl+OQ33Mx97edYS
	68r3XF2sRe/2o3YlE0ZalohZ0EhqIuxm87QNopQFlCOYvXFR7IythBzxXuTp5Q+xtnRL7E1rOnZ
	p4MYyrUPpJDskoQcUhsf5QxATNfBA6VOAy9l0K5Dv4pqrBrbdai8ILPAuy7bS9rvp1sK/GzD/ei
	02oVZXeYeWpzg95Ra/5ac1UfPwYMpnhXEcVGd4P2RbqbgpzZvKMtVxKcu+Tpf4TRElrEIIsg6DU
	+9BfF78C4ugZboTwEl90K7hBusbYWMoUDHMDMpJeswgbbDmNxspurdjuCpojgnI70AluceyR5B6
	4gq2i1+gWtFulq3/DR5Y2A6ozsNDzNObKdto=
X-Received: by 2002:a17:903:22c1:b0:2f7:1b8d:5775 with SMTP id d9443c01a7336-2f71b8d589bmr7725055ad.6.1797755914837;
        Sun, 20 Dec 2026 00:38:34 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15724895ad.33.2026.12.20.00.38.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:34 -0800 (PST)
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
Subject: [RFC PATCH net-next 3/7] net: ftgmac100: Serialize reset paths and handle reset failure safely
Date: Sun, 20 Dec 2026 08:38:28 +0000
Message-ID: <20261220083900.1-4-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083900.1-1-william@wkennington.com>
References: <20261220083900.1-1-william@wkennington.com>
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

Replace ftgmac100_reset()'s "lock the world" rtnl_lock() and
phydev->lock juggling with a dedicated priv->reset_lock ordered strictly
below rtnl_lock() and PHY/phylink locks:

  rtnl_lock() -> PHY/phylink locks -> priv->reset_lock
    -> mdio_lock / netif_addr_lock_bh() / __netif_tx_lock_bh()

This removes the AB-BA deadlock between phy_stop() and adjust_link, lets
ftgmac100_stop() synchronously cancel reset_task, executes
ftgmac100_set_ringparam() and ftgmac100_set_features() synchronously
with rollback (also fixing set_features reading stale netdev->features),
and quiesces IRQs, NAPI, TX, and set_rx_mode() across the 10-20 ms
Aspeed RMII SCU reset window.

When external or MAC reset fails, keep IRQs, NAPI, and data-path MMIO
quiesced, drop TX packets safely under __netif_tx_lock_bh(), and retry
via delayed_work with capped exponential backoff (1s..30s) rather than
re-enabling the device on wedged hardware.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 476 ++++++++++++++++-------
 1 file changed, 335 insertions(+), 141 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 8a7b6b2ea631f..b6d67466cf5c2 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -114,7 +114,9 @@ struct ftgmac100 {
 	struct device *dev;
 	struct ncsi_dev *ndev;
 	struct napi_struct napi;
-	struct work_struct reset_task;
+	struct delayed_work reset_task;
+	/* Serializes reset, open/stop, link updates, and config changes */
+	struct mutex reset_lock;
 	struct mii_bus *mii_bus;
 	struct clk *clk;
 
@@ -138,7 +140,15 @@ struct ftgmac100 {
 	bool aneg_pause;
 
 	/* Misc */
+	bool opened;
 	bool need_mac_restart;
+	bool resetting;
+	bool ext_reset_failed;
+	bool hw_quiesced;
+	unsigned int reset_retries;
+	atomic_t reset_pending;
+	bool rx_vlan;
+	bool new_rx_vlan;
 };
 
 static int ftgmac100_reset_mac(struct ftgmac100 *priv, u32 maccr)
@@ -164,31 +174,64 @@ static int ftgmac100_reset_mac(struct ftgmac100 *priv, u32 maccr)
 	return -EIO;
 }
 
+static void ftgmac100_schedule_reset(struct ftgmac100 *priv,
+				     unsigned long delay)
+{
+	atomic_set(&priv->reset_pending, 1);
+	mod_delayed_work(system_wq, &priv->reset_task, delay);
+}
+
+static int ftgmac100_pulse_reset_ctrl(struct ftgmac100 *priv)
+{
+	int err;
+
+	/* Skip external reset when no reset line exists or when this MAC hosts
+	 * an embedded MDIO bus sharing the MAC reset domain.
+	 */
+	if (!priv->rst || priv->mii_bus)
+		return 0;
+
+	/* Quiesce active DMA bursts and run a bounded MAC software reset
+	 * before asserting the external reset control (skip MAC MMIO if a
+	 * prior external reset left the block held in reset).
+	 */
+	if (!priv->ext_reset_failed) {
+		iowrite32(0, priv->base + FTGMAC100_OFFSET_MACCR);
+		ioread32(priv->base + FTGMAC100_OFFSET_MACCR);
+		ftgmac100_reset_mac(priv, 0);
+		usleep_range(100, 200);
+	}
+
+	err = reset_control_assert(priv->rst);
+	if (err) {
+		dev_err(priv->dev, "Failed to assert mac reset (%d)\n", err);
+		return err;
+	}
+	usleep_range(10000, 20000);
+	err = reset_control_deassert(priv->rst);
+	if (err) {
+		priv->ext_reset_failed = true;
+		dev_err(priv->dev, "Failed to deassert mac reset (%d)\n", err);
+		return err;
+	}
+
+	priv->ext_reset_failed = false;
+	return 0;
+}
+
 static int ftgmac100_reset_and_config_mac(struct ftgmac100 *priv)
 {
 	u32 maccr = 0;
 
-	/* Aspeed RMII needs SCU reset to clear status; skip when no reset
-	 * line exists or when this MAC hosts an embedded MDIO bus sharing
-	 * the MAC reset domain.
-	 */
-	if ((priv->quirks & FTGMAC100_QUIRK_RMII_RESET) &&
-	    priv->rst && !priv->mii_bus &&
-	    priv->netdev->phydev &&
-	    priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII) {
-		int err;
+	/* Aspeed RMII needs SCU reset to clear status */
+	if (priv->ext_reset_failed ||
+	    ((priv->quirks & FTGMAC100_QUIRK_RMII_RESET) &&
+	     priv->netdev->phydev &&
+	     priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII)) {
+		int err = ftgmac100_pulse_reset_ctrl(priv);
 
-		err = reset_control_assert(priv->rst);
-		if (err) {
-			dev_err(priv->dev, "Failed to reset mac (%d)\n", err);
-			return err;
-		}
-		usleep_range(10000, 20000);
-		err = reset_control_deassert(priv->rst);
-		if (err) {
-			dev_err(priv->dev, "Failed to deassert mac reset (%d)\n", err);
+		if (err)
 			return err;
-		}
 	}
 
 	switch (priv->cur_speed) {
@@ -267,14 +310,18 @@ static int ftgmac100_initial_mac(struct ftgmac100 *priv)
 
 static int ftgmac100_set_mac_addr(struct net_device *dev, void *p)
 {
+	struct ftgmac100 *priv = netdev_priv(dev);
 	int ret;
 
 	ret = eth_prepare_mac_addr_change(dev, p);
 	if (ret < 0)
 		return ret;
 
+	mutex_lock(&priv->reset_lock);
 	eth_commit_mac_addr_change(dev, p);
-	ftgmac100_write_mac_addr(netdev_priv(dev), dev->dev_addr);
+	if (!priv->hw_quiesced && !priv->ext_reset_failed)
+		ftgmac100_write_mac_addr(priv, dev->dev_addr);
+	mutex_unlock(&priv->reset_lock);
 
 	return 0;
 }
@@ -321,10 +368,6 @@ static void ftgmac100_init_hw(struct ftgmac100 *priv)
 	/* Write MAC address */
 	ftgmac100_write_mac_addr(priv, priv->netdev->dev_addr);
 
-	/* Write multicast filter */
-	iowrite32(priv->maht0, priv->base + FTGMAC100_OFFSET_MAHT0);
-	iowrite32(priv->maht1, priv->base + FTGMAC100_OFFSET_MAHT1);
-
 	/* Configure descriptor sizes and increase burst sizes according
 	 * to values in Aspeed SDK. The FIFO arbitration is enabled and
 	 * the thresholds set based on the recommended values in the
@@ -391,7 +434,7 @@ static void ftgmac100_start_hw(struct ftgmac100 *priv)
 		maccr |= FTGMAC100_MACCR_HT_MULTI_EN;
 
 	/* Vlan filtering enabled */
-	if (priv->netdev->features & NETIF_F_HW_VLAN_CTAG_RX)
+	if (priv->rx_vlan)
 		maccr |= FTGMAC100_MACCR_RM_VLAN;
 
 	/* Hit the HW */
@@ -401,6 +444,7 @@ static void ftgmac100_start_hw(struct ftgmac100 *priv)
 static void ftgmac100_stop_hw(struct ftgmac100 *priv)
 {
 	iowrite32(0, priv->base + FTGMAC100_OFFSET_MACCR);
+	ioread32(priv->base + FTGMAC100_OFFSET_MACCR);
 }
 
 static void ftgmac100_calc_mc_hash(struct ftgmac100 *priv)
@@ -424,14 +468,15 @@ static void ftgmac100_set_rx_mode(struct net_device *netdev)
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
 
-	/* Setup the hash filter */
-	ftgmac100_calc_mc_hash(priv);
-
-	/* Interface down ? that's all there is to do */
-	if (!netif_running(netdev))
+	/* Interface down or resetting? ftgmac100_init_all() will
+	 * recompute and program MAHT0/MAHT1 and MACCR before clearing
+	 * priv->resetting.
+	 */
+	if (priv->resetting || !netif_running(netdev))
 		return;
 
-	/* Update the HW */
+	/* Setup and update the hash filter */
+	ftgmac100_calc_mc_hash(priv);
 	iowrite32(priv->maht0, priv->base + FTGMAC100_OFFSET_MAHT0);
 	iowrite32(priv->maht1, priv->base + FTGMAC100_OFFSET_MAHT1);
 
@@ -590,8 +635,7 @@ static bool ftgmac100_rx_packet(struct ftgmac100 *priv, int *processed)
 	skb_put(skb, size);
 
 	/* Extract vlan tag */
-	if ((netdev->features & NETIF_F_HW_VLAN_CTAG_RX) &&
-	    (csum_vlan & FTGMAC100_RXDES1_VLANTAG_AVAIL))
+	if (priv->rx_vlan && (csum_vlan & FTGMAC100_RXDES1_VLANTAG_AVAIL))
 		__vlan_hwaccel_put_tag(skb, htons(ETH_P_8021Q),
 				       csum_vlan & 0xffff);
 
@@ -782,6 +826,10 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 	u32 f_ctl_stat, ctl_stat, csum_vlan;
 	dma_addr_t map;
 
+	/* Drop packets while hardware is quiesced after a failed MAC reset */
+	if (unlikely(priv->hw_quiesced))
+		goto drop;
+
 	/* Reject oversize packets */
 	if (unlikely(skb->len > MAX_PKT_SIZE)) {
 		if (net_ratelimit())
@@ -1172,6 +1220,8 @@ static int ftgmac100_mdiobus_write(struct mii_bus *bus, int phy_addr,
 	return -EIO;
 }
 
+static int __ftgmac100_reset(struct ftgmac100 *priv);
+
 static void ftgmac100_get_drvinfo(struct net_device *netdev,
 				  struct ethtool_drvinfo *info)
 {
@@ -1190,8 +1240,10 @@ ftgmac100_get_ringparam(struct net_device *netdev,
 	memset(ering, 0, sizeof(*ering));
 	ering->rx_max_pending = MAX_RX_QUEUE_ENTRIES;
 	ering->tx_max_pending = MAX_TX_QUEUE_ENTRIES;
+	mutex_lock(&priv->reset_lock);
 	ering->rx_pending = priv->rx_q_entries;
 	ering->tx_pending = priv->tx_q_entries;
+	mutex_unlock(&priv->reset_lock);
 }
 
 static int
@@ -1201,6 +1253,8 @@ ftgmac100_set_ringparam(struct net_device *netdev,
 			struct netlink_ext_ack *extack)
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
+	unsigned int old_rx, old_tx;
+	int err = 0;
 
 	if (ering->rx_pending > MAX_RX_QUEUE_ENTRIES ||
 	    ering->tx_pending > MAX_TX_QUEUE_ENTRIES ||
@@ -1211,12 +1265,21 @@ ftgmac100_set_ringparam(struct net_device *netdev,
 	    !is_power_of_2(ering->tx_pending))
 		return -EINVAL;
 
+	mutex_lock(&priv->reset_lock);
+	old_rx = priv->new_rx_q_entries;
+	old_tx = priv->new_tx_q_entries;
 	priv->new_rx_q_entries = ering->rx_pending;
 	priv->new_tx_q_entries = ering->tx_pending;
-	if (netif_running(netdev))
-		schedule_work(&priv->reset_task);
+	if (priv->opened) {
+		err = __ftgmac100_reset(priv);
+		if (err) {
+			priv->new_rx_q_entries = old_rx;
+			priv->new_tx_q_entries = old_tx;
+		}
+	}
+	mutex_unlock(&priv->reset_lock);
 
-	return 0;
+	return err;
 }
 
 static void ftgmac100_get_pauseparam(struct net_device *netdev,
@@ -1224,9 +1287,11 @@ static void ftgmac100_get_pauseparam(struct net_device *netdev,
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
 
+	mutex_lock(&priv->reset_lock);
 	pause->autoneg = priv->aneg_pause;
 	pause->tx_pause = priv->tx_pause;
 	pause->rx_pause = priv->rx_pause;
+	mutex_unlock(&priv->reset_lock);
 }
 
 static int ftgmac100_set_pauseparam(struct net_device *netdev,
@@ -1235,17 +1300,20 @@ static int ftgmac100_set_pauseparam(struct net_device *netdev,
 	struct ftgmac100 *priv = netdev_priv(netdev);
 	struct phy_device *phydev = netdev->phydev;
 
+	mutex_lock(&priv->reset_lock);
 	priv->aneg_pause = pause->autoneg;
 	priv->tx_pause = pause->tx_pause;
 	priv->rx_pause = pause->rx_pause;
+	mutex_unlock(&priv->reset_lock);
 
 	if (phydev)
 		phy_set_asym_pause(phydev, pause->rx_pause, pause->tx_pause);
 
-	if (netif_running(netdev)) {
-		if (!(phydev && priv->aneg_pause))
-			ftgmac100_config_pause(priv);
-	}
+	mutex_lock(&priv->reset_lock);
+	if (priv->opened && !priv->hw_quiesced && !priv->ext_reset_failed &&
+	    !(phydev && priv->aneg_pause))
+		ftgmac100_config_pause(priv);
+	mutex_unlock(&priv->reset_lock);
 
 	return 0;
 }
@@ -1291,7 +1359,7 @@ static irqreturn_t ftgmac100_interrupt(int irq, void *dev_id)
 				netdev_warn(netdev,
 					   "AHB bus error ! Resetting chip.\n");
 			iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
-			schedule_work(&priv->reset_task);
+			ftgmac100_schedule_reset(priv, 0);
 			return IRQ_HANDLED;
 		}
 
@@ -1343,12 +1411,20 @@ static int ftgmac100_poll(struct napi_struct *napi, int budget)
 	 * after an RX overflow
 	 */
 	if (budget && unlikely(priv->need_mac_restart)) {
-		ftgmac100_start_hw(priv);
+		bool restarted = false;
+
+		netif_addr_lock_bh(priv->netdev);
 		priv->need_mac_restart = false;
+		if (likely(!priv->resetting)) {
+			ftgmac100_start_hw(priv);
+			restarted = true;
+		}
+		netif_addr_unlock_bh(priv->netdev);
 
 		/* Re-enable "bad" interrupts */
-		iowrite32(FTGMAC100_INT_BAD,
-			  priv->base + FTGMAC100_OFFSET_IER);
+		if (restarted)
+			iowrite32(FTGMAC100_INT_BAD,
+				  priv->base + FTGMAC100_OFFSET_IER);
 	}
 
 	/* As long as we are waiting for transmit packets to be
@@ -1377,11 +1453,10 @@ static int ftgmac100_poll(struct napi_struct *napi, int budget)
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
@@ -1402,7 +1477,15 @@ static int ftgmac100_init_all(struct ftgmac100 *priv, bool ignore_alloc_err)
 	/* Reinit and restart HW */
 	ftgmac100_init_hw(priv);
 	ftgmac100_config_pause(priv);
+
+	netif_addr_lock_bh(priv->netdev);
+	priv->rx_vlan = priv->new_rx_vlan;
+	ftgmac100_calc_mc_hash(priv);
+	iowrite32(priv->maht0, priv->base + FTGMAC100_OFFSET_MAHT0);
+	iowrite32(priv->maht1, priv->base + FTGMAC100_OFFSET_MAHT1);
 	ftgmac100_start_hw(priv);
+	priv->resetting = false;
+	netif_addr_unlock_bh(priv->netdev);
 
 	/* Re-enable the device */
 	napi_enable(&priv->napi);
@@ -1414,59 +1497,118 @@ static int ftgmac100_init_all(struct ftgmac100 *priv, bool ignore_alloc_err)
 	return err;
 }
 
-static void ftgmac100_reset(struct ftgmac100 *priv)
+static int __ftgmac100_reset(struct ftgmac100 *priv)
 {
 	struct net_device *netdev = priv->netdev;
+	struct netdev_queue *txq = netdev_get_tx_queue(netdev, 0);
+	bool was_quiesced;
 	int err;
 
+	lockdep_assert_held(&priv->reset_lock);
+
+	/* Check if the interface is still up */
+	if (!priv->opened)
+		return 0;
+
 	netdev_dbg(netdev, "Resetting NIC...\n");
 
-	/* Lock the world */
-	rtnl_lock();
-	if (netdev->phydev)
-		mutex_lock(&netdev->phydev->lock);
+	was_quiesced = priv->hw_quiesced;
+
+	/* Block concurrent set_rx_mode() during reset */
+	netif_addr_lock_bh(netdev);
+	priv->resetting = true;
+	netif_addr_unlock_bh(netdev);
+
+	netif_trans_update(netdev);
+	if (!was_quiesced) {
+		/* Quiesce hardirqs, NAPI, and TX, then wait out any in-flight
+		 * ftgmac100_poll() between napi_complete_done() and its
+		 * trailing IER write before touching MMIO or external reset.
+		 */
+		disable_irq(netdev->irq);
+		napi_disable(&priv->napi);
+		netif_tx_disable(netdev);
+		synchronize_net();
+	} else {
+		/* Drain any in-flight hard_start_xmit() drop path */
+		netif_tx_disable(netdev);
+	}
+
 	if (priv->mii_bus)
 		mutex_lock(&priv->mii_bus->mdio_lock);
 
+	if (!was_quiesced) {
+		/* Mask and flush IER and stop MAC before reset */
+		iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
+		ioread32(priv->base + FTGMAC100_OFFSET_IER);
+		priv->need_mac_restart = false;
+		ftgmac100_stop_hw(priv);
+	}
 
-	/* Check if the interface is still up */
-	if (!netif_running(netdev))
-		goto bail;
+	err = ftgmac100_reset_and_config_mac(priv);
 
-	/* Stop the network stack */
-	netif_trans_update(netdev);
-	napi_disable(&priv->napi);
-	netif_tx_disable(netdev);
+	if (priv->mii_bus)
+		mutex_unlock(&priv->mii_bus->mdio_lock);
+
+	/* Free all rx and tx buffers (host memory only) */
+	ftgmac100_free_buffers(priv);
 
-	/* Stop and reset the MAC */
-	ftgmac100_stop_hw(priv);
-	err = ftgmac100_reset_and_config_mac(priv);
 	if (err) {
-		/* Not much we can do ... it might come back... */
-		netdev_err(netdev, "attempting to continue...\n");
+		unsigned long delay = HZ << min_t(unsigned int,
+						  priv->reset_retries, 5);
+
+		/* Keep IRQ, NAPI, and data-path MMIO disabled; drop TX in
+		 * hard_start_xmit() while quiesced so dev_watchdog() does not
+		 * fire continuously, and retry with capped exponential backoff.
+		 */
+		if (net_ratelimit())
+			netdev_err(netdev,
+				   "MAC reset failed (%d), quiescing device\n",
+				   err);
+		__netif_tx_lock_bh(txq);
+		priv->hw_quiesced = true;
+		netif_wake_queue(netdev);
+		__netif_tx_unlock_bh(txq);
+		/* Only driver-owned (PHY-less) links mutate carrier here;
+		 * phylib owns carrier whenever netdev->phydev is attached.
+		 */
+		if (!netdev->phydev)
+			netif_carrier_off(netdev);
+		if (priv->reset_retries < 5)
+			priv->reset_retries++;
+		ftgmac100_schedule_reset(priv, min(delay, 30UL * HZ));
+		return err;
 	}
 
-	/* Free all rx and tx buffers */
-	ftgmac100_free_buffers(priv);
+	priv->reset_retries = 0;
+	atomic_set(&priv->reset_pending, 0);
+	cancel_delayed_work(&priv->reset_task);
+	__netif_tx_lock_bh(txq);
+	priv->hw_quiesced = false;
+	__netif_tx_unlock_bh(txq);
 
 	/* Setup everything again and restart chip */
 	ftgmac100_init_all(priv, true);
+	enable_irq(netdev->irq);
+	if (was_quiesced && !netdev->phydev) {
+		netif_tx_lock_bh(netdev);
+		netif_carrier_on(netdev);
+		netif_tx_unlock_bh(netdev);
+	}
 
 	netdev_dbg(netdev, "Reset done !\n");
-bail:
-	if (priv->mii_bus)
-		mutex_unlock(&priv->mii_bus->mdio_lock);
-	if (netdev->phydev)
-		mutex_unlock(&netdev->phydev->lock);
-	rtnl_unlock();
+	return 0;
 }
 
 static void ftgmac100_reset_task(struct work_struct *work)
 {
 	struct ftgmac100 *priv = container_of(work, struct ftgmac100,
-					      reset_task);
+					      reset_task.work);
 
-	ftgmac100_reset(priv);
+	mutex_lock(&priv->reset_lock);
+	if (atomic_xchg(&priv->reset_pending, 0))
+		__ftgmac100_reset(priv);
+	mutex_unlock(&priv->reset_lock);
 }
 
 static void ftgmac100_adjust_link(struct net_device *netdev)
@@ -1476,12 +1618,21 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
 	bool tx_pause, rx_pause;
 	int new_speed;
 
+	/* If phylib turned carrier off while phydev->link is still set
+	 * (e.g. phy_start_cable_test() -> phy_link_down()), leave cached
+	 * link state untouched and avoid resetting the MAC.
+	 */
+	if (phydev->link && !netif_carrier_ok(netdev))
+		return;
+
 	/* We store "no link" as speed 0 */
 	if (!phydev->link)
 		new_speed = 0;
 	else
 		new_speed = phydev->speed;
 
+	mutex_lock(&priv->reset_lock);
+
 	/* Grab pause settings from PHY if configured to do so */
 	if (priv->aneg_pause) {
 		rx_pause = tx_pause = phydev->pause;
@@ -1493,11 +1644,14 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
 	}
 
 	/* Link hasn't changed, do nothing */
-	if (phydev->speed == priv->cur_speed &&
+	if (!priv->hw_quiesced &&
+	    new_speed == priv->cur_speed &&
 	    phydev->duplex == priv->cur_duplex &&
 	    rx_pause == priv->rx_pause &&
-	    tx_pause == priv->tx_pause)
+	    tx_pause == priv->tx_pause) {
+		mutex_unlock(&priv->reset_lock);
 		return;
+	}
 
 	/* Print status if we have a link or we had one and just lost it,
 	 * don't print otherwise.
@@ -1511,23 +1665,13 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
 	priv->tx_pause = tx_pause;
 
 	/* Link is down, do nothing else */
-	if (!new_speed)
+	if (!new_speed) {
+		mutex_unlock(&priv->reset_lock);
 		return;
+	}
 
-	/* Disable all interrupts */
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
-
-	/* Release phy lock to allow ftgmac100_reset to acquire it, keeping lock
-	 * order consistent to prevent dead lock.
-	 */
-	if (netdev->phydev)
-		mutex_unlock(&netdev->phydev->lock);
-
-	ftgmac100_reset(priv);
-
-	if (netdev->phydev)
-		mutex_lock(&netdev->phydev->lock);
-
+	__ftgmac100_reset(priv);
+	mutex_unlock(&priv->reset_lock);
 }
 
 static int ftgmac100_mii_probe(struct net_device *netdev)
@@ -1595,6 +1739,47 @@ static int ftgmac100_mii_probe(struct net_device *netdev)
 	return 0;
 }
 
+static void ftgmac100_teardown(struct ftgmac100 *priv)
+{
+	struct net_device *netdev = priv->netdev;
+
+	mutex_lock(&priv->reset_lock);
+	priv->opened = false;
+
+	netif_addr_lock_bh(netdev);
+	priv->resetting = true;
+	netif_addr_unlock_bh(netdev);
+
+	free_irq(netdev->irq, netdev);
+	if (!priv->hw_quiesced)
+		napi_disable(&priv->napi);
+	netif_napi_del(&priv->napi);
+	netif_tx_disable(netdev);
+	priv->need_mac_restart = false;
+
+	/* disable and flush all interrupts before stopping MAC */
+	if (!priv->hw_quiesced && !priv->ext_reset_failed) {
+		iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
+		ioread32(priv->base + FTGMAC100_OFFSET_IER);
+		if (priv->mii_bus)
+			mutex_lock(&priv->mii_bus->mdio_lock);
+		ftgmac100_stop_hw(priv);
+		ftgmac100_reset_mac(priv, 0);
+		if (netdev->addr_assign_type != NET_ADDR_RANDOM)
+			ftgmac100_write_mac_addr(priv, netdev->dev_addr);
+		if (priv->mii_bus)
+			mutex_unlock(&priv->mii_bus->mdio_lock);
+	}
+	priv->hw_quiesced = false;
+	priv->reset_retries = 0;
+	atomic_set(&priv->reset_pending, 0);
+	ftgmac100_free_buffers(priv);
+	ftgmac100_free_rings(priv);
+	mutex_unlock(&priv->reset_lock);
+
+	cancel_delayed_work_sync(&priv->reset_task);
+}
+
 static int ftgmac100_open(struct net_device *netdev)
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
@@ -1603,10 +1788,17 @@ static int ftgmac100_open(struct net_device *netdev)
 	if (priv->use_ncsi && !priv->ndev)
 		return -ENODEV;
 
+	mutex_lock(&priv->reset_lock);
+
+	netif_addr_lock_bh(netdev);
+	priv->resetting = true;
+	netif_addr_unlock_bh(netdev);
+
 	/* Allocate ring buffers  */
 	err = ftgmac100_alloc_rings(priv);
 	if (err) {
 		netdev_err(netdev, "Failed to allocate descriptors\n");
+		mutex_unlock(&priv->reset_lock);
 		return err;
 	}
 
@@ -1625,9 +1817,16 @@ static int ftgmac100_open(struct net_device *netdev)
 	}
 
 	/* Reset the hardware */
+	if (priv->mii_bus)
+		mutex_lock(&priv->mii_bus->mdio_lock);
 	err = ftgmac100_reset_and_config_mac(priv);
+	if (priv->mii_bus)
+		mutex_unlock(&priv->mii_bus->mdio_lock);
 	if (err)
 		goto err_hw;
+	priv->hw_quiesced = false;
+	priv->reset_retries = 0;
+	atomic_set(&priv->reset_pending, 0);
 
 	/* Initialize NAPI */
 	netif_napi_add(netdev, &priv->napi, ftgmac100_poll);
@@ -1645,15 +1844,16 @@ static int ftgmac100_open(struct net_device *netdev)
 		netdev_err(netdev, "Failed to allocate packet buffers\n");
 		goto err_alloc;
 	}
+	priv->opened = true;
+	if (!netdev->phydev || priv->use_ncsi)
+		netif_carrier_on(netdev);
+	mutex_unlock(&priv->reset_lock);
 
 	if (netdev->phydev) {
 		/* If we have a PHY, start polling */
 		phy_start(netdev->phydev);
 	}
 	if (priv->use_ncsi) {
-		/* If using NC-SI, set our carrier on and start the stack */
-		netif_carrier_on(netdev);
-
 		/* Start the NCSI device */
 		err = ncsi_start_dev(priv->ndev);
 		if (err)
@@ -1663,18 +1863,20 @@ static int ftgmac100_open(struct net_device *netdev)
 	return 0;
 
 err_ncsi:
-	phy_stop(netdev->phydev);
+	if (netdev->phydev)
+		phy_stop(netdev->phydev);
+	ftgmac100_teardown(priv);
 	netif_carrier_off(netdev);
-	napi_disable(&priv->napi);
-	netif_stop_queue(netdev);
+	return err;
+
 err_alloc:
-	ftgmac100_free_buffers(priv);
 	free_irq(netdev->irq, netdev);
+	ftgmac100_free_buffers(priv);
 err_irq:
 	netif_napi_del(&priv->napi);
 err_hw:
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
 	ftgmac100_free_rings(priv);
+	mutex_unlock(&priv->reset_lock);
 	return err;
 }
 
@@ -1682,29 +1884,15 @@ static int ftgmac100_stop(struct net_device *netdev)
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
 
-	/* Note about the reset task: We are called with the rtnl lock
-	 * held, so we are synchronized against the core of the reset
-	 * task. We must not try to synchronously cancel it otherwise
-	 * we can deadlock. But since it will test for netif_running()
-	 * which has already been cleared by the net core, we don't
-	 * anything special to do.
-	 */
-
-	/* disable all interrupts */
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
-
-	netif_stop_queue(netdev);
-	napi_disable(&priv->napi);
-	netif_napi_del(&priv->napi);
-	if (netdev->phydev)
-		phy_stop(netdev->phydev);
 	if (priv->ndev)
 		ncsi_stop_dev(priv->ndev);
+	if (netdev->phydev)
+		phy_stop(netdev->phydev);
 
-	ftgmac100_stop_hw(priv);
-	free_irq(netdev->irq, netdev);
-	ftgmac100_free_buffers(priv);
-	ftgmac100_free_rings(priv);
+	ftgmac100_teardown(priv);
+
+	if (!netdev->phydev || priv->use_ncsi)
+		netif_carrier_off(netdev);
 
 	return 0;
 }
@@ -1713,11 +1901,8 @@ static void ftgmac100_tx_timeout(struct net_device *netdev, unsigned int txqueue
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
 
-	/* Disable all interrupts */
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
-
 	/* Do the reset outside of interrupt context */
-	schedule_work(&priv->reset_task);
+	ftgmac100_schedule_reset(priv, 0);
 }
 
 static int ftgmac100_set_features(struct net_device *netdev,
@@ -1725,23 +1910,27 @@ static int ftgmac100_set_features(struct net_device *netdev,
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
 	netdev_features_t changed = netdev->features ^ features;
+	int err = 0;
 
-	if (!netif_running(netdev))
-		return 0;
-
-	/* Update the vlan filtering bit */
 	if (changed & NETIF_F_HW_VLAN_CTAG_RX) {
-		u32 maccr;
-
-		maccr = ioread32(priv->base + FTGMAC100_OFFSET_MACCR);
-		if (priv->netdev->features & NETIF_F_HW_VLAN_CTAG_RX)
-			maccr |= FTGMAC100_MACCR_RM_VLAN;
-		else
-			maccr &= ~FTGMAC100_MACCR_RM_VLAN;
-		iowrite32(maccr, priv->base + FTGMAC100_OFFSET_MACCR);
+		bool old_rx_vlan;
+
+		mutex_lock(&priv->reset_lock);
+		old_rx_vlan = priv->new_rx_vlan;
+		priv->new_rx_vlan = !!(features & NETIF_F_HW_VLAN_CTAG_RX);
+		if (priv->opened) {
+			err = __ftgmac100_reset(priv);
+			if (err)
+				priv->new_rx_vlan = old_rx_vlan;
+		} else {
+			netif_addr_lock_bh(netdev);
+			priv->rx_vlan = priv->new_rx_vlan;
+			netif_addr_unlock_bh(netdev);
+		}
+		mutex_unlock(&priv->reset_lock);
 	}
 
-	return 0;
+	return err;
 }
 
 static const struct net_device_ops ftgmac100_netdev_ops = {
@@ -2018,7 +2207,8 @@ static int ftgmac100_probe(struct platform_device *pdev)
 	priv->netdev = netdev;
 	priv->dev = &pdev->dev;
 	priv->quirks = quirks;
-	INIT_WORK(&priv->reset_task, ftgmac100_reset_task);
+	INIT_DELAYED_WORK(&priv->reset_task, ftgmac100_reset_task);
+	mutex_init(&priv->reset_lock);
 
 	/* map io memory */
 	priv->res = devm_request_mem_region(&pdev->dev,
@@ -2079,6 +2269,8 @@ static int ftgmac100_probe(struct platform_device *pdev)
 			goto err;
 	}
 
+	priv->resetting = true;
+
 	/* Default ring sizes */
 	priv->rx_q_entries = priv->new_rx_q_entries = DEF_RX_QUEUE_ENTRIES;
 	priv->tx_q_entries = priv->new_tx_q_entries = DEF_TX_QUEUE_ENTRIES;
@@ -2102,6 +2294,8 @@ static int ftgmac100_probe(struct platform_device *pdev)
 	if (np && of_get_property(np, "no-hw-checksum", NULL))
 		netdev->hw_features &= ~(NETIF_F_HW_CSUM | NETIF_F_RXCSUM);
 	netdev->features |= netdev->hw_features;
+	priv->rx_vlan = !!(netdev->features & NETIF_F_HW_VLAN_CTAG_RX);
+	priv->new_rx_vlan = priv->rx_vlan;
 
 	/* register network device */
 	err = register_netdev(netdev);
@@ -2147,7 +2341,7 @@ static void ftgmac100_remove(struct platform_device *pdev)
 	/* There's a small chance the reset task will have been re-queued,
 	 * during stop, make sure it's gone before we free the structure.
 	 */
-	cancel_work_sync(&priv->reset_task);
+	cancel_delayed_work_sync(&priv->reset_task);
 
 	ftgmac100_phy_disconnect(netdev);
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog


