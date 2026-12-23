Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC58606A31A
	for <linux-aspeed@archiver.kernel.org>; Sat, 26 Dec 2026 04:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2eDMcHB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx8MF4GfJz30Vm;
	Sat, 26 Dec 2026 15:12:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798012101;
	cv=none; b=F99vNKFc20ZawYhRSa9MkFzjZpgFEqVCepv7oJ+Q0NNGw/mXtsk6j8zIhB0XhF93q2Hf7qhCkF3+5q0tGsvNCqIK1AJEFnu5Evg4YC+GaiPl0492XYD/dY6Fryyn74KZYh0DfCVtmYEniRKeG8f3gXccM0Z63aRxLk9SMGVEcdp94jp7vl93bGVJPQ2jIVSFzMDrN0Wd0DO8nOkdKSr/aChTmsqtwvZom1cPFQEFGZBIR4gm1089sI2xZwYBFc8ea2jokNdysiWbQnEJoMw6RKFfpU7g4is/xzVDTB6t8LKhdUeuYyssl2n/s1zfr83kXAVH4x3fNuWOJW95eNtJfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798012101; c=relaxed/relaxed;
	bh=13VgoCZs0JWHRiagF3GRke3oZB5sjRW1SlHTOUstuX8=;
	h=Subject:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=kbadXJ4O6vGB/qEozf+lW9Q/naRuaincRzEFPugCPDiojJBnfV5kqVDkIOyTtT3I/KH2TGoh8jXT0721nthlJjjqNTXkCx7OnavhccvMzi+alZtzLBsLJvD00ZYvsbVNqTjmS2rGKuYmnu8+dOdbxx+H2Kddx/KsLAeVB5uYmvPkTT/oglZRgTGM33bBGNsbb9tuYHPbqcCe7Qbt638RNWbmXykBJxC//nsC/PNrkVBQX/OUToE/CXLUSUYh/yCljnTDoEFcL6IbTAejKnOVOOhlz5yFgb/DdB9m8BEyZBNPnpqCtGdn+/3Ukoh768UIoNvlA6F9OWHhf1iHB5f8sg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2eDMcHB; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2eDMcHB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvPHm6Xflz2y2b
	for <linux-aspeed@lists.ozlabs.org>; Wed, 23 Dec 2026 18:48:20 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 055BE61949;
	Wed, 23 Dec 2026 07:48:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F24E11F008B4;
	Wed, 23 Dec 2026 07:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798012098;
	bh=13VgoCZs0JWHRiagF3GRke3oZB5sjRW1SlHTOUstuX8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=R2eDMcHBwBboVPnsUqUDLaoRZmzPYjIxOLKFZ8/Js/l/P7guIYQuwU1yU0tN9YuN/
	 G9yVM9J/ZWxQe/0M6d2w8jxyHzC6L0qw/aHcpFp+O9yUxLYcW0fvw9IqEGAqbrdAxb
	 uiqsBKhFPSav1/dAPytm/lD/tXQs5GGABi1wiPfgEBlN776gb1iev3LEw8M7iLySUL
	 Bb94uf/fLB9GBlEykQnq36BCs3MDKT6E9Ie22cjEwgCrUZKrNrAmZ2RHl4/aj6iPDz
	 qMrBLeXwksxTY1bdHgU6y4twYeWd+YZ+W5wXWVbcSslTJGhsS+CZdkZ1l+iHapGfxu
	 PKc4TXjb2tmCg==
Subject: Re: [PATCH net v2 11/13] net: ftgmac100: Preserve pause frames on
 NC-SI fixed PHY
From: netdev-bot+sashiko@kernel.org
To: william@wkennington.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, joel@jms.id.au,
 andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:48:17 +0000
Message-ID: <179801209756.179043.5349488878099380353@kernel.org>
In-Reply-To: <20261219070147.2228631-12-william@wkennington.com>
References: <20261219070147.2228631-12-william@wkennington.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message gets the cause and the fix wrong, and the
  extra call it adds narrows the PHY's pause capabilities without saying…
- [Medium] The fix works only for the default pause settings.
- [Low] The NC-SI fixed PHY is now declared symmetric-pause-only, but
  ftgmac100_set_pauseparam() was not changed to match.

--

net: ftgmac100: Preserve pause frames on NC-SI fixed PHY

This patch sets .pause = 1 in the NC-SI fixed PHY status and calls
phy_support_sym_pause() on the NC-SI fixed PHY. The goal is for the
resolved pause state to match the driver defaults, so that NC-SI startup
no longer triggers a spurious MAC/SCU reset.

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index a11839fde1b7e..6e2ba3dc637ce 100644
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

