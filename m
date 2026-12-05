Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF08606A32C
	for <linux-aspeed@archiver.kernel.org>; Sat,  5 Dec 2026 01:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gpLIiZ9a
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jh9BH2CwXz2xwP;
	Sat, 05 Dec 2026 12:04:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::112c" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796432679;
	cv=pass; b=FDag0ZyeqZUw8l9ynlVv+OsRUVxeUWlvB4NrzaVCY2++44yjNfQv6OlF6aFQ6/v04a4lgE28dgBB3J4AWNZOuVc/FFQ3BaGYYwVq6/HpnvsTWFBY5q3/5AZGRraIp/9s7HcQPaMVbQWXScuDgDsX+8tnEcbb0htbpQnKwPHfxCmxHXULltHfJwy3gaQ+wtARXkPkL6YJyZfLQkWKUPwAK6ps0mFVR8R8Hr+exN4fMbt6S8jQjjotDx8U3ZEr/MqBrmPUdr+oQ1UujUXS6vYFvA9aL/F7ACQmnG3dHNN9YQ5YSM+1OLycihTesxBSK3SwDPmFFladPzcuxP3LYwfwYg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796432679; c=relaxed/relaxed;
	bh=dUZc2R9euBRXDI0rtG2i76outZIulZ+y8t+zVo+1Wio=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=SWd5Cl7/mCCSwiFEAhBH+hGJ/tySjIpOICrcq1zDDirp39ALvgtgcrqu85MiWrcRsQbIiOu16ySPLy7P6IO+BST4cjKQFpedpjQ2mBzXc6CHvOTHRnfENijHGIUnoyH/GiLYRf55VOlrSuPipGApGrnLFa13AU3SKPjYSFWjYK1Z8JszSPRp5WK8twOe/UYMp/npQmQY2cDA1oVhGU9PvEPIVRehfAZOTAaIuA4RPgooPOV9rPY02LdS3tpomlgoAo81bHuusQgv5aV3Jv4nYKPFvvGCBNOLzc0pEdryDYQ9GHmDYbd65EFfLFCMopJIHTx9wuq8PEa+UoQN24ED1Q==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gpLIiZ9a; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::112c; helo=mail-yw1-x112c.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gpLIiZ9a;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::112c; helo=mail-yw1-x112c.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-yw1-x112c.google.com (mail-yw1-x112c.google.com [IPv6:2607:f8b0:4864:20::112c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jh9BF3Dhyz2xmV
	for <linux-aspeed@lists.ozlabs.org>; Sat, 05 Dec 2026 12:04:37 +1100 (AEDT)
Received: by mail-yw1-x112c.google.com with SMTP id 00721157ae682-8b4d86f5328so11436597b3.0
        for <linux-aspeed@lists.ozlabs.org>; Fri, 04 Dec 2026 17:04:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796432675; cv=none;
        d=google.com; s=arc-20260327;
        b=s0BJniEyUiSF3d9px8DOAWpta3QqkawUev4iAj9IKc57rDkih1PYA5zwBz75LQ5rvG
         B1+UR95/4qYlcvASr6Svsbkk78a6VgTjVA3E8UP13pNlXAIxePqTrr5+eyKQK5Vqn8zS
         8BCMAlNgxFHRumNTk/tgGNOiMw9XqL0vDHBJF+2IDKlP5+GXteXNJxQDxno1xQvmbFEh
         iKNJEJrgM9sxdNSkO1UsXKtqVcbxWSmrB1ZacLVy5yp9uK/Icvbcd4VlfsV+p3hkViL9
         QMDKLGQOXRdhNP+z4QHiB9UM32gDXWbRmlJWFZ1JjgaS0hW10LSmfWvsIZfPEdgP2M2+
         SRBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dUZc2R9euBRXDI0rtG2i76outZIulZ+y8t+zVo+1Wio=;
        fh=+FSrnGfmX6tbICosS4jDd+dBA31QtMZqVamP1wdd6iE=;
        b=QpfJfREV8/TSMwLucGazTFq0vvPOphOPeZwlyqqCChLaJ5u1FpkBcFO6EEbzjEILpi
         zG2pSCWU/jbzpngG81b6N9HdbByCrWoPFGA03YIeLVMI2D6cG560KOWsOFq85fc6HTFu
         Mt+YypmPvhLpqiIrTyMKoBxPwjn2kEkPc5rHy+DCWiPmoyGuFZBXGDa/elFlIB2XSjRg
         xEFPDrscnsLOf4X/Ayr89fUfrJIU3CWmYK/GG5qGh7uQmFL9aFWVF0THEaz/kiZ8mHuI
         tHktz/ssKweyyYbfbGTY+l/4u7p/5PzzvW9zY91g43gRPEdzTYp70FnFendzfFvjjWJZ
         +CIA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796432675; x=1797037475; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dUZc2R9euBRXDI0rtG2i76outZIulZ+y8t+zVo+1Wio=;
        b=gpLIiZ9ay44ChgqCFtkpd4//eav2zz0ef2S87WVb9jPPcGSFOoT4MjDKac83Rrhqvi
         uyRRKAv10vxVrP/ti1f0rEOOu/MFQNN7hj0pAEcD7PO/vbXV5cQeCJZyqQPEqVbYVdfU
         5X67cHAz8J1qFOpnUnJmKVQ82qBWD2CLwJCfpqHKwoZRaOlO8kH4laPnv1zp05qHWyon
         oksW2BXKYa2v5bV+b00J18a+pq1vdQlpSKMly38clRR2GNH0ld8CLpxOFH9FWRsUgW/B
         rUPbXTVWo28+nIZdUWWAkGOh0okjX9mosfBjDxysDywGLJxnylXE9Y0vz/tWlUghNDis
         JA9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796432675; x=1797037475;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dUZc2R9euBRXDI0rtG2i76outZIulZ+y8t+zVo+1Wio=;
        b=KkYFHi6WLZjGEsoHG9U66HoLi5bsn7AvCa10HkjDRz184ipNgLg4nJ4yvqkuFy/g/Q
         e4WrcyXgcweKcxilwxxou3kQH8JlzrdfDCEqr9H6Its2HdKVezDudfAqnE09QVPDer9F
         +viN/NKaAdfe617+l5PbSCzt+mSoZoJuJi5Z1eePcYY9hffEFjdXAoFjbHAxZGV7W+Ea
         /9TuQEqZANxmAfk26/1RDZ6CjksUo5+37gc01yUJa1RK2UN/k2yyh22pxdB+QXNNK8da
         yMUYgTIl0ObKuA4qEVtTyyqzve5rV3NFMzHo4Yj231cvP/zRiPxnnPORBKrqnV9WO6Kf
         8CBw==
X-Forwarded-Encrypted: i=1; AL+hErFnbQ4q1kqj5Ntko/93NsMAbhZphuUP/KKveY1vOESVgiCHp/J0bCGSCKWyufM7hhuHt/0mb5UIFaX603Q=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFUhAyQUhSBe8u0O1j4p+rgfWnjFqdkLnCGy/JMbtEob/pRAPrY
	f/VOYwg4mhfe0yqQGjI0aO//Km20mDjuSIqB3ZXOSnFoBX/mtLoMC78pq+hw3WeVHfAoIUMNkG9
	4yJr4S7UT0zXc4BQzlxw0CttlFcJJio8=
X-Gm-Gg: AZFdTZezLIXxi985v3Wr5NzWzeyyPH8E03VROIThllE9ahBZSpMtB4SuH7voRx/3TG/
	COOPg1QlMwkW8l4qw5tMeifOKy6Y52tvXA1ZkuJz2i+VZB0sCW5Ll18X/kE7c3Ff/sFpZ7NfcC5
	nx1Z533H+bvq4pwgVikt8MJnZMD+l2JkdIxSHKg/sfuYC0WQH3a+XCoD+usdHg2Xi8noQyAPXzQ
	EOckiDjetu4IjwbWbTQ/cRP1NEa+n3dLZ7m4Ne4+jZ0qLCbFBKSTHdCiQK04bwKHzLM+0koOJ1/
	of+TeieVis1LRBX0xb4mVW8QTC7b6w6dI2YUpYPKhvw+42FNKUUvutIStXw0WntZgXsRL6RZ7tn
	Ykeogn8CK7Vp59jfCcSRnyvbK2LALPN2MIfsDMkg=
X-Received: by 2002:a05:690c:3608:b0:8b0:df71:44cf with SMTP id
 00721157ae682-8b660662a9emr23463427b3.15.1796432674752; Fri, 04 Dec 2026
 17:04:34 -0800 (PST)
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
References: <CAMFFDGg26O-ex2fKH+x1ts+yXcfARkbr=Rk2vjUNaiAxf35N3Q@mail.gmail.com>
In-Reply-To: <CAMFFDGg26O-ex2fKH+x1ts+yXcfARkbr=Rk2vjUNaiAxf35N3Q@mail.gmail.com>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Sat, 5 Dec 2026 06:34:23 +0530
X-Gm-Features: Aa3M54rOh8kbxU2A8cRSnuIyQYcJ0htm-ewFX1gJLAaqj4ECPoQqz7wtr3hlCr8
Message-ID: <CAMFFDGgvcz5TGu8uHpPFa78xWe7uchkAVt2x+Vgh6JkxOF0K4Q@mail.gmail.com>
Subject: Re: AST2600 A3 OTP programming: hardware questions for OTP Write Operation
To: Neal Liu <neal_liu@aspeedtech.com>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>, 
	"linux-aspeed@lists.ozlabs.org" <linux-aspeed@lists.ozlabs.org>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Tan Siewert <tan.siewert@9elements.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Neal,

I=E2=80=99m following up on the AST2600 A3 OTP programming questions below.

The write-driver design is currently being held before any physical
programming. In particular, confirmation of the A3 programming
sequence, SEC14[9] handling, timeout/retry behavior, and the permitted
data-region exclusions would help us avoid making unsupported
assumptions.

Could you please confirm whether the downstream sequence and values
are applicable to AST2600 A3, or point us to any public guidance that
we may cite in the upstream discussion?

No physical OTP programming has been performed on the board.

Thanks again for your help.

Regards,
Prasanth Kumar Padarthi

On Sat, Nov 28, 2026 at 11:58=E2=80=AFAM Prasanth <prasanth.padarthi10@gmai=
l.com> wrote:
>
> Subject: AST2600 A3 OTP programming hardware questions
>
> Hi Neal,
>
> I am working on OTP Write Linux driver support for programming
> readable AST2600 A3 user data with ECC disabled. Physical programming
> remains untested. Could you share the programming guide or clarify the
> points below in a reply I can cite upstream?
>
> 1. Are the downstream A3 MR/MRA/MRB and SEC08 normal/soak values
> applicable unchanged? SEC08's documented 40-ns units give 200 us and
> 600 us. Are clock, supply, temperature or charge-pump prerequisites
> required?
> 2. Should verification reads remain in normal/soak settings as
> downstream does? Is RETRY=3D20 appropriate, and may already-set
> programmed-polarity bits receive the initial pulses that otp_prog_dw
> currently issues?
> 3. Is otp_write(0, mask) required before every pulse? Are any
> additional completion, protection or readiness checks required before
> command 0x364?
> 4. After both idle flags are set, does SEC14[9] reflect that completed
> programming command? When does it clear/update? Should SEC18 or
> SEC14[8] also be sampled, and is protection rejection safely reported
> as EACCES followed by read-mode restoration and relock without retry?
> 5. Is 100 ms a suitable programming completion bound? After timeout,
> is relock-only plus blocking commands appropriate? After exhausted
> verify retries with known-idle completion, is restoring read mode
> sufficient?
> 6. How do SEC50[5:0], the fixed secure prefix and CONF3[29:24]
> interact? We currently reject nonzero extra-program ranges rather than
> guess.
> 7. Are the first 16 data words, patch descriptor range, tool-reserved
> patch tail, ECC storage and final SLT pair the right initial
> exclusions? Are there other silicon reservations or repeated-program
> restrictions? I understand key payload/application ownership depends
> on provisioning, and a board burn-test allocation is not supplied by
> the silicon datasheet.
>
> The existing board tests cover configuration reads, preflight and a
> guarded no-change engine request with zero programming pulses.
> References to the public downstream driver with any necessary
> corrections would help.
>
> Thanks,
> Prasanth Kumar Padarthi

