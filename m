Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB00606A31A
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 23:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Q8jJCSAm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsyrc3Wx9z2yk0;
	Mon, 21 Dec 2026 10:53:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797755887;
	cv=none; b=k0SlKaLdCAvRMlOWbXDwZTm8bbsTPsqEwilWRH1isscQJYavBii9xy+WUK5KQ7lGZqNo4qQ9mMm+nl5fnG2NmUVmLFFUTRhe5ROdUAAscAqewGIbAhoYVuZlMJPQr771eVLCRVzLpHUCxTsbIyBPMRQ/VySu4MqZALTnxVzUakRamtZvyTRnlHR3IlUOCROQmu4knlIMgY7UyaXv18BX0uXjjrgK2b9yU2v43yiwLSB2NZ4vYlhqx3df+6luBEctaLIBYkYi6+ZQhSfl8lTTvE2MsxWA0i97Rhj2+0MgnylHFA9YRcJJOCJ6KAdgf0NbzVUJN4ekLFmH0Axv5LZrQA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797755887; c=relaxed/relaxed;
	bh=e5wOtuV7GZuMvGC0DyxhGATZDNdJnc9M29GVcI9tD6o=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=OdJE9b8XB++pAd426hq/AUXZ3KmByuQueWdeFWM5yhzKBIrs9Jw5CfnT0Z1thxxbN6NMdLuxowvpNk66PeokYhmKdi2BtSXGSdSgxa9imInJgY11tD5x0oAfHI4wufmdzyuczrcn+ops4txkbi/8R0/MRwjbr2QgLn5jEkP60aozrffJowYy+5spyaAfWMt99wVOxYchfDLU2NWud+irKrmAnmyCgqrheBrplY0HrQcxACYcVjS9ltzB2CDLPAZq3FHXxGMq3/EemFtcbtuHWLTjQSvOSu4L2REEvjwcD7vwoZeLQA5nxB9xZZJ5rZBHqHny/EnbTrx4QG/jVZF4xw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Q8jJCSAm; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Q8jJCSAm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62e.google.com (mail-pl1-x62e.google.com [IPv6:2607:f8b0:4864:20::62e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsZXZ1t9Kz30VT
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 19:38:06 +1100 (AEDT)
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f0213202fdso17713055ad.3
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 00:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755884; x=1798360684; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e5wOtuV7GZuMvGC0DyxhGATZDNdJnc9M29GVcI9tD6o=;
        b=Q8jJCSAmMgfCtGmSJnfMANhsnJ33kHKOZ+k8yWy/9SfOeu0LRzGL5+NMAq9TkH0j2n
         kcqYDh/yOXbT3BbtIG/1RKMIijZi/f/7cC5/N09N3UvlxJy7HKKfZsRtsH6gV3yNYMce
         xcnpO6TD4fZoiikBGHGUdCNdKHtWiuReKJYZq5oXqunR3Q5ov+wiBXRe8OCoDhJJbMB5
         wyDIPsqijX5+9zxgNLerVgooXAc65tHCzksqCpaSwecodNd8JBMAueLa6z3GTvqsNFH5
         lDdTs7uG0uPyDSRlMuIH6lgcnOZEaZ7h1g0rBQT2x+yG9SqXfIGtbnvSSuQBy4lzwsOS
         qCGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755884; x=1798360684;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e5wOtuV7GZuMvGC0DyxhGATZDNdJnc9M29GVcI9tD6o=;
        b=WeOxxA8DrblVPrCHcheMoMRIc3OQ17TWB4+3nAJvJoynynU39F0TqK/0NdrrnXaAMJ
         2KDVjrdLFYZiTEUZKQRIokR7yia/vlGAxthRYpYCSuL20N/Kp4pLaTmXhMePRho+AUKX
         ZNLfM58hxSVKkB15jw3cU/XNL3NAxkN3lA4Z0duev32Yd6ND1Au0fP6LURcT1KAftyDZ
         sSb9alZ8StCL26G5+XeCZTjozWKGrrMMSty8TMLTX2te77qSlMVPKjJucLpcQh18VgLs
         ewJeIFmq2B1T69v/iY8kiPPkNM2d88G2n7jPLbsnDsaoWijO49T8y/QUwK1Popvc70Dg
         ulOA==
X-Forwarded-Encrypted: i=1; AL+hErFqZIM/0psT4XwK876EKXZ52d0Ypz+UaAqRSRP1yb0QoUmJ2qIUkXIZwV4gvWtSf9p29IQ4qujYtMOqPA8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHryrDJZyNFwJBDz73VvkRtY8lVO5t7UWLN6ZvufZW8pO85fece
	sRZcAwB3VVmUdUWxn9UDabNx+4P9saiVBgAQKn8esag4U5WWS+EFObmzxCePT5P5YJ4=
X-Gm-Gg: AZFdTZdRldm2WI7F+Chtijlg+hlab5q5vErOKW1nz9KzA8DU3S60DN8Ln7HXFc5VOun
	MVn9oU6QqFlqrJ9cdUsJWrQfb1diji1Wg6U4Q3sHiBiORTzaCFbnO5RNK5BEvtdo1It91jnS5bF
	UAEQayo1iPIpEFs6LUvsE3sCNEmwFtpaqLNxpr9ISv5XBrYVcJbCqB6ml3TxOVwXA9myYxMCvla
	HdLrm6xVKhIsvQO1zKtegSX9LR6ypqr/ojMjTCgcwFMrnZqHavYPHZKq7J5nkWUIcagjRSbWdP1
	1EC+xeioXKaMdGLEA8TYjQ0a6KGzPxcQkW5k6U1VFwLSDqvGWO/VToQI2/1mVAbuBzhtHZqP5Gx
	EDjmFT7Bs2F/SqnbyFrl64fJLz2VjiERk/GYcy0Qe/Cxi7YVl3H8j9RC7EfmsUmlUdKp5e49mKa
	qTtzBRzPCKsS97vDOLKWIQKlTg/QdY5l8XYRadNKywYXuFUdOrfIKY+zzE4LFOfChMViyDOlv7F
	l7zC0grSWdoV4DtIAcQ8JofrfG2cBe1qJcg7x62W1wkUOSmzTAy/LavSV2FLJ/HnJJkgZEnqJco
	Rw961HbXssWUhFHIc3yPcg+2R0dy3gEPS6/0iX5ePUTPgWeuR5Zv0ZsO9D8QcLlhAhv42zK/IC2
	GHTX0NAIGdubiIXsrc3FRXBSqf+/wajNOGn9dkY6SmeuyZwhdMO275d1U
X-Received: by 2002:a17:903:1a6f:b0:2f5:6ab8:dd46 with SMTP id d9443c01a7336-2f590d90cd6mr34012205ad.19.1797755883607;
        Sun, 20 Dec 2026 00:38:03 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:03 -0800 (PST)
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
Subject: [PATCH net v3 00/11] net: ftgmac100: Fix TX SG, NC-SI pause, and Aspeed probe/reset bugs
Date: Sun, 20 Dec 2026 08:37:51 +0000
Message-ID: <20261220083800.1-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To keep this series focused for the merge window, v3 splits out the
larger reset/locking restructure into a separate net-next series and
keeps only the 11 small, self-contained bug fixes for net.

We have been running similar fixes in production across large fleets of
Aspeed AST2600 and AST2700 systems as these issues surfaced under real
workloads, verified against the Faraday FTGMAC100 and Aspeed
AST2400/AST2500/AST2600/AST2700 datasheets.

Summary of fixes:
- Hardware register & allocation fixes (patches 1-2): restore AST2600
  MAC58 (TM) in ftgmac100_init_hw() across resets, and honor the gfp
  argument in ftgmac100_alloc_rx_buf().
- Scatter-gather TX & ring fixes (patches 3-7): free TX descriptors in
  ring order to avoid wrapped SG skb UAF and reset ring pointers cleanly,
  reload nr_frags after ftgmac100_prep_tx_csum(), validate the IPv4
  header before reading protocol (with eth_skb_pad() after csum prep),
  count TX stats once per multi-fragment packet, and reject TX rings
  smaller than TX_THRESHOLD.
- Cleanup, NC-SI, and Aspeed reset/MAC fixes (patches 8-11): remove
  obsolete ndo_poll_controller, preserve symmetric pause frames on NC-SI
  fixed PHY with phy_support_asym_pause(), guard optional reset control
  and phydev dereference (skipping when priv->rst is NULL, priv->mii_bus
  is present, or netdev->phydev is NULL), and restore MAC_MADR/MAC_LADR
  after probe clock enable with a readback flush.

Changes in v3:
- Split out the locking/quiescing restructure and external reset failure
  recovery (v2 patches 9, 10, and the recovery half of patch 12) into a
  companion net-next modernization RFC series for the next cycle.
- Patch 9: Switched back from phy_support_sym_pause() to
  phy_support_asym_pause() so the MAC's asymmetric pause capability is
  accurately declared.
- Patch 10: Reduced to the minimal NULL-pointer and embedded-MDIO guard
  around the optional reset control block.

Hardware verification:
- Four AST2600 platforms (5.15 backport, including dual-MAC NC-SI and
  1Gbps RGMII/fixed-link) and one AST2700A2 platform (6.18 backport):
  verified 128/128 rings, NETIF_F_SG enabled, TM=0x18000000,
  IER=0x0000019D, FCR=0x00100405 on AST2700 use-ncsi, 15k-21k zero-copy
  SG TX bursts (1428B) + 16 MiB TCP SG streams, concurrent multicast and
  ring-resize stress, unbind/rebind chip MAC preservation, link flaps,
  and warm reboots.
- Compiled per-commit against mainline (14f0bcf3021b, W=1 KCFLAGS=-Werror,
  CONFIG_NETPOLL=y/n, CONFIG_NET_NCSI=y/n, arm and arm64).

Related patches:
- clk: "[PATCH v2] clk: aspeed: Add dummy read after reset deassert and
  clock ungate" (sent separately, independent)
- reset: "[PATCH] reset: aspeed: Add dummy read after reset deassert"
  (sent separately, independent)
- net-next: "[RFC PATCH net-next 00/07] net: ftgmac100: Locking cleanup,
  phylink, page_pool, and 64-bit stats" (stacked on top of this series
  for parallel review while net-next is closed)
- aspeed/dt: "ARM: dts: aspeed: g6: Add resets to MAC nodes" (held until
  the net-next locking/quiescing series lands)

v1: https://lore.kernel.org/netdev/20261218085656.3904602-1-william@wkennington.com/
v2: https://lore.kernel.org/netdev/20261219070147.2228631-1-william@wkennington.com/

William A. Kennington III (11):
  net: ftgmac100: Program AST2600 TM register in ftgmac100_init_hw()
  net: ftgmac100: Honor gfp argument in ftgmac100_alloc_rx_buf()
  net: ftgmac100: Free TX buffers in ring order and reset pointers on
    ring init
  net: ftgmac100: Reload nr_frags after TX checksum preparation
  net: ftgmac100: Validate IP header before reading protocol in TX csum
  net: ftgmac100: Count TX stats once per multi-fragment packet
  net: ftgmac100: Reject TX ring sizes too small for TX_THRESHOLD
  net: ftgmac100: Remove obsolete ndo_poll_controller
  net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
  net: ftgmac100: Guard optional reset control and phydev dereference
  net: ftgmac100: Restore MAC address after probe clock enable

 drivers/net/ethernet/faraday/ftgmac100.c | 118 +++++++++++++----------
 1 file changed, 68 insertions(+), 50 deletions(-)


base-commit: 14f0bcf3021bd53d58a5a0edaa37c64521f9c6f0
-- 
2.98.0.rc2.307.g244b56dba8-goog


