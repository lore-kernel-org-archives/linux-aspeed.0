Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC82606A339
	for <linux-aspeed@archiver.kernel.org>; Fri, 18 Dec 2026 08:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=334yO6pw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrM3V1cHxz3brr;
	Fri, 18 Dec 2026 19:57:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797584230;
	cv=none; b=lyuJiTM+ORp8a2u/VoktKAAlF67/M3t+xqGHLDybOH9EllxDV1qvj8CEmLtYIGBdkiYkRMn1ivqKLozlJXtinE1hu/c7DGF/6h3v5QkpIll+c3aOth5KYrLTKvEiGBWjTuejEko7OuZiodKKf9eJgoVQc0PBjIhMsM/Q8ttQ67o8AxziwrpsobHesROdvmr9NoHSn0DuIMxAbEKcvTLj/W0tE6/+y4w092ySN0Oipnu0Wv70V1eCJHpwtSoV/jJz5ILm9gT3954AwtKepz1UqJlO+QigEJS2nCk9cI62asS/Hed4GSs/QoHBLzETQFa775M0ckIjuFb8azn7O4RPCg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797584230; c=relaxed/relaxed;
	bh=RAZ+DjsZOJtJKpfJH3Y2T9TiE2cE8LotXUOBpS27dYI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=NF/75p6ZwVKVcaFL3rTcT68p4rcD3BDWRqsjOt1XQLjFLRkYDN35SKs14Wo47sP3nHiJLWMIxUDIIubi07wPf9sIhkhWG8+nK5M++A+lMV4dLwzTLhpCKp5u1y+qi0C+RBs7jkvIoIp0spmFbCQTlh7TYegTSLUZnMVprj0E74MCyCbMt+L2dCHLWDlr8zW0knZaFpPJflWeSoqRgHJSTNhxP1dHanEpRF1RJt03B5p2Z+1UJxalarqsrZV93UyR7cctyBhuHefh3bjec0MwuEoPpR7P51aLdw9aAerjOQW/Cf07oXnnN6HCjaDZ9hsv1+e68p839EYX8w3i1dsu2Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=334yO6pw; dkim-atps=neutral; spf=pass (client-ip=209.85.215.171; helo=mail-pg1-f171.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=334yO6pw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.215.171; helo=mail-pg1-f171.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrM3T4HyPz3blv
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 19:57:09 +1100 (AEDT)
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso709916a12.3
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 00:57:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584225; x=1798189025; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RAZ+DjsZOJtJKpfJH3Y2T9TiE2cE8LotXUOBpS27dYI=;
        b=334yO6pwbHOc3tiArBDiFoNWiiuruW9soEilYU3sym8VYpzmooz1EWJ/FkyvOQT1i6
         Zrlp4386mXNqyEZSm9Q1FdkF4ueo4EGGdOWLbTj5zPzQ5Od35s3H1WyMGSnhHJY0KfFm
         5Wq9ra8iun0vB79BbltkrIsyFggRSLB/YoNap+4wJDejlJqXU0yigbbmrA74nYYqWIPb
         1W64ZnX0QAofTq7CMIflI06+gGjBcPHfnw15fVv+1XiqCTOycA6fJWrobnFrTg4jAc0Y
         HuntAydbCRdLdU2ICtQeSQbH8VR7dojQehfjrUzL7xq0DGoJ5Vrz9DGQ1PWQsCTXDOnO
         1vmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584225; x=1798189025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RAZ+DjsZOJtJKpfJH3Y2T9TiE2cE8LotXUOBpS27dYI=;
        b=2s0TQ3jeezUEGO4TGxpasTLskBK2kOUrLMTsctNkv+Y18+TWFu5uS4lHN/4lP6kWAI
         23HmD7UF/2LxwRvwP3eWBiWG0C7FU0Opj0Vm476yQM/S0QpX+bogeCZMCpmN3rdc+gSF
         RJqK7JB2L3HnXLOqirSD58qJM+lX7PJCOTabFfTLqX1Xxnn7KeYoo9Z75iU9+/tv2R9V
         Na7TSwYeKyHLCvVaOHoUyCFe8o1q5VbQTUaZWXpDJSTW9uQWpuidRnaeZxMYWy5TIMB/
         rKtFYEUGsLBJhu/lZcQn1iQm2n3a9HtxAdJSBWW19TLBios0YPEzXJAUreYssDyU6PIT
         X5vg==
X-Forwarded-Encrypted: i=1; AL+hErFZBhTR0BaEKi1SKWPerKlHUBQZQD8Yu2s6JvxT2P9qrA0QUnQ27IxzZ4o0CsTD+YtXWyqIMxyi5/JnFyY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uF7MLiBnb/rXfxpq4VgSsBDCZtoFcyH6hPhPyZ1dBiYLQO9gTsA
	Pct3E5mhxaBV/pQDtPf4DSKAPOVBAAMl3QiK6zXd5Ze3PMvIK7TVutOnrdMz4oX+t9I=
X-Gm-Gg: AZFdTZf3EByr/dNnd0lItNl+Io8tFH+drDntO/HDxJn9m6QtcLW86gRScaRoBEOgSeU
	UdWjNOOV0n2bWNvb1iICxyA6e/tWkxy8ZAMfUtrFXrY9PmcEddAjXsBhmTCvqM2mW+Cc0xSXn/H
	hQ7VodNdqil7BkhvcLJxxPiEbWj1vvp9m2unjMGvbiLREDl8IrwBbXZ3e9av6wCI/m98vr3cS8W
	JkkoWoXxWbk8lzKTm4T05r21XhtZxjCmWHz78R7EsG53NBSY89ad0ZblQrBzZN7TpNjcedVC0Yw
	IXCw/HOTNgvI8qnusctx6fzTiFI3wZDlWct6j5NGQrM4x+ThAw/MU8zdxTwkV2Zx41D8Na3neiS
	AaXCbWE9YtflGHnqLRWCT+MfKO+nZFpKVYft0nSRfZ1H3/I904JPZyVN1MpxXogIlFUC1XB5Cqc
	5RySgaXUxzKyAeBNJCmyb6KCjdTI6XFVY215KbTN1m+9dU8tYPhkUIZZkYF1bpo6WYGx8gN40Gx
	pNNoAA/ddGZqZxtlqCbxmLud0/e8P/3Nq2QxDwAwuM8jNkDmD8rD16a907ISPK5zXWQDHOhX+Y+
	kFzdhCcJzUj4cSOVQyKUEbRY0HVq87QaT9JDNFUcbml3SExOvaRJ4tqmMh05hHHaKK6YgglT942
	CKikvZv7HKt2lITWXmvTnSpozOHDfKdSZUAVhH9zJVGB/l969mi2ZVDG+
X-Received: by 2002:a05:6a21:3b90:b0:41c:d451:a05c with SMTP id adf61e73a8af0-429e2d01ce4mr5090938637.0.1797584225373;
        Fri, 18 Dec 2026 00:57:05 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:04 -0800 (PST)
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
Subject: [PATCH net 11/13] net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
Date: Fri, 18 Dec 2026 08:56:54 +0000
Message-ID: <20261218085656.3904602-12-william@wkennington.com>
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

ftgmac100_probe() initializes priv->tx_pause, priv->rx_pause, and
priv->aneg_pause to true, and ftgmac100_open() configures pause frames
and speed/duplex before starting NC-SI and calling phy_start(). Because
ncsi_phy_status set .pause = 0 and NC-SI probe did not call
phy_support_asym_pause(), the fixed PHY state machine immediately saw
rx_pause/tx_pause change from true to false in ftgmac100_adjust_link(),
disabling flow control and triggering a spurious full MAC/SCU reset
during NC-SI initialization, while reporting flow control off in
ethtool.

Set .pause = 1 in ncsi_phy_status and call phy_support_asym_pause() on
the NC-SI fixed PHY to match the driver's default pause configuration.

Fixes: e24a6c874601 ("net: ftgmac100: Get link speed and duplex for NC-SI")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index d6a116fac5e70..33a8fd47cb086 100644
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
 
@@ -1955,6 +1955,8 @@ static int ftgmac100_probe_ncsi(struct net_device *netdev,
 		goto err_register_phy;
 	}
 
+	phy_support_asym_pause(phydev);
+
 	return 0;
 err_register_phy:
 	fixed_phy_unregister(phydev);
-- 
2.98.0.rc1.299.g237ac43ce3-goog


