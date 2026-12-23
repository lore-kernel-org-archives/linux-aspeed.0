Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB3F606A31A
	for <linux-aspeed@archiver.kernel.org>; Sat, 26 Dec 2026 04:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXhnF29E
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx8Mx3R27z30Vm;
	Sat, 26 Dec 2026 15:13:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797986969;
	cv=none; b=VjO/oTfqqAPPqF3/pqhK/xLVQhSb85nP44kc3HyHioPF8IBgJYKO1fgGCwE1sUPDdDTSFlxV2JMB/+cET7//KOeSe0YKu4JVLK4JVgygPIDDr5DazW2+KfuWcLn1lDkLqm8eG3uvk0KDJOkOPP4oD4A1qMZPLyGyhUsgGNXP6AndkaVXxslXdhncd9MMn1oiwaxFsbHreO4VdLWtstIqFMNRWi0NtA9LAbb4DZeBPYrc0FqdhyU0dF05XvE1UBULhf2DMedIug0pYNOhqtc5oxU7LlXZiHhNozs2wbD9c0ITdmEXiIA5y1Ncbrep9BZSPGYwBbYtgZY3YqZtHk1xlA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797986969; c=relaxed/relaxed;
	bh=ZwOXBGS+vBDWa8zFmzXSqQU/ShinfLZ2ldfSDQKlVkc=;
	h=Subject:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=JSsi8L1OFAQdbJ5BcQLibNQOEc8GDZDS7AquX5qHwOhDpSMZIp/PeR1zN9vT8MtCvVl09IQemzDZUCRX3IXzipBSuO8W47aBvSk5x0IQpLsSPaKiLE/tA+EyCXOZ0CAX9IZWBMcj9x4NTpGXBgb4/lnS2F9LZ5iKgIkFd26klAgqebjLC5SinH2fD4JJOqGjndkkD0+xHkVz6dFpDHbTYrd8ub7q2qllh6K52vT8oKFg7omFBlX9OkEo4iDHM5vBGydoMeuz2phTqAV7hxiJfSzxAEjkw9cu5rGXUCFbKu56LvwTBn2WMVK0Ch2ksu/3qk7TBQDXXCXN1FT+6REqmg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXhnF29E; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXhnF29E;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvD0S5zMgz3bb6
	for <linux-aspeed@lists.ozlabs.org>; Wed, 23 Dec 2026 11:49:28 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9FE9F60D6E;
	Wed, 23 Dec 2026 00:49:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DB6F1F000D9;
	Wed, 23 Dec 2026 00:49:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986965;
	bh=ZwOXBGS+vBDWa8zFmzXSqQU/ShinfLZ2ldfSDQKlVkc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JXhnF29ESAIlwVIMIHvDILcFDdCGlTcwJ4qOIhCSmRLk3jrOwdRZnDgELVxb5V9gh
	 60+MvpTpcvqePcYn6j297X+nzJgExyrrdHeSoKg6eckC14EfjEbwXSh6lFBQJREdJQ
	 D7W/gNWDB2bVSoLqOGeTYdb3TsD+J82IkczaweWiqWeU6yk7Wn6cXJNWnsKu8k/6ld
	 NAEJL/qgysSE/GZSn0zAdtGVSFm6pr/7q254/B246EP/qbz6OT2s56XfYUZDUTekU6
	 NYRsmUWiOTlU7FMzYvyaKSG/vhQOZvRSrEshLr82qQPK0ZQt6EzGUEqM4Dkyh84p3F
	 p3Y8+URembveQ==
Subject: Re: [PATCH net] net: ftgmac100: Use phy_get_pause() to resolve
 negotiated pause
From: netdev-bot+sashiko@kernel.org
To: william@wkennington.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 joel@jms.id.au, andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 00:49:24 +0000
Message-ID: <179798696414.179043.4309114362920804744@kernel.org>
In-Reply-To: <20261220104733.891104-1-william@wkennington.com>
References: <20261220104733.891104-1-william@wkennington.com>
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

Critical: 0 · High: 0 · Medium: 1 (1) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message gives a reason for the new `&& new_speed`
  guard in ftgmac100_adjust_link() that does not hold for this tree.

Pre-existing issues:
- [Medium] ftgmac100 uses priv->rx_pause/tx_pause both for the user's
  ethtool pause configuration and for the negotiated MAC state.
- [Low] ftgmac100_set_pauseparam() runs under RTNL only.

--

net: ftgmac100: Use phy_get_pause() to resolve negotiated pause

