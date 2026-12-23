Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D78606A31F
	for <linux-aspeed@archiver.kernel.org>; Wed, 23 Dec 2026 12:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0eFw7G09
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvX6j60VKz2ySJ;
	Wed, 23 Dec 2026 23:55:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::633"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798030557;
	cv=none; b=Ff85gPFnSyE+12P4fe5qQv6oQW1//jB2oeqsuDgb6EGf4VqyYqxOg3LSIgD6l+qeMmIHK8/kcG/Bg4fS/yMGyJBKjfsVYhv1bjIoyVlwntnjGAbE1rQ646vnAG7jTGMoY4yej3GazYkHodSeyuQ3USh1F4lwVNaV3MPCDuUOkzlmLG/MX8q1T7Pe8URzy6jTlsqoXmGVLOmkdLQGT4IAyQECES1Ox47mxXuvrmdbvKxpVN98NPPnrIKg78Wdg4JP8Cdznjq0m2Q1r15kt/R8Hzg7ncnhWkB0vK1Kw4Dyc2euS1AnozHuBE89DPXCM29EI49nsL/SsHJ7dUVpes0uaw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798030557; c=relaxed/relaxed;
	bh=2C1a2LFuG3ihE+U80tRDEjZFowekDX+kYmH6jD2QerY=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=RqwPJQ5sDRTsIYN7OkP5betMEuxv2f7zSd98qnoBU/EKo/L4YBTY2Ic5PnO1lwgB23AneZmcmk4dFUJEePWruoDLPvF6c13dKa/CEBd3ucGvRTRTSIMRtGKpuYSGh4mkb9aXgAPd9YRFIZtPNbe5J7ika/jSqmF7l53x2K3h0yqjxwDZduaXO6QgguorqNpjYNDYE/Pm5nun2Z8c8OgzpXMgOAyr421mG8oGNyUEOBTKZhuOveEWvX27XXEDJIbt8QD0tzEI3oEJkCWyshh41LUlr7fEkr03hznwjJORwmF2vXzjhqmW3mNmWeVOyacMSAXJQ1fRgJdxgKjuDgRWCA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0eFw7G09; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com; envelope-from=chou.cosmo@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0eFw7G09;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com; envelope-from=chou.cosmo@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x633.google.com (mail-pl1-x633.google.com [IPv6:2607:f8b0:4864:20::633])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvX6h2d1gz2ySH
	for <linux-aspeed@lists.ozlabs.org>; Wed, 23 Dec 2026 23:55:55 +1100 (AEDT)
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f71bcc2762so10386325ad.3
        for <linux-aspeed@lists.ozlabs.org>; Wed, 23 Dec 2026 04:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030554; x=1798635354; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2C1a2LFuG3ihE+U80tRDEjZFowekDX+kYmH6jD2QerY=;
        b=0eFw7G09CloR5j63hgbiM2XJj3lsOJJL+FCgTDkitCDfBlTvwxa4TA8F0Uw0EKyVMK
         XpoTQfQxhLhXbz+a21dFhi9etywHt3VWZ7KIlxl2jSEjkn08tq2lQrSd7KXtZScroD8d
         cMMHQIYQ2z1NavT4t+A3o75oI79rHoWXu67vx5KwoWfJxyiPU3GtMt+zUWtY9NDFxv45
         edoNUWPs1toLNonGhPQMiR+rzRmNFxv/6j/MtsLTzg9/0qBwlA3vYcKypPKaUbBcsjiP
         tPF+Q9VBJdsCKhNxSs5DAZZJeBfk9WsKLIxpklMfK9HlTDr9FiaFpWbrmum9Uue0J1hq
         ogLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030554; x=1798635354;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2C1a2LFuG3ihE+U80tRDEjZFowekDX+kYmH6jD2QerY=;
        b=Z6wD0YNp9a3PoKETKlokLSsi/p8YRdD6hhAsfTcJEKsVhk0LvXrIM4/1bLx2qu5hSw
         cmBoAZs0AAXJI0wHIYZ8KLMW7Sui/DmhryMKZhTxvIdil+0yhYeK6CRwnsA4/DShiXnR
         W0MTPzbA9+Essa3pEvTERTpUob4deZVJ1DCeHsqhYYXGoO75oU8EtAiNhdzCx9LaIoLF
         HIdTpw6Np1kjUY/bDjEYgOWd83DCp+i5j2GOuLyHuQqFBluR4g1a8af4t2IftI6ZT+YD
         CEWySPSL+wpdDK93Wu2vrIgrWMfR9u++IO+G82nTHgL85U3zHX6IpWN/bahg1QhTQ9Qj
         1MaA==
X-Forwarded-Encrypted: i=1; AL+hErGXhoy6gWVC0Pa4QD1fTwpuxIQtrPqXW3QVFas29QNOAEoYp9omoA9kjJn2mpw+4VSFt+BlGEkSMyRWaCU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uF2kjwkMOjhRGXd37xzuB9rZLw1A64lDwK0jKdnYbZzu1fHNvVu
	ltESsJ2MQj9rMKZFzN+udB/nJLBWPzcCH1QwnUBrkwcbdaCvjfnB+/x0
