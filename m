Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B08D606A338
	for <linux-aspeed@archiver.kernel.org>; Fri, 11 Dec 2026 09:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HwheDca0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jm4RB2XMWz30M6;
	Fri, 11 Dec 2026 20:44:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796982262;
	cv=none; b=F5iwk3ATOSkuggBkyLiwTJuFLBj4sI+UcME6dii2gOjG+2Ewg6fajdY86Ciwt7fdKNLg8BVrdLcY9BZxcUR5Im5ppte7y2mHhZwF439zkTgDyaOgbO+d8D32HSn+aKhKc1wExGXxBTqU4Vsg6zxK04Mx5do//IlEwZal0vY/g5OD3y1iE///M0DIDwapnF9Vvq8ofxE0vYlDFbait/FhCYepKRq4/zJgENr25OfT6f6bk36Rt3miZmCIO4GaY/g2yjUIiwbzG6vApCKWnSBLh9JkO66PZvt5cUILGBi7fyi7t3CD61KQ1fn+lFdwnR9tIt5h+u1J5pnJdaIZS/yXEw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796982262; c=relaxed/relaxed;
	bh=8WGEZtMjVSGQyYuIxjK8Pnd9YN1IOJbdPexo4pqn2D8=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=mFe9zcKnLHSmWJwkEX1HMQ8TP20EIR0qEpM+psJLAB+P0XSjLZ4EXc4YtJGjOYi1Z+b2Niv1c/Wqg6UlLhJ4hFOg6/3h9XO4e3SbaSIn1I0Z4/LuNNT/Ul74ZYg80ehYjYoFKqFMERC4facrrHVun8XKo1RSodoPi7iUx0A7fY40GYoyUQswMgXbcvl9i8SsquQC5Ow/C8Gd3fF5TqL7I6Slfm2I9sya25FTLktdZk1A8aUxAaFDiDoCYkmk53GF8OamRRi5SvCMqveS0qbX4UmUDdgGyxkgB8ueHHqxyDOYIwp/yeDpIws1GjedTybtJGOKsTB5Zu+zOk1oNypbig==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HwheDca0; dkim-atps=neutral; spf=pass (client-ip=192.198.163.12; helo=mgamail.intel.com; envelope-from=oleksandr.shulzhenko@linux.intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HwheDca0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.intel.com (client-ip=192.198.163.12; helo=mgamail.intel.com; envelope-from=oleksandr.shulzhenko@linux.intel.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 64 seconds by postgrey-1.37 at boromir; Fri, 11 Dec 2026 20:44:19 AEDT
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jm4R763J1z30Lw
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 20:44:19 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796982260; x=1828518260;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=8WGEZtMjVSGQyYuIxjK8Pnd9YN1IOJbdPexo4pqn2D8=;
  b=HwheDca0e7c9qG16IqwQK4jWi2Ro1BwYl+RHUPsWM28mPeO8S9zb4Z0T
   4bNW59IuXtSDx430Mhep4Ah5VxSbfGbk43AFzoHupTjHaH+oRYOcHLvOu
   Tvpbq0fVs4K3Is6gOirJWg4y4OKuvMFELITlGJrSmQ3lmZldlLQZArY9J
   3bEwoLTvkJ0S17b8p54P0//EOQSNp30nvmEBZHU15J2qiAF9Yj3G4Rmz7
   vAch25E/DXQOAWmhY4cKhBfO8Zdn5xoVTXKC9lwvYiAML4SVh3ecc8xYW
   tfavdoWmHc6qd5w+KTXEaMGDlYn3P+TxfVTa/c5+tkWHvIX9bN+/8fLVr
   Q==;
X-CSE-ConnectionGUID: WxowTfIqRiumRFZOYVVuEw==
X-CSE-MsgGUID: Bd7b80V9RAevOk8+Js30gA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5902329"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5902329"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 01:43:11 -0800
X-CSE-ConnectionGUID: boB8XSEhS3awSJE921u3sg==
X-CSE-MsgGUID: YmL6KvS2QSiIgLBI3bWyyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17468449"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 01:43:11 -0800
Received: from [10.94.251.118] (unknown [10.94.251.118])
	by linux.intel.com (Postfix) with ESMTP id 4EDFB20B8CD1;
	Fri, 11 Dec 2026 01:43:07 -0800 (PST)
Message-ID: <c8c02595-f61b-419d-8f71-3f540e3299ee@linux.intel.com>
Date: Fri, 11 Dec 2026 10:43:05 +0100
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 01/10] dt-bindings: i3c: Document generic bus timing
 properties
To: Billy Tsai <billy_tsai@aspeedtech.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>
Cc: tbevis@amazon.com, linux-i3c@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
References: <20261203-b4-i3c-hci-ast2700-v3-0-e8b9553560ed@aspeedtech.com>
 <20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com>
Content-Language: en-US
From: "Shulzhenko, Oleksandr" <oleksandr.shulzhenko@linux.intel.com>
In-Reply-To: <20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/2026 4:07 AM, Billy Tsai wrote:
> The push-pull and open-drain SCL periods, push-pull SDA output hold
> time, and the tCAS/tCBP periods around START and STOP conditions are
> normally derived from i3c-scl-hz, but board-level trace length,
> pull-up strength and capacitive loading can require different values
> than what that derivation produces for a given board.
>
> Document properties to override each of these independently, naming
> them after the MIPI I3C Basic Specification v1.1.1 timing parameters
> they adjust:
>
>   - i3c-pp-scl-high-period-ns, i3c-pp-scl-low-period-ns
>     tHIGH, tLOW: Table 87 (I3C Push-Pull Timing Parameters)
>
>   - i3c-od-scl-high-period-ns, i3c-od-scl-low-period-ns
>     tHIGH, tLOW_OD: Table 86 (I3C Open Drain Timing Parameters)
>
>   - i3c-pp-sda-hold-ns
>     tHD_PP: Table 87 (I3C Push-Pull Timing Parameters)
>
>   - i3c-cas-period-ns, i3c-cbp-period-ns
>     tCAS, tCBP: Table 86, Figures 144/145 (I3C Open Drain Timing
>     Parameters). These carry the protocol minima as constraints.
>
>   - i3c-sr-p-scl-low-period-ns
>     The SCL low period held while a Controller stalls the clock in
>     the T-Bit phase before a STOP or repeated START, per Section
>     5.1.2.5 "Controller Clock Stalling" (Figures 19 and 20). The
>     specification describes this requirement qualitatively and does
>     not assign it a dedicated timing symbol, unlike the other
>     properties above.
>
> Any property left out keeps the derived default.
>
> Signed-off-by: Billy Tsai <billy_tsai@aspeedtech.com>
> ---
>   Documentation/devicetree/bindings/i3c/i3c.yaml | 89 ++++++++++++++++++++++++++
>   1 file changed, 89 insertions(+)
Hi, would you mind submitting this binding separately? It seems to have 
no objections from the community, so we may expect it appearing in the 
tree and I want to re-use it to configure the properties in the another 
I3C master driver (i.e. DW).
> diff --git a/Documentation/devicetree/bindings/i3c/i3c.yaml b/Documentation/devicetree/bindings/i3c/i3c.yaml
> index 5603f2e7807d..7bbc6a66cf88 100644
> --- a/Documentation/devicetree/bindings/i3c/i3c.yaml
> +++ b/Documentation/devicetree/bindings/i3c/i3c.yaml
> @@ -57,6 +57,85 @@ properties:
>   
>         May not be supported by all controllers.
>   
> +  i3c-pp-scl-high-period-ns:
> +    minimum: 24
> +    description: |
> +      Push-pull SCL high period override, in nanoseconds (tHIGH, MIPI
> +      I3C Basic Specification v1.1.1 Table 87). When undefined, the
> +      value is derived from i3c-scl-hz.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-pp-scl-low-period-ns:
> +    minimum: 24
> +    description: |
> +      Push-pull SCL low period override, in nanoseconds (tLOW, MIPI I3C
> +      Basic Specification v1.1.1 Table 87). When undefined, the value is
> +      derived from i3c-scl-hz.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-od-scl-high-period-ns:
> +    description: |
> +      Open-drain SCL high period override, in nanoseconds (tHIGH, MIPI
> +      I3C Basic Specification v1.1.1 Table 86). Open-drain timing is not
> +      a function of i3c-scl-hz; when undefined, the controller uses its
> +      own default.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-od-scl-low-period-ns:
> +    minimum: 200
> +    description: |
> +      Open-drain SCL low period override, in nanoseconds (tLOW_OD, MIPI
> +      I3C Basic Specification v1.1.1 Table 86). Open-drain timing is not
> +      a function of i3c-scl-hz; when undefined, the controller uses its
> +      own default.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-pp-sda-hold-ns:
> +    description: |
> +      Push-pull SDA output hold time override relative to the SCL edge,
> +      in nanoseconds (tHD_PP, MIPI I3C Basic Specification v1.1.1 Table
> +      87). When undefined, the controller uses its own default.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-cas-period-ns:
> +    minimum: 39
> +    description: |
> +      Clock-after-start (tCAS) period override driven after a START
> +      condition, in nanoseconds (MIPI I3C Basic Specification v1.1.1
> +      Table 86, Figure 144). When absent it is derived from the SCL low
> +      period of the applicable bus context, clamped to the protocol
> +      minimum.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-cbp-period-ns:
> +    minimum: 20
> +    description: |
> +      Clock-before-stop (tCBP) period override driven before a STOP
> +      condition, in nanoseconds (MIPI I3C Basic Specification v1.1.1
> +      Table 86, Figure 145). When absent it is derived from the SCL low
> +      period of the applicable bus context, clamped to the protocol
> +      minimum.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-sr-p-scl-low-period-ns:
> +    description: |
> +      SCL low period override used while extending (stalling) the clock
> +      in the T-Bit phase before a STOP or repeated START condition, in
> +      nanoseconds (MIPI I3C Basic Specification v1.1.1 Section 5.1.2.5
> +      "Controller Clock Stalling", Figures 19 and 20; no dedicated
> +      timing symbol is defined there). Kept separate from the push-pull
> +      SCL low period to satisfy that requirement. When undefined, the
> +      controller uses its own default.
> +
> +      May not be supported by all controllers.
> +
>     mctp-controller:
>       type: boolean
>       description: |
> @@ -67,6 +146,16 @@ required:
>     - "#address-cells"
>     - "#size-cells"
>   
> +dependencies:
> +  i3c-pp-scl-high-period-ns:
> +    - i3c-pp-scl-low-period-ns
> +  i3c-pp-scl-low-period-ns:
> +    - i3c-pp-scl-high-period-ns
> +  i3c-od-scl-high-period-ns:
> +    - i3c-od-scl-low-period-ns
> +  i3c-od-scl-low-period-ns:
> +    - i3c-od-scl-high-period-ns
> +
>   patternProperties:
>     "@[0-9a-f]+$":
>       type: object
>


