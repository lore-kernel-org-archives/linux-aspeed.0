Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD98F606A31A
	for <linux-aspeed@archiver.kernel.org>; Sat, 26 Dec 2026 04:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWjgD9h2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx8MN2xNLz30Wd;
	Sat, 26 Dec 2026 15:12:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798012099;
	cv=none; b=LRYJBGhECRb6lUT27kf7GdIL8prGQWuC2g+hvVTA9XRlPPmNzHqSEarF/SOlcjT3cQDk2j1uZPMTjGOalgBuZN4j63Iu281bwcW0WET2q2sHdfgOVteK+Ma6y8kwa0RKeHR7rKsUJbk80Gq46DaPn531jUT6ZFEWfoPDwiYVreHCoRr5qJmRY90GasOjOTpqwmM2jaXw8UB6zdkCaom84ihzDqAAvBXhX48op9N1yge2Hi1EHRhUZr8aa+yyRUWeUYtgaxrDcajWawez5ysKA6EHTMTMVr8cdgmHqWazpVcnSKbFvNsvOl2uG2trfXb7S5rYG8x8S4xvD+Mz9DaijA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798012099; c=relaxed/relaxed;
	bh=M7gujQbmJu3H3JHiuzlYXOl9cLzn3tkvFQx9SCtffUo=;
	h=Subject:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=icjBfTNQQXFdhnlCZ7KwmiutFczsQdSY+4PDDXTG12bIR04T9C2u0kmkGFy6qdvAqV3yxuzJZIRWkO9XhENbaCCEM52miuOaKoBBdYl7riZ+hAzV2lQwGu0DNEYJ6DyPCsMr0K1fO6Y9yREHGNZk1xaQme1O081dUYanO0syKPy+KjlHPlkFxCrgf2IFkC5+kMtSDvFQyL8wXK99f8KMJRMJHpjescJ+HRt4VODoezJE62OoIui3KhHDn34bMYjV0o/XORIRZ5HoMaPdFoqwmrLBHNkVTcuvqYtY09GcqtFcbc/qjoASLgt9rlc0L9KYe8Ub+gYK3Rz/Dn/Aa/QaQg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWjgD9h2; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWjgD9h2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvPHk4Y0wz2yCP
	for <linux-aspeed@lists.ozlabs.org>; Wed, 23 Dec 2026 18:48:18 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6386661872;
	Wed, 23 Dec 2026 07:48:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C5B91F000DD;
	Wed, 23 Dec 2026 07:48:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798012096;
	bh=M7gujQbmJu3H3JHiuzlYXOl9cLzn3tkvFQx9SCtffUo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YWjgD9h22g2n0uknTRylFFQewySmI0QHUJE2Dsa8YGGhElSZU4GXXRgkvTIyVfHe5
	 iTmlEagy3/mQl2ntnFgUJxbToQCbC7G6pwgerRUr+4y+37IGuk8gGOaOTGijpOQJ6e
	 vBWNFNts1EV61dIDekUjJ5AKTh5aK+2CBuDfopnJt3qzVH2lTosPxpmi+ItU7tZhng
	 gnbrBTfMMdHw+5r0BRexBF/dip76kzUoDf/Frij3SkTqPEfJlKPbyxaXGORS3DOoIk
	 MYCIaHOIUTyT+YN4rJDa4fn/BXYeOch5bBnOmwYY0NlwbVmgr0Fz0F2wpKnKQys2Xb
	 Gkakz1DKWT88A==
Subject: Re: [PATCH net v2 09/13] net: ftgmac100: Serialize reset against
 interrupts and NAPI
From: netdev-bot+sashiko@kernel.org
To: william@wkennington.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, joel@jms.id.au,
 andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:48:14 +0000
Message-ID: <179801209485.179043.5944304146386427424@kernel.org>
In-Reply-To: <20261219070147.2228631-10-william@wkennington.com>
References: <20261219070147.2228631-10-william@wkennington.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] At this commit, ftgmac100_reset() still does not exclude
  ftgmac100_set_rx_mode()…

Pre-existing issues:
- [High] Deadlock between ftgmac100_stop() and the phylib state machine.

--

net: ftgmac100: Serialize reset against interrupts and NAPI

This patch reorders the quiesce sequence in ftgmac100_reset(),
ftgmac100_stop() and the ftgmac100_open() err_ncsi unwind. The IRQ, NAPI,
TX and MAC DMA are now shut down in a fixed order before rings and buffers
are torn down. It also switches ftgmac100_poll() to napi_complete_done()
and drops several unlocked IER writes.

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index 41b6a5e5e4dc6..8922dda169a25 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c

[ ... ]

