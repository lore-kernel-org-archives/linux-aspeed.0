Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4732D606A31A
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 23:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=c7Dx51f/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsyql04Wcz2yk0;
	Mon, 21 Dec 2026 10:52:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797755894;
	cv=none; b=YX7TzLLqonlOEmeHSkVGmuIDOjwCXKO5VHbKqvbuGmbupQ4GSg+XEx6DNr38uyrCZWwbHbE8N9tlPj1KgSfeaWUvhoRR+CpoB7dl0pteMCxOdzh5BYsr23xkCkZ58ou49xgnal7DYQ0dbuPSFcmeS6fEjeaHO4BcwLH9RoFR1vq95XkU4rWC7e/xy8dir/FRL8f1/sibTqgTs6XcslPahsFhIfV6yGKf8ZSE8FRkksPoWcSPcvvbvi9ON43fBr8M4/s6N7pcG+erNeGT58qRKTZ9vsthoFKMpLcOnMkLSyRrCUiOaBwlqWPq29oX2eJUyakASOT9Hr2RXvTtmLGZGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797755894; c=relaxed/relaxed;
	bh=5g4iwe6ZGQRg5lwIanemLFNdzqbm9ecVJl2crw+yaPA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=NW6RhHirxar1oljmfjrllEBsic9WnvDJsjnitq6kwhHcWJzk84n6rZ9RM1qVuNavOONNGy76m511M0X3MENQi+6z0UYKHyDEJgpcEcAD0eAlihTGzXTOi9P1KoPjmEmCA7NkmQEMYXoL3krY7DkuhEAKmF6fsmQzLa3CPywQwDsGMcO8hxYx8KWlnNsNb5jrQDIoRJnuRo9jLtyAtlzl6/cVT4R0UgYLSKn9TQwi95WjZbadWJKMmVl28vjagIxiwPFSCBHnwP/tKa23eK2FsCWzMzCqP/QF9K7U5dl96ICOZR2PvvZvt4lxF4yXraXZLhDlBUkdSUMRcMv9iyF0kg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=c7Dx51f/; dkim-atps=neutral; spf=pass (client-ip=209.85.214.173; helo=mail-pl1-f173.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=c7Dx51f/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.214.173; helo=mail-pl1-f173.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsZXj6TPHz30W9
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 19:38:13 +1100 (AEDT)
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f53ee71e36so19902915ad.2
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 00:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755890; x=1798360690; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5g4iwe6ZGQRg5lwIanemLFNdzqbm9ecVJl2crw+yaPA=;
        b=c7Dx51f/Bp+1w5w+ealDtjVWJfMIoooOKlMwHg+F60KaQmE2m/+rQrhBVttoqnD4rM
         MH9yKwwMAiwNVz9EPhQpE1BpSNdKj90qzObkprH81A8orESwckrkIzqG2bjSe4YQA42m
         oIWNMmW8ptwyTAIQWL09H/yGEIIpY75kDYgLx9L81b4X80rVT3WlSu2eUrvyguhq/ys3
         h2cEBTgF1htCHxBjlY1CrgTso1XBpZt81qxwjIrXfMM/ea9z7uqRUlGd0xwn02tjqqxF
         AZty8JqWQMWrkBMbnMCFpNAjeUAsyZX40x9qfkkfnACDXPOoagP8CblGTMZqnVQDL9bZ
         AmWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755890; x=1798360690;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5g4iwe6ZGQRg5lwIanemLFNdzqbm9ecVJl2crw+yaPA=;
        b=uZ4N6U6zPqc1wsmIdQINiTDvemKL5j9Ob3KvgKrEyA8ogfAoHLlzJuFHGbxS6cBq1e
         e19fdvsHnzjhR6Tje13MnpR1gAMLlPjyZA7wqkGJHBLVdmAcblNJlL1ihz4UdyNlMmnh
         ADfsGcslC6ysr49KQxUxdRRpPjnovsA/Unf1UmVsiELomAgCU2IWgX/Ptj8AJrCMOiym
         o3XKks0/yeT7E1oyvP31ggB3rcjv5DmweexJbKQtAGJ2LZWgWnknvVvUSvDUZljU+ojq
         wuCmAzFCdDyJiB1UukWXcnJJUHG0qvioHXn0my5YbTVFY6HSz9sJuegUBtSpCaKkzyAr
         +srg==
X-Forwarded-Encrypted: i=1; AL+hErGC0CozrhwlMAwJz0ZsrF66IGkBB13kjXQg8U8+nq0ZR4J+I4WQWSn4CAhS7qW2rPQ11H6yTHF3aSRBuII=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHHqn2Hycj6iRrERUEGbHLHku8ybl5U0EM3jB1sKxS/6Fd46b2F
	FPPpO9OoKX2fxeJArpiaHzB2Vfc5wIWDHQLRj1LpetY5qwYjmT5bgzvOQd2ZlNcDxRo=
X-Gm-Gg: AZFdTZcIIIyQ5r67jz0vQcdgw/KfI6oJsVHCj5HelPXbTzmnK2hULbrCqvGMjRB+TdK
	sjiRRzLdc08af27C1f3WmsvE48LgE2rwPeFkKbaFY73rZ4VmnPZodqT2h4r4syCgP3swlb8ZJa3
	orEe/0DIjuHIXxUSCfUbSX7ELun6FcJychnE/VXGK+nt26lT0VD15M//MLqV5f5KGVYCCSk8s3T
	tlPlvbuoYegGl1xGoymKjpAYOH93Qqe773RxJlOJUsJ9/uKYNQqBxa+PffP3wLmLnC9J7m9OX+r
	9paXvsTktO3JNEHIbrZtzOV2vHkGyBMn3dEOEFk7dSEYhpF2GX34HGrlySOQvWJBquhJc7wSzNb
	oXGsYj233k78/KFR27EY2QBmBcKbDIlHDPOmvRxBTEb0agmUr3zd3GjYo3rxZE4m1iRzMhP00y8
	A/Lbcdzu7rM+qDktsA8zSgVMfJEFIMQF5rPll9tVyLVRlDpsRUYw9DebHogbR0oQPuY/ccMU6Xg
	q1mvbIiuRJ3D9WNGRY6ZBqDbf2J+VvKLv30Rh7Ls0iDrG+S9DI3hFU6abnv2EIcch1EFpsHZe0H
	E2zRbXPxcwQ05nyt+TlyO89G08pArc1tHsvUWcz/gpljR1o10sg+fA0svdpamDZKj0lxFvwHPb8
	Sk3wqaHQdzYaMgV7RXN8INIDBGQWpApRFHN0=
X-Received: by 2002:a17:902:e883:b0:2f6:a2:e62e with SMTP id d9443c01a7336-2f600a2e738mr18706705ad.6.1797755889921;
        Sun, 20 Dec 2026 00:38:09 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:09 -0800 (PST)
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
Subject: [PATCH net v3 10/11] net: ftgmac100: Guard optional reset control and phydev dereference
Date: Sun, 20 Dec 2026 08:38:01 +0000
Message-ID: <20261220083800.1-11-william@wkennington.com>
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

ftgmac100_reset_and_config_mac() slept 10-20 ms and called
reset_control_assert()/deassert() even when optional priv->rst was
NULL, dereferenced priv->netdev->phydev without a NULL check, and
would pulse the external reset control even when the MAC hosts an
embedded MDIO bus sharing the MAC reset domain (Aspeed AST2400/AST2500).

Guard the reset control block with priv->rst, !priv->mii_bus, and
priv->netdev->phydev so platforms without a MAC reset line or with
embedded MDIO skip the reset pulse safely.

Fixes: af350ee72e9d ("net: ftgmac100: Add optional reset control for RMII mode on Aspeed SoCs")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 565bda9328146..b0c74b3392a7f 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -164,8 +164,13 @@ static int ftgmac100_reset_and_config_mac(struct ftgmac100 *priv)
 {
 	u32 maccr = 0;
 
-	/* Aspeed RMII needs SCU reset to clear status */
-	if (priv->is_aspeed && priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII) {
+	/* Aspeed RMII needs SCU reset to clear status; skip when no reset
+	 * line exists or when this MAC hosts an embedded MDIO bus sharing
+	 * the MAC reset domain.
+	 */
+	if (priv->is_aspeed && priv->rst && !priv->mii_bus &&
+	    priv->netdev->phydev &&
+	    priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII) {
 		int err;
 
 		err = reset_control_assert(priv->rst);
-- 
2.98.0.rc2.307.g244b56dba8-goog


