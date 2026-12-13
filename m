Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1D5606A32C
	for <linux-aspeed@archiver.kernel.org>; Sun, 13 Dec 2026 12:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nka9tu72
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnNWp5wksz2yY1;
	Sun, 13 Dec 2026 23:52:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::1132" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797166374;
	cv=pass; b=QRQ2BNZY0e2osX4Zxq1f1MrQXWZtBHOg2HivjdzUeWIcbC+unSt8lqR/NIKMvFMiMX6evDeFrR8rGedWETlHcigv/0BXJdOVHWUIyv5hVrwmwa0QRDlq94Um17ac4HdlTMDw9EacVUkx3e5IDlxpR4VZq3uIHWVKUScLWt2GUqBf5JyQRqPfogglUXt9OEdyT+XGO44718iSHSkHLZFuJOJFqPk43h46hCijFkSk5ZlKq1cruW9BM8VvUEt1FKCQjJ/r4a4567RPOA+PYwlThoBK8Y9Csoi6oGSdezKqj4SO2ecnYa/HFiwPQ5JueISO5ebo3xMzfUfL9XRNk9m96w==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797166374; c=relaxed/relaxed;
	bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=SrvuzIh29LGMXdth4Sqk7ZD285yi4pGVum29kL5KgPnJjbzVamPZT29wb6q1ATNdOcUiZgjQOwWg3kuexvEaFpj5Rf0C0bjEfn+XoTa2xXsJ89z9VvSzXvh2ru+IZAQWcZMJ2/kdetrf8HVsCVmMzpUqH2S/ZepijWN2ZIVr+/EVbg69fTlFSU+amFV5rzqF+84xBH7b2lM9qmLxku0REQ/hC9TCNLp5wQpeYNA3YF8fuG5arjqVS4ooGNIhT61rb5sueLFD9UDoBfRieZV2x9OGsFB+QxT6KSry8OCvyhD5LphzF8JnsW7HzBBzVwSFguFtMI9vresHRA/d11lkHQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nka9tu72; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1132; helo=mail-yw1-x1132.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nka9tu72;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1132; helo=mail-yw1-x1132.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-yw1-x1132.google.com (mail-yw1-x1132.google.com [IPv6:2607:f8b0:4864:20::1132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnNWn7031z2xfX
	for <linux-aspeed@lists.ozlabs.org>; Sun, 13 Dec 2026 23:52:53 +1100 (AEDT)
Received: by mail-yw1-x1132.google.com with SMTP id 00721157ae682-8b5f67966adso20041617b3.3
        for <linux-aspeed@lists.ozlabs.org>; Sun, 13 Dec 2026 04:52:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797166369; cv=none;
        d=google.com; s=arc-20260327;
        b=P2fJlO3TZBOE4/bVybjgtxkAcOCQYBbPyB9j2P+q3bhOPVgNL+Pfmt4R/1KmHtMtIM
         QbRMAllBzJclq7PrrE2pbEMRtCWc5AJtiIZVIa6ajQZKNc/y7oCuJFwIbmAfJQ6+xxDg
         EcWdmNYpV/udR8DWqDlvUwp7K2Rhc59pYoQHDDdaf2wNTjxyclB2pCrxZgu+ZgOLjXs7
         8AVT8Pi3apheF4ngWxeQNmFJXTnx/MJkBdOSPYjTFaFndfcOsqOFXV5VRK5vo95dEBgq
         eh61NRxMUBWeNSGrhXblpEjRrnLubhKRH30h+3iuCwdejsmtIzJCSVsj/t1U5LGGi9+a
         CJcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
        fh=wwOH8YuXPJrRs7g/UDBj1i461fHZKF3VHgqB6K2PgQQ=;
        b=C2fLjWO4cjNYaya5foiai1JiUgEVfRgvG0UQ+y82Ow4MeR6sq7IYFRojWXuo8layAM
         jSm+/VNMETI55GRdOyk31urTYx78Yp0y4aZZMkv3t0ULID2peTlmJzKgRFa2xPorPSNr
         /OM7DA/5avDTgJBcdNJ/5Jv5caxa+fDvjrrZcv+IshOvw0aShrslACZUeoBATBBs4vIZ
         oB6JT768US1j9SvXZ85qdcSFh6+5RpuLS6Jqn60yf14CNHOxkS+3zi+LLTkBx94a3nwQ
         VoEmYUt0seHcxfHFFH+kCUPefeT54+hwkBsUy5aLWYvjmf6nEiQWk/aGjL/5JRrTXRrw
         XiTQ==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166369; x=1797771169; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
        b=nka9tu72crDzdBOoc89qx1BvZGWi5PvFJ06w7931PB1c8kajnJqfuOCZkXKn+t0QdB
         evG7nvdtbi3hIB47+NM6s08IYzuXpEwqIFKZSWLcrcxryX/K6BY3THTElO4df1dhimlS
         W52x+nKDKwtYaLkzWsWxTzvpZXsF6+xSD9Rsyh7lykXfL/n2P7/r+3fuEvzUJrwNpkYy
         ordlbdNBE6e7D8V887HZvRb5tkPM6JHFHlkWizPp4b2E007R715LAPzvKgfp5IaDKrnN
         14lxniMUhJ1aRxhywET9vOIrdXI3VPFsUeOSYHCcLxAJIKIe4LtqMN56ao2CRw0xq2ag
         ig6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166369; x=1797771169;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
        b=SRuDlOBVeMS8/Y8rJsRXtLOUF+r1rJxt/aQzyzTzrzQy9/AsmyznzxndgzG2aHKP4q
         P4OvctyXyuDAoflbHpuzRO4tLLHPM6+8L0GqiGEpfRYczfGkLakSA5y5jdLW+JlSdWBL
         kiDCUbDJoVRty+q5+1EsdBbY/1vk+4WzCMvEqxgldh+UUfFy0d1hWtUJgCulJMAG8mEx
         AvUufI3Iln54sUHXGp5jBA4z1zgeJogi/qBFdJfE5lhx5z0PWQdKTsr9FfKR1gt35ozu
         AOFNYdxS8J28HV1G1G+dr5UPDnWSvlM+XV5UkbIg+5SGYcm49RhT2Fv/iVKcDETjQ7Ya
         UNgg==
X-Forwarded-Encrypted: i=1; AL+hErFVl0i+Tjac08VS0nA94xnrtFfNls2r2hpkamqBLkIEdyx95Zlh9hm/qf0LQLhq7Xg0cGw8ybCvpKd509c=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHwVmM/BWUzs6uwsgIcjnKtkl/1RhTX4fe3vojY2yC7kYDwn7f0
	JFa3zlo4EyBYJIDfm+VzT7dvqy24bmV6DYGYYsdFy93hHO4+DfjxuZE2Y9St1YoweTZd3MF3lyS
	YV9Tb/BvUHtcbpEA334tQTA1bxGIpZWQ=
X-Gm-Gg: AZFdTZc2ukn2tmGBsdMZubko604AdB/WYm0KXLL8J1aDdQvMXJ0hi6wvXnpU2UpnZvV
	AUQAVQf1dJdAJTT4Pr8euApPy4nnHdTTg7ozPfwIIFJla4AnZJYTDkBI1Ob+NsREmSNRUQGkfN+
	4W28b1Bz5tNpKTqXXSufQboSKg3pzb75UmF49BvCK9vkXq/MrdqX07M+wjXstwU0acTK5QAMUF9
	L50P5YsLehSpgrATMMoffh7dGrDyTNEf1EMae3Shpdn0I09x0N48rgRzU6W52X9Cq4Hl5X3Js1s
	f+SshYjUAsom20zN4NdjVwi5dFb/AJt2lLZLg7D5ARUe7uaP2MS2OIXgs1TYMYaXmaJnIgrobci
	H+YQc4cIjlB2lggZrDfYj4MZMq9qaA8Sa+Sft3U4=
X-Received: by 2002:a05:690c:6e83:b0:8b1:7346:f1a2 with SMTP id
 00721157ae682-8b7777fdce3mr13846567b3.28.1797166369171; Sun, 13 Dec 2026
 04:52:49 -0800 (PST)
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
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
 <20261206182304.105150-4-prasanth.padarthi10@gmail.com> <20261207-tweed-excretion-df315bcd8634@spud>
In-Reply-To: <20261207-tweed-excretion-df315bcd8634@spud>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Sun, 13 Dec 2026 18:22:37 +0530
X-Gm-Features: Aa3M54qsDsivLKZ0R-xL-YVMVH7-0PZvOcxsbCxCLVIlRlIdGLMngsm90yZaQ6c
Message-ID: <CAMFFDGi3TQcu_hVQ14oGzUjPEU4JUwvaz25jfQLXvvHeT=_2zw@mail.gmail.com>
Subject: Re: [RFC PATCH v1 3/6] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
To: Conor Dooley <conor@kernel.org>
Cc: linux-remoteproc@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Shuah Khan <shuah@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

You're right. The RFC driver doesn't use aspeed,scu to control the
SSP. I included it for the planned reset and DDR-window setup, which
is still gated on confirming when outstanding SSP DDR transactions
have completed or been canceled. I'll defer the required property
until the driver uses it for that sequence.

On Tue, Dec 8, 2026 at 12:27=E2=80=AFAM Conor Dooley <conor@kernel.org> wro=
te:
>
> On Sun, Dec 06, 2026 at 11:53:01PM +0530, Prasanth Kumar Padarthi wrote:
> > Describe the SCU and reserved DDR resources required by the AST2600
> > Secondary Service Processor. Keep the lab firmware layout and window
> > size policy out of the binding.
> >
> > Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> > ---
> >  .../remoteproc/aspeed,ast2600-ssp.yaml        | 35 +++++++++++++++++++
> >  1 file changed, 35 insertions(+)
> >  create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed=
,ast2600-ssp.yaml
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast260=
0-ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ss=
p.yaml
> > new file mode 100644
> > index 000000000000..abc9496f022e
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.y=
aml
> > @@ -0,0 +1,35 @@
> > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/remoteproc/aspeed,ast2600-ssp.yaml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: ASPEED AST2600 Secondary Service Processor
> > +
> > +maintainers:
> > +  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> > +
> > +description:
> > +  The AST2600 Secondary Service Processor is a Cortex-M3 core. The
> > +  system control unit controls the core and configures its DDR window.
> > +
> > +properties:
> > +  compatible:
> > +    const: aspeed,ast2600-ssp
> > +
> > +  aspeed,scu:
> > +    $ref: /schemas/types.yaml#/definitions/phandle
> > +    description: Phandle to the AST2600 system control unit.
>
> This is listed as required, but has no user? Something is off there.
>
> > +
> > +  memory-region:
> > +    maxItems: 1
> > +    description:
> > +      Dedicated no-map DDR reservation for firmware and data. The DDR
> > +      base must be aligned to 1 MiB.
> > +
> > +required:
> > +  - compatible
> > +  - aspeed,scu
> > +  - memory-region
> > +
> > +additionalProperties: false
> > --
> > 2.47.3
> >

