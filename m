Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68737606A329
	for <linux-aspeed@archiver.kernel.org>; Fri, 11 Dec 2026 09:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NrrA3b+Y
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jm41N4Py0z30M6;
	Fri, 11 Dec 2026 20:25:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::f2c" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796981128;
	cv=pass; b=fklyawWy3p+PKHGNtbh8Kb8EM5yzibcXrvHnZhzIGUQJhbqKAP/Aboq+9155CfOvO7aWbFAXnGsOp6GNHYV2uv9ivujka5L5f4NruWe+bW7TTDmdi1wy48/GL+Z61jPgqcT5HKQERk6OleqmXr/r7SlSAfWoPByfJ68oAhv6Y64SnAL3Li6GHpbOwMn0nkyZLCSMYv3EGPAymz8os9p6Tmz4pxO6II+NHEoTPnf2WrfHqWfmk7wQdWeTy1q20VecGRSLdnIa2BurTndwrG5ohwslOxqvbrC7HRKvP/TlkKKxVY1eUanRpZErdTeS6WHkjtf3HZC0xkdi1nxkxkppzQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796981128; c=relaxed/relaxed;
	bh=ZSgmvmBu6o0MYwXACC7/7PU4wrVhhp4Q91fNhYf77gE=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=LbEQSPNz8tfii+BoDU+tB/hIIsWcmVCSL7gKzIrpb7/sveb4ArVkCLnTUiCixJL8iS25PZH2zheNP/sHClzEPQLFi+waPGsZb+ZAj4NxSI5MvDYDGYuBiKMPH4M+8Tz6mKaekz9R0Kkw4E9bFtXzkQGAXDjmpQaNeemH4uAi2giZ6AKo1lYYclJRtnaWxFjEAbHdWs0q9A4Ienx3SdFSb1R8ayrx7kIlCk6DdI+zhEP5ragOr6JZDfus/SLcfX4MWzq+IiSiAzf783l4QssEpsBFUvbeJo+d3TrmlzrQrAZdGJoKThXlVf9hbbomm/jjus3x/Aa8YVRsPqTPVYNSOg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NrrA3b+Y; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::f2c; helo=mail-qv1-xf2c.google.com; envelope-from=potin.lai.pt@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NrrA3b+Y;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::f2c; helo=mail-qv1-xf2c.google.com; envelope-from=potin.lai.pt@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-qv1-xf2c.google.com (mail-qv1-xf2c.google.com [IPv6:2607:f8b0:4864:20::f2c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jm41L6nrMz30Lw
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 20:25:26 +1100 (AEDT)
Received: by mail-qv1-xf2c.google.com with SMTP id 6a1803df08f44-91c847584b8so4229166d6.0
        for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 01:25:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796981124; cv=none;
        d=google.com; s=arc-20260327;
        b=nQOPf14lHHPPFXtnYILtH1SnYtzjjgVJ1Mv2q21/po5M7u9MZemBN9RPgmtoCbGVNo
         gQ9vN2CNPTX3NCMAokZ9ySI+nY8X2bXZognIMUSxNj903PBsXyEoHR3ZsW8sfSrNgMv6
         8aGMPMEOgnuXN8cBBiRwg0CcDW5l5TqNr+2EvcTnpiRgqNKMMzy4BXqovzIZveQpVa2f
         oLzi5fZqbKV94qwA7cCakYTrUdKoviU/1H4pjuEuuqo5P28/ERkwxR6qodMMo+9rV1ch
         kpkDvhajhWIks8baaVAq1aOm9W0QHb6KtmzkWWciA4nOa5+uQ7wYkGzEbJcbEzYeQnqb
         NOnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZSgmvmBu6o0MYwXACC7/7PU4wrVhhp4Q91fNhYf77gE=;
        fh=QoPcnRD2AKk5Iryw70lTvyBDQvmg/3YYu03JYjEKFwg=;
        b=mpE++ecgtDQOHemfvlNZOKM9nkQVNoDT7I7HJfgIaB7KVVYKX/udBJKewsn0ZAxqsM
         g8r5p77syZNQwQ1I49/SMi3RvIfCF/DIDrtZLP9H3IIc3rAMNyC3iZfMbGu4yDUiSkYJ
         acegnhSkzdAKhob7t10ndjQZKSKQ5ZfKeCaI0R23CskCq/5NscG6+NKzYQjo/kIW70XY
         JGFevCSJJWnDbJZGehTiFxzn+7KbvBgLsu3ytOuECdThwT/KxFNYn7VDplloMFN+L/jD
         hKwL6ome7XoY+pzBbKc0eG2d+EVnk2WzUqawW76Y77sbes9C0anwewyVgkzKcbK7ABtB
         VyhA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981124; x=1797585924; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZSgmvmBu6o0MYwXACC7/7PU4wrVhhp4Q91fNhYf77gE=;
        b=NrrA3b+Y+fg7+4WsLjQYbKko6dWmry0HRD/aUdsx1NskkLeHG8R4nPtPYHc2WJ8li6
         d1Q+pOfR2vqB6uG03lEHByNEMtPrvVKAdgTgjslOZUIEmCH/luiuKpH49ryA3DbjgPJS
         rsEvjbUUYgjhlhgfSHPByeKactQIvio4wMyrD5jd498JzkcqvjITXwZUlHsRc7oKxj3h
         +TXYjnfP4VWwHZ5JieWy7HJ5SqwGA4n/bngRyynMsjX9tY0+CBCvlyBcd+fA7UOYvknC
         I/BC1OxrB6UfbBHarPnDSLVmvYWFLrGYNEd6XaB4nZex5s+F6EqC6bizT5nFOl7KuE5i
         dP+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981124; x=1797585924;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZSgmvmBu6o0MYwXACC7/7PU4wrVhhp4Q91fNhYf77gE=;
        b=H2HpVWTnLiKz2j1LlevtVlHy6zC9SEBJujEZcxY0tDmHKCUcA0bx5FNyzyd/D4YsKC
         FGcLvgBz92OlUAZ+vanDBzZsFtu8RtR5IZ19CabzzuSIRh63sxEwhhhhTZRddoSnrkPm
         O/T7XAMz5v1mOF5+WjKuVCvGsWNnv7Zci/BWsQ8M5Y9pG7n5Sfiu+T8r8f/+LtdKHaiX
         Qq/qqwE9Z6EPbqEhjcHJPZUiCO2M60uxjSy9NdNg53HkdKllHywq2tTdgXCLV6sMc8b4
         9I5k6CgDiFojYVX1VOz0OGEEfgDe3KujfyKG8+50smFmOdO23OUtNBfnl63eD5wftTWZ
         hAYA==
X-Forwarded-Encrypted: i=1; AL+hErHPBiQY4SMe0UxfyTxiaZsblM8y0mSQjnc+tNJrbdJ6punXERqRWarO0Ur9rKlQtibBn1H0momA2/9Jhb8=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9y5P3bFA8cEnEW0zMbzZ8da6MtY0ewadEdldp2mMQO8AdYx1ck
	yvBaA12OEwtlof8cnPul+HNa8PO5L0eAG1sxDhTMJNH8wb0DpZ9rLhCI17LqRIDrjazSZk4wSQl
	gu7IW9htw4RXFTEMBIYIfKWGj+97YLdfH/bTi
X-Gm-Gg: AZFdTZeKpM6DfemmD4nczzZQwNXzCVIC3T+kvaGDJBuiGx4UgVt747wNgHOoqBOR9uP
	BzL/nRWq8uJ8GIc+f46kMUlfriGn1Ii4mzSTDq8GMm4AIS3S/kWzcMLaLgZJp1PbhDGypKcuKIb
	epEhDwQMI7lTvsU5PyswP1UOuCs8wj9KZqUIbQlGCXUqbiQMJhltY3pqimqs+8P9lMk7pJS2tPE
	wkFEDHAwNDfNMYso6bffxMycXDnshpj7O8/JUGjVur7b2dr/gVosuqUWDItcF/ZZX0dlWpTSR3C
	Ms3MycQVX27hZQcWsNb/DSNUr3NwffQEFPqeVnVSBBwbbguS25rG5EZ9TnNYreML5BlT6C37twe
	96tpH3wigXzS/7LJZMm/uEyUcD8A0DPU/0VZ4/Zo=
X-Received: by 2002:a05:6214:4012:b0:91f:2374:9b65 with SMTP id
 6a1803df08f44-923eb44b090mr7886236d6.21.1796981123809; Fri, 11 Dec 2026
 01:25:23 -0800 (PST)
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
References: <20260730-upstream-sanmiguel-remove-hsc-nodes-v1-1-f0308eb8a00c@gmail.com>
 <cc9214efabf9b4c8b1fde7d5db79af57db2d7fc4.camel@codeconstruct.com.au>
In-Reply-To: <cc9214efabf9b4c8b1fde7d5db79af57db2d7fc4.camel@codeconstruct.com.au>
From: Potin Lai <potin.lai.pt@gmail.com>
Date: Fri, 11 Dec 2026 17:19:20 +0800
X-Gm-Features: Aa3M54ozQMUWywE2d6uwh8kTC28sCDPOOTvgAiOmO_iBOCcBVbwvVdwlSLyNBng
Message-ID: <CAGfYmwW3sZ4O8F9LGrEuEnEL04DPpz-DkF3i-6yHOzyCWiz5Fw@mail.gmail.com>
Subject: Re: [PATCH] ARM: dts: aspeed: sanmiguel: Remove HSC nodes
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Patrick Williams <patrick@stwcx.xyz>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Cosmo Chou <cosmo.chou@quantatw.com>, 
	Mike Hsieh <Mike_Hsieh@quantatw.com>, Mik Lin <Mik.Lin@quantatw.com>, 
	Potin Lai <potin.lai@quantatw.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 8:37=E2=80=AFAM Andrew Jeffery
<andrew@codeconstruct.com.au> wrote:
>
> On Thu, 2026-07-30 at 21:11 +0800, Potin Lai wrote:
> > Remove Hot-Swap Controller (HSC) power monitor nodes from the DTS.
> >
> > Due to design requirements, the HSC driver probing is moved to userspac=
e.
>
> Can you please elaborate on these design requirements?
>
Hi Andrew,

We received a requirement from another team that both the MPS and TI
HSCs need to use the same I2C address. Since these two HSCs cannot
share the same driver and their I2C addresses conflict, we are unable
to define DTS nodes for both HSC sources simultaneously.

Therefore, we have decided to remove (or disable) the HSC nodes from the DT=
S.

Thanks,
Potin

> > Removing these nodes from the device tree prevents kernel-level automat=
ic
> > driver probing and allows userspace to handle HSC device instantiation.
> >
> > Signed-off-by: Potin Lai <potin.lai.pt@gmail.com>
> > ---
> >  .../dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts   | 44 --------------=
--------
> >  1 file changed, 44 deletions(-)
> >
> > diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts=
 b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> > index 3cc6e772cc8c..98f224d2c091 100644
> > --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> > +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> > @@ -442,50 +442,6 @@ &i2c8 {
> >  &i2c9 {
> >       status =3D "okay";
> >
> > -     pdb_mps_hsc1: power-monitor@10 {
> > -             compatible =3D "mps,mp5926";
> > -             reg =3D <0x10>;
> > -     };
> > -
> > -     pdb_ti_hsc1: power-monitor@11 {
> > -             compatible =3D "ti,lm5066i";
> > -             reg =3D <0x11>;
> > -             shunt-resistor-micro-ohms =3D <1000>;
> > -     };
> > -
> > -     pdb_mps_hsc2: power-monitor@12 {
> > -             compatible =3D "mps,mp5926";
> > -             reg =3D <0x12>;
> > -     };
> > -
> > -     pdb_ti_hsc2: power-monitor@13 {
> > -             compatible =3D "ti,lm5066i";
> > -             reg =3D <0x13>;
> > -             shunt-resistor-micro-ohms =3D <321>;
> > -     };
> > -
> > -     pdb_mps_hsc3: power-monitor@14 {
> > -             compatible =3D "mps,mp5926";
> > -             reg =3D <0x14>;
> > -     };
> > -
> > -     pdb_ti_hsc3: power-monitor@15 {
> > -             compatible =3D "ti,lm5066i";
> > -             reg =3D <0x15>;
> > -             shunt-resistor-micro-ohms =3D <321>;
> > -     };
> > -
> > -     pdb_mps_hsc4: power-monitor@16 {
> > -             compatible =3D "mps,mp5926";
> > -             reg =3D <0x16>;
> > -     };
> > -
> > -     pdb_ti_hsc4: power-monitor@17 {
> > -             compatible =3D "ti,lm5066i";
> > -             reg =3D <0x17>;
> > -             shunt-resistor-micro-ohms =3D <500>;
> > -     };
> > -
> >       pdb_ioexp_20: gpio@20 {
> >               compatible =3D "nxp,pca9555";
> >               reg =3D <0x20>;
> >
> > ---
> > base-commit: c2b9fc3f7091157518a3ac2282a0a8bc797c227a
> > change-id: 20260730-upstream-sanmiguel-remove-hsc-nodes-b99c93ec0d9b
> >
> > Best regards,
> > --
> > Potin Lai <potin.lai.pt@gmail.com>

