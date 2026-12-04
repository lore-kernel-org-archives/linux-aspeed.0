Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC28606A32C
	for <linux-aspeed@archiver.kernel.org>; Fri,  4 Dec 2026 01:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRi0dcDg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgZHD3gQzz2xmV;
	Fri, 04 Dec 2026 12:51:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::1136" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796349112;
	cv=pass; b=dd/UCCDbu681L49p6IQOwuoV9fBlJXuDPjFTLNUsQXO2JnFntK9SLAg2g8n3oMfHGdC8atmQGckITzcYcE13C1KsLrL8GUXqMwd+QbwX6cXixswtuT2/tE5Ko/+7dn2/Prj55+R6+6AN7zcy65fCRlBz1Yq24qS5lghSRtPof3cO5M+Khsbbu/e/QA2/kzMRnoswBa5UFVNv/Y0tdUB4tVPRCPDsB5sb5dOlbyJWH0gaVX+oP/chD+ck+9+UyYaksyqt6X5ud4BIohRpRu0ca51vGAauhnRoPRpidZFPThN3jIjpd36FC6jtc5G7f85IOB/vqeTxv3uzYkfSC1w0PA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796349112; c=relaxed/relaxed;
	bh=NyxPPSf04LpTye158Zt/j7U2oud/Gz0HEHRUYxBP8vk=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=CVbzL0o6oxvSoO/m00Yt4/qoh7Nca0pYZUtQhaIJF+rQuTzwdl55Wi99aIYas8eraW7X8M8dkOaE3jOfeJO9GNGwMYmnXAPBz91tqmNc+X60zQ0KpAMUwDlBsXMPiPYlmFxuNQRiFUK06Hh2wny+TsZmIjnJfXuX2ClZG4GhkH+x5xkrC0sZoVd37k7Cp5i67HR8qtVzwJ10wkBRBweadUjWqcPUQ813NfjmMzh14OeWkI6ec0KaR6cecpzgwcJEkl/Hucoovj/4y55Gx0m41wQ+ag9+FPIAjvZWwUNiEJyOCFRgLah8uo2wJtUj0Z8EZQG+u7sC14sm6Bn6orAgBA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRi0dcDg; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1136; helo=mail-yw1-x1136.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRi0dcDg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1136; helo=mail-yw1-x1136.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-yw1-x1136.google.com (mail-yw1-x1136.google.com [IPv6:2607:f8b0:4864:20::1136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgZHB3mP3z2xjM
	for <linux-aspeed@lists.ozlabs.org>; Fri, 04 Dec 2026 12:51:50 +1100 (AEDT)
Received: by mail-yw1-x1136.google.com with SMTP id 00721157ae682-8b4c2da74c0so2699287b3.1
        for <linux-aspeed@lists.ozlabs.org>; Thu, 03 Dec 2026 17:51:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796349108; cv=none;
        d=google.com; s=arc-20260327;
        b=eKNcteYIqEKSArWz4GNwDLCh/bwQoE7cVJuHWK2/rcJCIVUarsetLNKSeIC0ALv6mD
         8v5GVPPPLYovGDxs2rtgT/QupeZ60yqhFEisdXGdbIl4IzIiod8v7/NmzhHHhGr2JuRf
         tfr8HmVATSNZtBek5r7AT6uvuSQbXJdZDhQTPVM2OAUBDyCRr7PjwTIZhbAGD6+u3mMF
         mvliTiN3yCs8Dcgr6wxlQYKA6R9xFqQGVTdyBHR7amUPxnkAVqq1voQDWOPQkCNehD0q
         zxxFr9xisRC8B9YhHou5TwqJepKiS4/gEuI3TYVssF1xmnyPWBL8pE1CoAedZTido53j
         ttdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NyxPPSf04LpTye158Zt/j7U2oud/Gz0HEHRUYxBP8vk=;
        fh=YSpyxDSVl9KZcwM3vYPGiMJ7R1zq5xnc/E652Lm/jpM=;
        b=SswmpxV5KYSOoAv7gw5gIGFBDzeML5NnsXeaGRIPunquA+I6hW3HqRoUzmkwgo+wKG
         AOpuDfdmMbrbd2VSl/s1OplfcO7r9AT5cCbvRnDrqNCJUMCGU4ofVoGf777TVRYPKEyF
         jmUzhPqaKK53jNr7+056+Yx79eyegFty1iUsZw82W4VmtVnK2SDxHA4shc6qAWDDcfA6
         UmIL2kg4hnybjeTw0FFdxjFkiEWzXxYMnXdqAoBSNsJPbvExA0TARK2TW2TapIe7wJat
         9gBrSqAVxdruGrwrks48ORQDgwNHFczrox9jd3PeJ/tp26ul75PNVQOCdrekTDJ814o4
         /f8g==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796349108; x=1796953908; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NyxPPSf04LpTye158Zt/j7U2oud/Gz0HEHRUYxBP8vk=;
        b=eRi0dcDg64jOidVmlEsaI/yKeCJIbEJAgT2vxkbqQnkp+1qVCzMlfGdCtr8sYBt8y2
         HybYKEscBlGU3BkDToYNzEo/KjgxLchutyWKSpS1Ip7IUzkWzFIJ+K7ca3II5NayAykj
         TLt8ZQ4zfhfNnaMeAVLD0o7g+klbEMey3OOa4cCkDRsjHSmaPhcMOxYBX8b3Vxo2psMD
         HybepUgl1adnjmcMOBZYR7QXs5RA+QAFPMUJDeGwpRIB5F5RFV19Z+dNe3luCNt/AEiN
         ZRcdTEJEsat4CdAiBi07ei0vrgNW7C63W25VKIQ9K6KuUjmxEy0NMawI472rSoV2aBHG
         0YTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796349108; x=1796953908;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NyxPPSf04LpTye158Zt/j7U2oud/Gz0HEHRUYxBP8vk=;
        b=j0F1cFdfgvRG38Kxps+f8KkzxvHTz3mD8efDxtPR+FMQk3KZR7sq3MB8dAKacVDtFd
         zTrhQiy5MVwuW02I5s+vUXyxQnUAVHhVm6tjlIhQE0ds/0V6KSV1YwGunwe0lkXwmZ2L
         Vmkx5jaSh982JmSYSTNiYwwWDDTu1GDG930tFuu1ItGVEHLt4tFiI7k9GcxYiV4uwKFH
         AufIcei3kaeeLphOK2KvL2BXZl9lUeSDU/+knnO4LX4xT0pCHwwcaFpZV8T5xheDLdm6
         6U09syH3iuwtW1VutRiuJRAk3KDSlcukZRFoxa24hozHfVLq9/fqgZJKDeikersnijFS
         oTlA==
X-Forwarded-Encrypted: i=1; AL+hErF+uM0sdH+6WYPVxhtsYYGC4vzQyuv1x1V17D3lmSAObexlNKQ+Xv5oXxTAhS8n+PLezE+UYpjDUohNStI=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8dTzgGlrBgNKlqIWrf8d+Dksr8WGZNc/CNH0CMJtBUtihtnR2M
	5Fg+mBO+/TX8yctOdneXNewo32Up9UT4rkk6UWOLkD7EvbNnV8Hjs6Ui8WmXOP/F1a4dqmT4pit
	qAkYYCXt4dsQCVnQQ3YzUHgO6OcxNkow=
X-Gm-Gg: AZFdTZdovVE5VFLBsFQ1xR88stgZ4UoskEw3zkb7i1OqTtnS0EZZk6u6FYfS1larRiu
	YAApd7JgV9bPlauX85YG/d7Rulx5LK+iYyZoRSReiXKTp9DoiTfiWRvmz1vZlY2IHjYTw7mFJU/
	0OBRrW4HvpEmgnsWyfa92ilvFCwS/h47ybzjWA2BSejOxr1FdNwP+jc0r39g41IoNlK7xrDcPYH
	8Ax5HDEtUfHRSoE2bTW1rcboJM/LuA1nivs5NiX68CVS5GpA9RtZozwjmE8gAScL0ymCOhTlcat
	yDBzLY35s2pAiMOkOJhaoTu6NIY4pXei4IuD9N0nQ9thDhQ/LPzZVxzYPa8FmuJNFnj+G0FwOlC
	iOHWhrrmr+wUCeuwJ9d+NjvR5m/uRysatMAtM0NE=
X-Received: by 2002:a05:690c:297:b0:8b3:7f47:8ad4 with SMTP id
 00721157ae682-8b660d67be6mr2874607b3.41.1796349107981; Thu, 03 Dec 2026
 17:51:47 -0800 (PST)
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
In-Reply-To: <9c7e2c877422850b71221efc3c1316157e563a90.camel@codeconstruct.com.au>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Fri, 4 Dec 2026 07:21:36 +0530
X-Gm-Features: Aa3M54r6-ZzoOz13WwL9yaq-ts5BzsywY1Yjx6Ozfp30cHYz6AY7uYc3YbzvWVs
Message-ID: <CAMFFDGgU2rVreDZp53e8Kviy247omqNJCLTRZrVv03nfCm7-SA@mail.gmail.com>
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

Thanks for the detailed review. I=E2=80=99ll address these points in the ne=
xt revision.
- fix the continuation indentation and unwrap the short bounds check.
- use readl_poll_timeout() for idle polling. The 1 =C2=B5s delay will
remain only after issuing an OTP command, as required by ASPEED=E2=80=99s
clarification.
- reject odd addresses in the internal pair-read helper. Public reads
may still begin at an odd word by selecting the containing even pair.
- move offset and length validation into the helper that performs the
arithmetic and copying, while preserving zero-length success and
overflow-safe bounds checks.
- ensure the failure latch is checked before any further controller
operation. Probe already stops after the first initialization failure
and only performs relock cleanup.
- consider the mutex annotations and context-analysis support for
state protected by the mutex.
- inline the single-use initialization helper if that makes the flow cleare=
r.
- use devm_kzalloc_obj() if there is no compatibility concern with the
supported kernel baseline.

The probe-time NVMEM keepout covers the fixed CONF0 range. Neal
confirmed that SEC54 can increase until an ARM reset, including while
Linux is running, and recommended checking it on each read.
https://lore.kernel.org/linux-aspeed/KL1PR0601MB3986A356BD06F98D0FF9AD5E807=
92@KL1PR0601MB3986.apcprd06.prod.outlook.com/
If SEC54 grows after probe and a request falls within the newly
protected range, would you prefer the driver to return -EACCES before
issuing the read, or rely on the controller=E2=80=99s response?

For the SEC00 readback, I am not aware of an AST2600-specific erratum.
It was added as a precaution the relock write has completed before
releasing the mutex to another caller. I=E2=80=99ll either document that
ordering requirement clearly or remove the readback if the controller
does not require a completion read.

Regards,
Prasanth



On Fri, Dec 4, 2026 at 6:30=E2=80=AFAM Andrew Jeffery
<andrew@codeconstruct.com.au> wrote:
>
> On Fri, 2026-11-27 at 08:28 +0530, Prasanth Kumar Padarthi wrote:
> > AST2600's secure boot controller provides an 8-KiB OTP data region thro=
ugh
> > paired-word commands rather than memory-mapped storage. Expose permitte=
d
> > words through NVMEM for privileged userspace bring-up diagnostics, whic=
h
> > compare raw OTP offsets with reference reads; no named cells are requir=
ed
> > by this consumer.
> >
> > Earlier firmware may leave the OTP macro in programming mode, so Linux
> > must establish read mode before using it. Programming protection does n=
ot
> > prevent reads, but the configured secure prefix and SEC54 restrict the
> > readable region. SEC54 can increase until ARM reset, so a probe-time
> > snapshot alone cannot describe every later read restriction.
> >
> > SEC00 relocking does not cancel a running command. Since there is no
> > documented safe retry after a timeout, stop issuing commands rather tha=
n
> > risk overlapping an outstanding operation. Normal reads take less than
> > 1 us; the 100-ms bound is deliberately generous, not a specified maximu=
m.
> >
> > The read sequence is adapted from ASPEED's downstream driver.
> >
> > Link: https://github.com/AspeedTech-BMC/linux/blob/769f62b7baa84d699872=
3b0ea60280e380183553/drivers/soc/aspeed/ast2600-otp.c
> > Link: https://lore.kernel.org/linux-aspeed/KL1PR0601MB3986A356BD06F98D0=
FF9AD5E80792@KL1PR0601MB3986.apcprd06.prod.outlook.com/
> >
> > Co-developed-by: Neal Liu <neal_liu@aspeedtech.com>
> > Signed-off-by: Neal Liu <neal_liu@aspeedtech.com>
> > Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> > ---
> > Changes since v3:
> > - Drop linux/mod_devicetable.h as requested by Uwe; platform_device.h
> >   already provides the required declaration.
> >
> > v4 validation:
> > - ARM driver-object compilation with W=3D1 passed.
> > - Strict patch checkpatch: zero errors, zero checks, one new-file/
> >   MAINTAINERS warning. The existing ASPEED matcher covers the driver.
> >
> > Earlier v3 validation, before this include-only change:
> > Tested on ASRock Rack B650D4U (AST2600 A3), Linux 7.4-rc1:
> > - ARM zImage build with W=3D1 completed.
> > - Repeated 12-byte reads and cross-pair/final-pair comparisons passed.
> > - Four concurrent readers completed 40 matching reads.
> > - Bytes 8172..8183 matched the saved ASPEED-derived reference fingerpri=
nt.
> > The kernel was RAM-booted with the working OpenBMC DTB and initramfs.
> >
> > Host-model checks passed 4096 protection combinations, 200 copying case=
s
> > and 24 timeout cases, including unlock-failure cleanup. Strict source
> > checkpatch passed. The existing ASPEED MAINTAINERS matcher covers the f=
ile.
> >
> >  drivers/nvmem/Kconfig            |  13 ++
> >  drivers/nvmem/Makefile           |   1 +
> >  drivers/nvmem/nvmem-aspeed-otp.c | 298 +++++++++++++++++++++++++++++++
> >  3 files changed, 312 insertions(+)
> >  create mode 100644 drivers/nvmem/nvmem-aspeed-otp.c
> >
> > diff --git a/drivers/nvmem/Kconfig b/drivers/nvmem/Kconfig
> > index d2f5bb2..65f6a88 100644
> > --- a/drivers/nvmem/Kconfig
> > +++ b/drivers/nvmem/Kconfig
> > @@ -164,6 +164,19 @@ config NVMEM_APPLE_SPMI
> >         This driver can also be built as a module. If so, the module
> >         will be called apple-nvmem-spmi.
> >
> > +config NVMEM_ASPEED_OTP
> > +     tristate "ASPEED OTP support"
> > +     depends on ARCH_ASPEED || COMPILE_TEST
> > +     depends on HAS_IOMEM
> > +     help
> > +       Say Y here to enable read-only access to the OTP data region
> > +       on ASPEED AST2600 BMCs through the NVMEM interface.
> > +
> > +       This driver can also be built as a module. If so, the module
> > +       will be called nvmem-aspeed-otp.
> > +
> > +       If unsure, say N.
> > +
> >  config NVMEM_BCM_OCOTP
> >       tristate "Broadcom On-Chip OTP Controller support"
> >       depends on ARCH_BCM_IPROC || COMPILE_TEST
> > diff --git a/drivers/nvmem/Makefile b/drivers/nvmem/Makefile
> > index 5e70bad..ca62940 100644
> > --- a/drivers/nvmem/Makefile
> > +++ b/drivers/nvmem/Makefile
> > @@ -23,6 +23,7 @@ obj-$(CONFIG_NVMEM_APPLE_EFUSES)    +=3D nvmem-apple-=
efuses.o
> >  nvmem-apple-efuses-y                         :=3D apple-efuses.o
> >  obj-$(CONFIG_NVMEM_APPLE_SPMI)               +=3D apple_nvmem_spmi.o
> >  apple_nvmem_spmi-y                   :=3D apple-spmi-nvmem.o
> > +obj-$(CONFIG_NVMEM_ASPEED_OTP)       +=3D nvmem-aspeed-otp.o
>
> In my editor it looks like this needs another tab indent to align the
> assignment.
>
> >  obj-$(CONFIG_NVMEM_BCM_OCOTP)                +=3D nvmem-bcm-ocotp.o
> >  nvmem-bcm-ocotp-y                    :=3D bcm-ocotp.o
> >  obj-$(CONFIG_NVMEM_BRCM_NVRAM)               +=3D nvmem_brcm_nvram.o
> > diff --git a/drivers/nvmem/nvmem-aspeed-otp.c b/drivers/nvmem/nvmem-asp=
eed-otp.c
> > new file mode 100644
> > index 0000000..cbe05fc
> > --- /dev/null
> > +++ b/drivers/nvmem/nvmem-aspeed-otp.c
> > @@ -0,0 +1,298 @@
> > +// SPDX-License-Identifier: GPL-2.0
> > +/*
> > + * Copyright (C) ASPEED Technology Inc.
> > + *
> > + * ASPEED AST2600 OTP Controller driver
> > + */
> > +
> > +#include <linux/bitfield.h>
> > +#include <linux/cleanup.h>
> > +#include <linux/io.h>
> > +#include <linux/iopoll.h>
> > +#include <linux/module.h>
> > +#include <linux/mutex.h>
> > +#include <linux/nvmem-provider.h>
> > +#include <linux/platform_device.h>
> > +#include <linux/unaligned.h>
> > +
> > +#define AST2600_OTP_PROTECT_KEY              0x00
> > +#define  AST2600_OTP_UNLOCK_KEY              0x349fe38a
> > +#define AST2600_OTP_CMD                      0x04
> > +#define  AST2600_OTP_CMD_READ                0x23b1e361
> > +#define  AST2600_OTP_CMD_WRITE_MODE  0x23b1e362
> > +#define AST2600_OTP_ADDR                     0x10
> > +#define AST2600_OTP_STATUS           0x14
> > +#define  AST2600_OTP_STATUS_DONE             GENMASK(2, 1)
> > +#define AST2600_OTP_COMPARE_1                0x20
> > +#define AST2600_OTP_COMPARE_2                0x24
> > +#define AST2600_OTP_EXTRA_READ_PROTECT       0x54
> > +#define  AST2600_OTP_EXTRA_READ_RANGE        GENMASK(5, 0)
> > +
> > +/* OTP macro addresses selected through AST2600_OTP_ADDR, not MMIO off=
sets. */
> > +#define AST2600_OTP_CONF0_ADDR               0x800
> > +#define  AST2600_OTP_CONF0_SEC_SIZE  GENMASK(21, 16)
> > +#define AST2600_OTP_MR                       0x1000
> > +#define AST2600_OTP_MRA                      0x3000
> > +#define AST2600_OTP_MRB                      0x5000
> > +
> > +/* Normal reads take less than 1 us; allow a generous bounded wait. */
> > +#define AST2600_OTP_TIMEOUT_US               100000
> > +#define AST2600_OTP_DATA_WORDS               0x800
> > +#define AST2600_OTP_SIZE                     (AST2600_OTP_DATA_WORDS *=
 sizeof(u32))
> > +#define AST2600_OTP_SEC_SIZE_UNIT            (32 * sizeof(u32))
> > +
> > +struct aspeed_otp {
> > +     struct device *dev;
> > +     void __iomem *base;
> > +     /* Serialize the complete unlock, read and relock sequence. */
> > +     struct mutex lock;
> > +     struct nvmem_keepout secure_keepout;
> > +     bool failed;
> > +};
> > +
> > +static int aspeed_otp_unlock(struct aspeed_otp *priv)
> > +{
> > +     writel(AST2600_OTP_UNLOCK_KEY, priv->base + AST2600_OTP_PROTECT_K=
EY);
> > +     if (readl(priv->base + AST2600_OTP_PROTECT_KEY) !=3D 1)
> > +             return -EIO;
> > +
> > +     return 0;
> > +}
> > +
> > +static void aspeed_otp_lock(struct aspeed_otp *priv)
> > +{
> > +     writel(0, priv->base + AST2600_OTP_PROTECT_KEY);
> > +}
> > +
> > +static int aspeed_otp_wait_complete(struct aspeed_otp *priv)
> > +{
> > +     u32 status;
> > +     int ret;
> > +
> > +     /* Wait at least 1 us before the first sample of both idle flags.=
 */
> > +     ret =3D read_poll_timeout(readl, status,
>
> Perhaps readl_poll_timeout()?
>
> > +                             (status & AST2600_OTP_STATUS_DONE) =3D=3D
> > +                             AST2600_OTP_STATUS_DONE,
> > +                             1, AST2600_OTP_TIMEOUT_US, true,
>
> aspeed_otp_wait_complete() is used in two contexts, the common case is
> after issuing an OTP command at which point we do want to wait a short
> period, but the other case (e.g. in aspeed_otp_read_data() and
> aspeed_otp_init_read_mode()) it seems to guard against commands issued
> outside the scope of the driver. I'm not sure we want to wait a short
> period in those circumstances.
>
> That said, the delay isn't significant...
>
> > +                             priv->base + AST2600_OTP_STATUS);
> > +     if (ret) {
> > +             /* Relocking SEC00 does not abort an outstanding command.=
 */
> > +             priv->failed =3D true;
> > +             dev_err(priv->dev,
> > +                     "OTP completion timed out (status=3D%#x); further=
 reads blocked\n",
> > +                     status);
> > +     }
> > +
> > +     return ret;
> > +}
> > +
> > +static int aspeed_otp_init_read_mode(struct aspeed_otp *priv)
> > +{
> > +     static const u32 mode_addresses[] =3D {
> > +             AST2600_OTP_MRA, AST2600_OTP_MRB, AST2600_OTP_MR,
> > +     };
> > +     int i, ret;
> > +
> > +     ret =3D aspeed_otp_wait_complete(priv);
> > +     if (ret)
> > +             return ret;
> > +
> > +     /* Earlier firmware may leave the macro in program mode; restore =
read mode. */
> > +     for (i =3D 0; i < ARRAY_SIZE(mode_addresses); i++) {
> > +             writel(mode_addresses[i], priv->base + AST2600_OTP_ADDR);
> > +             writel(0, priv->base + AST2600_OTP_COMPARE_1);
> > +             writel(AST2600_OTP_CMD_WRITE_MODE, priv->base + AST2600_O=
TP_CMD);
> > +             ret =3D aspeed_otp_wait_complete(priv);
> > +             if (ret)
> > +                     return ret;
> > +     }
> > +
> > +     return 0;
> > +}
> > +
> > +static int aspeed_otp_read_pair(struct aspeed_otp *priv,
> > +                             unsigned int aligned_word, u32 data[2])
> > +{
> > +     int ret;
> > +
> > +     /* The hardware reads two words starting at an even word index. *=
/
>
> Perhaps we should enforce this and error out if the address is
> unaligned?
>
>    if (aligned_word & 1)
>       return -EINVAL;
>
> > +     writel(aligned_word, priv->base + AST2600_OTP_ADDR);
> > +     writel(AST2600_OTP_CMD_READ, priv->base + AST2600_OTP_CMD);
> > +
> > +     ret =3D aspeed_otp_wait_complete(priv);
> > +     if (ret)
> > +             return ret;
> > +
> > +     data[0] =3D readl(priv->base + AST2600_OTP_COMPARE_1);
> > +     data[1] =3D readl(priv->base + AST2600_OTP_COMPARE_2);
> > +
> > +     return 0;
> > +}
> > +
> > +static int aspeed_otp_init_unlocked(struct aspeed_otp *priv)
> > +{
> > +     u32 data[2];
> > +     int ret;
> > +
> > +     ret =3D aspeed_otp_init_read_mode(priv);
> > +     if (ret)
> > +             return ret;
> > +
> > +     ret =3D aspeed_otp_read_pair(priv, AST2600_OTP_CONF0_ADDR, data);
> > +     if (ret)
> > +             return ret;
> > +
> > +     priv->secure_keepout.end =3D
> > +             FIELD_GET(AST2600_OTP_CONF0_SEC_SIZE, data[0]) *
> > +             AST2600_OTP_SEC_SIZE_UNIT;
> > +
> > +     return 0;
> > +}
> > +
> > +static int aspeed_otp_init(struct aspeed_otp *priv)
> > +{
> > +     int ret;
> > +
> > +     /* The provider is not registered yet; there are no concurrent re=
aders. */
>
> Given this, the mutex will be uncontended and there will be negligible
> impact on taking it :) You could then remove the comment, and annotate
> the relevant fields with __guarded_by(), and enable context analysis
> for the driver.
>
> > +     ret =3D aspeed_otp_unlock(priv);
> > +     if (!ret)
> > +             ret =3D aspeed_otp_init_unlocked(priv);
>
> This is the only call-site for aspeed_otp_init_unlocked() - I'm not
> convinced there's much benefit to breaking it out, but, not necessary
> to change it either.
>
> > +     aspeed_otp_lock(priv);
> > +
> > +     return ret;
> > +}
> > +
> > +static int aspeed_otp_read_data(struct aspeed_otp *priv, unsigned int =
offset,
> > +                             void *val, size_t bytes)
> > +{
> > +     unsigned int word_index =3D offset / sizeof(u32);
> > +     u8 *buf =3D val;
> > +     u32 data[2];
> > +     int i, ret;
> > +
> > +     ret =3D aspeed_otp_wait_complete(priv);
> > +     if (ret)
> > +             return ret;
> > +
> > +     while (bytes) {
> > +             ret =3D aspeed_otp_read_pair(priv, word_index & ~1U, data=
);
> > +             if (ret)
> > +                     return ret;
> > +
> > +             for (i =3D word_index & 1; i < ARRAY_SIZE(data) && bytes;=
 i++) {
> > +                     put_unaligned_le32(data[i], buf);
> > +                     buf +=3D sizeof(u32);
> > +                     bytes -=3D sizeof(u32);
>
> I would much prefer the validation of the value of bytes occur in this
> function rather than aspeed_otp_read(). Currently it requires we look
> across both implementation to ensure correctness.
>
> The same can be said for the alignment test of offset.
>
> The only downside of that is doing the tests under the mutex, but I
> don't see this a large penalty given the task of the driver, especially
> when we need valid arithmetic here to ensure memory safety.
>
> > +                     word_index++;
> > +             }
> > +     }
> > +
> > +     return 0;
> > +}
> > +
> > +static int aspeed_otp_read(void *context, unsigned int offset,
> > +                        void *val, size_t bytes)
> > +{
> > +     struct aspeed_otp *priv =3D context;
> > +     unsigned int secure_size;
> > +     u32 extra_read;
> > +     int ret;
> > +
> > +     if (!bytes)
> > +             return 0;
> > +
> > +     if (offset % sizeof(u32) || bytes % sizeof(u32))
> > +             return -EINVAL;
> > +
> > +     if (offset >=3D AST2600_OTP_SIZE ||
> > +         bytes > AST2600_OTP_SIZE - offset)
>
> I don't think it's necessary to wrap this.
>
> > +             return -EINVAL;
> > +
> > +     guard(mutex)(&priv->lock);
> > +
> > +     if (priv->failed)
> > +             return -EIO;
>
> Would we not want to test this prior to any operation?
> aspeed_otp_init_unlocked() performs multiple operations, and if we're
> admitting the possibility of failure, then subsequent operations
> shouldn't be tried.
>
> > +
> > +     /* SEC54[5:0] can only grow until the ARM cores reset. */
> > +     extra_read =3D readl(priv->base + AST2600_OTP_EXTRA_READ_PROTECT)=
;
> > +     secure_size =3D FIELD_GET(AST2600_OTP_EXTRA_READ_RANGE, extra_rea=
d) *
> > +                   AST2600_OTP_SEC_SIZE_UNIT;
> > +     secure_size =3D max(priv->secure_keepout.end, secure_size);
> > +     if (offset < secure_size)
> > +             return -EACCES;
>
> This looks unnecessary? Nothing in the driver writes the read protect
> value, and the nvmem core handles keepout ranges itself:
>
> https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/d=
rivers/nvmem/core.c?h=3Dv7.3#n90
>
> Essentially, we should never hit this early-exit, and the calculations
> leading up to it are redundant.
>
> I don't think we should try to account for changes via e.g. /dev/mem...
>
> Even if we did hit it ... the OTP shouldn't return valid data for the
> read, right? That's the point? Can we not just issue the read and
> report whatever the OTP reports? Is -EACCESS necessary?
>
> > +
> > +     ret =3D aspeed_otp_unlock(priv);
> > +     if (!ret)
> > +             ret =3D aspeed_otp_read_data(priv, offset, val, bytes);
> > +     aspeed_otp_lock(priv);
> > +     /* Complete the lock write before handing the mutex to another re=
ader. */
> > +     readl(priv->base + AST2600_OTP_PROTECT_KEY);
>
> Okay, but the level of caution there has me curious. Is this addressing
> an errata? The unlock write shouldn't overtake the lock write should
> it?
>
> > +
> > +     return ret;
> > +}
> > +
> > +static int aspeed_otp_probe(struct platform_device *pdev)
> > +{
> > +     struct nvmem_config config =3D {
> > +             .name =3D "aspeed-otp",
> > +             .id =3D NVMEM_DEVID_AUTO,
> > +             .owner =3D THIS_MODULE,
> > +             .type =3D NVMEM_TYPE_OTP,
> > +             .read_only =3D true,
> > +             .root_only =3D true,
> > +             .word_size =3D sizeof(u32),
> > +             .stride =3D sizeof(u32),
> > +             .size =3D AST2600_OTP_SIZE,
> > +             .reg_read =3D aspeed_otp_read,
> > +     };
> > +     struct aspeed_otp *priv;
> > +     struct device *dev =3D &pdev->dev;
> > +     int ret;
> > +
> > +     priv =3D devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
>
> devm_kzalloc_obj() ?
>
> > +     if (!priv)
> > +             return -ENOMEM;
> > +
> > +     priv->dev =3D dev;
> > +     priv->base =3D devm_platform_ioremap_resource(pdev, 0);
> > +     if (IS_ERR(priv->base))
> > +             return PTR_ERR(priv->base);
> > +
> > +     ret =3D devm_mutex_init(dev, &priv->lock);
> > +     if (ret)
> > +             return ret;
> > +
> > +     ret =3D aspeed_otp_init(priv);
> > +     if (ret)
> > +             return dev_err_probe(dev, ret,
> > +                                  "Failed to initialize OTP read mode =
and secure prefix\n");
> > +
> > +     config.dev =3D dev;
> > +     config.priv =3D priv;
> > +     if (priv->secure_keepout.end) {
> > +             config.keepout =3D &priv->secure_keepout;
> > +             config.nkeepout =3D 1;
> > +     }
> > +
> > +     return PTR_ERR_OR_ZERO(devm_nvmem_register(dev, &config));
> > +}
> > +
> > +static const struct of_device_id aspeed_otp_of_match[] =3D {
> > +     { .compatible =3D "aspeed,ast2600-sbc" },
> > +     { }
> > +};
> > +MODULE_DEVICE_TABLE(of, aspeed_otp_of_match);
> > +
> > +static struct platform_driver aspeed_otp_driver =3D {
> > +     .probe =3D aspeed_otp_probe,
> > +     .driver =3D {
> > +             .name =3D "aspeed-otp",
> > +             .of_match_table =3D aspeed_otp_of_match,
> > +     },
> > +};
> > +module_platform_driver(aspeed_otp_driver);
> > +
> > +MODULE_AUTHOR("Neal Liu <neal_liu@aspeedtech.com>");
> > +MODULE_AUTHOR("Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>=
");
> > +MODULE_DESCRIPTION("ASPEED AST2600 read-only OTP NVMEM driver");
> > +MODULE_LICENSE("GPL");

