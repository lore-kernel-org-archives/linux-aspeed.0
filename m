Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22839606A31A
	for <linux-aspeed@archiver.kernel.org>; Sat, 26 Dec 2026 04:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5WTEV2U
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx8KC0Tknz30WQ;
	Sat, 26 Dec 2026 15:10:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798104006;
	cv=none; b=SpRjeGtbPvrLolywaZmUsM+qdWduFd1qTk68xr72cYHFrc0L8gWoyffTj3lg/8Led1NZSjG90jmJ4GygYjX7Y//i23KKHeydiu98ZTGIG5kWtfYD9tkjrL2S5ngY5DE3TIzGT+G88b1SS9JRHhi+G7bimttWT0jkBbyB3ljPvBPINUGWSRI+A6p2oDmmn+Ri2iB8Zwtthq8Qxnpzr6FNbXUL2qYnszalL+1U067+yEYmFk86psh2zkUIKIPVnvi3CNHECQv+GBDKuREiXHm5KslMwbAVG0aq8rrE1JDMpOojYb5v8FSSahJwoCMINHzJqJyJxliegcKYz83KGGvx/A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798104006; c=relaxed/relaxed;
	bh=iwM6yBuzE6nN8nYEf3Yijj0PrWb2QYuh82tJvTnUk4w=;
	h=Subject:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=aCB8TrizUqBXHBKZlI6iJugzbUxK8fkYD29qlCVb8erEWxwocirThuhJQ/RSfdBsQ07H8NMgSXX5Wt4Zug7+JFUpLhXlmxxjV3QNs+tFVUxmoo2ua2SeNM71tFfg3sStHa572geUQ798jCzHX7WM/+MswragD1GwdyydgsBA++D5PZMXDv8tkBju6PXywqm7ATjVBALYq+j50q5TB80EMQZV4WeplxalfrsmI+w20d5vhRau79ExOVb1Ku8NsXeufov0bUzZSVHSEiKJtlNsW73M6Z3KSNqpBz61fAGgL30XYDQgzZ6hG3e1HUuDmb1/Q3rIQIcqCFK9ZcB9rInPcQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5WTEV2U; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5WTEV2U;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jw3H96mYdz30P3
	for <linux-aspeed@lists.ozlabs.org>; Thu, 24 Dec 2026 20:20:05 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BB252436F6;
	Thu, 24 Dec 2026 09:20:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D03E11F000DC;
	Thu, 24 Dec 2026 09:20:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798104003;
	bh=iwM6yBuzE6nN8nYEf3Yijj0PrWb2QYuh82tJvTnUk4w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=H5WTEV2UVNeVe6kF4M5QW6em/kErAv7flRdx1zeK+eFPhgDRn2wZKq+vmM0N646Bl
	 Pza4zdOVn4/Hpuo1L/6DPTtolZpwShIyAKjnmFX63udx/j/gfmnz5E8VvbE5k+SXE6
	 kx7IxAdZelAikxmC56yoPpiKZv66c06x3lFJZ7iRqYGYf4e8Vk1fYox5IU2Smj6lmf
	 smNfR7komrEHzGyLe4sS51ET2U5LjKdUhk2kSv/jcajF10EG+I4ns/derlLjX5OFob
	 Zm249PiXZhaAyu1nqooBQcRvCAEPoXE61hCtYwXP0EDM4rNCsscbz92EhQP5FjN0Nv
	 bxkV7Pkib/r8A==
Subject: Re: [PATCH net v3 11/11] net: ftgmac100: Restore MAC address after
 probe clock enable
From: netdev-bot+sashiko@kernel.org
To: william@wkennington.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 joel@jms.id.au, andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 09:20:02 +0000
Message-ID: <179810400240.179043.17791497043866355998@kernel.org>
In-Reply-To: <20261220083800.1-12-william@wkennington.com>
References: <20261220083800.1-12-william@wkennington.com>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch puts MAC_MADR/MAC_LADR back after one reset site
  only: the MACCLK enable in ftgmac100_setup_clk().

--

net: ftgmac100: Restore MAC address after probe clock enable

On Aspeed SoCs, enabling the MAC clock gate releases a coupled SCU reset
that zeroes MAC_MADR/MAC_LADR. This patch writes the non-random
dev_addr back to those registers right after MACCLK is enabled in
ftgmac100_setup_clk(). It also adds a readback in
ftgmac100_write_mac_addr() to flush the posted writes.

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index b0c74b3392a7f..0163d95de2074 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c

[ ... ]

> @@ -1827,6 +1829,10 @@ static int ftgmac100_setup_clk(struct ftgmac100 *priv)
>  		return PTR_ERR(clk);
>  	priv->clk = clk;
>  
> +	/* Restore non-random MAC address cleared by clock-coupled reset */
> +	if (priv->netdev->addr_assign_type != NET_ADDR_RANDOM)
> +		ftgmac100_write_mac_addr(priv, priv->netdev->dev_addr);
> +

[Severity: Medium]
This restores MADR/LADR after the probe-time clock enable. Can the same
zeroed-register state still be reached through the resets in
ftgmac100_open()?

ftgmac100_open() calls ftgmac100_reset_and_config_mac(). On Aspeed RMII
without an embedded MDIO bus, that function pulses the same SCU MAC reset.
This is the usual AST2600 NC-SI setup:

ftgmac100_reset_and_config_mac() {
    ...
	if (priv->is_aspeed && priv->rst && !priv->mii_bus &&
	    priv->netdev->phydev &&
	    priv->netdev->phydev->interface == PHY_INTERFACE_MODE_RMII) {
		...
		err = reset_control_assert(priv->rst);
		...
		err = reset_control_deassert(priv->rst);
		if (err) {
			...
			return err;
		}
	}
    ...
}

It then always issues the MACCR soft reset through ftgmac100_reset_mac():

	/* NOTE: reset clears all registers */
	iowrite32(maccr, priv->base + FTGMAC100_OFFSET_MACCR);
	iowrite32(maccr | FTGMAC100_MACCR_SW_RST,

The address is only written back later, in
ftgmac100_init_all()->ftgmac100_init_hw()->ftgmac100_write_mac_addr().
Several failure points sit between the reset and init_hw.

The first is in ftgmac100_open():

	err = request_irq(netdev->irq, ftgmac100_interrupt, 0, netdev->name, netdev);
	if (err) {
		...
		goto err_irq;
	}

The second is in ftgmac100_init_all(priv, false):

	err = ftgmac100_alloc_rx_buffers(priv);
	if (err && !ignore_alloc_err)
		return err;

	/* Reinit and restart HW */
	ftgmac100_init_hw(priv);

The third is the reset_control_deassert() failure shown above.

In each of these cases ftgmac100_open() unwinds through err_alloc, err_irq
or err_hw without reprogramming MADR/LADR. Meanwhile netdev->dev_addr
still holds the real address.

Nothing on the close or remove path rewrites them either.
ftgmac100_stop_hw() only clears MACCR, and ftgmac100_remove() does not
touch them.

If a kexec or unbind/rebind with no DT MAC follows, ftgmac100_initial_mac()
would read zeros, fail is_valid_ether_addr() and fall back to
eth_hw_addr_random(). That is the same symptom this patch is fixing.

Would it make sense to restore the address after every reset that clears
it? For example, this could go at the end of
ftgmac100_reset_and_config_mac() or on the ftgmac100_open() error paths,
not only at the probe clock-enable site.

>  	/* Aspeed specifies a 100MHz clock is required for up to
>  	 * 1000Mbit link speeds. As NCSI is limited to 100Mbit, 25MHz
>  	 * is sufficient

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220083800.1-1-william%40wkennington.com