This patch changes ftgmac100_adjust_link() to resolve rx/tx pause with
phy_get_pause(). The local advertisement is now taken into account
alongside the link partner's, per IEEE 802.3. It also updates the
negotiated pause state only when the link is up, to avoid a spurious MAC
reset on NC-SI reopen.

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index 6d2fe5c2f3903..85e7ca356022e 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c
> @@ -1447,10 +1447,8 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
>  		new_speed = phydev->speed;
>  
>  	/* Grab pause settings from PHY if configured to do so */
> -	if (priv->aneg_pause) {
> -		rx_pause = tx_pause = phydev->pause;
> -		if (phydev->asym_pause)
> -			tx_pause = !rx_pause;
> +	if (priv->aneg_pause && new_speed) {

[Severity: Medium]
The commit message says:

    Only update negotiated pause when the link is up (new_speed != 0) so
    link-down/phy_stop() does not clear priv->rx_pause/tx_pause to false
    and trigger a spurious MAC reset on NC-SI reopen.

Can that reset happen with the current code?

The NC-SI fixed PHY is registered from ncsi_phy_status:

static struct fixed_phy_status ncsi_phy_status = {
	...
	.pause = 0,
	.asym_pause = 0
};

The partner never advertises Pause or Asym_Pause. So in NC-SI mode the
resolved pause is false both before this patch (phydev->pause) and after
it (phy_get_pause()). Once the first link-up has stored false, a later
link-down has nothing to clear.

Without the guard, phy_get_pause() on link-down would also return false.
The PHY_HALTED handling in _phy_state_machine() sets duplex to
DUPLEX_UNKNOWN and zeroes lp_advertising, which matches the old
behaviour.

In NC-SI mode, the one sequence where the guard changes anything seems
to cause the reset it is meant to prevent:

1. The NC-SI interface is up.

2. The user runs "ethtool -A ethX autoneg on rx on tx on".
   ftgmac100_set_pauseparam() sets priv->rx_pause/tx_pause = true. It
   skips ftgmac100_config_pause() because phydev && priv->aneg_pause is
   true. The fixed link does not bounce, so adjust_link is not called
   again.

3. On ifdown, the guarded else branch copies priv (true) and keeps it.

4. On ifup, ftgmac100_open() sets cur_speed = SPEED_100 and the MAC is
   programmed with pause enabled from priv. Link-up then resolves to
   false, the comparison fails, and ftgmac100_reset() runs.

Before this patch, and with this patch minus the guard, link-down stored
false, so reopen did not reset.

For real PHYs, ftgmac100_open() and link-down both set cur_speed to 0,
so every link-up already fails the speed comparison and resets. The
visible change there is different: while the link is down,
ftgmac100_get_pauseparam() now reports the last negotiated tx/rx pause
instead of off.

Should the guard be dropped, or should the rationale in the commit
message be corrected?

> +		phy_get_pause(phydev, &tx_pause, &rx_pause);

[Severity: Medium]
This is a pre-existing issue, but it now affects the local resolution
because that depends on phydev->advertising. priv->rx_pause and
priv->tx_pause hold both the ethtool pause configuration and the
negotiated MAC state.

ftgmac100_adjust_link() stores the phy_get_pause() result there:

	priv->rx_pause = rx_pause;
	priv->tx_pause = tx_pause;

ftgmac100_get_pauseparam() reports those values as the configuration.
ethnl_set_pause() calls get_pauseparam(), updates only the attributes
the user passed, then calls set_pauseparam(). ftgmac100_set_pauseparam()
passes the values to phy_set_asym_pause(), which rewrites
phydev->advertising.

Can a partial ethtool -A turn a negotiated "no pause" into the local
advertisement?

For example, after linking to a partner without pause, false/false is
stored. "ethtool -A eth0 autoneg off" then clears Pause and Asym_Pause
from advertising, and they stay cleared after "autoneg on". With this
patch, a later pause-capable partner then resolves to no pause.

The same feedback loop cleared the advertisement before this patch too,
and the commit message does not claim to address it.

>  	} else {
>  		rx_pause = priv->rx_pause;
>  		tx_pause = priv->tx_pause;

[Severity: Low]
This isn't a bug introduced by this patch, but is anything serializing
ftgmac100_set_pauseparam() and ftgmac100_adjust_link() for these fields?

ftgmac100_set_pauseparam() runs under RTNL only. It writes
priv->aneg_pause, tx_pause and rx_pause, then calls
phy_set_asym_pause(), which modifies phydev->advertising without
phydev->lock.

ftgmac100_adjust_link() runs from the PHY state machine under
phydev->lock and without RTNL. It reads priv->aneg_pause, now also reads
phydev->advertising through phy_get_pause(), and writes
priv->rx_pause/tx_pause.

Could adjust_link resolve against a half-updated advertisement, or
overwrite priv between the user's write and the renegotiation? That
could briefly reset the MAC with pause settings that match neither the
user's request nor the final negotiated result.

The old code had the same race on the priv fields and phydev->pause.
This patch adds phydev->advertising as one more unsynchronized read.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220104733.891104-1-william%40wkennington.com

