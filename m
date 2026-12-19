Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C9C3606A332
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 00:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=qvsyQph8
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMl32t3xz30hr;
	Sun, 20 Dec 2026 11:31:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797663721;
	cv=none; b=mP2mlPYlDjTnTDveSvSS8UsDXIR29/a+3MNu2Z+g3HeDthtykSJ0oR0ayFAKekxKke5iXriCqKbq/Fag5J0LWIPfFXd4yYWGtyVgPdn2+YcyM14nw+H2Ca8Q2HKE2/vtA1g8DPC65RAW3/q3uOiniQE720lgUs2tx4RnEOrWIIWYzt3s/ame/d8KagUFcIKEzs5Y1yCihvOYAtCAEgbThYhejWVqL+nsFdceO3X9iV/7aTDo7r+9mkHGwCu6CS5S/BVf5LuTj+SSGk7f9lvGZ1x7R38XIYLL1phy1O6l5Y5W35wmRsBkD+BQIWOCiPPNjsNJlHCnDymYd1+XpW4Zsg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797663721; c=relaxed/relaxed;
	bh=z345vo7RmUTzfhHha82bgUqYxiqlp90K0Qqc2tj3fiM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ZItkcL4GdUshjiqs2wqXXClDT6QA5QaTC1KhZudOvsKLw4joRKuawp1sWvyfRhnvpFWFL7uXNhFEoZUAtY0miebzoX0jqJc+AGJ1Ug6usWmFNc84YY77y8SR6gxhekXwB3x2G5KEVQRWiZ8WTBG1CVnVK02C1zVWlxvMjtYTKWFxej6M9LRTBvwHyOSdTncB8I38krFOhdOO8kF+/jxVkd56GrcecM4GrX5LQN5vci2EiEScEkcdfl4PeIvOYFe6OuQmDGp5C2SZpa558mXS5lpZy07L6hvGgHSg6WYRhqEwf2CWR8sPhhQHv+oZHU6w8hHNLzDyk+cPfDfsi1KqhQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=qvsyQph8; dkim-atps=neutral; spf=pass (client-ip=209.85.214.179; helo=mail-pl1-f179.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=qvsyQph8;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.214.179; helo=mail-pl1-f179.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrwS84tyNz2yRM
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 18:02:00 +1100 (AEDT)
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04e3bf46dso19064715ad.2
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 23:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663718; x=1798268518; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z345vo7RmUTzfhHha82bgUqYxiqlp90K0Qqc2tj3fiM=;
        b=qvsyQph8ZZZjmPNvjn5FhaIex4Vu7p+AUDZUCeoz2jc4qz+4oqt/0USPFOdPpGkVqG
         KKo2dWiy84UFH6k/LNrj1XTJJAj2t1zPwzooFzjRjJZ4uZi2fo0XVsjTLqK884hJFVb/
         K0yAUq94KFFi0fpZ5HMEoLfBuZOf0YzUnYa/QtMZQ+ulQJ8MCW5PcqqExst+R1crsMdd
         wD2R0K3O6v4zBcSTQN4l7O2AxdC+C86njLX99yHDDwDKL7f65mA4ztfr2ZTUYaiQB4wk
         Y7DAmiKhv0IfKdC/hDjffbyIgGp480iDwAiGxms5TuLZ0EnAlOS3VbC8seTezkl6kAtD
         pXzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663718; x=1798268518;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z345vo7RmUTzfhHha82bgUqYxiqlp90K0Qqc2tj3fiM=;
        b=IgNGLtL7MiakFCmGOa4R75CM9LUxRflI9Qdj49UjcuGXMi977OYuNEJrPkAKpLAKk4
         ndKp6PYmrfv2i+S8nTdWC7z+392/mlXVt7gcu+H7TJYKLnm6CBUg64cO2hRz4PsJzEz1
         UT5CpL6O3coUB9xkcyviwl3esyLR25l1Fn0OZBOMNUquGq11eLhjdhOLoVDWgPYXS4L9
         wbyNCd1yOmz+sPPjg3HsbG2nqoYRQeo8jDQv8n7O8RDkby3ZeNM/20YScjqWZRxhN0eU
         6kRGwn9u74LGeW/2BHO4IxFw8ac38JpAUIFoN3hjEjtTOBMp6+so56AKUIbzlkviqOQz
         xeyg==
X-Forwarded-Encrypted: i=1; AL+hErHJJB0AlhJIcQzIk877pyOxf60M6A8ZXFqW8jF5bC19G5G6E+AaLDO+RdtbWuyn+gHnz/cey3MJzZhtRUA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEcs7hUy5S3UYt8C1HNnDdNQ1SAfzE3phWrcD5dVUHWrNGOQ2P+
	Jh60RiEo7b0ACmS5oszzcHZNo5rqhxqQ5CwN62P4V9ZEcqL0iLJq3zbPslFYeBKLk1w=
X-Gm-Gg: AZFdTZfMJHDLJxyuYrQqR0L2Y/tagLSySgT/GgKtj82gHOm67RmBC85qvBpZyJjQwj4
	UxkaKLm6xazeUkhTP5jT53DDqwLCsEiaYJ2iB8MEWqWWQofQJ0clH2nIuhdetoTg8U08A50OsFC
	qJh2ZnaTDuAMq5+4WdWWr+NaUzcxyIm03x9oIJjCy+giyDKWDZ9wCYibxLwkFuyDWS6awqqCMCb
	r0BvXfQYhX+AIleCzDxkzBXgfhEFHGuVs+Lzq8mSvZ92JOvZoKudmslqV+Bt92B/iCXr7QqiHmx
	JA3ZaCBPcMToih6M/SzAq/U9luPMEBagdU8dbpODBJLCFh88dm9tbvxg8DElMsM47UzCzWBgr25
	2gvcCNoz7hVScz9qzYxKm17h/gxXG0K4BdIWkiJPNzlv9zdMFnIKwJ8qBB72ouOspA2GmlxzsBO
	hvMZa81pRCrJQrI2Uwa+z6LUHpzv2Hj1B/PoO+UANqtBJRiPQ4sVc9NnwqqDnEhQDWSMCYmE4jQ
	3omf9S/vq5nbekIYdaI5tVc7HporxG6RkJkZAmqZRIhc9msY+qZGVp0xLvxATfSNaN2mrtvQt9B
	4nNAiaKZt4vnyNfGEThCLYSyxKocpr0aoX52KgyZdFZ+8mSBgfe/lqvtwP2qekett+x/9T+5Eg7
	+pp7hGbK7oECrb/v6/OTmsSQdVE7rw6XAPhY=
X-Received: by 2002:a17:903:1b67:b0:2f0:45a7:5d10 with SMTP id d9443c01a7336-2f58cb3316emr7922455ad.8.1797663717978;
        Fri, 18 Dec 2026 23:01:57 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:57 -0800 (PST)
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
Subject: [PATCH net v2 09/13] net: ftgmac100: Serialize reset against interrupts and NAPI
Date: Sat, 19 Dec 2026 07:01:43 +0000
Message-ID: <20261219070147.2228631-10-william@wkennington.com>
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
 drivers/net/ethernet/faraday/ftgmac100.c | 79 +++++++++++++++++-------
 1 file changed, 55 insertions(+), 24 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 41b6a5e5e4dc6..8922dda169a25 100644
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
@@ -1673,19 +1696,30 @@ static int ftgmac100_stop(struct net_device *netdev)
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
-	if (priv->use_ncsi)
+	if (priv->use_ncsi) {
+		netif_carrier_off(netdev);
 		ncsi_stop_dev(priv->ndev);
-
-	ftgmac100_stop_hw(priv);
-	free_irq(netdev->irq, netdev);
+	}
 	ftgmac100_free_buffers(priv);
 	ftgmac100_free_rings(priv);
 
@@ -1696,9 +1730,6 @@ static void ftgmac100_tx_timeout(struct net_device *netdev, unsigned int txqueue
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
 
-	/* Disable all interrupts */
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
-
 	/* Do the reset outside of interrupt context */
 	schedule_work(&priv->reset_task);
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog


