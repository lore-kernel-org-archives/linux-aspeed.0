Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E02606A32C
	for <linux-aspeed@archiver.kernel.org>; Sun, 13 Dec 2026 12:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YgPwlkg6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnNNJ66XMz30TQ;
	Sun, 13 Dec 2026 23:46:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1335"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797165984;
	cv=none; b=Kr6pQ8V1op9ztenCsKmlrR6MNhVLFvCGjmtC5Xa/2Ygzq9afuZfOu0HejctPx2JzyndrXTF5RAXd507YOnQYlS0kypY9EW/wdF64BEj8WfpfsDKkNizWBoJm2aUkFs4JBWXIXH9451WEbA+ItYCwV+6CgJX2lbj44mVhWCVnDtZZVb9GyLLKRIwFAOTuEAIeayXHV4E/5ihRaCLXe0C3DZ4E+LfW99dONTMkSMWe+WFmiRi5gnKPeqd/ezgS6vGOH+z1KtJqhZz2A59gRIc2VUeCnjafIOvdrghbpx/AOOn/SlwsDWlEW5gwmBvapHOWMzrlSrvh4Q0TJu/hY9E3wA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797165984; c=relaxed/relaxed;
	bh=S50VkXH8Y5yuUI2dN9KeW/P0cisZM49w+K8/yeUohLk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=X89f7X4s4GMcCRHVTn1EzZ/oE41vpUkhXYpUDoH/S2gEj0sq3Kawf6ZE5BXQqrsfK6jrJrkJ/QnCtKguZ8tRA8WFZDroMm7d+RCJdNzYT6tVKWYhTtnLSMGxT/yZzmC5ubK9cYAcAatXAK/KjFfVoJO5MbMRT0PkEpXS3p6M4kPd3xxvXz7ZZLdgMPYg4NAZ50y1raFiwyp/AS7lfMEfX2Y1f+LQTBMILAYCEwi+LapADtnJqIxCJCfIhwoowUo9A8EtlAnTQDNZJuXKp2V+chzH7RIPZZ9Ymm+I59RbWArSd9Tot0D5BrId5fOX4+B3rwQsHLJCWtx4YKyOGIgzag==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YgPwlkg6; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1335; helo=mail-dy1-x1335.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YgPwlkg6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1335; helo=mail-dy1-x1335.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1335.google.com (mail-dy1-x1335.google.com [IPv6:2607:f8b0:4864:20::1335])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnNNJ1xMwz2xfX
	for <linux-aspeed@lists.ozlabs.org>; Sun, 13 Dec 2026 23:46:24 +1100 (AEDT)
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-33fb4680717so6183039eec.1
        for <linux-aspeed@lists.ozlabs.org>; Sun, 13 Dec 2026 04:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165982; x=1797770782; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S50VkXH8Y5yuUI2dN9KeW/P0cisZM49w+K8/yeUohLk=;
        b=YgPwlkg6+ZPY1Pgb0uNEXn+tQaeshMUIcB8Rkq8pVW7LxdnXnulvv3skSFVubRyc+A
         RYjl3cY6l3+w7wd+WgtUPMziQRmvj3HOmM0bVr69Mcs8si5ziMg2Oj6/mptNbbvgzQRG
         JPZww/I3aQGKrJTJyTTOsxVttaoKoQFFbTMfvcnl5TwERSzdDnfxkTLzVwjcpKTEFiTZ
         u8Ru2Vu7Ngho/c3mL2S63IJZwbKpVOueSxbjRtNTUycaLV+0gtJmtab10ylM3fhue3XO
         +itZ8sgnV65MNTkiX2OV8ivSiSkbN1kbL3mCVDAARxykprYc44IRS+GKR+gBW6SBkNTg
         1a2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165982; x=1797770782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S50VkXH8Y5yuUI2dN9KeW/P0cisZM49w+K8/yeUohLk=;
        b=XkpUtiq8DJMGiEVyhTWtq+RQrx5bVnVPffQzxmQdLt0QXTOBzrgusjC+Scj9eR84ns
         G2tY7ZZtuHWkdRDKSiXg5NFBGmIQSvFXxBY60J4wEpo73Lro9bSWu2AyQUkFjSfsnW4l
         wufXCJiCaazvt/ISfC8eB/rtyhmtdEinNfwbBaghqZTdcI6+hcEf924SbjEWKB7wIE2e
         VYHlMRo5idgipQIciZVtuvG8xgFAJsyp27qPMD/beW4AY3utSAGRErYW0nKaDZm62NBU
         NxvjNGtyZIQeP1gBzUqf2RZCr1YuVJBvPMCfueazpEQFi8VdOV2izQQo8Z9Xzz8nZHmz
         Ui5Q==
X-Forwarded-Encrypted: i=1; AL+hErGMiRuGhgXHe30v6+eMpIkLwZVPXvnOJ9Kzj/1ji2x/djg0Xv3hIxu54+xFblY0zjVFBFOCinxtaPCr8es=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEVR84EZvdyA/Q+BSPBqbffxTI6P1TnUdFzOqTWxFeq3e1+NF9Z
	ubIVmc8DlNyOrs5VH6o+Nf3Nus+NG4iJ2Qqu6+qrxv/VWTqFd5GmMMuM
X-Gm-Gg: AZFdTZe0t5e39iEmOMFIHSdUI8QiTcwHIGC3GbNurtiVphKrKZCTzPrmJMmCVYyJNcm
	9o1m3J7RgKX5UD6tYW5a+5Utr6Zs5Ph5xYtYfSc9BPYhmE4RUcRJdKNsDwl4avWA+lunHv4QDuT
	s85wXrMB0EBPU3F3v/WAyy2qZAMdWKmH5VWM/7T8k67CQGL5jdTlk7TgHYIa4LIOPNq4vVS835R
	NXj5YhyUQqAfT9opU6XX8h2xbgzN1ETGh+4jRr3XG45eCtL6gElgAGnAmHMq0k/JQuRrZZHanoW
	Ttx6fKvteS3d0xzSLmERdyDV/vGu9UBPBJM4YEgalCf2qWGyavvVjA7P7mBGnRTeZWX2Yc9IrCn
	rzSo4zfvoGPr/FWKqEQZyXnXQGZJQpT8BC2vTpMKT4z/QqIx9ewFkENdVBnt3ozDmVzSbYxWQk1
	Nwl7hwSXZn9GVDOzIO5sGY0uVyehoF1MW4Na0+Qog1AsjkvzqR3D5JF8qzUxhptrg41sA6vOjWD
	8LUltkAPkEgzK34VivsSe5bR6ESMb8N94As0h8rh9lRwDgzg/rTB5SJue+WEYRG43/r7kWSOW0X
	QbqBOcEc2XLvRCem2hzm5z5As3SDF48R8gOj/JfaNr9LiCJrYEicIRtmRlV44Q2UN+Hn
X-Received: by 2002:a05:7300:d50e:b0:387:4867:8052 with SMTP id 5a478bee46e88-389fc4b0e26mr4249214eec.0.1797165982200;
        Sun, 13 Dec 2026 04:46:22 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm19881855eec.26.2026.12.13.04.46.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:46:21 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/ASPEED MACHINE SUPPORT),
	linux-aspeed@lists.ozlabs.org (moderated list:ARM/ASPEED MACHINE SUPPORT),
	linux-kernel@vger.kernel.org (open list),
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>
Subject: [PATCH v11 2/2] ARM: dts: aspeed: Add ASRock Rack B650D4U BMC
Date: Sun, 13 Dec 2026 18:15:41 +0530
Message-ID: <20261213124542.127482-3-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213124542.127482-1-prasanth.padarthi10@gmail.com>
References: <20261213124542.127482-1-prasanth.padarthi10@gmail.com>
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

Add device-tree support for the BMC on the ASRock Rack B650D4U server
motherboard. The board supports AMD EPYC 4004/4005 and Ryzen 7000/8000/
9000 processors and uses an AST2600 for out-of-band management.

Upstream support lets Linux and OpenBMC use the existing AST2600 drivers
with a shared hardware description. The board's ADC channels are exposed
through IIO-to-hwmon for voltage monitoring.

Link: https://www.asrockrack.com/general/productdetail.asp?Model=B650D4U

Reviewed-by: Andrew Lunn <andrew@lunn.ch> # MAC0 and MDIO nodes only
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 arch/arm/boot/dts/aspeed/Makefile             |   1 +
 .../dts/aspeed/aspeed-bmc-asrock-b650d4u.dts  | 169 ++++++++++++++++++
 2 files changed, 170 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts

diff --git a/arch/arm/boot/dts/aspeed/Makefile b/arch/arm/boot/dts/aspeed/Makefile
index 6874b621d..fcb94e62c 100644
--- a/arch/arm/boot/dts/aspeed/Makefile
+++ b/arch/arm/boot/dts/aspeed/Makefile
@@ -10,6 +10,7 @@ dtb-$(CONFIG_ARCH_ASPEED) += \
 	aspeed-bmc-ampere-mtmitchell.dtb \
 	aspeed-bmc-arm-stardragon4800-rep2.dtb \
 	aspeed-bmc-asrock-altrad8.dtb \
+	aspeed-bmc-asrock-b650d4u.dtb \
 	aspeed-bmc-asrock-e3c246d4i.dtb \
 	aspeed-bmc-asrock-e3c256d4i.dtb \
 	aspeed-bmc-asrock-paul-ipmi-card.dtb \
diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts
new file mode 100644
index 000000000..522c4d53e
--- /dev/null
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts
@@ -0,0 +1,169 @@
+// SPDX-License-Identifier: GPL-2.0
+/dts-v1/;
+
+#include "aspeed-g6.dtsi"
+
+/ {
+	compatible = "asrock,b650d4u-bmc", "aspeed,ast2600";
+	model = "ASRock Rack B650D4U BMC";
+
+	chosen {
+		stdout-path = "serial4:115200n8";
+	};
+
+	iio-hwmon {
+		compatible = "iio-hwmon";
+		io-channels = <&adc0 0>, <&adc0 1>, <&adc0 2>, <&adc0 3>,
+			      <&adc0 4>, <&adc0 5>, <&adc0 6>, <&adc0 7>,
+			      <&adc1 0>, <&adc1 1>, <&adc1 2>, <&adc1 3>,
+			      <&adc1 4>, <&adc1 5>, <&adc1 6>, <&adc1 7>;
+	};
+
+	memory@80000000 {
+		device_type = "memory";
+		reg = <0x80000000 0x20000000>;
+	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		gfx_memory: framebuffer {
+			compatible = "shared-dma-pool";
+			alignment = <0x01000000>;
+			reusable;
+			size = <0x01000000>;
+		};
+	};
+};
+
+&adc0 {
+	pinctrl-0 = <&pinctrl_adc0_default>,
+		    <&pinctrl_adc1_default>,
+		    <&pinctrl_adc2_default>,
+		    <&pinctrl_adc3_default>,
+		    <&pinctrl_adc4_default>,
+		    <&pinctrl_adc5_default>,
+		    <&pinctrl_adc6_default>,
+		    <&pinctrl_adc7_default>;
+	pinctrl-names = "default";
+	aspeed,int-vref-microvolt = <2500000>;
+
+	status = "okay";
+};
+
+&adc1 {
+	pinctrl-0 = <&pinctrl_adc8_default>,
+		    <&pinctrl_adc9_default>,
+		    <&pinctrl_adc10_default>,
+		    <&pinctrl_adc11_default>,
+		    <&pinctrl_adc12_default>,
+		    <&pinctrl_adc13_default>,
+		    <&pinctrl_adc14_default>,
+		    <&pinctrl_adc15_default>;
+	pinctrl-names = "default";
+	aspeed,int-vref-microvolt = <2500000>;
+
+	status = "okay";
+};
+
+&fmc {
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		label = "bmc";
+		spi-max-frequency = <50000000>;
+		spi-rx-bus-width = <4>;
+		m25p,fast-read;
+
+		status = "okay";
+
+#include "openbmc-flash-layout-64.dtsi"
+	};
+};
+
+&gfx {
+	memory-region = <&gfx_memory>;
+
+	status = "okay";
+};
+
+&gpio0 {
+	gpio-line-names =
+		/* A0-A7 */     "", "", "", "", "", "", "", "",
+		/* B0-B7 */     "", "", "", "", "", "", "", "",
+		/* C0-C7 */     "", "", "", "", "", "", "", "",
+		/* D0-D7 */     "", "", "", "", "", "", "", "",
+		/* E0-E7 */     "", "", "", "", "", "", "", "",
+		/* F0-F7 */     "", "", "", "", "", "", "", "",
+		/* G0-G7 */     "", "", "", "", "", "", "", "",
+		/* H0-H7 */     "", "", "", "", "", "", "", "",
+		/* I0-I7 */     "", "", "", "", "", "", "", "",
+		/* J0-J7 */     "", "", "", "", "", "", "", "",
+		/* K0-K7 */     "", "", "", "", "", "", "", "",
+		/* L0-L7 */     "", "", "", "", "", "", "", "",
+		/* M0-M7 */     "", "", "", "", "", "", "", "",
+		/* N0-N7 */     "", "", "", "", "", "", "", "",
+		/* O0-O7 */     "", "", "", "", "", "", "", "",
+		/* P0-P7 */     "button-reset-n", "control-reset-n",
+				"button-power-n", "control-power-n",
+				"button-nmi-n", "control-nmi-n",
+				"", "",
+		/* Q0-Q7 */     "", "", "", "", "", "", "", "",
+		/* R0-R7 */     "", "", "", "", "", "", "", "",
+		/* S0-S7 */     "", "", "", "", "", "", "", "",
+		/* T0-T7 */     "", "", "", "", "", "", "", "",
+		/* U0-U7 */     "", "", "", "", "", "", "", "",
+		/* V0-V7 */     "", "", "", "", "", "", "", "",
+		/* W0-W7 */     "", "", "", "", "", "", "", "",
+		/* X0-X7 */     "", "", "", "", "", "", "", "",
+		/* Y0-Y7 */     "", "", "", "", "", "", "", "",
+		/* Z0-Z7 */     "", "", "", "", "", "", "", "";
+};
+
+&i2c7 {
+	status = "okay";
+
+	eeprom@57 {
+		compatible = "atmel,24c128";
+		reg = <0x57>;
+		pagesize = <16>;
+
+		nvmem-layout {
+			compatible = "fixed-layout";
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			eth0_macaddress: macaddress@3f80 {
+				reg = <0x3f80 6>;
+			};
+		};
+	};
+};
+
+&mac0 {
+	nvmem-cells = <&eth0_macaddress>;
+	nvmem-cell-names = "mac-address";
+	phy-handle = <&ethphy0>;
+	phy-mode = "rgmii-id";
+	pinctrl-0 = <&pinctrl_rgmii1_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&mdio0 {
+	status = "okay";
+
+	ethphy0: ethernet-phy@0 {
+		compatible = "ethernet-phy-ieee802.3-c22";
+		reg = <0>;
+	};
+};
+
+&uart5 {
+	status = "okay";
+};
-- 
2.47.3


