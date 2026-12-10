Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA12606A325
	for <linux-aspeed@archiver.kernel.org>; Thu, 10 Dec 2026 00:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=GpKdQz4E
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlDLv1SJVz2xwN;
	Thu, 10 Dec 2026 11:37:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796863063;
	cv=none; b=fuNwwcoWgBd3Ztb5FRUUIf+4ZLgE1RmfQOtr5dEjiMRbekdNNEIwXHfQRm2wacLu4inFeqJ7mpTINPM84qWfkmAzXJby1MysvfHO3k/oukEjeYZABbigqjVRybjGm6Xg0aaGW6oxH4fls3TYEPuO3tg3W93nvpZRc43YtmzBsnMoG9cS2B/DNRd8nPAeVPwzRfN/XNz/2KhHah6+xLUPOOjkYZACfleNzPDzQfOn3du7XUqfAINBQTGXFQpFFytKvfGSV+8PtO92j/pw8YfLYjwZ+TBptvWaiY6Z49NTShfdFTaJkB2RoGZvKKD0VLWDdtbP7XmCSKIQKUDx36+8iw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796863063; c=relaxed/relaxed;
	bh=JLsW0n3A0EKEFS8FCTMpeYrEn06a7kbAK0P6mF/SFjk=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=NIaIvor7GHlvOtNnWwE/MzQoQw3LyLIirIZIFhMrdUUbcT2SD5hRiUuz78ioH4Zg1T15QtmMZLVZAdu5GsP4D+X8EPojXfZ7eX7+mjZcNf3+7sN/hX+p2JgMmPL5bdW/wULEP3WLEzxDmtuQisq2czQftp8rCS0pFjYiZilNK9Fh5zyqG40L6SZuXvGnRI+KmsehKRmnKwRTuPHx5Zrt6/nWUozGUJDboYnXTYnKp5xceXzpJkNzPmp0ynpHUuzIq8qzT+ya+NuL5qqt0YE9mmX3KUoI4nXEwsvtoAAFNCfP9rlh2yYW3xXAG7Zsy/jPpSPYRJ49pR0jHryD3PLLQg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=GpKdQz4E; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=GpKdQz4E;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlDLt5RtKz2xnW
	for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 11:37:42 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796863062;
	bh=JLsW0n3A0EKEFS8FCTMpeYrEn06a7kbAK0P6mF/SFjk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GpKdQz4EB9zKtn9WWgakPacdHOwIbOgoGlg5okfdKkzCkrjoKcTbBVaqPvH0kIaKB
	 zUtH7OqiE/Yvhqdtw+fCJ2gwc7w0Mu97guiKP/Za4vHk5oVflBpzR0YDz6VzYv7+NY
	 x3gWSwYVti/LMYJS63ZOiRq4xrxqJEe9xYKsEIqNgA1EmNw3u08FN/Dh7GjzrNGW+k
	 zRfG176JL9+SKpO4NuPdDhaHmpLRTM2CzISJoG+8QPmWz7mWLZK6WodnpDKi2U1TF3
	 VhTkg36a35vbsY/gLrETkTkBOurJ/o0jBIGCkWz1jYM0hn6zw0aClAFtEmZnKvyhk9
	 yv05mtaJvfyIQ==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 70CF56017F;
	Thu, 10 Dec 2026 08:37:41 +0800 (AWST)
Message-ID: <cc9214efabf9b4c8b1fde7d5db79af57db2d7fc4.camel@codeconstruct.com.au>
Subject: Re: [PATCH] ARM: dts: aspeed: sanmiguel: Remove HSC nodes
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Potin Lai <potin.lai.pt@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Patrick Williams <patrick@stwcx.xyz>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, Cosmo Chou
	 <cosmo.chou@quantatw.com>, Mike Hsieh <Mike_Hsieh@quantatw.com>, Mik Lin
	 <Mik.Lin@quantatw.com>, Potin Lai <potin.lai@quantatw.com>
Date: Thu, 10 Dec 2026 11:07:41 +1030
In-Reply-To: <20260730-upstream-sanmiguel-remove-hsc-nodes-v1-1-f0308eb8a00c@gmail.com>
References: 
	<20260730-upstream-sanmiguel-remove-hsc-nodes-v1-1-f0308eb8a00c@gmail.com>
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

On Thu, 2026-07-30 at 21:11 +0800, Potin Lai wrote:
> Remove Hot-Swap Controller (HSC) power monitor nodes from the DTS.
>=20
> Due to design requirements, the HSC driver probing is moved to userspace.

Can you please elaborate on these design requirements?

> Removing these nodes from the device tree prevents kernel-level automatic
> driver probing and allows userspace to handle HSC device instantiation.
>=20
> Signed-off-by: Potin Lai <potin.lai.pt@gmail.com>
> ---
> =C2=A0.../dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts=C2=A0=C2=A0 | 44 -=
---------------------
> =C2=A01 file changed, 44 deletions(-)
>=20
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts b=
/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> index 3cc6e772cc8c..98f224d2c091 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> @@ -442,50 +442,6 @@ &i2c8 {
> =C2=A0&i2c9 {
> =C2=A0	status =3D "okay";
> =C2=A0
> -	pdb_mps_hsc1: power-monitor@10 {
> -		compatible =3D "mps,mp5926";
> -		reg =3D <0x10>;
> -	};
> -
> -	pdb_ti_hsc1: power-monitor@11 {
> -		compatible =3D "ti,lm5066i";
> -		reg =3D <0x11>;
> -		shunt-resistor-micro-ohms =3D <1000>;
> -	};
> -
> -	pdb_mps_hsc2: power-monitor@12 {
> -		compatible =3D "mps,mp5926";
> -		reg =3D <0x12>;
> -	};
> -
> -	pdb_ti_hsc2: power-monitor@13 {
> -		compatible =3D "ti,lm5066i";
> -		reg =3D <0x13>;
> -		shunt-resistor-micro-ohms =3D <321>;
> -	};
> -
> -	pdb_mps_hsc3: power-monitor@14 {
> -		compatible =3D "mps,mp5926";
> -		reg =3D <0x14>;
> -	};
> -
> -	pdb_ti_hsc3: power-monitor@15 {
> -		compatible =3D "ti,lm5066i";
> -		reg =3D <0x15>;
> -		shunt-resistor-micro-ohms =3D <321>;
> -	};
> -
> -	pdb_mps_hsc4: power-monitor@16 {
> -		compatible =3D "mps,mp5926";
> -		reg =3D <0x16>;
> -	};
> -
> -	pdb_ti_hsc4: power-monitor@17 {
> -		compatible =3D "ti,lm5066i";
> -		reg =3D <0x17>;
> -		shunt-resistor-micro-ohms =3D <500>;
> -	};
> -
> =C2=A0	pdb_ioexp_20: gpio@20 {
> =C2=A0		compatible =3D "nxp,pca9555";
> =C2=A0		reg =3D <0x20>;
>=20
> ---
> base-commit: c2b9fc3f7091157518a3ac2282a0a8bc797c227a
> change-id: 20260730-upstream-sanmiguel-remove-hsc-nodes-b99c93ec0d9b
>=20
> Best regards,
> --=C2=A0=20
> Potin Lai <potin.lai.pt@gmail.com>

