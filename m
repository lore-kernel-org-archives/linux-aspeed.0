Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C604606A682
	for <linux-aspeed@archiver.kernel.org>; Mon, 28 Dec 2026 05:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Us67Tcgt
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyQRb3DPrz2xnS;
	Mon, 28 Dec 2026 16:50:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1033"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798437035;
	cv=none; b=VJ7E12q90HaqfE/I6l4N4fOW82Ms0/dxFDM6YT2FU8ACCscIVTs1q2rvSnTQJc4sMxbVyTq/EZkqb4vloLiNRm8S12Vcuijy9l1sl2V5KQZCpXGuc7cjMFepTgcs1uTLDGPLLjoanLWrerevEiTQqQfzIERu5uhcdZfsPbIKHty/LWo5D6MeNgf0N33IZhbxxQjKcmZIsJgZjtnetV79rxyZvBCSNi5CFETnpmr+JscCw5r/+WdScnaXu//0KB50e30cBD/QB3ShVHT/svCtjsAuQYan1Ltz2morm4B958TB9lg23qy1v7YFFyJkRsYLApTOn6x8yjL1tiqV9PM0qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798437035; c=relaxed/relaxed;
	bh=2yqXjSB8d1gSOjBOuFg2Yz4Sb8YjkE0mQoLeKZhkMT0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=AJayr4FFX2VWTOkH9r7j5ZDK4qd8D/44eqjFKsckPQ63xFj31N0oOjUSXK+qqgexIXUWdXcIJ/MgsPEvMMXZfLRdLgNndWAMe7uH3W7fN/4FUikm8r5JwKqFrGvknqwU2WTBFsHK523oZgnDCypkLeWg00UvvuujarQL5GEr1ghWEmag1oZcjrnkPqUWfsFWZNY9tXtliShurdA+aP19CYrtWTYK4MNnwJrw8cEROKjiFjrmbDqO1TNxlo3JMmAMU3HK4EAea/Hg5FJE6ofw7ncuZOKtcaZuNkiz6rLvUiGhd4SObqJHbOP1d39uHrk03cqV/VRRsqv4edgFkmxwfA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Us67Tcgt; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1033; helo=mail-pj1-x1033.google.com; envelope-from=chou.cosmo@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Us67Tcgt;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1033; helo=mail-pj1-x1033.google.com; envelope-from=chou.cosmo@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1033.google.com (mail-pj1-x1033.google.com [IPv6:2607:f8b0:4864:20::1033])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyQRZ261Lz2xjP
	for <linux-aspeed@lists.ozlabs.org>; Mon, 28 Dec 2026 16:50:33 +1100 (AEDT)
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3bc1dd0b316so1218878a91.1
        for <linux-aspeed@lists.ozlabs.org>; Sun, 27 Dec 2026 21:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798437030; x=1799041830; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2yqXjSB8d1gSOjBOuFg2Yz4Sb8YjkE0mQoLeKZhkMT0=;
        b=Us67TcgtFo1Rb8Gdb8DixYx8aoomml9Q7aJXbVFAoBpGMfgQYmZuO9FRdgSFs3qgwI
         HHnct0oJCFsIvUpJZG8jzqIEF94BbwVuYg6Ne+e2uZAthAAN+Q51GWUIGekLiIzQh58/
         4CF1Q28Z03shyECxCHPsJhwMR3ZD6hklxgkqLOehCpaD6Alygx400KVQoVPEoGHsTeN/
         AGfL7yfLaVpV4PVWzC8TKQs6fbqXHH6HHePiTE9DpSmsynlg2U/iWf0wK8Bt5FO19/tm
         1jPoYOom8S9LeCF9Cd1bsGqiM/nxH8e1YM3VCQEj39QA6VDKOE+nxu7VR+28Mluqz3Uu
         oNxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437030; x=1799041830;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2yqXjSB8d1gSOjBOuFg2Yz4Sb8YjkE0mQoLeKZhkMT0=;
        b=HdKmku4tKCJlaBrPgBLnfgrokiQ3rVpSwhUFdd+yUjBx4uXRbQvo+JdfWo69Msq3cT
         irapwoRGRF4ntS6+ZlCNh6Fu5rIoPT9Wh1Y2ssE6/bwd5tMxQnjqtn68tNPh51PfdTzO
         MmxOLRFnQjMDkb2W7Hqa+WIDPKZDlCW1GSGil1LoLHHPMCUYMOjdTVeD/aL8aqVXKmWO
         2cYIQP+wLfSc19sRqJGel0CsC0OnAUSfuvEO6nV7Zg4X600JZr44y9pHS+DT+8JJXW/D
         yVXUCna7jWDXmvLRhMLOQGjrUBqmdFYDPeh4fAkHp/Lej4jzS7M/pBJ86n60LF1cSQQn
         TRLQ==
