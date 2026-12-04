Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E08606A334
	for <linux-aspeed@archiver.kernel.org>; Fri,  4 Dec 2026 00:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvZAefDH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgWxV2w9cz2y8p;
	Fri, 04 Dec 2026 11:06:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796342782;
	cv=none; b=NlctMxP6j0m9w9p2bqzInWGLJ9CsRbzowk+sSYziAlElEpUYDI9BzaywtG3+4lw8Z/9u/fMyX08RGSZLqD/9dUJpzwTIsDwR5kd4oQWfyVctrpyni84GPxfjB2NLEfobL3JiM8JNBtqpsdgfsRJUn4PBnar3n4WUnHS5WL/zFVM9oHdzfmJMeAoR7aAk7Eiv1qDp45ZQyBrzHNbqM29pHVNuFwndXu2DlTkH6oSrA+GG/KAALMotd/vaIgPj6+ShsMOv7bvX+kY9ujCZun7Fs6POtCCmSIO8vQFzrd/32u4N3kupRSRWekLTydNpQS7uLA/VeBC/F1iwYC3xL+19Ag==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796342782; c=relaxed/relaxed;
	bh=ywgXo6qngdBsCejCBZ7JUecFOvOEmWmgcWkzsBRK16U=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=fACvoHgvwpM16bb2uTbdgli/qTNYOMFbYOdY3PMusiP5h/zATkwdytFMLmS6d8czg0JEIcMLz4NnSN2gDFBcBvf+ehKKbXdsB1xfZrx2zV5vD7h1izybGDQdVdMGoyWqf4aePLe+l76SCNCr3ax0HmzUVvlYV8rjCsGtAiT5e9t+bdBg35hckFIwEBcOBtxefAITNKzStV1y2KVee1KYCamHw24ffUj3A6PH6i+HSnaC8DLRPcXTFjtkVV8W0R+S17lJQZceALcKixbiylL8kyW0czx/1ltGrR1MceEgk5YN2KdkGMyOs+llmEyq0TyePX/YWx49mPy/wfuDyvILwQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvZAefDH; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=robh@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvZAefDH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=robh@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgWxT4DlTz2xLq
	for <linux-aspeed@lists.ozlabs.org>; Fri, 04 Dec 2026 11:06:21 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B06434461C;
	Fri,  4 Dec 2026 00:06:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 604A51F000C2;
	Fri,  4 Dec 2026 00:06:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796342778;
	bh=ywgXo6qngdBsCejCBZ7JUecFOvOEmWmgcWkzsBRK16U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZvZAefDHacaL8NZ1rHNSrZrEzwoB9CjC8uRkv8aJP4YLgdyzEczypdHYcTrvoozIs
	 GIVy4F1Dej3Gww75/L1944eFKJ0O4j1vtmM7VlbcN8X/Rw/uFtKgHSEWVZPkQb8hh2
	 m8CpS5tcOtOgBKUH6tmGe7Hq8TGv4dsoz3MLMBgZ1rfXJOGISagzxPAf/bqtdSiliU
	 CrmQ+3S5ZOtvIJQ+NPGFDK5TvV5zgp2WMi8kyXl3PIjRep9gpVscLJj3p66WyFyAEx
	 7Df/4BivTUAzTAX7ei0f0yPYsB6uazef1ss1wvNyjP47W5rOEryXAETnAHME2hhPd2
	 JsD6jevu5OkUQ==
Date: Thu, 3 Dec 2026 18:06:12 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Joel Stanley <joel@jms.id.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-kernel@vger.kernel.org,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	linux-aspeed@lists.ozlabs.org, devicetree@vger.kernel.org,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tan Siewert <tan.siewert@9elements.com>,
	linux-arm-kernel@lists.infradead.org,
	Neal Liu <neal_liu@aspeedtech.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: arm: aspeed: sbc: Describe OTP NVMEM
 provider
Message-ID: <179634277216.1858851.12876270424704320907.robh@kernel.org>
References: <20261127025817.20090-1-prasanth.padarthi10@gmail.com>
 <20261127025817.20090-2-prasanth.padarthi10@gmail.com>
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
In-Reply-To: <20261127025817.20090-2-prasanth.padarthi10@gmail.com>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 27 Nov 2026 08:28:16 +0530, Prasanth Kumar Padarthi wrote:
> The AST2600 secure boot controller also provides access to its OTP data
> region. Reference the NVMEM provider schema and use unevaluatedProperties
> so common NVMEM properties are accepted while unknown properties remain
> rejected. Cell offsets address OTP data rather than controller registers.
> 
> Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> ---
> Validation: dt-doc-validate and the selected dt_binding_check target passed.
> The binding target used dtschema 2026.4 with a local diagnostic lookup fix
> for trailing # in schema IDs. No validation rules were disabled. Two
> unrelated TI type diagnostics remain; no SBC diagnostics were emitted.
> The valid example passed, and an unknown-property negative control failed
> as expected.
> 
>  .../devicetree/bindings/arm/aspeed/aspeed,sbc.yaml     | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


