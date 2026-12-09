Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFFBA606A32F
	for <linux-aspeed@archiver.kernel.org>; Wed,  9 Dec 2026 23:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=QAFU5g8R
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlBbB1gzNz2xnh;
	Thu, 10 Dec 2026 10:18:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796858294;
	cv=none; b=LIGXhgKoCQ9wr4szE2Q1fpDOypZfXTySts2U1C3Dxm9fRS+6zHs8cRGdsi/tczt8j4PXi+iM5cs2Dzx9Qh73l1pbhl+U0ijswQU0LV+BbPPE4MUNXxgH0NCxQBAYZ77rx+q7AWJr9trtx6jYcXFWiB/PXq8Mx4Xa4SmqMwC7xjf+CCZTerIdkdmGBQqPXcxATez+7knWpVfAPNXfMQbwKBJFILty5x16VZdI+UUK7tAKD2Bbe6Cd9jD3iFpGHFiZ/NAYs0yxgJUJKMa6XISOt/NR2cxOghxcMPmKpHwtA5vzqGfRYAcz/NtHpcIZtx9yQcx78+rTzMySX3bx2JslYw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796858294; c=relaxed/relaxed;
	bh=XQKAoXXrCVoRPYHn0my/YQpC1E0CfwusxdraTMSCSMw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=YxNOHRq7qKxHy5PSavKrH+NIxPa1JaYLqbDE4hPVJexCuJjQHTJgbunB+jEG/4sBReDIQrlsnZleR8pGAxKoN4J58kiqUDOEeLCKdp7+kuWQbQI/H6l69Lx32nhJlCD2hlKE/c+OcVhul7uPzmmYv6Y+0zGQLB3WPa+HCHJg5lKtmUy8NlN3IdYGWMKrULlq6GpvTbAMtURInkWosg2jkUy6knjwHWW6UkvWQsczTvQCkbl/OSjNwc5g54pIE69Kni9eR+2keAsTvlPDG433kVaAS5zTF9+/OF1VPOKekbK70+kuGFBxCVz96so8u3R+W5ebB7O6/+lFSPBC24gK2g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=QAFU5g8R; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=QAFU5g8R;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlBb940vsz2xnW
	for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 10:18:13 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796858292;
	bh=XQKAoXXrCVoRPYHn0my/YQpC1E0CfwusxdraTMSCSMw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=QAFU5g8RavjzxjN0VmV1uyUJtV5LsSAddDY7fsG854bhYP9hCz2JKPVFtmY1n2pD9
	 BBP0kkTN/5LukSVIxJkpW7UyXR9NYg6rD/rs0BBiD0lTAop7Jbuyl+gWQK8JtuVYtm
	 PPFyv1+4F1Yzzgv5IsMlCBggpHVsD7gLGsWMLAXNUMrw2pIVn4RExmcj5fjPhMWaBy
	 hM5i4eVlj/8n+Zeor8IPkB/sZ7eBDSJDyNeAHht+X/xIXlegqj916/rT/XdHDNpmwN
	 7O1LGPpBZAwZczdHLFFodbdwY20wtWVEqHF4OkybuVCe+PAXrnRUc+UV49LVYrfrxX
	 c4iGsYMq9tbSg==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 42DB56017F;
	Thu, 10 Dec 2026 07:18:11 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Cooper Huang <cooper_huang@aspeedtech.com>
Cc: Tan Siewert <tan.siewert@9elements.com>, 
 Vince Chang <vince_chang@aspeedtech.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>
In-Reply-To: <20261209-ast2700-evb-kernel-part-v2-1-b141c4948ff5@aspeedtech.com>
References: <20261209-ast2700-evb-kernel-part-v2-1-b141c4948ff5@aspeedtech.com>
Subject: Re: [PATCH v2] arm64: dts: aspeed: Enlarge AST2700 EVB kernel
 partition to 12 MiB
Message-Id: <179685829121.1793243.2807748391020741892.b4-ty@b4>
Date: Thu, 10 Dec 2026 09:48:11 +1030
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

On Wed, 09 Dec 2026 13:50:07 +0800, Cooper Huang wrote:
> The 128 MiB flash layout of the AST2700 EVB reserves 9 MiB for the
> kernel FIT image, which is no longer enough. With the LZMA-compressed
> kernel and ast2700-evb.dtb built from mainline at
> v7.4-rc1-132-g05441d697f7f using aspeed_g7_defconfig from ASPEED's
> SDK [1], and the phosphor initramfs from ASPEED's OpenBMC SDK, the
> FIT ranges from 10.8 KiB under 9 MiB to 69.1 KiB over it across
> GCC 13.2, 14.2, 15.3 and 16.2.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


