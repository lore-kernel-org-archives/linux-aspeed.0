Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0BBC606A31A
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 00:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=QPmO5EnF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jszFn25r4z2yf5;
	Mon, 21 Dec 2026 11:11:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797755894;
	cv=none; b=JS35i1nMTONDqZwpR50oMfxoT8cltQeIlsDUvg95UiaYzD+RKnsqyqoRn5PFuh+rzUHkRipvPHdDByXa8urghxB0uKkkRmMUjnmPqGadHygKG2BjDk7pRIxP7rzrKpiKa4UwvFyVMO8DcmYLlOkF/BuaQBhsfyBtofwkBwClz5P9Em7LWwdcWMQLFzn/U/xHlBgb3v9ivbVHCN7G9Ket8vTJ/uyTw2FvMJcHoWUjFZrX3DF61Q7nt1E+NkGfQrbo57c9MsGHJ282IhrBLAjrL2jaOH/FdaHnIrYDsLXqtG286VceZhIUNRIjUiLRoyQ2yA7r8/au7btJxtbwH7QZDw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797755894; c=relaxed/relaxed;
	bh=oAP4UDy8ZPQFKCgdBnubDK+mW3pEIQn9Qdn3kgz11Yo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=DImHnRnIR7E0BenAd3nqPH8p2eCT7GKWW1Eh/I2nRlxnfbamhXnlexi2WEbXkIN5kM0fGmUo0quSeaWIeoWmAoni+TqzEUZ1V7nUAYJdMhyKTlb86kJk2scg6DuNJ77iRjtAXw/CRTjm81azlFECYkOhLfmz+jfSyZH+wshAIzH6X70GzAWJOooTeuaBJRvHSUznRjm2BPXR/VvTEYwwXWtxdNv1F/fo3Nz47IQ6ywc9Oe6xSsXtUhIzEMVj7Hc7OkVF7dQzV9b4OZk7Fo5GrcV5n1tNxUBxWw+h+EvnLKg1PBNRwqqng9i1Jpf2Y56o7rqqII/m6iobp0n7EJL65A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=QPmO5EnF; dkim-atps=neutral; spf=pass (client-ip=209.85.214.182; helo=mail-pl1-f182.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=QPmO5EnF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.214.182; helo=mail-pl1-f182.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsZXj6VlRz3bVh
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 19:38:13 +1100 (AEDT)
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0213202fdso17713295ad.3
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 00:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755891; x=1798360691; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oAP4UDy8ZPQFKCgdBnubDK+mW3pEIQn9Qdn3kgz11Yo=;
        b=QPmO5EnFEhGGtpv1DJbP9+Wf0p5X9YZvXH0cFBNrgv0Qdl2h2/SGCnfrlDw8XMRo9S
         M6+jzJqF8+A4Adh1HfuSz9VmmZbRcYU4vP4bFmTHoe9eEQPVWqUqj+869xGgkapbtXBh
         j5SCmjfjhEru6BzgEOGcnqhAV5c8biQiPKE6J0tbPL6cxH1etcvkpNYtu9bTY+p1zpjB
         pxyoOOn9zyY5+di+oZncI94mwJw7pXySOrptWKTHaZ41yo7ly9oJfh3Q5AVgKySgHp8c
         AyubNvaQX92gpxcyKsdwXR3HI4qIY5qtVRfsPe0e+UGpGoReMTf0E/dJmEWn2iF51gwq
         BBjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755891; x=1798360691;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAP4UDy8ZPQFKCgdBnubDK+mW3pEIQn9Qdn3kgz11Yo=;
        b=soCxkLZWsicqjW6j35ERAX9XYqZrEoA3JsZtRaGWAIv2fH/iaCaexk0/pRv357gaun
         uj5n6RiDmLVXe3FndFMVbIKttGEWh/AMGkjXyJ+OnsVoVZRYhXF/S9Cc3gW0j3RSI28p
         LKzQrXnuMsXy7Kp25NRBAulHNQOaTgtKTkRjmtOg/5iSBAw5JR9SFLS6mLdNfiFnCE1R
         x5EphNQfYDFaCkmWwqWqlOGPyw3shxfroE/+5K70GPFMWvtMmXiJrnK0QwqKdYpWLSki
         jBYcgys6b/xXZLTcymtkdo6BPd6FQi5DYm6GvYzkFEkFJktOcxoc+8E225aJ4xd+nuan
         vzcQ==
X-Forwarded-Encrypted: i=1; AL+hErGWjhm8p8q7mbwiaqx+Ie0UKYpSJSJ3K+ne0LS0Xx81dVMiJEtkuI8yg7o07NF9iiUb2jWfzg2J+LBQVRo=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEH96xszW7Ny88jn3is5kpuVNcrow4GEcESUOUNqv0ARvQ/IDnN
	Kw/UbKkAXsWpVmE5UqLEfQkSkDWXEBolpLqdZn2Xqttjj5K0Nrp9Qca3/wQdo4vQA+0=
X-Gm-Gg: AZFdTZcFJeawWHc29V9rRoJf2pBQTDn3xYAzT2EIncDzpT2E/UtmTFvoqmaQYFhW++x
	BM80y3f8UUMZne0zY1GXM+xd32JN+5KQOx5qyCf0dbFgRO9L7uffhDFVkpeZBitnOMrwfgDrZ9S
	/RA6o/2dkab8PRTASHbypnyp7zEADwg27dKp95DON/eePu8EOieUNZbmKHDs76YjzgQwPWsinYf
	C8i70XEONtCYCXC3tDSGyfjuGX7lr7Lr1wK78m2Hft6U36zwlRdGLz5YuUhewEVjqg/kXZ83L2S
	3GKb/4ENHPHg2l6OWqZo5IaoSclihNpGv+kqXyz5zLKKywRBGASTuzsELxKt5E+CHHT/gGKD14J
	K9H6t9Bed8/HyymuFA0fISZscyX+pmQ8anwh2YwZk8aDUBVHCTxiLVfuaIelfcPYrn7Rt88iat7
	frFBRkfKYf/MTVMPHretnzn+eCriDLaedH6gq40asIibt2hkHH2jBhZAgiE9RHW6h9o+I0o4tX+
	PE36bFAiV63pXij5HKpHHq7BBl+sPJiYOsr8CIad3TUrYEYEO1vFyYN2yFOrMcaDrXyHD1VBVfN
	nCWoe+IAAik/WiFC1awHaCuFn0l5EXy/tIIqmwrVqkPwvn9whoMSDcngO8oYqL4Uhr6J/YxVmra
	Z486WHpk5D79P9GKRtlUUt7ZEyFFclFLC1MM=
X-Received: by 2002:a17:902:f70a:b0:2f5:5920:f69a with SMTP id d9443c01a7336-2f590ef3f41mr29350185ad.34.1797755891091;
        Sun, 20 Dec 2026 00:38:11 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:10 -0800 (PST)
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
Subject: [PATCH net v3 11/11] net: ftgmac100: Restore MAC address after probe clock enable
Date: Sun, 20 Dec 2026 08:38:02 +0000
Message-ID: <20261220083800.1-12-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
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

ftgmac100_initial_mac() reads the bootloader-programmed MAC address
from MAC_MADR/MAC_LADR before ftgmac100_setup_clk() enables the Aspeed
MAC clock gate. On Aspeed SoCs, enabling a gated MAC clock releases a
coupled SCU reset that zeroes MAC_MADR/MAC_LADR, so a subsequent kexec
or driver unbind/rebind before ndo_open() reads zeros and falls back to
a random MAC address.

Write priv->netdev->dev_addr back to MAC_MADR/MAC_LADR immediately
after enabling MACCLK in ftgmac100_setup_clk() whenever
addr_assign_type is not NET_ADDR_RANDOM.

Also read back FTGMAC100_OFFSET_MAC_LADR in ftgmac100_write_mac_addr()
to flush the posted MMIO writes before any subsequent clock gate or
reset assertion.

Fixes: 4b70c62b9eaf ("net: ftgmac100: Request clock and set speed")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index b0c74b3392a7f..0163d95de2074 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -218,6 +218,8 @@ static void ftgmac100_write_mac_addr(struct ftgmac100 *priv, const u8 *mac)
 
 	iowrite32(maddr, priv->base + FTGMAC100_OFFSET_MAC_MADR);
 	iowrite32(laddr, priv->base + FTGMAC100_OFFSET_MAC_LADR);
+	/* Flush posted MMIO writes before any subsequent clock gate or reset */
+	ioread32(priv->base + FTGMAC100_OFFSET_MAC_LADR);
 }
 
 static int ftgmac100_initial_mac(struct ftgmac100 *priv)
@@ -1827,6 +1829,10 @@ static int ftgmac100_setup_clk(struct ftgmac100 *priv)
 		return PTR_ERR(clk);
 	priv->clk = clk;
 
+	/* Restore non-random MAC address cleared by clock-coupled reset */
+	if (priv->netdev->addr_assign_type != NET_ADDR_RANDOM)
+		ftgmac100_write_mac_addr(priv, priv->netdev->dev_addr);
+
 	/* Aspeed specifies a 100MHz clock is required for up to
 	 * 1000Mbit link speeds. As NCSI is limited to 100Mbit, 25MHz
 	 * is sufficient
-- 
2.98.0.rc2.307.g244b56dba8-goog


