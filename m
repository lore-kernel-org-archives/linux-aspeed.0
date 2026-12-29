Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05EE606A335
	for <linux-aspeed@archiver.kernel.org>; Tue, 29 Dec 2026 23:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3SCBaO9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzVLr3cRfz2y2h;
	Wed, 30 Dec 2026 10:50:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798588212;
	cv=none; b=BFu9u8CQBe2G7dp1YR38g3SNidIL9okGCREzrcL1npXGtJbwe3hK+GJU52C5jv6hfRfQHcoXYKolmYcRxoAhDCIbLfX/jJXhMAAdDgZfAYdLcCegz1Nni1d5cspqWd2EohkJCdZBmzTtpeM5kLtGqJPjPO88OsVQJdYvD+OPhZdsQD5fa4OlF8HqL+Flfbvx6EqNfG6U+6+FE92WblXnKEbiRSys0oXd0Nac/h1fy++ZSPmzp+fT1W4vu4KijBq8r+ZBcrAf93j0RwHqf3dgG/8tS2yV1k5dwvtKXMvE/F4WuEFbrclb1+dZECMzhLfCa1shCLHVfIwPun2CX/LZLw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798588212; c=relaxed/relaxed;
	bh=Y6ebdf8t2kU0C6qvxA/W4zM/PX4vPoul0juV1ozI220=;
	h=Content-Type:MIME-Version:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc; b=n22WS7ryiQV4mmrwlld2UAcTPv8GnBfZRNagYDQIrhLlhHCWYdZOuM+lRpupD6eJuiIYz9MBv5B3VXZ02y/HCv/SpwGEvJHnlf6gTs9nFGeAFjDkmP9HVWXY/YAFBaurvPv6g7aTRK5724gsG6+6iSm0TE4udQIi3BKfo+U31NBU0ELmjim/BRGvkhemYi4N0QWRDKT4fN1gPpLdwXg5ScuPkZaETHFLv0cEENeSK+lI5l2YASZ1atk2Q1O/FAKMWGpj90AOyxCuQWLw0ZRhmZDDzC2VaAYxxoHTxQl+KDDayNcgevPP5NxeIRYQw3ZhwZEaRNVHP+Aor5pSSi2R+A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3SCBaO9; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3SCBaO9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzVLq5tkZz2y2B
	for <linux-aspeed@lists.ozlabs.org>; Wed, 30 Dec 2026 10:50:11 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6764C40669;
	Tue, 29 Dec 2026 23:50:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46D501F000DA;
	Tue, 29 Dec 2026 23:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798588209;
	bh=Y6ebdf8t2kU0C6qvxA/W4zM/PX4vPoul0juV1ozI220=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=a3SCBaO9Ytn3mO48mfp83eWkYrC9ABjfCZEWBd275ssbtT+p2Qtatlv1WqIzPyqL0
	 KS00gqsx2/DXBD2/MHLOeJCdRi1mMzZ4XKMGGwYzMg+JjI0K8t4OxNaiy8h663S2/a
	 0kIFKmtAsXPi70YncFWsUccR7zCLyX/EeEpAfnMblNFA2uDYZS7fC1SpmSw/uv8hHm
	 qTQkkhSJmLRIr5HPMA5ALYIGgr9yNrYaMZoJdYwjbPAv6+HDX8opLuGIbYmNv98+tt
	 tgzWBtpNhXcYcsmAOv4S1MYyaL3Wv3xhlKoxV08vJvtCuDQGRI8mpDuhnkblJBo5w2
	 //9btpSsIpUzA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D877380820F;
	Tue, 29 Dec 2026 23:50:09 +0000 (UTC)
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
Subject: Re: [PATCH net v3 00/11] net: ftgmac100: Fix TX SG, NC-SI pause,
 and Aspeed probe/reset bugs
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179858820804.3116484.9959457226485651308.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 23:50:08 +0000
References: <20261220083800.1-1-william@wkennington.com>
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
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

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sun, 20 Dec 2026 08:37:51 +0000 you wrote:
> To keep this series focused for the merge window, v3 splits out the
> larger reset/locking restructure into a separate net-next series and
> keeps only the 11 small, self-contained bug fixes for net.
> 
> We have been running similar fixes in production across large fleets of
> Aspeed AST2600 and AST2700 systems as these issues surfaced under real
> workloads, verified against the Faraday FTGMAC100 and Aspeed
> AST2400/AST2500/AST2600/AST2700 datasheets.
> 
> [...]

Here is the summary with links:
  - [net,v3,01/11] net: ftgmac100: Program AST2600 TM register in ftgmac100_init_hw()
    https://git.kernel.org/netdev/net/c/98e5a86f1415
  - [net,v3,02/11] net: ftgmac100: Honor gfp argument in ftgmac100_alloc_rx_buf()
    https://git.kernel.org/netdev/net/c/5c653852d2b5
  - [net,v3,03/11] net: ftgmac100: Free TX buffers in ring order and reset pointers on ring init
    https://git.kernel.org/netdev/net/c/5054f1ee4272
  - [net,v3,04/11] net: ftgmac100: Reload nr_frags after TX checksum preparation
    https://git.kernel.org/netdev/net/c/42030623f4c6
  - [net,v3,05/11] net: ftgmac100: Validate IP header before reading protocol in TX csum
    https://git.kernel.org/netdev/net/c/cafe65093321
  - [net,v3,06/11] net: ftgmac100: Count TX stats once per multi-fragment packet
    https://git.kernel.org/netdev/net/c/540530088b9b
  - [net,v3,07/11] net: ftgmac100: Reject TX ring sizes too small for TX_THRESHOLD
    https://git.kernel.org/netdev/net/c/26d06f8db372
  - [net,v3,08/11] net: ftgmac100: Remove obsolete ndo_poll_controller
    https://git.kernel.org/netdev/net/c/5c1e37d05fba
  - [net,v3,09/11] net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
    https://git.kernel.org/netdev/net/c/c69ce234438b
  - [net,v3,10/11] net: ftgmac100: Guard optional reset control and phydev dereference
    (no matching commit)
  - [net,v3,11/11] net: ftgmac100: Restore MAC address after probe clock enable
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



