Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 627C0606A329
	for <linux-aspeed@archiver.kernel.org>; Wed,  9 Dec 2026 23:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=aUevHAQH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlCMS6dNLz2xwN;
	Thu, 10 Dec 2026 10:53:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796860388;
	cv=none; b=mMtPQbSNky+wthL0F/iSl4OdZD1TZTEbd06Zw/B+Nh6IuAPUP89G1euKkRmrqEJRdqRdfV6UYOGIHipIGdlmxR/Fa+8BI+BP5zEYeq/QiopVr+MWoacmd3UCVwighdKS4w76ddhQ9tyyRautBzBYxLOpWBqhqfw7NG/rOFYXR7yud0A/Cu6y1XCwKtUPw4UtPRTNRGMKBY61/M1/3VrRt+dkS9Hw1i7HhyEVUNQYZewSdBT1zCOise21LEk3oXBAPVmQGqjwgiOiQdd8tweFZTOZg3+QSszzPHUdzxHLnaTbbA2yBsI5uDFlS4MSrC0naORzUwvIjw/JOXYSZI6ksw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796860388; c=relaxed/relaxed;
	bh=TLqNAaYyHpqf4trz03C2pDehMk7tOl11U49oxpniJKU=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=VwEO7AhYmYbU9+2uNnGxkIhHXtl7N+jRYSw+VaagjOabeN9W7po3PEG5n5YINBa0V5C84d0ZYsRCZNS5qquZTos2kdyR57y29Z7oTMd+4Py0aN2IWFGxC3rak1arGEkP2rAls92kuW3pC83tnGrGVQ1T1qHV5tANfLr2olR2oaz546g49H6kG/esmONgj5AUjPDCElsifRfPOOXsGSTp4u07E3h4z8iRv3NmBMwYQVx8arEBzAoRbZ5Tr04hzUSwHSLQPycdGFlIqx96mC7yct5LzwUgCz7oVaNr2YtWW+r3Us5M7jH4Nsz09z1V1wLFcd9YSisTrs4YFJ2i6COg8g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=aUevHAQH; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=aUevHAQH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlCMS2GDMz2xqv
	for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 10:53:08 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796860387;
	bh=TLqNAaYyHpqf4trz03C2pDehMk7tOl11U49oxpniJKU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aUevHAQHprNbf3u7DjmE/i/BPGu/lTVFcvvfnh4Z7lu21qG56QlNl9CLh4BeYnqDY
	 FocQ11fot6C8kZLGlu0OWEEempShIUv0a1z0PeOaHuwKiK0DAwGneXuk2Wi26bj7cS
	 doNVGhvaOx2Yn3pU5S1Cx25VXUt9wvUEjCGJ8/lHFVTPg9QM4Beco8RSgXSpYZQvIM
	 wrs09rNVfv5Gsy1JNLeY3g9jDxtxmpPPcBLemBTGq6FNVZDN7jOfBckvnYyc2CBlGw
	 6ziCdQpO8aba7gtJ2QHdGhJ72MQfWIo38Ly5FQakBCghEsGmxGadKGbw+P+sFXi7tr
	 9ejfxtTjP0GCA==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 162C16017F;
	Thu, 10 Dec 2026 07:53:07 +0800 (AWST)
Message-ID: <ca14fd8f6d98f609f61e155aaf4b9fb944bdf3db.camel@codeconstruct.com.au>
Subject: Re: [PATCH v2] ARM: dts: aspeed: msx4: describe the I2C5 mux tree
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Ender Hsieh <andhsieh@nvidia.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
 <billy_tsai@aspeedtech.com>,  Marc Olberding <molberding@nvidia.com>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 10:23:06 +1030
In-Reply-To: <20260904093412.2188620-1-andhsieh@nvidia.com>
References: <20260904093412.2188620-1-andhsieh@nvidia.com>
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-09-04 at 18:34 +0900, Ender Hsieh wrote:
> The MSX4 carries four PCA9548 8-channel muxes on I2C5, and a PCA9546
> 4-channel mux behind channels 1 and 5 of the mux at 0x70 and channels 3
> and 7 of the mux at 0x73. None of that is described here, so the muxes
> are created from userspace and their channels are numbered in the order
> userspace happens to create them.
>=20
> That makes a channel's bus number a function of discovery order rather
> than of where the channel sits in the topology, so anything that wants
> to identify a device by its position has nothing stable to key on.
>=20
> Describe the tree and give every channel an alias so the numbering comes
> from the description instead. The aliases reproduce the numbers the
> current userspace instantiation produces, so existing configuration
> keeps working.

What happened to that being unstable?

>=20
> The four PCA9546 all answer at 0x72, and two of them sit behind
> different PCA9548 on the same parent bus, so both can be exposed at once
> if their parents are left selected. i2c-mux-idle-disconnect prevents
> that.
>=20
> I2C5 is shared with the host, which configures the voltage regulators
> on it during POST, and a mux inside the CPLD decides which side reaches
> the segment. The BMC is handed the bus once POST completes, so the muxes
> described here do not necessarily answer when the kernel first probes
> them, and the platform binds them once the CPLD reports the buses ready.

This should rather be done with new_device. See the related concerns
around drier binding:

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?=
id=3Dfcbfaffee51a452cc8efcbaa3b88ec4595678424

That has been reverted for now, but I expect the concerns to stand:

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?=
id=3Da287f97d4256b5f5527f5b5a54f8ada55e1482c7

Andrew

