Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70DB2606A32F
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 00:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=oslD+kwd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMWq2bPMz3bm4;
	Sun, 20 Dec 2026 11:21:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797663718;
	cv=none; b=Knnn6AlqpbEG8XVGx0WxwqeSZozphEP6WV4c398aTQtbaM7wY5L0BmOrtSJi5MM9v53IIbx56HbfUM4HaIV5LmDeN5T6o7lmKGshJbH3jlQ9yJae9d16YJSqBjz/c/sCmr9rUffyxsc7y5fUur52QsHPNnbyupgpfgdw6SxrlZOCohDncuVymCrFzglb2OP9Ro9GTDyfEArMOriM1NyCIa4s7QfChV14RN8btb9dllOLuUi7OKS/1yNtiL3IqX2W7L5rI6QMk3qXNi8SxznhEfXqNweGGtz6PnIu1WD1c0tSsHTP+xcN42Fnk7ah8sxX0RetGfq1X4qGe333P1rzQw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797663718; c=relaxed/relaxed;
	bh=feeOLfRPlIxG3CGHzymxRHI5Ag582xjeu/alOcHM3DU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=l/XxGYvWY1M0Q+HHy6Kr1cSZs8wnzqibl+wRyk3bB9405R3K/aQvgVaNfnjwplmSzGMQFgUMULCm4nAFfCZ56x2v1BgTppuZf+Jcs0WSKyFEOVmS+JoeADYfO2DlZ8HGGOSb7E/O0WjUkAdLZiT1mwjW0dAPYYiXzkECweuGOc882XYGUHu0SOnOxPzvSMbAmdUQh9x0vgtk0TrA1QRhioqQ2DPpKpE/fFr5ctQYXJizYq1C+OEAk4k//vCgoklm68ElwC+HbFfi7b8y0X+baYrw5NKp0ODA+KwDm11VWD5bR31MJZhx+UVYeMf1iY6c/KOGCf+WcamKAkCTq43Mpg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=oslD+kwd; dkim-atps=neutral; spf=pass (client-ip=209.85.214.176; helo=mail-pl1-f176.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=oslD+kwd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.214.176; helo=mail-pl1-f176.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrwS62TJqz2yRM
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 18:01:58 +1100 (AEDT)
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f066274caeso15354315ad.2
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 23:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663715; x=1798268515; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=feeOLfRPlIxG3CGHzymxRHI5Ag582xjeu/alOcHM3DU=;
        b=oslD+kwdGkNv/yQk+FueVbtxbK664wG7LuO05pWMhiVCj0abcubYfPLZngfCOapP63
         Do2sh1BEOz9CqWzeG8RgOcQLuVT/BLcxwAW3fwPhLq1yRcA5LH8SxQwuDh/lQmy189yp
         WY6XEfS0yK7bdRp/e537gcvsEDwORusmn9/2trX+SaMUwHcKaq97RDcDt/GSsRTMsaaA
         HUKxIlMO0w+PTEskOKH+8/PAwauXEGm6HHuC25isouvpNnFHk8GGQRpwBtg4Pl5Spx+b
         vHfZwmEDu1kAOORwAq250FHp1LI0pMbkzxBpX7fgFWdCYbiPyb9xBNbAOeCRUBJwa2PD
         YwWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663715; x=1798268515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=feeOLfRPlIxG3CGHzymxRHI5Ag582xjeu/alOcHM3DU=;
        b=Ga/CXCpjBwIQwiX2zTufh635++aEzfuIJIlD4F4zCyYh/QyOElPkYwgGlCeAQ65S/F
         6131CIwMH1Y4ZJkTlduKs+/06Zj8o7Gb+jMvY2ix9BIoTE+ZwTUt3LNBJQ21I61dAr5M
         3+OenK5flDm4DND/iSazW50ekGbjz2zVK5n10449nHjmYeHuAe4X3PefnWPwCE/zdOHz
         T19k9YU3LbYiOtWoVY6SKjxLhF6Irftxu9mppw2+GjzxOz3aknHOoJZ1/6ODJJcdvOuM
         83jm3QccYY/CWxyvJwY4q3kY5jwv36HxRTWZevf3ndNJbKHxZ2AS8GGy0MQqxprcMMrU
         4eWw==
X-Forwarded-Encrypted: i=1; AL+hErGinakAURearsQp+rlAGdJAklBdqUmne0KCSIznnpN95hbrziZ12UOo/4Wvs3ThGDTeM6c0LB3nbX1Gwn0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uG7VAovBHQMq9wtpCO8YaVe8q0IVummBIq7QrD9LGyPZuIzMO5G
	Ldyzt0wL0WSXtaGJzVexQKCKD0ZGjLKBdsxkZSsGLaaCxtdIDk37mL2WI7ZS70I4fDk=
X-Gm-Gg: AZFdTZfPD2F/WU/9gObMgRawgCIGnce+u1nldc7UpV7S4iAIo3KnieY+6HNVfcevZUy
	qY6jTUsctKOgkJSXMDWHu49iuop/udkhUFW8RddyCqS6s3oPHLlzG7J1QYzdal8c3199yrf9mtB
	cBko6sS+UZ/WThwB0d1jdSucA9AUgzm3xkpjmNak4c4gXqP9u8h0W2fE+NVtK17aGP6wR0CmH0P
	bwvKKURtAl95wjThAXYRzak8ya4yvh1Rzu/Qb4eQtFHauQ+BQ5msuiIIpQk/4Xm3iERDTRpIxHK
	mwy25HO31dxn/eah+sp3FVFFl6Tre51Ki5WgWLrcIQLLqSjlYHcOxehN8LpxHBBDYsMVUMUwhng
	cqHMZm//sc0RPsCxInMciMoJLkX0mP9hu3CHdLOD8zrK5zVo2WdAownUsnMSHKeJOCVYVjWHG9t
	/QpfCpuTVSjnQaBOeURrjLouNbXaerYT0O8NQK/BCeFD+vJz0O0NhebNbbXTZ8twWvqrXUOyr9j
	eaCy4MAuZFcezu0ju+/NXavUKpjw24yaTqObBM+Rrl86jgwpMOceEi+SrsFjMxO7ZzexS7DedQZ
	SuRDprZj8J//hNE2PMPs3l1heM5fu1IgVp6ulr/2rD4n0PdGjqHwiuoIRAh9YEllHEbnNrenrXN
	hxMEE6A0j8+4LYE+UTAeO4lOjx1yRpFj38hQ=
X-Received: by 2002:a17:902:c950:b0:2ed:29a5:7828 with SMTP id d9443c01a7336-2f590d45354mr6738105ad.11.1797663715462;
        Fri, 18 Dec 2026 23:01:55 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:55 -0800 (PST)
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
Subject: [PATCH net v2 07/13] net: ftgmac100: Reject TX ring sizes too small for TX_THRESHOLD
Date: Sat, 19 Dec 2026 07:01:41 +0000
Message-ID: <20261219070147.2228631-8-william@wkennington.com>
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
2.98.0.rc2.307.g244b56dba8-goog


