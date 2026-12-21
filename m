Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB660606A31A
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 05:09:39 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt5sZ0VZKz2ybQ;
	Mon, 21 Dec 2026 16:09:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797829778;
	cv=none; b=iUaiPzE56p85kKQcudU9yhb4V/n55AlQfiPiav3TiWm/x8Ssk/xIv5dPYKzCpvDhv+QMFhMRwiE2DAwte56FUYVZ0jnhS0A8SCPzS+vYEKALNpWxZPx5EC5yKXavHkOYHVoqQr/VYf/mM4l939HHyhVKSThCOb58Y7K4utwMFOJMIMLAueaA7DT2TPnCPoTuQFgkDoZ5CLR5nZNIjbiSNJUZHc8TSMvMXMSDyOXxVrH7JuONSE0BpNfRimgtLs9UMtuu5mEwvEcRaUFUBFP/UZ2oeXDtJyWn/S7TKoIL9mdLO1YGlmI7lP4G1hUOEwSDaZTIqIhEieVrZe/nbFKDkA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797829778; c=relaxed/relaxed;
	bh=GOdjAjsOpzE4dPVwQil3Ieng3bcjpIFSLAkHxCJbVAc=;
	h=From:Subject:Date:Message-ID:MIME-Version:Content-Type:To:CC; b=b2NMrF/pFOnx48AFR0MI34Rf+Crq7CeTr2MZN0f9W8QbRAtyk6loPYiwWXyNkruweVqGVtiW/DIVj+Rgn6aWBl6HQoeMmyCrDF65rmTs5ehjwNOIfFla6MSLkQhtWoF3opSPrM1uYtMSBAhbyNBnSD0TFGv6cBQ6iNb+nxOtdRdif7QN5lMRaowC3mH8vUuZEoGDH9vZWYAY2tBcT19oA8zIOoYQ043KpLaAJHIO2jcdmUBAn3TR2sQhKMd1T6+Q9cciVD7aiWoPPMQyv+f89SQY+pT9TC+Hn62nmsEI2PMHMAsfYjdkM2H8R9PbgT7RZ9NoDYgXGDbOP1WnjVLZsA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=jacky_chou@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=jacky_chou@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jt5sX4qN5z2ybK
	for <linux-aspeed@lists.ozlabs.org>; Mon, 21 Dec 2026 16:09:36 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 21 Dec
 2026 13:09:19 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 21 Dec 2026 13:09:19 +0800
From: Jacky Chou <jacky_chou@aspeedtech.com>
Subject: [PATCH 0/3] ARM: dts: aspeed: Drop redundant faraday,ftgmac100
 fallback compatible
Date: Mon, 21 Dec 2026 13:09:18 +0800
Message-ID: <20261221-b4-fix-ftgmac100-compat-v1-0-a29287f9f764@aspeedtech.com>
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
X-B4-Tracking: v=1; b=H4sIAH60KGsC/x2MywqAIBAAf0X23IJuL+hXooPZVnsoRSWC6N+Tj
 gMz80DiKJxgUA9EviSJPwuYSoHb7bkxylIYSFNniAzODa5y45q3wzqjNTp/BJtRU9vbZe5bphp
 KHSIX7z+P0/t+bK3ZBGkAAAA=
X-Change-ID: 20261221-b4-fix-ftgmac100-compat-0257adb75e23
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, "Andrew
 Jeffery" <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, Jacky Chou <jacky_chou@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797829759; l=1447;
 i=jacky_chou@aspeedtech.com; s=20251031; h=from:subject:message-id;
 bh=WlLr1gPlSJk0H37w1yJe3YEtVQ+r1oZc6oUAsjlBe30=;
 b=JZ+CDrg+DENOGBpxFlbSrN1qGSVqQ5ZndGPq+15Pda5fiHWBovWHCkHDWdiIAaUEo4TuXW2j5
 vTX0MdjKFp6B05SxukSCmHOtuCUHkV6J93WH181obrfnri2IAfpBYx9
X-Developer-Key: i=jacky_chou@aspeedtech.com; a=ed25519;
 pk=8XBx7KFM1drEsfCXTH9QC2lbMlGU4XwJTA6Jt9Mabdo=
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Companion for the pending net-next dt-bindings change that drops the
two-string compatible form from
Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml (see the
"dt-bindings: net: ftgmac100: Make Aspeed compatibles standalone"
thread [1], in particular Rob Herring's note [2]). Once that binding
lands, dtbs_check will flag every aspeed-g4/g5/g6.dtsi MAC node here
for having a too-long compatible list.

Verified with dt-validate against the updated schema: all 8 affected
nodes (2x AST2400, 2x AST2500, 4x AST2600) pass cleanly after dropping
the fallback string.

[1] https://lore.kernel.org/r/20261208-support_ast2700-v7-0-02c08cf464e5@aspeedtech.com
[2] https://lore.kernel.org/r/20261208135455.GA3751271-robh@kernel.org

Signed-off-by: Jacky Chou <jacky_chou@aspeedtech.com>
---
Jacky Chou (3):
      ARM: dts: aspeed: ast2400: Drop redundant faraday,ftgmac100 fallback
      ARM: dts: aspeed: ast2500: Drop redundant faraday,ftgmac100 fallback
      ARM: dts: aspeed: ast2600: Drop redundant faraday,ftgmac100 fallback

 arch/arm/boot/dts/aspeed/aspeed-g4.dtsi | 4 ++--
 arch/arm/boot/dts/aspeed/aspeed-g5.dtsi | 4 ++--
 arch/arm/boot/dts/aspeed/aspeed-g6.dtsi | 8 ++++----
 3 files changed, 8 insertions(+), 8 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261221-b4-fix-ftgmac100-compat-0257adb75e23

Best regards,
-- 
Jacky Chou <jacky_chou@aspeedtech.com>


