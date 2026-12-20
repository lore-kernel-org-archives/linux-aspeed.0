Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31CC606A31A
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 00:01:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=oyKo3zE4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsz2H0fMWz308f;
	Mon, 21 Dec 2026 11:01:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797755916;
	cv=none; b=nDUEvPCg/uPT1LcAIqXOjg/eRVZHuxz57YQfcRtuhtAlZ1lQzTPUCiyZiRDs42P+FOwjkl5n0W5mbmt3wVdHbeuIxrSB0SreMP96NJYUBBv4N81WI3+ZKjUgR8DywZSKJYkOlQZRSO+kUgexD56vETS0aGrCL6RYKbSp44znFyz1tuUdknNc+i6O5yCVDr4il5hp37dg5OOE9liNikMo7MXZO6LCjedjysoSqStvcW4qpE9uNWVSxYN5ss/wdQCskYJ3PYrcGYm/N3EJtoErn39vvqRdZeDLgOmdQyVZfaPK02PE9Cl/vKjjZoUzKB/x/LAi4mpXLkAsYfkivtSxwg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797755916; c=relaxed/relaxed;
	bh=NU4tX0wYRSdOscX2qYFgZE0VNdaIL6TxVeT619Ez0GU=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=aqLRTGXVu89JWGfE2ocxyJwhBZ57DyNt9Eqgn+ghumfuyZYa7cJ1wZywmht7xhkWnLzKXHSGCcGatcJ8UojB85/uzMtbDK6lW6uw7jBQZv2XvWq/kUoG+xC8cZ0PbphnHjWIrJAuAoeWrK5HcxbMrvqkhimDZ+ir+Cq96+gegXvdb5399aTglwh8GzJjPw+U2/g3EVsLa4Tk5T3nCGRRwK2Vk/wU2rJ2066o7FuZJeYYlIVPePzA5ZvEj1kEd0BqR+EqJy5IJdBeuYCgsYXLQeZ7XKlFYOD7Rkr+RErV5lQJuSYxRhGV9q0VJAoGCVSzcss2h1irdyJqbYUK73bAvA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=oyKo3zE4; dkim-atps=neutral; spf=pass (client-ip=209.85.214.177; helo=mail-pl1-f177.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=oyKo3zE4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.214.177; helo=mail-pl1-f177.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsZY75qltz30VT
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 19:38:35 +1100 (AEDT)
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f045b921caso18554265ad.3
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 00:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755913; x=1798360713; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NU4tX0wYRSdOscX2qYFgZE0VNdaIL6TxVeT619Ez0GU=;
        b=oyKo3zE4NcVmkoZNdL3mtjixKrqzQ6+7Bv2bN37s7FDU68Y674gm7/dfNXkYcrKgLR
         S7iVCM+UMJJotaxgb9725TNAgbe6VS9RR1ml/3WTEEQdKElRSgWIHjlTP0q6b/mB/MSi
         2rjx2GjbgUNh5pwRcu+517k47QpgA7GVcslpkhBMvA0MlFldyfVLaCNiq2Gzd6TSezjQ
         3S/H7Z7UjumX5T5b/aQ3mFSVrTs3scZN1zUTqLVFqprUvmWCtTmMn9oPNPDYcgEyPH+0
         /AlzuT0qColeDBlB5rFmDgosiBUzlvLqa95IddDyLLq3s8DPg7qFHabka1EMWfrUPDF9
         R5Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755913; x=1798360713;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NU4tX0wYRSdOscX2qYFgZE0VNdaIL6TxVeT619Ez0GU=;
        b=X9aY4WxmoanPUK2vzVvmVC63r4USyJLNM7acLQ2C5S7G9qSpI6pay8p6SBQY7WGgQh
         JNI9ZxY3ya+MPcKskpQfNOULStpBXS3tAUPSEJCdN9r0ntRwVVq5y3T5lYnroNypYwih
         JW3GE+mAG1zfQOsBde9Rd1jegrCPSmAdxSxy4Ud9Nr0AEBUkhaJoRHNO4KA3HV8n48sD
         o3v9L/51xQMUBKNEcskLHQvmQrNlcC8ssd0CZFum+8CLOynJ8GwJI/7QwNecK+aBx0vk
         eNlG3qqfptcrqKclVA9CKNAP/1klVR5XmRPAn+gwsjmVb4L5/f9rCbnvt87+k6Z69wIX
         sGqg==
X-Forwarded-Encrypted: i=1; AL+hErHCjramTc6jvmCqZxU9TXrlDAXI66kPl6sE25gv9py84BQ1PDNLC52mHuYse/tHW3TDVo0WvudKG/t3gsE=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHJiqmDO++V18MfEpcWZ7XSPUk2G9ya0J58b986VCoZsWo7NJDT
	UCfn1UERKQUg4g/uH9vzmAGJiKdH8P8eOdHU4JLwTsUwFUBM+xFZHpJe9PzRwlVmmbM=
X-Gm-Gg: AZFdTZc2+NMBr37hzZsnS3fJwJ0Xzuwj+Co700QJhQH1oev3cKUUtI5YNTkniZR4sWC
	XKluEWFfqKrRUIgqC0mK1dGwRPJzf5O3uN9fTzXeqU1ejqNp7ZsM18toRLxhlrmPqU+NtBMk9Lz
	Py+0j/pAQRNdXD0czQLt4lXO88vsVuVvbNNtfwkPVxBQlvEK1sWH1lHn5+PMzFXIuUJmN/Ime63
	DMWEzyVZu6VRXjHZsdsG+yyytEA4HUVwi8G7sDVqhfv/ruTueEoNHNv3+Nl15pehzLHnVd9Y3KQ
	ZPGRshHBulXYO5nYLGgPjSdNaBqCv1HZxKsFKrLXauYIVnTXIoMAz0Qijpau7+slHLMOBUuixgK
	HubHhu5THVReGn4n8ZjmLDrn9Il+PiPac2+aR39t0N6h9Ab7lRof4g0XFMJVHF3hrlErPSm4A0r
	yS+skz+ZZVAWs+9B1Cf6AXPFfT/WKXLCdHG988Alm86yORX21xnO2vTTT5SQQY+cnRKPQqb9RMS
	P4BH9mmQTKvmLiQwOD6v9UZP5iRfGtBUQ11JPtLGdqjB9Fzps66NRlIyXg9ijPoeBwYYZerB+cr
	EEQk8YQnX3eBYjKXVRX1snOOv7fU71O9WrTBZ9QlFqkElq+EfMDYT3rH9lsqaKNt9aC7dwNIZ+g
	io0NE9NoWKhEQZUeb2LQfY3a+GOoUWduL+P0=
X-Received: by 2002:a17:902:d545:b0:2ef:dff3:47e7 with SMTP id d9443c01a7336-2f58ccbdc5cmr32807565ad.33.1797755913278;
        Sun, 20 Dec 2026 00:38:33 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15724895ad.33.2026.12.20.00.38.32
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
Subject: [RFC PATCH net-next 00/07] net: ftgmac100: Locking cleanup, phylink, page_pool, and 64-bit stats
Date: Sun, 20 Dec 2026 08:38:25 +0000
Message-ID: <20261220083900.1-1-william@wkennington.com>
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

This RFC series modernizes ftgmac100 on top of "[PATCH net v3 00/11]"
for early review while net-next is closed for the merge window. Once net
v3 is merged and net-next reopens, I will rebase onto net-next and drop
the RFC tag.

Depends-on: <20261220083800.1-1-william@wkennington.com>
Link: https://lore.kernel.org/netdev/20261220083800.1-1-william@wkennington.com/
Base tree: origin/master (14f0bcf3021b) + [PATCH net v3 00/11] (0f51445a5d6b)

Motivation:
During review of the earlier net reset-locking fixes, it became clear
that ftgmac100's legacy "lock the world" reset pattern (taking
rtnl_lock() and dropping/re-acquiring phydev->lock inside
ftgmac100_reset()) should be structurally fixed in net-next rather than
patched incrementally in net. Doing that refactor in net-next also opens
the door to modernizing link management (phylink), RX buffer management
(page_pool + napi_build_skb()), TX completion recycling
(napi_consume_skb()), and 64-bit per-CPU netstats.

