Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BD3606A31A
	for <linux-aspeed@archiver.kernel.org>; Tue, 22 Dec 2026 10:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ZerX+/Rc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jts4c0nJDz2yk0;
	Tue, 22 Dec 2026 21:36:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797935808;
	cv=none; b=NEfEPxb66CYx5Ge6n/sOCaantXJkC0U8KB7PgHYGp45mMKGQlNmGpGFZW6vIQwdw66KDkmE3ELaxTY+kd2I/eS3aJMuBdORolgd9y7JpcOgiT/a9YDWUVP5Td9pLMsOezBICpgJJGbgWzvq20TSHsXZxwYTzkP1oTqLm1n/lIFgGdEKU6AW0x2Z1LJshNtGHGngIZrx99HvNdC7aOGUyWCjcDymhcF+NV7F7cEVlK+QXjvDBs2uZQc4moOlWyfjmYzWJLf1rog0jFrP5FSsqgq8gdVbHiLlV4aOpQXhlsE+KybRrLHEHF9TBihrfnepBU8vUzZokFgpTj/MVSbcSRg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797935808; c=relaxed/relaxed;
	bh=uM3/h89xmcicf9RiPAzNNLfqczF661ICUZv8J0/OHzo=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=iP7WBSoDmMJ1OYavT5zj04RRxmh/0kISCFf1vCGNjw7GV206h+uKjyVV96TtXNrXA9gv7OGtUukqU+nxv8BajVe2X9Vz/RfRZEBw5aVZjjPyoleMcmLoLaRO6HdRrqJHjvK2dtsV11Cdz9IoBkfdDCEXtnxIqKvXRomp0uqtiEZlCCqV9A7ZtTHYbufVCT58vgqN3NcSRqQuoD3CnBFLo52+NZ3Wm9MPzWUw6BR/FrXkrwzWQmDNtkyDEvjuYyoWtlE1NOqk+IN/4lsSSoS6Li4vNyIb6O+xfjuruyLmp1MTIpfWVa0lTErwi+gfegRZizCLllktQKB8RRC25uS/Tw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch; dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ZerX+/Rc; dkim-atps=neutral; spf=pass (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org) smtp.mailfrom=lunn.ch
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ZerX+/Rc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lunn.ch (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org)
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jts4Z6Wj5z2yRZ
	for <linux-aspeed@lists.ozlabs.org>; Tue, 22 Dec 2026 21:36:46 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=uM3/h89xmcicf9RiPAzNNLfqczF661ICUZv8J0/OHzo=; b=ZerX+/RcqjA2WKM3Zel3ID5CuQ
	TOK4Ke7788FNbcrleyujv9ah08fAegRhuMRuKoiY5pPcBmwG7i/D7OEW4SIEwU/VblFF9G0EXG9nm
	nKiC2RFkHU2dQdBf6gXqmi0WsVgEAtKAhNVi+7hQ1JWIbNJk+UOqu5UoSUxGsS2TrqYg=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfxEG-006Y1f-54; Tue, 22 Dec 2026 11:36:24 +0100
Date: Tue, 22 Dec 2026 11:36:24 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Tan Siewert <tan.siewert@9elements.com>
Cc: William A Kennington III <william@wkennington.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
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
Message-ID: <523a940c-8412-412e-af43-1da3edc949fd@lunn.ch>
References: <20261220104733.891104-1-william@wkennington.com>
 <0355be12-dbe8-4e98-ba5e-60222a4f92f7@lunn.ch>
 <20261220211440.2427036-1-william@wkennington.com>
 <ce5c4497-1fbf-48db-895a-484b9f5995f7@lunn.ch>
 <77b9edb7-86f9-4947-a6f1-0bf2918c1e04@wkennington.com>
 <dba3052f-66d0-45f9-a80d-509a59a64fe4@9elements.com>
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
In-Reply-To: <dba3052f-66d0-45f9-a80d-509a59a64fe4@9elements.com>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 12:01:01AM +0100, Tan Siewert wrote:
> On 12/21/26 11:50 PM, William A Kennington III wrote:
> > 
> > On 12/21/26 4:07 AM, Andrew Lunn wrote:
> > > > One step ahead of you :) I posted an RFC conversion to phylink (along
> > > > with locking, page_pool, and 64-bit stats) for net-next here:
> > > > https://lore.kernel.org/netdev/20261220083900.1-1-
> > > > william@wkennington.com/
> > > Cool. I will try to find time to look at this over the next couple of
> > > weeks. There are some interesting corner cases in the driver with the
> > > aspeed hardware. What variants have you been able to test it on?
> > Right now it is tested in the 2600 and 2750. I don't have easy access to
> > 2400 and 2500 unfortunately, though I might be able to find 2500 in a
> > lab somewhere...
> 
> I should have an 2400 board somewhere laying around in my lab (A 2500 system
> is right on my desk).
> 
> If you need hardware test assistance let me know!

I had a quick look at the patch, and the phy interface mode and fixed
link handling changes don't look obviously correct. Anything you can
test in this area would be great.

But i also think the patch needs breaking up to try to make it more
obvious it is actually correct. A lot of the code around interface
mode and fixed link should not be dependent on the choice of phylib or
phylink, so it should be possible to split these changes out.

	 Andrew

