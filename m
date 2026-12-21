Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E95606A681
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 21:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T51nJCID
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtWNQ2YYSz2yjn;
	Tue, 22 Dec 2026 08:19:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797887958;
	cv=none; b=AkgzXpdfx6u67RO4eXqDS8thCDkcnF+bYDHwUAf0c5DNov3iZdzopXBiwVY9BK2Yl4GUzyBlBUwlf+6vQkOavhk1BFwRWdGA4YVQhfnulptzVfT1ndnSNiVYDtPJ+qHxzsnd3sG+EArIw69Fvx28mBUYkECJNTdaXMh0U2evwzHAWlx1aOGjncHbaOedokM9x1ZFT8SGSb5ZxilgTiJiybOdWA3rYVt5WnSMLKlpK80eLUvfX7v71jj/izXnhnWZlgZTmhcrIbVypbmTACpTkQifWitBsxI6wVQByWRYJx0y+VGlG/sMHeCEFhuFGDgYPtT6+UxQ7+yhANBSDsDqHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797887958; c=relaxed/relaxed;
	bh=eaO9WJtQwWa+rwWicG5zuECQSAsRAM/zN6SIDv5saRU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=NQ7QacI/KXBV5ZCi1jx+rWySziqI50q4HcrfrsqFmPMhkfJWKCP6fWIeTKrfJv/EQfAoDQiWl0gHjeySVosAKmldIjyfv58R63ZvIVqsxeGzTEy4B2WklIVd5tJfoPoQphLUdj6Rf8PP6uvB18wlIpg9tPnVSpU3+RtZLOM0Z14HHsWheRoB4eEN265IShYxgFMtYvb9cIctVj+xWGGbMU/etXlUeqahNmR4mdshsivd9nsi0nmpGf56hbuJccLIRvIcGEe/yPdxlWF5wOAmiRwtp46AcsDwMM+2rqDExVcmm3FduvhplbvK617dNkGTExifjrvHHnQ1JEzGQ2QDjw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T51nJCID; dkim-atps=neutral; spf=pass (client-ip=192.198.163.13; helo=mgamail.intel.com; envelope-from=dawid.glazik@linux.intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T51nJCID;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.intel.com (client-ip=192.198.163.13; helo=mgamail.intel.com; envelope-from=dawid.glazik@linux.intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtWNP3vzTz2yks
	for <linux-aspeed@lists.ozlabs.org>; Tue, 22 Dec 2026 08:19:17 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797887958; x=1829423958;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=eaO9WJtQwWa+rwWicG5zuECQSAsRAM/zN6SIDv5saRU=;
  b=T51nJCIDLpXjyAphA/GFcVKyqf8JvReVizm1dwevfAljt8N+Ei7F/esp
   F+WodXgNUmppdljEbghjnSCf+0Bkx0WeUQXti5JnKFt0PFGmt/O/a0Sdu
   YfjOcZo6UaNycDt9dyujMVduK6iNzJLh6BNuNHNo4ibhIAoYbHZ2cvWC7
   MT5gq6lQt0cdWy33G+KuLRrKXDGqhXGvig5bTt2qWKOb8BzvqkA6ONNfp
   ad/1c6FzIdeh2A2zTJkLFYa93GlJY3UnYq/ZQekSga9XouANJmaicRvU0
   jMXz8e5vbW4UHYYvRCmD1M+jC7kfZFn+KberfkhNBsOAXBfd9flVCu9do
   Q==;
X-CSE-ConnectionGUID: klr0aiIjRIK5Lp/y0uSeyA==
X-CSE-MsgGUID: RW0tIojHQzq4/BlXRqLvOw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6982448"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6982448"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:12 -0800
X-CSE-ConnectionGUID: GxEua86LQRuq0+Jyr6Vn/w==
X-CSE-MsgGUID: hPNaWCuXRaypl83O9NvB4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20808634"
Received: from gklab-103a-129.igk.intel.com ([10.91.103.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:10 -0800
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
Subject: [PATCH 1/3] ARM: dts: aspeed: jncrp: Add front panel LEDs
Date: Mon, 21 Dec 2026 23:09:26 +0100
Message-ID: <609bd8e1fb9a6d07fa8e20363652ecdd61600598.1797890769.git.dawid.glazik@linux.intel.com>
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

Describe the identify and the green and amber status LEDs on the front
panel, driven by active-low BMC GPIOs.

Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
---
 .../dts/aspeed/aspeed-bmc-intel-jncrp.dts     | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
index 1a8b7f4660ac..1e85a22c2a33 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
@@ -18,6 +18,25 @@ chosen {
 		stdout-path = &uart5;
 	};
 
+	leds {
+		compatible = "gpio-leds";
+
+		led-identify {
+			default-state = "off";
+			gpios = <&gpio0 ASPEED_GPIO(B, 7) GPIO_ACTIVE_LOW>;
+		};
+
+		led-status-amber {
+			default-state = "off";
+			gpios = <&gpio0 ASPEED_GPIO(F, 7) GPIO_ACTIVE_LOW>;
+		};
+
+		led-status-green {
+			default-state = "keep";
+			gpios = <&gpio0 ASPEED_GPIO(F, 6) GPIO_ACTIVE_LOW>;
+		};
+	};
+
 	memory@80000000 {
 		device_type = "memory";
 		reg = <0x80000000 0x40000000>;
-- 
2.43.0


