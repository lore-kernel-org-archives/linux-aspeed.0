Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC5D606A32E
	for <linux-aspeed@archiver.kernel.org>; Fri, 18 Dec 2026 08:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Lpk8N5jZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrM3Y3Pt3z3brv;
	Fri, 18 Dec 2026 19:57:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797584233;
	cv=none; b=OrGrZIpPxrhmRZ6soy5TfgXhVrwcMKoTyUT2EUYRwzFouHqanxT1sS9VXxA6qNIq8az6jpJkc5A/WFOqTvGFOy0VL2rWkWfqE/h2VrCH60OPjsaukHNwbadPClr4otw6vI69HYY1dQMm6suF/YhhbG3umds52SUGgORCq5NjlMywD4tbmXfChm7aGM8oPyNWF1/kMc3WC8q56hdPCjJv+PuxT7yFyabLF4JYgTtpN6uTaibt+XUVFZvx55V9qjDYyStWOVtdUIGx/p6HjhsGaizEsLP8KPnPNQFTgAawivW9W2IA/q5oX4B6FjcGeR8Hi0nrrYJbTmAgtSu+iAK34g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797584233; c=relaxed/relaxed;
	bh=Nasf6ENlQl0cVZ2LpxEDuphijLpteyCCxbSVmbXqzbU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=RuBKGsinJpP5M6NHIBBfpFHr4hRoreuthOR4jfxzigUueY8PMfhPmUaBDI5Of/nBb1u6JtRnbJxdFIVrAr1XGlAFBk0xmifm9EE/EJFhDQgkK/4bO0KLcc/OQlp+EK5odS/ADqYn/xScRB/PUqP4NM135dcSKYg0JFvDXV/pjxUUdWp71Iae9YSMCoRTOUwKk+EJYSTvzPQzKP4GAeaAat37312TY064K5YyanVIwB2Yg+o7nr59jh4wK2OMUGnJTYWpIjmqdfn3EZA9ouwvvFK3I0cS9F1941v/7KRdtjhhFfk1yeUuMWFqzALoHn9JsVvynpVm8WhjNzgQAGU+sw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Lpk8N5jZ; dkim-atps=neutral; spf=pass (client-ip=209.85.215.176; helo=mail-pg1-f176.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Lpk8N5jZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.215.176; helo=mail-pg1-f176.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrM3X2WKGz3bcy
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 19:57:12 +1100 (AEDT)
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cc751eddf25so1296860a12.3
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 00:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584225; x=1798189025; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nasf6ENlQl0cVZ2LpxEDuphijLpteyCCxbSVmbXqzbU=;
        b=Lpk8N5jZW2GisTKu7ecxWkGkaClQK39rXym/U3NrGY0P5Qj6kdHQktfNHvumRL0Ze8
         mmaKbUCkF/z9jY4IJLfXmZm7FVckUdIqD6fIF14BCJBhJ0dcPcEVw1j1VLHi7o+LeX3W
         mUSf8UFwvcKQc2dqRu/WrzgJFrvUfGqAoLuRvVFJfVebgf92b7b7VQeFMnBHIaD0m2pg
         UHqnu3h8lM/uHD9WIJzO5ZYHmwL6qNjRvlTcT9DdhIz/8FpLWVjBjIZh3o24CnLuVZJW
         NJ8zYZ9IS67Yx2PZQBwLtAy+PWHo9t+nlUn50NyPSfGPBcZWgGwTLAWBE400xWK4kCb/
         lyDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584225; x=1798189025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nasf6ENlQl0cVZ2LpxEDuphijLpteyCCxbSVmbXqzbU=;
        b=zfoXozT/VCqEZaKaZo+F0IrmjVs4vA1zu/mHwzRkkxLj/CqsKuQMUYoNsbrDULpZGi
         eUGYVKW+JF6ZVZff+B6XVfDqs948EfEEcASElkPz5lWg0gjRvo/TN7dD+W4R2AJ9dmAc
         mVC9RAoDNq07wlXYBHgMYy5r4qFEHtwQs4C3zvcQFajwU1iF4qCpSsXtjDCQSnDTC7Cy
         OiXzDvFKdaZsVSfah41yHKjVvx4Y5o/oRSlyyfeqVKcN2dFkDDmTwMG4rs+kICc0PJL1
         2qUNTkZ70WzFl1fo6CklIJi/+M6YzxajMyLolF08wfLiLW9/6JDfEfaYkBeNNumkPB4m
         SUdA==
X-Forwarded-Encrypted: i=1; AL+hErHQjSdU2U3vNBAMJL4g9A/Ck/zilNfDobWRe1OhHH8/1xXAzCOoP3jvbeWV6BHf79NvKDAkipgj1C6vZxE=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uG7AzP1hW6Y5QSjYt6eO07H/UaI6+i4mOUtAddl7vHkYuQKSBuK
	3yZlevvilgb6uZQPaiXzRQVPqvM2DJcU1HOHAq+09d/ikfK1XE+HAAhPvZ4NEvYtaC0=
X-Gm-Gg: AZFdTZcKM66OROJnCcBOgGwl60S0ZHGEqutabUQGEtda6qT2VBMC7fYlFQ9LTCE9tsp
	0rYUktJeqB/Fwjq/q6FLWw6pF0HyMMo9rg3uL0SQIJOjApmPW/nV2RsvFIutiagVUTHudlfLtQf
	kpD9TtVqeW4SHZ5IZgxebVYIXMMbJ2wBcwXSnCVK/xXmjzDYHocqfzovImpARLygB0w5pIAaNim
	N9dSTElOo2phpbekiik2mrOpCFM9MujGZ3zycBU6lNyrV9Gj0C+skdbrCCD4RZ5InJFtqYjSmsc
	6en/Ufb/AT2ADjrKSh9U0ZCMHInHLFj/a9Wsgti5OmUvOMRiU2K4Vd3/lvxP+28mlbhQoyf9k9P
	UwfjUzS6VTWVyrhkNDnOFhZCAn9ihmGGtW1dnJc/TncOgjrcsttGYHgeWqDOjAh94NlMVE7yFVK
	9RzxXKs0f1gcSWxhdFC8xEg8KyD2Tqwc4Gt0XqWy0T5mYXKwBUeynOHUUhvJReIOuBFW8f6v1B9
	0rh3F5qcvWb9h1WwP3UGbpKHZLGAS8X9U+c4O+2UxRxsYD/n9CNBXII62/xSv8IhBGnTaKGxDap
	V5hHnV0BN/sVPC3cYegwLyhRpNrk5+Cpv9R8pwuNV+b9bBH4tM1HfON516xotmISHJFVXQC7fyi
	2czOD9ZcFohbuT7GXKPr7cKwn6SQ1aKhJ5a+LHwqgn99YgEn4OgklyGya
X-Received: by 2002:a05:6a20:748e:b0:424:f464:c4c3 with SMTP id adf61e73a8af0-42b453d4281mr1479403637.30.1797584224747;
        Fri, 18 Dec 2026 00:57:04 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:04 -0800 (PST)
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
Subject: [PATCH net 10/13] net: ftgmac100: Fix rtnl_lock deadlock and serialize reset paths
Date: Fri, 18 Dec 2026 08:56:53 +0000
Message-ID: <20261218085656.3904602-11-william@wkennington.com>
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

Commit 1baf2e50e48f ("drivers/net/ftgmac100: fix DHCP potential failure
with systemd") changed ftgmac100_adjust_link() to unlock caller-owned
netdev->phydev->lock and call ftgmac100_reset() synchronously. Because
ftgmac100_reset() acquires rtnl_lock(), this causes AB-BA deadlocks
between ftgmac100_stop()/phy_stop() and ftgmac100_adjust_link() as well
as recursive rtnl_lock() self-deadlocks, while unlocking phydev->lock
violates phylib locking invariants. In addition, ftgmac100_set_rx_mode()
runs under netif_addr_lock_bh() without rtnl_lock() and could write
MAHT0/MAHT1 and call ftgmac100_start_hw() during reset or teardown,
while ftgmac100_set_features() performed an unsynchronized MACCR RMW
reading stale pre-commit netdev->features and racing with RX NAPI.

Replace rtnl_lock() in ftgmac100_reset() with a dedicated
priv->reset_lock mutex and priv->opened flag using the strict acyclic
lock order rtnl_lock -> phydev->lock -> priv->reset_lock ->
priv->mii_bus->mdio_lock -> netif_addr_lock_bh, and serialize all
MACCR/rx_mode/RX-VLAN updates atomically:
- Acquire phydev->lock before priv->reset_lock in ftgmac100_reset(),
  and acquire priv->reset_lock inside ftgmac100_adjust_link() while
  keeping phydev->lock held.
- Stop the PHY before shared ftgmac100_teardown() (also reused by
  open()'s err_ncsi unwind), cancel_work_sync() after releasing
  priv->reset_lock, and stop NC-SI after ftgmac100_teardown() once
  IRQs and NAPI are quiesced.
- Track inactive/resetting state with priv->resetting and active vs
  requested RX VLAN strip state with priv->rx_vlan and
  priv->new_rx_vlan under netif_addr_lock_bh(); apply MAHT0/MAHT1,
  priv->rx_vlan, and ftgmac100_start_hw() atomically in
  ftgmac100_init_all(), gate ftgmac100_rx_packet() VLAN extraction on
  priv->rx_vlan, apply running NETIF_F_HW_VLAN_CTAG_RX updates via
  ftgmac100_reset(), and serialize ftgmac100_poll()'s need_mac_restart
  restart under netif_addr_lock_bh().
- Serialize ftgmac100_open(), ringparam/pauseparam getters and setters,
  and ftgmac100_set_mac_addr() with priv->reset_lock.

Fixes: 1baf2e50e48f ("drivers/net/ftgmac100: fix DHCP potential failure with systemd")
Fixes: f48b3c0d5b6a ("ftgmac100: Add ndo_set_rx_mode() and support for multicast & promisc")
Fixes: 0fb9968876c3 ("ftgmac100: Add vlan HW offload")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 252 +++++++++++++----------
 1 file changed, 148 insertions(+), 104 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 870fcf8f564d1..d6a116fac5e70 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -110,6 +110,8 @@ struct ftgmac100 {
 	struct ncsi_dev *ndev;
 	struct napi_struct napi;
 	struct work_struct reset_task;
+	/* Serializes reset, open/stop, link updates, and config changes */
+	struct mutex reset_lock;
 	struct mii_bus *mii_bus;
 	struct clk *clk;
 
@@ -133,7 +135,11 @@ struct ftgmac100 {
 	bool aneg_pause;
 
 	/* Misc */
+	bool opened;
 	bool need_mac_restart;
+	bool resetting;
+	bool rx_vlan;
+	bool new_rx_vlan;
 	bool is_aspeed;
 };
 
@@ -255,14 +261,17 @@ static int ftgmac100_initial_mac(struct ftgmac100 *priv)
 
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
+	ftgmac100_write_mac_addr(priv, dev->dev_addr);
+	mutex_unlock(&priv->reset_lock);
 
 	return 0;
 }
@@ -309,10 +318,6 @@ static void ftgmac100_init_hw(struct ftgmac100 *priv)
 	/* Write MAC address */
 	ftgmac100_write_mac_addr(priv, priv->netdev->dev_addr);
 
-	/* Write multicast filter */
-	iowrite32(priv->maht0, priv->base + FTGMAC100_OFFSET_MAHT0);
-	iowrite32(priv->maht1, priv->base + FTGMAC100_OFFSET_MAHT1);
-
 	/* Configure descriptor sizes and increase burst sizes according
 	 * to values in Aspeed SDK. The FIFO arbitration is enabled and
 	 * the thresholds set based on the recommended values in the
@@ -379,7 +384,7 @@ static void ftgmac100_start_hw(struct ftgmac100 *priv)
 		maccr |= FTGMAC100_MACCR_HT_MULTI_EN;
 
 	/* Vlan filtering enabled */
-	if (priv->netdev->features & NETIF_F_HW_VLAN_CTAG_RX)
+	if (priv->rx_vlan)
 		maccr |= FTGMAC100_MACCR_RM_VLAN;
 
 	/* Hit the HW */
@@ -413,14 +418,15 @@ static void ftgmac100_set_rx_mode(struct net_device *netdev)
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
 
@@ -579,8 +585,7 @@ static bool ftgmac100_rx_packet(struct ftgmac100 *priv, int *processed)
 	skb_put(skb, size);
 
 	/* Extract vlan tag */
-	if ((netdev->features & NETIF_F_HW_VLAN_CTAG_RX) &&
-	    (csum_vlan & FTGMAC100_RXDES1_VLANTAG_AVAIL))
+	if (priv->rx_vlan && (csum_vlan & FTGMAC100_RXDES1_VLANTAG_AVAIL))
 		__vlan_hwaccel_put_tag(skb, htons(ETH_P_8021Q),
 				       csum_vlan & 0xffff);
 
@@ -1179,8 +1184,10 @@ ftgmac100_get_ringparam(struct net_device *netdev,
 	memset(ering, 0, sizeof(*ering));
 	ering->rx_max_pending = MAX_RX_QUEUE_ENTRIES;
 	ering->tx_max_pending = MAX_TX_QUEUE_ENTRIES;
+	mutex_lock(&priv->reset_lock);
 	ering->rx_pending = priv->rx_q_entries;
 	ering->tx_pending = priv->tx_q_entries;
+	mutex_unlock(&priv->reset_lock);
 }
 
 static int
@@ -1200,8 +1207,10 @@ ftgmac100_set_ringparam(struct net_device *netdev,
 	    !is_power_of_2(ering->tx_pending))
 		return -EINVAL;
 
+	mutex_lock(&priv->reset_lock);
 	priv->new_rx_q_entries = ering->rx_pending;
 	priv->new_tx_q_entries = ering->tx_pending;
+	mutex_unlock(&priv->reset_lock);
 	if (netif_running(netdev))
 		schedule_work(&priv->reset_task);
 
@@ -1213,9 +1222,11 @@ static void ftgmac100_get_pauseparam(struct net_device *netdev,
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
 
+	mutex_lock(&priv->reset_lock);
 	pause->autoneg = priv->aneg_pause;
 	pause->tx_pause = priv->tx_pause;
 	pause->rx_pause = priv->rx_pause;
+	mutex_unlock(&priv->reset_lock);
 }
 
 static int ftgmac100_set_pauseparam(struct net_device *netdev,
@@ -1224,17 +1235,19 @@ static int ftgmac100_set_pauseparam(struct net_device *netdev,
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
+	if (priv->opened && !(phydev && priv->aneg_pause))
+		ftgmac100_config_pause(priv);
+	mutex_unlock(&priv->reset_lock);
 
 	return 0;
 }
@@ -1332,12 +1345,20 @@ static int ftgmac100_poll(struct napi_struct *napi, int budget)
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
@@ -1390,7 +1411,15 @@ static int ftgmac100_init_all(struct ftgmac100 *priv, bool ignore_alloc_err)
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
@@ -1402,24 +1431,26 @@ static int ftgmac100_init_all(struct ftgmac100 *priv, bool ignore_alloc_err)
 	return err;
 }
 
-static void ftgmac100_reset(struct ftgmac100 *priv)
+static void __ftgmac100_reset(struct ftgmac100 *priv)
 {
 	struct net_device *netdev = priv->netdev;
 	int err;
 
+	lockdep_assert_held(&priv->reset_lock);
+
+	/* Check if the interface is still up */
+	if (!priv->opened)
+		return;
+
 	netdev_dbg(netdev, "Resetting NIC...\n");
 
-	/* Lock the world */
-	rtnl_lock();
-	if (netdev->phydev)
-		mutex_lock(&netdev->phydev->lock);
 	if (priv->mii_bus)
 		mutex_lock(&priv->mii_bus->mdio_lock);
 
-
-	/* Check if the interface is still up */
-	if (!netif_running(netdev))
-		goto bail;
+	/* Block concurrent set_rx_mode() during reset */
+	netif_addr_lock_bh(netdev);
+	priv->resetting = true;
+	netif_addr_unlock_bh(netdev);
 
 	/* Quiesce hardirqs first, then NAPI and TX */
 	disable_irq(netdev->irq);
@@ -1449,12 +1480,21 @@ static void ftgmac100_reset(struct ftgmac100 *priv)
 	enable_irq(netdev->irq);
 
 	netdev_dbg(netdev, "Reset done !\n");
-bail:
 	if (priv->mii_bus)
 		mutex_unlock(&priv->mii_bus->mdio_lock);
+}
+
+static void ftgmac100_reset(struct ftgmac100 *priv)
+{
+	struct net_device *netdev = priv->netdev;
+
+	if (netdev->phydev)
+		mutex_lock(&netdev->phydev->lock);
+	mutex_lock(&priv->reset_lock);
+	__ftgmac100_reset(priv);
+	mutex_unlock(&priv->reset_lock);
 	if (netdev->phydev)
 		mutex_unlock(&netdev->phydev->lock);
-	rtnl_unlock();
 }
 
 static void ftgmac100_reset_task(struct work_struct *work)
@@ -1478,6 +1518,8 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
 	else
 		new_speed = phydev->speed;
 
+	mutex_lock(&priv->reset_lock);
+
 	/* Grab pause settings from PHY if configured to do so */
 	if (priv->aneg_pause) {
 		rx_pause = tx_pause = phydev->pause;
@@ -1492,8 +1534,10 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
 	if (phydev->speed == priv->cur_speed &&
 	    phydev->duplex == priv->cur_duplex &&
 	    rx_pause == priv->rx_pause &&
-	    tx_pause == priv->tx_pause)
+	    tx_pause == priv->tx_pause) {
+		mutex_unlock(&priv->reset_lock);
 		return;
+	}
 
 	/* Print status if we have a link or we had one and just lost it,
 	 * don't print otherwise.
@@ -1507,20 +1551,13 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
 	priv->tx_pause = tx_pause;
 
 	/* Link is down, do nothing else */
-	if (!new_speed)
+	if (!new_speed) {
+		mutex_unlock(&priv->reset_lock);
 		return;
+	}
 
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
@@ -1587,15 +1624,57 @@ static int ftgmac100_mii_probe(struct net_device *netdev)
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
+	napi_disable(&priv->napi);
+	netif_napi_del(&priv->napi);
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
+	ftgmac100_free_buffers(priv);
+	ftgmac100_free_rings(priv);
+	mutex_unlock(&priv->reset_lock);
+
+	cancel_work_sync(&priv->reset_task);
+}
+
 static int ftgmac100_open(struct net_device *netdev)
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
 	int err;
 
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
 
@@ -1634,15 +1713,16 @@ static int ftgmac100_open(struct net_device *netdev)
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
@@ -1655,23 +1735,7 @@ static int ftgmac100_open(struct net_device *netdev)
 	if (netdev->phydev)
 		phy_stop(netdev->phydev);
 	netif_carrier_off(netdev);
-	free_irq(netdev->irq, netdev);
-	napi_disable(&priv->napi);
-	netif_napi_del(&priv->napi);
-	netif_tx_disable(netdev);
-	priv->need_mac_restart = false;
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
-	ioread32(priv->base + FTGMAC100_OFFSET_IER);
-	if (priv->mii_bus)
-		mutex_lock(&priv->mii_bus->mdio_lock);
-	ftgmac100_stop_hw(priv);
-	ftgmac100_reset_mac(priv, 0);
-	if (netdev->addr_assign_type != NET_ADDR_RANDOM)
-		ftgmac100_write_mac_addr(priv, netdev->dev_addr);
-	if (priv->mii_bus)
-		mutex_unlock(&priv->mii_bus->mdio_lock);
-	ftgmac100_free_buffers(priv);
-	ftgmac100_free_rings(priv);
+	ftgmac100_teardown(priv);
 	return err;
 
 err_alloc:
@@ -1681,6 +1745,7 @@ static int ftgmac100_open(struct net_device *netdev)
 	netif_napi_del(&priv->napi);
 err_hw:
 	ftgmac100_free_rings(priv);
+	mutex_unlock(&priv->reset_lock);
 	return err;
 }
 
@@ -1688,38 +1753,13 @@ static int ftgmac100_stop(struct net_device *netdev)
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
-	free_irq(netdev->irq, netdev);
-	napi_disable(&priv->napi);
-	netif_napi_del(&priv->napi);
-	netif_tx_disable(netdev);
-	priv->need_mac_restart = false;
-
-	/* disable and flush all interrupts before stopping MAC */
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
-	ioread32(priv->base + FTGMAC100_OFFSET_IER);
-	if (priv->mii_bus)
-		mutex_lock(&priv->mii_bus->mdio_lock);
-	ftgmac100_stop_hw(priv);
-	ftgmac100_reset_mac(priv, 0);
-	if (netdev->addr_assign_type != NET_ADDR_RANDOM)
-		ftgmac100_write_mac_addr(priv, netdev->dev_addr);
-	if (priv->mii_bus)
-		mutex_unlock(&priv->mii_bus->mdio_lock);
-
 	if (netdev->phydev)
 		phy_stop(netdev->phydev);
+
+	ftgmac100_teardown(priv);
+
 	if (priv->use_ncsi)
 		ncsi_stop_dev(priv->ndev);
-	ftgmac100_free_buffers(priv);
-	ftgmac100_free_rings(priv);
 
 	return 0;
 }
