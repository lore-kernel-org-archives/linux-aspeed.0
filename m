Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85073606A31D
	for <linux-aspeed@archiver.kernel.org>; Thu, 17 Dec 2026 12:05:12 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqqGc4rd7z3bmM;
	Thu, 17 Dec 2026 23:04:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797509096;
	cv=none; b=oI6HABPSUZ1473q8HDlLDR0S2mNuTr6AhbeoJp6vXnaPBe81eNO3pqrT3ZpdJFCXjzDJCA+nYSGVbVt/yGpi+0onvSVSMQ3aHwR0ifDwvNl19fHkmlTplU6eWesW0W0z7ECrkX1xMw8HOntzLfK5OkskQ2gbxTFvzTnJpw4648pt1qB5a2ks8DdXwgLVEUOx4mjhBG5aFFnowIp32TVhFRvaIFPcIemHOXVWsAeRrROdU/NM3L2EBK54OuL1QUUSBHjLSZySVWn1alhjBHr1QdnIUtWldDkOQtyeHtzNe8CCVKNmo3yuRWQK/BwudBCRkvmKxLROQ66+eKtMvNnzeA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797509096; c=relaxed/relaxed;
	bh=zkBx8id7bKINgupqWcMHDtQD8bxQkeg4gg/HVmjziDs=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=Rx/i2l0C7kUC8Ho3lGUOELR2RTvsGVKlbCLBitCzVk+TG1k8P7QcNes5HaOmQ5G0zAZhjSzY9wwkGjyWGyQnZUy8i7UWcmlEokObu1B9LgFiLsIT3FJxEWdPmA5GqaKwcu+JFTzXWTV9vsgOqJ3VoEJfqB8lhudtwZFk3irzFrlN9ZpUi1L2d3xjJCfZ0WBNtRb+Y6FBUrF/IfavkKxZM7aeUBj7onkDaihLNA1XkGVTSK9XPgizcVcB/MH40rIXogCKPTQ67f1aziGZNzNYncDg1YDUxPRQOChcvk4Gz6bm2+KlZIwy6Z/78XvnCtojavRgNKEW4zFhV5gxNRzhSg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=cooper_huang@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=cooper_huang@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqqGb6tKMz3bl5;
	Thu, 17 Dec 2026 23:04:55 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Thu, 17 Dec
 2026 20:04:50 +0800
Received: from aspeed-fw03.aspeed.com (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Thu, 17 Dec 2026 20:04:50 +0800
From: Cooper Huang <cooper_huang@aspeedtech.com>
To: Mo Elbadry <elbadrym@google.com>
CC: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
	=?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>, Mark Brown
	<broonie@kernel.org>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, "Billy
 Tsai" <billy_tsai@aspeedtech.com>, <linux-spi@vger.kernel.org>,
	<linux-aspeed@lists.ozlabs.org>, <openbmc@lists.ozlabs.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/2] spi: aspeed: Avoid 10x repeated reads per grid point during AST2600 2D sweep
Date: Thu, 17 Dec 2026 20:04:48 +0800
Message-ID: <20261217120448.2079539-1-cooper_huang@aspeedtech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <1797369397.series_1_spi_aspeed.02.elbadrym@google.com>
References: <1797369397.series_1_spi_aspeed.cover.elbadrym@google.com> <1797369397.series_1_spi_aspeed.02.elbadrym@google.com>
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
Content-Type: text/plain
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mo,

Thanks for this, the boot time saving is very welcome.

On Tue, Dec 15, 2026 at 09:16:39PM +0000, Mo Elbadry wrote:
> aspeed_spi_ast2600_calibrate() evaluates all 6 * 17 = 102 combinations of
> HCLK cycle delay and DI input delay, calling aspeed_spi_check_reads() at
> each grid point. Because aspeed_spi_check_reads() performs 10 consecutive
> 16 KiB memcpy_fromio() reads (160 KiB per point), a single HCLK divider
> sweep reads up to 15.94 MiB (16.71 MB) from SPI NOR over AHB MMIO
> synchronously during probe, adding hundreds of milliseconds to boot time.

On real hardware the saving is even bigger than that, as the current
code takes seconds per flash. It might be worth updating the numbers in
the commit message, and the measurements below may help.

I tested this series on top of v7.4-rc7 on an AST2600 EVB (FMC CS0 and
SPI1 CS0) and an AST2700 EVB (FMC CS0 and CS1), both with HCLK at
200 MHz and spi-max-frequency set to 50 and 100 MHz, one boot per
configuration. With a debug patch printing the 6x17 pass/fail grid of
each calibrated divider, I compared 16 KiB x 10 (current code) with
16 KiB x 1 (this patch) point by point:

  - Only 1 of the 1020 grid points differed, and the same point also
    changed between two boots with the current code.
  - The point selected from the grid was the same in every case.
  - The 10-pass verification never failed.

Calibration time per flash, current code -> this series:

  AST2700 EVB,  50 MHz: 2.72-2.81 s -> 0.23 s
  AST2700 EVB, 100 MHz: 3.67-3.75 s -> 0.38 s
  AST2600 EVB,  50 MHz: 2.02-2.18 s -> 0.19 s
  AST2600 EVB, 100 MHz: 3.12-3.26 s -> 0.15 s

So a single read per point works well on both SoCs.

[...]

> +	while ((calib_point = aspeed_spi_ast2600_optimized_timing(6, 17,
> +								  &calib_res[0][0])) != 0) {

[...]

Given the results above, I wonder if the verify-and-retry step is
needed. It only checks the point that is about to be programmed, which
already passed the scan, and it never triggered in my tests. Dropping
it would keep the change a bit simpler, but I'm fine either way, so
please feel free to keep it if you prefer.

With the commit message updated:

Reviewed-by: Cooper Huang <cooper_huang@aspeedtech.com>
Tested-by: Cooper Huang <cooper_huang@aspeedtech.com> # AST2600 EVB, AST2700 EVB

Thanks again,
Cooper

