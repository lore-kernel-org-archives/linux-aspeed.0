Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58902606A333
	for <linux-aspeed@archiver.kernel.org>; Fri, 18 Dec 2026 08:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=T9KsW8Rl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrM3Q5t5yz30Vb;
	Fri, 18 Dec 2026 19:57:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::52f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797584226;
	cv=none; b=QijAMoP3ACsROjUdkg72ETvIL86wPwKDATy7W5qAJNqQqWmRiM7RTufWU3Fd0HUVr69hePiuhr8X5K8yme162W4hPomux1sV/k2PY6X4KOEla7ejCAeNYX12eiG0+fHLhMsz9y5Jkyv5a44bbZqSZdXMm8yKc6XmFCIQ8MwJ5XCs43ilPo8oy8ALM+CnOFC40Xm2wUrepVYW8CNHWIyb9fZpFQRkbeYx3TGR7WLC3v4RylN6XO0jT02EutAHCog5VTSQIwBH6BqsBdu5Ww1PThna7wteQ5gUR+bfCegnVadmGv0cVyTOw0LRVO4pnkFAs851YLYQDnCuhPBSjd7VHg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797584226; c=relaxed/relaxed;
	bh=yh0JvPrMJ2E1dRSEQuSFgJcTChclLLerZ6caEF9iQnU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Z1boH6YGoL4InJEyQMFHjWPJBtsh+N+TvJefWNLCSB5+/qkZv6NhGsyDmV/BojUD59bqyiCVOKDgQzeCmSWLVlTBEougFPJT/xCx5AbyecaL7MmYI5Gaev4rRkbgYoc2c45vxHO4m31YtlQ9hlGlPcvFvLxi4nxcg+DjmQC+D+vUXsZXrccxvXokXHTtfj9wR+lUY0nd3+Ad1/FAbgiHeuE+9gp8JleVN3hVd2eqqxqVx0UgI5jvhIHzmmfnhSwC0TDKAUe/+TgcaNH5FJT6/feqMuO51bLujvn3fhHSF4IAR3wnUxJIDUHHSllYVZZUNdwM8IXy2Eba7dUn9MUFZA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=T9KsW8Rl; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::52f; helo=mail-pg1-x52f.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=T9KsW8Rl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::52f; helo=mail-pg1-x52f.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x52f.google.com (mail-pg1-x52f.google.com [IPv6:2607:f8b0:4864:20::52f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrM3N5cn7z3bZs
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 19:57:04 +1100 (AEDT)
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-ce3ea79807fso1466781a12.2
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 00:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584223; x=1798189023; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yh0JvPrMJ2E1dRSEQuSFgJcTChclLLerZ6caEF9iQnU=;
        b=T9KsW8RloGBhcXgID1uMMrV2SS9K4K2vUTxBR2wzIuRAeL5ya0HTM7dlTUZh/tViBl
         VZvJrP6SVSQQkK6XgTdnjoCjCMuE+LE2Mkyhpm7kW2S6gr91CAdn3KPhvlOi9x3bYdPT
         gA8k8yA03H1yc0qRmIOhvRuJ88Ro8Jz/qMqESRtfYkFAqdQEkp2taunLPmWy7bzW2fin
         esMRC1kUR8309hslYzxqGJCXOZcql5ubQs36/8Ht/VI9XrO82ZDFeEwu+E/HWyEvlLmd
         ynXgs7zl9m9t5HgoQNnykuVYwghWQFqaD18JMU1dbpGfmnt60mhf+0zh/0kfSKrAQa0h
         AJug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584223; x=1798189023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yh0JvPrMJ2E1dRSEQuSFgJcTChclLLerZ6caEF9iQnU=;
        b=lrVhubf70GxeAhZG5UJqd43Xbu7sYLw1twFvPQXg/tI7aZBZqcQw+SeH2auzXP3Log
         TO7kZSPj84Kq1ueoa7VasASY0ZeGngYQQdxgh0aHGSo9qZ497tWD4xdmd8VNExK/bVbY
         NWNouMK+B6b+LDJ6F+CqPfcWj37BiLCLb9OTQXTEN0GVat1J6vqtIN5Te8hq/DyH4QXw
         viJwG0A5bM5BSHhBfGOOth0mhPsQGCXBJdmlNNqmH2betXpV1TN8/76jj2SGqhG1ZYvg
         12wHpSywW/V3lz1wbzaJqXyqsy6x+flxyZwHEBdvXk+F2Vax/4UsDm4c5Bs/ApZi7EEa
         5mYw==
X-Forwarded-Encrypted: i=1; AL+hErEd4Acwnwu+5oVdi/BdkYJsXehvOUjt/19HfMDVfZLPLXJeawYNYc3mt1s9XFXEox7d/XbWG/kbWOEwWZM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHte3NL73O4lpYzjglBuesNI1Z7yGA+0n7zkgFb6mHn7DXc8vEV
	ubA5yIarBW28msdmcX5fV8CtHqRa1iVKld/iKvg9uQdfqUpsxlxMYrYScxP47RBQL04=
X-Gm-Gg: AZFdTZcOvtjfxX/af1+GmgFXgehKTTdUw9tInPhHSvZ3p0Z3BCgpMhXtK8CUcAnx3mI
	COR3RaBpQlNKu1rFmMlIoED437u9paZXtJCOx1z764JKfQShKti7wn9TxxZHTLGtsf12nzLc77I
	e/SiH+EhuIbUPzOSs9wcRI+uiJaKfeACVmAeWQZSt02bwMUbELpuUFNuNKEKX1u8ROX/vhWLort
	ZyrqUnVyfGrpUodca/4LJjFr/lbtcSoHa9JZKGL0j4Z0hfoesb5DhY7UlMtYQI/pFr+b+SwUqpH
	NrV3l1XLgGl3MYKrEV7drMS7IdQhcXn0b3AsHHOG7oySn9hpQzXnNQ4ERAl3S6cWDP3ZmqC4oqP
	KfN5bUgxJUlkhn8UWqp+hEXBbuTrswmExGovfNGL3NefWyI1LFL4UgpTfhikdUWR9JCXgOVWhh9
	JBus1AIaUEMVTSLFW6zw3bRcHbdl9nx28/H1pgG6mL0qZxbh7zQf3MoRuLLMYP4AUnhTN2Q123B
	vHlH8/AkhRcNMaHtX+gMNdtiZsHBfcbILfpAorHHkfIDMf7jeY+IW3We9SC6j2IMPRfaslaxpc0
	IHNhAFey9S0/ZNXaEI1OuuCNipxSbjoPy+usFnzaHe9XLE2EYaMJBLklB8dhf5Vb3oLuIR7kVmP
	0Arm3r0dHMPQHmCJyG8Hiju28llNfxQBkYAA/U2gHEu4HnhIIQcNlkQ0+ow==
X-Received: by 2002:a05:6300:218f:b0:42a:a6e:aa26 with SMTP id adf61e73a8af0-42b4220920amr1797897637.10.1797584222837;
        Fri, 18 Dec 2026 00:57:02 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:02 -0800 (PST)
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
Subject: [PATCH net 07/13] net: ftgmac100: Reject TX ring sizes too small for TX_THRESHOLD
Date: Fri, 18 Dec 2026 08:56:50 +0000
Message-ID: <20261218085656.3904602-8-william@wkennington.com>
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

ftgmac100_tx_buf_avail() reserves one sentinel slot, so an empty TX
ring has at most (tx_q_entries - 1) available descriptors. Both
ftgmac100_hard_start_xmit() and ftgmac100_tx_complete() require at
least TX_THRESHOLD (MAX_SKB_FRAGS + 1) available descriptors to keep
or wake the TX queue.

When CONFIG_MAX_SKB_FRAGS is configured to 31..45 (TX_THRESHOLD =
32..46), setting tx_pending to MIN_TX_QUEUE_ENTRIES (32) via ethtool -G
leaves TX_THRESHOLD >= tx_pending, so the first transmit stops the TX
queue and ftgmac100_tx_complete() can never wake it again.

Reject ering->tx_pending <= TX_THRESHOLD with -EINVAL in
ftgmac100_set_ringparam().

Fixes: 3948b05950fd ("net: introduce a config option to tweak MAX_SKB_FRAGS")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index dde3ebe055627..0801fade5ec29 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -1194,6 +1194,7 @@ ftgmac100_set_ringparam(struct net_device *netdev,
 	    ering->tx_pending > MAX_TX_QUEUE_ENTRIES ||
 	    ering->rx_pending < MIN_RX_QUEUE_ENTRIES ||
 	    ering->tx_pending < MIN_TX_QUEUE_ENTRIES ||
+	    ering->tx_pending <= TX_THRESHOLD ||
 	    !is_power_of_2(ering->rx_pending) ||
 	    !is_power_of_2(ering->tx_pending))
 		return -EINVAL;
-- 
2.98.0.rc1.299.g237ac43ce3-goog


