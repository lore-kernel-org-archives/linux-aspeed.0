Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF5B606A31A
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 23:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=FeOAOCzc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsypk3sMbz2yk0;
	Mon, 21 Dec 2026 10:51:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::629"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797801287;
	cv=none; b=CSPRbAGaT+eT9GtN7Pc/v91WMMFmYFiDO0YdQAz552hyiWvSWLKgeSJnri0ORsn+7w+CCS+ylBFUM2pt2s09g9wEtH/odynsubUNvaKRnLBJJ/XnpfK7f3PFGoPJv8IBMKPhb3D4VoSwyyYjjJ9P+pZeteD473fXFrbrPFyaRE5h/+CJS0i81eTL4rgTBuaWydDjwavWXnGwY2ehwAsn+w/QrC15SZerzKfmFNlWxD9z4NbQFL7CL3CiYqwTSjzdz7/T8AUvAoX8zDF3g01+0b0IFKhvFHZYCJFzTxiMFyezctZyaDgY0Lo91P3bw7v0XLQXQGyzyY6pveLkw6JyJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797801287; c=relaxed/relaxed;
	bh=kDNdQdOt91WIikAjhUmPzd/BO5nY42x1mPBumdaOGak=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=c/voGtJEf1PSInuus8cDSIrL7+T2Z+LLh23POz4rZDUtyD20Mb90DYja67dHRv49hIERdSuAeG/eshEMwilL5qbp6GEhPyxj1qlRqRFYHybufoCMoMVm/DqUphIZQqFz+7kYNF0dVfj17neVxj52pwK566Ba6FxM+Sgt+R3hH12j4srMwY4Y7Hcgi1DsmJpkKyzHOqYLhJIwkS+O7MSESXqUZ/P7qdKH7Y6UXPfXnxQurPDsGWkF1W9REVtFS95thz3rHT7I6j9dWzUA0V30mzkZs+1MrvBDGs/thYmsCMH9O0hOm9qqTlZcBOGg6ekZu8RFoLxpRArovGWvRtZbVA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=FeOAOCzc; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=FeOAOCzc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x629.google.com (mail-pl1-x629.google.com [IPv6:2607:f8b0:4864:20::629])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsvKd5px8z2ykc
	for <linux-aspeed@lists.ozlabs.org>; Mon, 21 Dec 2026 08:14:44 +1100 (AEDT)
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f47a86637fso19564635ad.1
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 13:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797801282; x=1798406082; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kDNdQdOt91WIikAjhUmPzd/BO5nY42x1mPBumdaOGak=;
        b=FeOAOCzcIf5Rf6cLKNzPzGwjqACD6E9dDKnPQJU+uRZRAjHdn6D8fSWmzn9VOqskdQ
         hdYbft2PSf2pjhxqLHmS5DxkPJJ039kjvDri9eGaglS9QpuE6NLU5zohtsBUTe+gZAVu
         yfmJF/p5p5ctsZJ5EbIsW8cWx3fUDp81oKVeU8l0Uud+xlANeuwzX3X8qhbkKBrctzfQ
         bEBrhjRrUFUDqlA5hewoaBU9Sdq8xtdJie3DwxtDXYr5ZcuGcmh6IZVmNU1k1SXt9tDk
         DLFEPvscTaYWtt3xKhuAPHPZr3QbUqwh2Hj5b2BlY0krsbLiWsEO4vrhpt9SBfp9psu8
         YCWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801282; x=1798406082;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kDNdQdOt91WIikAjhUmPzd/BO5nY42x1mPBumdaOGak=;
        b=yYGq3Kh2oprYjDa6o7Y2l70BNt79pHCf7AuW8Ebpaks4cBFhwr+jyvqogeFQnHUHlE
         6Q9KhK0DeYJKAc5Icr7tjxnue+coBvU5sJRM5dZG8gzqpI9n/hU4YNBXvbWQFRRRRABD
         KLSMe5dPjXuSX1A6Uve94o3hyrbDsQign9j8tCkW50yk2PpM3ejx9I9ec8pOUHHkk6bE
         2TNm3MNUhc74umFWgg+VUyrbhLBtAyyA34CPlM7d/RnUROnViH8VgbzqMQuEV0UjmYeo
         AKYlzhduB4eFLjRYY15s2K0stHankZVpbT0W0eMjQoFtjNGo9xIWxqyhwAMo2cMkKxbj
         Wx8g==
