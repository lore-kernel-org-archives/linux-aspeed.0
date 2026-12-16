Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8FB606A31D
	for <linux-aspeed@archiver.kernel.org>; Wed, 16 Dec 2026 21:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FAldXXG7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqST81F9Kz3f4F;
	Thu, 17 Dec 2026 08:57:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::1135" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797432484;
	cv=pass; b=X14qlSGAZ2tt1lkcvn+zMAAF7tpy/RPqNbp7Iewgg7GlJq6YsGBjOQjieAvkm1OPA0+x1L0rbcTlbAffv4Z4cNeAXB81UsIJDMggAt27sh7jHnKhSh+1qMHzxa4pMBO2sPNpKJBKN9gr5BPoGSIgK13n8wrIbWS90Rd2a1tLYax7J66udrlYSPezwifF4PahxgvJwrLTAY+OuRuNtO+VFQ2QDQCRQaHKFmo4D9potxQh+QaWW1+ifGuh+E6hhevuwHgQfzEs7A4idrNDG4H7RoDThPI7K2fQ/M8y8QG++Brz8BN/GpPHCteBHRrLa/Jg1wavRF5RtVL44jTY4kHB+w==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797432484; c=relaxed/relaxed;
	bh=NECB5FEV3YmAoA0WkKbBd8sbQ1CY32d1R3zSo63L/7A=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=BPyPK68nnZgA3KquMkD43c4LJbIIjgzP7Iul5RpyVZaCB7sxBxe41n470jeKd+1IgPxc+RD6/ZxSRdB7n/Av7wDJ/xlg2bmML6MpoT74Y/v1pwC7AOvUtL1t771YxKWSX52ChoatgUIzcjE6PaB89uD5Y3v0+/7nOOYHkIDPoTwaTRun/38FW7PNRv3lkxdQfQog/MOEwpFifQGiGrK6QoiZR32zSCpq9N2xiye2nPMUdVDb6zdh0hKThQwry4RyKkQ1bA3g5JhTFRRrvcCwiTA4MXzcdbeS0NgY5dFXTD29LFvILb4JbHi1OyrLem5OA3aKulsW/WHj5kFrXOJLPA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linaro.org; dkim=pass (2048-bit key; unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FAldXXG7; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1135; helo=mail-yw1-x1135.google.com; envelope-from=mathieu.poirier@linaro.org; receiver=lists.ozlabs.org) smtp.mailfrom=linaro.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FAldXXG7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linaro.org (client-ip=2607:f8b0:4864:20::1135; helo=mail-yw1-x1135.google.com; envelope-from=mathieu.poirier@linaro.org; receiver=lists.ozlabs.org)
