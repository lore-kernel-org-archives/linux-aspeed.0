Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91362606A31A
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 21:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LS1zdz2y
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtWNT23wQz2yqN;
	Tue, 22 Dec 2026 08:19:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797887961;
	cv=none; b=FYYE647ryV2UZ5G1ZUHEyXh9bdDej+tbkt7/EI2IQhZY3pFrAaTiNeWmcRnbE5ckbnhI21CtbGcT8WS9D/hSv9K4auWQ3FXO+A8+cZc500lbsD3Gf6m+0s5XTYGOfhzgUWIv2PrWINHYEMA+CavHTCrxccGdkSoraRfb4YPL2z/qBzWJBrKF799zAcsot2nuWr8fQKktRwxryxkKlnpvoUk+DMNDFNRSKn1/CnA9WEBNeNUhw8pH+G2Gr5Mj/W/5ATSvyGmnNDiKyIjfwwMfjB9Q6p8JwTvwmMYeiCfqyw5cItOoU5LohF18pIsJhkR2N3Hqm5o4aK6Ms3S+Zsvm3g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797887961; c=relaxed/relaxed;
	bh=Lrg2V5KWU7W0q+qKfw96Hytgsu90ya9lZ0yDodc1vPo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=fGt79/AbulZkG/SwlvBTjJRJtilJTTAO9J2ddMcGGFLilKLCVCn925IdahB1a8CRtA0Eh2P9Vxskv2PeQCvQ9shwiCXyQ8RbSUDUWPjHtGl37ytx/Gn0fAVHSq/OGLR74fKlHpk4dQ7z5b0imH+l4oAaZJquXmvM2M3fBoy0kamRWNeTDrHyiY+WG7azGHILdwfGXCRR+OEUpIqBd2yNbqIpPK9kWnUt4Gc8q1S2vxPxC/386JiENNNsR8TLZ4J8R5kTuAR36uN40COv89h/aas8YUZEkBWxY+ZIeSdMY3e41k+2R0E9tDh7xMhsCDb5PgN/+7ujglZzUQMr+jXS+A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LS1zdz2y; dkim-atps=neutral; spf=pass (client-ip=192.198.163.13; helo=mgamail.intel.com; envelope-from=dawid.glazik@linux.intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LS1zdz2y;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.intel.com (client-ip=192.198.163.13; helo=mgamail.intel.com; envelope-from=dawid.glazik@linux.intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtWNS3JnLz2yks
	for <linux-aspeed@lists.ozlabs.org>; Tue, 22 Dec 2026 08:19:20 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797887960; x=1829423960;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Lrg2V5KWU7W0q+qKfw96Hytgsu90ya9lZ0yDodc1vPo=;
  b=LS1zdz2ys8aFarBFfe27zGJqDjLXsyli5/reXk6uKVMkFv5E6Tw+/viC
   XpiKuI+98JqSJlGKQDg3s/Hou6pM9ycghp4DTzjppPYXEyvQ8I+nMY+O+
   /6z+ea9MEh419R06eTF5GblViGAjowbBievwzx8i8d4bA+6b35qUX6DkK
   Fr2Il0gCppW/5VTLVlpCM/7MS0KUK1aKeMk/TW6vQKjCr0boXwepEN6ce
   wFaXpMFHr4CfP6IVYcaWowMmS8Q4I+bRzHqlo0wrdtP5ZyiNpXmw7jl/3
   uHlf/Qn2dxaB89dUbcfARioBlJpUa0x1vDWHxN0B3YMqN3GRhO8uqbV8G
   w==;
X-CSE-ConnectionGUID: gORy/EhKSnuz5bV5zVRAeA==
X-CSE-MsgGUID: lUWJi6OaTLmCSPJvJFtCcw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6982463"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6982463"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:18 -0800
X-CSE-ConnectionGUID: sJ/AS4BhQRCBl1U0jk7bVg==
X-CSE-MsgGUID: wZo+bJSdTeuohvtCHSA2Eg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20808686"
Received: from gklab-103a-129.igk.intel.com ([10.91.103.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:16 -0800
From: Dawid Glazik <dawid.glazik@linux.intel.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	maciej.lawniczak@intel.com,
	Dawid Glazik <dawid.glazik@linux.intel.com>
Subject: [PATCH 3/3] ARM: dts: aspeed: jncrp: Add host BIOS SPI flash
Date: Mon, 21 Dec 2026 23:09:28 +0100
Message-ID: <ecd44fd4b62a07bb0d34b5c580cb1820fd4f50b8.1797890769.git.dawid.glazik@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797890769.git.dawid.glazik@linux.intel.com>
References: <cover.1797890769.git.dawid.glazik@linux.intel.com>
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
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the host BIOS SPI flash connected to the SPI1 controller, so
the BMC can update the host firmware.

Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
---
 .../dts/aspeed/aspeed-bmc-intel-jncrp.dts     | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
index 8eae2b91feac..3cdb90ff999a 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
@@ -300,6 +300,25 @@ &sgpiom0 {
 	status = "okay";
 };
 
+&spi1 {
+	pinctrl-0 = <&pinctrl_spi1_default>, <&pinctrl_spi1cs1_default>,
+		    <&pinctrl_qspi1_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		label = "bios";
+		spi-max-frequency = <25000000>;
+		spi-rx-bus-width = <2>;
+		spi-tx-bus-width = <2>;
+
+		status = "okay";
+	};
+};
+
 &uart1 {
 	status = "okay";
 };
-- 
2.43.0


