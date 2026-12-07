Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC9B606A31F
	for <linux-aspeed@archiver.kernel.org>; Mon,  7 Dec 2026 06:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=jOAY9qa/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjWpD42kmz2xlh;
	Mon, 07 Dec 2026 17:07:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796623620;
	cv=none; b=OLeNcChk9UouiDZCA7AU7D/I8NijrRCNczg5IWtwE+fteQBEDeOJ9B70sBiKwsQOsUCzkIqxuFxLqdVaiz/PUZQurHCrdf66M8es4KvuH+Q+0h1095yejx5P95lJFMnpexAueMnBU5Y6FpG0jfrScRU2ytzlfNB55/eeKznf+9UzOnirVgPPIIccVLwj5S3Ok894Z6+BgZHawLu2+gdBw8yMURtPhe0gQqby4dnQJhxjk7Vl6ZwEERGJPfecOJ3xvCHTnFiaCVQjDfO/vSfBNfpFnR5mQbJdUu7A20BVhxV1IdfsXgCqvQUpNw1u+jKWqgyxGPb9xbflw9ml3EBeBg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796623620; c=relaxed/relaxed;
	bh=zSmayX5TxgnVMiN79B2f2lKwXwOmsO1kVuvkZsfE6UM=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=LiQcrgGWoRqztZP8bzfuOcQe0bPBT7mLtgozTBqYFt/1T9bojQI3/JDL6mPyqNOFIzRvHQm5VH2uw/zd8XVetad8bCCqvM9mZlRvm8jSPak0ozclqaiSey2li8JsnxrjBaSLlj7ByK1ewnZSeI8W7qrxevbKqSoeg8M2JQpl3siJYNv6cSJtYUC7zzJ5e1QNe1qVQa2KjMb3zmJXaBSpECPk5gno/Drg6KuxcldE/eNjUHOYzczAuAzd4y/xU/vHHG5ccDDAYAPIV++yxRgDtSgOoryOPzT5ilqBB5kMIFbKufu9Bnx0/E91mNG29kknzIn7nA2iME+WskLFeqF7Uw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=jOAY9qa/; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=jOAY9qa/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjWpD0Z42z2xjN
	for <linux-aspeed@lists.ozlabs.org>; Mon, 07 Dec 2026 17:07:00 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796623619;
	bh=zSmayX5TxgnVMiN79B2f2lKwXwOmsO1kVuvkZsfE6UM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jOAY9qa/1f8s9FiLNEkSTIWONkBUDB79EBYziOrlz9BETHlbnWL/WI4XrcTUcDQRv
	 ctRb9klXMIS/9ezZJ/W9yRXKIkhp657DFWmJnF4vrTKafXL9soTK4zUyqr0iqp0s/+
	 wsjJrmn3zLlPO4TEMBM5bF7nFGFFmCMTTYOvgUO7hcJ/YUoBNHb6GUFgoS5zO+ChEB
	 eqPnhEnzrk6ZWEEvexIheR2PvMsGE6LKwi9eukfzlGCqbPC/IzGJShiYgjW4MmqJa0
	 Vw5w4zzmrrXeCzybU2/HVwiZM+2jIJqxKdDdlDoBJKv14QL0y21XiVT7TIP22HcXHG
	 tYQ0LgTw3Y3cA==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id F4053611FA;
	Mon,  7 Dec 2026 14:06:58 +0800 (AWST)
Message-ID: <ae0372a6d840aa1a15bae492a6b1f771e16a2b8a.camel@codeconstruct.com.au>
Subject: Re: [PATCH] arm64: dts: aspeed: Enlarge AST2700 EVB kernel
 partition to 12 MiB
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Cooper Huang <cooper_huang@aspeedtech.com>
Cc: billy_tsai@aspeedtech.com, chin-ting_kuo@aspeedtech.com, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, joel@jms.id.au, 
	krzk+dt@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 robh@kernel.org, 	ryan_chen@aspeedtech.com, vince_chang@aspeedtech.com
Date: Mon, 07 Dec 2026 16:36:56 +1030
In-Reply-To: <20261116051541.3503805-1-cooper_huang@aspeedtech.com>
References: 
	<bc6e605a8c5bee59ad9bcbce5f4fe775c9c3324e.camel@codeconstruct.com.au>
	 <20261116051541.3503805-1-cooper_huang@aspeedtech.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-11-16 at 13:15 +0800, Cooper Huang wrote:
> If this sounds reasonable, I'll send a v2 with the rationale and
> representative numbers in the commit message, and with the SDK
> history described correctly.

Yeah, okay, better to do it now than later.

At least the change affects a dtsi that should be only included in the
EVB devicetree (judging by its name), and isn't currently included
anywhere else. That said, I'm not sure the name is helpful - why use a
dtsi if its only intended to be included in the EVB dts? Anyway...

Andrew

