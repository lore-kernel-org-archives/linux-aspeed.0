Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B33606A31D
	for <linux-aspeed@archiver.kernel.org>; Thu, 10 Dec 2026 21:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5E7qEZO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jllpK6f1Mz2xgv;
	Fri, 11 Dec 2026 08:14:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796937289;
	cv=none; b=FrFSO3M55BZ8kmPmQwgwT4rlm2Nzm5mwSLgW6nMrIkZfzcEwlqH6Fb/YAMvBlwZ47K0OAEAEjRxcSdCqqzYHIclwDFlyPTkRg8TnKygOvEtjJiRGR1mam9sNM+QdZ16195pP+dIX0IggZUCnRT40fKpPpR8POdJ1leZEBRsskPaq3nZy2Y1GeKo8YZh3PXrHDGzw7qFh+EivNvc/YoyG5BppVeg+NnFMxvgW5/ssQVY9LLlV/9Uw7kGl7+8UIcFlldmbmSrChA5fUAyYmA2UY7DCDIpJeD9u0c9bKFx8NBW3rfxWRvD/WRu1kZ4T3B0QSG0UhV3ORoctvzN6nHJIrA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796937289; c=relaxed/relaxed;
	bh=K1Govr0e/gsJxmXml7XjKJpf/ZDBiMD2ZJO1/d+MSiw=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=F/z7TxKQtBqL9WNut5FMPS1XXtOU9btkMo1ohthd1EhyzdPeoUESeQiow31f42qN7kG4K73kGjDvULbi8IGupVJ1jNI0PczdIjMTmZ9TJWv5/8bFOGxHQdT1fXM1bUTeP3m+EBBsT6nzWiRMNArA1hynXbxKIoab++TgvltXZ3A714ByFXqYOuJMG/DzdRhW18Df8JHgyEinqUkiPrUJdGG+34G36CG62KEivSsZpE/gySce7XPIjtkUcelUboFgAmbxfpiDmCSYBOihbX62hfEsHLuItpiVzf8f48SIaiGa+Wthbdc5ee3K8zu86MhlqoTxquTvI0hBR3vh/jofHg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5E7qEZO; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=linusw@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5E7qEZO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=linusw@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jllpK0PxRz2xfK
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 08:14:49 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8665245F5B
	for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 21:14:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DB451F00A13
	for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 21:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937286;
	bh=K1Govr0e/gsJxmXml7XjKJpf/ZDBiMD2ZJO1/d+MSiw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=E5E7qEZOmtErzi9ESmRT+8BMcJV/OM1venfaAH9Qo2ia2xex5NLcErixtRrmeBr/U
	 epxESYqHbWG6J0ur6Z7poPXPTWhXj9bak+cr70lX4o32NguO0ZQWQiDbmSzelkXuKg
	 0fZL2ymnKkdClxwRPuuyw59y5dr1bzqSjTRxTEYUS2taT/SGxYKyt0ZwKOOl3odEWe
	 sDCqM7nyleXm55WGpbV43F4ayUaKpWmTDYGd6c85qBAJT/s+D+YydwLsvrZJLuGHFH
	 OT+1nMhXtMYhiLe/xIIN6Wg+six3NceVwh1xVk5m7az8HOtX6bk4F4QVA69LYlZAQJ
	 LvL4PSmvogc5A==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so129412e87.0
        for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 13:14:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFtoACirr2BRMNUFKje6VPS3H1V/bum8MCVcTVx8safaVkPxzu9QJMVjoIvDQe1lNhYB7fkwzb2mQt2Ew0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEICceQ506ZL5KtyT0nj01Qnd4jfGcIcrRDLQHjzglDrm+PZKDY
	S1e8LZa/LZdZ/8L5Z70iEs0b039vdEFRkYEUxHpD8mlxfulk6nZO48A8jPxdTxNeZlTUyASuSar
	r7FhuzGhqaenfrG4vQioJBybp/mpRFOc=
X-Received: by 2002:a05:6512:138f:b0:5c3:a764:15e8 with SMTP id
 2adb3069b0e04-5c50551af2amr104419e87.40.1796937284452; Thu, 10 Dec 2026
 13:14:44 -0800 (PST)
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
 <20261207-topic-clk_chore_nulldev-v1-4-c6e928b44ea4@oss.qualcomm.com>
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-4-c6e928b44ea4@oss.qualcomm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:14:31 +0100
X-Gmail-Original-Message-ID: <CAD++jLmyFMq+2Y+dWqe8ArOP=UVTGLDFkq2EMaJPuqGOtrGWUA@mail.gmail.com>
X-Gm-Features: Aa3M54pwEluI035EztL5eV2cx03L0ORbzJjnXDo5mAMTZLGOKgDn5v5vLfpNON8
Message-ID: <CAD++jLmyFMq+2Y+dWqe8ArOP=UVTGLDFkq2EMaJPuqGOtrGWUA@mail.gmail.com>
Subject: Re: [PATCH RFT 04/19] clk: gemini: Pass struct device * in clock registration
To: Konrad Dybcio <konradybcio@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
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
	Mauro Carvalho Chehab <mchehab@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Lee Jones <lee@kernel.org>, Jiawen Wu <jiawenwu@trustnetic.com>, 
	Mengyuan Lou <mengyuanlou@net-swift.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 5:42=E2=80=AFPM Konrad Dybcio <konradybcio@kernel.or=
g> wrote:

> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>
> Clock registration functions allow the clocks to be associated with
> their provider, e.g. to track their runtime PM state. Pass the nearby
> struct device ptr to enable that.
>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

