Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A4F6606A31D
	for <linux-aspeed@archiver.kernel.org>; Mon,  7 Dec 2026 23:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2zs7OJf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjyJg1dkvz2y89;
	Tue, 08 Dec 2026 10:01:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796669235;
	cv=none; b=TLSE5GD/mXryiExcO8Qu7uUDVGejTxS6Ed0TRutmR8isXhuIS0F5sLFVuR09tl22oXrgiNmGhc8cqxgHS30XBrlSkYoMfIDDDrbbxdOrHfkjD752iGVdpghrRhqyM0+4CrLCpbzMuL6RZTJ1pNSMOLV8wBG1nFlfTf5T/cyjEXXrzmmGcRon54Ebw6hpJh3zlvMWKfPEuH8ZSqbWfWgqveWDbJl2v7hulMnideDseEFslo3Iw13AI3tCMvCe5+AKtQPEtqCu4+iwMnoGkWiMDzkz6Z5pkGxZ1/9CFr2BuH0DaU3gQtrF+2u33tRVtOsv1HUEw7NpU0GTaiY1tY/TJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796669235; c=relaxed/relaxed;
	bh=UN45o0xyDy34gK10nFO2IwIbJWUF/dN4PxC49v48WD0=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=GZ0wEg/kAV/Fw7et2R2kkruoVtQZyHtFeSc4pqA32AsY0YKcRoTpAloH2mwj3/YpAsI1HWK21cTGR/HlaKNaP9J4tHzZg+H+MroGriLvYH9ov4gOQpjyFEY3Pae0m0BpR33BboqbUmhHths94Q+jPqHQAZTcAmf3I5TjY8SrKbagL02OBIl8U5axIsNL09BX114zIDolWgvL3o3JF8r4G3pUWxOPEDFi4EDUWgKk6jsNH6+6LRcfdTQDNuhiYWSjwN1Y52ZUzAeauf67VBJte9dVCyyDvYn1fDS6ov+MfFPomdEhtls7JthzxlSNtkLXO1PFdOHx7Ozjipn60bcfzg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2zs7OJf; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=rafael@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2zs7OJf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=rafael@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjrgR1PcYz2xlh
	for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 05:47:15 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 877F345541
	for <linux-aspeed@lists.ozlabs.org>; Mon,  7 Dec 2026 18:47:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F2301F0093B
	for <linux-aspeed@lists.ozlabs.org>; Mon,  7 Dec 2026 18:47:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669232;
	bh=UN45o0xyDy34gK10nFO2IwIbJWUF/dN4PxC49v48WD0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=a2zs7OJf5YPa54xtnyUL8srcUG102X/93zX3uhQcD8GmSoo8cDbZA2GjICYcUiekS
	 aosClhkQgLqbFeP1vIKzMs2g7/iX5vga0LUUOScq9CuasbTlmWFhsDxT2t+H/13faY
	 dgMKhbnfofNMHYM9JRGOUo3DoePCJzPpRD0lRTO37XvWlvVkk1H7RrwOgX5cYultxK
	 9Fw5B6Ju5pxPQab2bMo4lRjT7Qhq6Qfp2TQDVORbvg5DFRr/sTR26/Prigcu387ZLs
	 1ZkzlytBUSVy1g7OhVwSlmffebqtdYLyQpvJAulo2ZpJOvRPYuvVZbKhW1s2c+bxvS
	 /i1WNtYrFVskQ==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso2660065e87.0
        for <linux-aspeed@lists.ozlabs.org>; Mon, 07 Dec 2026 10:47:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHqpgfdkwUbp3nHyVqSD2swwMn1tDblSs563n9MZ5+yQBrkiqCmkn/iNz9Z54lBSy9DUPxgcrTvEU0cWZ8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHSIaE7nY3zgcg9flq/o7nPgTzJNUpKAMP0LPPRZCW4TluEQleN
	N1xloDtEE7TMFqsBsfv1vsKGBhWA2934TPEWeRy+dvEFFFqggUet+q8PnYdww7r/cLM9lj9c/62
	dCdRB9tiWvGEb64rrnRz+TIBTzdEQTfA=
