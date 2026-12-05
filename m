Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B9A606A322
	for <linux-aspeed@archiver.kernel.org>; Sat,  5 Dec 2026 01:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=untGwZ7k
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jh9D84fgLz2xwP;
	Sat, 05 Dec 2026 12:06:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::1133" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796432776;
	cv=pass; b=J4YnxA0sAvBV6UcQE+IkTGnOVAVSb30Anus72Zqk3Nmc/BcI81C8zitE8kW9jKV7JgvPg8+U7yeF9CjMu6ypvJ1PzisXpBWyrEL6W02EsPnQaVjRnxLaPlzSCEEhKF9I7vRQ1DUOGWgjRhsDfSBsH0I0JiWa93+Yu/wn4Wb9XGHIKx4BBpY0TuDWmLZIGdJ6MKY7ECbYlVlAIwnKDKupZyRnMw1hv2IFRjF/XSVhQIgOq1cMGTiY03utQLvDSf/DrLWkMKvh4oUwLGATKoiOkJlq4HZy9jf4jc+Fe9Qn2iYXLflWJ3SeswqYXkUzpFracLOJDxJWHNGK+/OPVFAlwg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796432776; c=relaxed/relaxed;
	bh=Mal6H+s5kQzkiZjrzMWdbtxezc37L9cess2+xOcjZEs=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=fjerIRYZVn1272yMUZ+ehxWW1s9+hRfBoHVg20cEXIKgo2LrNYGGTF3Xa3c21vRaAL204Emuq1sqjqWZW4XyveqWUc+sm7VEEqHafmUh/OYXKLrDhFe84dzjz7hGHRJh91lTycXf6qR1VAc7WWiAzRRr3H2hRYQ1Yove6RiSefUCqOHng38DXM2SPeFARngsZWxURx852suSlmULrtDIFDXLCd3rU0EuJRCjSjFy9VAEaxs7N3Z7NLmakKgVCo/Bm38kMoy2jy+ifsSsIXzoHMHnZ5KA/oIKfetYEKcfOTy1q60OIrhDSweoFmd46wJxe62C9no+OVjsvUpm6Oa6jQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=untGwZ7k; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1133; helo=mail-yw1-x1133.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=untGwZ7k;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1133; helo=mail-yw1-x1133.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-yw1-x1133.google.com (mail-yw1-x1133.google.com [IPv6:2607:f8b0:4864:20::1133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jh9D75grXz2xmV
	for <linux-aspeed@lists.ozlabs.org>; Sat, 05 Dec 2026 12:06:15 +1100 (AEDT)
Received: by mail-yw1-x1133.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso14157857b3.2
        for <linux-aspeed@lists.ozlabs.org>; Fri, 04 Dec 2026 17:06:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796432773; cv=none;
        d=google.com; s=arc-20260327;
        b=m1BJ+kobWhVh5A4trKkYlXvOsvTArnbDudBJ6IxluJGja8FJHlKipHEvZs4ZuL5cXw
         W19Y1TLTOpxeR6zH76gEf6TyMDragQ5bf4wh7RQ7cCCaf761M/X50cB13hagyOb6LzG6
         xBDnW4+EnCEwahUssolwM/kV9LvbiRZMibsapvSVOA8rB57KA/qT9ueXyX0QulEDav2M
         IEIaxWJRBH0BTZwWnaozQXiCI5sAgCxxznqtcLQbpl7qLeSVmxPT7irrbctTFVVj1huH
         aJIj+THjtyc779pwG4TS4Tbd3mcS9i08IJab/zYLQds2Ijrkbz0UjA/dvrc9BChiewW0
         xRVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Mal6H+s5kQzkiZjrzMWdbtxezc37L9cess2+xOcjZEs=;
        fh=JaHDmrRLP4X7Zz/jogXT672t2GfsoKDzzzmSeIHe51g=;
        b=DnTWvsMQ7Qn31Rb5VClyHlcGPXP3MZgxmw7lfmY+Fe4y3AJWJ6nI6QTleEhegpG2aS
         8zWTOPNUu2nhQdVt1spu5Lt1kPcN4I0aR3GnY3wdNVYfWazqgH+ngHb5ThBrGMio6MkE
         VKrYwrNaUYfoqfNJeOVjNFFZiTWR7i/1I0SmNCWhcvJjeSfUh3a3k81QbRLI7V2nHSmf
         lPNlvRoiMd4Ivr6aMt2pthzBQNoQUNO+zzOHM8dvzbU72YUKglraTGW2aJICB77GS5m6
         ltihyAU9KaLOF/oKyOkoPcdJb8Pbi8YnPNi3Z80uoX29wbYeCRenMkAMpjKWHzU0Vq1f
         A1LA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796432773; x=1797037573; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mal6H+s5kQzkiZjrzMWdbtxezc37L9cess2+xOcjZEs=;
        b=untGwZ7kUF5Xue3RKwIkPeUGtWO/qcqb9Fk2S5lL25XPexBqaBX5do8HgbFIuVFE7C
         1qmHEPUzqecntuovyd7Y/5Lvry7L3Gumtjz7elOgUHHrrFDrjB7Sdy02UDQw+fMIbD2f
         mhFQCehk1CiaGzhoIwNiOZ4iX5QFvcOzqsfDSJgGt59xoHwX+TKiwRsM12jOlTgxba61
         wAoRCondvuxqDUO44ohp/PI5Gxbcw+c9yNx1fE1iFJyqLevxFJHc5MFFpborn9gq1STU
         pZqh/VW5vaHMI723157WLUAHECDCK9RPURVFpiVO24X4ndOh1UmEmcdyzZqdkWDbmDoC
         D9VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796432773; x=1797037573;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mal6H+s5kQzkiZjrzMWdbtxezc37L9cess2+xOcjZEs=;
        b=0zWjeAwmTUL7P2KIvVvRFJ/3NPiO+TTqNatHPS74cIGopCgp0QmvZN8IKvwuAZMvnQ
         4nFPD+kFOJt3Unth6qU0yPCMRme6mcHAbWi2amHBnze6okVROGq2wPuZZ/tn8Zi/mM++
         U60dJeAkN0JF6wMhc3olrTQXuLWpmvOXxpp0aFFNabcAQwW463dqliHewaOdAQ3ynZHF
         TWmDXolftkFdLG7Lh5Cy6W8wIz8fVfwhSangx1rXmtHOXR6h2Sqr7WT2WbvIlUX8SE9W
         enbUf8clxfRohmxoLrXcazcRIHLr75tZXwQnO02WsBZNBAodhnTsoquIv3/L7EwC1v2q
         utRQ==
X-Forwarded-Encrypted: i=1; AL+hErEf9ejpSI2731RBC6u3Z9njP839YyEqmeu/Y+0lo+7IJrObfiM9PjRznJGkFlVeQWT7GfjJxKuqTEDZE8Q=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGZetHLUWtqx9YRWV6PpxoeaW+85jq/7yL/4yhvGn21CvQ/agzI
	K3jo1sedF2QWzrZPxb4mIsayXWVrzLujZT/75teQAM9C8a5Xo+IryqcIhTyGvFLfNU+hMvfa4uQ
	iGT2aFJKJQJZdPFzTgvXTcstY9exaF1M=
X-Gm-Gg: AZFdTZdK6mWt6xUxb/i6ibOSCsLpLy3+rvCF63Am4M8Oo43+mOKsC0HQPXAOW2DhnDq
	hqU2Tvh5ixUss359TI8dORWpsNT4xzWN3cmfvoXBy5PIneQPfKCRYOCKMA0V5+UE3zGDTIWXm41
	fw3CiYRI123IHj8DcMQVR7QwvDTiwkIbbnaadnEeIZWzC7k5Y+fGJ01fXYMqrD6DYasULe3tT4g
	npSgJA7tgLFNaHWX5EW1U0tFzbaCDiHtWnFHeGIpFkGCPSAeqUoExZPLnY9guuM1lkG9PmZ0IMg
	G27+GWPnJ82DDR6iTow0ZTQFc2PC0uD1GkuUaGJHp+Hcs32K93G30XI1j8HPiodf2pBFhS1iiEl
	5jhPDS+KAz/te8lkPzEZRU5U8h1SF8rYcGUJFGCA=
X-Received: by 2002:a05:690c:f8b:b0:8b0:a352:f994 with SMTP id
 00721157ae682-8b66065858dmr22444437b3.10.1796432772835; Fri, 04 Dec 2026
 17:06:12 -0800 (PST)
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
References: <20261127025817.20090-1-prasanth.padarthi10@gmail.com>
 <20261127025817.20090-3-prasanth.padarthi10@gmail.com> <9c7e2c877422850b71221efc3c1316157e563a90.camel@codeconstruct.com.au>
 <CAMFFDGgU2rVreDZp53e8Kviy247omqNJCLTRZrVv03nfCm7-SA@mail.gmail.com> <e92989540519f4c136dae00d8d1d7cdaf1530b5d.camel@codeconstruct.com.au>
In-Reply-To: <e92989540519f4c136dae00d8d1d7cdaf1530b5d.camel@codeconstruct.com.au>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Sat, 5 Dec 2026 06:36:01 +0530
X-Gm-Features: Aa3M54oollGDLR520BAnxs8nzSejBUTNftm3ymYh2jqscmuCdm92VikIFngqMWM
Message-ID: <CAMFFDGjAazObZQp2G1N+RZNNbnRwm3PMxW6_txhh_Mc=8UwMDA@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] nvmem: aspeed: Add read-only AST2600 OTP support
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Neal Liu <neal_liu@aspeedtech.com>, Tan Siewert <tan.siewert@9elements.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

You=E2=80=99re right that this driver never writes SEC54. I retained the
per-read check because Neal clarified that the register is monotonic
and may be increased by firmware or another privileged agent until ARM
reset.

Our board had SEC54 =3D 0, and we did not induce a protected-read case,
so we do not currently have hardware evidence describing the
controller=E2=80=99s response to such a read.

Neal, can you confirm whether Linux is expected to coexist with
another agent that may increase SEC54 after probe? If not, I can
simplify the driver to rely on the fixed NVMEM keepout and remove the
live check. If such changes are supported, I propose retaining the
conservative per-read check and returning -EACCES before issuing a
command for a sampled protected range.

Regards,
Prasanth

On Fri, Dec 4, 2026 at 11:14=E2=80=AFAM Andrew Jeffery
<andrew@codeconstruct.com.au> wrote:
>
> Hi Prasanth,
>
> On Fri, 2026-12-04 at 07:21 +0530, Prasanth wrote:
> > Hi Andrew,
> >
> > Thanks for the detailed review. I=E2=80=99ll address these points in th=
e next revision.
> > - fix the continuation indentation and unwrap the short bounds check.
> > - use readl_poll_timeout() for idle polling. The 1 =C2=B5s delay will
> > remain only after issuing an OTP command, as required by ASPEED=E2=80=
=99s
> > clarification.
> > - reject odd addresses in the internal pair-read helper. Public reads
> > may still begin at an odd word by selecting the containing even pair.
> > - move offset and length validation into the helper that performs the
> > arithmetic and copying, while preserving zero-length success and
> > overflow-safe bounds checks.
> > - ensure the failure latch is checked before any further controller
> > operation. Probe already stops after the first initialization failure
> > and only performs relock cleanup.
> > - consider the mutex annotations and context-analysis support for
> > state protected by the mutex.
> > - inline the single-use initialization helper if that makes the flow cl=
earer.
> > - use devm_kzalloc_obj() if there is no compatibility concern with the
> > supported kernel baseline.
> >
> > The probe-time NVMEM keepout covers the fixed CONF0 range. Neal
> > confirmed that SEC54 can increase until an ARM reset, including while
> > Linux is running,
> >
>
> Sure, but what actually increases it? Nothing I saw in the driver does
> so.
>
> >  and recommended checking it on each read.
> > https://lore.kernel.org/linux-aspeed/KL1PR0601MB3986A356BD06F98D0FF9AD5=
E80792@KL1PR0601MB3986.apcprd06.prod.outlook.com/
>
> I don't think we should be accounting for it changing outside of the
> driver's control.
>
> > If SEC54 grows after probe and a request falls within the newly
> > protected range, would you prefer the driver to return -EACCES before
> > issuing the read, or rely on the controller=E2=80=99s response?
>
> If we can't rely on the controller's response here I wonder how we rely
> on the controller at all? Can you describe its behaviour when you try
> accessing the secure region?
>
> Andrew

