Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71EB606A31D
	for <linux-aspeed@archiver.kernel.org>; Wed,  9 Dec 2026 13:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=BEbPgV3u
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkx7l3vYxz2xwd;
	Thu, 10 Dec 2026 00:12:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::c2e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796821923;
	cv=none; b=RTraAiCeFKuLbfrrXIdDpFOpl9/zcSy542vzw7FZfGdw82bZVg3uXqhVOOLVXZ20aQDlQKTowYkoOo5b3mxfT/+nmx1uY0AYkUBKul25QfM5KLkz3GJoXtbmrFy5ClWYHyzGHg/xBJ/tbMH317dJpTlv3rolqpjzkypY7rxoZ+2JeWEEK/dpoWwRwYdYuS51gEwYdo3VjB/z/iF4fj8DRZ82nYd/gM2CWde898Jj68ykF9wVXAJRXPYzdMCneU7QwEfhmLcgCLhSKQEIJ/93ODCiui9yZQVhFSnkiK8psZijHAWLahhQcesVNH3ko2hAA6EszMdKyIrZcGQvktVDgg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796821923; c=relaxed/relaxed;
	bh=57Zu9zkZPiJHS3lV+TyFiWj51Op+0TmbcivYJa59mJY=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=De9EDvck7uE8NQFJNxeiAYEfvQj705u5pybNjnhlLCqJx1g9AI+Anw5wVX5LYw4pZIo/dVHFr+0iWa7l7V/nnEN1JWqIoIZGbFoC51IDLXy2/dcXuvmI1Y7ezdeWrGJu7UG4G9hAtLo7Kx9XB06WK18peacgdZL1qtvF77REfVR11p+n/sCKys5q7gla7rr9nE416tiJiK14We5/g7jH/ZZzkeVU6z1p2clb/hMRrFC7Tr5oN2Z5ddqjemNteTTLZs4RI83I7/YoeaKw9jGSPR8KzQLDZ+bWnpA3qRXamC8Lr3CJYQBJXa66TTyOZJQWBU9aviSf731aTwoUnMWXAQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=minyard.net; dkim=pass (2048-bit key; unprotected) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=BEbPgV3u; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::c2e; helo=mail-oo1-xc2e.google.com; envelope-from=corey@minyard.net; receiver=lists.ozlabs.org) smtp.mailfrom=minyard.net
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=minyard.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=BEbPgV3u;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=minyard.net (client-ip=2607:f8b0:4864:20::c2e; helo=mail-oo1-xc2e.google.com; envelope-from=corey@minyard.net; receiver=lists.ozlabs.org)
Received: from mail-oo1-xc2e.google.com (mail-oo1-xc2e.google.com [IPv6:2607:f8b0:4864:20::c2e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkx7k2ntZz2xnh
	for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 00:12:02 +1100 (AEDT)
Received: by mail-oo1-xc2e.google.com with SMTP id 006d021491bc7-71ac9e15640so809862eaf.3
        for <linux-aspeed@lists.ozlabs.org>; Wed, 09 Dec 2026 05:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=minyard.net; s=google; t=1796821920; x=1797426720; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=57Zu9zkZPiJHS3lV+TyFiWj51Op+0TmbcivYJa59mJY=;
        b=BEbPgV3u/TiUPcvcaPoJlvqRJb0LTLkhtY2fIoV9yzxUEk7q5Bwydixwp7gnZHbmby
         KOfakCJsnkwjInkmCu2zCDsJHDUrs0WJQg3FCtRkpxGl/VIBBalAaU5WyPaJprCmpWpd
         wz55nSy+wNRJ/FKmFhdMTyxvHn+pUmqzKT5EMFryECoFV0hJl1uYJdd/cOlAxL/5GJgW
         pDZCJ6RrT694xQM7VStDpeUuY3P7wBfwl+efhgxU37HdRtPCBncP7kU9ehiVYhA3rio2
         vvfWzNG/3yDTHstAHs9AqUb1QvnkE+IL9CJwLIeovyV0vPRv1xTZd732KTCGLOMWkand
         Wf5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821920; x=1797426720;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=57Zu9zkZPiJHS3lV+TyFiWj51Op+0TmbcivYJa59mJY=;
        b=k0vjNL8JtipKuw8mzGwEWSUlXofkcoEhsT4U5THmePLIX2QAUT/4vX7mWW02WbjCOv
         21AIKduN3EUK5x8qeVEXE4mJfH5pHGFcgZpLmsSO+4zEzb//BDMXLXcWwg9Lh/Q+1AUb
         Ip3GAYutYda3GnkyP8CXn0qXCdn/RRFbPeyj+fHlw6r5D609iGNWI2O0jBjeEoWWHeyv
         drq+5BG3j+JD+Aj83P9dN0FuRWdW8DEyZ5Kem2snbjPJOmMpywChOjihaqiWHsmtMajX
         Q9qCb6Jf7MpDWbmzK1PRsYSY0pU3opGEcC8zKwpeOFtXH58+qpv0lynDFUStzbznM7VF
         TLtg==
X-Forwarded-Encrypted: i=1; AL+hErGHagGzHPGrorCMMQQPkiq+ILerB9Vu/bUiC2iTTvMcFMPw32ivZa1FPslA/6aUMHGX/jFa0jVrcRSx9Ck=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+hv61mF3bkkRVa5SoIi3MOW6q+nVUs0in7k60retYGFd/nDoqr
	12r4EnEvRQ6QWpaw/Bny69MsGtqVoH9j3ISIUipe87nsUdQ9nOKikLSLNgedcppLVwc=
X-Gm-Gg: AZFdTZf8Y5HKTYkHY52Gd+WWAoDDwgFSgVqsis3fdstdY8nEkGxhdYV7wbuFzuD31dN
	ewWpLc9AoT48A/SIM1Fj+wgHKlRMc6SvOGbf3TE08IerlPIGkbYQRRNYGlBij5BMRY5luDRQgzD
	1Y9dv2bE6IGWHL4cyTcP9EV03WkXMeDPj2rJVAB9KqR81lajnhvRXHGH8FkC8VaGZMWMA3bayMs
	89EHNZU6UCmGzT0k8FeytiDbapiOhoVC5GG4ra2WgdoR3VXPsNE7KoepCKzz6uD71wPftZf9FR6
	mT8blF31NLn3uVyIswJlSIZM+KPZTK7YXW+5eMRWFxhKJNkS19ArRBecXjMHIRUxm7Hmp4lizxt
	xi+Xq2KHXdXvDMxUJEFQEFNxCUHGkVC7zahnjCzTvxVorAVF+42GRKOWQw4FUaNLnrnxo0Xiy/s
	CF89GVi84E/q1Kf2HncJCqa1AdIjhubF0RQLDvHQBB7PYnLbC413BssdEkDVJFa22R8qPhEwri7
	i3FAai21T3iG1HX5ZEQ0LqUawvXmIvZgKLiLz1NETly0blbsuzCbWo1QTLs8+phrDaFVYUFHZGJ
	zw9gSwEv7OeLpVw1jBAkN4O3GnotfpSZiZ6xwRZ8Rc/QCi5/0OpG8g29VVQOCD6t5YCioSO2kdT
	FXXf7iUViikm3WKB/JS8WVZAH2G5FjaW2YDDnUzf6dV9l7mJvEVt7/a5+Wxk36sej9pt4Rg==
X-Received: by 2002:a05:6820:619:b0:71a:fb0f:8148 with SMTP id 006d021491bc7-71c29b7f39amr1977502eaf.51.1796821919696;
        Wed, 09 Dec 2026 05:11:59 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:57d3:3838:9e09:fdde])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ace1038sm2509765eaf.14.2026.12.09.05.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:11:58 -0800 (PST)
