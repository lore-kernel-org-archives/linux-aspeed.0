Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37651606A333
	for <linux-aspeed@archiver.kernel.org>; Tue,  8 Dec 2026 07:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Iy9ahHLN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkBCw47Fdz2yDD;
	Tue, 08 Dec 2026 18:58:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796716684;
	cv=none; b=D6LpW53nlAriYxTfiUiGGe9WdbUQBCTRoWX0chNuWlu1XVH3pxPMDcCVmGFbegNfGgPiKSu1qq8HLuTBA0wXgan4ex9dlWPqsjdA7dD7MVIzhWYNxcINHwuEYAcjLP/mcFTdY9f/AZlPMehm7OPtDICN2BqLx81mVA6/9eDFLrXsZwPp0gYEK66JLivoDRVSc3Wzmx1C/0KwechMWgUMRQ+Fj5BXOrApS2vH0CvyTYPvY3daesf9tEE4OfkK4jgphT4pZcBC88DvgufBLTmIMk6+nTwo6pqSHR7iozF9t98wW9Qh48PP1/aPbSfkz+Otdmje+2LbWLoyX2Q9L2A7pA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796716684; c=relaxed/relaxed;
	bh=qGftWPkq12HH136El3FQ6UHk46l/eq/JWsFLxCvyw5U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=nFmAyh7LPWVu97jFdVr1T80vAL8J8arUFBxPGdUnxNqr5bgFlNdq7mnI4kN2RGcFWfD0EwHSCvX+elVXTOrj/1Gv7fHu51K+b3sEq+O0pQFJ27Pscl3b/nUNurfKSyEV3tb6P3rPfkg9mXNCqwwk+SZnpR+A+rMWJ1JWpwTv0Cd3h72PzoTe9B9qAJY5KLdVbgz8f570BEDSXpyxsQcb9NKgi66asYRhj7+07z9K/HQrZyDBU/ziyv9VZY1YcDbkKlss35zu7d8RlqHMlGJoRFUILhrDTSixP3jDDoAVSzOhC0dUBBpJU7sOYVtda/XjiHmM6xP6lKxqVuwVnCFcBQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Iy9ahHLN; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Iy9ahHLN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkBCv6wymz2xqv;
	Tue, 08 Dec 2026 18:58:03 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796716681;
	bh=qGftWPkq12HH136El3FQ6UHk46l/eq/JWsFLxCvyw5U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Iy9ahHLNZ7G1wi01vh2A/Mp+6A3LXONfTL7H2KBXNLMETGobRHGAvc5c5/TU8J/3T
	 Qm/+6YEw9wqX9O5wgiM339qYdyJ8dzzXc5F0G7ZsGcx5G9HKbqHrUwJ94mApgWwyqx
	 wrMkSaAXIf2PEaflt2oUm9muE6AZ8hhV+32VEcJFwHXB5pGtBbrRoVWToPqrZPaCUl
	 faaeE8tjgnqcH3Ky2iuJyYc/zrRVRZq2qZh9scnzQhfypI6UGLrIxGVvoyKpPPfGi/
	 ARzn7pKk3cVm+/uVitglWqeqXW4FiKgsE2Gh7A6HXfpnDJAYBw9V5txIweZBHyY4Tt
	 6o90tUB70I7cQ==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 4666D6062C;
	Tue,  8 Dec 2026 15:58:00 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Joel Stanley <joel@jms.id.au>, Jacky Huang <jackyhuang@nvidia.com>
Cc: devicetree@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 openbmc@lists.ozlabs.org, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>
In-Reply-To: <cover.1793179064.git.jackyhuang@nvidia.com>
References: <cover.1793179064.git.jackyhuang@nvidia.com>
Subject: Re: [PATCH v2 0/8] ARM: dts: aspeed: Move flash nodes out of
 aspeed-g6.dtsi
Message-Id: <179671668022.4095464.2128926326109610838.b4-ty@b4>
Date: Tue, 08 Dec 2026 18:28:00 +1030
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

On Thu, 29 Oct 2026 02:36:07 +0900, Jacky Huang wrote:
> Move SPI NOR flash descriptions out of aspeed-g6.dtsi. The disabled
> flash@* stubs there describe board population, not SoC IP.
> 
> Patches #1..#7 make each board or vendor common DTSI declare the
> flashes it uses, and keep status = "okay" so intermediate commits stay
> bisect-safe while the stubs still exist. Patch #8 removes the stubs.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


