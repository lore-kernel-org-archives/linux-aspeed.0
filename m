Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9D1606A32D
	for <linux-aspeed@archiver.kernel.org>; Tue,  8 Dec 2026 06:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=CG0++QMl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk8MH53BGz2yDD;
	Tue, 08 Dec 2026 17:34:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796711659;
	cv=none; b=Y9cIeGJFTGfId82fmVwucJ7vEfsTiixoCcvpJOSHY3P4LbeWXtH9OVfbzM6vfaTDfeQz6jAyWtMU1T9R0i29iVDV34dLDIn4t2PAjUDhsFk55dYgU3V4GpMakpnWydFHCbG4rPaSLA0QzsXC6OZNSoyhzRs1jfUNfNJto/vvz8w1EQ8gl4SPKld6+5dLG4Cztrmxkavn9RMMTSejiwwmzdyOdtV4Nf+dgtUsybq060cBfF1nfT4ZLqMrHi9aU/GVRjD5eCJZEIDlF3Yf8k4wiqP8k/utK/NDDCrCO9pgqI2+pNb5JYDcF4qszrhSZ/SnfER5zVcQzLItTpnejtkVBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796711659; c=relaxed/relaxed;
	bh=v5riitbomrNesP2/6wuaZDsGShryCfN0vCOsa23Iahg=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=CW4CWtf/rCE11EWx8S69KnOn6sey52h8QE+rrMLWKqqCiMvsIElnFBkL0ThxZk3TZCjVEXX56+C2u4OxwUOUU1zlM/viDH6AJmk5o01Gh4UVs9DbbwEuNWHKdyh33tgIKIbxpFROu/vbNJRq60YQzqq/vHLCKJ2VfubrqdWYlxeTTiJmoSktoEPt0ghg9IUEbYz30N5M11H1WXTtcBtXWcQ+HbA7iPyi11Tcoe6514xIBJawpg4E/N4wTE6fgbAeYApXPk4Y8EXooEsc1HuyWMahBRh27t7RXVvZQqcCCXiRofLq38QK6GFk77fcWL9DRGapScSTL6rQeZTsB1rD5Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=CG0++QMl; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=CG0++QMl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk8MH1vWgz2y2B
	for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 17:34:19 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796711658;
	bh=v5riitbomrNesP2/6wuaZDsGShryCfN0vCOsa23Iahg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CG0++QMlBxAH6j8P3/KiHgJXw7Xc+43mpDIZfBFumZDna1TXX4THhfEpV6ZXbj1CD
	 je90UWDH2qRvEEzv9k6aVCRKJUkFVQizVo8sVC+eul5mJjFeW/ys4Sm/SJJAhboDAS
	 0vmOZAMnAq85SwstPJvImqIGvnwnLg/5o6T4U7Qzmz1g9J943mTu1819nwEdOmFj+z
	 YftvIjGQ8hnAb0eIQ1te/ChJMOIWgfn10LisDM7sbJMBcJHAUgDnKgT04cLh0GCzPQ
	 VemYBPUSFCDvHyFV7xge4g2K39cO4+SsDdYhDyI7ZSK+/0mNpA8uYPSyZDiDgyEWXQ
	 Za91Pv7HJj+EA==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 7E2F0601B3;
	Tue,  8 Dec 2026 14:34:17 +0800 (AWST)
Message-ID: <4bfc55e55aaa4bfc231cd544e85f49ed2f11a58d.camel@codeconstruct.com.au>
Subject: Re: [PATCH v10 13/16] ARM: dts: aspeed: anacapa: Remove LTC4287
 power monitors
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Colin Huang <u8813345@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	 <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	colin.huang2@amd.com, Carl Lee <carl.lee@amd.com>
Date: Tue, 08 Dec 2026 17:04:16 +1030
In-Reply-To: <20261029-anacapa-devlop-phase-devicetree-v10-13-26ee3cf9d9d0@gmail.com>
References: 
	<20261029-anacapa-devlop-phase-devicetree-v10-0-26ee3cf9d9d0@gmail.com>
	 <20261029-anacapa-devlop-phase-devicetree-v10-13-26ee3cf9d9d0@gmail.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,TVD_SUBJ_WIPE_DEBT,WEIRD_QUOTING autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-10-29 at 21:38 +0800, Colin Huang wrote:
> From: Carl Lee <carl.lee@amd.com>
>=20
> The LTC4287 power-monitor nodes in the Anacapa DTS overlap I2C
> addresses used by other devices on the same buses.

This needs elaboration. Why were they added to the devicetree then? Is
this another problem of variation between hardware revisions?=20

Andrew

>=20
> Keeping these nodes may cause incorrect probing/binding attempts.
> Remove them to avoid address conflicts.
>=20
> Signed-off-by: Carl Lee <carl.lee@amd.com>
> ---
> =C2=A0.../aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi=C2=A0=C2=A0 | 42 -=
-----------
> ----------
> =C2=A01 file changed, 42 deletions(-)
>=20
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-
> evt2.dtsi b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-
> evt2.dtsi
> index f546a7b5786a..5c0d874fa24a 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi
> @@ -83,30 +83,6 @@ gpio@24 {
> =C2=A0					"RPDB_FAN7_PRSNT_N_R",
> "RPDB_FAN8_PRSNT_N_R",
> =C2=A0					"", "";
> =C2=A0			};
> -
> -			power-monitor@42 {
> -				compatible =3D "lltc,ltc4287";
> -				reg =3D <0x42>;
> -				shunt-resistor-micro-ohms =3D <150>;
> -			};
> -
> -			power-monitor@43 {
> -				compatible =3D "lltc,ltc4287";
> -				reg =3D <0x43>;
> -				shunt-resistor-micro-ohms =3D <150>;
> -			};
> -
> -			power-monitor@44 {
> -				compatible =3D "lltc,ltc4287";
> -				reg =3D <0x44>;
> -				shunt-resistor-micro-ohms =3D <250>;
> -			};
> -
> -			power-monitor@45 {
> -				compatible =3D "lltc,ltc4287";
> -				reg =3D <0x45>;
> -				shunt-resistor-micro-ohms =3D <250>;
> -			};
> =C2=A0		};
> =C2=A0
> =C2=A0		i2c@1 {
> @@ -177,24 +153,6 @@ gpio@24 {
> =C2=A0					"","",
> =C2=A0					"","";
> =C2=A0			};
> -
> -			power-monitor@40 {
> -				compatible =3D "lltc,ltc4287";
> -				reg =3D <0x40>;
> -				shunt-resistor-micro-ohms =3D <150>;
> -			};
> -
> -			power-monitor@41 {
> -				compatible =3D "lltc,ltc4287";
> -				reg =3D <0x41>;
> -				shunt-resistor-micro-ohms =3D <150>;
> -			};
> -
> -			power-monitor@45 {
> -				compatible =3D "lltc,ltc4287";
> -				reg =3D <0x45>;
> -				shunt-resistor-micro-ohms =3D <250>;
> -			};
> =C2=A0		};
> =C2=A0	};
> =C2=A0};

