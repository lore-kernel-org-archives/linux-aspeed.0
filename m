Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B459606A32F
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 00:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkrLtTQH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jszMY0lTkz2yf5;
	Mon, 21 Dec 2026 11:16:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797763711;
	cv=none; b=kcnQC7sq+VoWEWN+h95NbU0Sjh9B9afnEPwcmdOZ29NOL+lVhRBS9woku//e24/3uqXSrCsRPiwE6wHg20Q2lZmwkM+36sKZdZWMgYsGeztbt0OenlE+nSKGCi5CAfYAcBWB/r+Bu501f7Io9Hsyy1IDOTDsxDwXkym064vuSJZumI9HabugoWKrMMVb0Zq96QUuwXCoZFl/C0Gp1PZ5xCLRXxRKt8Atjg3ij/WkwNaJq6UtYmvLP72qbRHG9FdIHKlM67YIYUhF3OvW7438bqhxX14aM7QDq6KHNaE1PWWDeCDZYNKEsewE4VLAh8PUGPLbT/IuQsVLZlg7f4KXAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797763711; c=relaxed/relaxed;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=QiTRyQbh/AlTDOI0BcZFs1ygfZLEyRC6MsFFMBxazcjKKVnfD6q186CxByA+ucLtnA0qAlVsLdEbr17nqPj1soIlsV8/XUmrA6sURnA7MuzGaNHVaCyEe8GLoo2ppFtkoK+SRmK+ngiYBIlaBxej0F1N7Y2IB0ACyji3GhOg/nIWRb+8tFuAPwy6EToBYrAgkCaBxVuby/bVlXBUZctgpqXEgg+JuGBHkl5wCOyD6iHPWBa/TlP0YLnHTnng12m/1Ho/DsbCFfNgR23nHrw5DWpPJUZ00Hmt/PTrv8f4c3pTZyxtUFBt9AeTq1aAQZa5dFhgXfqz66799Nk75iFiXg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkrLtTQH; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=netdev-bot+sinfo@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkrLtTQH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=netdev-bot+sinfo@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsdR319WQz2ybK
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 21:48:31 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0E23F60AA6;
	Sun, 20 Dec 2026 10:48:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D61E31F000D9;
	Sun, 20 Dec 2026 10:48:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797763708;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lkrLtTQH06ohP/ZR56QalXtVcRImSQlJJnz9H/zNQSs027ovsAn9Rx1cRfvfVpnlw
	 xL1YBKDqdrYl77ozJC4rkBsbHtspPwUXMAQk2q7SkLPqIiETSN9108mjLMrhYE3PXV
	 WLQxjTyxAedtioGQ5sJ7/hPN8sV050fZ1gRjpf7iyHltEAvZhrhyFTTIMtGlF6ZL5V
	 fO6SHSiIY83jAszpeWVUVyp0sOHANFpiZLXSdUnpg2Gx+vdfm1Ox5iJakz7d6GVSen
	 TjNQ7qyxatcwiNN2vgv1ucjwXELlfFZoAldOHKowcKVGYnbQkw/dsL/D6pbfmAMhmo
	 9yJOAF4yRm1Kg==
From: netdev-bot+sinfo@kernel.org
To: "William A. Kennington III" <william@wkennington.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
 Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>,
 Jacky Chou <jacky_chou@aspeedtech.com>,
 Benjamin Herrenschmidt <benh@kernel.crashing.org>,
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: ftgmac100: Use phy_get_pause() to resolve
 negotiated pause
Date: Sun, 20 Dec 2026 10:48:27 +0000
Message-ID: <179776370736.382735.12145547470517535074@kernel.org>
In-Reply-To: <20261220104733.891104-1-william@wkennington.com>
References: <20261220104733.891104-1-william@wkennington.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

