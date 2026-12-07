Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304EE606A33A
	for <linux-aspeed@archiver.kernel.org>; Mon,  7 Dec 2026 17:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BjZxvmew
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjpP15Wrzz2y2T;
	Tue, 08 Dec 2026 04:04:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796663077;
	cv=none; b=EFKpuOcjAk/6nBOKHzlP8U+4dO6zFVvttK7ZK9jcwcYVmJCAJTNlx99RswEPCtxwYVqdMQMVmGokS4W7zzFcvZgLDyZgaJWXQSICLL2+E6uDPMFpYV6dyxqSPCwYBn8JOgFmisJiXt8zz7gTir0b/j95lxeDyet3aY2EHX1EH3OVGpYPDU6bFXAjpJNkj9wyjfCcuKeLRCNDtHhyQ32/btQHspOj+Brp9IvhzP3i/ZK/IPALME2SJeEG9E30pOhT2ABh3UO/v+EOPjW4YXQ+QzCn/zYLOqINtnluvBKzGJaa4MYSZnAF9DQlOZrQhOM4twGOrFAOgIYFEqScCx+1pw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796663077; c=relaxed/relaxed;
	bh=iA3gmD2VZX2GOayfNdKujTaqrBXKInNojvXWNH2EqP0=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=nnOOZsm/Pg1s31QL5vN8SyvV4Hw1j57gjJHbO2NU3UrovSrwSksAEiRGGOp1EePdQbrD8BWWJY0MAnqhGwhBXoOXjL8VDt3Hwdgeosb32wVaZkz8D74S6+458A6PWuCprGqe0mdp4I/hPo3y7hcEdXdqgOyg+dwPawXldc0FapZtkow3rV+o335ZxM8mbOfKuz3EMV2JahJwqsZUWe4g1YxcFg4T29TA0R9RfAh6iaVHOvzqjIS7+p0bxYfr/0sB0/zwML8KrH1P3gK0v5rwxDXCEI2uZxrR9mOniuazGW5iaY7NAYY9sX9xYq0WjFX1NWUOwjCkce5UVrqntxFZ0A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BjZxvmew; dkim-atps=neutral; spf=pass (client-ip=192.198.163.18; helo=mgamail.intel.com; envelope-from=andriy.shevchenko@linux.intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BjZxvmew;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.intel.com (client-ip=192.198.163.18; helo=mgamail.intel.com; envelope-from=andriy.shevchenko@linux.intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjpNz0ClNz2xSS
	for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 04:04:33 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796663075; x=1828199075;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=iA3gmD2VZX2GOayfNdKujTaqrBXKInNojvXWNH2EqP0=;
  b=BjZxvmewOKrF3vJ0g3zp8K+rlqGSdyv9D3Q6bWm6h5UBRPvq3Fu+h65p
   grU12GiZZRnjxTnu6LNnSBgzIXjySxai/nYmeWZA+PbDU9MUMPX3pbXre
   G0EC7mB//FOK8gegj316vxluOiDoOHNmHq4JcO5SGHKO9KZxaNM5DvGPs
   MqGN4EXo7g5aUzYJc4hc9TG4TX4odEKPlkNhaHLfLJ+On3IJvBibwOcsN
   ce2AT+8OZBdirMU5RvAEVK6MmS+duRGRnwxyqvBjdFHaHOTgujPIKrPS/
   soLrNjzA8gGst0RY1/Z0kOuD0maJska//2sYDyXIcqu1u1WT8IhXOzVwl
   w==;
X-CSE-ConnectionGUID: lfy2Wi9KSxeMUXqkOdyUWg==
X-CSE-MsgGUID: qqPwBN4bTn+a2Fp8DLZ4SA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5587242"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5587242"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 09:04:30 -0800
X-CSE-ConnectionGUID: NfqFSi6kTQC/tRPKcqbcGQ==
X-CSE-MsgGUID: MVyeJrdgR1ChdIW+ElPIHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14855967"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 09:04:17 -0800
Date: Mon, 7 Dec 2026 19:04:15 +0200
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
Subject: Re: [PATCH RFT 13/19] mfd: intel-lpss: Pass struct device * in clock
 registration
Message-ID: <axbnD3-T2KRrQ0m6@ashevche-desk.local>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-13-c6e928b44ea4@oss.qualcomm.com>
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
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-13-c6e928b44ea4@oss.qualcomm.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 05:40:50PM +0100, Konrad Dybcio wrote:
> 
> Clock registration functions allow the clocks to be associated with
> their provider, e.g. to track their runtime PM state. Pass the nearby
> struct device ptr to enable that.

lpss->dev is physical device, so this looks correct to me.
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko



