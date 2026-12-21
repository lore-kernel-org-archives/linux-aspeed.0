Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808D1606A33D
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 21:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P291CQDO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtWNQ14cbz2yl0;
	Tue, 22 Dec 2026 08:19:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797887958;
	cv=none; b=k5dNaMGrlkvFGpPwMSswZLcqFy/peONN9srS5yyBN5GSybnF8l9eF8puijudY3dw+UqnwrJ88xVo6kvTtWqfBk/NY0HmUFZLgth4J4nIZPukCZxI0QUhPyqO5kcALcEvpapQDLbHGGl9gSa/DWbLTGZhYRoaZUcpZvJy2lPqvKPgazE4uLzuFSigsS4Rw//bTSJbpFAHLoQ2HfnNYpd9sGos9vX2GaHGOyYMM7v6iTmK9lwN8USLPnTtNbQ7E6cu8ceaguXR3fxDtxo7/nYypfP/ZRggX/1L1RYRi+KHcib/otsE3QqnhXKeufaCyIeaDLnI3Pj23CPDGTniHrraiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797887958; c=relaxed/relaxed;
	bh=TZNNPaIN+1Y7mrDOps2jvDqiq+61l7/CORzB7PJ5HFU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=UOYiXVbLjDrhe55meMG1yit0Dj+EZlXRtZcW3IJ3wKLQRRtg1yjy37x4+D6HH/vfYkNx2Z/KJ7h3xxTIhhFa9tUMeDpRKXVwUWuV6Dd8UrnBW42PvS8WQehyns8F2DI6vkBqQnd91Mdh3ro7qg+cJWZo/bhPmm9oQZnC14CLqSNvQAzoCXix0OEqk5aWEJU/chLIO53JTZVUJO4zBmzh1dLGveDUS0bDnqAei3F95fHxU21r3ieAy4B9C3PiO0sI4dd1gARy2PjxIOk6963KC/FEKis/W+1Ps8zS7jjjllRK/yC1FvzezMs+bGT+DU/m9+sW0v00mFMJM6/UZrmQmw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P291CQDO; dkim-atps=neutral; spf=pass (client-ip=192.198.163.13; helo=mgamail.intel.com; envelope-from=dawid.glazik@linux.intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P291CQDO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.intel.com (client-ip=192.198.163.13; helo=mgamail.intel.com; envelope-from=dawid.glazik@linux.intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtWNP2Yp0z2yjn
	for <linux-aspeed@lists.ozlabs.org>; Tue, 22 Dec 2026 08:19:17 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797887957; x=1829423957;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=TZNNPaIN+1Y7mrDOps2jvDqiq+61l7/CORzB7PJ5HFU=;
  b=P291CQDOQX7kE1Or7GAIAWtRa61K1LnKMZ2iZneW3xQKLwMHAye36drB
   YMJw4BqtqEi/LMvqEs8f5Q3VG3vFjxXn14xxO1ix+4Pnfvi0r4utwXDJI
   W075SlVVWvQwYkYmojnpIs2OP+B/F+ywFlZt3y/xL5WMquAW0ZTGkYSUf
   mlhV9vmtL5sYmtYDFbHEJPklhwhtzG6HGbNKW0qWlVAPaDUK9mD+MjaKa
   STv0PyYv+0JamOD5Dk94f/3rVc8p/uEVmk95jW0bVfY+XsxRwQUFzczp6
   +wNsdwsfGWq1+CIq/6T5mKmjpLbJdOZIKX0SJOaIsD/AW0vUcZoBoGACl
   A==;
X-CSE-ConnectionGUID: Z4argvneTDy6rd0jIorErA==
X-CSE-MsgGUID: 4xKhVI3aRcuA8CZ7c76xcw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6982456"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6982456"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:15 -0800
X-CSE-ConnectionGUID: ofgMDlvKQNWbnpPsjZGjUQ==
X-CSE-MsgGUID: KBaDzfOQRqGfmBjIDTkpVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20808659"
Received: from gklab-103a-129.igk.intel.com ([10.91.103.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:13 -0800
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
Subject: [PATCH 2/3] ARM: dts: aspeed: jncrp: Enable video engine and USB virtual hub
Date: Mon, 21 Dec 2026 23:09:27 +0100
Message-ID: <81e0bb10a1db226ab0b0f08d24c249b8ed14835c.1797890769.git.dawid.glazik@linux.intel.com>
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

Reserve 32 MiB of CMA memory for the video engine and enable the video
engine and the USB virtual hub, used for KVM over IP.

Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
---
 .../dts/aspeed/aspeed-bmc-intel-jncrp.dts     | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
index 1e85a22c2a33..8eae2b91feac 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
@@ -41,6 +41,19 @@ memory@80000000 {
 		device_type = "memory";
 		reg = <0x80000000 0x40000000>;
 	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		video_engine_memory: jpegbuffer {
+			compatible = "shared-dma-pool";
+			alignment = <0x01000000>;
+			reusable;
+			size = <0x02000000>; /* 32M */
+		};
+	};
 };
 
 &fmc {
@@ -312,3 +325,13 @@ &uart5 {
 &uart_routing {
 	status = "okay";
 };
+
+&vhub {
+	status = "okay";
+};
+
+&video {
+	memory-region = <&video_engine_memory>;
+
+	status = "okay";
+};
-- 
2.43.0


