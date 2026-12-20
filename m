Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8CF606A31A
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 00:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=lpT4aTIq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsz2H3skfz2ylm;
	Mon, 21 Dec 2026 11:01:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797755919;
	cv=none; b=hec8ke4/mN7DJxCNvowdTEMYjfVZ1zSXxLkMEbnU3RL6xKbxzCA+GiU9azD+VtQk4sqd1OLW0s/5+t/DsgSUuuggZCIcKxDMDpAoUo1TsjwHkNtWjKPw1ELoQeBEz75kJMVzpu+CZRC3mal3PEiv5Q6Qj+iLKqksbGqntmxCyZbhCuntHWlbzs00Q/mJdcrD4tfbmQUdr19B3nlU+4lyyEohbfPqhQYRuMDR319nGhLK96yCjc+Jtxz7AS0/bPCHht+Gy0mFc3h49vMKnKGvRYZi3QJlC+fx+/fiG4yD/zbA8vIs0J/vvKvrpCeClFVd9edS/TB8IIaUDbqW92ap4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797755919; c=relaxed/relaxed;
	bh=pfzqQIpZylovNlJSdxeKdOzvYhXiXGRpYHuR10PehHE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=RpObuMH1j2HbBpcFWRH0k705xFUXXTVHHdCsUxinAZm2u1fEBwj4cu7ffDKRXoE+oAVIXxDhUR9KSqgqPo0oMIlM1XhV2IE/VvDxFN4t9qEXkXclm20zudXFF9NmFa6Au6qpX17RoLxuJB9qAatDF6fuTMsqyC9IW01HDmXrfZoXt9DzJ13T8VadRnXlx7S/v4AyOTba6ySTdSJ+486JSc3QPdCYRFFh5BgSgRjnsX4BMDoI3hkcLPjjF4T0gZeqR6oQu+rRg2vnE2FHymj77Tj8Uko2xLdE4qZwotQLsmwzIAC4Kf49uq4+i2Fetvipa6XLEcUcEy47605+xAzpFw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=lpT4aTIq; dkim-atps=neutral; spf=pass (client-ip=209.85.214.180; helo=mail-pl1-f180.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=lpT4aTIq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.214.180; helo=mail-pl1-f180.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsZYB0ngyz3bVh
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 19:38:38 +1100 (AEDT)
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f5a104417eso3328535ad.0
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 00:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755915; x=1798360715; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pfzqQIpZylovNlJSdxeKdOzvYhXiXGRpYHuR10PehHE=;
        b=lpT4aTIq6EhvskVX5bmy+ENP8Y9sXY89kxd8IZWRmSkj6B6R2r7iBHjm75ZQmEAajh
         D0UwW9homuZbZz1Dhu72u8qK1gLvJ/RQLEajvn4ZmqBj4l6DOvPecXnMIh6Gd4TNXXtJ
         GD6xVuvr4AX1rPm+esd/9j56/EcHLqmsddRXTtsUc+s8yZedwEMGrO7Rkv7j1yjlsqsC
         3mh1D8XbgC9hVUrx6owJZxbIQTriVs2alYVXI/aGZ3GZzP2ki4eVEKpZGAsu1mSdpPVS
         xZ/E37O6xFnUlUqAeqGPmn0Xhohgnh1zsMv33Bi1LUonP67kKN4vDAnCTL+N83FQfRkv
         FpgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755915; x=1798360715;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pfzqQIpZylovNlJSdxeKdOzvYhXiXGRpYHuR10PehHE=;
        b=sUdxUOME/G6nwNxACEP+11xCsJmpbpuqYRTt9mZxpq+w+sDPcgwnikhrPSFmfTtkl2
         AS9ObdjdxdBwW0Dyzs9kDgY5D217SeSsz4s90P3y6hZR3qu6QYQ8sCYuG4jRjlLx4i1B
         RKhZg1rQlgTFEtrl4otbp4PnvnJvWKy/BctqWg7UpyrAY9i9KWU+aGbqzgrc6G8dfwUG
         miRe/OfoU4XrB8hKwAbE8U10/ReBBEc2y+MAWTnL7Q//jkdy9mO3bIeiHEx2W2Xqg3Nq
         qektrLFT2+pmuep29rx2HjhoN2gwKEQgDbwKU4EB8Rvxzso7IgxH4ugQ5x0JZaCAaM43
         deIA==
X-Forwarded-Encrypted: i=1; AL+hErGkVd23ZGz/wRFmlrQuwuYjLjNvjP6v15RWb8OUZ7++aE/kbBaEeNJvSA5iovP6TrliNtthIpOT85xgc98=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHZgbMkFAXoGxMgfhJSQpMPuzzH5ja7VMEayd0e6JJ72rlJT5Uh
	GR8S3Ng/FuxB/TI7SWQ9K6jRR0O563M0XbN3Zw6ncSbOEA5pp/VrT0wSCgEhlu8Di2c=
X-Gm-Gg: AZFdTZeJ101DFKSRS8L1DrxYmCk+Qdp3xodRU9fj5m34sNKWbts/ooRz/MieP1NIjtE
	9mAslPqUZY48YTlUtkBVs1i6JkttStJHzz1yJwpE0eUTFlhuMk5HoVa/TM0J4XxYpY8hD75tbAO
	w9nxJ/RfiY8SeFPO9VS1Rv7N1rLpc5VdJ1bJolH+HD1Lt795wCgA+kavWWReMT1vYYJJbCqRvrG
	o8jqzgQUFFaQKQssNXOH5zBNztafWaGZ+QHr+VbyN3DNdQr74qeFjsIJmefdsOkT9m85s567qhk
	KVDv0XUCNCTAvLil4vbxze+fFmBRRr1VEKPf19+yShHOVBzy+aI4XHjJtL3KAi4M5nULYavVg9R
	HKWSoP4e7IgjFXE5ooYCqpeFf4fOU89BlJIGuxwWpreb5zcXisVLb7EPecjQfIlxKMd3V+k813T
	aHa2VqiH2MjkGRLbvj6TCPFoPSkRmD9INxGM0ULV1UYYPeO4epns0m44GywT8SGB2h6ZjG9Gh2D
	ZHDGz1y1YG2ylDRO4WjZ95g3uRtA2Gysim1qOtm3yR3WDHleRw8BvehtPwnHjXLDzXG4qwbmpX8
	MFI2KZ+F2AFolzuGXgPm2pkUTLFYw8GnTnjTVT2aTuQ1v2KutmC16NbaqrpWyL7XT6lCX82vwt9
	Y4TIl/JisAH6drFE58X0DVx8xMS+88bWy7lI=
X-Received: by 2002:a17:902:ef45:b0:2f6:c1b6:9752 with SMTP id d9443c01a7336-2f6c1b698bcmr11550935ad.19.1797755915360;
        Sun, 20 Dec 2026 00:38:35 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15724895ad.33.2026.12.20.00.38.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:35 -0800 (PST)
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
Subject: [RFC PATCH net-next 4/7] net: ftgmac100: Convert to phylink
Date: Sun, 20 Dec 2026 08:38:29 +0000
Message-ID: <20261220083900.1-5-william@wkennington.com>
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

Convert ftgmac100 from legacy phylib/fixed_phy management to phylink:
- Replace PHYLIB/FIXED_PHY Kconfig selects with PHYLINK.
- Create phylink in probe() and connect/disconnect PHYs in open()/stop()
  under rtnl_lock() for DT fixed-link, DT phy-handle, and legacy
  AST2400/AST2500 embedded MDIO auto-scan (still validating MDIO bus and
  PHY presence during probe() so unpopulated MACs fail with -ENODEV).
- Keep use-ncsi directly managed without phylink or a dummy fixed_phy so
  ndo_open() raises carrier synchronously before ncsi_start_dev() queues
  NC-SI control frames, report 100Mbit/s full-duplex RMII link settings
  via ethtool, and preserve direct ethtool -A pause control for use-ncsi
  and PHY-less interfaces (DT fixed-link interfaces delegate pause
  control to phylink_ethtool_set_pauseparam() per standard phylink
  semantics).
- Replace ftgmac100_adjust_link(), fixed_phy_register(), manual
  aneg_pause tracking, and direct netdev->phydev dereferences with
  mac_config/mac_link_down/mac_link_up and phylink_ethtool_* /
  phylink_mii_ioctl() helpers.
- Track priv->interface directly from DT/mac_config/mac_link_up so the
  Aspeed RMII SCU reset check no longer inspects netdev->phydev.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/Kconfig     |   3 +-
 drivers/net/ethernet/faraday/ftgmac100.c | 485 ++++++++++++-----------
 2 files changed, 258 insertions(+), 230 deletions(-)

diff --git a/drivers/net/ethernet/faraday/Kconfig b/drivers/net/ethernet/faraday/Kconfig
index 474073c7f94d7..c8d72bd8e20e9 100644
--- a/drivers/net/ethernet/faraday/Kconfig
+++ b/drivers/net/ethernet/faraday/Kconfig
@@ -30,8 +30,7 @@ config FTGMAC100
 	tristate "Faraday FTGMAC100 Gigabit Ethernet support"
 	depends on ARM || COMPILE_TEST
 	depends on !64BIT || BROKEN
-	select PHYLIB
-	select FIXED_PHY
+	select PHYLINK
 	select MDIO_ASPEED if MACH_ASPEED_G6
 	select CRC32
 	help
diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index b6d67466cf5c2..ba5afae03ff62 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -19,14 +19,13 @@
 #include <linux/netdevice.h>
 #include <linux/of.h>
 #include <linux/of_mdio.h>
-#include <linux/phy.h>
+#include <linux/phylink.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
 #include <linux/rtnetlink.h>
 #include <linux/crc32.h>
 #include <linux/if_vlan.h>
 #include <linux/of_net.h>
-#include <linux/phy_fixed.h>
 #include <net/ip.h>
 #include <net/ncsi.h>
 
@@ -68,15 +67,6 @@ struct ftgmac100_match_data {
 #define FTGMAC_100MHZ		100000000
 #define FTGMAC_25MHZ		25000000
 
-/* For NC-SI to register a fixed-link phy device */
-static struct fixed_phy_status ncsi_phy_status = {
-	.link = 1,
-	.speed = SPEED_100,
-	.duplex = DUPLEX_FULL,
-	.pause = 1,
-	.asym_pause = 0
-};
-
 struct ftgmac100 {
 	/* Registers */
 	struct resource *res;
@@ -126,9 +116,13 @@ struct ftgmac100 {
 	struct reset_control *rst;
 
 	/* Link management */
+	struct phylink *phylink;
+	struct phylink_config phylink_config;
+	phy_interface_t interface;
 	int cur_speed;
 	int cur_duplex;
 	bool use_ncsi;
+	bool legacy_mdio;
 
 	/* Multicast filter settings */
 	u32 maht0;
@@ -137,7 +131,6 @@ struct ftgmac100 {
 	/* Flow control settings */
 	bool tx_pause;
 	bool rx_pause;
-	bool aneg_pause;
 
 	/* Misc */
 	bool opened;
@@ -226,8 +219,7 @@ static int ftgmac100_reset_and_config_mac(struct ftgmac100 *priv)
 	/* Aspeed RMII needs SCU reset to clear status */
 	if (priv->ext_reset_failed ||
 	    ((priv->quirks & FTGMAC100_QUIRK_RMII_RESET) &&
-	     priv->netdev->phydev &&
-	     priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII)) {
+	     priv->interface == PHY_INTERFACE_MODE_RMII)) {
 		int err = ftgmac100_pulse_reset_ctrl(priv);
 
 		if (err)
@@ -1282,48 +1274,98 @@ ftgmac100_set_ringparam(struct net_device *netdev,
 	return err;
 }
 
+static int ftgmac100_get_link_ksettings(struct net_device *netdev,
+					struct ethtool_link_ksettings *cmd)
+{
+	struct ftgmac100 *priv = netdev_priv(netdev);
+
+	if (priv->phylink)
+		return phylink_ethtool_ksettings_get(priv->phylink, cmd);
+	if (priv->use_ncsi) {
+		linkmode_zero(cmd->link_modes.supported);
+		linkmode_zero(cmd->link_modes.advertising);
+		linkmode_set_bit(ETHTOOL_LINK_MODE_100baseT_Full_BIT,
+				 cmd->link_modes.supported);
+		linkmode_set_bit(ETHTOOL_LINK_MODE_Pause_BIT,
+				 cmd->link_modes.supported);
+		linkmode_set_bit(ETHTOOL_LINK_MODE_100baseT_Full_BIT,
+				 cmd->link_modes.advertising);
+		cmd->base.speed = SPEED_100;
+		cmd->base.duplex = DUPLEX_FULL;
+		cmd->base.autoneg = AUTONEG_DISABLE;
+		cmd->base.port = PORT_MII;
+		return 0;
+	}
+
+	return -EOPNOTSUPP;
+}
+
+static int ftgmac100_set_link_ksettings(struct net_device *netdev,
+					const struct ethtool_link_ksettings *cmd)
+{
+	struct ftgmac100 *priv = netdev_priv(netdev);
+
+	if (!priv->phylink)
+		return -EOPNOTSUPP;
+
+	return phylink_ethtool_ksettings_set(priv->phylink, cmd);
+}
+
+static int ftgmac100_nway_reset(struct net_device *netdev)
+{
+	struct ftgmac100 *priv = netdev_priv(netdev);
+
+	if (!priv->phylink)
+		return -EOPNOTSUPP;
+
+	return phylink_ethtool_nway_reset(priv->phylink);
+}
+
 static void ftgmac100_get_pauseparam(struct net_device *netdev,
 				     struct ethtool_pauseparam *pause)
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
 
-	mutex_lock(&priv->reset_lock);
-	pause->autoneg = priv->aneg_pause;
-	pause->tx_pause = priv->tx_pause;
-	pause->rx_pause = priv->rx_pause;
-	mutex_unlock(&priv->reset_lock);
+	if (!priv->phylink) {
+		mutex_lock(&priv->reset_lock);
+		pause->autoneg = 0;
+		pause->tx_pause = priv->tx_pause;
+		pause->rx_pause = priv->rx_pause;
+		mutex_unlock(&priv->reset_lock);
+		return;
+	}
+
+	phylink_ethtool_get_pauseparam(priv->phylink, pause);
 }
 
 static int ftgmac100_set_pauseparam(struct net_device *netdev,
 				    struct ethtool_pauseparam *pause)
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
-	struct phy_device *phydev = netdev->phydev;
 
-	mutex_lock(&priv->reset_lock);
-	priv->aneg_pause = pause->autoneg;
-	priv->tx_pause = pause->tx_pause;
-	priv->rx_pause = pause->rx_pause;
-	mutex_unlock(&priv->reset_lock);
-
-	if (phydev)
-		phy_set_asym_pause(phydev, pause->rx_pause, pause->tx_pause);
+	if (!priv->phylink) {
+		if (pause->autoneg)
+			return -EINVAL;
 
-	mutex_lock(&priv->reset_lock);
-	if (priv->opened && !priv->hw_quiesced && !priv->ext_reset_failed &&
-	    !(phydev && priv->aneg_pause))
-		ftgmac100_config_pause(priv);
-	mutex_unlock(&priv->reset_lock);
+		mutex_lock(&priv->reset_lock);
+		priv->tx_pause = pause->tx_pause;
+		priv->rx_pause = pause->rx_pause;
+		if (priv->opened && !priv->hw_quiesced &&
+		    !priv->ext_reset_failed)
+			ftgmac100_config_pause(priv);
+		mutex_unlock(&priv->reset_lock);
+		return 0;
+	}
 
-	return 0;
+	return phylink_ethtool_set_pauseparam(priv->phylink, pause);
 }
 
 static const struct ethtool_ops ftgmac100_ethtool_ops = {
 	.get_drvinfo		= ftgmac100_get_drvinfo,
 	.get_link		= ethtool_op_get_link,
-	.get_link_ksettings	= phy_ethtool_get_link_ksettings,
-	.set_link_ksettings	= phy_ethtool_set_link_ksettings,
-	.nway_reset		= phy_ethtool_nway_reset,
+	.get_link_ksettings	= ftgmac100_get_link_ksettings,
+	.set_link_ksettings	= ftgmac100_set_link_ksettings,
+	.nway_reset		= ftgmac100_nway_reset,
 	.get_ringparam		= ftgmac100_get_ringparam,
 	.set_ringparam		= ftgmac100_set_ringparam,
 	.get_pauseparam		= ftgmac100_get_pauseparam,
@@ -1570,9 +1612,9 @@ static int __ftgmac100_reset(struct ftgmac100 *priv)
 		netif_wake_queue(netdev);
 		__netif_tx_unlock_bh(txq);
 		/* Only driver-owned (PHY-less) links mutate carrier here;
-		 * phylib owns carrier whenever netdev->phydev is attached.
+		 * phylink owns carrier whenever priv->phylink is present.
 		 */
-		if (!netdev->phydev)
+		if (!priv->phylink)
 			netif_carrier_off(netdev);
 		if (priv->reset_retries < 5)
 			priv->reset_retries++;
@@ -1590,7 +1632,7 @@ static int __ftgmac100_reset(struct ftgmac100 *priv)
 	/* Setup everything again and restart chip */
 	ftgmac100_init_all(priv, true);
 	enable_irq(netdev->irq);
-	if (was_quiesced && !netdev->phydev) {
+	if (was_quiesced && !priv->phylink) {
 		netif_tx_lock_bh(netdev);
 		netif_carrier_on(netdev);
 		netif_tx_unlock_bh(netdev);
@@ -1611,132 +1653,103 @@ static void ftgmac100_reset_task(struct work_struct *work)
 	mutex_unlock(&priv->reset_lock);
 }
 
-static void ftgmac100_adjust_link(struct net_device *netdev)
+static void ftgmac100_mac_config(struct phylink_config *config,
+				 unsigned int mode,
+				 const struct phylink_link_state *state)
 {
+	struct net_device *netdev = to_net_dev(config->dev);
 	struct ftgmac100 *priv = netdev_priv(netdev);
-	struct phy_device *phydev = netdev->phydev;
-	bool tx_pause, rx_pause;
-	int new_speed;
 
-	/* If phylib turned carrier off while phydev->link is still set
-	 * (e.g. phy_start_cable_test() -> phy_link_down()), leave cached
-	 * link state untouched and avoid resetting the MAC.
-	 */
-	if (phydev->link && !netif_carrier_ok(netdev))
-		return;
+	mutex_lock(&priv->reset_lock);
+	netif_addr_lock_bh(netdev);
+	priv->interface = state->interface;
+	netif_addr_unlock_bh(netdev);
+	mutex_unlock(&priv->reset_lock);
+}
 
-	/* We store "no link" as speed 0 */
-	if (!phydev->link)
-		new_speed = 0;
-	else
-		new_speed = phydev->speed;
+static void ftgmac100_mac_link_down(struct phylink_config *config,
+				    unsigned int mode,
+				    phy_interface_t interface)
+{
+	struct net_device *netdev = to_net_dev(config->dev);
+	struct ftgmac100 *priv = netdev_priv(netdev);
 
 	mutex_lock(&priv->reset_lock);
+	netif_addr_lock_bh(netdev);
+	priv->cur_speed = 0;
+	priv->cur_duplex = 0;
+	netif_addr_unlock_bh(netdev);
+	mutex_unlock(&priv->reset_lock);
+}
 
-	/* Grab pause settings from PHY if configured to do so */
-	if (priv->aneg_pause) {
-		rx_pause = tx_pause = phydev->pause;
-		if (phydev->asym_pause)
-			tx_pause = !rx_pause;
-	} else {
-		rx_pause = priv->rx_pause;
-		tx_pause = priv->tx_pause;
+static void ftgmac100_mac_link_up(struct phylink_config *config,
+				  struct phy_device *phy, unsigned int mode,
+				  phy_interface_t interface, int speed,
+				  int duplex, bool tx_pause, bool rx_pause)
+{
+	struct net_device *netdev = to_net_dev(config->dev);
+	struct ftgmac100 *priv = netdev_priv(netdev);
+
+	mutex_lock(&priv->reset_lock);
+	if (!priv->opened) {
+		netif_addr_lock_bh(netdev);
+		priv->interface = interface;
+		netif_addr_unlock_bh(netdev);
+		mutex_unlock(&priv->reset_lock);
+		return;
 	}
 
-	/* Link hasn't changed, do nothing */
 	if (!priv->hw_quiesced &&
-	    new_speed == priv->cur_speed &&
-	    phydev->duplex == priv->cur_duplex &&
+	    interface == priv->interface &&
+	    speed == priv->cur_speed &&
+	    duplex == priv->cur_duplex &&
 	    rx_pause == priv->rx_pause &&
 	    tx_pause == priv->tx_pause) {
 		mutex_unlock(&priv->reset_lock);
 		return;
 	}
 
-	/* Print status if we have a link or we had one and just lost it,
-	 * don't print otherwise.
-	 */
-	if (new_speed || priv->cur_speed)
-		phy_print_status(phydev);
-
-	priv->cur_speed = new_speed;
-	priv->cur_duplex = phydev->duplex;
+	netif_addr_lock_bh(netdev);
+	priv->interface = interface;
+	priv->cur_speed = speed;
+	priv->cur_duplex = duplex;
+	netif_addr_unlock_bh(netdev);
 	priv->rx_pause = rx_pause;
 	priv->tx_pause = tx_pause;
-
-	/* Link is down, do nothing else */
-	if (!new_speed) {
-		mutex_unlock(&priv->reset_lock);
-		return;
-	}
-
 	__ftgmac100_reset(priv);
 	mutex_unlock(&priv->reset_lock);
 }
 
-static int ftgmac100_mii_probe(struct net_device *netdev)
+static const struct phylink_mac_ops ftgmac100_phylink_ops = {
+	.mac_config	= ftgmac100_mac_config,
+	.mac_link_down	= ftgmac100_mac_link_down,
+	.mac_link_up	= ftgmac100_mac_link_up,
+};
+
+static int ftgmac100_connect_phy(struct net_device *netdev)
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
-	struct platform_device *pdev = to_platform_device(priv->dev);
-	struct device_node *np = pdev->dev.of_node;
-	struct phy_device *phydev;
-	phy_interface_t phy_intf;
-	int err;
-
-	if (!priv->mii_bus) {
-		dev_err(priv->dev, "No MDIO bus available\n");
-		return -ENODEV;
-	}
+	struct device_node *np = priv->dev->of_node;
 
-	/* Default to RGMII. It's a gigabit part after all */
-	err = of_get_phy_mode(np, &phy_intf);
-	if (err)
-		phy_intf = PHY_INTERFACE_MODE_RGMII;
-
-	/* Aspeed only supports these. I don't know about other IP
-	 * block vendors so I'm going to just let them through for
-	 * now. Note that this is only a warning if for some obscure
-	 * reason the DT really means to lie about it or it's a newer
-	 * part we don't know about.
-	 *
-	 * On the Aspeed SoC there are additionally straps and SCU
-	 * control bits that could tell us what the interface is
-	 * (or allow us to configure it while the IP block is held
-	 * in reset). For now I chose to keep this driver away from
-	 * those SoC specific bits and assume the device-tree is
-	 * right and the SCU has been configured properly by pinmux
-	 * or the firmware.
-	 */
-	if ((priv->quirks & FTGMAC100_QUIRK_RGMII_ONLY_WARN) &&
-	    !phy_interface_mode_is_rgmii(phy_intf)) {
-		netdev_warn(netdev,
-			    "Unsupported PHY mode %s !\n",
-			    phy_modes(phy_intf));
-	}
-
-	phydev = phy_find_first(priv->mii_bus);
-	if (!phydev) {
-		netdev_info(netdev, "%s: no PHY found\n", netdev->name);
-		return -ENODEV;
-	}
+	if (!priv->phylink)
+		return 0;
 
-	phydev = phy_connect(netdev, phydev_name(phydev),
-			     &ftgmac100_adjust_link, phy_intf);
+	if (priv->legacy_mdio) {
+		struct phy_device *phydev;
 
-	if (IS_ERR(phydev)) {
-		netdev_err(netdev, "%s: Could not attach to PHY\n", netdev->name);
-		return PTR_ERR(phydev);
+		if (!priv->mii_bus) {
+			netdev_err(netdev, "No MDIO bus available\n");
+			return -ENODEV;
+		}
+		phydev = phy_find_first(priv->mii_bus);
+		if (!phydev) {
+			netdev_info(netdev, "no PHY found\n");
+			return -ENODEV;
+		}
+		return phylink_connect_phy(priv->phylink, phydev);
 	}
 
-	/* Indicate that we support PAUSE frames (see comment in
-	 * Documentation/networking/phy.rst)
-	 */
-	phy_support_asym_pause(phydev);
-
-	/* Display what we found */
-	phy_attached_info(phydev);
-
-	return 0;
+	return phylink_of_phy_connect(priv->phylink, np, 0);
 }
 
 static void ftgmac100_teardown(struct ftgmac100 *priv)
@@ -1788,25 +1801,26 @@ static int ftgmac100_open(struct net_device *netdev)
 	if (priv->use_ncsi && !priv->ndev)
 		return -ENODEV;
 
+	err = ftgmac100_connect_phy(netdev);
+	if (err)
+		return err;
+
 	mutex_lock(&priv->reset_lock);
 
 	netif_addr_lock_bh(netdev);
 	priv->resetting = true;
 	netif_addr_unlock_bh(netdev);
 
-	/* Allocate ring buffers  */
+	/* Allocate ring buffers */
 	err = ftgmac100_alloc_rings(priv);
 	if (err) {
 		netdev_err(netdev, "Failed to allocate descriptors\n");
 		mutex_unlock(&priv->reset_lock);
-		return err;
+		goto err_phy;
 	}
 
-	/* When using NC-SI we force the speed to 100Mbit/s full duplex,
-	 *
-	 * Otherwise we leave it set to 0 (no link), the link
-	 * message from the PHY layer will handle setting it up to
-	 * something else if needed.
+	/* When using NC-SI we force 100Mbit/s full duplex on RMII.
+	 * Otherwise phylink mac_link_up() configures the negotiated link.
 	 */
 	if (priv->use_ncsi) {
 		priv->cur_duplex = DUPLEX_FULL;
@@ -1845,14 +1859,13 @@ static int ftgmac100_open(struct net_device *netdev)
 		goto err_alloc;
 	}
 	priv->opened = true;
-	if (!netdev->phydev || priv->use_ncsi)
+	if (!priv->phylink)
 		netif_carrier_on(netdev);
 	mutex_unlock(&priv->reset_lock);
 
-	if (netdev->phydev) {
-		/* If we have a PHY, start polling */
-		phy_start(netdev->phydev);
-	}
+	if (priv->phylink)
+		phylink_start(priv->phylink);
+
 	if (priv->use_ncsi) {
 		/* Start the NCSI device */
 		err = ncsi_start_dev(priv->ndev);
@@ -1863,8 +1876,6 @@ static int ftgmac100_open(struct net_device *netdev)
 	return 0;
 
 err_ncsi:
-	if (netdev->phydev)
-		phy_stop(netdev->phydev);
 	ftgmac100_teardown(priv);
 	netif_carrier_off(netdev);
 	return err;
@@ -1877,6 +1888,9 @@ static int ftgmac100_open(struct net_device *netdev)
 err_hw:
 	ftgmac100_free_rings(priv);
 	mutex_unlock(&priv->reset_lock);
+err_phy:
+	if (priv->phylink)
+		phylink_disconnect_phy(priv->phylink);
 	return err;
 }
 
@@ -1886,12 +1900,14 @@ static int ftgmac100_stop(struct net_device *netdev)
 
 	if (priv->ndev)
 		ncsi_stop_dev(priv->ndev);
-	if (netdev->phydev)
-		phy_stop(netdev->phydev);
+	if (priv->phylink)
+		phylink_stop(priv->phylink);
 
 	ftgmac100_teardown(priv);
 
-	if (!netdev->phydev || priv->use_ncsi)
+	if (priv->phylink)
+		phylink_disconnect_phy(priv->phylink);
+	else
 		netif_carrier_off(netdev);
 
 	return 0;
@@ -1933,13 +1949,25 @@ static int ftgmac100_set_features(struct net_device *netdev,
 	return err;
 }
 
+static int ftgmac100_ioctl(struct net_device *netdev, struct ifreq *ifr, int cmd)
+{
+	struct ftgmac100 *priv = netdev_priv(netdev);
+
+	if (!netif_running(netdev))
+		return -EINVAL;
+	if (!priv->phylink)
+		return -EOPNOTSUPP;
+
+	return phylink_mii_ioctl(priv->phylink, ifr, cmd);
+}
+
 static const struct net_device_ops ftgmac100_netdev_ops = {
 	.ndo_open		= ftgmac100_open,
 	.ndo_stop		= ftgmac100_stop,
 	.ndo_start_xmit		= ftgmac100_hard_start_xmit,
 	.ndo_set_mac_address	= ftgmac100_set_mac_addr,
 	.ndo_validate_addr	= eth_validate_addr,
-	.ndo_eth_ioctl		= phy_do_ioctl,
+	.ndo_eth_ioctl		= ftgmac100_ioctl,
 	.ndo_tx_timeout		= ftgmac100_tx_timeout,
 	.ndo_set_rx_mode	= ftgmac100_set_rx_mode,
 	.ndo_set_features	= ftgmac100_set_features,
@@ -1992,22 +2020,6 @@ static int ftgmac100_setup_mdio(struct net_device *netdev)
 	return 0;
 }
 
-static void ftgmac100_phy_disconnect(struct net_device *netdev)
-{
-	struct ftgmac100 *priv = netdev_priv(netdev);
-	struct phy_device *phydev = netdev->phydev;
-
-	if (!phydev)
-		return;
-
-	phy_disconnect(phydev);
-	if (of_phy_is_fixed_link(priv->dev->of_node))
-		of_phy_deregister_fixed_link(priv->dev->of_node);
-
-	if (priv->use_ncsi)
-		fixed_phy_unregister(phydev);
-}
-
 static void ftgmac100_ncsi_handler(struct ncsi_dev *nd)
 {
 	if (unlikely(nd->state != ncsi_dev_state_functional))
@@ -2064,14 +2076,26 @@ static bool ftgmac100_has_child_node(struct device_node *np, const char *name)
 	return ret;
 }
 
+static void ftgmac100_init_phylink_config(struct ftgmac100 *priv)
+{
+	priv->phylink_config.dev = &priv->netdev->dev;
+	priv->phylink_config.type = PHYLINK_NETDEV;
+	priv->phylink_config.mac_capabilities = MAC_SYM_PAUSE | MAC_ASYM_PAUSE |
+						MAC_10 | MAC_100 | MAC_1000;
+
+	__set_bit(PHY_INTERFACE_MODE_MII,
+		  priv->phylink_config.supported_interfaces);
+	__set_bit(PHY_INTERFACE_MODE_RMII,
+		  priv->phylink_config.supported_interfaces);
+	__set_bit(PHY_INTERFACE_MODE_GMII,
+		  priv->phylink_config.supported_interfaces);
+	phy_interface_set_rgmii(priv->phylink_config.supported_interfaces);
+}
+
 static int ftgmac100_probe_ncsi(struct net_device *netdev,
 				struct ftgmac100 *priv,
 				struct platform_device *pdev)
 {
-	struct device_node *np = pdev->dev.of_node;
-	struct phy_device *phydev;
-	int err;
-
 	if (!IS_ENABLED(CONFIG_NET_NCSI)) {
 		dev_err(&pdev->dev, "NCSI stack not enabled\n");
 		return -EINVAL;
@@ -2079,33 +2103,12 @@ static int ftgmac100_probe_ncsi(struct net_device *netdev,
 
 	dev_info(&pdev->dev, "Using NCSI interface\n");
 	priv->use_ncsi = true;
+	priv->interface = PHY_INTERFACE_MODE_RMII;
 	priv->ndev = ncsi_register_dev(netdev, ftgmac100_ncsi_handler);
 	if (!priv->ndev)
 		return -EINVAL;
 
-	phydev = fixed_phy_register(&ncsi_phy_status, np);
-	if (IS_ERR(phydev)) {
-		dev_err(&pdev->dev, "failed to register fixed PHY device\n");
-		err = PTR_ERR(phydev);
-		goto err_register_ndev;
-	}
-	err = phy_connect_direct(netdev, phydev, ftgmac100_adjust_link,
-				 PHY_INTERFACE_MODE_RMII);
-	if (err) {
-		dev_err(&pdev->dev, "Connecting PHY failed\n");
-		goto err_register_phy;
-	}
-
-	phy_support_asym_pause(phydev);
-
 	return 0;
-err_register_phy:
-	fixed_phy_unregister(phydev);
-err_register_ndev:
-	if (priv->ndev)
-		ncsi_unregister_dev(priv->ndev);
-	priv->ndev = NULL;
-	return err;
 }
 
 static int ftgmac100_probe_dt(struct net_device *netdev,
@@ -2113,48 +2116,70 @@ static int ftgmac100_probe_dt(struct net_device *netdev,
 			      struct ftgmac100 *priv,
 			      struct device_node *np)
 {
-	struct phy_device *phy;
+	phy_interface_t phy_intf;
+	struct phylink *pl;
 	int err;
 
-	if (of_get_property(np, "use-ncsi", NULL))
+	if (of_property_read_bool(np, "use-ncsi"))
 		return ftgmac100_probe_ncsi(netdev, priv, pdev);
 
 	if (of_phy_is_fixed_link(np) ||
-	    of_get_property(np, "phy-handle", NULL)) {
-		/* Support "mdio"/"phy" child nodes for ast2400/2500
-		 * with an embedded MDIO controller. Automatically
-		 * scan the DTS for available PHYs and register
-		 * them. 2600 has an independent MDIO controller, not
-		 * part of the MAC.
-		 */
-		phy = of_phy_get_and_connect(priv->netdev, np,
-					     &ftgmac100_adjust_link);
-		if (!phy) {
-			dev_err(&pdev->dev, "Failed to connect to phy\n");
-			return -EINVAL;
+	    of_property_present(np, "phy-handle")) {
+		if (of_property_match_string(np, "managed",
+					     "in-band-status") >= 0) {
+			dev_err(&pdev->dev,
+				"In-band status mode is not supported\n");
+			return -EOPNOTSUPP;
 		}
 
-		/* Indicate that we support PAUSE frames (see comment in
-		 * Documentation/networking/phy.rst)
-		 */
-		phy_support_asym_pause(phy);
+		err = of_get_phy_mode(np, &phy_intf);
+		if (err)
+			phy_intf = PHY_INTERFACE_MODE_NA;
 
-		/* Display what we found */
-		phy_attached_info(phy);
+		ftgmac100_init_phylink_config(priv);
+		priv->interface = phy_intf;
+		pl = phylink_create(&priv->phylink_config, of_fwnode_handle(np),
+				    phy_intf, &ftgmac100_phylink_ops);
+		if (IS_ERR(pl))
+			return PTR_ERR(pl);
+
+		priv->phylink = pl;
 		return 0;
 	}
 
 	if (!ftgmac100_has_child_node(np, "mdio")) {
-		/* Support legacy ASPEED devicetree descriptions that
-		 * decribe a MAC with an embedded MDIO controller but
-		 * have no "mdio" child node. Automatically scan the
-		 * MDIO bus for available PHYs.
+		/* Support legacy ASPEED devicetree descriptions that describe
+		 * a MAC with an embedded MDIO controller but have no "mdio"
+		 * child node. Verify a PHY is present on the MDIO bus during
+		 * probe and attach it via phylink on open().
 		 */
-		err = ftgmac100_mii_probe(netdev);
-		if (err) {
-			dev_err(priv->dev, "MII probe failed!\n");
-			return err;
+		if (!priv->mii_bus) {
+			dev_err(priv->dev, "No MDIO bus available\n");
+			return -ENODEV;
+		}
+		if (!phy_find_first(priv->mii_bus)) {
+			netdev_info(netdev, "no PHY found\n");
+			return -ENODEV;
 		}
+
+		err = of_get_phy_mode(np, &phy_intf);
+		if (err)
+			phy_intf = PHY_INTERFACE_MODE_RGMII;
+
+		if ((priv->quirks & FTGMAC100_QUIRK_RGMII_ONLY_WARN) &&
+		    !phy_interface_mode_is_rgmii(phy_intf))
+			netdev_warn(netdev, "Unsupported PHY mode %s !\n",
+				    phy_modes(phy_intf));
+
+		ftgmac100_init_phylink_config(priv);
+		priv->interface = phy_intf;
+		priv->legacy_mdio = true;
+		pl = phylink_create(&priv->phylink_config, of_fwnode_handle(np),
+				    phy_intf, &ftgmac100_phylink_ops);
+		if (IS_ERR(pl))
+			return PTR_ERR(pl);
+
+		priv->phylink = pl;
 	}
 
 	return 0;
@@ -2230,7 +2255,6 @@ static int ftgmac100_probe(struct platform_device *pdev)
 	/* Enable pause */
 	priv->tx_pause = true;
 	priv->rx_pause = true;
-	priv->aneg_pause = true;
 
 	/* MAC address from chip or random one */
 	err = ftgmac100_initial_mac(priv);
@@ -2297,6 +2321,9 @@ static int ftgmac100_probe(struct platform_device *pdev)
 	priv->rx_vlan = !!(netdev->features & NETIF_F_HW_VLAN_CTAG_RX);
 	priv->new_rx_vlan = priv->rx_vlan;
 
+	if (!priv->phylink)
+		netif_carrier_off(netdev);
+
 	/* register network device */
 	err = register_netdev(netdev);
 	if (err) {
@@ -2309,7 +2336,8 @@ static int ftgmac100_probe(struct platform_device *pdev)
 	return 0;
 
 err:
-	ftgmac100_phy_disconnect(netdev);
+	if (priv->phylink)
+		phylink_destroy(priv->phylink);
 	if (priv->ndev)
 		ncsi_unregister_dev(priv->ndev);
 	return err;
@@ -2343,7 +2371,8 @@ static void ftgmac100_remove(struct platform_device *pdev)
 	 */
 	cancel_delayed_work_sync(&priv->reset_task);
 
-	ftgmac100_phy_disconnect(netdev);
+	if (priv->phylink)
+		phylink_destroy(priv->phylink);
 }
 
 static const struct ftgmac100_match_data ftgmac100_match_data_ast2400 = {
-- 
2.98.0.rc2.307.g244b56dba8-goog


