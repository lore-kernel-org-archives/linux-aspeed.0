Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A454C606A32F
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 23:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=wtYWiRpy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsypl2YYHz2yk6;
	Mon, 21 Dec 2026 10:51:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1035"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797763657;
	cv=none; b=obyQGGbkNLVmvdDo2df+xfadQtjPZRL41BTihzqkEnZ+JoIP21ZIs1TrChmnwrkNux1K1XjppSySgXGjxiJdbxo6UMMIBH16HrccCRdN00lB8smpPcrHLnLCfOaOJGstqqpwElojYrp7nRX7sPByRwAGvkkjxvJNGRxSsQmO7n6kzYCKmyuy+mShkyh+fF92YLralPIDVUrljj0RDnPeo9+490w/+7VBjRNov4KoUTZ8Aa6BbmWrO2Fsy6OTxY4VEyER16JJKrSy0Jn2GBIBfImGclEx+utIgMrBvtMlRPmqReuUl8Eh4Oe+l+/sMn901Zt29f7dc1YVFHIJMkly0A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797763657; c=relaxed/relaxed;
	bh=Z/e9o3FMGguj2tK+PYk24J3br9l2Td9R/d9+EFmEaCA=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=YH6WMoooDYzB1YzqW7vf0+pZPwaQoZHYtctlja1p+c85UIjr8xuxhrvkz3fgnQU1BUYFUE0EbsKYE5uppsyC20g+SRYNVhfaEdx7IiJKQMPR+AU2p6V45NkMuAsdz4TUie3tDN6VZFofMLh2yQAKzy9UXQYvDkqVm0QUk8FTn6By3sv62bkABP9YGhLvqhTw6NKoX5puUnLuHlMdXRRmIK3oBNeZX5EEbxwKYLMkRAHZB9GsnXS0Gkox0JS4Cz6AxOpwm2EZpGPt7yxTRsUxtiMmos13ivNU1EpAX04xnBOr6YkOLvhs/+kNsEddT4XiXJC48NjavCKWveQO2erO5A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=wtYWiRpy; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1035; helo=mail-pj1-x1035.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=wtYWiRpy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::1035; helo=mail-pj1-x1035.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1035.google.com (mail-pj1-x1035.google.com [IPv6:2607:f8b0:4864:20::1035])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsdQ05Jtbz2ybK
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 21:47:36 +1100 (AEDT)
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3bb73499772so194977a91.0
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 02:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797763654; x=1798368454; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z/e9o3FMGguj2tK+PYk24J3br9l2Td9R/d9+EFmEaCA=;
        b=wtYWiRpySoThA/0fA2YtV66wp3QJ0Znvt/ls9mMkLPnfbDqpITHsp+g5AIC1dF2M32
         TD8FqDF76QItO9ZW4iw9uAQMu6jwahYVvV2Gd71rYsOJf/7P4NyimIaFQwATQkw6X/1+
         cx+zN3+k0dC+Ms1CtCJ1cKTgks7aUX3xwtCrvJUkPyZCpb1z4KgdaDSMDUSwoVq2NHLY
         2aMxQ+pEmnhG+RTR7PEixg4uxknBPe7DKuiK2C/eglbhLPQapEnjvbqohuF2DnfcwRli
         sJA0E7vSrnfDnPbqmbKoMfmnPzt1eALojqshbQdpKa+qVdfEZ/UVYt/Wd7NQ0ochJyAh
         9Sbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797763654; x=1798368454;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z/e9o3FMGguj2tK+PYk24J3br9l2Td9R/d9+EFmEaCA=;
        b=ynB0JAnFKL27cXEADpH3POgZ2E7BX1+6LKg5J69y4UYevmcL5KHz/VYS195v+x4743
         pcThTywgLl7kQD3q/MHwJHawx7xF5se8/pxTJnGGed7y2X1OCf1vK5bW8JiqumZO46fx
         tky6SFsPGJrd/XMGrOyixehoHSGF7H5kpuW55d9FWJwbEFD3yrPfHDuDPjGTu8VaXbW9
         GIy2/mCgL9EfkeZ881ILbEgxASQBzZkCAiol8xtuslD+laGeVz+VC3jNdsF80zrfdFZx
         707rLqS2CJj5xzgWTQiu1dysxnVQQb80AyxWsZYZyKqkzIwFdOhYtuooVj4DZ8Lw9tc4
         KfNQ==
