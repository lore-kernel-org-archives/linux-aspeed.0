Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F8C9606A31A
	for <linux-aspeed@archiver.kernel.org>; Tue, 22 Dec 2026 10:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfvoAxpD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtrsh2ZVVz3bjD;
	Tue, 22 Dec 2026 21:27:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797935240;
	cv=none; b=jsXFRx34y7sb315HyDvH6BjZjlvulCsHl5WaJMBSxoWNkWxMr0WOuVz7KECDmw9Nc7G9kkFuhE7G/ALP3wsVszw8nTgF79f3oPjxU+BbdFKnvg2rLYr5KH2nv290CUWq3mgZcj0Kpsfq2mODLRRa/nOTxJgkuU6KhL27dXw0aEDOGoke8S/wITQ+S2gCIFlRwWQVfkaeFNvhx5rAYasSMnw8LmjsErqxkjDDqDcQ28GWnqBzp4KZoml7F42Awv1yblPfhIhBwBiSrq61XMQjv+g3rg9VKzrwXu90euwbbSaJB/DgcGk3W+DseQCYFcKePhmRVXFgBGSL05ef1uBRfw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797935240; c=relaxed/relaxed;
	bh=6poFszGMHiF1nMGHaw0x875Trb98sRZqCPYMef4CTyU=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=IsGveSm5oEIwvY+efiz2hKuj1ytbfb7Mcaw6U15ZeGY7cPb+LbOqvhqLOScLfLqKZRgmU3hREhHVVm+4RX1tAgH/W1UVtoyY7hzrqEelkS9W4ui+ZnHFfd2UE3SVSqRl+vYOe8QW1olYPx+g3B3vmlfZXJSQ8rAJQiP9hjrgX/ycShhfAcONEXcnYZHM+z6zo1al8A72w59mMLAM0PE7w1YC07FSwWNycFnNhKqHkY0PcOYR92gP7txilqPmjkoPmwj0+A4C4oJ35ieJziE6RsHjHRf/RnPRSPTVytGW5nM3QYPjTFfzLZZ/wru7CmILiM6lw4KTP+JZwXPfYQLnzg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfvoAxpD; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfvoAxpD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtrsg1tHsz3bj7
	for <linux-aspeed@lists.ozlabs.org>; Tue, 22 Dec 2026 21:27:19 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5711943C74;
	Tue, 22 Dec 2026 10:27:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9DCB1F000D9;
	Tue, 22 Dec 2026 10:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935236;
	bh=6poFszGMHiF1nMGHaw0x875Trb98sRZqCPYMef4CTyU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GfvoAxpDqxmdw90LrF9GUuJ3+/od8M/cXhHwRR8vAmKZZQhe6iBlLQe7PwTHUyUdz
	 2SWIVG26Rr+8xrRyaMyYb5KQn/7x8S6Vyq7d6XJwhBc5kiU77RJ0GE10ZOr/zBr5se
	 LHbEr81RTQt92f55NO3mTBDH4jwAH/arnNZYnaxQiPEycELvmzWkU/A3laNI7i2Ml/
	 AXx6jAC9xlIc9FHBanz/CF0smpQtvNrIPirhCtlf/IwvzscyOF/tWVdk1GJt3VADSH
	 czw8haR8dULtDGzctrBM2dBPfcpNBMkkI0aPBoE3+6JmWH3f9FMPMe2IFyQk76OkYZ
	 ocpgRnBF/xpWA==
Date: Tue, 22 Dec 2026 11:27:13 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 1/2] dt-bindings: mailbox: Add ASPEED AST2600 SWVIC
Message-ID: <20261222-antique-wolverine-of-abundance-e7ea67@quoll>
References: <20261216032818.40643-1-prasanth.padarthi10@gmail.com>
 <20261216032818.40643-2-prasanth.padarthi10@gmail.com>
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
In-Reply-To: <20261216032818.40643-2-prasanth.padarthi10@gmail.com>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 08:58:17AM +0530, Prasanth Kumar Padarthi wrote:
> +properties:
> +  compatible:
> +    const: aspeed,ast2600-swvic
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    minItems: 15

You can drop minItems

> +    maxItems: 15

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


