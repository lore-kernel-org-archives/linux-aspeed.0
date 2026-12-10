Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5165606A330
	for <linux-aspeed@archiver.kernel.org>; Thu, 10 Dec 2026 01:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Ic9XTZrc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlFsL33Mkz2xqv;
	Thu, 10 Dec 2026 12:45:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796867142;
	cv=none; b=KrfICoXNbw/eZK0k8nPN38QftKdFgFXlDO1TPQkpHGMiPZzeFYAdi2xw+soqDPOTjeaM9dpVPaRp52VATKsavAuK5XG01/9ZAw11lNOXekWDA49mbGlpHMzPNZ3umjBnnRRisBWbIVppraYlsceaws2Kjcxz5vTCacf3lCptRizg/UycDIs7vRet5IGr52JJWDHUphoqrNWjDbIljDa7MJBVDJ4E4qY5AH6RoiEilhaDsc7Due0pc1TD35TlFrci5jY6Uh+S/Hll0j/6qGrlgjhTTEk9eDn2bTiybDrYSdk7WOczWvrDdsUU0aBm/48OKBntAnAg7NmCpjpbaMt6mg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796867142; c=relaxed/relaxed;
	bh=acvPXPpIIrFe/Gzpdn6SePxnPzM/HCDpgCGOVi67g3E=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=WC7uXqeCby4rlEGoYZRDA4DZyYnWRcEJqegjCCwz2dkghinlYW01OwyE6Niv6RA4tMBJE5lZmJhneyvofGif+/6OzMdccCvrR3MVe5ZGcmk3gOFTkFryWXtyTZCJU/NmbU7ZxwY55IxQ0yHoVTSt5gP8yToTqYpLT0cELYhDiGuOYSEQYDahERbSE8bnBmbMQh3mGUAOmQv2kH+mCBm7NnHhsNLFoahyuPgfejJoX8OrN6bB1/vBNm4dQZcsnuaoCK6Z74vtqNOTOEW550KijXlbbXBVpYfioiDBTj4bEVNN1cM2nNht5WH5LLdFjX4LcAxzAxJN+QEIbpM94M272w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Ic9XTZrc; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Ic9XTZrc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlFsK41l6z2xmV
	for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 12:45:41 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796867139;
	bh=acvPXPpIIrFe/Gzpdn6SePxnPzM/HCDpgCGOVi67g3E=;
	h=Subject:From:To:Date:In-Reply-To:References;
	b=Ic9XTZrcHHx4HBSks2gCb6TCqafDKJwCogGT0IB8Dhd7ip97abHHvKQ2ONUEsvu5b
	 hGCqfnl6zZxhRigfiY4olqVHRZ1Xhg0IXh5mjCDoUPnGfUW+iRkSfv0GVcFoXWhl4H
	 BmIdQOcnRO1HHGB87B2JLTHVUJjWXQJncuKPkNJU5573fs6sng4i34Fr+HDaa1YotZ
	 5BByt1rHsFS4Xs/miNnBZJS6yR26rpaWNNg1pJy87WoKWZu/D3jXVh9IBqVDZjarKK
	 VWOVlT3qTcaCyatSKc5Gh9jYjIrtwJLhA6ZN51apfaDd6Yo+D9NK3dMrlRPrsA0zK2
	 n7KjPMBS+WXuA==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id D433B6017F;
	Thu, 10 Dec 2026 09:45:37 +0800 (AWST)
Message-ID: <fa1283caf07353f82d814ed8589f5fb01fa09a94.camel@codeconstruct.com.au>
Subject: Re: [PATCH v3 0/5] ARM: dts: aspeed: santabarbara: Add system
 monitoring GPIOs
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Fred Chen <fredchen.openbmc@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 12:15:37 +1030
In-Reply-To: <20260807083415.672008-1-fredchen.openbmc@gmail.com>
References: <20260807083415.672008-1-fredchen.openbmc@gmail.com>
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

On Fri, 2026-08-07 at 16:34 +0800, Fred Chen wrote:
> Update Santabarbara Device Tree to include several GPIO expanders for
> NIC, Switch, and system monitoring.
>=20
> v2 -> v3:
> - Reword the system monitoring GPIOs commit message
> - Disable power monitor nodes for ICs that now have multiple vendor sourc=
es
> - Add GPIO line names for the JTAG CPU debug interface
> - Add SGPIO line names for MCIO thermal trip monitoring and UFM read-comp=
lete
> - Add a leak-cable-presence IO expander on the module boards
> - Link to v2: https://lore.kernel.org/all/20260421130344.2751662-1-fredch=
en.openbmc@gmail.com/
>=20
>=20
> v1 -> v2:
> - Add system power fault alert and E1S GPIO expander interrupt
> - Add switch board SKU IDs and power good monitoring
> - Add NIC1-4 power good monitoring, reset control, and fault detection
> - Update the commit message
> - Link to v1: https://lore.kernel.org/all/20260129073749.3155383-1-fredch=
en.openbmc@gmail.com/
>=20
> Fred Chen (5):
> =C2=A0 ARM: dts: aspeed: santabarbara: Add system monitoring GPIOs
> =C2=A0 ARM: dts: aspeed: santabarbara: Disable power monitor nodes
> =C2=A0 ARM: dts: aspeed: santabarbara: Add JTAG GPIO line names
> =C2=A0 ARM: dts: aspeed: santabarbara: Add SGPIO line names
> =C2=A0 ARM: dts: aspeed: santabarbara: Add leak cable present IO expander

Reading through the commit messages there are multiple mentions of
design changes. Can you please split support to provide a devicetree
for each specific design revision? This helps us be crisp about what's
supported where, and where we care about backwards compatibility.

I've asked the same of Colin Huang for the AMD Anacapa platform. Please
look through the discussions on the list.

Andrew

