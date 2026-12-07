Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B29E606A31D
	for <linux-aspeed@archiver.kernel.org>; Mon,  7 Dec 2026 06:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Ui6C97Dx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjXV60SHkz2xlh;
	Mon, 07 Dec 2026 17:38:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796625485;
	cv=none; b=mMpNbeCsioWRJiniF6jNge3gvggqKPoZiKpZwMFWIdw/36duR79V7093+ayFeTJPGn1YyzVUR7+nVmVIFKHmmjjc1aynShl4TrbU6NxIt5kzzYhPS06j0lqZdEQDqB4I8Pd7SMmHRz0QrTGtuVTz6jxACThw9r/eHDBgkPFbKNFQmNmSs22X0uSQgyRSzz2KAFMzMuvs1zs22YyNmYzvHw9+wolqY47EJBuIrl6Psl118YP0BO6fZ4IVhicFNg2ku+VtVq9mLjII38QFNIkHFJB2plWTT5TULRIJfnKmR/uecgBdv6J7IaDIYqsvK+6TmQZs0oKQPXMk8VrKqeGRdg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796625485; c=relaxed/relaxed;
	bh=qfJwCxbllJm3a9a4CoznBP2yzvjcX3ZhwMg5dZzDdoU=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=edHqKR8QXC90Z61Q0BVK4YP3r1IEoqZG6h2sTE5t4/gc7slUB+pKV4wc2l40Onuw9FqpRclHk6LOR/bzvReJ5hbzIfsFIByYp6zR5IG8K84H854J2kZjL/Thr07KiXNzpiEOdoxJbU8oVgwpqe1WZQWYfy/96wweeR3nNKXZfwKDC4vmyKpu6Do023dkcpIaXuqzaYwo5uO6u/ztXrMxzVYb2IG+Kr8uHcvfNJC69EsTb+oFoaZHn3djEsdkZHw3SaHqTntZ3HwiNmtdnIM4VwTQ1xgB48iwrnEXRT3VSFqOISZvnB3myYiIL/GidsV5qqFILBVmYlq1gNYKhcha0Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Ui6C97Dx; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Ui6C97Dx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjXV52HvPz2xNC
	for <linux-aspeed@lists.ozlabs.org>; Mon, 07 Dec 2026 17:38:05 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796625484;
	bh=qfJwCxbllJm3a9a4CoznBP2yzvjcX3ZhwMg5dZzDdoU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ui6C97DxciT77AG/bj9wkC7NStttxM8SGpo2lJwDh29GWUwoYCegD7jaFS8IuX95P
	 Khtmrp84gFf1B57+qUNmqwN9X7Irkga/1pmMNRllDBnQIm7TaK/hgaUIQ36WURBVsf
	 enShl85PLuP4wqF6jUXnUQQxpzVgN7U29PYS5SgfZ3oQykoykSz8z9/gy+Gw7HSbNx
	 uCztBHVs/ht1z/USZjrfXfDra/zgdRL9FDTPs2BxSS+9duSo0D2eeZN2CZUia6Scu8
	 M5z0h/IHb181e7qhGkysudk9rthS3AjFO1kXzELqMRcx6ARZ3RiYDt1HNVBZIN0qlU
	 gmOgQWJJK+U0A==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 5ED8C60349;
	Mon,  7 Dec 2026 14:38:04 +0800 (AWST)
Message-ID: <06aea385832944faf0966e5f1c57185d0f46bb5e.camel@codeconstruct.com.au>
Subject: Re: [PATCH v2 1/5] ARM: dts: aspeed: ventura2: Add LTC2305 ADCs
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Kyle Hsieh <kylehsieh1995@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	 <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 17:08:04 +1030
In-Reply-To: <20261111-ventura2-dts-update-v2-1-bce5b5dafc1f@gmail.com>
References: <20261111-ventura2-dts-update-v2-0-bce5b5dafc1f@gmail.com>
	 <20261111-ventura2-dts-update-v2-1-bce5b5dafc1f@gmail.com>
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

Hi Kyle,

On Wed, 2026-11-11 at 14:14 +0800, Kyle Hsieh wrote:
> Ventura2 has three LTC2305 2-channel 12-bit ADCs: one behind channel 2
> of the PCA9548 mux on I2C bus 0, and two on I2C bus 3 at addresses
> 0x08 and 0x09.=C2=A0
>=20

In the future we could do without this detail, as that's what's
described by the devicetree now.

> The bus 3 ADCs read the valve voltages.

This helps explain the motivation for the patch. Thanks.

>=20
> Describe the ADCs and expose the bus 3 channels through iio-hwmon so
> the voltages are reported as hwmon sensors.

That's a Linux-specific detail. Please keep descriptions to the
hardware.

I will remove this when applying it.

Andrew

>=20
> The ADCs use their internal 4.096V reference, so no vref-supply is
> described.
>=20
> Signed-off-by: Kyle Hsieh <kylehsieh1995@gmail.com>
> ---
> =C2=A0.../dts/aspeed/aspeed-bmc-facebook-ventura2.dts=C2=A0=C2=A0=C2=A0=
=C2=A0 | 21 ++++++++++++++++++++-
> =C2=A01 file changed, 20 insertions(+), 1 deletion(-)
>=20
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.dts b/=
arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.dts
> index f3dbdece3076..50e652cc37a1 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.dts
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.dts
> @@ -190,7 +190,8 @@ iio-hwmon {
> =C2=A0		io-channels =3D
> =C2=A0			<&adc0 0>, <&adc0 1>, <&adc0 2>, <&adc0 3>,
> =C2=A0			<&adc0 4>, <&adc0 5>, <&adc0 6>, <&adc0 7>,
> -			<&adc1 2>;
> +			<&adc1 2>,
> +			<&adc_op_fb1 0>, <&adc_op_fb1 1>, <&adc_op_fb2 0>;
> =C2=A0	};
> =C2=A0
> =C2=A0	leds {
> @@ -392,6 +393,12 @@ i2c0mux0ch2: i2c@2 {
> =C2=A0			reg =3D <2>;
> =C2=A0			#address-cells =3D <1>;
> =C2=A0			#size-cells =3D <0>;
> +
> +			adc@8 {
> +				compatible =3D "lltc,ltc2305";
> +				reg =3D <0x08>;
> +				#io-channel-cells =3D <1>;
> +			};
> =C2=A0		};
> =C2=A0
> =C2=A0		i2c0mux0ch3: i2c@3 {
> @@ -583,6 +590,18 @@ &i2c3 {
> =C2=A0
> =C2=A0	status =3D "okay";
> =C2=A0
> +	adc_op_fb1: adc@8 {
> +		compatible =3D "lltc,ltc2305";
> +		reg =3D <0x08>;
> +		#io-channel-cells =3D <1>;
> +	};
> +
> +	adc_op_fb2: adc@9 {
> +		compatible =3D "lltc,ltc2305";
> +		reg =3D <0x09>;
> +		#io-channel-cells =3D <1>;
> +	};
> +
> =C2=A0	dac@c {
> =C2=A0		compatible =3D "adi,ad5612";
> =C2=A0		reg =3D <0x0c>;