X-Received: by 2002:a05:6512:15a7:b0:5c1:ace3:1313 with SMTP id
 2adb3069b0e04-5c386178643mr3023903e87.29.1796669230819; Mon, 07 Dec 2026
 10:47:10 -0800 (PST)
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
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-1-c6e928b44ea4@oss.qualcomm.com>
 <axbjbUXrdCii_0qs@ashevche-desk.local> <2df09fd4-179f-405c-b3fd-6471978ee0b9@oss.qualcomm.com>
In-Reply-To: <2df09fd4-179f-405c-b3fd-6471978ee0b9@oss.qualcomm.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 7 Dec 2026 19:46:56 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0iuT49rHcgb_CqJD2tDJXQMFhJ62gkkWKfcBO-pz9af3Q@mail.gmail.com>
X-Gm-Features: Aa3M54o4LMx7ZrJuf-ZsiKW5PvZHGJDSprci4vb_mOzfdRkc1TnXZ-Qwzfvw7Jc
Message-ID: <CAJZ5v0iuT49rHcgb_CqJD2tDJXQMFhJ62gkkWKfcBO-pz9af3Q@mail.gmail.com>
Subject: Re: [PATCH RFT 01/19] ACPI: LPSS: Pass struct device * in clock registration
To: johannes.goede@oss.qualcomm.com, Konrad Dybcio <konradybcio@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Tan Siewert <tan.siewert@9elements.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Taichi Sugaya <sugaya.taichi@socionext.com>, 
	Takao Orito <orito.takao@socionext.com>, =?UTF-8?Q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>, 
	Andrew Lunn <andrew@lunn.ch>, Gregory Clement <gregory.clement@bootlin.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Abel Vesa <abelvesa@kernel.org>, 
	Peng Fan <peng.fan@nxp.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
	Martin Tuma <martin.tuma@digiteqautomotive.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Lee Jones <lee@kernel.org>, Jiawen Wu <jiawenwu@trustnetic.com>, 
	Mengyuan Lou <mengyuanlou@net-swift.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Linus Walleij <linusw@kernel.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Chanwoo Choi <cw00.choi@samsung.com>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>, linux-acpi@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
	linux-media@vger.kernel.org, mfd@lists.linux.dev, netdev@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 7:44=E2=80=AFPM <johannes.goede@oss.qualcomm.com> wr=
ote:
>
> Hi,
>
> On 7-Dec-26 17:48, Andy Shevchenko wrote:
> > On Mon, Dec 07, 2026 at 05:40:38PM +0100, Konrad Dybcio wrote:
> >>
> >> Clock registration functions allow the clocks to be associated with
> >> their provider, e.g. to track their runtime PM state. Pass the nearby
> >> struct device ptr to enable that.
> >
> > ...
> >
> >> static int register_device_clock(struct acpi_device *adev,
> >
> >>      prv_base =3D pdata->mmio_base + dev_desc->prv_offset;
> >>
> >>      if (pdata->fixed_clk_rate) {
> >> -            clk =3D clk_register_fixed_rate(NULL, devname, parent, 0,
> >> +            clk =3D clk_register_fixed_rate(&adev->dev, devname, pare=
nt, 0,
> >>                                            pdata->fixed_clk_rate);
> >>              goto out;
> >
> > I'm not sure about this. I think for pure ACPI device we must have a pl=
atform
> > device as physical representation. ACPI device per se nowadays has to b=
e
> > considered only as a virtual companion. Rafael will correct me, if I'm =
wrong.
>
> I believe you are correct. acpi_device-s really are firmware nodes which =
are
> also a device for mostly historical reasons, but acpi_device-s should not
> be used as parent-devices since they are really firmware nodes only.

Right, thanks!