@@ -1738,19 +1778,18 @@ static int ftgmac100_set_features(struct net_device *netdev,
 	struct ftgmac100 *priv = netdev_priv(netdev);
 	netdev_features_t changed = netdev->features ^ features;
 
-	if (!netif_running(netdev))
-		return 0;
-
-	/* Update the vlan filtering bit */
 	if (changed & NETIF_F_HW_VLAN_CTAG_RX) {
-		u32 maccr;
+		mutex_lock(&priv->reset_lock);
+		priv->new_rx_vlan = !!(features & NETIF_F_HW_VLAN_CTAG_RX);
+		if (!priv->opened) {
+			netif_addr_lock_bh(netdev);
+			priv->rx_vlan = priv->new_rx_vlan;
+			netif_addr_unlock_bh(netdev);
+		}
+		mutex_unlock(&priv->reset_lock);
 
-		maccr = ioread32(priv->base + FTGMAC100_OFFSET_MACCR);
-		if (priv->netdev->features & NETIF_F_HW_VLAN_CTAG_RX)
-			maccr |= FTGMAC100_MACCR_RM_VLAN;
-		else
-			maccr &= ~FTGMAC100_MACCR_RM_VLAN;
-		iowrite32(maccr, priv->base + FTGMAC100_OFFSET_MACCR);
+		if (netif_running(netdev))
+			ftgmac100_reset(priv);
 	}
 
 	return 0;
@@ -2026,6 +2065,7 @@ static int ftgmac100_probe(struct platform_device *pdev)
 	priv->dev = &pdev->dev;
 	priv->mac_id = mac_id;
 	INIT_WORK(&priv->reset_task, ftgmac100_reset_task);
+	mutex_init(&priv->reset_lock);
 
 	/* map io memory */
 	priv->res = devm_request_mem_region(&pdev->dev,
@@ -2091,6 +2131,8 @@ static int ftgmac100_probe(struct platform_device *pdev)
 			goto err;
 	}
 
+	priv->resetting = true;
+
 	/* Default ring sizes */
 	priv->rx_q_entries = priv->new_rx_q_entries = DEF_RX_QUEUE_ENTRIES;
 	priv->tx_q_entries = priv->new_tx_q_entries = DEF_TX_QUEUE_ENTRIES;
@@ -2114,6 +2156,8 @@ static int ftgmac100_probe(struct platform_device *pdev)
 	if (np && of_get_property(np, "no-hw-checksum", NULL))
 		netdev->hw_features &= ~(NETIF_F_HW_CSUM | NETIF_F_RXCSUM);
 	netdev->features |= netdev->hw_features;
+	priv->rx_vlan = !!(netdev->features & NETIF_F_HW_VLAN_CTAG_RX);
+	priv->new_rx_vlan = priv->rx_vlan;
 
 	/* register network device */
 	err = register_netdev(netdev);
-- 
2.98.0.rc1.299.g237ac43ce3-goog


