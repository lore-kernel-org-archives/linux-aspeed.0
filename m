Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF08606A32E
	for <linux-aspeed@archiver.kernel.org>; Fri, 18 Dec 2026 13:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=hRbWy9L6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrSvm0jzbz3bpW;
	Sat, 19 Dec 2026 00:20:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797600052;
	cv=none; b=eNCs4zVbYB6zbXtcyzGDvGRFBW3gm97LppHRgbzPDIF2zs7hzVwGPZ/fg3GKNb7cSfA8lZseBhV0O/6A3bjjMZKlgdB5dvVi9RdO/dfJEnYQJCpm+Xwec2ljYTSNa6Lh9xmsLJWebhU7Xff8y8EJXZ8fOloj/yQnWj2fkr560VDjhtm5LSKFI08V9BY77gkXOYeiLaOupzMP+ERK5IUFJTVGCt4BuNGMCTQoAIpTg9abF+naJDuj/6cL+G/YtKmhatXdHJW4T7ggf8SHi9K+JaQ4guKOKVJyPsHGoxdPJM6e6RRZbyYtIZV5iuLm8KXlaWmWQfpZH09C6ojE5172Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797600052; c=relaxed/relaxed;
	bh=swtJ4lIhujSzg99JLlSIIjv6qqCkl3R457wm+55pMKs=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=WvuHL750RIiUOQxITacWzV6FDJxGCgElVxfZmD/yFRDBjb3Fm94G5w9oCvndlTuGH3gqeTRExzORQ/P9Ot1BXJitX5kUqt7TQx6VSuR1elGaWT2pBrkMxOcEFyNBamxZSWVfnwjq2sOb7x+qLr4ZrTajTEBxQYUhu40CwV1ReR3lBKCPJajmNDQkEBbLOt+2p8doiZKZy6lfFOZuX5ZwfhbpZoTbkm0gf+L56u7rF/PvmRPxPXFjXHJoku1HeVTf56FIEGnEMOxidCXqxmOTYe1bQan3vh9PJef4DCmCU/540IJXAY6tkgEZtwF+F7y5zQ8Plfy3I0CC+eQr0A4ADA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch; dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=hRbWy9L6; dkim-atps=neutral; spf=pass (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org) smtp.mailfrom=lunn.ch
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=hRbWy9L6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lunn.ch (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org)
X-Greylist: delayed 1159 seconds by postgrey-1.37 at boromir; Sat, 19 Dec 2026 00:20:49 AEDT
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrSvj28pdz3bpM
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 00:20:49 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=swtJ4lIhujSzg99JLlSIIjv6qqCkl3R457wm+55pMKs=; b=hRbWy9L6FcWc2kNfh0kfXTK9He
	hq8715BpdzGf/HDnjUcZWO/rDsl7hMbdMbKPuoIEevJ3unzR5sHa6Wwcbdes3zrfiuvVrg6ja9qyQ
	RaJxfhEu+4tBqKt8SbpublRKBzKbKj8AAY0sHZ/qbjD+eJq70W/G8z2rn3eUcf6Sg7RY=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeXsv-005tdy-TS; Fri, 18 Dec 2026 14:20:33 +0100
Date: Fri, 18 Dec 2026 14:20:33 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 11/13] net: ftgmac100: Preserve pause frames on NC-SI
 fixed PHY
Message-ID: <8425e305-fbce-405f-98ee-9e3b1d1e3f76@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com>
 <20261218085656.3904602-12-william@wkennington.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218085656.3904602-12-william@wkennington.com>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index d6a116fac5e70..33a8fd47cb086 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c
> @@ -68,7 +68,7 @@ static struct fixed_phy_status ncsi_phy_status = {
>  	.link = 1,
>  	.speed = SPEED_100,
>  	.duplex = DUPLEX_FULL,
> -	.pause = 0,
> +	.pause = 1,
>  	.asym_pause = 0
>  };
>  
> @@ -1955,6 +1955,8 @@ static int ftgmac100_probe_ncsi(struct net_device *netdev,
>  		goto err_register_phy;
>  	}
>  
> +	phy_support_asym_pause(phydev);

I cannot say i understand what is going on here, but it seems odd you
set .pause = 1, .asym_pause = 0, But then say
phy_support_asym_pause().  Does the fake negotiation used by
fixed-link result in symmetric pause being passed to adjust link? Can
async pause be configured by ethtool --pause?

	Andrew 