X-Forwarded-Encrypted: i=1; AL+hErHFra4ZuH5zt6Nq/WWi80b7be2wZMBS2Xy6C44PJV7yEpFFFD4Pd2p/4LbKR2xNiunLJ2rU8Dcv0xMVIfA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFFvXze7vYrgQE2v/D132Pi0cvkdG/3SyY20/rEL74pGz4vkEEl
	vMkqFGbCNC5bk6Sd5WtublOXj5JVs22hIMHetJNVijewklso7k39fjNmPQfOa1k4z1902EqJ/Hx
	5l5tZxF4=
X-Gm-Gg: AZFdTZerdQ+6f868OyQKbsAYN02Mf+6BD9aQJBrdvuf3sPEZ/xbrFsuEkDkz5QpMPaG
	KSFMFJqOumQwmLzhKUGiLyIzsV1tj4U8fX3IkWqcXu3T8h/9errmFsLLsRuQC78J/Vlb/S2EjP6
	uWxp3cRm9ZcC/WTi9NsYdnrt5L/Qt/D518lrX+YmgGFxP84BHSImVj8dUTUBwgDRyHdcVoAZnhH
	+1jDHfoVx2z0VfznfbPWwaf0C+UKw3Q75iCQm5IT9xgepMOvA8dn3KiLvksnBSTD6JsIkbnrDTp
	GcNLHzXjEuNZNN/Ofj4/Pog4rt+BtvrnABrELry1NnI5y+fLJRbehUu5F5+pY5NG7LMZqRx/zv/
	OKs3TRPXP49LF2TQJcqmxxf/F2fuX4k7Hm2NjUoj80zoVm2Bd88hOnD89IhVRYlx3QW9DIOBFgr
	P2yfPcY3qKZJUW7TFC5rmcK3OW/VGGXsLT/FGBoDH3+TOIMPEv3uxF2n3swPMzABvSlCXM/olUE
	rQn+nZQjnRjQoJLhwtL0BFRJ/oj+YY1PTMQlNIApGthOtlz/xTbXBT2DL8N8eq/sEqbNOzf+2gu
	3XquA12b03VkJxvNiOImgpeMsRkcNILibCo6yWe7InU1wrREsmfldStYeoGFrBWkrivb+PI1B3u
	pPVyQ9GzfpF8AofUTZGvVJLUzAdKMH0bc0Go=
X-Received: by 2002:a17:90b:1b11:b0:3b9:61b6:f4a9 with SMTP id 98e67ed59e1d1-3b9b69413e6mr4082572a91.38.1797801282333;
        Sun, 20 Dec 2026 13:14:42 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b23d1esm8618077a91.9.2026.12.20.13.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:14:42 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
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
Subject: Re: [PATCH net] net: ftgmac100: Use phy_get_pause() to resolve negotiated pause
Date: Sun, 20 Dec 2026 21:14:40 +0000
Message-ID: <20261220211440.2427036-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <0355be12-dbe8-4e98-ba5e-60222a4f92f7@lunn.ch>
References: <20261220104733.891104-1-william@wkennington.com> <0355be12-dbe8-4e98-ba5e-60222a4f92f7@lunn.ch>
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 03:53:06PM +0100, Andrew Lunn wrote:
> Reviewed-by: Andrew Lunn <andrew@lunn.ch>
>
> However, i think there is another bug in ftgmac100_set_pauseparam():
>
> 	if (netif_running(netdev)) {
> 		if (!(phydev && priv->aneg_pause))
> 			ftgmac100_config_pause(priv);
> 	}
>
> phydev should not make a difference here. If pause autoneg is off, you
> always configure the MAC with the forced setting.

When pause autoneg is off it always calls ftgmac100_config_pause(priv)
regardless of phydev. The phydev check is only there so the
!phydev && aneg_pause case still configures the MAC directly (since
there is no PHY to negotiate or call adjust_link), though !phydev should
really reject autoneg=1 with -EINVAL instead (which the phylink
conversion below does for the no-PHY/NC-SI path).

> Everybody gets pause wrong, which is why phylink made it much
> simpler. If you are having fun hacking on this driver, you could
> convert it to phylink.

One step ahead of you :) I posted an RFC conversion to phylink (along
with locking, page_pool, and 64-bit stats) for net-next here:
https://lore.kernel.org/netdev/20261220083900.1-1-william@wkennington.com/

That eliminates ftgmac100_adjust_link() and delegates PHY/fixed-link
pause negotiation to phylink (leaving only direct MAC FCR control for
use-ncsi). I also have a v2 of that RFC lined up to add
ETHTOOL_LINK_MODE_Asym_Pause_BIT on use-ncsi and rebase cleanly on top
of this patch once net-next reopens.

