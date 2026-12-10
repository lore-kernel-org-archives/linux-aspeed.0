Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C70606A330
	for <linux-aspeed@archiver.kernel.org>; Thu, 10 Dec 2026 00:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Q+mL9DSO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlCcq1PCnz2xwN;
	Thu, 10 Dec 2026 11:04:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796861083;
	cv=none; b=fqtyjf4SOdCVzTYoTP4HPaffsT9zPhwFF/zKm27utQjWJ8sNzf/LVwyvZiSzWO66WJdYc/Zz0Ry/cCdBsgqV1XZYWxhmwHwRM6yElw6rwbQd/MQL5nKAqgbDGe7Oo9Z7n3EJ2DoZOHIVJWynoZgPErA58flZVMS3D5+jOlXemmj2gSkvj3GHnQYzOtZSiyDxGP7XpgEkGrfwK+jmqaQVNMSfA7KNFpXlKesR9xytRwCHhOJ9He3Yh1WAHNw6/0ya/+X/HSTfmFE0sPlgiqQX8fOqVJeVA7rkm0uz1iOwQjFIVB2JxpY4dgMjg9QNW2k58Gfmtp2u7TP+zkSWAe2WkA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796861083; c=relaxed/relaxed;
	bh=wdC6y4/G0UfrrQopXt1mvuGPys4pV72RS40Cn64b+gU=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=m7zkXTkJamFW0RbnC/h1RMyBiYWOCT2L9Kxtd592Gwc9e7y1iuxetgmEIWuiHnbAmlDXJelLZ8PuJ/I5ha4UKwRy36pgdtfUpkA6qwVKHAmEpnhMlKtmUxqTaXa6kH9rFxSsZebUmEMljqlWAubhb8CwNU5w46JcIGEhtOwKu3ix3PhyrKyc/U23NLvqZf4sXnc2WSAkt1eWbbDHI5/mJ6p6YgaXOZZvWIA/K8mt+I8h7Xdu6LEahFg6SAgvgYdJ6qXkFzVMxT5g/lwP16BYeA8/y84ObwQCft7sKwf6BQ5pgorJDGbNLAM8aBVy9EtqQedrLkjnRgdzmWfqji1P8g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Q+mL9DSO; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Q+mL9DSO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlCcp1fCzz2xqv
	for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 11:04:42 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796861080;
	bh=wdC6y4/G0UfrrQopXt1mvuGPys4pV72RS40Cn64b+gU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Q+mL9DSO1EbNUDzhauP74UZKAV677mioqy8cjKuwH0qQbEA2zSZVDpr7m5/tWOiJR
	 gck3ZNpntgGa+LUP2U9papZ8R6gMx/kbF3Sv5JriOXH/vr37UkFumQ9H9qltpvHica
	 SJpbxT40LeimR/rpP7nZaowMldPfZDqy6IE5aey3t266s5R/qu426wdZiWb9cFluzn
	 H8D19KWHtq2XZwZ3PD2G54/WUhM14Sbf/wPpZBi4sc8llWTS/CCzsqCE5Y/QOhKj0y
	 XI4qckkzPyOODMIqHSP+8Gkyeg4Ikg52BvCi38qqsbNhrh24LKi8bSWEj0K/BmEVLR
	 IbT4y86hSxn3g==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id E637D6017F;
	Thu, 10 Dec 2026 08:04:39 +0800 (AWST)
Message-ID: <9ba4a2dd1e070230927eab0b18b9361364fff02b.camel@codeconstruct.com.au>
Subject: Re: [PATCH] ARM: dts: aspeed: clemente: Remove nct3018y rtc node
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Mike Hsieh <mike.quanta.115@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	 <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, Cosmo Chou
	 <cosmo.chou@quantatw.com>, Potin Lai <potin.lai@quantatw.com>, Mik Lin
	 <mik.lin@quantatw.com>, Mike Hsieh <Mike_Hsieh@quantatw.com>
Date: Thu, 10 Dec 2026 10:34:39 +1030
In-Reply-To: <20260831-clemente-remove-rtc-v1-1-84fc5787a6bb@quantatw.com>
References: <20260831-clemente-remove-rtc-v1-1-84fc5787a6bb@quantatw.com>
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

On Mon, 2026-08-31 at 21:47 +0800, Mike Hsieh wrote:
> The Clemente platform has a second source RTC chip (PCF85053A) that
> shares the same I2C address (0x6f) with the existing NCT3018Y.
>=20
> Remove the statically defined nct3018y RTC node from the device tree.
> The correct RTC driver will be dynamically detected and instantiated
> from userspace/early-init script at runtime.
>=20
> Signed-off-by: Mike Hsieh <mike_hsieh@quantatw.com>

Your S-o-B tag needs to match the address you sent the patch from.

Please fix.

Andrew

