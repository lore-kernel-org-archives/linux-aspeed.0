Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69B360A6F6A
	for <linux-aspeed@archiver.kernel.org>; Fri, 18 Dec 2026 08:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=DYqEj88O
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrM3M4t0Zz3bbf;
	Fri, 18 Dec 2026 19:57:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::529"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797584223;
	cv=none; b=oWh2NbrF12qfLRiks+YHX8bVgNhs+JXGJAaNq18jyCPrQqMfA+R+netiOjNuKrLNIPTLi2CI03R1kE4F0EXmxOM2O3HImDc6rHK9TdMRLWqFmmCk3VBbWgYT7Z0RlE187aeBfZETH5oowVX2UfGcYxrUDztKLNRt05Q4imBn1D4946QQkaPyVM0Q3/K2osf0hO4YSDrhCcoB8LR3GasPIVr1brPu6eMcQBGskKYhrok8Q4KIxv1bPv+fEOCE5bgRTA/CJQkInxDIsR0oK3NgT6u5sL0BAbEAow1wu1e3CFXnFdyxfzdhrEBP7DkEJzNl8LN8s2wpvh/0gs3HLsn4pg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797584223; c=relaxed/relaxed;
	bh=D7tQHRDche+mbYadlONpo0TqnhxYszh8v2j5KHUrb6o=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=MsLD0oTWx9cz6+lRo+nF0tCecCWAYPtrzZ/kCFF9rnB4k2kLcoduvhnYHBWEmXVWbGZevYIP/VVCMmtsZ4pBWV0p9kR3Q32i/yNhYB8wNqTiFXehWvBjI24vZaQkmQKZlbfzLYERPoLKTnxqPZxVYEEhOWheiS3t74us/KPr8/Ycun6qB97LAeWNWffFhs9XyThqFruXzEK3UEU+P2kak2e0Of2ZtHK9iVhACXpW1Xy+90yjEyJjBX/yujmmnYAPtyor6EfvuhSyLzf39v8iXQNCeT3RH8dlCW/abfU5K1OdLlVkQ+p1HGV+JsHkgV9hZcg+2o2NMPNRoDE8IdQXiw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=DYqEj88O; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::529; helo=mail-pg1-x529.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=DYqEj88O;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::529; helo=mail-pg1-x529.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x529.google.com (mail-pg1-x529.google.com [IPv6:2607:f8b0:4864:20::529])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrM3K58ttz30Vb
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 19:57:00 +1100 (AEDT)
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-ce150734d53so990492a12.0
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 00:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584219; x=1798189019; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D7tQHRDche+mbYadlONpo0TqnhxYszh8v2j5KHUrb6o=;
        b=DYqEj88O5X8VsBBiaiF4UrXTnoTSYiz3vLVfwpTVGwKV0wmgakG8m8tNIDglkqjC0t
         tlZEA92NTJzozQrvI/oN8GAc147ohdlulUvk8X8cQSBjvqnnIDaRH/K9d5BFyZO50GV0
         6qx3tlSWihceu+xocbrYdhYvi+mp/Voj7TVsDQQGGvyF4IVWNd7LBcIjXaR7HEcH9Ywg
         fSecIriMIk1SvyjYKQSSPQhBtYflZU8HwnReYhUkGK4K7hFsAg1z22o/YGO4u7M/ETkk
         NbuHA+arrd5TSm96ZEd7KOmarJsglu1yj/7waCBpO3UhOKYi8yNXoXJF4fGwNuXHa0UV
         SMTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584219; x=1798189019;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7tQHRDche+mbYadlONpo0TqnhxYszh8v2j5KHUrb6o=;
        b=H6QbNN7S8E9Yg5EouI1cZG+RwuNQA35lK04J3nLTRKSHhDXTfaFlsoK0G6AOLi+Dvm
         SH50kI/3V8BBelMJgMCjtAmaSIwhVtq5rw57L58BbPc573xX+uO6KhaROuo0qpuXUDpc
         PfFk23BO8rsKZFI2bjk2IdKEV7eJ5IEYQgK23f8wB09h/g4f/p6yToi4O3NsLWKd6GZo
         eyzAPXfDClCW/LSEtheN2q9Gkw8XEtC1jlSCs+2cCekj/m8S41wsEk2ZzTmGGSx0AT+D
         k21VQjo/iaO3y9VB53GtlGnQaccMJjzLGImftKvMPR4SqF6TzJED/wUSPAqziYE6ZLSq
         O0tw==
X-Forwarded-Encrypted: i=1; AL+hErFLZJQ16ejlp7x5HFJUvhARUvng0Azv4iGZzDoFlVEWM+eS2nQoiRAqStykp0d3bBaQQz+6piF+RXSS1eI=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHtJaev7Y+szl1b1hhrXbmJHZ6ExutDZxXXz1hmmz5U04OZJVcr
	wELNGUW2Sve7EvZu76Ges0NLCLXno6BUIZkCBKU2OWiVeQKc6+dk1Ub49IALfFhYAuXj6sGA++d
	xQwEIcKc=