Overview of patches:
1. Segment SoC quirks via match_data flags: replace scattered mac_id and
   is_aspeed checks with declarative per-compatible quirk bits verified
   against Faraday FTGMAC100 and Aspeed AST2400/AST2500/AST2600
   datasheets.
2. Close netdev before unregistering NC-SI device on remove: fix the
   ftgmac100_stop() -> ncsi_stop_dev() use-after-free when unbinding an
   UP NC-SI interface without re-introducing the netdev_run_todo()
   ptype_specific BUG_ON (close and detach priv->ndev under rtnl_lock(),
   then release rtnl_lock() before ncsi_unregister_dev() so
   disable_work_sync(&ndp->work) cannot deadlock, then
   unregister_netdev()).
3. Serialize reset paths and handle reset failure safely: replace
   rtnl_lock()/phydev->lock juggling in ftgmac100_reset() with
   priv->reset_lock strictly ordered below rtnl_lock() and PHY/phylink
   locks, drain in-flight DMA/SW_RST before external reset control, execute
   set_ringparam() and set_features() synchronously with rollback,
   quiesce IRQs/NAPI/TX/set_rx_mode() across reset, and handle reset
   failure safely via quiesced TX drop and capped exponential-backoff
   delayed_work retries.
4. Convert to phylink: replace phylib/fixed_phy management with phylink
   for phy-handle, DT fixed-link, and legacy embedded-MDIO auto-scan
   (keeping use-ncsi directly managed at 100Mbps/Full RMII so ndo_open()
   raises carrier synchronously before ncsi_start_dev() queues control
   frames and preserves direct ethtool -A FCR pause control).
