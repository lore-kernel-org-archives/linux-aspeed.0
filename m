Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDF1606A31A
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 23:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=OgaYYDD+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsyr94RQxz2yk0;
	Mon, 21 Dec 2026 10:52:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797755891;
	cv=none; b=fR1GUN1Ny1ukeSzoW4CJUcmNP+34EGEchc1kfudOidORbJXwHKazRw1/nG24/8oWvUhFpA5YL1Gifa8/6LyfK+j7yQuYirn1XRaZivB0heqfhtI1zHmX4DXWC3h7l6SWYEdtjH4qDOPeC7uak7oTO+iuAo8+sxQLFN/pD26Sh/PrpkXcG5XF5k+jwogUYZjfq0u8WB6jx4GqmOunY7eIdjgze++wCza9/snJXO7ThMo1xaqmQKi1mEZzRHU9uifhz6dLAEXd+SS0/u5s+XTM05e1EInuqx4QwL+xn3nUxtQ5cKH6P9P6RxytSm+tj7Ldd4eZVV199F+tJoVL29R75A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797755891; c=relaxed/relaxed;
	bh=Uj77/mr3gyRfZ9tdeJuXFKFc/JvgX7YdK17MuphW7c4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=D6c6f+By5OEE/iGPnixqg9QjFhd4N+6NYdOAcxuITQUuEMlwDhFl1sW6Ap2r9s+yG8zabThAUm6TPPbREb8TV1kgEz8rNl5TKIT7W+2DGgiExJx7HwjLgGNp3hgi94tIjLSK9d3WA8ylqgzzCIFGBvYqg+ZSCEI/l9PrlKzhIvDkyn8yiWCnHcSr2blkK1ulL3pQ0kPSuEF7BRbmxLCwfM16/bWUzcvZQ9HT5PgnRD7CKZl+vCcyivYMAlPT4oJ/hYu3jLN1aVUjxmJgX1v0+CTAEVffW89KB04HsVlpNDpdd3Pr/L4unx/gHOjsSfcBAuSVvRh6ptQ+kkooJD3ujg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=OgaYYDD+; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=OgaYYDD+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62e.google.com (mail-pl1-x62e.google.com [IPv6:2607:f8b0:4864:20::62e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsZXf6V4cz3bmc
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 19:38:10 +1100 (AEDT)
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f3f8e00920so9619235ad.1
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 00:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755889; x=1798360689; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Uj77/mr3gyRfZ9tdeJuXFKFc/JvgX7YdK17MuphW7c4=;
        b=OgaYYDD+wAy5vc0MFkHs5PaLj2QkvhnPbt157y4jYNAjYPfRFULMYXl7SEC1wFfij6
         qWN1865Uzk2owlGD7oV1MQ3AelIDsatcXuOl+sxwnxzeRlFX9a6d38ijZTjze26+ym9X
         yOfv3YHY6V6MStz3uSK26auWE6GtCE5TvgtCLDAwjgz3sNtiYVLvKu8xJzmBLSWvuUD1
         0aUHEZ8vZ0L4+tB7hEyERCyue2Qaqn7vG0weORsYCE6oFC+jMxLWFMD9xS/paDDnvnDG
         MSacYlUuterTsRzG80CRNOp8WWRFiNCvHyl2DRvkIk2YjtapOFAMTCgn/HRUL+ui5omB
         5cqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755889; x=1798360689;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uj77/mr3gyRfZ9tdeJuXFKFc/JvgX7YdK17MuphW7c4=;
        b=Y6rtjoua+8RbOkyhE4r7jHwKheLIuNeq0qY3roohJNSPXyStUztjpg2EShWuG/aZA9
         S76ucIkCbSrS5mfPjOCMb/KjUMcuxaYw+jlacbe4vn1WT909MYhfqYnoYbvGR1LLGOQ9
         UQMAj3p8vU1Hr7AcKRbk2FemPXNiu0gxT6ZkXEweCFekQxnsbzjsLY3ilqLVpvRvUKE2
         GLgYVjNT35xUjuxx6gIVUhOYIGeZDLADyhCCGKwzkCRIOrNKAjdz6CWs6izr/U1WneoH
         GUZ2JEOo1PZTn31PrJYnHQ5lVNxcOWwfko3avaQIzDhDwjG2EsaB/sSBSz5rRoIlYFsl
         ZvXw==
X-Forwarded-Encrypted: i=1; AL+hErG9ReREwksUzqwuAnnI6Jga33SKC6j00yPZKl5IyiZLLDL/Qb7a/UT0Av9561NkhdShdhw6PKezMcOHzKA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGYymw+4V38rFkhVsEwxL+YoN+IMblrdV3iek78AWZGz9qXKZ9j
	5VjuaQBNMlxVbU5oXYdEZsmgBYZFUsxMY2I8Hl4j8eLwutSk9iN54LV/qOHs77LWZVbSGWOuQrF
	jxBPJ2Ts=
X-Gm-Gg: AZFdTZcIbMtvfz57mOeWLzCYe6v2EICKuAmX/S6d+VIlQzrUr8K/V3/APbyQCEk3pQR
	rhfr17Ol1DpJluDbY6k4PKLqVtHvp2VbPgySXdDsxDtcZ9zm/hbX8JUwc/XJWc+KPo47inGKQY1
	Klu8eVTrB4/50GzIakNBQqPJ4z128vTEPSMIGw938FFGbE0X5Uk9IyHPr25RJxgWCTAbOMLq7Y3
	T4sKvgGEDUnVwOzpi9PCLmvqCPtNQK4/Ta8gp6VISuv+vi+ghoP/d/Sz63EE09Dzi7Hhfjvlq8r
	rYjNQi+j40jgBpJcCsZAZPdtOUK3l8f9fWMnffLAssZjbTyAHuy2rRkLROBO0v9q3aDqelkWokV
	qwQC05+e1SD7ZbfHLyJNmzEpOswLv0h00qkidAp3uM01l7iLdf2PyrRD9P4YD0EVH2sLrXHbD5F
	j5sOQ8LQ1ZVAxWxkuRfeXA5yuizNVb3oRy5YbXKpPiUwLD/Gec6oUjDy8QbFSKkVvjdKr5MKYat
	yH40BbbjFlW2IdayRTzrBv1IEyWSnLd+4J+4hdZ83zB4NHR0tILR66C0HzPeFnLV2NQOfDH5G8N
	drBC3iJpuEKCmaKNB+p2KhN8BRhvxWNBbjk++aLgsulaHzohU0AdLX/PIcdVw5ITzcShzCj43jC
	fK/84dzV3Sub+s5kEP/bXoKdNwzutWs+wP/A=
X-Received: by 2002:a17:903:a90:b0:2e9:6333:fba8 with SMTP id d9443c01a7336-2f58ccc28c5mr25020835ad.16.1797755888994;
        Sun, 20 Dec 2026 00:38:08 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:08 -0800 (PST)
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
Subject: [PATCH net v3 09/11] net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
Date: Sun, 20 Dec 2026 08:38:00 +0000
Message-ID: <20261220083800.1-10-william@wkennington.com>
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

ftgmac100_probe() initializes priv->tx_pause, priv->rx_pause, and
priv->aneg_pause to true, and ftgmac100_open() programs FCR flow
control before starting NC-SI and calling phy_start(). Commit
e24a6c874601 ("net: ftgmac100: Get link speed and duplex for NC-SI")
attached a fixed PHY (ncsi_phy_status) with .pause = 0 and
.asym_pause = 0 without declaring MAC pause support. Because swphy
only sets LPA_PAUSE_CAP when state->pause is 1, the fixed PHY state
machine immediately resolved phydev->pause = 0 in
ftgmac100_adjust_link(), disabling flow control and triggering a
spurious full MAC reset during NC-SI startup.

Set .pause = 1 in ncsi_phy_status (keeping .asym_pause = 0) and call
phy_support_asym_pause() on the NC-SI fixed PHY to declare the MAC's
pause capability (matching ftgmac100_mii_probe() and
ftgmac100_probe_dt()). Fixed-link fake autoneg still resolves
symmetric pause (phydev->pause = 1, phydev->asym_pause = 0) matching
the driver defaults without a spurious reset, while asymmetric pause
can be forced directly in FCR via ethtool -A.

Fixes: e24a6c874601 ("net: ftgmac100: Get link speed and duplex for NC-SI")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 41b6a5e5e4dc6..565bda9328146 100644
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
 
@@ -1887,6 +1887,8 @@ static int ftgmac100_probe_ncsi(struct net_device *netdev,
 		goto err_register_phy;
 	}
 
+	phy_support_asym_pause(phydev);
+
 	return 0;
 err_register_phy:
 	fixed_phy_unregister(phydev);
-- 
2.98.0.rc2.307.g244b56dba8-goog


