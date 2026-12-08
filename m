Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148B2606A31D
	for <linux-aspeed@archiver.kernel.org>; Tue,  8 Dec 2026 06:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=dYS+GIed
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk8Rc5SX1z2yDD;
	Tue, 08 Dec 2026 17:38:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796711884;
	cv=none; b=avcMcHUS7mEQMi+RNJSaIweimZ4XXIpBqgm/x/JvhqZjmcHb+/sq8JULbKV8e2yjfLlyTd8X9BVFbSDmkc1TEJB+1dvqoHLRekbfIi5cIpCLRySnOQxIaDMk4RlAES4Zt+XxG31a1rvxKsDcJGw1CziGuRNwI5V83zWbPByL9QDyqxGiG8eUT5fmTooGVmndlcXV+3E2IVnGmxon8mlbcJ6x5+m1+C3uwOEP9xzEBiY42dq8Z0G46B8mMAkkNyqRSxpkdkxecyxxPnEhrtxAXSUHf5Ahm3T6nzZMhu8BQJeiJNcV0nUqoKFlccuyF8MGkNtucIjz9+i7ULqjWSrsDA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796711884; c=relaxed/relaxed;
	bh=vP8hd0i/YGDNj/J2S648/nhGPB04eMULWMBfw3ZQaQw=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=o3Hw0DZrNtE4QU4VRSqf38OpTlWWblD54dXxS/ZrcLNakyN9ZPDosJsKUOpETrpZ8iwp3XJ6NTOKdZFfeuhRFES6SI/96++zaz/L0ZqMMc2waCwCo4YSvgm2D/RFYNAt7W0XWGf/MJ/TYBjxv19Y2Zuk993ZHX012GiTVldhRHNcz8qdayqTNP8ZWOBItOYzXaz2IV2XSRfTUSfU5QGffs3ytQ/F4azDdfW6XDgO7KIU1VsQhfAPk3JDh8nnrG6bkR8y/oQoL93wwcpPHm6IVvq4Hb1WBHOL1Gg6wXi9gVMhx2E/Y7L+nHXP/N+LlSgydKkkhLvgI+R5kSmQWyd3vA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=dYS+GIed; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=dYS+GIed;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk8Rc1x3Qz2y2B
	for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 17:38:04 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796711883;
	bh=vP8hd0i/YGDNj/J2S648/nhGPB04eMULWMBfw3ZQaQw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dYS+GIedAzVnH7hzSfHUOznb2NEDu4RM65tRP82Oe5WLIe72bQeWXrrlCbhNCemSv
	 m6H1zKxvyAyDmvLAYPxd6VDM5NbfR/mKzicWgeE600cJHIJuRMJaTw4HRtISWpBANu
	 kun9RJvy0UzntuVrPPtDPx4lJgkqEC3Mm9MhcapzLg0qZO+mbJkR79MEi0bugTCcLX
	 kXxmKEch2sExUtgsVZCk++lFhJOsiVkN8n+SFk/fCqGSmQD2rV4hUzmmkPjlas5jhf
	 G8cguYJN/PrTU5XG+cJeU5OZ+pnLzUgbUjsK1WEU6cbeMYiL6DSrOBzV3ANHsG0OKW
	 ETJao6y+0cWAw==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 17659601B3;
	Tue,  8 Dec 2026 14:38:03 +0800 (AWST)
Message-ID: <f4105f747532589cb543a34c6c7284089e745231.camel@codeconstruct.com.au>
Subject: Re: [PATCH v10 14/16] ARM: dts: aspeed: anacapa: Update EDSFF power
 status signals
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Colin Huang <u8813345@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	 <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	colin.huang2@amd.com, Rex Fu <rex.fu.amd@gmail.com>
Date: Tue, 08 Dec 2026 17:08:02 +1030
In-Reply-To: <20261029-anacapa-devlop-phase-devicetree-v10-14-26ee3cf9d9d0@gmail.com>
References: 
	<20261029-anacapa-devlop-phase-devicetree-v10-0-26ee3cf9d9d0@gmail.com>
	 <20261029-anacapa-devlop-phase-devicetree-v10-14-26ee3cf9d9d0@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-10-29 at 21:38 +0800, Colin Huang wrote:
> From: Rex Fu <rex.fu.amd@gmail.com>
>=20
> The CPLD definition for the EDSFF power status signals has changed
> from PG to FLT.

What do "PG" and "FLT" mean here? What consumes the line names? How
does the migration between the CPLD definitions work there?

Andrew

>  Update the corresponding SGPIO line names to match
> the CPLD definition.
>=20
> Signed-off-by: Rex Fu <rex.fu.amd@gmail.com>
> ---
> =C2=A0arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-dvt.dtsi=C2=A0=
 | 10
