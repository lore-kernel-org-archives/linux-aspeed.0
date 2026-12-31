Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E64F606A31F
	for <linux-aspeed@archiver.kernel.org>; Thu, 31 Dec 2026 15:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=CzuX6nBc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0WVp5Fjqz2ySS;
	Fri, 01 Jan 2027 02:45:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798731938;
	cv=none; b=aqkRq98SN11Yh/AWfWOXT7ka6uJiBT30gGtbTkFGV/CDuSZ9+RJjI2pPbcz+dZLOepy/sGO6kUm/7n8WkLy0MyZZHCRQc0HRW389EwUR4EHzAVtYxgF+BkNDzN2bJ0IT/Ryh7F41TP3NULLC/SdkafQWcxIwiJ2V7D/MelrKA2GGpzCjqbT0Ne64f0ssThOaDMJV7QNBcuuTqCHOmw+GEUhT8mN/ppNA0+4McROxvOA7nuDLU5CmyBX2wH/cfAN1vBQhbO5lRAEFVPuGCatnCmTIjPMDpuqmBfse6aA71XYAMM2olyeMamlGJfC/GdCEFYguJUJ1ZmV1LN1Qt1ddmA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798731938; c=relaxed/relaxed;
	bh=ZwCiSqgqlxptiCFXbTR2sPsvQzBPH5BIWJIpANlSnxg=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=NEX7QKssrpWCp4dnbmtwqMfZnR+uBcIFaiiUh+4o4IVPoCbNcBkT0xE7K2AVgTjGDtNArNGmRxGB9900urNp2aB+jZrcq/On2IuS68GVkuRueTVfvKc8pXsObxOT4OUJfd6E3pBLa7mN81THIpXQn38hbAU1zKfJ6NtO7UzWTCssd7zD362OApxzPNVVnYQpHHfP0K7YY7DAFiQ8SI1uVG/jxr/1KRILAtFwSlYWXup1lXBOkHsD60zO7uSH3AxD50Bg+BwS514GpmQ4NCkv2n1ndiEQ+ZDOCztWLQEldzx5qIlHAf1MNHgDBgN1GO/o1sBr6Gqh04eVVUZmEYGVQQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch; dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=CzuX6nBc; dkim-atps=neutral; spf=pass (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org) smtp.mailfrom=lunn.ch
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=CzuX6nBc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lunn.ch (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org)
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0WVl4xrWz2yQn
	for <linux-aspeed@lists.ozlabs.org>; Fri, 01 Jan 2027 02:45:35 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=ZwCiSqgqlxptiCFXbTR2sPsvQzBPH5BIWJIpANlSnxg=; b=CzuX6nBcw2I5YSDPbfzOPqUqin
	NmJMAsG3W/xsWiDe3HtqnTZrZqDZhDJMPa0SiAp4Gj1PwVl0lKzH8vGBweSbuVNIHxf6HChV3YMCu
	TG3rLCyuxesBttuzplUydKmjs2QM9Kog1BOYMNbR4axmvVH5zYxLmhczfuEXllM67cyU=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xjIKu-007k1B-Pf; Thu, 31 Dec 2026 16:45:04 +0100
Date: Thu, 31 Dec 2026 16:45:04 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Peter Yin <peteryin.openbmc@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] ARM: dts: aspeed: baliisland: add Facebook
 Baliisland BMC
Message-ID: <c650bef6-7eb7-452e-bf89-4ddcc40de6b5@lunn.ch>
References: <20261231141254.3381544-1-peteryin.openbmc@gmail.com>
 <20261231141254.3381544-3-peteryin.openbmc@gmail.com>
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
In-Reply-To: <20261231141254.3381544-3-peteryin.openbmc@gmail.com>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 31, 2026 at 10:12:54PM +0800, Peter Yin wrote:
> Add initial device tree for Meta (Facebook) Baliisland BMC based on
> ASPEED AST2600, including I2C topology, GPIO expanders, IPMI SSIF,
> MCTP over I2C, fan board, PDB, and linking board devices.
> 
> mac0 uses phy-mode = "rgmii-rxid" because U-Boot configures the
> AST2600 MAC1 TX clock delay in SCU340 and ftgmac100 does not override
> it, so only the RX internal delay is enabled on the RTL8211F PHY to
> avoid double TX delay.

It does not matter what the bootloader does. DT describes
hardware. Does the PCB have delays?

https://elixir.bootlin.com/linux/v6.15/source/Documentation/devicetree/bindings/net/ethernet-controller.yaml#L287

From what i understand, OpenBMC have sorted out this mess if you use
their version of uboot.

	Andrew

