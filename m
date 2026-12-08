Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 223D2606A334
	for <linux-aspeed@archiver.kernel.org>; Tue,  8 Dec 2026 06:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=TI+7jNZD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk8TJ62Ttz2yDD;
	Tue, 08 Dec 2026 17:39:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796711972;
	cv=none; b=d7FpfCYAviQeR+dGBQHB5yyIRxy93wFHiYJln1FKHEN6laYHb5T5PBrJe7x9gE9cbPA8HySxfg8pxT/3+dbMj22DoDfQFo23wXOurobE/FYx4LNHNvoZ+fEy8ufGOLvYsAkvpYdg8w19+/MYLsFo2bQY6mYZuP+QEiwKdipR4gUPlmMj6zqC+M7qZ4BYlwg9MryLpLnFcWZINLGi5kBofEX3uPT1T+CbgaqNFSS7kXzOqJ1RwdaAhs/1AYXKcAq/N1ZiqZxvJQt7g4F34GmVFjDH7LIILtrNljuxLnvMYYAh7ilaSnWa/fiDPp8M8jBBxwT2M7qUMQ2fcGBlK6iYiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796711972; c=relaxed/relaxed;
	bh=LlsnH8TQJLCGJCY0CflembJWqRC3AHAfXDQlNjLqIJE=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=ZKmBnUz7jTRHfFRW/6aux3L3cxAgSgsfziYEchoqdX2jPetlPDOBbBzwFvYMT0UFP9Y73lTd+SKgdDf7T+Cxnx/wHWnFr1e6S5OodhkioQgGyg57k28poou/tTx6xvvn3UxzH0Myf4fRqTQq/QyLd+pKKpQpvbQGTwfD8tEv7BzJGlw+NhbI/dokmMcNDDH1RzBHwX6umKi0RmG6b6homrXD3wgavxwRYlObkta1fZgOU9SmE9j+5DQ2NED+hzkfAKWgznX4wL8M1F2zPR+tUvngPHxD927GR72kruHCMn3zPLaXr3n13+FRZ5MvLN2MQPwIYzgEFZQzBJZzIF0lLQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=TI+7jNZD; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=TI+7jNZD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk8TJ2rSfz2xqv
	for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 17:39:32 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796711971;
	bh=LlsnH8TQJLCGJCY0CflembJWqRC3AHAfXDQlNjLqIJE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TI+7jNZDbLOCp5SNSOJsAhYgCnRQp5yBqV02SnZkI8VUuqEv7j1ad1B/d9JjvVGXK
	 iR8vCPMBxrWBzVls4qu/d9LtitjgKCbhn21/YHIKxDoJZtqTJiGPY48qKhkq9aqfjR
	 I57w0Lr529bQ28/9Ql3+RW2dqW6RYrC815COBjGQ7HiHocz4LPHYrclqE3o5/29iCA
	 GeQoDPFrzVU9zEzsOZhNDOM4Rvhfy8zn1wsv7ba/+m2k0Z2rrjs32TIQcBZYN0ItSP
	 NWEv57nlWwb16jLIc/sYddlVkeHJplX8fAXNKT5bVKySGls3dYcr+dNoEUqTJb53n4
	 9QCDErTdvsF7g==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 43D0B601B3;
	Tue,  8 Dec 2026 14:39:31 +0800 (AWST)
Message-ID: <5b169db1022efa4e93f9f299b2ec6e85ed853ccb.camel@codeconstruct.com.au>
Subject: Re: [PATCH v10 16/16] ARM: dts: aspeed: anacapa: Rename
 FM_CPU0_PWRGD to host0-ready
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Colin Huang <u8813345@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	 <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	colin.huang2@amd.com
Date: Tue, 08 Dec 2026 17:09:30 +1030
In-Reply-To: <20261029-anacapa-devlop-phase-devicetree-v10-16-26ee3cf9d9d0@gmail.com>
References: 
	<20261029-anacapa-devlop-phase-devicetree-v10-0-26ee3cf9d9d0@gmail.com>
	 <20261029-anacapa-devlop-phase-devicetree-v10-16-26ee3cf9d9d0@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-10-29 at 21:38 +0800, Colin Huang wrote:
> phosphor-state-manager uses the "host0-ready" GPIO line to determine
> whether the host is running. The current "FM_CPU0_PWRGD" line name is
> not recognized for this purpose.
>=20
> Rename the GPIO line to "host0-ready" so that phosphor-state-manager
> can correctly determine the host state.

Why must this be solved in the devicetree? Can software not do a
mapping between the platform line name and the properties it provides?

Andrew

>=20
> Signed-off-by: Colin Huang <u8813345@gmail.com>
> ---
> =C2=A0arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-dvt.dtsi=C2=A0=
 | 2 +-
> =C2=A0arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt1.dtsi | 2 =
+-
> =C2=A0arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi | 2 =
+-
> =C2=A03 files changed, 3 insertions(+), 3 deletions(-)
>=20
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-dvt.dts=
i b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-dvt.dtsi
> index 698308049c38..3685d47fb6f0 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-dvt.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-dvt.dtsi
> @@ -250,7 +250,7 @@ &sgpiom0 {
> =C2=A0	/* P0-P7 line 240-255 */
> =C2=A0	"CPU0_SLP_S5_N_R", "NFC_VEN",
> =C2=A0	"CPU0_SLP_S3_N_R", "",
> -	"FM_CPU0_PWRGD", "",
> +	"host0-ready", "",
> =C2=A0	"PWRGD_RMC", "",
> =C2=A0	"FM_RST_CPU0_RESET_N", "RBB_CPLD_RISCV_RST",
> =C2=A0	"FM_PWRGD_CPU0_PWROK", "LBB_CPLD_RISCV_RST",
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt1.dt=
si b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt1.dtsi
> index 7745802d3640..6a526a7de2a3 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt1.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt1.dtsi
> @@ -1084,7 +1084,7 @@ &sgpiom0 {
> =C2=A0	/* P0-P7 line 240-255 */
> =C2=A0	"CPU0_SLP_S5_N_R", "NFC_VEN",
> =C2=A0	"CPU0_SLP_S3_N_R", "",
> -	"FM_CPU0_PWRGD", "",
> +	"host0-ready", "",
> =C2=A0	"PWRGD_RMC", "",
> =C2=A0	"FM_RST_CPU0_RESET_N", "",
> =C2=A0	"FM_PWRGD_CPU0_PWROK", "",
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dt=
si b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi
> index 766aa26b6cea..f14985883291 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi
> @@ -458,7 +458,7 @@ &sgpiom0 {
> =C2=A0	/* P0-P7 line 240-255 */
> =C2=A0	"CPU0_SLP_S5_N_R", "NFC_VEN",
> =C2=A0	"CPU0_SLP_S3_N_R", "",
> -	"FM_CPU0_PWRGD", "",
> +	"host0-ready", "",
> =C2=A0	"PWRGD_RMC", "",
> =C2=A0	"FM_RST_CPU0_RESET_N", "RBB_CPLD_RISCV_RST",
> =C2=A0	"FM_PWRGD_CPU0_PWROK", "LBB_CPLD_RISCV_RST",