> +++++-----
> =C2=A0arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt1.dtsi |=C2=
=A0 6
> +++---
> =C2=A0arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi | 10
> +++++-----
> =C2=A03 files changed, 13 insertions(+), 13 deletions(-)
>=20
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-
> dvt.dtsi b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-
> dvt.dtsi
> index 3b3967b47980..698308049c38 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-dvt.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-dvt.dtsi
> @@ -162,7 +162,7 @@ &sgpiom0 {
> =C2=A0	"L_PRSNT_EDSFF1_N", "",
> =C2=A0	"R_PRSNT_EDSFF2_N", "",
> =C2=A0	"R_PRSNT_EDSFF3_N", "",
> -	"HPM_EDSFF_PG", "",
> +	"EDSFF_BOOT_FLT", "",
> =C2=A0	"", "",
> =C2=A0	"P12V_PWR_CABLE_PRSNT_L_R", "FM_BMC_READY_PLD",
> =C2=A0	"PRSNT_NFC_BOARD_R", "",
> @@ -208,10 +208,10 @@ &sgpiom0 {
> =C2=A0	"PDB_ALERT_R_N", "",
> =C2=A0
> =C2=A0	/* L0-L7 line 176-191 */
> -	"L_EDSFF0_PG", "",
> -	"L_EDSFF1_PG", "",
> -	"R_EDSFF2_PG", "",
> -	"R_EDSFF3_PG", "",
> +	"L_EDSFF0_FLT", "",
> +	"L_EDSFF1_FLT", "",
> +	"R_EDSFF2_FLT", "",
> +	"R_EDSFF3_FLT", "",
> =C2=A0	"HPM_CPLD_HEART_BIT", "",
> =C2=A0	"RBB_CPLD_HEART_BIT", "",
> =C2=A0	"LBB_CPLD_HEART_BIT", "",
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-
> evt1.dtsi b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-
> evt1.dtsi
> index e429f7be46db..f61cf5b3718c 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt1.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt1.dtsi
> @@ -968,7 +968,7 @@ &sgpiom0 {
> =C2=A0	"L_PRSNT_EDSFF1_N", "",
> =C2=A0	"R_PRSNT_EDSFF2_N", "",
> =C2=A0	"R_PRSNT_EDSFF3_N", "",
> -	"HPM_EDSFF_PG", "",
> +	"EDSFF_BOOT_FLT", "",
> =C2=A0	"PWRGD_CHEH_CPU0_FPGA", "",
> =C2=A0	"PWRGD_CHAD_CPU0_FPGA", "FM_BMC_READY_PLD",
> =C2=A0	"", "",
> @@ -1013,8 +1013,8 @@ &sgpiom0 {
> =C2=A0	"PDB_ALERT_R_N", "",
> =C2=A0
> =C2=A0	/* L0-L7 line 176-191 */
> -	"L_EDSFF0_PG", "", "L_EDSFF1_PG", "",
> -	"R_EDSFF2_PG", "", "R_EDSFF3_PG", "",
> +	"L_EDSFF0_FLT", "", "L_EDSFF1_FLT", "",
> +	"R_EDSFF2_FLT", "", "R_EDSFF3_FLT", "",
> =C2=A0	"CPU0_CORETYPE0", "", "CPU0_CORETYPE1", "",
> =C2=A0	"CPU0_CORETYPE2", "", "FM_BIOS_POST_CMPLT_R_N", "",
> =C2=A0
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-
> evt2.dtsi b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-
> evt2.dtsi
> index 5c0d874fa24a..766aa26b6cea 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi
> @@ -370,7 +370,7 @@ &sgpiom0 {
> =C2=A0	"L_PRSNT_EDSFF1_N", "",
> =C2=A0	"R_PRSNT_EDSFF2_N", "",
> =C2=A0	"R_PRSNT_EDSFF3_N", "",
> -	"HPM_EDSFF_PG", "",
> +	"EDSFF_BOOT_FLT", "",
> =C2=A0	"", "",
> =C2=A0	"", "FM_BMC_READY_PLD",
> =C2=A0	"PRSNT_NFC_BOARD_R", "",
> @@ -416,10 +416,10 @@ &sgpiom0 {
> =C2=A0	"PDB_ALERT_R_N", "",
> =C2=A0
> =C2=A0	/* L0-L7 line 176-191 */
> -	"L_EDSFF0_PG", "",
> -	"L_EDSFF1_PG", "",
> -	"R_EDSFF2_PG", "",
> -	"R_EDSFF3_PG", "",
> +	"L_EDSFF0_FLT", "",
> +	"L_EDSFF1_FLT", "",
> +	"R_EDSFF2_FLT", "",
> +	"R_EDSFF3_FLT", "",
> =C2=A0	"HPM_CPLD_HEART_BIT", "",
> =C2=A0	"RBB_CPLD_HEART_BIT", "",
> =C2=A0	"LBB_CPLD_HEART_BIT", "",

