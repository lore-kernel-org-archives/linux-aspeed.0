Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17BB4606A31A
	for <linux-aspeed@archiver.kernel.org>; Wed, 23 Dec 2026 11:33:06 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvVH36JGcz2yhv;
	Wed, 23 Dec 2026 22:33:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=63.228.1.57
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798025583;
	cv=none; b=WPRlkvOMuDp7a1MgrdvErVqOjjri5XtUV6tYz4tjxKCmX5DYeLFrdBTkO4wiVXtDwjpapHVzzmRiLtGNbd13m3R97wRTnVAxUMsbhbxem4iR+rqqYI2Ap8z9I9dVrRicNOyds43fh1hNBoIXLMHZckA9r8MZUdKVepaDf1txGNnZ0o05apDs/BWTe0peeTxLJOsB5XDaNADm9pIBIQmn39io4yyCYUcux12LdHU2q3DIqZF58Kd37e4VqEdrE6sGETY8hSThtrQ1g+9N2XTLtfZ8OpyuMPgOJRagMrNRWMfWvbYcaU3XjD/9C6yUAJxhlSndyNUYrLDvuZ426VsYCg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798025583; c=relaxed/relaxed;
	bh=gBu5fUcxd6+XyBml2aCMp/ZwaS1MLuO9XJWUBjHaw8M=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=TpceXyCTxD3wcv3IET7sdXpWFmtY7rw25GqnvAsngoi+p3KXmDbjGORWN/e+qbD7QBkPfqIcEK06RtMnmBJ68Jc0n16Iq1BkCOJRxVPGAIwWT+nzXfD+2ACD2319OIqp1vDxBmdBJ7CrKrC1gZeAaFoT6MDrjBWc9UY+cNUZ78NaZBHNPNhrzGRVinsri/8s48R27Gz+F9f9JcTdMOPmKn/SSIsrw/bBBtHfPlOVTaitH8gnvU7cGcuzyJjJre9JG/vVDFH5ZCltl2usBaM1Ul3FEFLuRAIgRbaLvOPRw8Ru9ufOQYf2dTiyRbgfBF5bdzDukzL4PzZOSdSNZ4MIWg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=kernel.crashing.org; spf=pass (client-ip=63.228.1.57; helo=gate.crashing.org; envelope-from=benh@kernel.crashing.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.crashing.org
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=kernel.crashing.org
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.crashing.org (client-ip=63.228.1.57; helo=gate.crashing.org; envelope-from=benh@kernel.crashing.org; receiver=lists.ozlabs.org)
Received: from gate.crashing.org (gate.crashing.org [63.228.1.57])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvVH20M8kz2yPq
	for <linux-aspeed@lists.ozlabs.org>; Wed, 23 Dec 2026 22:33:00 +1100 (AEDT)
Received: from [IPv6:::1] (localhost [127.0.0.1])
	by gate.crashing.org (8.18.1/8.18.1/Debian-2) with ESMTP id 6BNBWF6C2214543;
	Wed, 23 Dec 2026 05:32:16 -0600
Message-ID: <541894156fd191b81df59ed6d4ceb6ea55c4f795.camel@kernel.crashing.org>
Subject: Re: [PATCH net 10/13] net: ftgmac100: Fix rtnl_lock deadlock and
 serialize reset paths
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
To: Andrew Lunn <andrew@lunn.ch>,
        "William A. Kennington III"
	 <william@wkennington.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski
 <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
        Joel Stanley <joel@jms.id.au>,
        Andrew Jeffery	
 <andrew@codeconstruct.com.au>,
        Ryan Chen <ryan_chen@aspeedtech.com>,
        Billy
 Tsai	 <billy_tsai@aspeedtech.com>,
        Jacky Chou <jacky_chou@aspeedtech.com>, linux-aspeed@lists.ozlabs.org,
        linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 22:32:15 +1100
In-Reply-To: <09351ac9-6c31-43bd-9ff1-17791dc6d130@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com>
	 <20261218085656.3904602-11-william@wkennington.com>
	 <09351ac9-6c31-43bd-9ff1-17791dc6d130@lunn.ch>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.0-0ubuntu1~ppa1~26.04 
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-12-18 at 14:00 +0100, Andrew Lunn wrote:
> I don't know this driver too well.
>=20
> Why are we in this mess in the first place? Is the driver structured
> wrongly? Rather than adding more locks, would it be better to fix the
> structure of the driver?

Hahaha, I pretty much wrote the current driver so possibly :-) From
memory (it was a long time ago), the driver used rtnl_lock to
synchronize itself with the reset task (and synchronize various netdev
ops with the reset task).

That said I think the issue was mostly that we should keep the xmit
queue blocked until the reset is done instead of synchronously calling
reset. Wouldn't that work ?

Cheers,
Ben.

