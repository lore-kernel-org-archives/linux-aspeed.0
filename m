Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D248A606A682
	for <linux-aspeed@archiver.kernel.org>; Tue, 29 Dec 2026 23:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgCnVMBL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzVJk0MQkz2y2h;
	Wed, 30 Dec 2026 10:48:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798588101;
	cv=none; b=ijGib/NPccRvG47dUBbw76vIrUeLwsDVLtkA8sT6B10Tfu1sTOfa+ipawg9jB6abWUwc7XBShj+nWdpfYe5/PSgmMJShvCSmFjN9gHxgnAKkX7SFksblXN46O+AfJ3eefx/AxewJtVA3fFgM9U1KrfPASUeB5peKwEH7AoGUHahZFQxNv2xFIJp2cLE4ll9rZ8qJJ5BUNGuiAmuVjBFNhqK5glA1IbZtfX37y2i8yIG4/KadgUCmkNtvTsKsTo5FJawG26lyYO6UeSQFob6gX1uQvRRvpoDUyfKEPQx3IcLZE+0yLnPOzLd2r+D67PCoE0QtXZMtdlo/W5trE6qgRA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798588101; c=relaxed/relaxed;
	bh=Yr46vP9Rl0yWEjUoZlVTj4tT2rNFSW6IOFmvOrwMB1U=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=mClcsFkYfFD8G2yQ/jhKgvDy4xR3axZqdmPgYopWkRbK0M9OuI/38ulsk8wQP7lKyhQGBNg0+HptO58/nNwUrNyqtok5PjSyyB5rbKw2trSRSsn613nM07M2Uk2krFJ7WVfwCxswKWeo+cNnqLGrWqvp7xZ99x3cWX01qrKwHAh80vVjcDeZS5blOxbLrjkhhFE3Oz6//2H8GFNx/0CLc+z6YrRunQQPQGUjMvraFHLQMQNURASz/6Mp+kblDpm8Qc16iqrwrYdiquoZeCEO7LlOSzis4EFGEVOgSSyISIlAA5VYMbyUFMBH1lsL4ZGRmbFpel+1NCi/WmNjHhsLmQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgCnVMBL; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=kuba@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgCnVMBL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=kuba@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzVJj1KXMz2y2B
	for <linux-aspeed@lists.ozlabs.org>; Wed, 30 Dec 2026 10:48:21 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 598B56013A;
	Tue, 29 Dec 2026 23:48:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FAB61F000D9;
	Tue, 29 Dec 2026 23:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798588098;
	bh=Yr46vP9Rl0yWEjUoZlVTj4tT2rNFSW6IOFmvOrwMB1U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dgCnVMBLbeBoAAKR/ZRos/5AqUWSt4k/6rHvt2kBPC6P4dXDRcUAaPAkZQzxgEWxt
	 oEgwD+DkXzojpvfd6AOVgkUiS8xl0O6WTNfSqK0PeIdsch2PGtRQizLuDzyqslx4Pa
	 orG1oN2INDdai1E+RSntytMp2SOH+XosgTzc7FZSpIjEtXA6a4mdEP6V7qondtE6Wj
	 yBikpwPzFMxUpvnjY5Gu1Pt5uEayaS6MwOVp5FSyhUlb4KoHjYq7Fk94vkIWMeKndJ
	 iYTMKyfIfIC0hBdp1jfIJQkRiZXFta30Z4ga9VW51/rKKnYv1ZrMUc1ijyEQrgwiAI
	 vRtXcIUODcNtA==
Date: Tue, 29 Dec 2026 15:48:17 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, Joel Stanley <joel@jms.id.au>, Andrew Jeffery
 <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy
 Tsai <billy_tsai@aspeedtech.com>, Jacky Chou <jacky_chou@aspeedtech.com>,
 Benjamin Herrenschmidt <benh@kernel.crashing.org>,
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 00/11] net: ftgmac100: Fix TX SG, NC-SI pause,
 and Aspeed probe/reset bugs
Message-ID: <20261229154817.110fe989@kernel.org>
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026 08:37:51 +0000 William A. Kennington III wrote:
> To keep this series focused for the merge window, v3 splits out the
> larger reset/locking restructure into a separate net-next series and
> keeps only the 11 small, self-contained bug fixes for net.

Let me apply just the first 9, please respin the rest as needed.