> @@ -1421,11 +1421,18 @@ static void ftgmac100_reset(struct ftgmac100 *priv)
>  	if (!netif_running(netdev))
>  		goto bail;
>  
> -	/* Stop the network stack */
> +	/* Quiesce hardirqs first, then NAPI and TX */
> +	disable_irq(netdev->irq);
>  	netif_trans_update(netdev);
>  	napi_disable(&priv->napi);
> +	synchronize_net();
>  	netif_tx_disable(netdev);
>  
> +	/* Mask and flush IER and clear any latched restart */
> +	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
> +	ioread32(priv->base + FTGMAC100_OFFSET_IER);
> +	priv->need_mac_restart = false;
> +
>  	/* Stop and reset the MAC */
>  	ftgmac100_stop_hw(priv);
>  	err = ftgmac100_reset_and_config_mac(priv);

[Severity: High]
Can MAC DMA still be turned back on between ftgmac100_stop_hw() and
ftgmac100_init_all() here?

ftgmac100_set_rx_mode() only checks netif_running(), which stays true for
the whole reset, and then rewrites MACCR:

drivers/net/ethernet/faraday/ftgmac100.c:ftgmac100_set_rx_mode() {
    ...
	/* Interface down ? that's all there is to do */
	if (!netif_running(netdev))
		return;
    ...
	/* Reconfigure MACCR */
	ftgmac100_start_hw(priv);
}

ftgmac100_start_hw() sets FTGMAC100_MACCR_TXDMA_EN, FTGMAC100_MACCR_RXDMA_EN,
FTGMAC100_MACCR_TXMAC_EN and FTGMAC100_MACCR_RXMAC_EN.

ndo_set_rx_mode can be reached without RTNL. For example, an unprivileged
setsockopt(IPV6_ADD_MEMBERSHIP) goes through:

ipv6_sock_mc_join()
  __ipv6_sock_mc_join()
    __ipv6_dev_mc_inc()
      dev_mc_add()
        __dev_set_rx_mode()
          ftgmac100_set_rx_mode()
            ftgmac100_start_hw()

For legacy drivers that are not ops-locked, __dev_set_rx_mode() calls
ndo_set_rx_mode while holding only addr_list_lock. That means the
rtnl_lock() taken in ftgmac100_reset() does not exclude it.

If this runs after ftgmac100_stop_hw(), DMA could be re-enabled in any of
these cases:

- the block is held in SCU reset
- the SW reset has cleared the ring base registers
- ftgmac100_free_buffers() is unmapping and freeing the RX skbs

ftgmac100_stop() and the new err_ncsi unwind in ftgmac100_open() have the
same window. It runs from ftgmac100_stop_hw()/ftgmac100_reset_mac() to
ftgmac100_free_buffers()/ftgmac100_free_rings().

The commit message says the patch will "Quiesce hardirqs, NAPI, TX, and MAC
DMA in strict order". Should ftgmac100_set_rx_mode() be excluded during
these windows as well?

A later commit in the series, "net: ftgmac100: Fix rtnl_lock deadlock and
serialize reset paths", appears to close this gap. It adds priv->resetting
under netif_addr_lock_bh() and makes ftgmac100_set_rx_mode() return early
while that flag is set.

[ ... ]

> @@ -1673,19 +1696,30 @@ static int ftgmac100_stop(struct net_device *netdev)

[ ... ]

> +	if (priv->mii_bus)
> +		mutex_lock(&priv->mii_bus->mdio_lock);
> +	ftgmac100_stop_hw(priv);
> +	ftgmac100_reset_mac(priv, 0);
> +	if (netdev->addr_assign_type != NET_ADDR_RANDOM)
> +		ftgmac100_write_mac_addr(priv, netdev->dev_addr);
> +	if (priv->mii_bus)
> +		mutex_unlock(&priv->mii_bus->mdio_lock);
> +
>  	if (netdev->phydev)
>  		phy_stop(netdev->phydev);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
this phy_stop() deadlock against ftgmac100_adjust_link()?

ftgmac100_stop() runs with RTNL held. phy_stop() takes phydev->lock. Then
phy_stop_machine() waits for the state machine work with
cancel_delayed_work_sync(&phydev->state_queue).

That work can be inside ftgmac100_adjust_link() handling a link-up change.
If so, it drops phydev->lock and calls ftgmac100_reset(), which begins with
rtnl_lock():

CPU1 (ip link set down)            CPU2 (phylib state_queue work)
ftgmac100_stop()  [RTNL held]      phy_state_machine()
                                     ftgmac100_adjust_link()
                                       mutex_unlock(&phydev->lock)
                                       ftgmac100_reset()
                                         rtnl_lock()  <- blocks
  phy_stop()
    mutex_lock(&phydev->lock)
    phy_stop_machine()
      cancel_delayed_work_sync()  <- waits for CPU2

The err_ncsi unwind in ftgmac100_open() also calls phy_stop() under RTNL
after phy_start(), so it seems to have the same problem.

The same later commit, "net: ftgmac100: Fix rtnl_lock deadlock and
serialize reset paths", appears to fix this. There, adjust_link takes
priv->reset_lock and calls __ftgmac100_reset(), which no longer takes
rtnl_lock() or phydev->lock.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219070147.2228631-1-william%40wkennington.com

