Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E499606A32F
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 00:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=XYWTuHLn
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMWp5H6hz3bjc;
	Sun, 20 Dec 2026 11:21:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797663725;
	cv=none; b=d5n09XFbLmZNoL6ilrnSdi5dNhwb/EeaFkbHj8d+vMf5JzeJ2RIUA+qDmKW9R6WuPTh2Ifu1aAPx1Ll4ptQbYEPPuNho9RbOnRuN8hbcInWjcbRtEg+gQUywiz0wpd6N2it3MDFk9frOjuf7eBqCdSPUHA25LODH0ZaN+XTZ2zYLWCXEwxmPWaRKUQpT1G/17iq3Xh6j9xxbm3now6oDBRdlSwXAujFW4POpF4yEPQ/wqh6D7r6XB6WIiAsfNPb7CX+erpXSENCRSIy9TVst2pEBoQditDxj5iMbjMy7Jn6rFfl8wng8r8jJr1Z6W2KF5JVtGpbuD1u9sttoA3LowQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797663725; c=relaxed/relaxed;
	bh=h2BtOHcBJtSE4AiAaDm+0E6pEY09ZZoG4toYGbZnGCo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=GEYHIU4P/4ee8o410GEQXYytdUh6AWQZy3F2P9p4DBxGmBFox9oZHNepPzM7lXCMdF5kfgVSqpFXGGi63Ft4HfqrNK9EABQdErzLcvcOHcNP3IHAIaQI3zMIBx9tEPOUuOl59dGqOu+m6LNfMA71ZhKiTcVhHbI+4rG+IJaNkLcHuLyhwp20r8UBLsqNDIfLXDPN8nsjVy0rHEmLPTUz5/v1KlFJY1OfwNYvAWp2o3crTH6QFOqrng5pjgpjVxv6iTDFynSQspaN9jcTxDprS9U+kIuMLp2KyQJhi4rfF3S6LmeALMaRm0uRAc7msviw1/vbPIGoskIJ6RZgh+JsTg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=XYWTuHLn; dkim-atps=neutral; spf=pass (client-ip=209.85.214.174; helo=mail-pl1-f174.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=XYWTuHLn;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.214.174; helo=mail-pl1-f174.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrwSC4QQZz3c7j
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 18:02:03 +1100 (AEDT)
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f56acfa9beso10489915ad.0
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 23:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663721; x=1798268521; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h2BtOHcBJtSE4AiAaDm+0E6pEY09ZZoG4toYGbZnGCo=;
        b=XYWTuHLn2KKaaWAIdjxc8WWtMAzCX/tUISptb2QIWMx4UbH08smpYzQNQ9i7lGYV/h
         wWk0/fhiMAyboo5fl6/LmUNrSeLDieEWBGI36QdjXuEpwgQcxXtbj17V0CUQ7vfYpBwV
         SDpJAPZBbDtRX2jcGr71bX+cyZebiYRM502bgEIRTrRsEN+80ON9XhcZqF96ZqurlHb1
         1bwNaanEOQiKVIgwR6zhKL62UyFMHhrnXh3r4hfK7gr2iif4InhXHPV8gbjEi/0xiN6t
         UsMdl4HjKbMjn7Ru8f5OvFui8qaIa+ab2eCrd2iBfPJO+3/vIDJfK4GEvKAEAeLaksOr
         Aagw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663721; x=1798268521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h2BtOHcBJtSE4AiAaDm+0E6pEY09ZZoG4toYGbZnGCo=;
        b=NJK8SievYEpsNrQJD/UcqbCXt33QQGgT+8pSSm485gDNhJwlBQs259XbhiPSktDK0W
         XyNZcIlDCtNqVHmTUvf/YmwZgND/s0wVQc025OPkWEp8oYTK7IGaXi5weSn5DTHP0Rx8
         IdtEz+WJPO4ARdERIs1jbJpyy65ivLXo3UqUMUOkh0I7TiEoULmFY9oV61o1mhvuxXUk
         doF7XBrUuiN2nUI8H5vtHWQdxnzrZMRwB+1A23mvQ5tiiSqyC9P91McpdNDQDkIhTgK1
         seqnyuxsdyGRren436nnXgySN7h+7w16tbnSGIxl6c8yn71+/CcjYA+G0F2zpe6pkGVT
         Ye6A==
X-Forwarded-Encrypted: i=1; AL+hErFddP1f9DRcfhohUjSgIneFeOjayYjzgIUILygUPNDFd/oAwAGQdIoC6LsZIKKLanqWNKD58ReJ30Qd8ys=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEoZrHc9lKlJX+n323qL89lqCusqYCduvM2HI3/K1G4j96wr8XE
	jOd05Wk01Zn5eUY7vDQwrjHROcT/CPtulIxJeMxzfqMKawxsydjXsoLgB4R8oApqpAQ=
X-Gm-Gg: AZFdTZcnKCjq6Ppr/YPeHKLZfIThU7+GHKqk2D1DcJDX5l67ebdsTGTLX/rNZj3mnV7
	8WYDRF8ZozPQNj9sUFfa4h+r9YgtzTrUWi2zzpwv1fiEN1Yja4WVYuNoKuOdDHgflZqeq9DoRrd
	gtFFdaqrnBqATfg0znGf0/MevFZ7oFP/jJbP2K4bYrxc/SDMG1k7RPCuuLPtwI4EAU/MvWa91Oq
	FJr0tHkrw49DfmLhdsVMRMgfnndgOq9PKDP9NF6h0ozOYle4PGFrseG+/lrmUUukPgJYfDmePXy
	X8fD58nFxkEyYPQU3Hn0kokUnKEJaaYsuz9TL9HiEDnodDEaHYoUSLMspPg3bd2a3e6lDVqjRVA
	nx1TZF8ddMavJOkLxtM/DlOakklmHAMo9Oh1TEHnZ+Z+uHfV3anqoY324JutJXtG5GvvZbmIEwi
	7z3N1y1JzPVXlzrA6VyPeXp04POz2tXQFGFPoZ0uHvVUQtXilSxNjfT4FWlLy4u0mS3R7+ZixP7
	tx6U4BxcmQDZpmozUylkXQjUvyAEQ+TRclFu1YLiFR0j21qL9pOnkD+TaxOIGdQPv4t1jxagGXN
	HNP+rZP8wLr8w0p+r9O8q/S/7rJXZ0Y8dCPzzWGGguigPsoTv8gU1C0oWNZXoxEsP/g7GaHJDlE
	lENRDJdLuEuCNVaR49vrUKbivDLbWHOFw6g1lvenNUe0TMy/yn5H8MHlO
X-Received: by 2002:a17:902:e54e:b0:2f5:96ef:d13 with SMTP id d9443c01a7336-2f596ef0e72mr3626605ad.65.1797663720946;
        Fri, 18 Dec 2026 23:02:00 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.02.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:02:00 -0800 (PST)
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
Subject: [PATCH net v2 12/13] net: ftgmac100: Guard optional SCU reset and handle reset failure safely
Date: Sat, 19 Dec 2026 07:01:46 +0000
Message-ID: <20261219070147.2228631-13-william@wkennington.com>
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

The SCU reset sequence in ftgmac100_reset_and_config_mac() slept
10-20 ms even when optional priv->rst was NULL and dereferenced
priv->netdev->phydev unconditionally. In addition, if
ftgmac100_reset_and_config_mac() failed in __ftgmac100_reset(), the
driver ignored the error and ran ftgmac100_init_all() even while the
MAC could still be held in SCU reset.

Factor out ftgmac100_pulse_scu_reset(), returning
immediately when priv->rst is NULL or priv->mii_bus is present (an
embedded MDIO bus shares the MAC reset domain on AST2400/AST2500,
whereas AST2600/AST2700 use separate MDIO controllers) and relying on
reset_control_deassert()'s contract to guarantee deassertion.
Guard priv->netdev->phydev before checking interface mode, and track SCU
reset deassertion failure (priv->scu_reset_failed)
separately from per-open IRQ/NAPI quiescing (priv->hw_quiesced):
- Keep IRQ, NAPI, and data-path MMIO disabled after reset failure,
  propagate the error from __ftgmac100_reset() to synchronous callers
  (set_ringparam, set_features, rolling back staged values on error),
  synchronize priv->hw_quiesced with ftgmac100_hard_start_xmit() under
  txq->_xmit_lock (__netif_tx_lock_bh()) while dropping outgoing
  packets and waking TX so dev_watchdog() does not fire continuously,
  refresh trans_start on quiesced retries, convert reset_task to
  delayed_work (using ftgmac100_schedule_reset() with atomic
  reset_pending and mod_delayed_work(..., 0) for urgent AHB_ERR /
  tx_timeout resets, capped 1s..30s exponential backoff on repeated
  reset failure, and clearing reset_pending + cancel_delayed_work()
  before re-enabling hardware on recovery so in-flight reset_task
  workers do not run a stale reset), lower/restore carrier only when
  !netdev->phydev (under
  netif_tx_lock_bh() on recovery to serialize against dev_watchdog_down(),
  never racing phylib on external, fixed-link, or NC-SI PHYs), and retain
  priv->scu_reset_failed across close until a subsequent
  ftgmac100_pulse_scu_reset() succeeds, guarding set_mac_addr,
  set_pauseparam, and teardown against MMIO on a reset-held block while
  holding priv->mii_bus->mdio_lock around open/reset MAC resets.
- In ftgmac100_adjust_link(), return early before updating cached state
  when phydev->link is set while carrier is off (avoiding resets or
  stale cached state during phylib's phy_link_down() cable-test
  transition), compare new_speed against priv->cur_speed, and retry
  reset when priv->hw_quiesced is set.

Fixes: 855944ce1cc4 ("ftgmac100: Add a reset task and use it for link changes")
Fixes: af350ee72e9d ("net: ftgmac100: Add optional reset control for RMII mode on Aspeed SoCs")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Changes in v2:
- Removed read_poll_timeout(reset_control_status, ...) and
  <linux/iopoll.h> from ftgmac100_pulse_scu_reset(), relying on
  reset_control_deassert()'s contract (with companion clk-aspeed and
  reset-aspeed readback patches).
