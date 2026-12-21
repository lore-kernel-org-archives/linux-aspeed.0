Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16045606A338
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 11:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iddHg5UK
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtFhd1zmZz2xjM;
	Mon, 21 Dec 2026 22:02:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797850945;
	cv=none; b=m8UPoxri18+Bdcv58r0Cb9atXN1W2XKYEYCI/3N9V88gH+xlMEFrqMT3ISk60rbk7giz+5A77tm156+oDYrYdGG0AbjXhvkUJH2Ljda7NQuFfajMNTxBki+PVDSC8/+tqGqAAB+5nHza3s6HlUFyuEOYpdwzvDgvjwejljIoxYVGFzlkN3aRguEeIYzxuagRCVpJSR+X31RmvfcOMwiR3JxULpntfHnHHjbZq50cTAFuMHG7nyEbEeVQlBqtedQD3eUemR31PdPvcLIFwXVOfQFaOm0NvI4A3YYaImTjA4joI9Ff4+vuSP7XCn4fGDRQXPSDNYOzpr/0xPdknf3i5w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797850945; c=relaxed/relaxed;
	bh=OJGPs82jsr+17dQHA9Vw4sbkfqB2itzT3nm89c5Z+pc=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=kKu3b2OFNNKLnh5ODpGRlEgstORa6EJmIqG7htGvlCRPILVrx6UKf5m203ugLjS4cV7ez8e0ligBs5JVNCtIx8rHmtcucskep2XjOaAbW933jLZ1VhH/Zzh2lNgLUwpjz9EKfEPcaMvYXLiEaKWWkL9hYBRx7JVoklrdGivjXhu3pYNBAyiieI4e5glyEu9I+xo7z2JgPMAzj/5yt3LHCa1QsHX6YN3lfOK3YE+DRhdS/PXixwrsb0g212PScTRqG5ubT2SEyBA2L1F+VGNp1CLv5jKPL6WxlG1dqkRO4UUfSuF1lOgyWcyprpNzJH5FaQFqBUR1EonuABB469hkwg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iddHg5UK; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iddHg5UK;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtFhc5Rsmz2xGF
	for <linux-aspeed@lists.ozlabs.org>; Mon, 21 Dec 2026 22:02:24 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 042FC42EB3;
	Mon, 21 Dec 2026 11:02:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F13B1F000DA;
	Mon, 21 Dec 2026 11:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850942;
	bh=OJGPs82jsr+17dQHA9Vw4sbkfqB2itzT3nm89c5Z+pc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iddHg5UK7CYVERgJP6DdH7KbYusS+KRl0rVSuv4qdd3+B6tIsmasnb0IEyMBb8A1A
	 xUPjp8wyvIqW2Ul/Ct+2vweU/Mmdz1ZoAzyvgxZVlx3YFGPbYRXlMAcA5lLhvWZKg8
	 YLHHkueBts26AZLu+8Zxnuk2CDW1pUF9jmtZjy4/Pe+HYqnX+Eckikoyc2+5QwCdNs
	 NvEbyXc9oactsG6APnK2L2FVIeWWGEN+ZtCkzGQGAxQKmBckTt+takQB+9x0lnJC1S
	 ohx/EYlgbDuscuYowy50SF/aD3i8BOZc1268TS8NCl+bT/3TVFAiDcYfl3EPFmnvXS
	 BdIe9vj0XRYuQ==
Date: Mon, 21 Dec 2026 12:02:20 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Peter Yin <peteryin.openbmc@gmail.com>
Cc: Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Conor Dooley <conor+dt@kernel.org>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	linux-aspeed@lists.ozlabs.org, Joel Stanley <joel@jms.id.au>
Subject: Re: [PATCH 1/2] dt-bindings: arm: aspeed: add Facebook Baliisland BMC
Message-ID: <20261221-celestial-juicy-serval-ee1eb9@quoll>
References: <20261211102821.1874867-1-peteryin.openbmc@gmail.com>
 <20261211102821.1874867-2-peteryin.openbmc@gmail.com>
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
In-Reply-To: <20261211102821.1874867-2-peteryin.openbmc@gmail.com>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 11 Dec 2026 18:28:20 +0800, Peter Yin wrote:
> Add compatible string for Facebook Baliisland BMC based on AST2600.
> 
> Signed-off-by: Peter Yin <peteryin.openbmc@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





