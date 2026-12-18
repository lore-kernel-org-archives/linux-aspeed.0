Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA9F6606A32E
	for <linux-aspeed@archiver.kernel.org>; Fri, 18 Dec 2026 08:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=PxfeR+wK
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrM3V6BdRz3brm;
	Fri, 18 Dec 2026 19:57:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797584230;
	cv=none; b=CFwxbS5ZvpfJRP4EbK6k3yK8gHI3GgC+Fe4GOPDxXcBYrnuOp+iJUNkrPGgYm/ldxnvMaEUhjalWNyL5Ot0Rp7F2dEisQhDMYbxT2zwkYF4ScnRURH9SetGAjrPPgrVORqG+7+vn/rbamRH9DikLLMpJJP5qtL5PvmQhqN4L5oQex6EqVMup3hxZUA10ankjFbuOUdv5ZDVuhTway/UaA6aeaPUWW7waz/7v6Z1/vTnxP/MidBjnj+GNSVMsBt71F506+lM3GFEitftbjSu2gDFmoOKE0c8lN+mqa6BHB/DIveSUH2i/Ht51E9BX1liFDJFJmhin3RWrRnVJlPg4Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797584230; c=relaxed/relaxed;
	bh=Ee25iZ3xILet/nzPfEQz1yDJFlrb0ZcFbtokNpVDkLE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=hOyOiMTj66QOR/QrNOoK+PS1WbLuoJPL2YhOgCMHzcsnu5Or921bm4nq+oRncgP2adfLQeKAlEYWcnchKHAhHimWWXBCaVbMN7ezIVybQah2G7XNgfQVzKuxd83yguKwbYJl+GT9VEJwU+j6fZ700255XsYWChAD+cYxkZELHV3u4QWN00FX2sdO5tMIGzB4X6ZnPl68GDvlTPAcK3rGg/tHndptGjBt7zsE3UPSE9FwTzaLq2/pSobn/LS0/3pxwoNnnvLVVVnDhhXVBl25muOM5HvHW/x91u8z7NvuXIJSv5COtbZv5t5HY+nNaSChPlhh5lKuO7SrpoOVn7OI7w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=PxfeR+wK; dkim-atps=neutral; spf=pass (client-ip=209.85.215.176; helo=mail-pg1-f176.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=PxfeR+wK;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.215.176; helo=mail-pg1-f176.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrM3T4GYFz3bcy
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 19:57:09 +1100 (AEDT)
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so1027431a12.1
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 00:57:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584226; x=1798189026; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ee25iZ3xILet/nzPfEQz1yDJFlrb0ZcFbtokNpVDkLE=;
        b=PxfeR+wKZ9iF8QfJQB1hvex8SFrrxMr8QTw7bewQKtpvV7KBIiFoDz9mSC78BNVXjm
         LeKD0I88Pdfu20r3O3jHmwXqChqcA1LYVHrRpL//ZznF8znbpZtdDLXZQ0RrT12WSLDd
         HjbLvVFmDamrq3yL6a6nEhhfOubkUBg0r9Q9hF7Ha8iiqmxbzeeEGfYo9UDwmiGkB0UX
         YuKPo2idZfPi9h/PZbp3erhOL1xTl5QucmEcf3VE4vdAehZMnC8nLdivNuDEuHihPbk+
         abZ16LtSVXAM4lPWU07nNIPJ6YXfPrnUhysHNmLr4itb8wW9HWnPZ7KJ+iD/NnAuIYND
         6kPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584226; x=1798189026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ee25iZ3xILet/nzPfEQz1yDJFlrb0ZcFbtokNpVDkLE=;
        b=s5Bh/pjCE5+12rbR6mjhNAP/gf13UfrCU48dYQ6aLNpRviztOJxsU5xB+NYXsOBj15
         mmcFd7AXB3vEE68cZq45TSo9QIiaFtW6z5Ea7vtU8DGqwQqA+cdsl2xVUiRaz6z0FQED
         JkoY+0ovqnG/ijhn38rpzLlhdB7QFF6i5rLx5Z+CwjRDol5PzgNy0bB/PIqCdvy3G+sy
         /YAJFXVJXZ92V7FL9N3tanbDFWidkOaSLtdn6xW+SJpqMwLAbPwKLuY6oK4cI5idJSQF
         twWzQ1prJpKi4yeppG546Qb5S9lDbh0uUyGyKDF7Q90b39MkP0coKa6JWGV19XBBYS+X
         ENkA==
X-Forwarded-Encrypted: i=1; AL+hErH7K/1uj8ujg7PaGPs1+879JUhOPKu/TLDBLlpJ1jeJLjFUrxIad7A2inXUTZswJHg3mROD5cEsy8k3pwc=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uE6Wx25VrwcDsDZAdgj7acFbWEpP4Jxdkg6XlFiWf2JR8kaqK3y
	2tPP206esom7mW96cP6P+hNnlp1+dvwMKL79bUYvdd/uKBn0BG9nWsJskNkL4UXTfGc=
X-Gm-Gg: AZFdTZcWnI2WVPugdUx2S+5K31SJDVqdZM6O3oC6Al5qaK9PvPwwqJ9GKkF3DLeMHsv
	DIgcYb5yjILKIm2hTtLOC3xc9XYU5GgQJCs1T8ubIR5KIjKhVnhosEdIAtm3l0cFt4sQSWb9FWi
	nR5I8wCXYWAac0ITO9OLSn1Y3BZinv06HdEEPI3795NiOX0Lcl2M7KO1PqDz7Uezb8rE3GFS65G
	AK3elpyqHMVwKHW5rQRR/2QeYzsNWYs8uwJHNKSy27OmMy1Y21R9yV9ROF9PPecCxTI89qsL1U9
	cWP2/w0N9mnqLtAkiTo3uCMTpl/SmTxYBbSA50ZSe5BTs/r1Vp47RZlxPwnld0N1hozqcBd8SaH
	78stXizsnNNbqUlHdpUTkdBK3H25nCKIplGvnwe+uXTH8H6qQT+l6WYe07ls5B6BOqhxWOWXfd/
	MFzMNBZUEvFeExCwd/yNYyX7i9vIo3g23Xp8hMQ6CLCSgn94Pop9/LVotPiycjEyYTlTicV/bUH
	755Y/s5nCuQCvr9Zlt9xUDbVICNDR2zhIeJDO9Ss/M2rSKXqRAfwpciSgxH8njiSeTtN0hOxZR1
	hju1O1+P1bGbyH/A8Y2SyhZ1GV+RZFCOAhYt6Bkhz6iKyNncj9re6NbOem8KjxWtGFlMjSD+y2b
	KNJmItvQIIELK78o9aNgTSiqACg8RVZAqN4Q=
X-Received: by 2002:a05:6a20:e211:b0:426:5005:f8ca with SMTP id adf61e73a8af0-42b3f15d1aamr1557318637.0.1797584226043;
        Fri, 18 Dec 2026 00:57:06 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:05 -0800 (PST)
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
Subject: [PATCH net 12/13] net: ftgmac100: Guard optional SCU reset and handle reset failure safely
Date: Fri, 18 Dec 2026 08:56:55 +0000
Message-ID: <20261218085656.3904602-13-william@wkennington.com>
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

The SCU reset sequence in ftgmac100_reset_and_config_mac() slept
10-20 ms even when optional priv->rst was NULL, did not poll
reset_control_status() to confirm deassertion before resuming MAC MMIO
accesses, and dereferenced priv->netdev->phydev unconditionally. In
addition, if ftgmac100_reset_and_config_mac() failed in
__ftgmac100_reset(), the driver ignored the error and ran
ftgmac100_init_all() even while the MAC could still be held in SCU
reset.

Factor out ftgmac100_pulse_scu_reset(), returning immediately when
priv->rst is NULL or priv->mii_bus is present (an embedded MDIO bus
shares the MAC reset domain, whereas AST2600/AST2700 use separate MDIO
controllers) and polling reset_control_status() with
read_poll_timeout() (tolerating -ENOTSUPP/-EOPNOTSUPP). Guard
priv->netdev->phydev before checking interface mode, and track SCU reset
deassertion failure (priv->scu_reset_failed) separately from per-open
IRQ/NAPI quiescing (priv->hw_quiesced):
- Keep IRQ, NAPI, TX, and data-path MMIO disabled after reset failure
  and retain priv->scu_reset_failed across close until a subsequent
  ftgmac100_pulse_scu_reset() succeeds, guarding set_mac_addr,
  set_pauseparam, and teardown against MMIO on a reset-held block while
  holding priv->mii_bus->mdio_lock around open/reset MAC resets.
- In ftgmac100_adjust_link(), return early before updating cached state
  when phydev->link is set while carrier is off (avoiding resets or
  stale cached state during phylib's phy_link_down() cable-test
  transition), compare new_speed against priv->cur_speed, and on
  recovery restore carrier when the link is up and not under testing.

Fixes: 855944ce1cc4 ("ftgmac100: Add a reset task and use it for link changes")
Fixes: af350ee72e9d ("net: ftgmac100: Add optional reset control for RMII mode on Aspeed SoCs")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 162 +++++++++++++++++------
 1 file changed, 119 insertions(+), 43 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 33a8fd47cb086..d2a631808dc4c 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -15,6 +15,7 @@
 #include <linux/ethtool.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/netdevice.h>
 #include <linux/of.h>
@@ -138,6 +139,8 @@ struct ftgmac100 {
 	bool opened;
 	bool need_mac_restart;
 	bool resetting;
+	bool scu_reset_failed;
+	bool hw_quiesced;
 	bool rx_vlan;
 	bool new_rx_vlan;
 	bool is_aspeed;
@@ -166,25 +169,59 @@ static int ftgmac100_reset_mac(struct ftgmac100 *priv, u32 maccr)
 	return -EIO;
 }
 
+static int ftgmac100_pulse_scu_reset(struct ftgmac100 *priv)
+{
+	int err, status;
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
+	err = read_poll_timeout(reset_control_status, status, status <= 0,
+				10, 1000, false, priv->rst);
+	if (err) {
+		priv->scu_reset_failed = true;
+		dev_err(priv->dev, "Timed out waiting for mac reset deassert\n");
+		return err;
+	}
+	if (status < 0 && status != -ENOTSUPP && status != -EOPNOTSUPP) {
+		priv->scu_reset_failed = true;
+		dev_err(priv->dev, "Failed to read mac reset status (%d)\n",
+			status);
+		return status;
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
@@ -270,7 +307,8 @@ static int ftgmac100_set_mac_addr(struct net_device *dev, void *p)
 
 	mutex_lock(&priv->reset_lock);
 	eth_commit_mac_addr_change(dev, p);
-	ftgmac100_write_mac_addr(priv, dev->dev_addr);
+	if (!priv->scu_reset_failed)
+		ftgmac100_write_mac_addr(priv, dev->dev_addr);
 	mutex_unlock(&priv->reset_lock);
 
 	return 0;
@@ -1245,7 +1283,8 @@ static int ftgmac100_set_pauseparam(struct net_device *netdev,
 		phy_set_asym_pause(phydev, pause->rx_pause, pause->tx_pause);
 
 	mutex_lock(&priv->reset_lock);
-	if (priv->opened && !(phydev && priv->aneg_pause))
+	if (priv->opened && !priv->scu_reset_failed &&
+	    !(phydev && priv->aneg_pause))
 		ftgmac100_config_pause(priv);
 	mutex_unlock(&priv->reset_lock);
 
@@ -1434,6 +1473,7 @@ static int ftgmac100_init_all(struct ftgmac100 *priv, bool ignore_alloc_err)
 static void __ftgmac100_reset(struct ftgmac100 *priv)
 {
 	struct net_device *netdev = priv->netdev;
+	bool was_quiesced;
 	int err;
 
 	lockdep_assert_held(&priv->reset_lock);
@@ -1447,39 +1487,56 @@ static void __ftgmac100_reset(struct ftgmac100 *priv)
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
-	netif_trans_update(netdev);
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
+		netif_trans_update(netdev);
+		napi_disable(&priv->napi);
+		synchronize_net();
+		netif_tx_disable(netdev);
+
+		/* Mask and flush IER and stop MAC before reset */
+		iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
+		ioread32(priv->base + FTGMAC100_OFFSET_IER);
+		priv->need_mac_restart = false;
+		ftgmac100_stop_hw(priv);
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
+		/* Keep IRQ, NAPI, TX, and data-path MMIO disabled */
+		netdev_err(netdev, "MAC reset failed (%d), disabling link\n",
+			   err);
+		priv->hw_quiesced = true;
+		netif_carrier_off(netdev);
+		goto bail;
 	}
 
-	/* Free all rx and tx buffers */
-	ftgmac100_free_buffers(priv);
+	priv->hw_quiesced = false;
 
 	/* Setup everything again and restart chip */
 	ftgmac100_init_all(priv, true);
+	if (was_quiesced &&
+	    (!netdev->phydev ||
+	     (netdev->phydev->link &&
+	      netdev->phydev->state == PHY_RUNNING &&
+	      !netif_testing(netdev))))
+		netif_carrier_on(netdev);
 	enable_irq(netdev->irq);
 
 	netdev_dbg(netdev, "Reset done !\n");
+bail:
 	if (priv->mii_bus)
 		mutex_unlock(&priv->mii_bus->mdio_lock);
 }
@@ -1512,6 +1569,13 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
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
@@ -1531,7 +1595,8 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
 	}
 
 	/* Link hasn't changed, do nothing */
-	if (phydev->speed == priv->cur_speed &&
+	if ((!priv->hw_quiesced || !netif_carrier_ok(netdev)) &&
+	    new_speed == priv->cur_speed &&
 	    phydev->duplex == priv->cur_duplex &&
 	    rx_pause == priv->rx_pause &&
 	    tx_pause == priv->tx_pause) {
@@ -1552,6 +1617,8 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
 
 	/* Link is down, do nothing else */
 	if (!new_speed) {
+		if (priv->hw_quiesced)
+			netif_carrier_off(netdev);
 		mutex_unlock(&priv->reset_lock);
 		return;
 	}
@@ -1636,22 +1703,26 @@ static void ftgmac100_teardown(struct ftgmac100 *priv)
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
 	ftgmac100_free_buffers(priv);
 	ftgmac100_free_rings(priv);
 	mutex_unlock(&priv->reset_lock);
@@ -1693,9 +1764,14 @@ static int ftgmac100_open(struct net_device *netdev)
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
 
 	/* Initialize NAPI */
 	netif_napi_add(netdev, &priv->napi, ftgmac100_poll);
-- 
2.98.0.rc1.299.g237ac43ce3-goog