[Severity: Medium]

When priv->aneg_pause is set, ftgmac100_adjust_link() takes the result
only from the fake link partner:

	if (priv->aneg_pause) {
		rx_pause = tx_pause = phydev->pause;
		if (phydev->asym_pause)
			tx_pause = !rx_pause;

phy_resolve_aneg_pause() fills phydev->pause and phydev->asym_pause only
from lp_advertising, and swphy builds that from ncsi_phy_status. On
NC-SI the resolved result is therefore always rx=tx=1, whatever was
configured.

Does this move the mismatch to the non-default configuration instead of
removing it? Consider a user turning flow control off with autoneg left
on:

ethtool -A ethX rx off tx off
ftgmac100_set_pauseparam()
    priv->rx_pause = priv->tx_pause = 0
    phy_set_asym_pause()
    ftgmac100_config_pause() is skipped (phydev && priv->aneg_pause)

The fixed PHY stays in PHY_RUNNING with the link up, so adjust_link is
not called again. FCR keeps flow control enabled while get_pauseparam
reports it as off.

On the next ifdown/ifup:

ftgmac100_open()
    ftgmac100_init_all()
        ftgmac100_config_pause()    FCR programmed with pause off
    phy_start()
        ftgmac100_adjust_link()
            rx_pause = tx_pause = 1 (mismatch with priv)
            priv->rx_pause = priv->tx_pause = 1
            __ftgmac100_reset()

Isn't this the same spurious full MAC/SCU reset at NC-SI startup that
the patch is meant to remove? The user's pause setting is also silently
overwritten. Before this patch, the resolved value (0) matched in this
case and no reset happened.

The commit message only mentions autoneg off for asymmetric pause. With
this change, can pause be turned off on NC-SI at all unless autoneg off
is also passed?

[ ... ]

> @@ -1947,6 +1947,8 @@ static int ftgmac100_probe_ncsi(struct net_device *netdev,
>  		goto err_register_phy;
>  	}
>  
> +	phy_support_sym_pause(phydev);
> +

[Severity: Medium]

Is the commit message accurate about what this call does? It says the
fixed PHY was attached:

  "with .pause = 0 and .asym_pause = 0 without calling
  phy_support_sym_pause()"

and that adding the call makes:

  "fixed-link fake autoneg resolves symmetric pause matching the driver
  defaults"

Looking at genphy_read_status()->phy_resolve_aneg_linkmode()->
phy_resolve_aneg_pause(), phydev->pause and phydev->asym_pause come only
from the link partner:

	phydev->pause = linkmode_test_bit(ETHTOOL_LINK_MODE_Pause_BIT, phydev->lp_advertising);
	phydev->asym_pause = linkmode_test_bit(ETHTOOL_LINK_MODE_Asym_Pause_BIT, phydev->lp_advertising);

phydev->supported and phydev->advertising are not read there. That
suggests the .pause = 1 change alone is the fix.

phy_probe() also sets both Pause and Asym_Pause in supported when the
driver sets neither. So the missing call was not what prevented pause.

The only effect of phy_support_sym_pause() here appears to be clearing
Asym_Pause from supported and advertising. ethtool then reports
"Symmetric" instead of "Symmetric Receive-only".

That also disagrees with the other two attach paths in this driver.
ftgmac100_mii_probe() and the fixed-link/phy-handle path in
ftgmac100_probe_dt() both call:

	phy_support_asym_pause(phydev);

Should this call be dropped or changed to phy_support_asym_pause()? And
should the commit message describe .pause = 1 as the actual fix?

[Severity: Low]

With Asym_Pause now cleared from phydev->supported, does
ftgmac100_set_pauseparam() need to reject rx != tx? It does not call
phy_validate_pause(), and it passes any combination through:

	if (phydev)
		phy_set_asym_pause(phydev, pause->rx_pause, pause->tx_pause);

phy_set_asym_pause()->linkmode_set_pause() sets Asym_Pause in
phydev->advertising whenever rx ^ tx, without checking supported.

The commit message suggests "ethtool -A <dev> autoneg off rx <on|off>
tx <on|off>". With rx on tx off, the NC-SI PHY ends up advertising a
mode outside its own supported mask. ethtool then shows advertised
asymmetric pause while supported lists only "Symmetric".

>  	return 0;
>  err_register_phy:
>  	fixed_phy_unregister(phydev);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219070147.2228631-1-william%40wkennington.com