X-Forwarded-Encrypted: i=1; AL+hErEqoNLTy/T2t8Ncba3sXqB0MZetYx28TEVvq9Yo1hgwGLjPn2GtMUd37TUPgC639W+X8HLo/bweIK0pHZM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEy7VbENAhenIYwsXzonv8WaOMQ/PrRCIbLy2iq4EneFxSKo57X
	BLhYVXIgYYAq96gwnMiXMCcvFeBJFEfE77Ja9CYf992nBmDT13Nll27+bAIQbxN/aIK/1JWgUqk
	viK6Blwk=
X-Gm-Gg: AZFdTZeY3f+6cXcQmStZVZ4ng9c+HP7VJaRey+ZFM/umaorhP2WKUb/AlbLwh7mSSkt
	bDV6ulJVo8tGBNi2fsfLC7OAvC650jFbfQpRKRTTSjPMEpKkMd30wN01WqsT6eCPUt1B0WxIuaL
	3/LAyf6a+dbyA0kCxEK+jN5/q3l6/Nt/UwI0FMCccdeiGqoZr295o5hqCecJfVWDvIu/xf0lIOE
	C0HIXWdhFv1OvOE921O53Hq9bprjBoWfYm355l3mmVWozQaksBxY+IwZh8uVKEqG3pBuPmXY0Qj
	2Ke30J0cqjGoI7mriz7tj0fOSGX6u0Jlp/PTiX767LGTxBaQPjTAzNCT0oJwIoYGsn8T3Ut+bcg
	KE5uBK2Lro8igsbnDyU5Dr9nrNg6Ov0S+7l01zkQb15x4/hUGGB45OkE6TqiuDGmcp6hkb7H8rS
	iQUEGGvEYdAk+AerX1ZB/ia8Idg4UrMlww2uzlQuvwHTwHKQMAXxOQLWp4AiJWjI2bchzQAA9tL
	oKYbUViv96zfbgPXgV5nMrh13qmmDr/37nMg1JqmbwDB22N3alxtd3cf7OxM7tkTnjtlh4BbdAR
	vMid9p9OyR/XgGGBtxYcFBTSVSgbxjHnmqlWz8WfWdFqsLuGjy5sG7J6Wy6sE6MOdX3BjzM6daa
	u/VNqX9zLTqbjrMhup2BVqEe+D/cjbPv2uhQ=
X-Received: by 2002:a17:90b:3145:b0:3b9:ba44:a0f3 with SMTP id 98e67ed59e1d1-3b9ba44a57amr2766003a91.15.1797763654619;
        Sun, 20 Dec 2026 02:47:34 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db38120sm6493713a91.3.2026.12.20.02.47.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:47:34 -0800 (PST)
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
Subject: [PATCH net] net: ftgmac100: Use phy_get_pause() to resolve negotiated pause
Date: Sun, 20 Dec 2026 10:47:33 +0000
Message-ID: <20261220104733.891104-1-william@wkennington.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ftgmac100_adjust_link() derives rx_pause and tx_pause solely from
phydev->pause and phydev->asym_pause, ignoring the local pause
advertisement. That violates IEEE 802.3 Table 28B-3 in 10 of the 16
local/partner combinations (for example, when both ends advertise
Pause + Asym_Pause, tx_pause is cleared instead of enabling symmetric
TX+RX pause; when local advertises neither and partner advertises
Pause, both TX and RX pause are enabled).

Use phy_get_pause() so negotiated flow control is resolved against both
local and link-partner capabilities per IEEE 802.3.

Only update negotiated pause when the link is up (new_speed != 0) so
link-down/phy_stop() does not clear priv->rx_pause/tx_pause to false
and trigger a spurious MAC reset on NC-SI reopen.

Fixes: 7c8e5141ca63 ("ftgmac100: Add pause frames configuration and support")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 565bda9328146..dafb6fb310996 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -1471,10 +1471,8 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
 		new_speed = phydev->speed;
 
 	/* Grab pause settings from PHY if configured to do so */
-	if (priv->aneg_pause) {
-		rx_pause = tx_pause = phydev->pause;
-		if (phydev->asym_pause)
-			tx_pause = !rx_pause;
+	if (priv->aneg_pause && new_speed) {
+		phy_get_pause(phydev, &tx_pause, &rx_pause);
 	} else {
 		rx_pause = priv->rx_pause;
 		tx_pause = priv->tx_pause;

