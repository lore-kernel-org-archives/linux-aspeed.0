Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3325606A32D
	for <linux-aspeed@archiver.kernel.org>; Fri, 18 Dec 2026 13:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ykVW9W4V
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrT3N4fqSz3bpW;
	Sat, 19 Dec 2026 00:27:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797600448;
	cv=none; b=CqbC5lWXh9NJPiwL1Rkwe8j+nA9eLUQgjxU+uk6JEYUrE4cllIVf75Vf+ItUAe1/decNF4PrnfxTNEIcg2mGw4UFS4sOTYh+qFhQZlAJkD4gMlpZnEa/4dCr6NcEpE61qnCzg9wDUKoYUrhETCABqmpDGcmZgPWBeJUNixPthBFKi/EER3dTrEcJqTD2v/pHdfoboXkdnj5mwFsPTxOBJwQKzUveuKzHe3QFnZh44ankekd2CoDo1NZqQkdDaEk2N5IP4FxBW6tB0poaCGzSK+J6QhtKFdS1v9aQpmZKGosct14/JOr8t0aTI5DRgHzZAfkO2e5DLQHUxGFjMXfPAA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797600448; c=relaxed/relaxed;
	bh=mkNrA4kX8UfSassEp/jB/qGBupsWTY5InoHsvjXgl3k=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=bTIyrjhLCRmgHC2ESie6jOZWg7hosxUU7HCOHQIjR6rTb357hCYsNCoIG4I2S9XFfHkebU2PGcflVlzl/Koe6CLSAZUWFXppki1lCAdXcVPoFsquFhFHfPOxtNSgAzr+d9tzJ6v2FhKzN8Hun2U7K3X72OGyLvEIbXCblbj1kRZtA8ayaG91zGRsCHwAew3utAgh83EJxI7Wkcpc/Xp+tItoMK3A3NeU5jGwLlFjJMvD1HNJEbF57wrYBFTF+ipSj3dDc/6OvU7k/3HqbijM8uetWL4IjVUBbLNYjBDogwwra4OzcSFUgHniUyvQ/a0clRR++fRo/F4U1HyWQlDkaQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch; dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ykVW9W4V; dkim-atps=neutral; spf=pass (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org) smtp.mailfrom=lunn.ch
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ykVW9W4V;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lunn.ch (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org)
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrT3M6gYTz3bpM
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 00:27:27 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=mkNrA4kX8UfSassEp/jB/qGBupsWTY5InoHsvjXgl3k=; b=ykVW9W4V+Iwd2G9Kxo9G1BpvtL
	K4v3LbvEXEgZ7YNo2R84dlUGOP2l1Tgh/z52hwffmMUbJh/gRpJ5QM4KHAZSUHU4mqOS4S3P8+Mdq
	92MVdQh5jcptWLWMzdnHbmBh0xmQ4rTSFJ2cJE+N8sSZ6GKTyj8ApP5XaoKIC8t5+D/M=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeXZz-005tQD-Rt; Fri, 18 Dec 2026 14:00:59 +0100
Date: Fri, 18 Dec 2026 14:00:59 +0100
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
Subject: Re: [PATCH net 10/13] net: ftgmac100: Fix rtnl_lock deadlock and
 serialize reset paths
Message-ID: <09351ac9-6c31-43bd-9ff1-17791dc6d130@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com>
 <20261218085656.3904602-11-william@wkennington.com>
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
In-Reply-To: <20261218085656.3904602-11-william@wkennington.com>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 08:56:53AM +0000, William A. Kennington III wrote:
> Commit 1baf2e50e48f ("drivers/net/ftgmac100: fix DHCP potential failure
> with systemd") changed ftgmac100_adjust_link() to unlock caller-owned
> netdev->phydev->lock and call ftgmac100_reset() synchronously. Because
> ftgmac100_reset() acquires rtnl_lock(), this causes AB-BA deadlocks
> between ftgmac100_stop()/phy_stop() and ftgmac100_adjust_link() as well
> as recursive rtnl_lock() self-deadlocks, while unlocking phydev->lock
> violates phylib locking invariants. In addition, ftgmac100_set_rx_mode()
> runs under netif_addr_lock_bh() without rtnl_lock() and could write
> MAHT0/MAHT1 and call ftgmac100_start_hw() during reset or teardown,
> while ftgmac100_set_features() performed an unsynchronized MACCR RMW
> reading stale pre-commit netdev->features and racing with RX NAPI.

I don't know this driver too well.

Why are we in this mess in the first place? Is the driver structured
wrongly? Rather than adding more locks, would it be better to fix the
structure of the driver?

	  Andrew

