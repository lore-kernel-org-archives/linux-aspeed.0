Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E2A606A31D
	for <linux-aspeed@archiver.kernel.org>; Wed,  9 Dec 2026 23:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lzEOdGe5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlCBV72JSz2xwN;
	Thu, 10 Dec 2026 10:45:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796859922;
	cv=none; b=ihmqkD4yyCxgsjdFpT6g/L0As9NPwCcz6hVJ8P2MnGFrJI3PnjzTeCLrmKICYMuDMUVI03SVwEKdCinIe/vdoN9MFasRpDVGFxBjItVUD/GDYM9kQX52S+o9vBo2HRFTt1HHaXrRg7jqwsW+dAkhyTNkOwWQ4fhtIVyURQNLSSMEq5gJbJSvxKAujtZn9ANsi7VjU1zp2cIoZqm58N82/WwyOlpoVFcyPRcRh84xYlN+qZsNrj3E0selh04syGU5abs35nfdHJbf0a2Y+NTYJ2RqJqAcTaMaXfaHUfXqTcGvxd3EAHAwmKB9vgrMVsURD29TOuQAMJpIWqYjZfvy2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796859922; c=relaxed/relaxed;
	bh=wqNSWMx59O51xpz1+8WQATjs697l3sB795bimgJF+Tw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=VpCDLrC5g5e8XSgyHOe3F6EqRPk+Si30H9ETHqcZ0PZ4HuUYdk+x4F1qSnPLahE02TpBHsA/Vrosntg6RZOh2SJUaLqIm6t3asZ85UzsjkIHZYZKW9ThkrCmOnTpo1h5VF/Wyp7uZAuevhzmR+aKM/uhM575EzOIv65Y+Ra3h4eUshCP0sikrLfd0v3gvs+cgLVKtd9NqYzsSkDUcubKd6NfC3HfUyvMMgz/JehdAIfXyhVhTUGScxQO90/TOhuBbL2/V742lh2AoLLDaKmvNQgbood73Cn2BQwNe4armTxmWOkhvMBCz8UmoVeRX1BxNOSKAA7SCii4+fM/LwHtuA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lzEOdGe5; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lzEOdGe5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlCBV3JK4z2xqv
	for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 10:45:22 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796859921;
	bh=wqNSWMx59O51xpz1+8WQATjs697l3sB795bimgJF+Tw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lzEOdGe5XjlD6cWq8bHWu/W4jKivtavOch98bc76v/QKVNlC1CPSL0Bbumea+tC0H
	 t+vK5BA2KPgJ34JHdwcBBDKME/bMuC76Wx3dgzSMy+0gQ1bSYlSjAoXyScD6zeg2np
	 9+S7hB0VAXH1iOwVXckAQsEtfI2DZ6ypOaFa2E2kEW8o/XebnPS/3EaSPao7wIndwx
	 G0+YRsUsn2n2NyOTePp2T332GGHIw4vGBZwejdQsqgIzmVRgp/+cu+Az3r8C1hUMwx
	 fA/1uQ4pRYtYN/J0K15FRcCo7pXAgfPCA0Kefpa1VB42D3dtwiaXymA37Dp8XNU/Ki
	 fVGYVtK84rxyA==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 5715F6017F;
	Thu, 10 Dec 2026 07:45:21 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, Carl Lee <carl.lee@amd.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
In-Reply-To: <20260909-arm-dts-aspeed-anacapa-add-nct7363-fan-controllers-v1-1-f84ba4254db6@amd.com>
References: <20260909-arm-dts-aspeed-anacapa-add-nct7363-fan-controllers-v1-1-f84ba4254db6@amd.com>
Subject: Re: [PATCH] ARM: dts: aspeed: anacapa: add NCT7363 fan controllers
Message-Id: <179685992130.1878432.6432824795715281873.b4-ty@b4>
Date: Thu, 10 Dec 2026 10:15:21 +1030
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

On Wed, 09 Sep 2026 16:25:02 +0800, Carl Lee wrote:
> Add two NCT7363 fan-controller nodes on Anacapa I2C mux
> channels and define their PWM/tach channel mappings.
> 
> This matches the fan-control hardware layout and allows the
> kernel to probe the correct fan-controller devices.
> 
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


