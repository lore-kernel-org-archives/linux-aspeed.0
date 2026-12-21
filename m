Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B193C606A31A
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 22:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=RJ1EqrsX
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtYQT36GNz2yfN;
	Tue, 22 Dec 2026 09:51:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797893473;
	cv=none; b=jXHHElJ4NTYDcK1tDL2LHuqX2tcM9F76Ija3l1o5Gojve319Q5zasYf5DlQA35hEGGpgmItT/MvAISTYpEIgcw5IAd44XgODiAoPdZloJO+1D9dh688vH3tp9WRNPNcGtKPY5iEXI6RS0mZCYTemjvyVzVArsUYpMQs/u0ywBG21UrQV9QWbtLeUsN98z2yUxcvXdYM4ITM9KSp1pi4wVBd1bIPQW1e5r5tvpg6iIhP0ji3eBCIZ3K2FAOihrpBmmAFwDM3J7hrJ78AOt5PQp1V9nA9tSbtd54xpLrEO7tziyZVHoI7W9uYnUwKS1J9aPVo8mvydvN9CWs4cs5qOFg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797893473; c=relaxed/relaxed;
	bh=a6NzfxTmtOHfKQreq4LP/Ixd06L0TXF8fcBB8do9SQE=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=TIoiVXYfH69vmxpjWH+JMJaoY5F330fRh21BnXsCQe+RenGeu98sx+wcCZQTViKep+/q4OzxntS4gMuq7sPZ/jfNs3JvRMI5cUeGCg2Ftk5SUcvHyfWMBbb5SVblKXIC4/WpFJ4zepJg+sUDNOhB+1GALIDf4mQOBMbsJsSmofCUAoy9AAuDP16Z6v02dnrMQx8Bn6pauSPuYMnUHwJYLS3/BhMzittyXXeXJJKfxbjCjburk8WrK/HnlIHZndmgZxiK99byZjAJ87rUozWvKGolm7p/6asRYefJLn7uXTQvku4vlExffG66lfSfLwDqZwjlUw16yW59V0ik7yviDA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com; dkim=pass (2048-bit key; secure) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=RJ1EqrsX; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com; envelope-from=tan.siewert@9elements.com; receiver=lists.ozlabs.org) smtp.mailfrom=9elements.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=RJ1EqrsX;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=9elements.com (client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com; envelope-from=tan.siewert@9elements.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com [IPv6:2a00:1450:4864:20::42a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtYQS3slJz2yf5
	for <linux-aspeed@lists.ozlabs.org>; Tue, 22 Dec 2026 09:51:12 +1100 (AEDT)
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4ec860521d9so100509f8f.3
        for <linux-aspeed@lists.ozlabs.org>; Mon, 21 Dec 2026 14:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797893469; x=1798498269; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a6NzfxTmtOHfKQreq4LP/Ixd06L0TXF8fcBB8do9SQE=;
        b=RJ1EqrsXpWkSJecorV9+ZTitRTneUzKNZgKDBZvTRMOwljapj7JJqkj1cwSi9G/wbv
         RyK5zUv/QlF0FrYrcLyFT1uWPp5+lhb/UqczY8P8vZvgi7tq39OnUirlvi+Um85AcNkv
         U377XhTtvTC53gKEylnJn+4h71IBfYF4PJmfoTahszAQNVjBA81bMvXGq6P8rJxkvkPC
         P1B5r4rBhitkHRU/pZlQkQuhCQypXMk6Mgno80JycN6hivrez3NHtOhftpnASWmwJH+1
         s7BzbS8hlZvz9/xF///ylzm+DmEdvUDTsUcnzw3Le1YnSUWjQ+/lWHcHWMA5tMUyV8BO
         +tfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893469; x=1798498269;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a6NzfxTmtOHfKQreq4LP/Ixd06L0TXF8fcBB8do9SQE=;
        b=2Uc0ZoMhB6pz+tMYfVSn81JBS6MRiUvwu5OCbprkgH29dhBs3WaRVw0Nk0dpdH5mBI
         1Kzvg3+Jz/Y14aRG5H1kS374VDeLetWNz5zRzBNBzTBjBy/Y5QdYSggcKbItmYGSwHfI
         20VgiXwqZTBUXmUiiaIQyE01KQ4J4V64sSZO5mrbHzkCz/D30Ut/SVuCiRv0+4pN7ipA
         M46NBgX140AZNWJoXNpWS5V/gaPpONzX0m0gh1Hjx1hauBghCwUSw5vt5vv3VxgMCQnG
         2iX8k24p0vxF4j5DHWQOst+OXfZbv4FKj2Zo5kP3mKKc8uCFV+tfOErXdGslEwGZM+o8
         MkfA==
X-Forwarded-Encrypted: i=1; AL+hErFgr/9vC2feU96Cv6rH5Eh7oJ9XwJU7eeoxNooOE+4GlgEG9YX+p5U4o82Uqbsg+w0SaFPrxwQiskTtppY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uE2S4/+dvhvlb1vFC4KHTtEnEf+kiadONonUP1USL39a7mhmK8N
	1AdkX5cX1Nln1g+TYqUMLOV6QYF0ZYO/3SLM7XjzJC1BRMFHjGPR+lw7+FqAo2oCKpY=
X-Gm-Gg: AZFdTZfbPF9AhpUCoOtCDpJhRkiXgsf3uD1VdqPU8knA9vC4Q9fueAv8Gm0n9A2YSTa
	ymUi4kxFIPFr/8mef4D5UJk2ck6GByOBEnTlX1f3DaSJzdOx/KsLtKqPhBKHtjWLEjsWoO5AF3x
	U5uISvIz7whOOVwIxiMBdatRIXNxuXtFK9OFXDPt2idrq+wBhmZYRyPpUlgKVNhg0M5p4+8xsN9
	GDePVeV2pLj29rkNEq1LrDKgwJBMp7IMLM3Mvfoda4uLIn9omJZYn50qcbNVTy+3ZXLZiRdj17M
	UKs+5Mud18FYY/wjwKXsZzfxaYK120L2+vtvqPwi/z4GiHBFsRiNdVWDxDBmVdkRHfzSmAnpfee
	4dITRpXYcsHPR242YNDHGg9JjtwpENcTIyfVNRS9/iRI4EzaxRpdu4peKXNMc/wea2rAriyXHcz
	L8DSjvy2KseMPPttW6qjfaotF8TBYmlDuGFYTfRsuQfZ76HnLdyCR3RXOyREhaBC6GiYNRMbFBF
	UfQ7cXD+SwQPRvg/wtngmvRREnI2VvC1xlXd4CTIxciAkg6k48qwdQW0yxbrb5SKFNXXqDyejX2
	bAUcC0a9hnyJCNMvas259FbupeH+V2bfJEP5QDDBgqAtQtMiDkS/APQskL+XwXKsm8/N
X-Received: by 2002:a05:6000:2082:b0:4f0:1ec6:fdaa with SMTP id ffacd0b85a97d-4f01ec70058mr80034f8f.37.1797893468338;
        Mon, 21 Dec 2026 14:51:08 -0800 (PST)
Received: from white-mocha.local ([2a01:599:840:8f3d:afac:ae99:bc64:4585])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm12087928f8f.37.2026.12.21.14.51.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:51:07 -0800 (PST)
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/3] ARM: dts: aspeed: jncrp: Add host BIOS SPI flash
From: Tan Siewert <tan.siewert@9elements.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, maciej.lawniczak@intel.com, 
 Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <ecd44fd4b62a07bb0d34b5c580cb1820fd4f50b8.1797890769.git.dawid.glazik@linux.intel.com>
References: <cover.1797890769.git.dawid.glazik@linux.intel.com>
 <ecd44fd4b62a07bb0d34b5c580cb1820fd4f50b8.1797890769.git.dawid.glazik@linux.intel.com>
Date: Mon, 21 Dec 2026 23:50:53 +0100
Message-Id: <179789345360.504257.2224707241935657841.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797893455; l=1047;
 i=tan.siewert@9elements.com; s=20260527; h=from:subject:message-id;
 bh=zhe3StB91qXXDaPyqQDLg8HlQsNzV1Rb4/gkl5Uiapk=;
 b=O6Bq2iXoy3IKha5/PXmjVTUk0FCfk89SIZSw0BQdq7inJRDR1mK3AgHiG0UNx8gib/St85Fkw
 MDn+c7ISL7AC2NqZ+RP0RnxAJIWX+i+RX4lvsd9uEhT4nYRBNGxiZ9p
X-Developer-Key: i=tan.siewert@9elements.com; a=ed25519;
 pk=ORQd/zQf+LsAvJGXP1CjQwVO6t6iEOGq/eGUsmRVTG4=
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Describe the host BIOS SPI flash connected to the SPI1 controller, so
> the BMC can update the host firmware.
> 
> Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
> ---
>  .../dts/aspeed/aspeed-bmc-intel-jncrp.dts     | 19 +++++++++++++++++++
>  1 file changed, 19 insertions(+)
>
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
> index 8eae2b91feac..3cdb90ff999a 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
> @@ -300,6 +300,25 @@ &sgpiom0 {
>  	status = "okay";
>  };
>  
> +&spi1 {
> +	pinctrl-0 = <&pinctrl_spi1_default>, <&pinctrl_spi1cs1_default>,
> +		    <&pinctrl_qspi1_default>;

You're enabling QSPI but then only set the bus-width to dual SPI? Are they wired
to the BMC or not? If not, then drop this pinctrl set, set the bus-width to 4 or
explain why you can't use bus-width 4 if they're wired.

-- 
Tan Siewert <tan.siewert@9elements.com>

