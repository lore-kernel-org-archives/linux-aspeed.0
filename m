Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEDB606A32F
	for <linux-aspeed@archiver.kernel.org>; Sat, 19 Dec 2026 11:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=cO5syI/Z
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4js1pC1Fp8z3bSw;
	Sat, 19 Dec 2026 22:02:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797678179;
	cv=none; b=hDhMRon162de58CZco8AIOr+YkVcW1Y0ep9HQIVKu6yabaTKpeJDGn+Yy6y/b+oRPts1W1GK46K93RwoR9/Y0zYZ475Sy7JfRBBqsBwaXgh00gZtzQJLx0iFE5kSeqU32+aphuOBzo8jbWodmRDnJn0mRZ9rn3pTYw+4oWJ7G/qkTprCJ8utGrNRtlvhvIs/LgWmRhF6KDXdN7SFuf56HNY8mJpyMtvLGzjluMLTLPap+laUv+WVZx/JLXS7XeGGb9WxusmZXeReImE2+MxjgfU5W9J+KCPYijghb8aCsjh1oBRhsVIYtfMosgZtZuoXSSYgPfha249FUL+gQEf2uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797678179; c=relaxed/relaxed;
	bh=/5BHkFBxJWR3BiyvMGKdR0WFg/+Gxc7ETVu3SvrfZxc=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=CTat0/bQB092mX4aiL1NrgPTQ/JAMXUeoIZ9pOfVWaRScxE+DGTN+I+AW/QhRmCDe4Z8pbwNT2JEl3WyHexUwzHpZjZeOjHb7+CEpJoxyeLBzpvWz+TrpELG0GRiIVgg4tOi7MIO9DRq4CasZze6jwcfnaVdhejWs+W8owK7l0JwI5xKCUUD7Udaz+SFTFb2y8QKMIf3KyHkgOHhDomBoVjnx/kA2zXgXtGjIeV1Jbm3Oiv+sKqm6pseCljFcD4mKN+CrViYayEc8SE3e/8ynQkeq+ltyn5VlCyAFZ41UlY0RN662WbiLOTue1MMem/3P5e3ZkLuxKqZrKJzhUGq8Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch; dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=cO5syI/Z; dkim-atps=neutral; spf=pass (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org) smtp.mailfrom=lunn.ch
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=cO5syI/Z;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lunn.ch (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org)
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4js1pB38yvz3bQm
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 22:02:58 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=/5BHkFBxJWR3BiyvMGKdR0WFg/+Gxc7ETVu3SvrfZxc=; b=cO5syI/ZKN/ZqAlAZy0Lpiywlg
	sm1qj6zhMvGVw68YWz0/cU3qpJiVTV6ZHuVplgqn1PhWIhFg6qRF83Lb99kObn4BFAeIt4JxyqqfG
	bFECbeyRUeCAtaDmQVjtoV4Jah3FgLWFYvzouuKu8fJiVSIskyilDBUBkY3+PlpJtltQ=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xesDA-0063y5-3L; Sat, 19 Dec 2026 12:02:48 +0100
Date: Sat, 19 Dec 2026 12:02:48 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "William A. Kennington III" <william@wkennington.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 11/13] net: ftgmac100: Preserve pause frames on NC-SI
 fixed PHY
Message-ID: <a4d6cf6c-5aea-46e9-9670-252529b6593e@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com>
 <20261218085656.3904602-12-william@wkennington.com>
 <8425e305-fbce-405f-98ee-9e3b1d1e3f76@lunn.ch>
 <20261219070145.2228505-1-william@wkennington.com>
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
In-Reply-To: <20261219070145.2228505-1-william@wkennington.com>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 07:01:45AM +0000, William A. Kennington III wrote:
> On Fri, Dec 18, 2026 at 02:20:33PM +0100, Andrew Lunn wrote:
> > > +	phy_support_asym_pause(phydev);
> >
> > I cannot say i understand what is going on here, but it seems odd you
> > set .pause = 1, .asym_pause = 0, But then say
> > phy_support_asym_pause().  Does the fake negotiation used by
> > fixed-link result in symmetric pause being passed to adjust link? Can
> > async pause be configured by ethtool --pause?
> 
> Using phy_support_asym_pause() there was a mismatch with .pause = 1,
> .asym_pause = 0. I switched it to phy_support_sym_pause(phydev) for v2.

Which i'm not sure is correct. You say in your reply the hardware can
do asym pause. You might never get it via 'negotiation', but if it can
be forced, then you should declare the MAC capability via
phy_support_asym_pause().

	Andrew