Date: Wed, 9 Dec 2026 07:11:53 -0600
From: Corey Minyard <corey@minyard.net>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] ipmi: kcs_bmc: Fix probe, remove, and unbind handling
Message-ID: <axlTmV9bRZ2UBqN2@mail.minyard.net>
Reply-To: corey@minyard.net
References: <cover.1796754196.git.william@wkennington.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796754196.git.william@wkennington.com>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 06:23:59PM +0000, William A. Kennington III wrote:
> This series fixes probe, remove, and unbind handling in the BMC-side KCS
> drivers. The problems were found while making it possible to unbind the
> NPCM KCS device at runtime and have the hardware stay quiet afterwards.
> 
> Patches 1 and 2 fix the kcs_bmc core. Both device drivers request their
> shared IRQ before kcs_bmc_add_device() initializes kcs_bmc->lock, and a
> failed client add_device() leaves the device on kcs_bmc_devices with
> earlier clients still registered against memory that devres then frees.
> 
> Patch 3 fixes the Aspeed probe ordering and adds the missing unwind when
> kcs_bmc_add_device() fails, including the OBE polling timer.
> 
> Patch 4 makes the NPCM driver quiesce the whole channel (KCSnCTL, KCSnIE,
> KCSnIC, KCSnST, and a pending KCSnDI byte) before requesting the IRQ and
> on teardown, and frees the shared IRQ in remove() instead of leaving it
> to devres.
> 
> Patch 5 fixes a use-after-free in kcs_bmc_cdev_ipmi. remove_device()
> frees the client state right after misc_deregister(), which does not
> wait for open file descriptors, so a process holding /dev/ipmi-kcsN open
> across an unbind keeps operating on freed memory. The state is now
> refcounted, and file operations return -ENODEV once the device is gone.

