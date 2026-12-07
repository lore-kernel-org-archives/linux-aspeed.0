Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E05606A32D
	for <linux-aspeed@archiver.kernel.org>; Mon,  7 Dec 2026 18:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTpkHmYb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjrtw4GRNz2yNj;
	Tue, 08 Dec 2026 05:57:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796669832;
	cv=none; b=ISVDJRfz6F3kMmNPpvH+L/YXZyYzNepaMakWP+iz42K6RjCCIfbJo8GDLpObyKU03+Jj2VWb31co2ORAcjvAFttPqYtn2agTrtSLbslBGavTDM3MAWuzJh0LNWjLIz4W1+s0+7t/ESDC2iIxgXaWgNb2F6b+ACWswWZlAQyz1pJrRWeMLw6Lcuinfi5X9MDtkE0FQ2d1oK57jurbe+7xYPKZI/RKFpUK2hMTYgZqBx3GEaOy2xslXxfFJJDR7mPLkLD/k3ktFjgnABnK3qs+WxQggvP/tKv+O9FtC1mmrxkgv1CfB/I5puXTijHPOlC0J7MeFPSrgm70zNsbveq+lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796669832; c=relaxed/relaxed;
	bh=WOUqoKrNfUzfwffT9Ru7lYp7b3YJ6r5v6a1rsopKPcc=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=SxO4fLwtCn7zKjbgZootYQUDgky3lE6Tzz/v+FWxLHHeqkSNyxN8NmjawoSgHrz6wLOgyRQPtJQKYKdJ+lPjtlcvndqBXlFze7eC5FziOuhr8xJEjEiswt2rf4tyxtn25e6djbuqbN8zi3WgOl/b66EBwgdgzkAloQVftJ0JOxt/s1/21VyxARyUZ6inYj0C4u9d+TnjSLtt6WoJZNJ7DcZAWbowPMqPIbURVEHWS+tNodEamuuK5lV+gAgHnETk7tdSABbCsOMazY9OLA6iZ43Z3cAZk/HE/tpSb1f2wq/2Qvlj/zWLugyOxFk0M5WJOnmij24Ktrv5r5laLyF9ug==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTpkHmYb; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=conor@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTpkHmYb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=conor@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjrtv4l5wz2xSS
	for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 05:57:11 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 874504361F;
	Mon,  7 Dec 2026 18:57:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D8821F00936;
	Mon,  7 Dec 2026 18:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669829;
	bh=WOUqoKrNfUzfwffT9Ru7lYp7b3YJ6r5v6a1rsopKPcc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RTpkHmYbKxbgtuB5isx3yIbf3yd+gtvUxt+cUVBtqPKCKUYdAOJrBMAky1mnmOJWj
	 /QHCFNGsy95jbWdrW/xNWBNL4VFhsPwIjBtJCWnnG9HaYqj8kUM4AI0y/7RIpQjVoa
	 VvmOj4jhPX84BlakpnZxH+uKCQkEVzei0KFpw3oh8IjTeokTR5O1YYJ88Zq9zuGyXv
	 zRppAcRwLGgbxyZtFFwPvIwUeAHKNBEwJUX/iiBC8hmnxhdRW0+LVKY3v07cD7jjUX
	 FEayW46507XQ1ZoN+HAzO7VR6XRFc2K6TbWgBT70jwh/PLFTae7dCOyqcnyDLuGWKh
	 gYNoyl39TDw6g==
Date: Mon, 7 Dec 2026 18:57:04 +0000
From: Conor Dooley <conor@kernel.org>
To: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Cc: linux-remoteproc@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [RFC PATCH v1 3/6] dt-bindings: remoteproc: Add ASPEED AST2600
 SSP
Message-ID: <20261207-tweed-excretion-df315bcd8634@spud>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
 <20261206182304.105150-4-prasanth.padarthi10@gmail.com>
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
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="/sQItZ6PNmHoH+TF"
Content-Disposition: inline
In-Reply-To: <20261206182304.105150-4-prasanth.padarthi10@gmail.com>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--/sQItZ6PNmHoH+TF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 06, 2026 at 11:53:01PM +0530, Prasanth Kumar Padarthi wrote:
> Describe the SCU and reserved DDR resources required by the AST2600
> Secondary Service Processor. Keep the lab firmware layout and window
> size policy out of the binding.
>=20
> Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> ---
>  .../remoteproc/aspeed,ast2600-ssp.yaml        | 35 +++++++++++++++++++
>  1 file changed, 35 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,a=
st2600-ssp.yaml
>=20
> diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-=
ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.=
yaml
> new file mode 100644
> index 000000000000..abc9496f022e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
> @@ -0,0 +1,35 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/remoteproc/aspeed,ast2600-ssp.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: ASPEED AST2600 Secondary Service Processor
> +
> +maintainers:
> +  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> +
> +description:
> +  The AST2600 Secondary Service Processor is a Cortex-M3 core. The
> +  system control unit controls the core and configures its DDR window.
> +
> +properties:
> +  compatible:
> +    const: aspeed,ast2600-ssp
> +
> +  aspeed,scu:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description: Phandle to the AST2600 system control unit.

This is listed as required, but has no user? Something is off there.

> +
> +  memory-region:
> +    maxItems: 1
> +    description:
> +      Dedicated no-map DDR reservation for firmware and data. The DDR
> +      base must be aligned to 1 MiB.
> +
> +required:
> +  - compatible
> +  - aspeed,scu
> +  - memory-region
> +
> +additionalProperties: false
> --=20
> 2.47.3
>=20

--/sQItZ6PNmHoH+TF
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcBgAAKCRB4tDGHoIJi
0rwYAP42UW/gqsymFnvn+yIQlfghFesnPOUpede+dGW7l8ZYUQEAhPZO+1rfAxaJ
bnhAm+wGkpPlTeoU4W4Jqq3Kr1dY/wI=
=0xrk
-----END PGP SIGNATURE-----

--/sQItZ6PNmHoH+TF--

