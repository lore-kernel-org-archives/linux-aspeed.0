Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290ED606A31A
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 14:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=JKG9pPgM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsksm2l3pz308f;
	Mon, 21 Dec 2026 01:53:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797778412;
	cv=none; b=d6WV1NWanVVblZ+4CpCaz4g53GESObRAMfO3n+tIet7nzPK7wIgDP1RIBPQxLnGInX3B5NcSQp0q/bbN1VTLspYVSHMdPu35A/AjW3zj832P2P8uYSLMySMHaEL0uk8MsbSrjzVH/WKWsvsePjr8SupVawEgedH9q5IcoquF7IAwrntof+owQBjZ0tj36ah2poUXkpTZD51OCiJ4crQVK+U0v4xqrIuZQg6glhvknmcy7EKcVEZLbP3IKV93tS618fvk33VmUgydYzHUZ6T9vbUhfKsl3V5x1A8aCOxJerWpG1E+pLyalfcEosG6BGRFUPzh4WHMXyHgmzxW8AilTw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797778412; c=relaxed/relaxed;
	bh=gusfZ95SX58R2SkhwZcmE4rkTF8FPvKLUMn51EKhkPU=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=PQCz3U6Zhrm8hxYoW/sTf9LcQAf69wr4HGcmYB3tHf0wYWaJR8Bqc4vvumovYMGhthj9+FnysNOeC9Qfj2P1NJyBzOYNS41dXZONF785Cs30kjVkevSC7o3MmuAP59ePQkiQF6P69BBjstKAtkQibXHj02WegXDZCiOALDnpB6AqX8YYUqYSQbRD2ws4kWXG0k9TK/zK5084iTFB18KpgtPpuilU+0MVeE3jJpfUQTyFaRO1Zb8iHCbr8Z0mNiFGdIvV8B0Ks8s2XL87nBNwZFhgbxuZA5qIqhkE7jHX1md86oKvU9+3N652mlOvvRwRrLe+Fwk/9C8yvcQC2+wAug==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch; dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=JKG9pPgM; dkim-atps=neutral; spf=pass (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org) smtp.mailfrom=lunn.ch
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=JKG9pPgM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lunn.ch (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org)
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsksl3PNKz303B
	for <linux-aspeed@lists.ozlabs.org>; Mon, 21 Dec 2026 01:53:30 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=gusfZ95SX58R2SkhwZcmE4rkTF8FPvKLUMn51EKhkPU=; b=JKG9pPgMc1ZMx1JXm5Jy2Yy1KM
	NF1QfJJsRW0xatZ4Qt3u0dr+G76gpPI+GuoJOYXyogfOkYtatGF5rkyUwhqC422uZKiC/LHTJ5wF/
	lpt2HJJRm13M6G5wOB96qUbpEBmJSWv7Zrgu9cOXJazewgNN6U0Zcaq1Ezr5Fr2sm1eM=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfIHa-006FV7-KY; Sun, 20 Dec 2026 15:53:06 +0100
Date: Sun, 20 Dec 2026 15:53:06 +0100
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
Message-ID: <0355be12-dbe8-4e98-ba5e-60222a4f92f7@lunn.ch>
References: <20261220104733.891104-1-william@wkennington.com>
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
In-Reply-To: <20261220104733.891104-1-william@wkennington.com>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 10:47:33AM +0000, William A. Kennington III wrote:
> ftgmac100_adjust_link() derives rx_pause and tx_pause solely from
> phydev->pause and phydev->asym_pause, ignoring the local pause
> advertisement. That violates IEEE 802.3 Table 28B-3 in 10 of the 16
> local/partner combinations (for example, when both ends advertise
> Pause + Asym_Pause, tx_pause is cleared instead of enabling symmetric
> TX+RX pause; when local advertises neither and partner advertises
> Pause, both TX and RX pause are enabled).
> 
> Use phy_get_pause() so negotiated flow control is resolved against both
> local and link-partner capabilities per IEEE 802.3.
> 
> Only update negotiated pause when the link is up (new_speed != 0) so
> link-down/phy_stop() does not clear priv->rx_pause/tx_pause to false
> and trigger a spurious MAC reset on NC-SI reopen.
> 
> Fixes: 7c8e5141ca63 ("ftgmac100: Add pause frames configuration and support")
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
>  drivers/net/ethernet/faraday/ftgmac100.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index 565bda9328146..dafb6fb310996 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c
> @@ -1471,10 +1471,8 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
>  		new_speed = phydev->speed;
>  
>  	/* Grab pause settings from PHY if configured to do so */
> -	if (priv->aneg_pause) {
> -		rx_pause = tx_pause = phydev->pause;
> -		if (phydev->asym_pause)
> -			tx_pause = !rx_pause;
> +	if (priv->aneg_pause && new_speed) {
> +		phy_get_pause(phydev, &tx_pause, &rx_pause);
>  	} else {
>  		rx_pause = priv->rx_pause;
>  		tx_pause = priv->tx_pause;

This looks sensible:

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

However, i think there is another bug in ftgmac100_set_pauseparam():

	if (netif_running(netdev)) {
		if (!(phydev && priv->aneg_pause))
			ftgmac100_config_pause(priv);
	}

phydev should not make a difference here. If pause autoneg is off, you
always configure the MAC with the forced setting.

Everybody gets pause wrong, which is why phylink made it much
simpler. If you are having fun hacking on this driver, you could
convert it to phylink.

    Andrew

