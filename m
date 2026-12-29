Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E92EE606A335
	for <linux-aspeed@archiver.kernel.org>; Tue, 29 Dec 2026 23:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JY2j4h2+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzVWM1vlvz2yMK;
	Wed, 30 Dec 2026 10:57:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798588655;
	cv=none; b=IHZ2qkgJ0Lv+BqMKag39psR8+lxcEhmF7pFQIexHkW7nc6mTqZicl48jdORlxW+lCL1g9xsI5jWyRladOufWLafvF95gmJicWL7Mf8nEMftteL+SkkESfCcgH/AawbXIuTBsxB7KTtv5rp3Vvt8eeKIgNNzuLKZbQMYvXdonQL1wEtp3AFnX9Is2jEDlXwQ5OxNsbKqBEgKLlDCBk2i1LhX7XJiZIE2uOtCw7/m7Px7dLEbA7aOBM78yTPdtu2/l9nXC1fZtvtP5OPdWSkU45G9xnPI3moacvRoHfxm8XLCXzOBrl2RpfiQok1SECe85QUYhjPNsDCwBq4sBhZO0fQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798588655; c=relaxed/relaxed;
	bh=DN6ukpSWhuhLrMTO8v1jQzyylR8KcmA4hSNP3ux329U=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=O95QMQ5QaLMHJPkrUhd060fKeiuahDSYPzHt7y0OvVYh+awO5RiEOJr7yJPs9CjbpAQQrQEJHwFuLlGq2ihUrNkU7yEmCjwWTVuKLsABqD/biAN7h4UdgNrtgIeWoj7JoqaP6x+kyg5zulSk34nBSh4V6u3nGRmVyZcr2nw+p0BZSHECeznI0rXS5sXTVG5KCQMvkzlK5NUtiv7IVhSlBETxFjKOQMW1+ioLGlGrnwJr45/dtDdBUHmgbEADVw0pP1lvxRcBg6lQiSQ2KKMzeZoK7qjQwuRTGSOCQkom2tlm8aUCNxVhSD1qNSqfYY5ozkiVUp1TvNzzvoZ1iaGOAw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JY2j4h2+; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=kuba@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JY2j4h2+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=kuba@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzVWL4Y4Pz2yFC
	for <linux-aspeed@lists.ozlabs.org>; Wed, 30 Dec 2026 10:57:34 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5194542336;
	Tue, 29 Dec 2026 23:57:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B79D11F000D9;
	Tue, 29 Dec 2026 23:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798588651;
	bh=DN6ukpSWhuhLrMTO8v1jQzyylR8KcmA4hSNP3ux329U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JY2j4h2+hDEPIlDhmjN25cZJeGg5DxB01jrGHYuX9V6dqYw042vZcO9Jbu3JKgO2h
	 ausQ6CFgab9E/ePGZz0CnrSH51OTTo/7+kIlzAbujLJtsuQro+rShMq5k+2UeQK7UO
	 d68uCK5STqMcN1tLi+FuVu0nfOiDzWG9nJIkbgmhBDCOyNpWi3lTXb8XytKpdHM9gj
	 XN66RQ8tEmjeSZWAwUw0vLCDkZ7BsIbA0m8Z1+x+1J9/qERhKRBCVEJ09sCFVBrhhb
	 z4pzjUCzq3njPD8Zb5FhavPMO5BZ3lF5gBa//gQn6G0UmwUGoV4NnOg+uysSjelIfE
	 XP0+cXzDfefgg==
Date: Tue, 29 Dec 2026 15:57:29 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: william@wkennington.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org,
 netdev@vger.kernel.org, joel@jms.id.au, andrew@codeconstruct.com.au,
 ryan_chen@aspeedtech.com, billy_tsai@aspeedtech.com,
 jacky_chou@aspeedtech.com, benh@kernel.crashing.org,
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: ftgmac100: Use phy_get_pause() to resolve
 negotiated pause
Message-ID: <20261229155729.37d69748@kernel.org>
In-Reply-To: <179798696414.179043.4309114362920804744@kernel.org>
References: <20261220104733.891104-1-william@wkennington.com>
	<179798696414.179043.4309114362920804744@kernel.org>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 00:49:24 +0000 netdev-bot+sashiko@kernel.org wrote:
> > diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> > index 6d2fe5c2f3903..85e7ca356022e 100644
> > --- a/drivers/net/ethernet/faraday/ftgmac100.c
> > +++ b/drivers/net/ethernet/faraday/ftgmac100.c
> > @@ -1447,10 +1447,8 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
> >  		new_speed = phydev->speed;
> >  
> >  	/* Grab pause settings from PHY if configured to do so */
> > -	if (priv->aneg_pause) {
> > -		rx_pause = tx_pause = phydev->pause;
> > -		if (phydev->asym_pause)
> > -			tx_pause = !rx_pause;
> > +	if (priv->aneg_pause && new_speed) {  
> 
> [Severity: Medium]
> The commit message says:
> 
>     Only update negotiated pause when the link is up (new_speed != 0) so
>     link-down/phy_stop() does not clear priv->rx_pause/tx_pause to false
>     and trigger a spurious MAC reset on NC-SI reopen.
> 
> Can that reset happen with the current code?

Fixed in the meantime by commit c69ce234438b

