Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5CD606A31D
	for <linux-aspeed@archiver.kernel.org>; Tue, 15 Dec 2026 02:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=iciaHchY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpLwF1vhXz30Ng;
	Tue, 15 Dec 2026 13:43:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a01:4f9:3051:3f93::2"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797302637;
	cv=none; b=i3THbo4kU/VPI1xLaxEHHL6YRnZvYfHrXzlRytR5iq5KgBR10GN4J36R3zEe9EcNlbCS1Ed57QcI69BuJNJ45ZKCA6VEAah/RTKQuf5vFe1oRzVD1q3JSzFe8TmSkEguz9KkYje1Px7Vv71lC9YZV5yUlXMXQizzSxpVuppt5YQLH/+d2lSZDmmL+B2Og8+h1hyNzndl2jNhZdvOlfegNr96lJqFqqwKrDby0zSkYVf0rh/IN18DNmJGmYCEhAXGPA7VpTwMMmVlwapFHzVa+AAYBiRw/QRLO/LauPMcyzChLp6R4lVg8vLvnWx1MaTkJawsMPe/SE0+jwD7qGvafg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797302637; c=relaxed/relaxed;
	bh=mihx+3RreTsn2xZLfRE4FAXA1dBf+vNwIfgFKes4FBQ=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=BzTr0ue9vXxPymGyXhQng/AACXKlVLUXzBnhb3hseUxA8rmTpvza/0rPeisoYkE+DiMc6l0aCeF9rVVUNA7G2aakuhlDE6IWK8mM/3GaZ6CvpN2LhNjac4W7JVmoz3LJEPS4hl7Zj1Irq2y8uPDdkciPofq3oxCK+KrHER6W3ZCGfkQPykJ8MHS8bFT2SU3vkh2Yw11M/XssHBeAN6BtwzUdAtJ/7I1NxoBsqPaTEM8JPRnuX2rx+Ywxqd1Knz0Y10KB9crRQcvRFD+MFpT/oMiJSWW8xZ8hddCz4Z+NQUy8njBsNXZVBDaUschxIfPAJ79F0vQHEdbCWbdWVDCD+A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=alien8.de; dkim=pass (4096-bit key; unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=iciaHchY; dkim-atps=neutral; spf=pass (client-ip=2a01:4f9:3051:3f93::2; helo=mail.alien8.de; envelope-from=bp@alien8.de; receiver=lists.ozlabs.org) smtp.mailfrom=alien8.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (4096-bit key; unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=iciaHchY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=alien8.de (client-ip=2a01:4f9:3051:3f93::2; helo=mail.alien8.de; envelope-from=bp@alien8.de; receiver=lists.ozlabs.org)
Received: from mail.alien8.de (mail.alien8.de [IPv6:2a01:4f9:3051:3f93::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpLwB3ZXFz30FP
	for <linux-aspeed@lists.ozlabs.org>; Tue, 15 Dec 2026 13:43:53 +1100 (AEDT)
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 0896F40E0232;
	Tue, 15 Dec 2026 02:43:48 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id XJX4U63ZMb6S; Tue, 15 Dec 2026 02:43:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797302624; bh=mihx+3RreTsn2xZLfRE4FAXA1dBf+vNwIfgFKes4FBQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=iciaHchYwPQ7U1ft67c4b3TChbRpnpAna338c49aHcpiSCEj4WD4jiFlIUzZXGmyt
	 66wrnoqMcCFA0Bh6m+tZaaQ6BxjOpzaeOMeElBYXu6Du6KBaVexhDgg058LjuZjauv
	 CJQLx+mH4ocurJbQTJUecTC0tbukgo0LpAes9ePIN0iOrls4u4Ydpx+4UYsnkGQ/XO
	 wrpAdLCXz1UiwHoGUjvXxOs9mm7OeN2Js/9jS/oK57TUvefZ8D2lxKdl7qCIpm9C47
	 GaJyOJTsyvXsE+HVAL1ScQMCp2iu6LG0nKWGHs214dhvAGkvGqe7x0WfLLccqp1Qm4
	 RncOHEc1ZjHgZMqqPJc7tRYZWCoydJsv5Iiu19oKtv2hPUFOvCtJlDm6UzVCm/NYEg
	 jyYNcyQ4gdyB4078ik72h0dkDirCsdKRltuo1nFlmDtTQfgHRrnp43AZH5rqk+lCxE
	 tDaEfAJNiSD7juTUw/6HEHkBBNgsooOA/UyzaY8rkwn2TK6KFw4gwlCRPY3FTlmspL
	 EghJi7xt4LQ5udeJMgW5fFuHUvuoT6EYPacb7GIdmfsx9hsJ2SIALjI5gB5GtOSOTt
	 ipvmsPThwhTU8iB9gn4e8GErofvsXCdWCProR0p1Vw/2WRNYR8afJxdS2D3Ldbx5Ky
	 JrtC4efh31V4wgUUJOLCwHwU=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id A662440E020D;
	Tue, 15 Dec 2026 02:43:34 +0000 (UTC)
Date: Mon, 14 Dec 2026 18:43:31 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Tony Luck <tony.luck@intel.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, linux-edac@vger.kernel.org
Subject: Re: [PATCH v10] EDAC/aspeed: Add AST2700 support
Message-ID: <20261215024331.GCayCpUwda97K2WjVz@fat_crate.local>
References: <20261215-edac-v10-1-6cc6b1ed3f41@aspeedtech.com>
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
In-Reply-To: <20261215-edac-v10-1-6cc6b1ed3f41@aspeedtech.com>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 10:11:21AM +0800, Ryan Chen wrote:
> Add support for the memory controller in the Aspeed AST2700.
> 
> Unmask only the ECC interrupts and mask everything else, rather than
> trust whatever mask was left set, since the driver doesn't handle the
> other events on that line.
> 
> Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>

Ok, applied, it looks like we're all set.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

