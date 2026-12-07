Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D66606A31D
	for <linux-aspeed@archiver.kernel.org>; Mon,  7 Dec 2026 07:13:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=NeT0vPTG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjYGm1YB2z2yDc;
	Mon, 07 Dec 2026 18:13:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796627600;
	cv=none; b=PAkiBu7I48uUfpPRUbbiH5NV/b2bNvmNyJuaJCq3p5xotKNSDvzLdrdf1Q7zbaorcmfsf2NG4+LUoTmMqDwFvBSYJB+1bBqmnmISeFoqKlyjmo/4ROz4OxlbBkSFJAODr8jnilP/0K4Cgw8oS8ROiBeuq6UctVMyELlwHbNYaKmyEhypV8+T8ncRclGt/U1QZLDo5pp27qkDYDkv4zt5l+3c2/wGQa5dLfom757tYhDONqDZG6IK9bU+Oxsull76egOy2ciYBQ7eDfavp90pcP8amPvnZjBcnpN9No47+2sH0wg5Jgglo/esZETypgg01m+ohPefMYz1x1TJsPd2fQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796627600; c=relaxed/relaxed;
	bh=+vyCg55GbUNnJF6a34bvOz1TSwi9n8VUCLei/pZQrKI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=IaVoP/WqGlaN2f0kTCn2DmFUCfVRFwqJdafUS0/kZ5eI4ixuu5MXEZaeH7ZqIUkmk4j16HRhxDVUJRqMDsWxwNk41JRsQAz34nnFj//ymN7n9sOk62MHqggOgTjZ4zcnDFrhTZ0t/LzAsoMbTD5eKObsF7O4sI9tJ9O5VLvNeloHEqCl6RFFqvLFPjKL0GYMs9v78SKsOzGfw3PpeV5AshOTFg/5OVrk7opzaYLDVCb3C0fXegAx5hjTT2EiveOB3vTNJ6rCuoXEMtbOqJJvHFu74UCVkMwHQPY+t683kiIH/V3byhLELKTtSNIf1IIKz0E8QUFx4VmVf8/C5UJ+Jw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=NeT0vPTG; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=NeT0vPTG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjYGl5ftHz2yCR
	for <linux-aspeed@lists.ozlabs.org>; Mon, 07 Dec 2026 18:13:19 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796627599;
	bh=+vyCg55GbUNnJF6a34bvOz1TSwi9n8VUCLei/pZQrKI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=NeT0vPTGL8O9i/PeA+qcNczjy2V5kTr+RUnMAD7gpxe2IRszxu2ktqF1YYN+u97xy
	 KJ669071GMJNc/H/lhKzZnNcUrE7RgN9gk/bGKqgw6KZbcHL9vdDciRacP+vuxL4MK
	 PdnRYQLxrDw3miofXtSR7MsS4+hgQdhv0CEKXODnqqhIZErfMsDubsh9Tu561smuYR
	 WMLJd+QWgpOEFPsTG8pvR4oq/AdHfYThby30wswXNj1aRU3uHYSt129q3uJuX/2PlB
	 PUP0xqHhPBajMGi9Jt0iFSpb7DWX1rcDyDCB4l+6OSRdKe/N6RMVG+IMQ0KEODR/y8
	 KI2TasNewwt6g==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id BE75760349;
	Mon,  7 Dec 2026 15:13:18 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Kyle Hsieh <kylehsieh1995@gmail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261111-ventura2-dts-update-v2-0-bce5b5dafc1f@gmail.com>
References: <20261111-ventura2-dts-update-v2-0-bce5b5dafc1f@gmail.com>
Subject: Re: (subset) [PATCH v2 0/5] ARM: dts: aspeed: ventura2: Add ADCs
 and GPIO line names
Message-Id: <179662759872.3456342.15905012529434428988.b4-ty@b4>
Date: Mon, 07 Dec 2026 17:43:18 +1030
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 11 Nov 2026 14:14:41 +0800, Kyle Hsieh wrote:
> This series adds hardware description that the Ventura2 devicetree
> applied from v10 [1] left out. Patches 1-2 add the LTC2305 and ADS1015
> ADCs. Patches 3-5 name GPIO lines that userspace uses to detect the
> COMe module and to reset the USB-UART bridges and the 88E1512 PHY.
> 
> The LTC2305 ADCs use their internal reference and describe no
> vref-supply, so patch 1 depends on [2]; without it, dtbs_check reports
> a missing vref-supply.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


