Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6B2606A32F
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 00:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=oBmprLoX
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMWd0jyTz3bZf;
	Sun, 20 Dec 2026 11:21:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797663723;
	cv=none; b=W+m/oJEFljzsAgzZOhprtZDLG1gSdamOtypqsXjQFvrWMMH5/qZ9TulU5IB/6/cYODT3LbX6pwyS72NN82MlHvzFMTCNboOk+xH72R7J/lPT6zCHrPrcfG4WGSxFbBb2jXlt4pf5p20w47B+amb3ySoYudCCOMaxIDqxBjMje3KmjfGbC8pXOuCJ4r+n882G4UNWot+dzDZV0g/AMHC/kZeeFj8A++REJvBSCAGep3QhHmfMUilZ2gDRTnMIlB6NzynBI+zJltNno8kRYITJkgfALxdMZYQQoPy0XvyGFVR4ILcwKQcYkldSm3YW3oMhRZcPyKyg+FedZTHDgvMDIw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797663723; c=relaxed/relaxed;
	bh=VJVK29lYXDdfy63ymq7ucWrC8Db7wwtrA8a45xm5pVA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=LwcZzOXyniZk2MHyWvLphu6q9haZ62GzOX9S7edYWU52/0PB/xAvEMrdexbzLZ2+DEroxQD4QLB2prq6H2vP/qhLmn/tDzHsQUC1MCGwXPCY+lFJZIHPbOcvAOq6zJKCD26gcWRhO3zVGbJXclloldwM1uU49YhGFmijaBdX9y96S5yBuk+qgQ5tYlJhDyL/D3m4/jl4xzUXIrtkKcdVTGzSAnOP7+qskdhfo7NqJOozxo2iTuIqBtTHkE6PpCx3HCRI9OkunVy9Odwd+UcKqUlSxVSS9oAf/cTbYLyevlMop5qzzej/IJoB+UsUVqypUbpW9WCsHuCCIvJb5g3c7A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=oBmprLoX; dkim-atps=neutral; spf=pass (client-ip=209.85.214.181; helo=mail-pl1-f181.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=oBmprLoX;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.214.181; helo=mail-pl1-f181.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrwSB3rTlz3c0n
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 18:02:02 +1100 (AEDT)
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f045b921caso15234275ad.3
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 23:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663720; x=1798268520; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VJVK29lYXDdfy63ymq7ucWrC8Db7wwtrA8a45xm5pVA=;
        b=oBmprLoX9ulHQ6ExLbtzdHjDe3yrnOx9E+NdtX2pOaY0CMGvxlYqqezIFTi0WuZt1U
         uKXCoxKn4NL8FrssytlDya3y3xxI8XBkqk7FLG8b31GGQvvM1YlaKrG1fzjyX6+KIMkD
         paxj6KXFTFzh2BmU3V7ErlUXb41nqC21LDiGNa5Fxl5+Pw7DXgKl4dH8QygqR+O1RU0s
         p6VEXtsLZDUU/4j7j/7DXSuXdm742beceh4ag/hplIyUsCMdUXqJ3OgPmLcMKdYuWQOw
         lne9fFINTVoVh4UqUyDYJu9CyHKUguBEhfUXR2SNqzeJdk+ZAxh3UGT7DuC4zViJB1bI
         VHEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663720; x=1798268520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VJVK29lYXDdfy63ymq7ucWrC8Db7wwtrA8a45xm5pVA=;
        b=tuKbsEA1wjDCdlH68a8MeIcCnjDJkTnKv+xFLuxydHCjUU3QDmr0HlWEyrtu1WesBp
         /7LvdnqRqLB8M913u0hr2F+SfEFA+hzVh0n0NSl6h8zm8jX4iirdVi1YYe/v9mx5XVb2
         83S/cgDuDndnvMYvxtwyvyoRyxAJ+uI0gcQ3+wzXsQpZvVgyASMzTronN5tfMvQsbV/W
         wB28q3kbEfi9NpN5tMC246lGBCmGigz1FxkdXL+Bzy9/HU3+dj43SEPidhiaG0m5sFBz
         2P6jO46+/gwtRAaYRiWC7hqL+/EEpOKSjsMOohm5F7JlxBufSVML+VWwmWgoc1PFlauk
         eOiw==
X-Forwarded-Encrypted: i=1; AL+hErH5dt9Xytr986VHMeg03xN+OhRNFQoTLa5UL4X06Rqzkn8HjMLzAzy+pImWcjaiIk2M754wSjaCce8yoto=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHOTjCpIhax9F5aV7ReDT8U2ZCVo1pqCuQxzKM7IgX/roisqmpz
	AR0NSP+HR7gs4mRjGrFLcRK+bhBPNbCI23lZDJk7RcsSSA4fVgdBGPz42qX7RU4z5zHmyFSZzgn
	95C2CP6A=
X-Gm-Gg: AZFdTZfYtpU4uUH+LiGMmZIkRKAwqciZb8Fot/DobLcldAzjo2zTz19CbyAvb09VUUE
	xOCmrqfhls+2RC+ps7+2M56lXDam0rgujh6moAAtJHBubE03NEIskw/7yUq9uAsfIwXqFXTP87X
	lBg4ebIJbMmNJWH6zUoZUTa2ldGmjGJMHRugm5m3ppQJca4ZnWyt2SxB6jhRMrm7s3kipsMUuCD
	NCVCpY7WngV1h7hPDB1GLetjrzFqvDFn71lT164MAnfuSoy+nrNjwp0Ml4Ocs96MXfmSThj7+Nm
	GJfFuUgeQTzOhVj6WIxTdGMLz4MNm/L7VnoEcqnTyCYo2Djlu7x8hF+lBwgH0jAInvTU27WtZgI
	yfw7y4NOP/wLJVAwelu0TotRdu+gwdnmgwnp3mqFopf2rLKxWbGj+4I+BnSk3McCxljd3cIEmht
	ShUeVeiKkWOzWpVfRpVo8I/sDsju5JCbg2fq3XeExEWOBzN8UfB6Wt4sUhJA2azFYsPTA7kXpZx
	RnXgSNkRaqqGZAYJSsQ3UhRLfOfhxLYQFpH11Su+8VIjFlt9GvkmeEJB8YqrT3FshKT39CI3Ors
	V/aU+WhixuSC8WKbpcqoHaUiQZfqykzFImLywgtaTING4MbN7qRHUIBP1Bw2WO3YuCbYmKhNitZ
	UE9O8lhaQsMTE7Dg3dNUtGxbiPVGTyd75GzgI
X-Received: by 2002:a17:903:1a08:b0:2f5:47c4:7f84 with SMTP id d9443c01a7336-2f58ccbd1cdmr7797965ad.34.1797663719925;
        Fri, 18 Dec 2026 23:01:59 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:59 -0800 (PST)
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
Subject: [PATCH net v2 11/13] net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
Date: Sat, 19 Dec 2026 07:01:45 +0000
Message-ID: <20261219070147.2228631-12-william@wkennington.com>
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

ftgmac100_probe() initializes priv->tx_pause, priv->rx_pause, and
priv->aneg_pause to true, and ftgmac100_open() programs FCR flow
control before starting NC-SI and calling phy_start(). Commit
e24a6c874601 ("net: ftgmac100: Get link speed and duplex for NC-SI")
attached a fixed PHY (ncsi_phy_status) with .pause = 0
and .asym_pause = 0 without calling phy_support_sym_pause(). Because
swphy only sets LPA_PAUSE_CAP when state->pause is 1, the fixed PHY
state machine immediately resolved phydev->pause = 0 in
ftgmac100_adjust_link(), disabling flow control and triggering a
spurious full MAC/SCU reset during NC-SI startup.

Set .pause = 1 in ncsi_phy_status (keeping .asym_pause = 0) and call
phy_support_sym_pause() on the NC-SI fixed PHY so fixed-link fake
autoneg resolves symmetric pause matching the driver defaults without a
spurious reset. Asymmetric pause can still be configured directly in
FCR via ethtool -A <dev> autoneg off rx <on|off> tx <on|off>.

Fixes: e24a6c874601 ("net: ftgmac100: Get link speed and duplex for NC-SI")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Changes in v2:
- Switched phy_support_asym_pause(phydev) to
  phy_support_sym_pause(phydev) to match .pause = 1, .asym_pause = 0.
- Clarified swphy fake-autoneg resolution and ethtool -A asymmetric
  pause control in the commit message.

 drivers/net/ethernet/faraday/ftgmac100.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index a11839fde1b7e..6e2ba3dc637ce 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -68,7 +68,7 @@ static struct fixed_phy_status ncsi_phy_status = {
 	.link = 1,
 	.speed = SPEED_100,
 	.duplex = DUPLEX_FULL,
-	.pause = 0,
+	.pause = 1,
 	.asym_pause = 0
 };
 
@@ -1947,6 +1947,8 @@ static int ftgmac100_probe_ncsi(struct net_device *netdev,
 		goto err_register_phy;
 	}
 
+	phy_support_sym_pause(phydev);
+
 	return 0;
 err_register_phy:
 	fixed_phy_unregister(phydev);
-- 
2.98.0.rc2.307.g244b56dba8-goog


