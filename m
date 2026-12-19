Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D5F606A32F
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 00:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=hUelR1Fp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMWZ2JTkz30fh;
	Sun, 20 Dec 2026 11:21:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797663711;
	cv=none; b=ZtOdzdok8rd0POBGgpNnLX6eUjxhdzErQXnl4NdFjiVcroD9A9vjdrZSNdl6kLMUwyuHomEN81rBFAXnJVeXVuajC44fXG5Gxo4/m+5qQDU/LmxGAZrtHI/4jwZoCp6tuZ0wosPcgfFhFidlhxXXzk7Q1zLxZ/cQQ4Pp3O/lxB6rBet9EE09SUkO+vmfQmA+CWrnYWg1GyrvsYfwsQ4Ipnrzyxi6quel1PPg82I2bJPlPWSXG7eyKyW5TftyX/VMUkVkCsomUGprQx3F66UNArllL8G9bR33nH2MqrH4Xf6ZBufrDbrPWjvVkjD43ZuyPByGxvEfDGwrxbcv0xCg3g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797663711; c=relaxed/relaxed;
	bh=mNV+0Fs6NeEy1/eZ/xJOQiXC0s3npt2Y78WL2croNSQ=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=BbvJTo4rrIqMopEIQFlwC1WsEXtv1POYRqbREc3iofEGStC+h2SmbTGdfuDEqIyFp5MP3CH7Ln4p0lV4ZW8PVH18SIyuzn5yWA0OjkaOdcByk271d66tiNXYxrDlFhV9FCFWJ0bqr7eUS50AOxfPhmg2H+BruN+/ltZfFci8z/97M84Rx+1S91rwTh66en8GEEszhKLWaZsTStqSveNSUojcaEpW1VCl0g2CBpb6W/J33lWGP4wJNn+FBEKpLQkbxerYLjDOTv/knWXMhUyeK+T5n3Zm+lqQRonvN+URRNhhPdfaXTeSFHJosio5XEwT29BBe6/ysxWrT+Z5AKYHZQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=hUelR1Fp; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62b; helo=mail-pl1-x62b.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=hUelR1Fp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::62b; helo=mail-pl1-x62b.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62b.google.com (mail-pl1-x62b.google.com [IPv6:2607:f8b0:4864:20::62b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrwRz12zhz2y2f
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 18:01:50 +1100 (AEDT)
Received: by mail-pl1-x62b.google.com with SMTP id d9443c01a7336-2f4f5bf835dso20031255ad.1
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 23:01:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663709; x=1798268509; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mNV+0Fs6NeEy1/eZ/xJOQiXC0s3npt2Y78WL2croNSQ=;
        b=hUelR1Fp7hXq6+beIc9LrxzocCOzCH7D5raT1Kk0pnw4L5iNzKATNrm3XG6X0/iBEb
         rQikFWlh9Qckq/d64GwqBNtknPfEDlEjWMnZd+5iTEx/rSJpnNVg7Ha9gdmLnbtXmkf7
         kadbMkVA5oBrVDIe3CN7ul3MUEG9gRrNaQ2GCs/KJzu6TiYlHAtNCx0nUeTCIVw/KsJW
         +L2pDca2Z/DAG8LzLgUfdpIRLU/JxV1qep58pq7rubWK9qNgcWYtZ9c9pHXK5EX/keAM
         MHcQA6rfkWTvnys6oAzYWRC91FImgLpxF4B6+2mcT0ds2RAYx3AQLkPhIQt3esvz+tvp
         7rmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663709; x=1798268509;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mNV+0Fs6NeEy1/eZ/xJOQiXC0s3npt2Y78WL2croNSQ=;
        b=qbm1VXcsug2/WPZdDcpAuc21Dj2Od+cwH/53lNefNXE3fQIZTarP1J5ez01RtstFBl
         wpDfOOaozESXnQUdhBRYZHfP3IHB0zCxTq4DzLaSa0srIn/A0aKLCUWjVIED4XWdgFJO
         K3RfMhzSYHAB8i4pKTSI6Ufx1lOPA3E7hT9U+mZjNzpDlmS9GXa9mTTLYQEQlWkiDCAX
         3TC8fDISMwpi/bj+ZWcVyLPR74ptYxManXBT4Uy9mJYQN9azftQWCcmZM7/DnmWGnegY
         sFeKKLplBhOkncUKMJhHWKBJjS8GJFYZmKatxHtX7I0691B01DOZ+/tSoiD5KWsevBqy
         kUvg==
X-Forwarded-Encrypted: i=1; AL+hErHH04jxB9C9lp5xK2KgpqsAbzj7ZfXeJoK66lEMnW8vXSEQHE7AeTFPnLeSj29aNXt5ItfE4t6s/rTcqb8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEM61aQYSAClBEgbOKS8Kx8KA9X/qc+hIKunHQhPTyNwgjU2DPu
	lpATPC8L7MWm7q1taWFm3H1UWOV9tWsLq91AUH5eQci0uBGnyc3U8QVrXrjC9ofAaTu9Iihajyx
	YEtgfxSU=
X-Gm-Gg: AZFdTZdpWKN/mS7mwgmRj9zklBgIPfzalA+UthACegfM3m0KY5FirJ5Rf9Rw3dLt3Qm
	4R8hSAF1Cpzdz0gTpmZFIc1/WiGehq8oNQHgU9aZMPPhXva6q7o5L7yI+2s/i9p3HU7pPY56SZC
	6Fm+7JYPNiJgWmW2bqIvAtkQSdvt6hdaDNDCF0o9AdW0j+fEXf5jCn9MLKWbhhzggSNJB8WlfbZ
	kaTq+Nk/pFdXjBKV6QUyE60QJipoxWqXWluGpCiDeFh/HyMHpc32ofa2pFAcvJyBuHcvkIKbWtp
	F3CFwYXkvzmxNiOhLAbq1iMLCYOLbuHVwadlxgqNbFApfHHTUFMvvDPNfhXV3SapK5CFowoZaIi
	ihc/8eH5Ix3AbKrdJ+tS2q5g6AQbpIX/mGRnW7aawOemvyyctU67uqingzYTOQjrOXky3g3hYn3
	oqLIpYtU7TWhRe3kCqcPErbBpf6nEFGMyFR9u/j6WikiqqmGDA92EMYXpd81FL38rmYqxAPXqLC
	kTlj1AZ9vD1HvlyBW3TySsIFA9lqbJvyO/1FagablRpgna82Nsgy0xPle0BxeKBjNMHffQz0T78
	DF+VrB4ee7ovJLPTPYo4w8ooAExkrISBjWp7JFf77uGu1ZKYp5GiYkwYE2moUHgry0oWRg7j+em
	a0uMVJ/e8WQ1IWezK1yJjDkq57DUqEwahPN0=
X-Received: by 2002:a17:902:ec90:b0:2f5:33eb:ac24 with SMTP id d9443c01a7336-2f58cb3ad33mr7541945ad.2.1797663708523;
        Fri, 18 Dec 2026 23:01:48 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:48 -0800 (PST)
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
Subject: [PATCH net v2 00/13] net: ftgmac100: Fix TX SG, reset/locking races, and Aspeed RMII SCU reset
Date: Sat, 19 Dec 2026 07:01:34 +0000
Message-ID: <20261219070147.2228631-1-william@wkennington.com>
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We have been running similar fixes in production for years across large
fleets of Aspeed AST2600 and AST2700 systems as these issues surfaced
under real workloads. Those downstream patches have gone through several
review and debugging cycles and evolved into this series, verified
against the Faraday FTGMAC100 and Aspeed AST2400/AST2500/AST2600/AST2700
datasheets.

Summary of fixes:
- Hardware register & allocation fixes (patches 1-2): restore AST2600
  MAC58 (TM) in ftgmac100_init_hw() across SCU resets, and honor the gfp
  argument in ftgmac100_alloc_rx_buf().
- Scatter-gather TX & ring fixes (patches 3-7): free TX descriptors in
  ring order to avoid wrapped SG skb UAF and reset ring pointers cleanly,
  reload nr_frags after ftgmac100_prep_tx_csum(), validate the IPv4
  header before reading protocol (with eth_skb_pad() after csum prep),
  count TX stats once per multi-fragment packet, and reject TX rings
  smaller than TX_THRESHOLD.
- Reset, locking, and NC-SI fixes (patches 8-13): remove obsolete
  ndo_poll_controller, serialize resets against interrupts/NAPI/reset
  paths without rtnl_lock or phydev->lock violations, preserve symmetric
  pause frames on NC-SI fixed PHY, guard optional SCU resets (skipping
  when embedded MDIO shares the reset domain and handling reset failures
  safely), and restore MAC_MADR/MAC_LADR after probe clock enable.

Changes in v2 (addressing Andrew Lunn's review comments):
- Patch 10: Dropped all phydev->lock manipulation from the driver,
  made ftgmac100_set_ringparam() and ftgmac100_set_features() execute
  __ftgmac100_reset() synchronously under rtnl_lock() instead of punting
  to reset_task, and reused netif_addr_lock_bh() instead of adding a new
  driver spinlock.
- Patch 11: Switched ftgmac100_probe_ncsi() from
  phy_support_asym_pause() to phy_support_sym_pause() to match
  .pause = 1, .asym_pause = 0, and documented swphy resolution and
  ethtool -A behavior.
- Patch 12: Dropped read_poll_timeout(reset_control_status, ...) from
  ftgmac100_pulse_scu_reset() in favor of reset_control_deassert()'s
  contract (fixing the Aspeed clock and reset controllers in companion
  patches). Replaced netif_device_detach()/attach() on reset failure
  with a quiesced TX-drop path under __netif_tx_lock_bh(txq) and a
  delayed_work exponential-backoff retry (1s..30s) without racing phylib
  carrier state.

Hardware verification:
- Four AST2600 platforms (5.15 backport, including dual-MAC NC-SI and
  1Gbps RGMII/fixed-link) and one AST2700A2 platform (6.18 backport):
  verified 128/128 rings, NETIF_F_SG enabled, TM=0x18000000,
  IER=0x0000019D, 15k-21k zero-copy SG TX packets (1428B) + 16 MiB TCP
  SG streams, concurrent multicast/synchronous-ring-reset/TX stress
  races, unbind/rebind MAC preservation, link flaps, and warm reboots
  with zero errors or dmesg warnings.
- Compiled against mainline (W=1 KCFLAGS=-Werror, CONFIG_NETPOLL=y/n,
  CONFIG_NET_NCSI=y/n, arm and arm64).

Related patches sent separately to their respective trees:
- clk: "[PATCH v2] clk: aspeed: Add dummy read after reset deassert and
  clock ungate" (independent)
- reset: "[PATCH] reset: aspeed: Add dummy read after reset deassert"
  (independent)
- net-next: "net: ftgmac100: Segment SoC quirks via match_data flags"
  (cleanup refactor on top of this series)
- aspeed/dt: "ARM: dts: aspeed: g6: Add resets to MAC nodes" (depends at
  runtime on this series landing first)

v1: https://lore.kernel.org/netdev/20261218085656.3904602-1-william@wkennington.com/

William A. Kennington III (13):
  net: ftgmac100: Program AST2600 TM register in ftgmac100_init_hw()
  net: ftgmac100: Honor gfp argument in ftgmac100_alloc_rx_buf()
  net: ftgmac100: Free TX buffers in ring order and reset pointers on
    ring init
  net: ftgmac100: Reload nr_frags after TX checksum preparation
  net: ftgmac100: Validate IP header before reading protocol in TX csum
  net: ftgmac100: Count TX stats once per multi-fragment packet
  net: ftgmac100: Reject TX ring sizes too small for TX_THRESHOLD
  net: ftgmac100: Remove obsolete ndo_poll_controller
  net: ftgmac100: Serialize reset against interrupts and NAPI
  net: ftgmac100: Fix rtnl_lock deadlock and serialize reset paths
  net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
  net: ftgmac100: Guard optional SCU reset and handle reset failure
    safely
  net: ftgmac100: Restore MAC address after probe clock enable

 drivers/net/ethernet/faraday/ftgmac100.c | 544 +++++++++++++++--------
 1 file changed, 370 insertions(+), 174 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog


