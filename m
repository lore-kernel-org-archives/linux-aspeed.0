Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE5F606A333
	for <linux-aspeed@archiver.kernel.org>; Mon,  7 Dec 2026 16:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i+3TCNYr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjp396MtNz2y2T;
	Tue, 08 Dec 2026 03:49:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796662149;
	cv=none; b=ctNRnfcWDyRuyTrFFQm9xjRewiiH28LHarxqGddbhdGzo3tT/bv6tmMxbQ8B9cjDW3rK4ZCgMnQ95rjW5QMcKJu4oeGi2ac3edbET+EeOX0rlvsdkBosG4CznOUWnisSFB45KUmdoPxypKYyjkX6SxgChZKKHRF12kuCy3paUX7EJmq6Or3t7CAk7DMZQ23M/1Mc1nrgQ02b3MVtac5SUSaOBauIFvbMgf36cESeRbDDKPxqNyKjREhXfz6PhCEJg43lhIwNhUOI5hTXNP3fXm3GQQqYw0q5JtJupROG6qW6Wjl1q7OKkTBdepkPldgeEoSRbvtR+YubS8jWH3Rdbw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796662149; c=relaxed/relaxed;
	bh=KzW95p0IX7orz8VdDClz244M96RThrlFl6LuMKN6r64=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=GLvXoyHdPL1/4r6//8POnOlg/59PXLEO45GQojLlrir9UvkcXH353Iq4zv51byMgtSdzI6ahhK4V9gIIBM0QefLmfVfN//otFVsV4uqrDIbtxInDU9EP2tozU5g7wke6DiWxMWE+des8EKmDqO6I6CHSdNHR1eK6Z345db3SfsD9EPjXqq6zzn6MwIl7ugd0oOms4omR8853kKuhnkceQcFTpXjs3SGxTafTMnoDd1v9BsclFPtUMMMKtayI6sRuC4/kcTo9wexydvLuHIACcBBuR8W+isD9xadgmuU02Cc36MELWckZl/6IyecdSvrGuAC1FrGeVvueqMHwCUBeoQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i+3TCNYr; dkim-atps=neutral; spf=pass (client-ip=198.175.65.20; helo=mgamail.intel.com; envelope-from=andriy.shevchenko@linux.intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i+3TCNYr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.intel.com (client-ip=198.175.65.20; helo=mgamail.intel.com; envelope-from=andriy.shevchenko@linux.intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjp3721ZVz2xSS
	for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 03:49:05 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796662147; x=1828198147;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=KzW95p0IX7orz8VdDClz244M96RThrlFl6LuMKN6r64=;
  b=i+3TCNYr0wbt2pL9tOizo9q2bhvglWx7hbS8kkP8n8+/jtuGXKzU23Uk
   erOzA+pAazdhc8a8m8DLHP+c3EVdpfxoqBNrWnBGrFNLuFKFqqx5mOGZ7
   C2qm+tX6I8T6Eb2oZryGrr9L2KFXAa6Ud8RflVGQRBK7BS+YcIpwlUGYJ
   auOEAhxjtgfME1x9UwudJ91YY/Bh069PHLO4D78ff5O5/5chhgT4o9M0j
   GcEqS5yH0mL9y+O/QOu4yv7obTXI/4AvHn1cRObh5wPOAeQt378dX/Jnw
   DTS4L/a6W6DwXFLqt9KuNkiLjRLyRCVb3pFIE6xOAu/w+oE0wDnOo+JXg
   Q==;
X-CSE-ConnectionGUID: g7ZsFvA4SlaSkH/g6HqMHA==
X-CSE-MsgGUID: OYTx0aBpQgGbaHv8c4nlSA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5624799"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5624799"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:49:02 -0800
X-CSE-ConnectionGUID: fzha0cfxRBuArqeyE/hIbw==
X-CSE-MsgGUID: 3Q6r3KmMTmGyi6Z4JwO7Gg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15265515"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:48:47 -0800
Date: Mon, 7 Dec 2026 18:48:45 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Konrad Dybcio <konradybcio@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
	Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Taichi Sugaya <sugaya.taichi@socionext.com>,
	Takao Orito <orito.takao@socionext.com>,
	Duje =?utf-8?Q?Mihanovi=C4=87?= <duje@dujemihanovic.xyz>,
	Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
	Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Martin Tuma <martin.tuma@digiteqautomotive.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Lee Jones <lee@kernel.org>, Jiawen Wu <jiawenwu@trustnetic.com>,
	Mengyuan Lou <mengyuanlou@net-swift.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Linus Walleij <linusw@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>,
	linux-acpi@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	imx@lists.linux.dev, linux-media@vger.kernel.org,
	mfd@lists.linux.dev, netdev@vger.kernel.org,
	linux-gpio@vger.kernel.org, linux-tegra@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH RFT 01/19] ACPI: LPSS: Pass struct device * in clock
 registration
Message-ID: <axbjbUXrdCii_0qs@ashevche-desk.local>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-1-c6e928b44ea4@oss.qualcomm.com>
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
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-1-c6e928b44ea4@oss.qualcomm.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 05:40:38PM +0100, Konrad Dybcio wrote:
> 
> Clock registration functions allow the clocks to be associated with
> their provider, e.g. to track their runtime PM state. Pass the nearby
> struct device ptr to enable that.

...

> static int register_device_clock(struct acpi_device *adev,

>  	prv_base = pdata->mmio_base + dev_desc->prv_offset;
>  
>  	if (pdata->fixed_clk_rate) {
> -		clk = clk_register_fixed_rate(NULL, devname, parent, 0,
> +		clk = clk_register_fixed_rate(&adev->dev, devname, parent, 0,
>  					      pdata->fixed_clk_rate);
>  		goto out;

I'm not sure about this. I think for pure ACPI device we must have a platform
device as physical representation. ACPI device per se nowadays has to be
considered only as a virtual companion. Rafael will correct me, if I'm wrong.

>  	}

...

Ditto for the rest of similar changes.

-- 
With Best Regards,
Andy Shevchenko