Received: from mail-yw1-x1135.google.com (mail-yw1-x1135.google.com [IPv6:2607:f8b0:4864:20::1135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqGxH3FCmz3ck3
	for <linux-aspeed@lists.ozlabs.org>; Thu, 17 Dec 2026 01:48:02 +1100 (AEDT)
Received: by mail-yw1-x1135.google.com with SMTP id 00721157ae682-8b7ccbd5fb2so2261607b3.2
        for <linux-aspeed@lists.ozlabs.org>; Wed, 16 Dec 2026 06:48:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797432479; cv=none;
        d=google.com; s=arc-20260327;
        b=OUA3pzqcj45pP8ZIQp73fO/6ybwD8HWpUu1+SsnRs+WcwJ1oO0W4hSEI5gYQLQqj1C
         GNVovpDkfZkrHxAe9OUjwgZKO8Y3On6SYtIsYkoDQJJYKAlJVxyUp2+4NLHhQOl12um4
         PCDjv3rNY7wtSyj+nIFand80o2cXYaOh8Gqje2efYQU71jrCjJnTma1ZImIIGZJeZ8cy
         MrmTWJF2juGhkwGSrZWO/tm/G/rLTDg6V1SRWMJI139VRA1NfQjL4OPuX6kivu8GXBg4
         +B7+zrgu3OW5pMtszKTOWBmO620R17wfN8Ny6D7F3uiQzHSkkqs+RYXRlZXZDqTI+/aW
         0Fzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NECB5FEV3YmAoA0WkKbBd8sbQ1CY32d1R3zSo63L/7A=;
        fh=IcXdWvvRI88YnscXanx7h0mCzo+ZWDJL19cNCL8xFS0=;
        b=E79ls/tAvYcl+Ul4nmD9Qxz5z3bhl/nWqgRJt1q/qvbe7ZwqumjWjmxWavnRtHB7Yv
         03rd9UXazMHH6/pRcL1LI18TEBnEy4Rx4U7N8zNUiJXUHw6FNysg/1xL8G5jayiPW85j
         IQxYSPEaXDY0qKlkLUNNkHtMMyjEdxhJ3Y0cyyj60RK8dEVuzagFvffY2h5SzwVmi52i
         ap9/L6Ji3dRwHd+CDoI3u0/QFeSz0pRA4g+A3QPWZF8XhW+Ekf9ZF2mlAyJppq2SX/qS
         k6ZvN50Dk720YIcZ9iO+YtV8GwVOZ1L9tJ8PeucHXGaxFa0d5U7O6PuK6HH0ISGqEKxw
         2n0A==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797432479; x=1798037279; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NECB5FEV3YmAoA0WkKbBd8sbQ1CY32d1R3zSo63L/7A=;
        b=FAldXXG7+xnfl+i3p7E2bq0CgtL1nKog2WXTtDMK2ABsmNF5K4q7LzCs6ge85xFz0N
         qyGQ4+JCU8xKA1aMx/vLS6f7mKeUjCihjlQEuqlXYjzrIkMhg+4d1XVp+rwbL8E3KefF
         UMKx6T8StCwFyhBVKZm94QHcb/dgFgTt0/GkQdDPTy/+Gw54hHsmrFy6uoOy/lDk0IWg
         MhzIPM0HByk6DHQhGMrznXQvNL86WMPoa5EOsS5vcKHiHSsWlEinbviiE+XLAPytAx3F
         xAjIXM6IbaWWRwp73JrnRKTlvARHGvityEplQEJ2xqtniJarxicgzaYLpcD9w/c106fa
         5qWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432479; x=1798037279;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NECB5FEV3YmAoA0WkKbBd8sbQ1CY32d1R3zSo63L/7A=;
        b=lkvLMMkFuZkoX1xbeVtyVmhPkZhy4B4C1qdvGh46hbN9piQpXCLbku0jZK+nqS16rC
         cCYVAaW7qt9nQTG5neQRYpGR9L1U3Md8XCwyrJwSw6q0yCHR7rT4/P144fqX7c36iuV0
         M5LEhxrzXFh16NelEI43zUwPjkshtkfYjgKj1fYdYHWVqeHWDvXrUvrbPRsVTCN0EyHM
         0xdODduErkahVGCLHumVVR9SuNh0kNayihNY8tkvEzVSmooMEZtccF3f8I+rmCIvOMXH
         f6nNQZaGhm7JZ8ywVtzsSfyRwpzCXVuOQCwKX3MgL/bKcuxLZb/4YHqNQRGrLRwF1clL
         LN7A==
X-Forwarded-Encrypted: i=1; AL+hErF49MOgmFep0Qc02ZwbGeTV8JOw5btpxhIm25GsfT/N6fAJRkudVBFW6giUjL2rrsLCCtkz1tkvPWS/4bg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEiObRe1I3U9GHQtVCZomncJy1JK7Ybi/DgaQvsnL3yYKFUtR7F
	QuHLozUWUHae527GKce11uO90OY079kCXlcsB+jW0NhY4d7pdLJeGM97fKsfVJPUX1MIuUqLzlm
	rwiTgsr8zhTpFRK9xIRvO4Gu+GL/nRuQDLZijN5Pvmw==
X-Gm-Gg: AZFdTZc+P6jp0WZVozqI+RI7qEMWO+P3hyp06+ctI1G/I8hJaAloQwP1dtLPJZ4byb3
	Q73kaeqTuPqHlPCm9a+IstV2uYuyuB5JGDEnD4Yted53ILPktd1Us1pKwPLtHgEeSLJ06qg8/hs
	npK49iH5TXJpSXE011vaefliut15voUf0HTRgN/aiap58NDpI31zYrajwDRFdvtD9Tt5Ggt84Fh
	fLvE096sFgWx5WSTxl90lRMrvnzjOcF7eoQlzmHGrWt+PkrQCPDoQCaHQPdNSJcwuunEDPSnVjy
	IPhmclwMaQYTr39OZliaSlw9adydbBYh9v/D7XCcUN44gRxO9DukwxOD62dktpksTB796ZB8/qL
	I2JvWAoX9hOK3NLHCUI+V9ApfXmETmFvSiVh/iXaxEgmM72i7h/gKvGMIi1aOolIGXcgq+TE/bo
	/rK2SxeMOjHZtTf1kF
X-Received: by 2002:a05:690c:6602:b0:8b4:c9f5:522a with SMTP id
 00721157ae682-8b7bf25104cmr11641397b3.22.1797432479144; Wed, 16 Dec 2026
 06:47:59 -0800 (PST)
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
References: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
In-Reply-To: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
From: Mathieu Poirier <mathieu.poirier@linaro.org>
Date: Wed, 16 Dec 2026 08:47:47 -0600
X-Gm-Features: Aa3M54r84s5k53U1EBg8Uu1GUvH6UT6xuE8lYxtKafw3RpMN0bAEC7Y6cRB0t7g
Message-ID: <CANLsYkx4KQyuW7G7qN0qRZjPTXTJpvNzXUAAk8aSTE57ikJX4w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/3] remoteproc: Add ASPEED AST2600 SSP support
To: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, linux-remoteproc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Although your work is currently second in my queue, I likely won't
have time to review it before the holiday break.  As such, it won't be
until January before I get to it.

Regards,
Mathieu

On Tue, 15 Dec 2026 at 21:37, Prasanth Kumar Padarthi
<prasanth.padarthi10@gmail.com> wrote:
>
> The AST2600 includes an on-chip Cortex-M3 Secondary Service Processor
> (SSP) that can run fault-isolated OpenBMC offload workloads alongside
> the Cortex-A7. This RFC series introduces the Devicetree binding,
> remoteproc driver, and disabled-by-default aspeed-g6.dtsi nodes for
> the SSP.
>
> The SWVIC mailbox controller has been split out and submitted
> separately as [PATCH v1 0/2] ("ASPEED AST2600 SWVIC mailbox support"),
> which this series builds on.
>
> This series remains RFC because firmware loading and start are still
> gated pending two hardware clarifications from ASPEED:
> 1. When stopping or reloading an active SSP via SCUA00 (asserting CM3
>    reset / clearing enable), is a bounded settling delay (such as 1 ms)
>    sufficient to guarantee in-flight SSP DDR transactions have completed
>    or been canceled before Linux overwrites the DDR window, or is there
>    a status bit to poll?
> 2. Does the SSP have a separate SCU clock gate that Linux should manage
>    via the clock framework, or is SCUA00 sufficient? (ast2600-clock.h
>    currently exports no SSP-specific clock or reset IDs.)
>
> Changes since RFC v1:
> - Split the SWVIC mailbox binding and driver into a separate non-RFC
>   series.
> - Reordered standard properties before aspeed,scu and added a complete
>   example to aspeed,ast2600-ssp.yaml.
> - Cleaned up driver headers, Kconfig wording, and probe validation.
>
> Validation (Linux 7.4-rc6 base):
> - ARM and ARM64 COMPILE_TEST driver-object builds passed with W=1.
> - aspeed,ast2600-ssp.yaml and its compiled example passed dt_binding_check.
> - scripts/checkpatch.pl --strict reported zero errors.
> - A prior lab build on an ASRock Rack B650D4U (AST2600 A3) verified ELF
>   boot and bidirectional SWVIC doorbells using a cooperative-stop test
>   firmware.
>
> AI assistance was used for driver revisions and patch text. Hardware
> tests were run by the submitter.
>
> Prasanth Kumar Padarthi (3):
>   dt-bindings: remoteproc: Add ASPEED AST2600 SSP
>   remoteproc: Add ASPEED AST2600 SSP driver
>   ARM: dts: aspeed-g6: Add SWVIC and SSP nodes
>
>  .../remoteproc/aspeed,ast2600-ssp.yaml        | 114 ++++++++++++++
>  arch/arm/boot/dts/aspeed/aspeed-g6.dtsi       |  29 ++++
>  drivers/remoteproc/Kconfig                    |  14 ++
>  drivers/remoteproc/Makefile                   |   1 +
>  drivers/remoteproc/aspeed_ast2600_ssp.c       | 146 ++++++++++++++++++
>  5 files changed, 304 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
>  create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp.c
>
>
> base-commit: 4083b4f1d813b8bf9ab46f41b85459b90a0e827d
> --
> 2.47.3
>

