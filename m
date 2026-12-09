Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B18606A31D
	for <linux-aspeed@archiver.kernel.org>; Wed,  9 Dec 2026 03:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Cg2sxPSP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkhKN3nwNz2yjV;
	Wed, 09 Dec 2026 14:34:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a01:4f9:3051:3f93::2"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796787272;
	cv=none; b=AqPC/dDUsu8fd9zSXaI/M/T2VzpDJPUAiWU2kXeidWid3Bh96NwZTzbKv2Y54oFnG5dH9C+Csq+MusC/pCFtQSE2YHZ6isfs1Ro6UIGi93kQ/gp4QIrysj0FC0qOT/ttxwQ7BoM0DYhXAMgYSRDJD5oGJ2HaT+2Vi+MRJrgQqQx1ltND937iFphedAVc86//ahuia8hTvdDrusM9epB9tVEe1CeEAqJ0AOjbvFsN7LvW+uy0s2zwbh1c5b2SY7W+CDOshCKxQ7I6wXQHZHUV8SR+G1dD2m7kCtY+6R+9T9FLApt+ZajoQcXbt3TWii2kVWVpPtSGWtZgCKUkeNbTIg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796787272; c=relaxed/relaxed;
	bh=Ho+QkjHaOYlnst3sSgzUuHCSm1tGsKB4jKG36xKQ6n8=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=OZP/HgZfIOjpUjZM2to9CWw/GfqyxgFmB1epMtGDzxKcCNadJUWJFOnavUaShH4wLatADT9C+Y7dR06tzB92hDH5WYdY9k6CDluc//TUz6FECGb24CubIHsyz+tXXxl1pZbfnsYJ/aq8Q8QzVpn8KicHJTHZO+MKsNnyVAmHP6O62NVXiAhQj99s7APTzcgGXvA/H1qVvevJryXU7GUrSmn9YBUYTk0S9yYCLthQt/Q79KyIgRtdiXUGQg4fuDkQadczheZ+galjPvFiQQOV4y42CbwRepDUJdluLehVCs7HWsnRxgM6CWqdavpwdAwpOlxWxuyomXgPQ8JjjYxclA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=alien8.de; dkim=pass (4096-bit key; unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Cg2sxPSP; dkim-atps=neutral; spf=pass (client-ip=2a01:4f9:3051:3f93::2; helo=mail.alien8.de; envelope-from=bp@alien8.de; receiver=lists.ozlabs.org) smtp.mailfrom=alien8.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (4096-bit key; unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Cg2sxPSP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=alien8.de (client-ip=2a01:4f9:3051:3f93::2; helo=mail.alien8.de; envelope-from=bp@alien8.de; receiver=lists.ozlabs.org)
Received: from mail.alien8.de (mail.alien8.de [IPv6:2a01:4f9:3051:3f93::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkhKM5pM7z2xyj
	for <linux-aspeed@lists.ozlabs.org>; Wed, 09 Dec 2026 14:34:31 +1100 (AEDT)
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 051BB40E015B;
	Wed,  9 Dec 2026 03:34:25 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id MGC3-hwP5Cpl; Wed,  9 Dec 2026 03:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796787262; bh=Ho+QkjHaOYlnst3sSgzUuHCSm1tGsKB4jKG36xKQ6n8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Cg2sxPSP7Vnx/+ryn5T6aFVd7Hj4es+P4FZh7u6GVq3+nIPVg/+VUeIsyjWvzgKIs
	 XtsFSoURSYELd5GWkIfMN90lDCNPkp5hyFFQOopMhEOnTEO9nxRW2dTDKsJxQZhWLk
	 64kCgZAGG3ETcMbk+qgCKvcAYJBMEgqFWPkdwjAXNm435jCDT2KjTWI2NebC8G6BaY
	 RzAeACBALGzLjunci8dk7ktJZyh4gNI5iYxrk0vVqXdEAKihOwmPcr+bONlL1G5JIR
	 TBqyKjgS0rMoX9/sa1sp7k5aGCYJsI9ECz0jd4M1Q7Qad970w/4lMN2M56Z1g+VD8/
	 m+HDLdiOGw8CSM8mdkeNvMUsGMchaZvA9TjkM+Uits+C8oPd9z6ww8zzjjRcWY0uoL
	 A7w7+24R23YgjmfkpHiMp0v3B/3Pdy1ex6Jep4XTKXDH0/fQMDsIDUL13w/n1VnbR+
	 iFfUUlNhMqlYfs1CujzAsRV1OebaNp8inJx8rI8xYSSrketYUHbYUwqqNzowAijGJJ
	 S8gyHfnbLoYRP3vMft29hH/hZ3XU0gJojVOVcMurfTtqLVAh+eyEEeTfWnfTLp5Cs/
	 JYczzljFbidsDv3whpjdXyWxMFg2i8dvUqBUmwnv8M29LwXcgWcgjknNVfeNaJxCyK
	 rZXQ+xDotZILbrUl71D/dko8=
Received: from stx.tnic (108-77-136-24.lightspeed.sntcca.sbcglobal.net [108.77.136.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 49D1740E020D;
	Wed,  9 Dec 2026 03:34:07 +0000 (UTC)
Date: Tue, 8 Dec 2026 19:34:04 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Tony Luck <tony.luck@intel.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-aspeed@lists.ozlabs.org" <linux-aspeed@lists.ozlabs.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>
Subject: Re: [PATCH v8 06/10] EDAC/aspeed: Allow reporting an error without
 an address
Message-ID: <20261209033404.GEaxjMLP_L8e9ufBKU@fat_crate.local>
References: <20261205-edac-v8-0-8a27981a6053@aspeedtech.com>
 <20261205-edac-v8-6-8a27981a6053@aspeedtech.com>
 <20261206200701.GCaxXAZcRS625bMHbj@fat_crate.local>
 <TYZPR06MB792039B2F6A3AED7493B6E90F2552@TYZPR06MB7920.apcprd06.prod.outlook.com>
 <20261209023722.GCaxi-4slqb3HUxb3A@fat_crate.local>
 <TYZPR06MB792098CC108E0DF097D3C761F2552@TYZPR06MB7920.apcprd06.prod.outlook.com>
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
In-Reply-To: <TYZPR06MB792098CC108E0DF097D3C761F2552@TYZPR06MB7920.apcprd06.prod.outlook.com>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:49:39AM +0000, Ryan Chen wrote:
> Another is that count_rec() only sees the corrected count. With one
> corrected and one uncorrected error pending, rec_cnt and un_rec_cnt
> are both 1, so neither check fires and both get the same address,
> which is wrong for one of them.

Yes, they are but with the nested conditionals you're basically adding them
up:

	if (un_rec_cnt) {

		...

		if (rec_cnt) 

			here un_rec_cnt + rec_cnt >= 2.

Basically what you're doing below.

> that rule works if both kinds are counted together. I'd do it in
> one place that both interrupt handlers call:
> 
> 	if (mc->single_addr_reg && rec_cnt + un_rec_cnt > 1)
> 		/* report both kinds without an address */
> 
> so count_rec() and count_un_rec() stay as they are, and the AST2700
> handler has no conditionals of its own.

You can have conditionals if necessary - this is not speculation-sensitive
code to not have them. :)

My point is, it should be written clean and easy to parse for everyone
involved and for ease of maintenance.

But you get the idea, we are on the same page now. :)

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