5. Handle zero-length TX segments and use napi_consume_skb(): pull
   linear head if skb_headlen() == 0, skip zero-length frags without
   uncached DMA RMW on txdes0, and recycle TX skbs in NAPI poll via
   napi_consume_skb().
6. Convert RX path to page_pool and napi_build_skb(): switch RX ring
   from per-packet skb/dma_map_single churn to page_pool_alloc() with
   per-fragment truesize and RX_BUF_SIZE DMA sync, napi_build_skb() +
   skb_mark_for_recycle(), in-place descriptor reuse on drops, and
   page_pool_disable_direct_recycling() before netif_napi_del() so
   GRO-held SKBs flush cleanly before page_pool_destroy().
7. Use per-CPU 64-bit netstats: adopt NETDEV_PCPU_STAT_TSTATS with
   dev_sw_netstats_rx_add() and dev_sw_netstats_tx_add() so 32-bit ARM
   BMCs do not wrap byte counters every 4 GiB.

Hardware verification:
- Backported and tested on an Aspeed AST2700A2 (6.18.7) platform with
  both a 1Gbps RGMII PHY (BCM54210E via phylink) and a use-ncsi RMII
  interface:
  - phylink: "Link is Up - 1Gbps/Full - flow control rx/tx", 2x link
    flaps cleanly disconnecting/reconnecting BCM54210E (5/5 ping6).
  - use-ncsi: 100Mbps/Full RMII, FCR=0x00100405, 2x live unbind/rebind
    while UP preserving chip MAC with zero ftgmac100/page_pool/phylink
    warnings or BUG_ONs.
  - Data path & locking stress: 15,000 true zero-copy SG TX packets
    (1428B, zc_ok=15000, zc_copied=0, errs=0), 16 MiB TCP SG streams on
    both interfaces, 50 synchronous ringparam resets racing with >512k
    multicast filter updates + 3000 SG TX + 100/100 concurrent pings
    (0% loss, MCAST_FILTER_OK), 30x 32<->1024 ring resizes, warm reboot
    (75s, chip MAC preserved, 5/5 ping6), and 64-bit tstats counters.
- Compiled per-commit against mainline (14f0bcf3021b, W=1 KCFLAGS=-Werror,
  CONFIG_NETPOLL=y/n, CONFIG_NET_NCSI=y/n, arm and arm64) with
  checkpatch.pl --strict 0 errors, 0 warnings, 0 checks on all 7 patches.

William A. Kennington III (7):
  net: ftgmac100: Segment SoC quirks via match_data flags
  net: ftgmac100: Close netdev before unregistering NC-SI device on
    remove
  net: ftgmac100: Serialize reset paths and handle reset failure safely
  net: ftgmac100: Convert to phylink
  net: ftgmac100: Handle zero-length TX segments and use
    napi_consume_skb()
  net: ftgmac100: Convert RX path to page_pool and napi_build_skb()
  net: ftgmac100: Use per-CPU 64-bit netstats

 drivers/net/ethernet/faraday/Kconfig     |    4 +-
 drivers/net/ethernet/faraday/ftgmac100.c | 1251 ++++++++++++++--------
 2 files changed, 788 insertions(+), 467 deletions(-)


base-commit: 0f51445a5d6bdeb8667d5d68a88efe39a20b81f7
-- 
2.98.0.rc2.307.g244b56dba8-goog