These all look ok to me.  I'm not sure about patch 5.  But I want the
users of this code to comment before I go forward with it.

-corey

> 
> Testing: the series builds with W=1 on arm64 with both device drivers
> and both client drivers enabled, and was booted on an arm32 NPCM730G BMC
> (v7.4-rc6, base 36727e33dc6a) where KCS channel 1 shares its IRQ with
> npcm7xx-lpc-bpc. On that board we verified:
> - Normal host-to-BMC IPMI traffic over /dev/ipmi-kcs1 before and after
>   unbind/rebind.
> - Sysfs unbind of npcm-kcs-bmc clears KCS1CTL IBF/OBE IRQ enables and
>   KCS1IE (to 0x00), preserves SMIPOL with inactive output levels in
>   KCS1IC, sets KCS1ST to ERROR_STATE with SMS_ATN cleared (tested with
>   SMS_ATN set before unbind), detaches the shared IRQ handler cleanly
>   while npcm7xx-lpc-bpc remains registered, and causes zero BMC IRQ
>   activity when the host attempts KCS transfers while unbound.
> - kcs_bmc_cdev_ipmi (patch 5): -EBUSY on second open, -EINTR on a
>   signal-interrupted blocking read(), ioctls and close/reopen, unbind
>   while /dev/ipmi-kcs1 is held open (blocked read() wakes with -ENODEV,
>   blocked poll() wakes with POLLHUP|POLLERR, post-unbind read/write/ioctl
>   return -ENODEV, close() frees cleanly, rebind restores /dev/ipmi-kcs1),
>   and 20 concurrent close()/unbind + rebind race cycles (run both under
>   live host KCS traffic and while quiescent) with zero kernel warnings.
> 
> An earlier 5.15 prototype of patch 4 was also tested on an NPCM845
> board. Patch 3 (kcs_bmc_aspeed) is build-tested only, so testing on
> Aspeed hardware would be appreciated.
> 
> Not addressed here: nuvoton-common-npcm7xx.dtsi maps lpc_kcs with a
> 0x40 byte region, which puts KCS3IE at offset 0x40 one byte past the
> syscon regmap range. That predates this series and needs a separate
> devicetree fix.
> 
> William A. Kennington III (5):
>   ipmi: kcs_bmc: Initialize device state before requesting shared IRQ
>   ipmi: kcs_bmc: Roll back registration on kcs_bmc_add_device() failure
>   ipmi: kcs_bmc_aspeed: Mask IRQs before request and unwind probe
>     failure
>   ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on probe and remove
>   ipmi: kcs_bmc_cdev_ipmi: Refcount state across open files on remove
> 
>  drivers/char/ipmi/kcs_bmc.c           |  14 ++-
>  drivers/char/ipmi/kcs_bmc_aspeed.c    |  43 ++++---
>  drivers/char/ipmi/kcs_bmc_cdev_ipmi.c | 157 +++++++++++++++++++++-----
>  drivers/char/ipmi/kcs_bmc_device.h    |   1 +
>  drivers/char/ipmi/kcs_bmc_npcm7xx.c   |  73 ++++++++++--
>  5 files changed, 234 insertions(+), 54 deletions(-)
> 
> 
> base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 

