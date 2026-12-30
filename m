Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F9B606A683
	for <linux-aspeed@archiver.kernel.org>; Wed, 30 Dec 2026 00:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Puf+4+IE
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzVZK1JC9z2yMK;
	Wed, 30 Dec 2026 11:00:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798588809;
	cv=none; b=jAvOyAzE0/70dPIHESXvaip/kvpkJ4UMbljwD+nR0hrX1AGzE/Em3U6RwFnxS7bDiqRojc4j3g2/2bZYpQNPqjuSOE9uF/6Zmo8HOWNzZ9iNGsS7cjisuXDjIy2V3mOUeJzBC2nafhrf2P22BDSqIW3SzWLP2GCOEiWvRBgnBI1RJy/XjXxkNfBt4O7ga+kKVKYox7naZ18+egYWHj8oC1SnEZJaq1D2ukPG0E7rRcqggIPq9MCatzdsJ8wJ1uVZcWq0rleVWTO/VcvEdrCHNvAqp1+EKFlDcpAOHUNnbaDVYFfgjwyDUt+uMRcf5KA+TB9sPJn2Xq7/yEmTII4bVA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798588809; c=relaxed/relaxed;
	bh=jbpmzgo3rB3704qDOSKtVG/Qyy1bYDKWzbvC9dl7/PY=;
	h=Content-Type:MIME-Version:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc; b=fgVBSWbdDAgza/XPNIV0USn/SAKGBzBw4OkIOxM/V6kJcvrSIhqI6hewzsZdNw/zL/YOP2CNOLC6HYSDj7jtYP3nJ1GZYQVsXChOTeZw3FD5Fk6opLmQ6x5+BoLybTYxEVT1Ihbp+/GvcJrOJ3Mr9MTDBQm+lejUIxeT7WA63dMquj0dbrpquGp96Wq70iG9CJK3RdDW0I+cb1D6jABdeu6wRUri9YslVe8ft2dDMXoGxQ/wDlEOoz0o4PchFwb0bqVFw/4+f9aeBujo3GGgh0lILZUMNtvFVuGLrA3oyOxKzMFCQg/o8xLcsb5oNDob7bPBezibjqG2mgZzfhl1XQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Puf+4+IE; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Puf+4+IE;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzVZJ2g3Jz2yFC
	for <linux-aspeed@lists.ozlabs.org>; Wed, 30 Dec 2026 11:00:08 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7A4E440E07;
	Wed, 30 Dec 2026 00:00:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52EB81F000DA;
	Wed, 30 Dec 2026 00:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798588806;
	bh=jbpmzgo3rB3704qDOSKtVG/Qyy1bYDKWzbvC9dl7/PY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Puf+4+IEaUYqaYELJA/LaqC1LfyBJekhZ8WtK0TiTzIWfQqNV9o0sLX6JukneL4q9
	 t0PK7LOWs0rZjoDDwdZ1kYC23q93Qj7PIlyCPrsmbXP7k3vOwukk0qvVxureT97lv+
	 XQ2PYsSNLGa6NSuq9+SXJ83kXwxOv2tgUwWqhyzvpGJtnCqtwBX/jzZacnZUSvqGic
	 8EDZCvxCRlZIXMpPVqauQGjCeBba7Idn/sKRlO6H9+71S1CzYoL7u/Nb07Q25c+WUQ
	 BfDFsipdCMCYLzlZNicMnGK8gwcZd6FGvFYBPGPrs0pKXGWY7WCZe64EQ8m9bpEzMN
	 y+2B3f1eXpIKQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3E5ED380820F;
	Wed, 30 Dec 2026 00:00:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: ftgmac100: Use phy_get_pause() to resolve
 negotiated
 pause
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179858880479.3119586.18398048236598304679.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 00:00:04 +0000
References: <20261220104733.891104-1-william@wkennington.com>
In-Reply-To: <20261220104733.891104-1-william@wkennington.com>
To: William A. Kennington III <william@wkennington.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 joel@jms.id.au, andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sun, 20 Dec 2026 10:47:33 +0000 you wrote:
> ftgmac100_adjust_link() derives rx_pause and tx_pause solely from
> phydev->pause and phydev->asym_pause, ignoring the local pause
> advertisement. That violates IEEE 802.3 Table 28B-3 in 10 of the 16
> local/partner combinations (for example, when both ends advertise
> Pause + Asym_Pause, tx_pause is cleared instead of enabling symmetric
> TX+RX pause; when local advertises neither and partner advertises
> Pause, both TX and RX pause are enabled).
> 
> [...]

Here is the summary with links:
  - [net] net: ftgmac100: Use phy_get_pause() to resolve negotiated pause
    https://git.kernel.org/netdev/net/c/9ccf17aca1b3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



