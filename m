Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43266606A32D
	for <linux-aspeed@archiver.kernel.org>; Tue,  8 Dec 2026 05:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=HpOWEYuG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk6pt4X7rz2y2B;
	Tue, 08 Dec 2026 16:24:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796707478;
	cv=none; b=ReNWa+HbIhr6ZVvOqC5u5OraW8a9+uKliX4K63b8YKNA3Kf04eW8bzi/5kOHfaLTTTr513uP5lQU04QliqI909oOvlVpHFGoHmBc2FLyDxnZPwQFh0jEXaOBP5EH/5v3zM7YG9SbZiPjKPGTS29eGChM465RdMkOp/y+84FtQotgiElOakJsSWhxF/W3Usz/cPIa5zbpKcEjLuOnafArWuh6YauiR0lM7UP/i/bvtIPaZ5nCWlgyxeZCJMFC3Gh65RkzvbwrHjkMUbLgzF3tGa86M724vEVEVafN+no4ms7+xqQUMKtoJENWuca4CQOR1tO+Fk/Sf0qsjW7poOYLMg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796707478; c=relaxed/relaxed;
	bh=ZpZ4d1sWi7iJ56phl1ZrUOB7oZp6/wSF3hFnsaG6oQY=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=R36EbMhh+QQafp9bQT1dWCZTTryW1fGoBvv//Qps4QhmGZOKo59k597YGRHkcGfhMIgF0zwMy7aIbyNUBA1bfIl2ilmCnFoilXl1T/kd+Ci5b1GJe3Mv2Nut5r4uPynmL4VjSObfGGwQUfiP0OhBC6H+bb7OPNpO5/lbxlU1ZY3mNB4KfbjcIsZsO5KaDCWowQv03PCoL7T0qMgTL9Mj9u+HGZMiRUCpSkaHyUt0fI/BuNyvDgVQ8nJ2WMHLD9FUvEFdR9mRNqKPP601fRksiUowNN4FPXqVAOglVXumPYpcz3vPVGNuOe4z8x2sbi676EsN31aHx7Z1JqkEq4jpAA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=HpOWEYuG; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=HpOWEYuG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk6pt0zSDz2xqL
	for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 16:24:38 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796707477;
	bh=ZpZ4d1sWi7iJ56phl1ZrUOB7oZp6/wSF3hFnsaG6oQY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HpOWEYuGtHUau6Am8L1iVPuJ7nfIp9J8lKT1LLSIvfHmBgwIjFMEqwUfdvJL0JkIi
	 lCevgjTUGeh2jT70q9jU/4n6TYx022zrr0T4vJ7l8pPs+E2vxL7EPX1wqF+/TpWR9Q
	 aVuNq2qOYIKTvy0nv2gTgMygDLDoPnxAraBZAJRaF0A1K/YD6ir5QJ/VOjvCphMkC3
	 d5SQqrplzQkzha+nhWbDdMVkBQmdvcH3iOdZZUgIc6+6D580YzoD79ZKscyQTt8Hgp
	 0LGUZDfTvOnEyrFjpqzDOu98DH9TKgx1h9MBjkpf3YCWOZNEvX888pNTAOpKmVQUq6
	 jGdgngujVmiuA==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id E7637601B3;
	Tue,  8 Dec 2026 13:24:36 +0800 (AWST)
Message-ID: <f776e7302be98b5d25ca5c35bd30563c6ac8e1bc.camel@codeconstruct.com.au>
Subject: Re: [PATCH v10 01/16] ARM: dts: aspeed: anacapa: Add EVT1
 devicetree and point wrapper to it
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Colin Huang <u8813345@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	 <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	colin.huang2@amd.com
Date: Tue, 08 Dec 2026 15:54:35 +1030
In-Reply-To: <20261029-anacapa-devlop-phase-devicetree-v10-1-26ee3cf9d9d0@gmail.com>
References: 
	<20261029-anacapa-devlop-phase-devicetree-v10-0-26ee3cf9d9d0@gmail.com>
	 <20261029-anacapa-devlop-phase-devicetree-v10-1-26ee3cf9d9d0@gmail.com>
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

On Thu, 2026-10-29 at 21:38 +0800, Colin Huang wrote:
> This commit introduces an EVT1 development-phase devicetree for the
> Facebook Anacapa BMC. It updates the top-level wrapper DTS to include
> the EVT1 hardware revision file.
> =C2=A0
> A dedicated EVT1 DTS is added as the base revision for subsequent
> board variants. The EVT1 devicetree is derived from the original
> Anacapa devicetree and incorporates several cleanups and fixes:

Incorporating cleanups and fixes while moving the code makes the job of
review harder, as I need to account for multiple goals simultaneously.

Please avoid doing so.

>=20
> =C2=A0 - Remove redundant vhub pinctrl-names
> =C2=A0 - Use default SPI2 memory mapping

What do you mean by this?

> =C2=A0 - Fix dt-check-style strict violations
> =C2=A0=C2=A0=C2=A0 Remove p3v3_bmc_aux lable to fix '[unused-lable]' warn=
ing.

Can you please address these independent problems as independent
patches _prior_ to the patch moving the code?

> =C2=A0
> The top-level aspeed-bmc-facebook-anacapa.dts now includes the EVT1
> devicetree, allowing EVT2 and DVT revisions to inherit from a common
> baseline while preserving a single build target for Anacapa.

Please see the discussion on the cover letter. I'm not sure where you
got the impression that a single build target was required. I expect
multiple build targets, one per platform revision.

I understand it might be desirable to have a build target that
represents the most recent revision for the platform. That's fine,
please do so, but I'm asking that you _also_ have build targets
(devicetrees) that represent each specific revision.

Andrew

