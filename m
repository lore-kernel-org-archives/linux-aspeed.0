Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4EF7606A332
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 00:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=fZgpdr9S
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMWm1D6Mz3bgq;
	Sun, 20 Dec 2026 11:21:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797663724;
	cv=none; b=cqFNF1CLKs3U8IlMgxCSnCOlxIz2B5Vc0Lprg8cCE5/sPvop5CSxSRW+lP3krnX0hrmTiaFgKV5AvHmIgO7p7tbZKVybucv/BFfIr08zDkDYDQYCz4hgVNk4a7VgQ1QG5ej5BRcHKOBlQVVwhu/m6IDlG8tnHFb1oYGh+5LeEAtQERUsFH5q6CSECSEjE7j3n/2cCRdDBFXrvz/ewvN1CoKALrmS1dQdEYK4d+cEexOk2qqvuuOxfFBT/GksqqGn/jyReDFXZCUztao8AKMK55LUDElEYpv4vNbxPh/yD+RqAu3B0FrfY+DZDvXyouy/zU0vQ4BEoKfVVQPkwbpQrw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797663724; c=relaxed/relaxed;
	bh=cMAZZ21U1I6bui/Zs5yC7URw2VEgAquijdwwLGkDM30=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=nSqBo95aTVdBBIwPKKutvnzsFT8HUK63csAt5Bh4pk2i4uU08xiqQMAxXK5Bebag1vjEqdlW/W3tZkrpRiDE30HX5NIPUyURi2qMxzXnjWveh4QEWfaojlo+N9sJcG18DrdKJ8xM3dy0WOLLaQQj66/LNN0Bc+G/+DdpyH5UokjjKFwFKsETVxRNgVhCbRYxKgdd/5KpDETB2DVWOkHcaXQcOgICtPinxpPfiUZDJ7vFe65U+YSysiuZ3Vbuzc/geBVBNBSmyh2ZZEOEk2RES0ku4chDWSW2frU133NoKLW7ZE5EezQ4NHRe7je1IuR0nUsOw5hNGNx2FpklUUlAcA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=fZgpdr9S; dkim-atps=neutral; spf=pass (client-ip=209.85.214.176; helo=mail-pl1-f176.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=fZgpdr9S;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.214.176; helo=mail-pl1-f176.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrwS96lBxz2yRM
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 18:02:01 +1100 (AEDT)
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f59b45ce9cso217945ad.1
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 23:02:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663720; x=1798268520; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cMAZZ21U1I6bui/Zs5yC7URw2VEgAquijdwwLGkDM30=;
        b=fZgpdr9SXt4D2YUmwqRyDFeZcgUtOV2lNVtyX2Ighw8nelem6XsJYxdr+FLnoZF2Ax
         QLzm4e3pxPC2y64GglPoH1F7KR0chYQl+sBnRRig0VLVA9tn5rt2QHXkUXu1V9B6K8r1
         Qew0aEnAunHAOb/kabyA+n9jpfbrhnSkizA6ZQAEsGV2IV/Rpj/F3aVjjiEL4pcb1XCw
         piImGzH9grXtbxvEsZ1Mk91zxBfYFc8OfjCQRjFIs/bU9x/vAd5SQddf3blaHvaXYb1I
         oMHxbIpyuayqJ3hAIF71C3V7shhJ408ZQq3gcpB7hvjVtBQY6AJ1iRjV+RkhIjyzjdGS
         kr/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663720; x=1798268520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cMAZZ21U1I6bui/Zs5yC7URw2VEgAquijdwwLGkDM30=;
        b=wjhgvtWXaQf8dZoBCZrgMZFAI78QH4e5JysrmPKLuE3vTm8P6UcO/FAORR8oiOAd1t
         yNJ6XHhfqbJrio8nbhkbjaxuuXSmYdcDjv+lqzeHAil3Mtw+tw6ygFHmmoc4wGsZFS1H
         zWe6ZXmabZw0FE2V7NKXTN1E7++HIYGk5oUywGMmT5H+0XnLTUxUo9v9FSTZ3qRK9aSv
         qQh4d0m+q0Ja9UWpNQzr/4U+CGbzhx1xMm2nLnnCfHdiSNs0bojPAWejOwbIuIDDjmw6
         YK/P08+4uu+mrl4aV3lsvlP2O678QNLAIZ1cGG96P4bF6SXejkatFPVJdGbO5qIGiY35
         T6Dg==
X-Forwarded-Encrypted: i=1; AL+hErEkgGn/E4iwA2WryzM1zIouN2yZs0rWuRfrJWo+Nyqlfq4pI4WPc2dmJyGLA0GfqLiGkJ6NUgT+Zmu1m6A=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFMhmz2K2C6gsX/Hn++jrbmiPuLfkisdwgzoATS/JXZZJ0Tq521
	qNZYJK7Yo080UTanYE5RvTz8YYbsf3InI61XKOrc4/O2Th526m3pHp6+DhLc7UhkLhs=
X-Gm-Gg: AZFdTZcovwwVX+pV1vfqNZkrtlyknMGPzjj6xMKH31cX/qYw6sDPH1AWvaujsFq0zOR
	gAQt8QGyfHIk0Ksc0fswTrYL9b7JtRKkRsjQP8DSPlbzoZxWnRdcw55GaPURl+nTxq0rOT4sJv9
	GFhUwKwvYPJ+uaKf6qohoxJTBkyGakh9WQ3eS/dS4c2PbPuKzsVh6xX9lmf+r+/qx3KmfOr4xLu
	Q9Ax/Pv8j/SI/Z2xoXmJXTi/FIYxnmvF0Bm0SKaZJPy9LrvtlfR5HEjAz8USkvDPCmruXSlCYYq
	MVDAaqQRq4CeplBruIrnqp2LhjttQTLDvKC3tgMuzZy5dtgWPD+JUGCDSCibLUsgvRYLsdbtC0l
	PPK5HBvoml0axYiwSqDeDwPDciu26uW7vhWq3edeB6FNn7En5tfnAWwrqUcfsRXd1rtEp9nYrrR
	QlRsi0nfOAqKN1A2EQNoa8ssUSoI4+6nRzRLSItiykHLkvQFA5b4oRIoTH9GRLasANUPp0XOKzn
	i2AXV31LTBG1W+s1BSevL4vUPsVa+1hj/XE3BCgxJAFRx3jJNxjl9hE7vY1Jnm/uO3zhP2VVkoy
	2dyokYb6HyFDkeUkqCBkTMdqGbOrnR0/Xjyu8rMZ3lCvdbM+4VCzDYeQLrCgrRzpcbL/WUfOaqu
	lJL3FvKj7cYiCMFehTId7p//fssuw8yzfVMSvVqHd7ETlyPnoMLid7jyo
X-Received: by 2002:a17:902:d4c9:b0:2f3:fd4a:720f with SMTP id d9443c01a7336-2f58cddbf6cmr8224845ad.59.1797663719444;
        Fri, 18 Dec 2026 23:01:59 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:58 -0800 (PST)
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
Subject: [PATCH net v2 10/13] net: ftgmac100: Fix rtnl_lock deadlock and serialize reset paths
Date: Sat, 19 Dec 2026 07:01:44 +0000
Message-ID: <20261219070147.2228631-11-william@wkennington.com>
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

On Aspeed RMII interfaces, link-up requires pulsing the SoC SCU MAC
reset line (10-20 ms sleep), which resets the entire MAC block and
requires quiescing IRQs/NAPI/TX and reinitializing descriptor rings.
Historically, commit 855944ce1cc4 ("ftgmac100: Add a reset task and use
it for link changes") made ftgmac100_reset() acquire rtnl_lock() and
netdev->phydev->lock ("Lock the world") even though it never touches
phydev. That structure prevented ftgmac100_stop() from calling
cancel_work_sync(), forced ftgmac100_set_ringparam() to punt to
reset_task despite already holding rtnl_lock(), and led
commit 1baf2e50e48f ("drivers/net/ftgmac100: fix DHCP potential failure
with systemd"), which fixed DHCP discover corruption after
netif_carrier_on(), to unlock caller-owned phydev->lock in
ftgmac100_adjust_link(), causing AB-BA deadlocks with
ftgmac100_stop()/phy_stop() and recursive rtnl_lock() deadlocks.

In addition, ftgmac100_set_rx_mode() runs under netif_addr_lock_bh()
without rtnl_lock() and could write MAHT0/MAHT1 and call
ftgmac100_start_hw() during reset or teardown, while
ftgmac100_set_features() performed an unsynchronized MACCR RMW reading
stale pre-commit netdev->features and racing with RX NAPI.

Fix the reset locking model by dropping both rtnl_lock() and
phydev->lock from reset paths in favor of a single driver mutex
(priv->reset_lock) nested strictly inside rtnl_lock() and phydev->lock
(order: rtnl_lock -> phydev->lock -> priv->reset_lock ->
priv->mii_bus->mdio_lock -> netif_addr_lock_bh):
- Never touch phydev->lock in the driver; hold priv->reset_lock in
  ftgmac100_adjust_link() while keeping caller-owned phydev->lock held.
- Run ftgmac100_set_ringparam() and ftgmac100_set_features()
  synchronously under rtnl_lock() + priv->reset_lock instead of punting
  set_ringparam() to reset_task, leaving reset_task solely for async
  tx_timeout and AHB_ERR recovery.
- Stop the PHY before shared ftgmac100_teardown() (also reused by
  open()'s err_ncsi unwind), call cancel_work_sync(&priv->reset_task)
  after releasing priv->reset_lock, and stop NC-SI after teardown once
  IRQs and NAPI are quiesced.
- Reuse the core's netif_addr_lock_bh() to serialize priv->resetting,
  MAHT0/MAHT1, priv->rx_vlan / priv->new_rx_vlan, ftgmac100_start_hw(),
  and ftgmac100_poll()'s need_mac_restart restart without adding a new
  driver spinlock, and gate ftgmac100_rx_packet() VLAN extraction on
  priv->rx_vlan.
- Serialize ftgmac100_open(), ringparam/pauseparam accessors, and
  ftgmac100_set_mac_addr() with priv->reset_lock.

Fixes: 1baf2e50e48f ("drivers/net/ftgmac100: fix DHCP potential failure with systemd")
Fixes: f48b3c0d5b6a ("ftgmac100: Add ndo_set_rx_mode() and support for multicast & promisc")
Fixes: 0fb9968876c3 ("ftgmac100: Add vlan HW offload")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Changes in v2:
- Dropped all phydev->lock locking/unlocking from ftgmac100.c.
- Execute __ftgmac100_reset() synchronously in ftgmac100_set_ringparam()
  and ftgmac100_set_features() under rtnl_lock() + priv->reset_lock
  instead of punting to reset_task.
- Reused core netif_addr_lock_bh() instead of adding a new driver
  spinlock.
- Expanded commit message with root-cause explanation of Aspeed RMII
  SCU reset and the old lock-the-world structure.

 drivers/net/ethernet/faraday/ftgmac100.c | 258 +++++++++++++----------
 1 file changed, 146 insertions(+), 112 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 8922dda169a25..a11839fde1b7e 100644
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
 
@@ -1161,6 +1166,8 @@ static int ftgmac100_mdiobus_write(struct mii_bus *bus, int phy_addr,
 	return -EIO;
 }
 
+static void __ftgmac100_reset(struct ftgmac100 *priv);
+
 static void ftgmac100_get_drvinfo(struct net_device *netdev,
 				  struct ethtool_drvinfo *info)
 {
@@ -1179,8 +1186,10 @@ ftgmac100_get_ringparam(struct net_device *netdev,
 	memset(ering, 0, sizeof(*ering));
 	ering->rx_max_pending = MAX_RX_QUEUE_ENTRIES;
 	ering->tx_max_pending = MAX_TX_QUEUE_ENTRIES;
+	mutex_lock(&priv->reset_lock);
 	ering->rx_pending = priv->rx_q_entries;
 	ering->tx_pending = priv->tx_q_entries;
+	mutex_unlock(&priv->reset_lock);
 }
 
 static int
@@ -1200,10 +1209,12 @@ ftgmac100_set_ringparam(struct net_device *netdev,
 	    !is_power_of_2(ering->tx_pending))
 		return -EINVAL;
 
+	mutex_lock(&priv->reset_lock);
 	priv->new_rx_q_entries = ering->rx_pending;
 	priv->new_tx_q_entries = ering->tx_pending;
-	if (netif_running(netdev))
-		schedule_work(&priv->reset_task);
+	if (priv->opened)
+		__ftgmac100_reset(priv);
+	mutex_unlock(&priv->reset_lock);
 
 	return 0;
 }
@@ -1213,9 +1224,11 @@ static void ftgmac100_get_pauseparam(struct net_device *netdev,
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
 
+	mutex_lock(&priv->reset_lock);
 	pause->autoneg = priv->aneg_pause;
 	pause->tx_pause = priv->tx_pause;
 	pause->rx_pause = priv->rx_pause;
+	mutex_unlock(&priv->reset_lock);
 }
 
 static int ftgmac100_set_pauseparam(struct net_device *netdev,
@@ -1224,17 +1237,19 @@ static int ftgmac100_set_pauseparam(struct net_device *netdev,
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
@@ -1332,12 +1347,20 @@ static int ftgmac100_poll(struct napi_struct *napi, int budget)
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
@@ -1390,7 +1413,15 @@ static int ftgmac100_init_all(struct ftgmac100 *priv, bool ignore_alloc_err)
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
@@ -1402,24 +1433,26 @@ static int ftgmac100_init_all(struct ftgmac100 *priv, bool ignore_alloc_err)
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
@@ -1449,12 +1482,8 @@ static void ftgmac100_reset(struct ftgmac100 *priv)
 	enable_irq(netdev->irq);
 
 	netdev_dbg(netdev, "Reset done !\n");
-bail:
 	if (priv->mii_bus)
 		mutex_unlock(&priv->mii_bus->mdio_lock);
-	if (netdev->phydev)
-		mutex_unlock(&netdev->phydev->lock);
-	rtnl_unlock();
 }
 
 static void ftgmac100_reset_task(struct work_struct *work)
@@ -1462,7 +1491,9 @@ static void ftgmac100_reset_task(struct work_struct *work)
 	struct ftgmac100 *priv = container_of(work, struct ftgmac100,
 					      reset_task);
 
-	ftgmac100_reset(priv);
+	mutex_lock(&priv->reset_lock);
+	__ftgmac100_reset(priv);
+	mutex_unlock(&priv->reset_lock);
 }
 
 static void ftgmac100_adjust_link(struct net_device *netdev)
@@ -1478,6 +1509,8 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
 	else
 		new_speed = phydev->speed;
 
+	mutex_lock(&priv->reset_lock);
+
 	/* Grab pause settings from PHY if configured to do so */
 	if (priv->aneg_pause) {
 		rx_pause = tx_pause = phydev->pause;
@@ -1492,8 +1525,10 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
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
@@ -1507,20 +1542,13 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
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
@@ -1587,15 +1615,57 @@ static int ftgmac100_mii_probe(struct net_device *netdev)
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
 
@@ -1634,15 +1704,16 @@ static int ftgmac100_open(struct net_device *netdev)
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
@@ -1654,24 +1725,8 @@ static int ftgmac100_open(struct net_device *netdev)
 err_ncsi:
 	if (netdev->phydev)
 		phy_stop(netdev->phydev);
+	ftgmac100_teardown(priv);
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
 	return err;
 
 err_alloc:
@@ -1681,6 +1736,7 @@ static int ftgmac100_open(struct net_device *netdev)
 	netif_napi_del(&priv->napi);
 err_hw:
 	ftgmac100_free_rings(priv);
+	mutex_unlock(&priv->reset_lock);
 	return err;
 }
 
@@ -1688,40 +1744,15 @@ static int ftgmac100_stop(struct net_device *netdev)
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
-	if (priv->use_ncsi) {
+
+	ftgmac100_teardown(priv);
+
+	if (!netdev->phydev || priv->use_ncsi)
 		netif_carrier_off(netdev);
+	if (priv->use_ncsi)
 		ncsi_stop_dev(priv->ndev);
-	}
-	ftgmac100_free_buffers(priv);
-	ftgmac100_free_rings(priv);
 
 	return 0;
 }
@@ -1740,19 +1771,17 @@ static int ftgmac100_set_features(struct net_device *netdev,
 	struct ftgmac100 *priv = netdev_priv(netdev);
 	netdev_features_t changed = netdev->features ^ features;
 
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
+		mutex_lock(&priv->reset_lock);
+		priv->new_rx_vlan = !!(features & NETIF_F_HW_VLAN_CTAG_RX);
+		if (priv->opened) {
+			__ftgmac100_reset(priv);
+		} else {
+			netif_addr_lock_bh(netdev);
+			priv->rx_vlan = priv->new_rx_vlan;
+			netif_addr_unlock_bh(netdev);
+		}
+		mutex_unlock(&priv->reset_lock);
 	}
 
 	return 0;
@@ -2028,6 +2057,7 @@ static int ftgmac100_probe(struct platform_device *pdev)
 	priv->dev = &pdev->dev;
 	priv->mac_id = mac_id;
 	INIT_WORK(&priv->reset_task, ftgmac100_reset_task);
+	mutex_init(&priv->reset_lock);
 
 	/* map io memory */
 	priv->res = devm_request_mem_region(&pdev->dev,
@@ -2093,6 +2123,8 @@ static int ftgmac100_probe(struct platform_device *pdev)
 			goto err;
 	}
 
+	priv->resetting = true;
+
 	/* Default ring sizes */
 	priv->rx_q_entries = priv->new_rx_q_entries = DEF_RX_QUEUE_ENTRIES;
 	priv->tx_q_entries = priv->new_tx_q_entries = DEF_TX_QUEUE_ENTRIES;
@@ -2116,6 +2148,8 @@ static int ftgmac100_probe(struct platform_device *pdev)
 	if (np && of_get_property(np, "no-hw-checksum", NULL))
 		netdev->hw_features &= ~(NETIF_F_HW_CSUM | NETIF_F_RXCSUM);
 	netdev->features |= netdev->hw_features;
+	priv->rx_vlan = !!(netdev->features & NETIF_F_HW_VLAN_CTAG_RX);
+	priv->new_rx_vlan = priv->rx_vlan;
 
 	/* register network device */
 	err = register_netdev(netdev);
-- 
2.98.0.rc2.307.g244b56dba8-goog


