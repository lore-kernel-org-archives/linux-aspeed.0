Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DC2606A334
	for <linux-aspeed@archiver.kernel.org>; Sat, 19 Dec 2026 17:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Ag1fihgq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsBjg4J1xz30Bd;
	Sun, 20 Dec 2026 04:44:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797702279;
	cv=none; b=GucRYvA2H07c4J+myZo18Hxo3WE1BE1up3Iv9XZJWVRsk9A5BmPe16dFNm/vGl0+dp4hJ9SUipuLN/xImE09HGtcfDJHsLU7TeA+o16ASO9uaiZFeuP7LYJ/EgRcz92+xXsPvDq38y++gtKK1HzsmJb14KYeZyDHSJrIK04tEhP57m5jdXQ21FTuoWBza2FWl86dkYJpMP2BVaT3NW2DU6HzPI4844vEVAEIP/AKgl+537JADKu6xltQgsK8Yjg+/uzyRQ3VFqOhxtygtW00prLAud/wGYvYWVZ0J17U7gAkproDDTAJ/BuTLqusuo8TVmIS1SD+2g/zHqfNT6ndVw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797702279; c=relaxed/relaxed;
	bh=R55EVXyTjPh4Qp3UxCejYr1s7PYB0tDAI9V7s7PChj4=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=jychrQyOoGQNz6OFPNdxD3ve9eSTyDjJgWpUb62/XvtWpsP+eG4hGUF/PvzyGcIi5l1AqByGD3EF95zb4Wwo+Uh+DShQb+0Brmk7jxeSOWiTrmzTE4W+0Qr/SOyviTTAeBmyLDfFOlYOfvV1m0H31ZO4AAI143SVpTxMcLfZ1vh6r8UgUD7JbPW8rRtJOzqiTQZpdsxuv0KQ6YtrqSZe+pMXScyfxgdJGOXH/G2Pj1BbEMiB8AnvGKS8VI7kJCu1ptFdQna9Vd0f14cVk4mgQWhkE8C3bHqE1XKdtz9AY4K/S2qR8EoMLBM9v8rqaC6IqmMO2TKpi7Y2a+nYiEeSOg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch; dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Ag1fihgq; dkim-atps=neutral; spf=pass (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org) smtp.mailfrom=lunn.ch
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Ag1fihgq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lunn.ch (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org)
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsBjd12Xnz30B9
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 04:44:36 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=R55EVXyTjPh4Qp3UxCejYr1s7PYB0tDAI9V7s7PChj4=; b=Ag1fihgqbmV85Q+BLcMw242AhZ
	5JItJBWqqZAUMp4+Uzw1QvCrJiggE5FM0K7ySSfELedn4t2FX4bOpJ9WnW1hEu3xhuXh+ErfqWEFB
	/Qc8erlnU6i/w/G59SmbL8s63jmdfFrTL8ZHtnwjFco/c0WFR0pbV3RNTOP+jh+ztR2E=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeyTY-0066ZK-GR; Sat, 19 Dec 2026 18:44:08 +0100
Date: Sat, 19 Dec 2026 18:44:08 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Peter Yin <peteryin.openbmc@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>, Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] ARM: dts: aspeed: baliisland: add Facebook
 Baliisland BMC
Message-ID: <546834d9-25dc-4ed6-a0ae-2d679e5fa050@lunn.ch>
References: <20261211102821.1874867-1-peteryin.openbmc@gmail.com>
 <20261211102821.1874867-3-peteryin.openbmc@gmail.com>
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
In-Reply-To: <20261211102821.1874867-3-peteryin.openbmc@gmail.com>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +&mac0 {
> +	status = "okay";
> +	pinctrl-names = "default";
> +	/* TX delay is handled by MAC/PCB; RX delay is enabled on RTL8211F PHY */

Could you expand on that:

https://elixir.bootlin.com/linux/v6.15/source/Documentation/devicetree/bindings/net/ethernet-controller.yaml#L287

> +	phy-mode = "rgmii-rxid";
> +	max-speed = <1000>;

RGMII is limited to 1000, so while correct, it is pointless.

> +	phy-handle = <&ethphy0>;
> +	pinctrl-0 = <&pinctrl_rgmii1_default>;
> +};

  Andrew

