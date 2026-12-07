Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FDF606A32F
	for <linux-aspeed@archiver.kernel.org>; Mon,  7 Dec 2026 06:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=GHDIpbWy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjXPc5ZTLz2xlh;
	Mon, 07 Dec 2026 17:34:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796625252;
	cv=none; b=dI6uD5Ld/k7+QiMi2WSyMpP7F8quNKuRpSDPomYqZ+ZGe77VHKW2SEbFhGvuKslekDXjwBT4F7eygVDbs6Y9EzkCaiyr8OJbX79HFmXxkiK2a8Nj9JONdeo1a4g3TerXBngI950Fh+tBEBlJdoGGoKiLNNMwvaKvKsG7ur/9N+go79aZ9r6wfbx0ILcQjvdOWpSxFwuAUM8gitmMv2HhFU513jSEO2Ou66U9iiqzpmBAyK4dVdfFrY0O0NYUA7Ko5xaaPKVtfAdS5hKx4TMDiXSLYSwLbzmLrS45giRpf0w/TWAZ3TFQdAU21BG+MIS8mZy7EB+UA9sTBD31aab9Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796625252; c=relaxed/relaxed;
	bh=4r8DgA5Kaupd3ieGrRBTZJiw6ttyDMPxKrOIBvhwm6A=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=Myz0NitA4vwTRQfP32e9jwMLZaywIzWCDMsdzypLGV42w+uh9e+iKLtQ/RQfklihrWk4eQA6fKvXgzVHtpHtw0DKZUr6ph9Kg3WiR4SmGaVrV+/HDEepsSzj2SCLEI4jnc2S+QpNustlyme/But0XAldtv39R5IicDqtl6+MD2UDRoWRTEKlkXzwNuNY5deRIQJTHLBCEL5fe7w0oLQHd2SUNQDPSL1U2y2oWYsazrZYvteQ6cyQ9+ASFPpubS/WKCPzQnKhfvnQxbiTe5O8x0le6BxL0mOOCdGfeYSdhDiBkDQXxNzuSwVrxYUKGJy1A6XvzsfCR6cQF+npExzB3g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=GHDIpbWy; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=GHDIpbWy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjXPc2Ff1z2xNC
	for <linux-aspeed@lists.ozlabs.org>; Mon, 07 Dec 2026 17:34:12 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796625250;
	bh=4r8DgA5Kaupd3ieGrRBTZJiw6ttyDMPxKrOIBvhwm6A=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=GHDIpbWyOwETIT7wVxQFtAHZetvxjS4+scCQvk6zni5OSvyZrBNO1UjeeYZCS8box
	 p0cLAA+vOFjGudRZa1ORJPIzNy+XP4pQ2bsFjkJ2Z45kvj7mtQeWk0xHsQwBz3BkRE
	 OYhEjlAQsalUOQi/uZUisVB3DP4mtWUl/Co1ol7f3wXEfwMTmlFvsLahgoOf85pfFp
	 TvVC548+aNMJ3LX2ts1oMxVXjxch8FkdcTnLFYOFhg8B+fobp+xU2yuRIO3EotdfmG
	 CVNeN8FOaDgFn2iBGtfeTjWf4Ji6UXfDKhodbJ9ejBgKLF8VbUvyrE3FqzR3LbnqJ5
	 A2Eu16x2enh0A==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 5F3E86062C;
	Mon,  7 Dec 2026 14:34:09 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, patrick@stwcx.xyz, 
 Eric Yang <eric.yang.wiwynn@gmail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
 Sean He <sean.he.wiwynn@gmail.com>
In-Reply-To: <20261111-yv4-remove-ff-nodes-v2-1-aab5516c4305@gmail.com>
References: <20261111-yv4-remove-ff-nodes-v2-1-aab5516c4305@gmail.com>
Subject: Re: [PATCH v2] ARM: dts: aspeed: yosemite4: Remove Floating Falls
 board nodes
Message-Id: <179662524933.3299811.248528778541356983.b4-ty@b4>
Date: Mon, 07 Dec 2026 17:04:09 +1030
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

On Wed, 11 Nov 2026 10:04:03 +0000, Eric Yang wrote:
> The Floating Falls (FF) board connects to the Sentinel Dome through a
> connector and carries a PCA9537 GPIO expander at address 0x49 and a FRU
> EEPROM at address 0x50 on each slot I2C bus. No system currently in use
> has an FF board, and its connector on the Sentinel Dome is not populated,
> so these addresses never acknowledge: the pca953x driver fails to probe
> the eight PCA9537 nodes on every boot and the at24 driver does not bind
> to the eight EEPROM nodes. Remove the nodes so that the devicetree
> matches the actual hardware.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


