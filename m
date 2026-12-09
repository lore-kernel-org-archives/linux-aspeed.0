Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5668606A338
	for <linux-aspeed@archiver.kernel.org>; Wed,  9 Dec 2026 06:07:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=OdWpYAH3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkljk29fnz2y7W;
	Wed, 09 Dec 2026 17:07:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796796442;
	cv=none; b=YmSJ6ZkxhQmnP1WDBLvLAnqqVqwwz4GlpPjInJO3vgsAgKg4ff39cukZ+6psZtXopho2Hf01Bqtkx3RLod37kiI1b37HW0ybd8hqDqGL2rpR2FXqUaDedxQsGBsfG35ZDOrUfqhjslNyI9YJOGs9D0Av0qneS5BpT2M+be4QvRS6siJBgfbKVCpuHMcYFxU7d6q6KnIoC7nhIP0Y1sejh8YXn//8u9yA8sSRuYMAhSZp5oX3tD/wzmmt5XohGvcIy+1yo8uANSsSejwWKdYAL6zBsRwawVIW2iZ2bFWlKDTWdqmxKQY9HjCsIKsfbSsefn6cd6oznijvBatswbB3+A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796796442; c=relaxed/relaxed;
	bh=rlSAQRF1I9iyRwAtQxaEP+xiRj9gFZXv/aDmQfa3uDY=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=WEnk5dsREh5zhclPQiBhiuZ2f/AUgkgJUP34vSkvatSCSqV9WXeS29hqJ93EaN+QQ3A/WKzJD1ZF+ezn0xAZb4HlhcF+UJTM11YYx0sKoh8meaoSYC1iour4UJn2wPVj5nDR2GSWGDUP6pEaM/mUUFyKJybUtqWE0zRx9m4PGkkXrfikGU8tYWWgtenZIZfSIMwUeLoZ5dc9G+TusHsq3Wf6FbYweTL6hHm6KtR1+CAfQoZn1oVS9DNK5asv/noQO2q4zVefFXbGkiOEQbjkFtP2Ddx+o6HR+LSGW2nWRxdm2x/khiQXsNY7/PGbtoygUkcYJKr8bH6DwCqNoNNqQA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=OdWpYAH3; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=OdWpYAH3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkljh4gfsz2xrC
	for <linux-aspeed@lists.ozlabs.org>; Wed, 09 Dec 2026 17:07:20 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796796434;
	bh=rlSAQRF1I9iyRwAtQxaEP+xiRj9gFZXv/aDmQfa3uDY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OdWpYAH3WEGaMoMvG9cwQ1PoBrma5ob+YWrndJDqANeJgh3j+00+HGeGbta8Zp92T
	 /HUSr7yZfVR11dQSvOiWdZlkbBM3QXcMY9qBMfgDD1kaStMGbOo5Xf+foCleHd/Uqo
	 kz3zQRPQCTzOAPAIk3V6o4yEv/HbEkblTjvzY8xMlaQsIkGESAVowQhGd+gdobHSSq
	 ox6R4nzBJhhcUge95frzOR4vlWEAvzmW6s70KPMk6EfouORJ3EEe8nHynW8dxiror2
	 Qy1zMXj5gPfQBjnZl8Wsg0z4IsYKGZvoHutjDqfuEMOHx/iwXLzm573IV8xpPYUnLe
	 6tYeuBV7feDoA==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id B9F876151A;
	Wed,  9 Dec 2026 14:07:13 +0800 (AWST)
Message-ID: <9fe2ff47493be9b2f15f3d9f1bd8e6afb116d58e.camel@codeconstruct.com.au>
Subject: Re: [PATCH v3 0/4] ARM: dts: aspeed: bletchley: Cleanups and second
 source devices
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Cosmo Chou <chou.cosmo@gmail.com>, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, joel@jms.id.au
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	cosmo.chou@quantatw.com
Date: Wed, 09 Dec 2026 16:37:12 +1030
In-Reply-To: <20260930111813.52396-1-chou.cosmo@gmail.com>
References: <20260930111813.52396-1-chou.cosmo@gmail.com>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-09-30 at 19:18 +0800, Cosmo Chou wrote:
> This series resolves dt-check-style warnings, sorts I2C nodes,
> and adds second-source RTC/LED support for the Bletchley.
>=20
> Changes in v3:
> - memory@80000000: keep "device_type" first, per dts-coding-style.rst.
> - Link to v2: https://lore.kernel.org/all/20260729114312.3947300-1-chou.c=
osmo@gmail.com/
>=20
> Changes in v2:
> - Added patches to sort I2C nodes and fix DTS coding style issues.
> - Carried over the second-source RTC and LED patches from v1.
> - Link to v1: https://lore.kernel.org/all/20260714120816.1504058-1-chou.c=
osmo@gmail.com/
>=20
> Cosmo Chou (4):
> =C2=A0 ARM: dts: aspeed: bletchley: Sort i2c device nodes by address
> =C2=A0 ARM: dts: aspeed: bletchley: Fix style warnings
> =C2=A0 ARM: dts: aspeed: bletchley: Add second source PCA9532 LED control=
lers
> =C2=A0 ARM: dts: aspeed: bletchley: Add second source ISL1208 RTC
>=20
> =C2=A0.../aspeed/aspeed-bmc-facebook-bletchley.dts=C2=A0 | 1315 +++++++++=
++------
> =C2=A01 file changed, 902 insertions(+), 413 deletions(-)

I've applied these after resolving some minor conflicts from other patches.

Please check.

Andrew

