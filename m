Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B96606A31A
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 12:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=yln3Tvau
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtH8f1kMRz2ybK;
	Mon, 21 Dec 2026 23:08:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797854898;
	cv=none; b=CMi9wM7j0ZEy/kQvJtQyXY8uMu5kLZv/9VXCqEA3UM3motmwGd8RniVP3eYOdkg2vbqQjTrxZ/UcWubqrGXJQAdXy4CQbkvxH/o+nw//JOmVdmJRZxAv9Mnl4c6c89D4jx3yNEnICB9IVCAighHidgt2OX/HRIM3zEN+MGFCJJXZH2fRbexbqCWrNxk2io9vfxoamy3HeDdDRaypPb0hDo7l/RK3ag2zVO+rqjrw4PD4xwJWVEaZpvce0zsva4JxGjtYR+z3kAu7/CoAULfUnpxJOcq9AhgB/fTwcaqYExgYjx42kG6oN9z8nLGago2rf3rlyzaIQmAw3hjyzwCknA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797854898; c=relaxed/relaxed;
	bh=mg73oJRy9fE596GYf3VSg9DEv2EIVDfJ5V8WPQQOXus=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=NOsqtTxN34MSE+a+eEfq61VjYyhoMki0wlNr72BivXUCcKXSMMMYwdTeVV4sU1bwyp+q2AnqL2srlu66i7LHTmmub56d/bktjSVdSY9PWAUCNx3wSrPaiI5Pgoflgveyn2xnHLR2PFT8AaKQ6BSQnFNXU62uTG7QxfHclfPq/wJBOooxqt/ykZbGwtG08Slm0Y4vWKv7R0+ldHo9X2jijBmu3kKbz1qe7zUOBgOsb/pliLS5R5MycsX4JC1miMZyfHCNEKKqhf3hDiuTg07TXcKxQGqY/VMi9Qe+dbA8RYUBVPIDfDiHOA5aKmsENGZQstIu6gAtg8/UNkjiW97KbQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch; dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=yln3Tvau; dkim-atps=neutral; spf=pass (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org) smtp.mailfrom=lunn.ch
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=yln3Tvau;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lunn.ch (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org)
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtH8b52Q7z2ySm
	for <linux-aspeed@lists.ozlabs.org>; Mon, 21 Dec 2026 23:08:14 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=mg73oJRy9fE596GYf3VSg9DEv2EIVDfJ5V8WPQQOXus=; b=yln3TvaukhmOmWmXJtPwQztxQe
	thQuM8E+WcKKrXClOuLSubTQpnTKa96VY4UeIJqEMh2A6ua/Hx6q8O/NXGxs4sPdYZuAx86f/3npp
	nK64m3zDbrMEchqKiQqa6nidCjzLF4vvwcyys1MaooeOmM1yPbSPV6MFAfGf5N5/5QwU=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfcB4-006NuQ-Ra; Mon, 21 Dec 2026 13:07:42 +0100
Date: Mon, 21 Dec 2026 13:07:42 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: ftgmac100: Use phy_get_pause() to resolve
 negotiated pause
Message-ID: <ce5c4497-1fbf-48db-895a-484b9f5995f7@lunn.ch>
References: <20261220104733.891104-1-william@wkennington.com>
 <0355be12-dbe8-4e98-ba5e-60222a4f92f7@lunn.ch>
 <20261220211440.2427036-1-william@wkennington.com>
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
In-Reply-To: <20261220211440.2427036-1-william@wkennington.com>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> One step ahead of you :) I posted an RFC conversion to phylink (along
> with locking, page_pool, and 64-bit stats) for net-next here:
> https://lore.kernel.org/netdev/20261220083900.1-1-william@wkennington.com/

Cool. I will try to find time to look at this over the next couple of
weeks. There are some interesting corner cases in the driver with the
aspeed hardware. What variants have you been able to test it on?

	Andrew

