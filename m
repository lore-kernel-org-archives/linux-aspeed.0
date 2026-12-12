Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E639606A32C
	for <linux-aspeed@archiver.kernel.org>; Sat, 12 Dec 2026 04:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=KbHA6wrf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmYHd527Hz3bY7;
	Sat, 12 Dec 2026 15:24:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a01:4f9:3051:3f93::2"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797049469;
	cv=none; b=N7RUdHkY3E789ILaWKs9f3Kf6Mp/U1jGaLUikmYhoAGsStpBGDNXxLQ4EOj7vAamdmoq/fIpsb2fe8jtHcz8rTit1vfozStrj01XcWxQG396eACDUv6yFkF7XO4ixWrgAp/n7LUctGRLZS+5jYJGnvOrMwvCfc/1g9RR3dNMveMfRtkf/bXAw9RWqf5gOmMjChxElBGE1hJn3OrvxsT88IG3HxZYPnDSoYkqNu0rjoaTeVqwnT05inUKJrBZnMJpqrgTFwsmrjQlZY5SIZtzS2wg5wa8D6KPPWb3U8XRApZZf49BEQtdEkH/FUXfdV4ry3YFMIWI3n4kONl6YPoTyg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797049469; c=relaxed/relaxed;
	bh=so5L26jaUUtljAK6uFP/DF1DEa5mFJkMMs6gfjJw2ng=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=CJN+7PPLRjEK+eUFd2+6KcwKxT7bPvZtP5Bl+zZUYClFk6n0r5f5zIqTgbc6Ucx0kQb89pklBPtc3C9d6auoEQv0AMljD9ZG0rwAXBwowFJlHqUfeWMv7Luzf3171TFf2PkbXgXtYC4eVdWZqgCp2db4LYzfZaICyWzgk73FKi23Z9n68eaGn5vqBAQZAyoIxfmuOrt9lYaYRvtRxqwv6d+fMOJsmiImdljGxok0+Y/ffxdXYzRDld4xZGhZTj3fbhUaV2D4e+hpyqdVvfsjDWJssFsQPwDsddB2eWhj9BXuOI1JP8Bk0IpN6RXCvMJhfVgrWWZK9XxdwJq74HoRUw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=alien8.de; dkim=pass (4096-bit key; unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=KbHA6wrf; dkim-atps=neutral; spf=pass (client-ip=2a01:4f9:3051:3f93::2; helo=mail.alien8.de; envelope-from=bp@alien8.de; receiver=lists.ozlabs.org) smtp.mailfrom=alien8.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (4096-bit key; unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=KbHA6wrf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=alien8.de (client-ip=2a01:4f9:3051:3f93::2; helo=mail.alien8.de; envelope-from=bp@alien8.de; receiver=lists.ozlabs.org)
Received: from mail.alien8.de (mail.alien8.de [IPv6:2a01:4f9:3051:3f93::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmYHc5q8Bz3bTR
	for <linux-aspeed@lists.ozlabs.org>; Sat, 12 Dec 2026 15:24:28 +1100 (AEDT)
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 6194440E0225;
	Sat, 12 Dec 2026 04:24:16 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id I_CKRSeyeSzX; Sat, 12 Dec 2026 04:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797049452; bh=so5L26jaUUtljAK6uFP/DF1DEa5mFJkMMs6gfjJw2ng=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=KbHA6wrfZfi0mSaDEuo/PpjWwMveiEln3x+AXblqL7RCIvepoYNQsF73m9I+nqGF8
	 yfCLAhtIDF/qOgyHatdxQh/rG0xEpDj4W6Rx60vdIey5CiiLoVRRC4Oq2EUhkUgi3O
	 1V/xHE+nHdtEjW59K0Q1BgJn3kcoONeYkf8vmUKGktp3VPSeAQzFAfEjyPSi4FH9OT
	 qpDxTDMezLl2M06qaU/cHOf5eFNk/XdXF30ojVKLz/elCXE0JPJpi3yDLNXMphaRU2
	 TdGOABFeWiIjRoZhw7C0wTvfsri2uWJAn2RVdD6ZmsOwjhaAWL8iWk9gmCtcwZILYL
	 owd+tIbA2P6JwKFMIPImqDFgIDb5CzgDlDFTCYVGTqoDS/3qjWF4pRiZG9kUlcH46t
	 7Rj1Xp/n7AOyEiR8XlZNC21S4+nKWPoqUqcBBxPCPny50/pATo6XL32DfQ+Ch33ny6
	 mdICNi3fHLhRlMILGnY56W3WXwSWffLYG2zF2H8WXp3TUsES1kNQbDwd6sJSDd9YmK
	 dKxzaUDMJ1O3hVPwpVbXHHP0f3GdZpGq72+yk8NAt34I9YBr5Bj1F2cY5Vkiy1VyGC
	 T07L7eUhGrzdnmhb89FXwdBVg+Wvc+yUKMJopTdhERAtK8UDi+5GT/MHedh0KvzBX6
	 sZ8x+Hqvu+VUfXqlGb67Ilpg=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id DF88D40E00DC;
	Sat, 12 Dec 2026 04:23:57 +0000 (UTC)
Date: Fri, 11 Dec 2026 20:23:54 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Tony Luck <tony.luck@intel.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, linux-edac@vger.kernel.org
Subject: Re: [PATCH v9 09/10] EDAC/aspeed: Add AST2700 support
Message-ID: <20261212042354.GFaxzMWjErptOmzAZx@fat_crate.local>
References: <20261211-edac-v9-0-c8fa9101bb42@aspeedtech.com>
 <20261211-edac-v9-9-c8fa9101bb42@aspeedtech.com>
 <20261211065151.GGaxudh9xevJw45GNX@fat_crate.local>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211065151.GGaxudh9xevJw45GNX@fat_crate.local>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 10:51:51PM -0800, Borislav Petkov wrote:
> On Fri, Dec 11, 2026 at 11:06:21AM +0800, Ryan Chen wrote:
> > Add support for the memory controller in the Aspeed AST2700.
> > 
> > Unmask only the ECC interrupts and mask everything else, rather than
> > trust whatever mask was left set, since the driver doesn't handle the
> > other events on that line.
> > 
> > Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
> > ---
> > Changes in v9:
> > - Report errors through count_errors() and mark the AST2700 as having a
> >   single address register.
> > - Also clear the interrupt of every error whose counter is non-zero, so
> >   that an error counted after the status was read isn't reported twice,
> >   as reported by Sashiko.
> > - Retest and update the log below.
> > 
> > Tested on an AST2700 by injecting a correctable error with the memory
> > controller's error injection; the failure address is above 4 GiB:
> > 
> >   # mw 12c00000 1688a8a8; mw 12c00080 31
> >   EDAC MC0: 1 CE on mc#0csrow#0channel#0 (csrow:0 channel:0 page:0x406043 offset:0x510 grain:16 syndrome:0x0)
> > 
> > Each injected error raised one interrupt and was reported once, and
> > the interrupt status and error counters read back as zero afterwards.
> > ---
> >  drivers/edac/aspeed_edac.c | 76 ++++++++++++++++++++++++++++++++++++++++++++++
> >  1 file changed, 76 insertions(+)
> 
> Sashiko has a question here:
> 
> https://sashiko.dev/#/message/sashiko-outbox-262515%40kernel.org

In any case, all but this one enabling AST2700, queued.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

