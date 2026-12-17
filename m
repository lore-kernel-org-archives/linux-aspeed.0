Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C990C606A32D
	for <linux-aspeed@archiver.kernel.org>; Thu, 17 Dec 2026 14:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AZE7jb9m
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqtYv0GzNz3bmM;
	Fri, 18 Dec 2026 01:33:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797518002;
	cv=none; b=A2ptZ+hRblJphZWEMSeawfy/vxh5yFH061HAbgwdeE26co/huyWjYk46OSDRhLfMcz+TaTJUDUJptCcPfoYgNL6RxoRTbmoq5ZTCWijTxq5FgPPylkb2JPVGxvrkLiZj22HFpUSdyBcMZVj4eRWnnuWI3WhJFNnKk+3y2xsXeobJSFlAiaQdWjxB0LJR8J/1tFCjXVA+gmlUiwAqBxvMDHjlJwhN80KrbMQHG1u6GopYHXVGKT79HDGRbZtYF8ArpMerPt090sdJxrz6kkZUnpj4BNUJEKQU43dObdrG9jXufPc2bIQ7vRPVrMiD9NjDQ1gFhGZkz3EHS21+y7Qc3A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797518002; c=relaxed/relaxed;
	bh=U+ko7+SUA+WW9k/OWk6/uDJHAk/n4NXugEYum57spzk=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=apbf8AJm3cmBqrY46HVJ6vUgtH5u8Mc2owCfLVojVJSAlaes3WL4hKKN/wKGwM7E5ghSGwhFfB1DilyvFioKagAzosVRj0EkYpfHLHJAIL0TtZSN836HCAlxpS+xvtzBW+gCHhX4MKF+u9w+9GLN7dmM6RL+N5O+CG9A0USoleA2okJN9iLQKMAa2WJ46yv57EbCVhgzXtLrWCrI/ogd2Q+EU6fmHbhb+DnEK02VTDe6b2REukLSQsvF7FW5S8mgDR+ghQDMi5q0DdUgUNZpWeJivSi6lBBBmRc39G6q49YTgsESKuOt7wuxlNnWdDvcPTT3AHm7HSyo17pCyBKeCQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AZE7jb9m; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=robh@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AZE7jb9m;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=robh@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqtYt1TbGz3bmH
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 01:33:22 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EA9A9613AB;
	Thu, 17 Dec 2026 14:33:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 568FD1F00936;
	Thu, 17 Dec 2026 14:33:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517999;
	bh=U+ko7+SUA+WW9k/OWk6/uDJHAk/n4NXugEYum57spzk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AZE7jb9mE6jVGUg+MhxA3hf4Bkqj5+RbXb1T51jeggAfFiufTPIIdKCTSYxyOPN5F
	 FysSPfKjShwIODpO3JBiGJwFvIe1nL3k/97P7l3kdf3P4mB+NIO8TUaBQdKGHG0lM8
	 B0xVGA9HGsUQ69PDASPP/4JY24d65MG3R5Aj0hcSOlbAz4v60QD1kfkgduClFS+HOS
	 KwXcRte8DFN27LNaPpd81YfqRuE316MLZiSo8HiBOJ2+OHX9Q/gT+h8NIWrkVhKuk5
	 6GdBpbLDZUi/iGGbd/QQWxuBkFrG4EEcHb3ogFl0TUX747ozvYDUPdr5SGwihtwdvd
	 gFu7/AnbPoKXw==
Date: Thu, 17 Dec 2026 08:33:18 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, joel@jms.id.au,
	ryan_chen@aspeedtech.com, conor+dt@kernel.org,
	linux-kernel@vger.kernel.org, andrew@codeconstruct.com.au,
	srini@kernel.org, linux-aspeed@lists.ozlabs.org,
	billy_tsai@aspeedtech.com, ndesaulniers@google.com,
	morbo@google.com, nathan@kernel.org, krzk+dt@kernel.org,
	justinstitt@google.com, llvm@lists.linux.dev,
	devicetree@vger.kernel.org, neal_liu@aspeedtech.com
Subject: Re: [PATCH v5 1/2] dt-bindings: arm: aspeed: sbc: Describe OTP NVMEM
 provider
Message-ID: <179751799741.72688.8402936282395252045.robh@kernel.org>
References: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
 <20261211022228.124778-2-prasanth.padarthi10@gmail.com>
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
In-Reply-To: <20261211022228.124778-2-prasanth.padarthi10@gmail.com>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 11 Dec 2026 07:52:26 +0530, Prasanth Kumar Padarthi wrote:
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


