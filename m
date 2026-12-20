Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E719606A31A
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 23:52:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=L4RA6j/D
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsyqS0jnDz2yk6;
	Mon, 21 Dec 2026 10:52:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797755916;
	cv=none; b=R+OHHCNgTzgcYAy7vHoQ2iGBamWDYkl3K1be/CXoRM0hETBo2ucLCGgM1f2u+MeGvvwBW8nuTTxcO4metzOfl6LoqgoCXUJuIPgnaVtkoH9XHEKwpxhTJDUhckCbYCo+J57sxS2cwWP1HDMEdIkMZSJ50KcRV8EktqY6SqApozBoTyX/rgo4k9ybyTDrzsPNslLPAwcRf7B2a6aQ5vzotUtMbyf0d7hiIQcDOhsk8WMHM9K0lu0gSRLsRUVecQw5Q+cO3kT04Tn3uPVzYZyAZxDNnBRQM9+m3rU+3qNoG0/nl4JhJS4p5bgoMaXe5iPzVOxGysXLMr+EuyETYHdaiw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797755916; c=relaxed/relaxed;
	bh=UlcUSNMKkk490UVcBNDGIP2US+5uIlqPKVbnIPmNqqU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=oevpatdp7hxPr9YIG1z3vhwr5tWuMLw2PbeJkdpu9qjDPGi42HQz/2PTFoT6IDtokSl+hZJGWxVF7nPoS4l/+uaEMNo4aNiT5+nTPidWbzIfh9RqgnfT1H0Zh3WyIsGr4zJRY5td/MD7ceknqI5e0/d1Cx6ZMIlUMA5EKIaGQqH0AW6r/6NaDtwPQWl/q5hDhKAmrLM/NiCUI7VfwABr5FLLUlza1XUBI1d5qbqvGH9I+wwT33nWXniTyH1gDm+uDA1AdnEFgoyFKD9sTxDT8+cZXSsZppxhkMa5+ejM1w6ExFuQefiHH4eH7L7MHYX5OM35vcfW+lEl7Jd4iOwSag==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=L4RA6j/D; dkim-atps=neutral; spf=pass (client-ip=209.85.214.177; helo=mail-pl1-f177.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=L4RA6j/D;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.214.177; helo=mail-pl1-f177.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsZY80dlqz30W9
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 19:38:36 +1100 (AEDT)
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f47a869962so13957315ad.3
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 00:38:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755914; x=1798360714; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UlcUSNMKkk490UVcBNDGIP2US+5uIlqPKVbnIPmNqqU=;
        b=L4RA6j/DAzXe2YAFQyQBZef+Xq96WqOsPid40VxaX71B/SutW+aFz5pLLBTsQNtM4r
         IsKpnyzAbU5xlF0GbXj7z6lSYS+dTDm5+duM97aVA1fWBssOMZGF0K+xEtA00+jfL0ID
         jAisATY1tzwQf4bjuy4ppFCJ1062njsa4ZumwMgFzssU+yeZAQv647quU+jl3h6cnKZF
         +Fz++khTdBmvbIrEL4eVBKoiroePLvM9vQPo5DighRrpTvfu14LrZfD/s3ZXX9xMhK+X
         VuQVOmuIh/NTaAd2ETkiHD9KwCAgzn4osw6gSpwrjJac2R8IbWakAJ44VEP/kSWoiJ85
         xEow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755914; x=1798360714;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UlcUSNMKkk490UVcBNDGIP2US+5uIlqPKVbnIPmNqqU=;
        b=YaZd4sDlK8dUsx/Iey/OpMU2m2975v7Jza7zvNh02V6q+NTVi2j01/GTfZUbiY0LkX
         JuImM5QMY5e6COaRogkebCZaKW39kYrr+P52cmRdlMtg6gILjcpHTQCOaIPczGSwkRD6
         m3Aa582HfSgKN8JCjab3Y2hMrM6Qo/9Zrn11I5AizV0bkpXq66JrMkTeA5FLWidwKejs
         oz5O9+vtFsn/PZQdMT9dBlo9jkzO00hFyzwxzq9x4345FthlBCCV0EG0VkNq/jULp+Z9
         1bvPOkF3rS2BGHGxTOmMsTYT5X9akK0nPQ6umMTmxt7Bq2fu54hqMI4guw+gat0RBkEB
         u5Bw==
X-Forwarded-Encrypted: i=1; AL+hErH2ScOwRrREu40NMvw2addCn5W5fim6yMPGlIuxWl9L6KU+yzrKI2ITPD0Sif2+mn2Jm4U8SCh/sR/ogAo=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHZ1oK6CvjGvlK+og/v3FNxmN/8sdijSXl/LiGngbB2G4tv/NJ1
	WhRKAnudUcgX6aRK4f2djWVsQZ8cRXuIVcJR71PIFZPQJgtEJH8LsnZVjIeElqz6Z8w=
X-Gm-Gg: AZFdTZcz2iaNRnuqYdGpK18ptBjyerFQa11pPVwxl/ba9UPfTCcf4K3JS1FU3a+VREz
	cKPRIFeSUIrWBT6hTsIoNJVahu7JuuZZQIdZYZ21DdeV8pWcw8O75O6tq77ScvcT6P6MsOCEHJR
	+vdbxtK4vvoTa8UaRF1nDgIPdc0NCAeyd60/l1jYwEZVMAVW/cseMDTsfEOlyABnd6o5g5xjyaB
	QCe992MXmNZ0jVLzdrcMbFJtCYmi6YlBWgYkohIpwFleHBmWEX9hiWu1q3v6zOedmgj13hLRna7
	jkmxKuvHFJzKErDv2gAsBWj6Vtb6GkRMJhoWl5PNxdRQB2s2qVQwNDLkxOuNVJLWPqaRIgPRMwV
	0NXQ3rWL5a6a5of7noUuEE6/WDwQ7z1hSM7XwCqpip2ILmlNUdiFQC+rxE6CDEpbnGVVTiEHqnO
	w7ozNEUhyEuV7ocufm2kbgCpXf3ufggMXMKSmBTKsqyG/DoR4+NRbysm45mDM3TePjNVjZ0wRKh
	rCQLbANXsD75cIkNQgnJ44v9CIMw2qYQrsXB3Nd8WEiZnNQZIEK9BzJiUAKegg0W5VGhlpwBXEM
	NT3ajzEJLL6gYhEIr+SNbhCoFN2mPpWV5OuEAxIKK4nhkux8b9FMY9OHtEUvVd0Ux5rG40EiQN7
	qwKMvgnia8zjCWE4W7M33Wpk5dZxHBRiWBsA=
X-Received: by 2002:a17:902:dac7:b0:2f1:6bb:55e4 with SMTP id d9443c01a7336-2f58cccdfbcmr31488645ad.44.1797755913763;
        Sun, 20 Dec 2026 00:38:33 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15724895ad.33.2026.12.20.00.38.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:33 -0800 (PST)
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
Subject: [RFC PATCH net-next 1/7] net: ftgmac100: Segment SoC quirks via match_data flags
Date: Sun, 20 Dec 2026 08:38:26 +0000
Message-ID: <20261220083900.1-2-william@wkennington.com>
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

Replace scattered mac_id comparisons and priv->is_aspeed checks with
explicit per-compatible quirk flags in struct ftgmac100_match_data
describing each hardware difference verified against the Faraday
FTGMAC100 and Aspeed AST2400/AST2500/AST2600 datasheets:
- FTGMAC100_QUIRK_EDOR_BIT30: ring-end descriptor bit at bit 30
- FTGMAC100_QUIRK_ASPEED_CLK: Aspeed MACCLK/RCLK rate management
- FTGMAC100_QUIRK_EMBEDDED_MDIO: MAC-embedded MDIO bus (non-AST2600)
- FTGMAC100_QUIRK_LEGACY_MDIO: clear MAC40[31] legacy MDIO select
- FTGMAC100_QUIRK_NO_TX_CSUM: AST2400 broken HW TX checksum
- FTGMAC100_QUIRK_NO_NCSI_TX_CSUM: AST2600 broken NC-SI TX checksum
- FTGMAC100_QUIRK_TM_DEFAULT: AST2600 MAC58 (TM) 0x18000000 setting
- FTGMAC100_QUIRK_RMII_RESET: Aspeed RMII SCU reset control requirement
- FTGMAC100_QUIRK_RGMII_ONLY_WARN: warn on non-RGMII legacy MII probe

This keeps SoC-specific behavior declarative in the match table and
avoids adding further mac_id branches for future SoC variants.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 81 ++++++++++++++----------
 1 file changed, 48 insertions(+), 33 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 0163d95de2074..570f746e98c3c 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -33,15 +33,19 @@
 
 #define DRV_NAME	"ftgmac100"
 
-enum ftgmac100_mac_id {
-	FTGMAC100_FARADAY = 1,
-	FTGMAC100_AST2400,
-	FTGMAC100_AST2500,
-	FTGMAC100_AST2600
-};
+/* SoC hardware quirk flags */
+#define FTGMAC100_QUIRK_EDOR_BIT30		BIT(0)
+#define FTGMAC100_QUIRK_ASPEED_CLK		BIT(1)
+#define FTGMAC100_QUIRK_EMBEDDED_MDIO		BIT(2)
+#define FTGMAC100_QUIRK_LEGACY_MDIO		BIT(3)
+#define FTGMAC100_QUIRK_NO_TX_CSUM		BIT(4)
+#define FTGMAC100_QUIRK_NO_NCSI_TX_CSUM		BIT(5)
+#define FTGMAC100_QUIRK_TM_DEFAULT		BIT(6)
+#define FTGMAC100_QUIRK_RMII_RESET		BIT(7)
+#define FTGMAC100_QUIRK_RGMII_ONLY_WARN		BIT(8)
 
 struct ftgmac100_match_data {
-	enum ftgmac100_mac_id mac_id;
+	u32 quirks;
 };
 
 /* Arbitrary values, I am not sure the HW has limits */
@@ -77,7 +81,7 @@ struct ftgmac100 {
 	struct resource *res;
 	void __iomem *base;
 
-	enum ftgmac100_mac_id mac_id;
+	u32 quirks;
 
 	/* Rx ring */
 	unsigned int rx_q_entries;
@@ -134,7 +138,6 @@ struct ftgmac100 {
 
 	/* Misc */
 	bool need_mac_restart;
-	bool is_aspeed;
 };
 
 static int ftgmac100_reset_mac(struct ftgmac100 *priv, u32 maccr)
@@ -168,7 +171,8 @@ static int ftgmac100_reset_and_config_mac(struct ftgmac100 *priv)
 	 * line exists or when this MAC hosts an embedded MDIO bus sharing
 	 * the MAC reset domain.
 	 */
-	if (priv->is_aspeed && priv->rst && !priv->mii_bus &&
+	if ((priv->quirks & FTGMAC100_QUIRK_RMII_RESET) &&
+	    priv->rst && !priv->mii_bus &&
 	    priv->netdev->phydev &&
 	    priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII) {
 		int err;
@@ -353,7 +357,7 @@ static void ftgmac100_init_hw(struct ftgmac100 *priv)
 	iowrite32(reg, priv->base + FTGMAC100_OFFSET_TPAFCR);
 
 	/* Disable ast2600 problematic HW arbitration */
-	if (priv->mac_id == FTGMAC100_AST2600)
+	if (priv->quirks & FTGMAC100_QUIRK_TM_DEFAULT)
 		iowrite32(FTGMAC100_TM_DEFAULT,
 			  priv->base + FTGMAC100_OFFSET_TM);
 }
@@ -1558,7 +1562,8 @@ static int ftgmac100_mii_probe(struct net_device *netdev)
 	 * right and the SCU has been configured properly by pinmux
 	 * or the firmware.
 	 */
-	if (priv->is_aspeed && !(phy_interface_mode_is_rgmii(phy_intf))) {
+	if ((priv->quirks & FTGMAC100_QUIRK_RGMII_ONLY_WARN) &&
+	    !phy_interface_mode_is_rgmii(phy_intf)) {
 		netdev_warn(netdev,
 			    "Unsupported PHY mode %s !\n",
 			    phy_modes(phy_intf));
@@ -1762,8 +1767,7 @@ static int ftgmac100_setup_mdio(struct net_device *netdev)
 	if (!priv->mii_bus)
 		return -EIO;
 
-	if (priv->mac_id == FTGMAC100_AST2400 ||
-	    priv->mac_id == FTGMAC100_AST2500) {
+	if (priv->quirks & FTGMAC100_QUIRK_LEGACY_MDIO) {
 		/* The AST2600 has a separate MDIO controller */
 
 		/* For the AST2400 and AST2500 this driver only supports the
@@ -1965,7 +1969,7 @@ static int ftgmac100_probe_dt(struct net_device *netdev,
 static int ftgmac100_probe(struct platform_device *pdev)
 {
 	const struct ftgmac100_match_data *match_data;
-	enum ftgmac100_mac_id mac_id;
+	u32 quirks;
 	struct resource *res;
 	int irq;
 	struct net_device *netdev;
@@ -1978,9 +1982,9 @@ static int ftgmac100_probe(struct platform_device *pdev)
 		match_data = of_device_get_match_data(&pdev->dev);
 		if (!match_data)
 			return -EINVAL;
-		mac_id = match_data->mac_id;
+		quirks = match_data->quirks;
 	} else {
-		mac_id = FTGMAC100_FARADAY;
+		quirks = FTGMAC100_QUIRK_EMBEDDED_MDIO;
 	}
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -2008,7 +2012,7 @@ static int ftgmac100_probe(struct platform_device *pdev)
 	priv = netdev_priv(netdev);
 	priv->netdev = netdev;
 	priv->dev = &pdev->dev;
-	priv->mac_id = mac_id;
+	priv->quirks = quirks;
 	INIT_WORK(&priv->reset_task, ftgmac100_reset_task);
 
 	/* map io memory */
@@ -2038,20 +2042,15 @@ static int ftgmac100_probe(struct platform_device *pdev)
 	if (err)
 		return err;
 
-	if (priv->mac_id == FTGMAC100_AST2400 ||
-	    priv->mac_id == FTGMAC100_AST2500 ||
-	    priv->mac_id == FTGMAC100_AST2600) {
+	if (priv->quirks & FTGMAC100_QUIRK_EDOR_BIT30) {
 		priv->rxdes0_edorr_mask = BIT(30);
 		priv->txdes0_edotr_mask = BIT(30);
-		priv->is_aspeed = true;
 	} else {
 		priv->rxdes0_edorr_mask = BIT(15);
 		priv->txdes0_edotr_mask = BIT(15);
 	}
 
-	if (priv->mac_id == FTGMAC100_FARADAY ||
-	    priv->mac_id == FTGMAC100_AST2400 ||
-	    priv->mac_id == FTGMAC100_AST2500) {
+	if (priv->quirks & FTGMAC100_QUIRK_EMBEDDED_MDIO) {
 		err = ftgmac100_setup_mdio(netdev);
 		if (err)
 			return err;
@@ -2069,7 +2068,7 @@ static int ftgmac100_probe(struct platform_device *pdev)
 		goto err;
 	}
 
-	if (priv->is_aspeed) {
+	if (priv->quirks & FTGMAC100_QUIRK_ASPEED_CLK) {
 		err = ftgmac100_setup_clk(priv);
 		if (err)
 			goto err;
@@ -2087,12 +2086,12 @@ static int ftgmac100_probe(struct platform_device *pdev)
 	if (priv->use_ncsi)
 		netdev->hw_features |= NETIF_F_HW_VLAN_CTAG_FILTER;
 
-	/* AST2400  doesn't have working HW checksum generation */
-	if (priv->mac_id == FTGMAC100_AST2400)
+	/* AST2400 doesn't have working HW checksum generation */
+	if (priv->quirks & FTGMAC100_QUIRK_NO_TX_CSUM)
 		netdev->hw_features &= ~NETIF_F_HW_CSUM;
 
 	/* AST2600 tx checksum with NCSI is broken */
-	if (priv->use_ncsi && priv->mac_id == FTGMAC100_AST2600)
+	if (priv->use_ncsi && (priv->quirks & FTGMAC100_QUIRK_NO_NCSI_TX_CSUM))
 		netdev->hw_features &= ~NETIF_F_HW_CSUM;
 
 	if (np && of_get_property(np, "no-hw-checksum", NULL))
@@ -2138,19 +2137,35 @@ static void ftgmac100_remove(struct platform_device *pdev)
 }
 
 static const struct ftgmac100_match_data ftgmac100_match_data_ast2400 = {
-	.mac_id = FTGMAC100_AST2400
+	.quirks = FTGMAC100_QUIRK_EDOR_BIT30 |
+		  FTGMAC100_QUIRK_ASPEED_CLK |
+		  FTGMAC100_QUIRK_EMBEDDED_MDIO |
+		  FTGMAC100_QUIRK_LEGACY_MDIO |
+		  FTGMAC100_QUIRK_NO_TX_CSUM |
+		  FTGMAC100_QUIRK_RMII_RESET |
+		  FTGMAC100_QUIRK_RGMII_ONLY_WARN,
 };
 
 static const struct ftgmac100_match_data ftgmac100_match_data_ast2500 = {
-	.mac_id = FTGMAC100_AST2500
+	.quirks = FTGMAC100_QUIRK_EDOR_BIT30 |
+		  FTGMAC100_QUIRK_ASPEED_CLK |
+		  FTGMAC100_QUIRK_EMBEDDED_MDIO |
+		  FTGMAC100_QUIRK_LEGACY_MDIO |
+		  FTGMAC100_QUIRK_RMII_RESET |
+		  FTGMAC100_QUIRK_RGMII_ONLY_WARN,
 };
 
 static const struct ftgmac100_match_data ftgmac100_match_data_ast2600 = {
-	.mac_id = FTGMAC100_AST2600
+	.quirks = FTGMAC100_QUIRK_EDOR_BIT30 |
+		  FTGMAC100_QUIRK_ASPEED_CLK |
+		  FTGMAC100_QUIRK_NO_NCSI_TX_CSUM |
+		  FTGMAC100_QUIRK_TM_DEFAULT |
+		  FTGMAC100_QUIRK_RMII_RESET |
+		  FTGMAC100_QUIRK_RGMII_ONLY_WARN,
 };
 
 static const struct ftgmac100_match_data ftgmac100_match_data_faraday = {
-	.mac_id = FTGMAC100_FARADAY
+	.quirks = FTGMAC100_QUIRK_EMBEDDED_MDIO,
 };
 
 static const struct of_device_id ftgmac100_of_match[] = {
-- 
2.98.0.rc2.307.g244b56dba8-goog