X-Gm-Gg: AZFdTZc+nDSTorOvTHNkOPpIp/bK/a5juWSOz8rj8CM2BBX+yrKfyvlOBZ+WfjC7yFa
	UOxWqbZUPL5jGcOQ7xT1gaP7jojToCEZcb4U22FLLpFghbcPB5/znWSfwoxSy0yiltK/L36I3NK
	0wiEhxWGpvf2efAFwH2wbYpUWL9IZNojEh0E3tC2+bHPIeUH4HxKazCYcpnzY9Yb8Vjm4n+Qh1l
	sz+gDAZIUa/DZUC5zLjbmuGEVL5w2nasJC5ZtKpMhvUm7yn/YZp3FE7F5qvFseT5iVQmrCzfoqp
	/0v3U1dO3V2PNVKi6nuZMezASrqQJv7OZ84Ob7Bx8yThH9KvfGpb1V0+2We+5lT7gtGPORkhUDu
	VwxYGL/USsjjYlYXhEdr/gzg4ajVv3u8LC1Aj1mFIn90XXKVd64y2cM88vxj3GglzHUhckOMnZ4
	CrYE+tTXrMMikWNGRefJcgM7xPm0B+Ikdp1KpChdDAPYoCaMUPOXVDGUMgRmniYlDcEeBwpgUSk
	N+5eKk8mHo0HBgTIp8yJlXQlaFxBI2y3feRRGetEs6Y/+QkUIRlByq5jlcXa9AeOU2MxRSY3XON
	8crxT2/pQLBRFT4bPaZrn6HM6wfajCOkAgOLBeBb/ZaQNe1mjssozfpb3w9tKHu0Mrj736HzDMA
	f5igrBW1kWZwFFHKvEt8Hw43syKXN/K/PRTrvDvzvCk4RQwxi6njkCpY/
X-Received: by 2002:a05:6a20:c902:b0:41e:b126:1260 with SMTP id adf61e73a8af0-429ea783353mr4829854637.60.1797584218686;
        Fri, 18 Dec 2026 00:56:58 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.56.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:56:58 -0800 (PST)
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
Subject: [PATCH net 00/13] net: ftgmac100: Fix TX SG, reset/locking races, and Aspeed RMII SCU reset
Date: Fri, 18 Dec 2026 08:56:43 +0000
Message-ID: <20261218085656.3904602-1-william@wkennington.com>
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

We have been carrying earlier versions of several of these ftgmac100
fixes in production on Aspeed BMC fleets for years as we hit TX hangs,
reset/locking races, and RMII SCU reset regressions on real hardware.
Those downstream fixes went through multiple internal review and
refactoring cycles (cross-checked against the Faraday FTGMAC100 and
Aspeed AST2400/AST2500/AST2600/AST2700 datasheets) and evolved into
this upstream series, which also eliminates the need for downstream
workarounds such as disabling NETIF_F_SG or enlarging default ring
sizes.

Summary of fixes:
- Hardware register & allocation fixes (patches 1-2): restore AST2600 MAC58
  (TM) in ftgmac100_init_hw() across SCU resets, and honor the gfp argument
  in ftgmac100_alloc_rx_buf().
- Scatter-gather TX & ring fixes (patches 3-7): free TX descriptors in ring
  order to avoid wrapped SG skb UAF and reset ring pointers cleanly, reload
  nr_frags after ftgmac100_prep_tx_csum(), validate the IPv4 header before
  reading protocol (with eth_skb_pad() after csum prep), count TX stats once
  per multi-fragment packet, and reject TX rings smaller than TX_THRESHOLD.
- Reset, locking, and NC-SI fixes (patches 8-13): remove obsolete
  ndo_poll_controller, serialize resets against interrupts/NAPI/reset paths
  without rtnl_lock deadlocks or MACCR/MAHT races, preserve pause frames on
  NC-SI fixed PHY, guard optional SCU resets (skipping when embedded MDIO
  shares the reset domain and handling reset failures safely), and restore
  MAC_MADR/MAC_LADR after probe clock enable.

Hardware verification:
- Four AST2600 platforms (5.15 backport, including dual-MAC NC-SI and 1Gbps
  fixed-link) and one AST2700A2 platform (6.18 backport): verified 128/128
  rings, NETIF_F_SG enabled, TM=0x18000000, IER=0x0000019D, 15k real
  multi-fragment zero-copy SG TX packets (64B-1440B) + 16 MiB TCP SG streams,
  concurrent multicast/ring-reset/TX stress races, unbind/rebind MAC
  preservation, link flaps, and warm reboots with zero errors or dmesg
  warnings.
- Compiled against mainline (W=1 KCFLAGS=-Werror, CONFIG_NETPOLL=y/n,
  CONFIG_NET_NCSI=y/n, arm and arm64).

Related patches sent separately to their respective trees:
- clk: "clk: aspeed: Add dummy read after reset deassert" (independent,
  https://lore.kernel.org/r/20261218084215.3874832-1-william@wkennington.com)
- net-next: "net: ftgmac100: Segment SoC quirks via match_data flags"
  (cleanup refactor on top of this series)
- aspeed/dt: "ARM: dts: aspeed: g6: Add resets to MAC nodes" (depends at
  runtime on this series landing first)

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

 drivers/net/ethernet/faraday/ftgmac100.c | 484 +++++++++++++++--------
 1 file changed, 322 insertions(+), 162 deletions(-)

-- 
2.98.0.rc1.299.g237ac43ce3-goog


