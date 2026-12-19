Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85018606A333
	for <linux-aspeed@archiver.kernel.org>; Sat, 19 Dec 2026 10:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=B4uuUQ3m
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4js1hV5jLCz3bSw;
	Sat, 19 Dec 2026 21:58:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797677882;
	cv=none; b=fOfpilgUd1hmc9Aw1LrOF4A+Bqq2YL/4+ja9l3U6z/sLS/NJ4lQGo7BrS5kpbWOl6BAOLoIT20tmjZuB+//IQtarQmt3whtQ401EfJojPL7LPi+gB6zxW6tjJxsdj5+pgSU/L21e3+/tdBpC7prQS3C7xU6cxKYAJQTdKGsw+rzSHVxBleV5AftqWjt/NXVD63xqCcHkfvNtCOvShmLpM4fQ20F0kfyRVSf/hXb0S4b6WMKVzNF00gmNvNYlWkoJJl3Mvh3sDLN6knLvQBJEGsFz99gImnkal+X7qFooDLyOA+fSvLXXude1foi/vBzp3Qh2YGgObQ4J1gTvBgSvRg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797677882; c=relaxed/relaxed;
	bh=JLSMi2aGOiamlopAfMOim/GuaCJU+LfwgkVh3DF1IQY=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=aurAEHC0tF80dDZvFlCReIuUZpFOLU8Xb7ElQ8ri6t1j9+lTcLZQGxvWI9mT8Yo41fHbZFaFQFRnl3dZUu8MOr4aP8AdmiwkPTrNNhbMa4/Bb9Aw5lGRQjDLkD9AhM6Hc5W+V0d18e5M84kevtHLq+X6YbyUHCGU8zrmY5Vw/ixXBOj7X5vmYYTPFbr4Xe7N7GZ2Efb+coscE/lxQCiN2oP7LDTySRDMHBQnD3JBg88WyUD5a1yVuAals9QKdWQmP21EcOC1g1wvwYuAP2SjL0sGyEeRV5VowN6i7VXQvHX4i2jiEb+aHE+RLcudV7wVF0dOHBDk1dxeYCpzviBoZA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch; dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=B4uuUQ3m; dkim-atps=neutral; spf=pass (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org) smtp.mailfrom=lunn.ch
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=B4uuUQ3m;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lunn.ch (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org)
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4js1hT562xz3bQm
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 21:58:01 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=JLSMi2aGOiamlopAfMOim/GuaCJU+LfwgkVh3DF1IQY=; b=B4uuUQ3moq38ONrzcOyU5gLJqI
	v0Wp0TPJ/sgTB9SzPs3sEB0Pw3+d8CPFS9o8TxqJXw4CNOkZ9MrymY6/Iy7xEaHfAFna+iEZA6oQa
	h7PnTQ3MKO/b8GVgM2jjUa7oeDNvlc2VLzFNwfINnQVMbNaD4q6k2oAYjfpCeLzKTE1U=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xes8H-0063u7-Ny; Sat, 19 Dec 2026 11:57:45 +0100
Date: Sat, 19 Dec 2026 11:57:45 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "William A. Kennington III" <william@wkennington.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 10/13] net: ftgmac100: Fix rtnl_lock deadlock and
 serialize reset paths
Message-ID: <f9ddc8c7-5c8f-48b0-9575-4c72a0638a7a@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com>
 <20261218085656.3904602-11-william@wkennington.com>
 <09351ac9-6c31-43bd-9ff1-17791dc6d130@lunn.ch>
 <20261219070142.2228413-1-william@wkennington.com>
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
In-Reply-To: <20261219070142.2228413-1-william@wkennington.com>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 07:01:42AM +0000, William A. Kennington III wrote:
> On Fri, Dec 18, 2026 at 02:00:59PM +0100, Andrew Lunn wrote:
> > I don't know this driver too well.
> >
> > Why are we in this mess in the first place? Is the driver structured
> > wrongly? Rather than adding more locks, would it be better to fix the
> > structure of the driver?
> 
> Yeah... this definitely is a mess and adding more locks is not helping.
> Let me do a bigger fixup of this and send it in v2.

We are about to enter the merge window. Maybe split off the patches
which are not controversial, and submit them for merging. A big
rewrite as you suggest is net-next material, so will need to wait for
the next cycle.

    Andrew

