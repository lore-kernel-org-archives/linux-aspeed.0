Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250DB606A31C
	for <linux-aspeed@archiver.kernel.org>; Mon, 30 Nov 2026 18:46:49 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdY075yKjz2yHD;
	Tue, 01 Dec 2026 05:46:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a01:4f9:3051:3f93::2"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796064407;
	cv=none; b=Ux7WTNTFvuTJlAI+1A/q4chWZwFQGlDwWfKXpT/HI7VXE6XYkLBRkcgcfDVKYMChF68k+C9ZWXXmTFMLRMJeQvkMn/2dqEy6RkQDdGAP1nXrMVSpureqVTPCOWSvWZFkqSg6HE4a18k3S+3pp9df2RHgjVdrQ8+mJgRg/XqCa6VKoXG9U7eghueUG4SZz0qypfuM7X6252iA1EJI52vDcIb5V7PzShCjGmGTv5Y+Dw0oEgVsPEXxUomvBATH5aSGF+PjEx/0OY0RwTBSLGxIvM1Ef9sG1gEEVynrWWiS2hgzo0m/sn33CJ14iqRJ0WCa8LeNkd2CO1bAu7NG5K8oqw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796064407; c=relaxed/relaxed;
	bh=KbC54uZ6hHphbcTrmC+6ZVtTb2vP4+rUGdAt3ID38hY=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=XKAhm23I4Vg/XQAn37rvkvrZ+A3uMCPnu859FrOAXJx8RG2GMXm3vwcIbAddbhW3IacwqXbZHFyzmLAPvzU0pn99Xp4B1Mb2hpXigzcv4wXPwKfdOh5hkmL8KR5VYgGVP/wG1B5JLkvEwfvztNUJZUf/pAYGLULlR1PPsmoMv0BHE/8LLzuIb3MJZpH9wowbztp3V2feV5ECUiuhd8NUnK7SryvwwB1pcolwJIjG1+zuGaYvZX9wwD4n2i4JAdInSAtlOecABXhaIEr7sC94SxZyYB6qx6SwXCL0BINSXS+eiSjJKyEBxGfSmNpNZxJzdkL3uYRfWUnKPefFh+rKTw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=alien8.de; spf=pass (client-ip=2a01:4f9:3051:3f93::2; helo=mail.alien8.de; envelope-from=bp@alien8.de; receiver=lists.ozlabs.org) smtp.mailfrom=alien8.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=alien8.de (client-ip=2a01:4f9:3051:3f93::2; helo=mail.alien8.de; envelope-from=bp@alien8.de; receiver=lists.ozlabs.org)
Received: from mail.alien8.de (mail.alien8.de [IPv6:2a01:4f9:3051:3f93::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdY063y8Hz2yFb
	for <linux-aspeed@lists.ozlabs.org>; Tue, 01 Dec 2026 05:46:45 +1100 (AEDT)
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 5BE0540E0218;
	Mon, 30 Nov 2026 18:46:40 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id hqR9oXMhtdmq; Mon, 30 Nov 2026 18:46:35 +0000 (UTC)
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 8C94540E0140;
	Mon, 30 Nov 2026 18:46:23 +0000 (UTC)
Date: Mon, 30 Nov 2026 10:46:20 -0800
From: Borislav Petkov <bp@alien8.de>
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Stefan Schaeckeler <sschaeck@cisco.com>,
	Tony Luck <tony.luck@intel.com>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>, linux-edac@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] EDAC/aspeed: do not fail probe when ECC is disabled
Message-ID: <20261130184620.GDaw3EfMZIOSEcOjq_@fat_crate.local>
References: <20261118151907.3949719-1-ericyunlinchiang@gmail.com>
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
In-Reply-To: <20261118151907.3949719-1-ericyunlinchiang@gmail.com>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ryan?

On Wed, Nov 18, 2026 at 11:19:07PM +0800, Eric Yun Lin Chiang wrote:
> The AST2600 memory-controller EDAC node is enabled by default in
> aspeed-g6.dtsi (it has no status property), so aspeed_edac binds on
> every AST2600 board. aspeed_probe() reads the memory-controller
> configuration and, when DRAM ECC was not turned on by firmware,
> prints an error and returns -EPERM:
> 
>   aspeed-edac 1e6e0000.sdram: ECC mode is not configured in u-boot
>   aspeed-edac 1e6e0000.sdram: probe with driver aspeed-edac failed with error -1
> 
> Running without DRAM ECC is a normal platform choice, not a failure.
> -EPERM is both the wrong errno (this is not a permission problem) and
> one the driver core reports as a probe error, so every non-ECC AST2600
> board logs a spurious "failed with error -1" at boot.
> 
> Return -ENODEV instead, which the driver core treats as "no device to
> bind" and does not log as an error, and lower the message to dev_info so
> the reason EDAC did not register is still visible once without looking
> like a fault. The AST2500 node is disabled by default, so only boards
> that explicitly enable it are affected there. No other error path is
> changed.
> 
> This change was prepared with the help of an AI coding assistant, which
> analysed the probe path and drafted this changelog; the author has
> reviewed it and stands behind the change.
> 
> Fixes: 9b7e6242ee4e ("EDAC, aspeed: Add an Aspeed AST2500 EDAC driver")
> Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
> ---
> Tested: the pre-fix "failed with error -1" was reproduced on an AST2600
> (Facebook Bletchley) BMC by triggering the aspeed-edac probe over sysfs;
> the fixed driver builds (W=1, no new warnings) and passes checkpatch,
> and the resulting behaviour -- aspeed_probe() now returns -ENODEV, which
> the driver core does not log as an error -- was confirmed by disassembly
> of the built object. NOT boot-tested on hardware (the kernel was not
> booted).
> 
>  drivers/edac/aspeed_edac.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
> index 6e069b255..e6f8cf78a 100644
> --- a/drivers/edac/aspeed_edac.c
> +++ b/drivers/edac/aspeed_edac.c
> @@ -295,8 +295,8 @@ static int aspeed_probe(struct platform_device *pdev)
>  	/* bail out if ECC mode is not configured */
>  	regmap_read(aspeed_regmap, ASPEED_MCR_CONF, &reg04);
>  	if (!(reg04 & ASPEED_MCR_CONF_ECC)) {
> -		dev_err(&pdev->dev, "ECC mode is not configured in u-boot\n");
> -		return -EPERM;
> +		dev_info(&pdev->dev, "ECC mode is not configured in u-boot\n");
> +		return -ENODEV;
>  	}
>  
>  	edac_op_state = EDAC_OPSTATE_INT;
> -- 
> 2.53.0
> 
> 

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