X-Forwarded-Encrypted: i=1; AL+hErHrg1YVO5rFFfwh+0b3AvaYMjF/lxejhue5BxkfkAYsd94odSz4V+I+hiqL6T78Ogq28J4uaa7CVi0HknA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHFz5x/bmymr44H0Ru5/f9GRgW7/ENXrOZAjio120+URQKQCrc8
	rH+e/LO+PaY4te5GxXI1UQRjhCSbXqLE3WEioDprhND85Vkpu3Hk/Z+A
X-Gm-Gg: AZFdTZdf82QyFLWcS+D8ExKgMe8cw6Y8YhSvCUDnLWitndGujZ2TXGpi87gDaY8YziV
	XsMTvIMHOM6FeXhL7jz4WIJOb5wduf8LwcCbzHpQwovPBcxpRWCkOGokOVnCAGJKhJbaEuwYiih
	8Ok0MyguiDepT6avdF40DqCzvSlonMe5DkQdqfixX2GpK3PBFuKNe677CCKSuXeXjJ2G0y0DOvf
	9kyfy13dsuziwRXHnuuYQMAQBYq9S/BWPirdRxHsYlDzHwXGaJU+16rG8+LLmj/Y/5yfEkRbUHw
	Zxz7b0+QXsndS54axa4iHzkKkoovzAa0FBcMgQ3uLTZ1H59XLo/YJCKC8KiqUSx0wGQaPnNr4Ii
	K0ODIiNxSnJbbc6UMbTvn1iksNSIJJgxYb0IwbkqaqggrpwD09GBY/MTAGUA+NUYLh7PHWc6EoT
	I6p0hWt8ykfF7Q/pXzRUtwHgbdgpefY6LeEnO+QVbU/GbPjdtwobGS6L42RK5yyQ6gNSC9h9brW
	vITUEj5mazzn12w80wqfiRmi1JkPiADoWkBwqnrJH1k2QrQm/iiCATf3/JM2SnuLKUezgHRKY48
	dGRX5qZo8g3WsAZ/L/jfGXq8ppS/EQoD3vj94nFFqVrtnruSUp9adrw2cTuXri/xqmnRj8zPpd1
	CI8XESheuFLvjLcaBgtlu
X-Received: by 2002:a17:90b:58eb:b0:3b9:b404:bb91 with SMTP id 98e67ed59e1d1-3bbbb6bc280mr14045396a91.49.1798437030239;
        Sun, 27 Dec 2026 21:50:30 -0800 (PST)
Received: from cosmo-ubuntu-2404.. (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm12446141a91.3.2026.12.27.21.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:50:29 -0800 (PST)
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
Subject: [PATCH v2] ARM: dts: aspeed: bletchley: enable PWM and TACH support
Date: Mon, 28 Dec 2026 13:50:21 +0800
Message-ID: <20261228055021.24152-1-chou.cosmo@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT,WEIRD_QUOTING
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the PWM/TACH controller for the four dual-rotor fan modules and
add the corresponding pwm-fan nodes (PWM0-PWM3 at 25 kHz). Each fan
module is driven by one PWM output and reports its two rotors on a pair
of tach channels (TACH0-TACH7).

PWM8 to PWM13 are not fan outputs; they provide the step clock to each
of the six sleds' stepper motor drivers, so only their pins are muxed.
Drop the unused GPIO line names for these pins (GPIOF0-GPIOF5).

Signed-off-by: Cosmo Chou <chou.cosmo@gmail.com>
---
Changes in v2:
- Drop the unused GPIOF0-GPIOF5 line names, these pins are used as PWM
- Link to v1: https://lore.kernel.org/all/20261223125527.1800305-1-chou.cosmo@gmail.com/

 .../aspeed/aspeed-bmc-facebook-bletchley.dts  | 56 +++++++++++++++++--
 1 file changed, 52 insertions(+), 4 deletions(-)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts
index aaf7450f57ed..2b7369787741 100644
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
 
@@ -1471,10 +1491,7 @@ &gpio0 {
 	/*C0-C7*/	"","","","","","","","",
 	/*D0-D7*/	"","","","","","","","",
 	/*E0-E7*/	"","","","","","","","",
-	/*F0-F7*/	"BMC_SLED1_STCK","BMC_SLED2_STCK",
-			"BMC_SLED3_STCK","BMC_SLED4_STCK",
-			"BMC_SLED5_STCK","BMC_SLED6_STCK",
-			"","",
+	/*F0-F7*/	"","","","","","","","",
 	/*G0-G7*/	"BSM_FRU_WP","SWITCH_FRU_MUX","","FM_SOL_UART_CH_SEL",
 			"PWRGD_P1V05_VDDCORE","PWRGD_P1V5_VDD","","",
 	/*H0-H7*/	"presence-riser1","presence-riser2",
@@ -1582,3 +1599,34 @@ &wdt1 {
 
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


