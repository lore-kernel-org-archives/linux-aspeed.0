Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77C3606A31F
	for <linux-aspeed@archiver.kernel.org>; Mon,  7 Dec 2026 06:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=eahH1A9d
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjXXB3m1nz2xlh;
	Mon, 07 Dec 2026 17:39:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796625594;
	cv=none; b=kRgxWg3N0lsIFO/H5IgPt+JhLlRsOBWQWzxosHYxYysvC4u7E0IDI36HOFNCvDqTD1EV95LwqaakoYD0hBQDTWUhgBnXz4aB/JylW5KjtnB3pTkwRcrK/Rz1LBYlmkn4PTxVbVXc9cdV+r0qmuZWLdIA/vQIP50XQeQVdOjU4P8NUBxXzxy9+fltdS4+8DwXqrF4W+50D9v2cgMUY4B4lohkHVIFDykw5uXy93TeyAecw3CMt8pRTnN/JMO7LmXuz4t5nGCWaKu8Go0cWz8FLT2yaBuW8/HNBkgfznKSkJeJfAkfXZRPR8gMWWSM+zrBbFD/Eo1BabtJZeVjwaLbUw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796625594; c=relaxed/relaxed;
	bh=s0QO2HJoKVAofbnNKl1L2dTntQH9QGoGSXyrzA8yRiI=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=VmDV59WVXAZxEjdttBUoEQkpdONECGKgpZRS34xxLAuUu6aDT3SoDZwdkM6/7owq3i7ZHomK+FlJBPcCdEnhnlliy8UkdgxPT3FpgU8dP6UaYBqIHFF8dFHTqp/pI7mJX0g0TyunDWJavprG6zC9P/ZFGl28hWoCmyl7W+0ncocKATrl4onDL5IY+hZaJ/vXty05gbvFdP2LGIOyV7M12DF8y33Ta6CcIaQcQ1Wybx4bfCBqUV9WyldxG2+gMbpNwt7K4lIKp9oKvbGqFEcfRHwO53dqd3tp5+bx5oH5pPB2/0dGASptdyd92C4UM79oQRJdcLYHOSBCRGKvjV4kdg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=eahH1A9d; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=eahH1A9d;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjXXB0FVMz2xNC
	for <linux-aspeed@lists.ozlabs.org>; Mon, 07 Dec 2026 17:39:54 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796625593;
	bh=s0QO2HJoKVAofbnNKl1L2dTntQH9QGoGSXyrzA8yRiI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eahH1A9dpF1r/Wo+HCRFZflz6g1AeH5/krGj9gGTwh73vpvJS2nLidzjJu4TuJU9O
	 jLg/Pd7z8VEje/1moj38AGx1588ePciRSrNa7xT/48Oc0nBoOqb7JOEJMiJjZtJsuS
	 RZAgB7AbfkKdePKH8w2cfkgdpQrrnB8EsW1SpLrzXh6qERwJpbtV8G0BkvHvDjDGj5
	 PXkRqMIqk1QEM1rY9eOxSiKuCER9Dmfz6AzhW9U8MHKeX722FhEf4tE1AeJ47z1lEj
	 oqJ7oRJj+74EJF7s+phJdwKdHWosuJ+bJG4fr+QT56/Q+V0k3NlHcOyeE9vObYXf5q
	 SIn5Qnwn/EqYg==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 0027960349;
	Mon,  7 Dec 2026 14:39:52 +0800 (AWST)
Message-ID: <35fd977cd009eca0541c077dda6fa7414513b574.camel@codeconstruct.com.au>
Subject: Re: [PATCH v2 2/5] ARM: dts: aspeed: ventura2: Add ADS1015 ADC
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Kyle Hsieh <kylehsieh1995@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	 <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 17:09:52 +1030
In-Reply-To: <20261111-ventura2-dts-update-v2-2-bce5b5dafc1f@gmail.com>
References: <20261111-ventura2-dts-update-v2-0-bce5b5dafc1f@gmail.com>
	 <20261111-ventura2-dts-update-v2-2-bce5b5dafc1f@gmail.com>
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

On Wed, 2026-11-11 at 14:14 +0800, Kyle Hsieh wrote:
> Ventura2 has a TI ADS1015 4-channel 12-bit ADC at address 0x48 on I2C
> bus 10.

Please don't describe the details that are provided by the patch
itself. The commit message is to explain why you're making the change,
not what the change is.

>=20
> Describe the ADC so it is instantiated by the ti-ads1015 driver.

Please don't discuss drivers in devicetree patches.

This commit message doesn't explain why this ADC is necessary in the
system. Please fix.

Andrew

>=20
> Signed-off-by: Kyle Hsieh <kylehsieh1995@gmail.com>
> ---
> =C2=A0arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.dts | 7
> +++++++
> =C2=A01 file changed, 7 insertions(+)
>=20
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-
> ventura2.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-
> ventura2.dts
> index 50e652cc37a1..21c40dd4bb84 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.dts
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.dts
> @@ -2405,6 +2405,13 @@ power-monitor@44 {
> =C2=A0		shunt-resistor-micro-ohms =3D <500>;
> =C2=A0	};
> =C2=A0
> +	adc@48 {
> +		compatible =3D "ti,ads1015";
> +		reg =3D <0x48>;
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +	};
> +
> =C2=A0	gpio@64 {
> =C2=A0		compatible =3D "nxp,pca9555";
> =C2=A0		reg =3D <0x64>;

