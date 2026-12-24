Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F864606A31F
	for <linux-aspeed@archiver.kernel.org>; Thu, 24 Dec 2026 10:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDwgTgyp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jw56W4Y15z30DH;
	Thu, 24 Dec 2026 21:42:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798108963;
	cv=none; b=RLkkQdGspfVWkKALesGO6ssLFOekJXJQEbQDgekpwa/AhUb4pM2WFeMfgzyb9ObQ4P+c/we1eqJ3Ng2/bQFNM2VrOkrWCTb3kCkZa3/bOOLxzuHeRomFrWVwlTdCsFEgVH/8UGAj6whLNuCm9/sMABfzaGpjPgKf/kBiznekGj/v7XcD8le8Mm4/8kgCZ72SEv4V+RnNb43KGqNOGSVbVTyvcgIzt0cC94PQnjkYwPvUwH3JuA+5km3S4v8x7Dpt0UNQsfIYGFOQa2WAYTsxArLbNpWB+RXlYoC7VUvg8n2m826NfYeJwCv5eVrhL6Oi9Bt+OFL1rQGq3pIlG35Lsg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798108963; c=relaxed/relaxed;
	bh=pzJB5wVoyW+8nXGm0BsF166hs9HkN9BStgbTJKum7w8=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=ZGi/o7eECvVCQ078IqKQqJgEBEh2/YIkbEdlmMG9nhSDTAJ0btGXf1EcCIjQe1/iNIM1UsDNyO7oz+TGxb3FVBgi5j/W0B+N/3OWl4oyFiMMHwxGgbdjqPFzOW3Up1chUN9jaTPvUk6UxLRmwKdLVxnAEQ/Qm96THhAXIOAAi194KzmXwHf5H7PGD2U7kq6MbOaI4VToQgeIubGFaZJ6T9yY0yjy4p+QwoPE8PwgUIFY8rhbF9ysZwXbMR+K7zHS73UzXnH1wvRaOyGF1d6S57djBanY2M+se3GZqdGcw8LLenC4wMLXNz6FVY5VMeGQwtvtVQr1sQ7jruY380eECA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDwgTgyp; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDwgTgyp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jw56V2tj9z2ybK
	for <linux-aspeed@lists.ozlabs.org>; Thu, 24 Dec 2026 21:42:42 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1D61141420;
	Thu, 24 Dec 2026 10:42:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 394CE1F000D9;
	Thu, 24 Dec 2026 10:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108960;
	bh=pzJB5wVoyW+8nXGm0BsF166hs9HkN9BStgbTJKum7w8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YDwgTgypXxAxl45RVORDDkU+n1Tm2GJKx/T7Bk02S0M/0ou0Judq0hymHtgAH6v5R
	 6xKJHLlzOkEU8xXHf9LhMwUZQLTEDyouxeaDzC60yHKtFLFvHvIvRKQ6FgsT9w1UNX
	 gFG70DAQTb5eMz+1eIlrezgafO9hr7N8on/jV5tFImX8dXc+WHoaOCjMs3ROseDCKm
	 3fQdUqexnK1l4Lriu+MY/S2WWQr7CYkVo3g/0OSGtCKb5p9szD4PGFMm3gkGwyczyZ
	 cNG5DhZwa4HzDaU/9eepdePZQIhKw6bV/KuUShoWzH4DsPlwP3g4Opwnbr76r/Nb1g
	 w5QwZ+B3jNxBA==
Date: Thu, 24 Dec 2026 11:42:36 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Jacky Chou <jacky_chou@aspeedtech.com>, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: clock: ast2600: Fix PCIe reset definitions
Message-ID: <20261224-memorable-numbat-of-drama-f90683@quoll>
References: <20261222205600.1-1-william@wkennington.com>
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
In-Reply-To: <20261222205600.1-1-william@wkennington.com>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 05:02:12AM +0000, William A. Kennington III wrote:
> According to the AST2600 datasheet (SCU040 Reset Control Set Register #1),
> the PCIe reset output and output-enable bit assignments are:
>   - bit 21: PCIe device PERST# output enable (active-high OE)
>   - bit 20: PCIe device PERST# output control
>   - bit 19: PCIe RC SSPRST# output enable (active-high OE)
>   - bit 18: PCIe RC SSPRST# output control
> 
> Commit d3d04f6c330a ("clk: Add support for AST2600 SoC") swapped the
> output-control (*_O) and output-enable (*_OEN) bit numbers and named the
> active-high output-enable bits *_OEN.
> drivers/pinctrl/aspeed/pinctrl-aspeed-g6.c already programs SCU040 bit 19
> as the PCIERC1 output-enable bit, while
> Documentation/devicetree/bindings/pci/aspeed,ast2600-pcie.yaml uses
> ASPEED_RESET_PCIE_RC_O for PERST# reset control. With the swapped values,
> any DTS referencing ASPEED_RESET_PCIE_RC_O (19) toggles the pinmux
> output-enable bit instead of the reset output bit (18), breaking PCIe RC
> reset on hardware.
> 
> Fix the bit numbers for ASPEED_RESET_PCIE_DEV_O (20) and

These are not bit numbers but ABI. You need to fix your drivers.

> ASPEED_RESET_PCIE_RC_O (18), and replace the misnamed *_OEN macros with
> active-high ASPEED_RESET_PCIE_DEV_OE (21) and ASPEED_RESET_PCIE_RC_OE
> (19).
> 
> ABI impact rationale:
> - Pre-compiled binary DTBs are unaffected because
>   drivers/clk/aspeed/clk-ast2600.c maps numeric reset IDs directly 1:1
>   to SCU040 bits without referencing these macros.
> - No in-tree DTS or C driver currently references these four macros.
> - External or out-of-tree DTS files rebuilding against this header that
>   referenced *_O for PERST# previously compiled the wrong hardware bit
>   (OE instead of reset output) and are fixed by the corrected numbering.
> - The *_OEN names are intentionally removed rather than retained as
>   aliases for bits 21/19: aliasing *_OEN to flipped numeric values would
>   silently break any out-of-tree DTS that worked around the swapped 2019
>   header via *_OEN (20/18), whereas removal forces a loud compile-time
>   error so affected consumers are audited.
> 
> Tested on real Aspeed AST2600 hardware with PCIe root complex enabled:
> verified live DT reset cells (18/20), PCIe RC link up, and downstream
> NIC traffic passing with 0 errors.
> 
> Fixes: d3d04f6c330a ("clk: Add support for AST2600 SoC")
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
>  include/dt-bindings/clock/ast2600-clock.h | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/include/dt-bindings/clock/ast2600-clock.h b/include/dt-bindings/clock/ast2600-clock.h
> index f60fff261130e..262b98a5a869e 100644
> --- a/include/dt-bindings/clock/ast2600-clock.h
> +++ b/include/dt-bindings/clock/ast2600-clock.h
> @@ -118,10 +118,10 @@
>  #define ASPEED_RESET_DEV_MCTP		24
>  #define ASPEED_RESET_RC_MCTP		23
>  #define ASPEED_RESET_JTAG_MASTER	22
> -#define ASPEED_RESET_PCIE_DEV_O		21
> -#define ASPEED_RESET_PCIE_DEV_OEN	20
> -#define ASPEED_RESET_PCIE_RC_O		19
> -#define ASPEED_RESET_PCIE_RC_OEN	18
> +#define ASPEED_RESET_PCIE_DEV_OE	21

And where do you update any users of this? If there are no users, that's
not even a binding.

Best regards,
Krzysztof


