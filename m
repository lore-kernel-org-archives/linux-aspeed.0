Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B79606A326
	for <linux-aspeed@archiver.kernel.org>; Mon, 14 Dec 2026 20:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ucyfvGv1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpBJN0WlRz30FP;
	Tue, 15 Dec 2026 07:15:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797279348;
	cv=none; b=nen/h6gcIrpXOOAMLOkvHu3BZRPO7Ukl++/EA5vz4rPNs3FfinWMRsr0HWoIoNFNMPuYg+GG0yJDGVQ77wtteEYbIR1EEcoeYn0Oc40SeCPVHBfW4Esbl+ugxV0BVkcs49bOwifkV+emvqiWqAcv2am/Hj0d14li2sVvNAXYIDZ5kTW+MJEScqpZ5QXrtS/YPiBlsAJ3YAv+fuztXEFu7BpUDSrb+6iy23vQlvYOpkTCV0bpoD+JFMqi6NJVj0OGtRg1ehSjYwoHp+Vj5ukAQYk3xy5Lvaps9SEzY+yZ23WFiVTz07RHOlOXb1yJ6EO5bxO8uL+CGdSEcSELJJ+GbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797279348; c=relaxed/relaxed;
	bh=0fHI3O/taLLU8cAcc2C52szSuOz6SQhzxYmxcc5/Dlo=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=UywQ+76UaW86+R91wuPzOFttE3pUC0vryuaQ4TBDY8AiV8vaJkKL6r8liwpD6mCDso6bj63S/gpigBlIPF1fKoGlHM3uiGurUA9u9LJaEyYJ0mqq3JgOMgbhzogtHPI2WPtqw41X/ntK6w7/pKXDHKptPN12FBZIjmpm/IF5QDJ7hoQocaSkIzkJWIYWKy2grvuqN9AUnHIQ+dGFllH2DnVMXUuYSwrLXzBeoY/37R5x09yEDSDtsc9o0vv1EnJ/FblnBTofzrAPaK4CeBT+4q8j3IescaFeT9be3YsHanP7C+J3pKF33YAM7uTzxuiRZHxLCBRAlamWbHG94GOKOg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com; dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ucyfvGv1; dkim-atps=neutral; spf=pass (client-ip=185.171.202.116; helo=smtpout-04.galae.net; envelope-from=alexandre.belloni@bootlin.com; receiver=lists.ozlabs.org) smtp.mailfrom=bootlin.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ucyfvGv1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bootlin.com (client-ip=185.171.202.116; helo=smtpout-04.galae.net; envelope-from=alexandre.belloni@bootlin.com; receiver=lists.ozlabs.org)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpBJL40s3z30C9
	for <linux-aspeed@lists.ozlabs.org>; Tue, 15 Dec 2026 07:15:44 +1100 (AEDT)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 2F4F4C0A2BE;
	Mon, 14 Dec 2026 20:15:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8074B60223;
	Mon, 14 Dec 2026 20:15:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3C5B3103C1A31;
	Mon, 14 Dec 2026 21:15:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797279334; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=0fHI3O/taLLU8cAcc2C52szSuOz6SQhzxYmxcc5/Dlo=;
	b=ucyfvGv1bUDSYz14ToYiunGXlXdBWdRQcjXVdqV7d5Qmu4LHk/EI15/iB9Ht8UILeWpCaF
	EDUhw+JKIwtmC23htWYklDL8Z1ZZ3XUk1ZQ+J2aphSp66aJmHlraNkCMUSqdv2fyawEs25
	r1Qjfb6QfZ5VHu8qnof3BBgn1pV9ht/fjndoHLgTXKDc4GZI3nZzYKpiF6CPn5wjDDTppY
	AGhTZvPJitraWtu7w6tc3lD2lTu4bZeMwJmxb/CRkE6b3Y3fZvEBOQSFpW1TDhEwIxG6HZ
	GRE5/AsRpe2xqaRLYTJpWMW6tItD6iCb/RKczq536aa1I5gBGddlpUn+P6qw+Q==
Date: Mon, 14 Dec 2026 21:15:27 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: "Shulzhenko, Oleksandr" <oleksandr.shulzhenko@linux.intel.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>, Frank Li <Frank.Li@nxp.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	"tbevis@amazon.com" <tbevis@amazon.com>,
	"linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-aspeed@lists.ozlabs.org" <linux-aspeed@lists.ozlabs.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: =?utf-8?B?5Zue6KaGOiBbUEFUQ0ggdjMgMDEv?= =?utf-8?B?MTBd?=
 dt-bindings: i3c: Document generic bus timing properties
Message-ID: <202612142015278a7a867e@mail.local>
References: <20261203-b4-i3c-hci-ast2700-v3-0-e8b9553560ed@aspeedtech.com>
 <20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com>
 <c8c02595-f61b-419d-8f71-3f540e3299ee@linux.intel.com>
 <OSQPR06MB7252AC140445A0B26107E9DF8B532@OSQPR06MB7252.apcprd06.prod.outlook.com>
 <axxQKtm2ZI6FIpPs@lizhi-Precision-Tower-5810>
 <ca2801f7-7335-436d-a9e5-f3b53d8b2229@linux.intel.com>
 <ayBL30oxLQaQpgiw@lizhi-Precision-Tower-5810>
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
In-Reply-To: <ayBL30oxLQaQpgiw@lizhi-Precision-Tower-5810>
X-Last-TLS-Session-Version: TLSv1.3
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 15:04:47-0500, Frank Li wrote:
> On Mon, Dec 14, 2026 at 08:48:38AM +0100, Shulzhenko, Oleksandr wrote:
> > On 12/11/2026 8:34 PM, Frank Li wrote:
> > > On Fri, Dec 11, 2026 at 10:45:24AM +0000, Billy Tsai wrote:
> > > > On 12/11/2026, Shulzhenko, Oleksandr wrote:
> > > > > Hi, would you mind submitting this binding separately?
> > > >
> > > > Sure. I'll post it on its own, with Frank's Reviewed-by and the
> > > > description style fix he asked for, and Cc you. The AST2700 series will
> > > > then depend on it.
> > >
> > > Needn't post it single one if not other person depend on that.
> > >
> > > Frank
> > >
> >
> > Hi Frank,
> >
> > I would like to submit the patchset for implementing the same properties in
> > the DW master driver. Since this particular binding was reviewed, and HCI
> > submission may take more time I asked Billy to submit the binding
> > separately.
> >
> > Would you prefer that the binding remain part of the original HCI patchset,
> > or is submitting it separately appropriate in this case?
> 
> I think alex can handle it this time. Next time, combined in HCI patch set.
> Alex can take partial if need.

Either are fine, but it is still missing an ack of the DT maintainers.


-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

