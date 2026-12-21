Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B78F606A339
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 21:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FWyFOp3+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtWNN6nRtz2yk0;
	Tue, 22 Dec 2026 08:19:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797887956;
	cv=none; b=KRFu4RApTR4S0AIpawDefMkqXiuH5wB/QbjKetpEl7vFhbrJ9Sq4VmRKly1VztsFth7kHKiTlQeJtpfGeGlhEBGwvJOCeOuKNhM2ljkpQKDDKzwSMDoHVT+Ix1rUFdzSrLio+KW1ailT1mrrbGw6TgwXKIyzUztr6+CP1Szip8Ujw+7U0mwv5I9QCyy5uM4D3BqlVosxahUASfaWS6uRyzH3J/ypH+i8lLF5Rkq4uqV1q3wt/zneSm7LZybVZ/+7lsVGS07l1DQiywtzJJOJEWnVJf2iz97Dnwncove8TKU0jSD8aW0lyHU/3SUwPfimaJGMtKeTxvRg22g5R3BNMw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797887956; c=relaxed/relaxed;
	bh=HTyN+JYXjkWNW0MzOdJGx2y1vZkFgPQz7B7WMKxzTks=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=cE4qNOycQdqrYhOEUKuH32rwgyTy3sxPhHQzSCZ2kq74BKz9RqZAuiotZizQSsFA8fxM1TJNlimRZ1rutw87RkUfZXH/MKgHvuqD+ghVAqO/tQI3+S/Ahb2DhX1YQaGn/+NKRawKU7411sNxJ75UZ/Dai+LAWtNXzsjtljSovJ2pXrh/yDtHg6YYUcpJfEHGW9n6sxPZSOp1/T9MwvkFB5bMG5K2bzPaD0q96u25rDMcrvKqa7yaxi71ttwJU2Oj1vPWY2VXERw7EKng8wm4SJCCGszXlZ6PVJPRbfDGYGBvlR9HeGgUjvUzdT+tlZXARx++z7jPCky+OTX0yuP2Dg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FWyFOp3+; dkim-atps=neutral; spf=pass (client-ip=192.198.163.13; helo=mgamail.intel.com; envelope-from=dawid.glazik@linux.intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FWyFOp3+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.intel.com (client-ip=192.198.163.13; helo=mgamail.intel.com; envelope-from=dawid.glazik@linux.intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtWNL3rcBz2yjn
	for <linux-aspeed@lists.ozlabs.org>; Tue, 22 Dec 2026 08:19:12 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797887955; x=1829423955;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=HTyN+JYXjkWNW0MzOdJGx2y1vZkFgPQz7B7WMKxzTks=;
  b=FWyFOp3+isWIcDxsKI590sQA3EUdy565hgGYLfnOlgiki0x69q3w/Tzo
   DJKSpdP+8LMne6uv7Gq5Yen+vjjjqIukiBdWMnhQ8klB1oI98DUFVUqho
   tZ2K5/+NcXjouXqjV17QvHCjCs4W1BY1FgbOMpS9Qr6iD2zxJanrMTDyM
   onhEZf75JbCUzziruZx/9rYmC3uIhhKWRRynkXjGZjku+FmncyJEAcxVK
   8omoHgycoZeAQv2XmzqNrXatyrLbARKcRksng7iazfiHQXgWEdZHpKQI/
   svyvKX75NIMulEUFasUukYLOBIBgsv2fv4mjlaHgZQ+bl8CTAJBA35xxv
   Q==;
X-CSE-ConnectionGUID: /e3bg7wcQdqt4c3FA/07JQ==
X-CSE-MsgGUID: 2BWebzjSQzevdoGCTnWgFA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6982439"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6982439"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:08 -0800
X-CSE-ConnectionGUID: vUV3KmeMTvaKxhKpN5MCuw==
X-CSE-MsgGUID: OIz/fx7MS2CNN4DBNKPtDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20808602"
Received: from gklab-103a-129.igk.intel.com ([10.91.103.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:06 -0800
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
Subject: [PATCH 0/3] ARM: dts: aspeed: jncrp: Add LEDs, KVM and BIOS flash
Date: Mon, 21 Dec 2026 23:09:25 +0100
Message-ID: <cover.1797890769.git.dawid.glazik@linux.intel.com>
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
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series extends the Intel JNCRP BMC device tree with the front
panel LEDs, the video engine and USB virtual hub used for KVM over IP,
and the host BIOS SPI flash on SPI1.

Dawid Glazik (3):
  ARM: dts: aspeed: jncrp: Add front panel LEDs
  ARM: dts: aspeed: jncrp: Enable video engine and USB virtual hub
  ARM: dts: aspeed: jncrp: Add host BIOS SPI flash

 .../dts/aspeed/aspeed-bmc-intel-jncrp.dts     | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)


base-commit: 5b5aef54019395591f2dd98b2fd60c947b8840b1
-- 
2.43.0


