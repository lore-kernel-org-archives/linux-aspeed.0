Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4146606A333
	for <linux-aspeed@archiver.kernel.org>; Fri, 18 Dec 2026 08:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=tgm+k74+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrM3V56n7z3blv;
	Fri, 18 Dec 2026 19:57:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797584230;
	cv=none; b=PcFMWpyCj5aDq5ZpvohjtfRZKqdKZ7cn49YjvrcldJB21W0K0wRHfpbKnBFbXXePIgsZ7cg54FNunBIEqFFKu4b8E4sngmO5V2vkc2u2LQrcPgsOR+ALKVMnNQZkN+ye9WGUinYn2jsrA618vFlsnDKQlfsM8Y5eaWpubVWW1tirwoT65sCLdu5b9tLlbmtSELX6/w7Er3Zpb/55GRSvliZ4FviE98jI+7/nCIqBBmjt3O5UH2zWB6FuFQVIO6l9itLRlRvuLjSMplYdOmronPKLW1cJCecByrosSgKEQLpXCVMGbf99LvpxQuPGcbu3eb2myOZqW48VaTv0skxbMg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797584230; c=relaxed/relaxed;
	bh=lp+ctJGPplEq66dJSduZw17ut1l1a47FAw7apjcACfQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=kP5yPhnCX9Rrak6nVB1pkC5k7Ef8Sz20gtplgf1lH5DG2g8HfpXpFE7LNM4tSrs4BYZU/LK+dMyhQbF8fV1zZK6q/ooALbPQ7Ir6pmTlPY/b5ZztoUVtWn66yR4UaZXMLKg+OjIhU4vdmaAoZlvhH7McQL6jiYTFgfl18IxicaL50oPck0xr49J8P1QkcdMsrzCpmmgMoiUqmaG2wxoATqmBQtoig6+jGAPOEEn3CoB3Z3bvkRGfxu06H9FsbaPMypHEF8hUR0wZkzUaSu6bzDuTnY+m+TPRB+9GBzxhZ7MFVguMQ0FYoxwSWUkBl3yNexkSavsOhnTwsMX7X8CfbQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=tgm+k74+; dkim-atps=neutral; spf=pass (client-ip=209.85.215.170; helo=mail-pg1-f170.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=tgm+k74+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.215.170; helo=mail-pg1-f170.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrM3T4tQLz3brm
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 19:57:09 +1100 (AEDT)
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so749662a12.0
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 00:57:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584227; x=1798189027; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lp+ctJGPplEq66dJSduZw17ut1l1a47FAw7apjcACfQ=;
        b=tgm+k74+EYA52KywsJLAtZpXvzYEwJKXSLMpnP3uS305rkg3dUkEALrpVCOd+H36CF
         6cOyN2jCAxaVTLYZfwXVGWN0CFwvJAoqp2DEj3sStcJTeaCaPWsH495AhZd0QsFOtto4
         6Co9KssoORM84LKgY54Tt3pitNXCHmUDqOdcosaWewBAaZdSbqmtZF8nN9Pm1Og4R//E
         tFqA0rFEdTgEMZKHzsYgz32NzCOcCwIwNh668D2UyheQ72rO5RhPJPdFCfI+Mt7piw8S
         dH8cUopR/HY7/p2fOiY+AuZT+ovnZTN9MJKtTRzhyrVbFkf4PoQzi4j4Xq13kLnGk9h/
         LnOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584227; x=1798189027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lp+ctJGPplEq66dJSduZw17ut1l1a47FAw7apjcACfQ=;
        b=nUUvIpZtE8Q12BNZtALlNVJuzBR/gphNVj3juzRRp8bwVsdNF3PuUNvtLmIKo/ijQ4
         fLIraqGDI881u8TTtU3ltGYH8pUyro37juGydEKXh9gyi2vTNTvathANiMjl8qI/BDvf
         Vt5YzBIiriiNj9gdyqWFokVCF3sjW2Zy8PUSXMFdRn6AdRqaxezSKi1iOEhAqC8MJz+T
         lkm0KxZ2o8sRRxEG1xblWunxMwXmvfp67GHwRBImcku0yiFoIIPd8fDeNMCE1aGpnZCG
         nWZD57OOx0ccugXaSqEnDVQp02k7a5Q9dmLu20TAP9lX11Xz+oXBvYZTtB4g8lieCi/C
         EkTA==
X-Forwarded-Encrypted: i=1; AL+hErEV/rUI+l0BmWwRBWlBd9BuL20dY/G91B0moFR40w8msX54JUtfrsC48EVeoyOOGYl6EkdPxFQKvQ6D3xo=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFzo+HwPT2x6pfzNXp3ATvYvfbVdLivK1MHxKmFetUAwadV5PDQ
	QR/IPlb4wb0+/XMteAloMvqIRJuGKTpAVWV23Z/Ar4p/MslEq4iVhD/+sBxn7+999Pes9aCUb43
	9h2oEK/8=
X-Gm-Gg: AZFdTZf0nxHFMMkadR7RCRQsbwTA1oKH7MHq/JavoLjlOZeCpyXnbB15gxaSK/gxw6G
	P6T2bUrks+eKeFiJ3DZrhQrYcIcUtK1BIdZUdbY+vVEuWFVMR+v5rQAjcK84aCRofYjvaS99cvE
	kwIKhjhZodZu0upzsSAxQcfjBl86nzJihX2qMz2/VyPDxY1FFFBTenuHvxxOLOLFMnrBzmgkCh0
	7HB3tImf+N/a7CcTZ4/8jMgMoJcsQWl+B8LYLhhDsbbF1jhCTQlnAND/7/UNZFvQt1KnXZNsL6k
	SqFP+lV7Ls5Uwk4CPV8Koom9PbRh2Ha1FTpzuhbphPmbh2A1MdGfQQNIac8iAakwPrvB1UGyBue
	ltTCcYTSoHjUKfvqX2vfP7AEgavvPT54oEx/UxiQOY54IdxM/+U+o0rN9grDhNGxFuQMGdRP+zb
	FA5IsFiv9cI3E1OeyeCcr5bcHSVC1CFfk3i95RfBdMiNPpGoPzkfcWXv19Nyagz0WpDKkWSkLyw
	gsp0iAIR7ErEYu8scBTnrYRtIIqGVmjii0u20/IR1ewQJRI84JQ907ewUMqWhmDPM2iBe8i0sUy
	lTbSes174ohQuTnDp7CI1WqlZyht+HyRyEdGkuBV6VECm2mszEVGcSY9hv3W0pFrZZz6GIhipMn
	QjwBIJlm8lYQ6q8UsEFkaXpcBmQaizMnp9QmToKvI5uA9gKqefA8ZmVqm
X-Received: by 2002:a05:6a21:8b04:b0:424:e38e:b872 with SMTP id adf61e73a8af0-42b41ffab6emr1479070637.12.1797584226766;
        Fri, 18 Dec 2026 00:57:06 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:06 -0800 (PST)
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
Subject: [PATCH net 13/13] net: ftgmac100: Restore MAC address after probe clock enable
Date: Fri, 18 Dec 2026 08:56:56 +0000
Message-ID: <20261218085656.3904602-14-william@wkennington.com>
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

ftgmac100_initial_mac() reads the bootloader-programmed MAC address
from MAC_MADR/MAC_LADR before ftgmac100_setup_clk() enables the Aspeed
MAC clock gate. On Aspeed SoCs, enabling a gated MAC clock releases a
coupled SCU reset that zeroes MAC_MADR/MAC_LADR, so a subsequent kexec
or driver unbind/rebind before ndo_open() reads zeros and falls back to
a random MAC address.

Write priv->netdev->dev_addr back to MAC_MADR/MAC_LADR immediately
after enabling MACCLK in ftgmac100_setup_clk() whenever
addr_assign_type is not NET_ADDR_RANDOM.

Fixes: 4b70c62b9eaf ("net: ftgmac100: Request clock and set speed")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index d2a631808dc4c..3a484baaac4a7 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -1966,6 +1966,10 @@ static int ftgmac100_setup_clk(struct ftgmac100 *priv)
 		return PTR_ERR(clk);
 	priv->clk = clk;
 
+	/* Restore non-random MAC address cleared by clock-coupled SCU reset */
+	if (priv->netdev->addr_assign_type != NET_ADDR_RANDOM)
+		ftgmac100_write_mac_addr(priv, priv->netdev->dev_addr);
+
 	/* Aspeed specifies a 100MHz clock is required for up to
 	 * 1000Mbit link speeds. As NCSI is limited to 100Mbit, 25MHz
 	 * is sufficient
-- 
2.98.0.rc1.299.g237ac43ce3-goog