- Replaced netif_device_detach()/attach() on reset failure with a
  quiesced TX-drop path synchronized under __netif_tx_lock_bh(txq) and
  a delayed_work exponential-backoff retry (1s..30s) with atomic
  reset_pending tracking.
- Avoid mutating netif carrier when netdev->phydev is attached.

 drivers/net/ethernet/faraday/ftgmac100.c | 236 +++++++++++++++++------
 1 file changed, 178 insertions(+), 58 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 6e2ba3dc637ce..eea399d79048b 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -109,7 +109,7 @@ struct ftgmac100 {
 	struct device *dev;
 	struct ncsi_dev *ndev;
 	struct napi_struct napi;
-	struct work_struct reset_task;
+	struct delayed_work reset_task;
 	/* Serializes reset, open/stop, link updates, and config changes */
 	struct mutex reset_lock;
 	struct mii_bus *mii_bus;
@@ -138,6 +138,10 @@ struct ftgmac100 {
 	bool opened;
 	bool need_mac_restart;
 	bool resetting;
+	bool scu_reset_failed;
+	bool hw_quiesced;
+	unsigned int reset_retries;
+	atomic_t reset_pending;
 	bool rx_vlan;
 	bool new_rx_vlan;
 	bool is_aspeed;
@@ -166,25 +170,52 @@ static int ftgmac100_reset_mac(struct ftgmac100 *priv, u32 maccr)
 	return -EIO;
 }
 
+static void ftgmac100_schedule_reset(struct ftgmac100 *priv,
+				     unsigned long delay)
+{
+	atomic_set(&priv->reset_pending, 1);
+	mod_delayed_work(system_wq, &priv->reset_task, delay);
+}
+
+static int ftgmac100_pulse_scu_reset(struct ftgmac100 *priv)
+{
+	int err;
+
+	/* Skip SCU reset when no reset line exists or when this MAC hosts
+	 * an embedded MDIO bus sharing the MAC reset domain.
+	 */
+	if (!priv->rst || priv->mii_bus)
+		return 0;
+
+	err = reset_control_assert(priv->rst);
+	if (err) {
+		dev_err(priv->dev, "Failed to assert mac reset (%d)\n", err);
+		return err;
+	}
+	usleep_range(10000, 20000);
+	err = reset_control_deassert(priv->rst);
+	if (err) {
+		priv->scu_reset_failed = true;
+		dev_err(priv->dev, "Failed to deassert mac reset (%d)\n", err);
+		return err;
+	}
+
+	priv->scu_reset_failed = false;
+	return 0;
+}
+
 static int ftgmac100_reset_and_config_mac(struct ftgmac100 *priv)
 {
 	u32 maccr = 0;
 
 	/* Aspeed RMII needs SCU reset to clear status */
-	if (priv->is_aspeed && priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII) {
-		int err;
+	if (priv->scu_reset_failed ||
+	    (priv->is_aspeed && priv->netdev->phydev &&
+	     priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII)) {
+		int err = ftgmac100_pulse_scu_reset(priv);
 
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
@@ -270,7 +301,8 @@ static int ftgmac100_set_mac_addr(struct net_device *dev, void *p)
 
 	mutex_lock(&priv->reset_lock);
 	eth_commit_mac_addr_change(dev, p);
-	ftgmac100_write_mac_addr(priv, dev->dev_addr);
+	if (!priv->hw_quiesced && !priv->scu_reset_failed)
+		ftgmac100_write_mac_addr(priv, dev->dev_addr);
 	mutex_unlock(&priv->reset_lock);
 
 	return 0;
@@ -776,6 +808,10 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 	u32 f_ctl_stat, ctl_stat, csum_vlan;
 	dma_addr_t map;
 
+	/* Drop packets while hardware is quiesced after a failed MAC reset */
+	if (unlikely(priv->hw_quiesced))
+		goto drop;
+
 	/* Reject oversize packets */
 	if (unlikely(skb->len > MAX_PKT_SIZE)) {
 		if (net_ratelimit())
@@ -1166,7 +1202,7 @@ static int ftgmac100_mdiobus_write(struct mii_bus *bus, int phy_addr,
 	return -EIO;
 }
 
-static void __ftgmac100_reset(struct ftgmac100 *priv);
+static int __ftgmac100_reset(struct ftgmac100 *priv);
 
 static void ftgmac100_get_drvinfo(struct net_device *netdev,
 				  struct ethtool_drvinfo *info)
@@ -1199,6 +1235,8 @@ ftgmac100_set_ringparam(struct net_device *netdev,
 			struct netlink_ext_ack *extack)
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
+	unsigned int old_rx, old_tx;
+	int err = 0;
 
 	if (ering->rx_pending > MAX_RX_QUEUE_ENTRIES ||
 	    ering->tx_pending > MAX_TX_QUEUE_ENTRIES ||
@@ -1210,13 +1248,20 @@ ftgmac100_set_ringparam(struct net_device *netdev,
 		return -EINVAL;
 
 	mutex_lock(&priv->reset_lock);
+	old_rx = priv->new_rx_q_entries;
+	old_tx = priv->new_tx_q_entries;
 	priv->new_rx_q_entries = ering->rx_pending;
 	priv->new_tx_q_entries = ering->tx_pending;
-	if (priv->opened)
-		__ftgmac100_reset(priv);
+	if (priv->opened) {
+		err = __ftgmac100_reset(priv);
+		if (err) {
+			priv->new_rx_q_entries = old_rx;
+			priv->new_tx_q_entries = old_tx;
+		}
+	}
 	mutex_unlock(&priv->reset_lock);
 
-	return 0;
+	return err;
 }
 
 static void ftgmac100_get_pauseparam(struct net_device *netdev,
@@ -1247,7 +1292,8 @@ static int ftgmac100_set_pauseparam(struct net_device *netdev,
 		phy_set_asym_pause(phydev, pause->rx_pause, pause->tx_pause);
 
 	mutex_lock(&priv->reset_lock);
-	if (priv->opened && !(phydev && priv->aneg_pause))
+	if (priv->opened && !priv->hw_quiesced && !priv->scu_reset_failed &&
+	    !(phydev && priv->aneg_pause))
 		ftgmac100_config_pause(priv);
 	mutex_unlock(&priv->reset_lock);
 
@@ -1295,7 +1341,7 @@ static irqreturn_t ftgmac100_interrupt(int irq, void *dev_id)
 				netdev_warn(netdev,
 					   "AHB bus error ! Resetting chip.\n");
 			iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
-			schedule_work(&priv->reset_task);
+			ftgmac100_schedule_reset(priv, 0);
 			return IRQ_HANDLED;
 		}
 
@@ -1433,66 +1479,113 @@ static int ftgmac100_init_all(struct ftgmac100 *priv, bool ignore_alloc_err)
 	return err;
 }
 
-static void __ftgmac100_reset(struct ftgmac100 *priv)
+static int __ftgmac100_reset(struct ftgmac100 *priv)
 {
 	struct net_device *netdev = priv->netdev;
+	struct netdev_queue *txq = netdev_get_tx_queue(netdev, 0);
+	bool was_quiesced;
 	int err;
 
 	lockdep_assert_held(&priv->reset_lock);
 
 	/* Check if the interface is still up */
 	if (!priv->opened)
-		return;
+		return 0;
 
 	netdev_dbg(netdev, "Resetting NIC...\n");
 
 	if (priv->mii_bus)
 		mutex_lock(&priv->mii_bus->mdio_lock);
 
+	was_quiesced = priv->hw_quiesced;
+
 	/* Block concurrent set_rx_mode() during reset */
 	netif_addr_lock_bh(netdev);
 	priv->resetting = true;
 	netif_addr_unlock_bh(netdev);
 
-	/* Quiesce hardirqs first, then NAPI and TX */
-	disable_irq(netdev->irq);
 	netif_trans_update(netdev);
-	napi_disable(&priv->napi);
-	synchronize_net();
-	netif_tx_disable(netdev);
-
-	/* Mask and flush IER and clear any latched restart */
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
-	ioread32(priv->base + FTGMAC100_OFFSET_IER);
-	priv->need_mac_restart = false;
+	if (!was_quiesced) {
+		/* Quiesce hardirqs first, then NAPI and TX */
+		disable_irq(netdev->irq);
+		napi_disable(&priv->napi);
+		synchronize_net();
+		netif_tx_disable(netdev);
+
+		/* Mask and flush IER and stop MAC before reset */
+		iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
+		ioread32(priv->base + FTGMAC100_OFFSET_IER);
+		priv->need_mac_restart = false;
+		ftgmac100_stop_hw(priv);
+	} else {
+		/* Drain any in-flight hard_start_xmit() drop path */
+		netif_tx_disable(netdev);
+	}
 
-	/* Stop and reset the MAC */
-	ftgmac100_stop_hw(priv);
 	err = ftgmac100_reset_and_config_mac(priv);
+
+	/* Free all rx and tx buffers (host memory only) */
+	ftgmac100_free_buffers(priv);
+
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
+		goto bail;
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
 	enable_irq(netdev->irq);
+	if (was_quiesced && !netdev->phydev) {
+		netif_tx_lock_bh(netdev);
+		netif_carrier_on(netdev);
+		netif_tx_unlock_bh(netdev);
+	}
 
 	netdev_dbg(netdev, "Reset done !\n");
+bail:
 	if (priv->mii_bus)
 		mutex_unlock(&priv->mii_bus->mdio_lock);
+
+	return err;
 }
 
 static void ftgmac100_reset_task(struct work_struct *work)
 {
 	struct ftgmac100 *priv = container_of(work, struct ftgmac100,
-					      reset_task);
+					      reset_task.work);
 
 	mutex_lock(&priv->reset_lock);
-	__ftgmac100_reset(priv);
+	if (atomic_xchg(&priv->reset_pending, 0))
+		__ftgmac100_reset(priv);
 	mutex_unlock(&priv->reset_lock);
 }
 
@@ -1503,6 +1596,13 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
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
@@ -1522,7 +1622,8 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
 	}
 
 	/* Link hasn't changed, do nothing */
-	if (phydev->speed == priv->cur_speed &&
+	if (!priv->hw_quiesced &&
+	    new_speed == priv->cur_speed &&
 	    phydev->duplex == priv->cur_duplex &&
 	    rx_pause == priv->rx_pause &&
 	    tx_pause == priv->tx_pause) {
@@ -1627,27 +1728,33 @@ static void ftgmac100_teardown(struct ftgmac100 *priv)
 	netif_addr_unlock_bh(netdev);
 
 	free_irq(netdev->irq, netdev);
-	napi_disable(&priv->napi);
+	if (!priv->hw_quiesced)
+		napi_disable(&priv->napi);
 	netif_napi_del(&priv->napi);
 	netif_tx_disable(netdev);
 	priv->need_mac_restart = false;
 
 	/* disable and flush all interrupts before stopping MAC */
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
+	if (!priv->hw_quiesced && !priv->scu_reset_failed) {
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
 	ftgmac100_free_buffers(priv);
 	ftgmac100_free_rings(priv);
 	mutex_unlock(&priv->reset_lock);
 
-	cancel_work_sync(&priv->reset_task);
+	cancel_delayed_work_sync(&priv->reset_task);
 }
 
 static int ftgmac100_open(struct net_device *netdev)
@@ -1684,9 +1791,16 @@ static int ftgmac100_open(struct net_device *netdev)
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
@@ -1762,7 +1876,7 @@ static void ftgmac100_tx_timeout(struct net_device *netdev, unsigned int txqueue
 	struct ftgmac100 *priv = netdev_priv(netdev);
 
 	/* Do the reset outside of interrupt context */
-	schedule_work(&priv->reset_task);
+	ftgmac100_schedule_reset(priv, 0);
 }
 
 static int ftgmac100_set_features(struct net_device *netdev,
@@ -1770,12 +1884,18 @@ static int ftgmac100_set_features(struct net_device *netdev,
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
 	netdev_features_t changed = netdev->features ^ features;
+	int err = 0;
 
 	if (changed & NETIF_F_HW_VLAN_CTAG_RX) {
+		bool old_rx_vlan;
+
 		mutex_lock(&priv->reset_lock);
+		old_rx_vlan = priv->new_rx_vlan;
 		priv->new_rx_vlan = !!(features & NETIF_F_HW_VLAN_CTAG_RX);
 		if (priv->opened) {
-			__ftgmac100_reset(priv);
+			err = __ftgmac100_reset(priv);
+			if (err)
+				priv->new_rx_vlan = old_rx_vlan;
 		} else {
 			netif_addr_lock_bh(netdev);
 			priv->rx_vlan = priv->new_rx_vlan;
@@ -1784,7 +1904,7 @@ static int ftgmac100_set_features(struct net_device *netdev,
 		mutex_unlock(&priv->reset_lock);
 	}
 
-	return 0;
+	return err;
 }
 
 static const struct net_device_ops ftgmac100_netdev_ops = {
@@ -2058,7 +2178,7 @@ static int ftgmac100_probe(struct platform_device *pdev)
 	priv->netdev = netdev;
 	priv->dev = &pdev->dev;
 	priv->mac_id = mac_id;
-	INIT_WORK(&priv->reset_task, ftgmac100_reset_task);
+	INIT_DELAYED_WORK(&priv->reset_task, ftgmac100_reset_task);
 	mutex_init(&priv->reset_lock);
 
 	/* map io memory */
@@ -2186,7 +2306,7 @@ static void ftgmac100_remove(struct platform_device *pdev)
 	/* There's a small chance the reset task will have been re-queued,
 	 * during stop, make sure it's gone before we free the structure.
 	 */
-	cancel_work_sync(&priv->reset_task);
+	cancel_delayed_work_sync(&priv->reset_task);
 
 	ftgmac100_phy_disconnect(netdev);
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog


