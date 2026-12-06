Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E196606A339
	for <linux-aspeed@archiver.kernel.org>; Sun,  6 Dec 2026 18:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ugos1vWH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjDCf5VMdz2xGr;
	Mon, 07 Dec 2026 05:24:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796581470;
	cv=none; b=dUdFT4YxBIJU3zgKJDuZkpv2od/jji5wDkjnViqM82DCcJTUYvDt1k+NBxvqKaqCBGLD92ILOWwdWysCRJPzzN0jx49TEh0BWxKs6qWOPgU8HargShr8hri6qO8PMvxe93zo0VM1+SxDeP0gW9SS5SeT8iOGiGS+VBcS9XwqYC+1G1v+9NZgLNlTTaaCbRiEpIl2JOsw9mgaxMqMMJm9iREfc5WWa+PuMI7XrLj70HwqtnVJs15J9Duk3XWny1ju5bx7qBRgT4E67K+Ui6ZLszJhiivzV6idCmNC8ZURE/TD0X2GrPz5v2+EnaClwE+v0qfSpGQy01PthX+6WJDWzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796581470; c=relaxed/relaxed;
	bh=dStcbhY+rumd3OvNKAll20rKoWFwQ08aAwWyl88q55Y=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=P66hTU/nqRmPY5Yp/JkN4VaRJ8lSlNsrBQvzIOONsO2r/ZAukHQ9pPakfaunTQ0W1V31V8mRE/iKQ1RAum+Pr6Tc8lWyoUNYq5EYZv/X65baF1hwucIIMASEaGsdTToSxOV60uBA+C/v33PxD8GsUoCclGVgdzxGnZbCqlw9LGubjwlEhX040MwB6e4QBV8o8tNl7vq2yqUrU810ttcZihe0ZI3JB7clRsXwiBjB5RKFa2LTgm5AcLSaKHitEEiVxWPPnTkDDY5PpskMxzc/siY81S/nFlLfyaNtb8JiDMCMHtnQsv/qGZU++9iC8YoO46On+fPpfXuN/PXTOX2Jfg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ugos1vWH; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132e; helo=mail-dy1-x132e.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ugos1vWH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132e; helo=mail-dy1-x132e.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132e.google.com (mail-dy1-x132e.google.com [IPv6:2607:f8b0:4864:20::132e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjDCf0511z2xDD
	for <linux-aspeed@lists.ozlabs.org>; Mon, 07 Dec 2026 05:24:30 +1100 (AEDT)
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-387486ad5abso4326681eec.0
        for <linux-aspeed@lists.ozlabs.org>; Sun, 06 Dec 2026 10:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581468; x=1797186268; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dStcbhY+rumd3OvNKAll20rKoWFwQ08aAwWyl88q55Y=;
        b=Ugos1vWHUFMuog6HL4/klKDe14iU20B2A/ooXPeQJSQgaeVqsXGhkfwE56EpP9iEM7
         MhpjLDPt5DkC7tTSJDBg/i3ashOf3El3jM82TjaXqJew8JH0+7CRtfzVT242A2jnnpvC
         sfFHnCict92JDWS4Gjq9abFTT7r4muWYlbxQ13fIXW/0waaTPRmoAUUI/AkTxMpW9ou9
         UVsA6++ZZSmbTkCpFE2WkdcLTlQpt6HZ4N0P6sviQleg8ekg9tHxGg8G+uR6vY8jGx2f
         2aedHb/gZaNquXpLJZlKhJ1qWUrjcmY+rqVDHL10y6FnDRC3AUCkhEoOTBotyJeVfBwF
         FuUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581468; x=1797186268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dStcbhY+rumd3OvNKAll20rKoWFwQ08aAwWyl88q55Y=;
        b=RO8fq2FXe/7JLSblINmcjkZVAoAQMoqLXABJHY6lk9URknlsFmsL1N5/hZIyi1RvX/
         Zc2v2/jealk3GtGl4TA4Sagkdk2uAnNWuzvY20Ye6JLJ91dWQKU4IhuEw6n6li/+2bGE
         N3mi/QB2PmWu+R+BqYPq4H0VAlo3jMsPOUHKOAH4E8EY6Yg/brHfwCgt5uY6R6wHDoD7
         DmB29qCWomWTfQ4T+RQdJfBy/kmYEtcIFNvuuUiFklhgWnH+nXl5EpbEOfC8p4VGQ17w
         vizi69fnSTyx1sDsCsRzkqAIIYJAMzW6TCUtv9/U5XXljtM/fftUl8cHx0x3XxFm9xhw
         Llgg==
X-Forwarded-Encrypted: i=1; AL+hErFuL1GrmYPt9SHAn4FXObHyvAWrdkQvqqVFKJwwmRfI12tbQ45lN9WtZjF+mzeqkTGnK9wB5pkfz3aQtz8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEcQpPAP9Lm/nE/lmkrIrPZJezeZ/Lu/yPqHjnu7NtKzhHetxV5
	0II2TgmguA+7YTFx4abA1zc8Qy3QmD2om43QlQC8vLSOO9x1SROzPgJp
X-Gm-Gg: AZFdTZeOZpbGY8fxd4MJexCxYPmNNAnmTEOhJaVk67GtIIGuT2FS5dse8taxkarWkX2
	u9f54kUYr7IcteUTbOipwngFXsJqKO52x9F5Wl4ZfQC2Bed+Nk3SVyCL/CoE9NuQJoBvCiS0Dax
	R0YzxV4H5U9XRMuKD7fb7go3hFQkqccNMd6+LMfPZXR/1sSKXWh3p2VTqaUUjqXhQCpFolAAQ7v
	u6m/DU4qVg2Y7w4dXYXyr+DrT69sRBWLJZY+JH9Wao3NvP5VD536u0WdQQOYavMcVw3pm0epdU2
	AJQJ0FM3kD8fvZSaocouOFaGHzt+LRZEii8ui6LI7CtiaUfIQr9dUFzKT73DwaCA9aBCagZCctn
	L6GO//BpEIeCbnwbMBc68tpyeUNqgF4CKOnXcEk6oOo9COKXFSVSifNZysVi8PIPNaHWg1avw5/
	fqsOFbkEWTKELao8/BAcXkNlmLCxD4qK75L0vfXFkTtW+CydH8TuEywe3aFd79WN9xpsbwXlTgN
	1zRENzJtpHVvka3+jjeJQ8do3WgfDWxJ5lURfJCBOO2IalpxKSkPS1U4guzfZ5xgPxw/UKhR0Uy
	/1pZYtdbbURVWsAA/ImOnu5dHl5pxTTQxb8FmmmUxWC3PNA=
X-Received: by 2002:a05:7300:f281:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38751fe26f1mr7595499eec.1.1796581468031;
        Sun, 06 Dec 2026 10:24:28 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:27 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 2/6] ARM: dts: aspeed: Add ASRock Rack B650D4U BMC
Date: Sun,  6 Dec 2026 23:53:00 +0530
Message-ID: <20261206182304.105150-3-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT,WEIRD_QUOTING
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the device tree for the ASRock Rack B650D4U BMC, which is
based on the ASPEED AST2600 SoC.

Describe the BMC memory, SPI NOR flash layout, UART console,
GPIO line names, video framebuffer memory, I2C EEPROM, and MAC0
connected to an RTL8211F Ethernet PHY.

Use the EEPROM on I2C7 as the NVMEM provider for the MAC0 address.

Configure MAC0 to use the RTL8211F in RGMII-ID mode.

Reviewed-by: Andrew Lunn <andrew@lunn.ch> # MAC0 and MDIO nodes only
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 arch/arm/boot/dts/aspeed/Makefile             |   1 +
 .../dts/aspeed/aspeed-bmc-asrock-b650d4u.dts  | 135 ++++++++++++++++++
 2 files changed, 136 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts

diff --git a/arch/arm/boot/dts/aspeed/Makefile b/arch/arm/boot/dts/aspeed/Makefile
index 6b68671f9379..b109491d5c8f 100644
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
index 000000000000..a4e384588a54
--- /dev/null
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts
@@ -0,0 +1,135 @@
+// SPDX-License-Identifier: GPL-2.0
+/dts-v1/;
+
+#include "aspeed-g6.dtsi"
+
+/ {
+	compatible = "asrock,b650d4u-bmc", "aspeed,ast2600";
+	model = "ASRock Rack B650D4U BMC";
+
+	aliases {
+		serial0 = &uart5;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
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
+		/* A0-A7 */	"","","","","","","","",
+		/* B0-B7 */	"","","","","","","","",
+		/* C0-C7 */	"","","","","","","","",
+		/* D0-D7 */	"","","","","","","","",
+		/* E0-E7 */	"","","","","","","","",
+		/* F0-F7 */	"","","","","","","","",
+		/* G0-G7 */	"","","","","","","","",
+		/* H0-H7 */	"","","","","","","","",
+		/* I0-I7 */	"","","","","","","","",
+		/* J0-J7 */	"","","","","","","","",
+		/* K0-K7 */	"","","","","","","","",
+		/* L0-L7 */	"","","","","","","","",
+		/* M0-M7 */	"","","","","","","","",
+		/* N0-N7 */	"","","","","","","","",
+		/* O0-O7 */	"","","","","","","","",
+		/* P0-P7 */	"button-reset-n","control-reset-n",
+		"button-power-n","control-power-n",
+		"button-nmi-n","control-nmi-n",
+		"","",
+		/* Q0-Q7 */	"","","","","","","","",
+		/* R0-R7 */	"","","","","","","","",
+		/* S0-S7 */	"","","","","","","","",
+		/* T0-T7 */	"","","","","","","","",
+		/* U0-U7 */	"","","","","","","","",
+		/* V0-V7 */	"","","","","","","","",
+		/* W0-W7 */	"","","","","","","","",
+		/* X0-X7 */	"","","","","","","","",
+		/* Y0-Y7 */	"","","","","","","","",
+		/* Z0-Z7 */	"","","","","","","","";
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


