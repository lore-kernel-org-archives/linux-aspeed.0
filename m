Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 999F7606A32E
	for <linux-aspeed@archiver.kernel.org>; Fri, 18 Dec 2026 13:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=TC0mfJo2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrT0n2Y8Gz3bpW;
	Sat, 19 Dec 2026 00:25:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797600313;
	cv=none; b=BJ8Sa/RYS1R4MicfGVchpmmFcG+p7DJbAh9bPfmrCGJQmRkOH5wRY6LuPibmyIgaQsw1pN8OpezPk0wb27fOeOA0lri3+DzNbsJmpOvhUxySN5EB7NMZ21c0CpHX52GWJgip0XlDuteyxFfnyhDgLo0YYw6Iy3EUT7uawc+CmCszjOqg9EZzCgW2OtkPg+zr1e5tix5OBXGNJAmMxWBPELeU3YMGBlYI0x14dMOVGOgiU+jn/mpjOHr9b+P28SQC66MqFDhkR4t0k7Z+DZLUIxBGjNz6jXnDNRPmLkNTSoPsq13lCh96gOjNBxgeOEWSRqZz2zZtjV4lY/SRkslhOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797600313; c=relaxed/relaxed;
	bh=zXQg+FbPOr+zibYYgECRrQa+g5O4ooP3d7QLyu10bxs=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Wvo2eRydzdfqzw+Tj2LHqeHmXx71VXHgeqjsHAZx/lALfPRcD6UOa+hqU74q1KEMar5vUhUIDKAtWWOPbe1C23P4l5ZMLBWPeA/iOqex4h4vD3awT1d7AVJ9Ez7UOvoWzszVI2u83DDNPKiy3cPK/oCRLM0Od/DKgNecgN1rr2xeSACrzAydMB7bYfIl0OMy93D95hfW/F5FxcmJ3HiSKu54Yo+OTLEmD1GoIb3avNvgKaJAFMa8Qxry2bHwDE+U9oGqWek0ZRHgJ1xJxOPqya+Zmqp+nfoyahUr+0Bnrf8XryQUFiC9pQnMxkUPv/cY71iE1FSPC/zmJck7ggX4PA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch; dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=TC0mfJo2; dkim-atps=neutral; spf=pass (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org) smtp.mailfrom=lunn.ch
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=TC0mfJo2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lunn.ch (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org)
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrT0m3wMZz3bpM
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 00:25:12 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=zXQg+FbPOr+zibYYgECRrQa+g5O4ooP3d7QLyu10bxs=; b=TC0mfJo21ThHK9ak7m8MSlmJF4
	kL1nvhl0Xy632Yvl2zS7KXN5Zx599uHv4n3FnFD1Hysd8m/fTawH5NrL7ggbSB7TutD0X1ey4vsuH
	kO6suaWORB2s59bMdqDWjkvKyeP76ungyiKcT2UUmVVRfbPfHSNeeVnrLQdMMb9KPOyw=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeXxA-005thX-I2; Fri, 18 Dec 2026 14:24:56 +0100
Date: Fri, 18 Dec 2026 14:24:56 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 12/13] net: ftgmac100: Guard optional SCU reset and
 handle reset failure safely
Message-ID: <c20629ea-e5f5-4b8e-add9-ada37a024065@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com>
 <20261218085656.3904602-13-william@wkennington.com>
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
In-Reply-To: <20261218085656.3904602-13-william@wkennington.com>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +static int ftgmac100_pulse_scu_reset(struct ftgmac100 *priv)
> +{
> +	int err, status;
> +
> +	/* Skip SCU reset when no reset line exists or when this MAC hosts
> +	 * an embedded MDIO bus sharing the MAC reset domain.
> +	 */
> +	if (!priv->rst || priv->mii_bus)
> +		return 0;
> +
> +	err = reset_control_assert(priv->rst);
> +	if (err) {
> +		dev_err(priv->dev, "Failed to assert mac reset (%d)\n", err);
> +		return err;
> +	}
> +	usleep_range(10000, 20000);
> +	err = reset_control_deassert(priv->rst);
> +	if (err) {
> +		priv->scu_reset_failed = true;
> +		dev_err(priv->dev, "Failed to deassert mac reset (%d)\n", err);
> +		return err;
> +	}
> +
> +	err = read_poll_timeout(reset_control_status, status, status <= 0,
> +				10, 1000, false, priv->rst);

This seems like a reset controller bug.

/**
 * reset_control_deassert - deasserts the reset line
 * @rstc: reset controller
 *
 * After calling this function, the reset is guaranteed to be deasserted.

It is pointless to poll if it is guaranteed to be deasserted.

   Andrew