X-Gm-Gg: AZFdTZfLn2hfAF1nR4BOo0csTUDpLq4GHPuFbGIIOHf2igjmsSIA7LibxDoQeHDkP1e
	pBdYJMnv9XnWehGuilgsVIWeDUp9KXqdZnuBS5wwQlt2htP9NFbFyR5cMowjiYtLyGUXAJwAwMq
	7Q10wp5mj3yJiF4VrqOizWI17P0ItlPBTOoIFzmqyQka1qdNTX/De5PvhlmECVcND0bo3TMePBT
	gMHwrKE4i1mHeswa88ga56AyX6qvP7a2faVGkHOF+aHZ3EyHADlgWA/ZF67QFgI4vudpHwC2e40
	ntH0YvL0VBRaiDthJC4SUsY/NBvgXq6sexlZ4LI+7Cr9wDUMdvAdkBQOKYAS/98NC29mTFjLlMw
	HsJTWdOZGYQF5oKRJWVBpS8YsfOwGoRtS5bQgEzDP8YlfO0gBLs1ZJcbIWihc2Dw7oVowXjSsBl
	zct+QSnI1dtAV9RFkxFxaa4iT2U4PXVTN63e86mQlJw6blx0kmNyjk4pNL+iWkLSOxjerlQ1YBj
	Fbp10fjYmqS83GMDHz5sfOuFoGGaJUrR5tPVb1x72DEzvPoDHxR6Jn8B6sissRIXtmC8umRkyCc
	nVm9jsQf1/T2RQD4g/4tVRWDEVVDK8Fi/1xA53DSSEQ4BzJp7FvBUfTKDhHvTvqBjDz81prSgSQ
	KGopES9UMgLigK5YZefbKNQ==
X-Received: by 2002:a17:902:fc85:b0:2f5:34d5:54ee with SMTP id d9443c01a7336-2f772356d9amr45959095ad.36.1798030553821;
        Wed, 23 Dec 2026 04:55:53 -0800 (PST)
Received: from cosmo-ubuntu-2404.. (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm62820715ad.35.2026.12.23.04.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:55:53 -0800 (PST)
From: Cosmo Chou <chou.cosmo@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	joel@jms.id.au,
	andrew@codeconstruct.com.au
Cc: ryan_chen@aspeedtech.com,
	billy_tsai@aspeedtech.com,
	tan.siewert@9elements.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	cosmo.chou@quantatw.com,
	Cosmo Chou <chou.cosmo@gmail.com>
Subject: [PATCH] ARM: dts: aspeed: bletchley: enable PWM and TACH support
Date: Wed, 23 Dec 2026 20:55:27 +0800
Message-ID: <20261223125527.1800305-1-chou.cosmo@gmail.com>
X-Mailer: git-send-email 2.43.0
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the PWM/TACH controller for the four dual-rotor fan modules and
add the corresponding pwm-fan nodes (PWM0-PWM3 at 25 kHz). Each fan
module is driven by one PWM output and reports its two rotors on a pair
of tach channels (TACH0-TACH7).

PWM8 to PWM13 are not fan outputs; they provide the step clock to each
of the six sleds' stepper motor drivers, so only their pins are muxed.

Signed-off-by: Cosmo Chou <chou.cosmo@gmail.com>
---
 .../aspeed/aspeed-bmc-facebook-bletchley.dts  | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts
index aaf7450f57ed..a394fac10df6 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts
@@ -205,6 +205,26 @@ iio-hwmon {
 			      <&adc1 4>, <&adc1 5>, <&adc1 6>, <&adc1 7>;
 	};
 
+	pwm-fan0 {
+		compatible = "pwm-fan";
+		pwms = <&pwm_tach 0 40000 0>;	/* 25 kHz */
+	};
+
+	pwm-fan1 {
+		compatible = "pwm-fan";
+		pwms = <&pwm_tach 1 40000 0>;	/* 25 kHz */
+	};
+
+	pwm-fan2 {
+		compatible = "pwm-fan";
+		pwms = <&pwm_tach 2 40000 0>;	/* 25 kHz */
+	};
+
+	pwm-fan3 {
+		compatible = "pwm-fan";
+		pwms = <&pwm_tach 3 40000 0>;	/* 25 kHz */
+	};
+
 	sled1_gpio_leds {
 		compatible = "gpio-leds";
 
@@ -1582,3 +1602,34 @@ &wdt1 {
 
 	status = "okay";
 };
+
+&pwm_tach {
+	pinctrl-0 = <&pinctrl_pwm0_default &pinctrl_pwm1_default
+		     &pinctrl_pwm2_default &pinctrl_pwm3_default
+		     &pinctrl_pwm8g0_default &pinctrl_pwm9g0_default
+		     &pinctrl_pwm10g0_default &pinctrl_pwm11g0_default
+		     &pinctrl_pwm12g0_default &pinctrl_pwm13g0_default
+		     &pinctrl_tach0_default &pinctrl_tach1_default
+		     &pinctrl_tach2_default &pinctrl_tach3_default
+		     &pinctrl_tach4_default &pinctrl_tach5_default
+		     &pinctrl_tach6_default &pinctrl_tach7_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	fan-0 {
+		tach-ch = /bits/ 8 <0x00 0x01>;
+	};
+
+	fan-1 {
+		tach-ch = /bits/ 8 <0x02 0x03>;
+	};
+
+	fan-2 {
+		tach-ch = /bits/ 8 <0x04 0x05>;
+	};
+
+	fan-3 {
+		tach-ch = /bits/ 8 <0x06 0x07>;
+	};
+};
-- 
2.43.0


