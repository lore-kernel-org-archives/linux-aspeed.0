Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F9F5606A337
	for <linux-aspeed@archiver.kernel.org>; Thu, 17 Dec 2026 12:04:57 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqqGb6DlPz3bfY;
	Thu, 17 Dec 2026 23:04:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797509095;
	cv=none; b=D+cWn88TB5o9/cK0zwAu3xAAKA9thG2TcdaGmiS5QcT6bLUv/OZPv3p7L2E5NcpAg8GHbYNTsgXtNmTfYASPNDrNeBqHVbrA0MQzllCCCbkfP3fdWKROkPeYUkNUQOyyLo5gZFPiL/SljtxoU/gWuRrDuAUUuCINp26NUb/yaxU1kK4CfmBu2cIDyfYM1CPGOJiZgD6J0Zd70r6BZuY50m+e2H7IXWOuh2UEZnKxJEd1nSaOsnkm1ylt34FcV3P8BafxWMNLPBe/fo0KOFZweOVWkhmeEbUN7Duck1XhAJCa0grFfuiotw5Z3oHsVxb3ukEoiOOZWhvuKA+ZHNIKQw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797509095; c=relaxed/relaxed;
	bh=zLpcBPHRZvUoCwT8GiUWBJgsPFSmYqjdHbdSngwn09Y=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=W5TC5T5BD62c993xIr/BJ+CQXfJIUVt4hXEC/0nhY5UpuXoYSIM9k5Uj5DuY17aFoxe5QhhBvhf3Xprq7fNarxs9X2o+G4KF2IIQwOO1QtJmgP39h74eMKhKArmTqHltSwq8HKk73ThJmzSI79KsZLDpqPIFK0i7gC13P68i8E3kAZXKKO7mbKRz4O3d71Wpc9j92LROBe3GCiT6iLGzRknkPZxsq2dI8xBj/PclUTMmhUOGpUwsIrrEhCwGru4ciel6cxohw3953xbo1uBuGt6fBg3owXp50//apwtf9UNtODVdI8/AsjO/N+vLzGqTAg8dWcQbkkFnlmLZc4RFQQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=cooper_huang@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=cooper_huang@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqqGZ5N6zz30V4;
	Thu, 17 Dec 2026 23:04:54 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Thu, 17 Dec
 2026 20:04:37 +0800
Received: from aspeed-fw03.aspeed.com (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Thu, 17 Dec 2026 20:04:37 +0800
From: Cooper Huang <cooper_huang@aspeedtech.com>
To: Mo Elbadry <elbadrym@google.com>
CC: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
	=?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>, Mark Brown
	<broonie@kernel.org>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, "Billy
 Tsai" <billy_tsai@aspeedtech.com>, <linux-spi@vger.kernel.org>,
	<linux-aspeed@lists.ozlabs.org>, <openbmc@lists.ozlabs.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 1/2] spi: aspeed: Iterate HCLK dividers from fastest to slowest during calibration
Date: Thu, 17 Dec 2026 20:04:23 +0800
Message-ID: <20261217120423.2075873-1-cooper_huang@aspeedtech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <1797369397.series_1_spi_aspeed.01.elbadrym@google.com>
References: <1797369397.series_1_spi_aspeed.cover.elbadrym@google.com> <1797369397.series_1_spi_aspeed.01.elbadrym@google.com>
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

Thanks for working on this, and for the detailed analysis. Stopping at
the first good divider is the right fix, and we have the same change in
our tree.

On Tue, Dec 15, 2026 at 09:16:38PM +0000, Mo Elbadry wrote:
> In addition, on AST2400/AST2500 (aspeed_spi_calibrate()), a subsequent
> failing faster divider leaves its last failed sweep value in the timing
> register after a slower divider already succeeded. On AST2600/AST2700
> platforms where aspeed_spi_ast2600_calibrate() performs a full 2D
> HCLK/DI delay sweep, calibrating every slower divider performs 2x-4x as
> many calibration sweeps (1-3 redundant divider sweeps) during controller
> probe and delays kernel boot unnecessarily.

I think the description of the register problem could be a bit more
precise. The last failed sweep value is written to the field of the
faster divider, which is not used afterwards, so it is harmless. The
actual problem is the field of the slower divider: both
aspeed_spi_calibrate() and aspeed_spi_ast2600_calibrate() start from
fread_timing_val = 0 and write the whole timing register, so the sweep
of the faster divider clears the field that was just calibrated for the
slower one. If the faster divider then fails, the slower divider is
used with a zero timing field.

This also affects AST2600/AST2700, not only AST2400/AST2500. I could
reproduce it on an AST2700 EVB (HCLK 200 MHz) with spi-max-frequency
set to 100 MHz on both FMC flashes. HCLK/3 passes, then HCLK/2 fails at
every point, and the driver ends up with:

  ctl 0x406c0e41 (HCLK/3), timing 0x000000fd

The HCLK/3 field is 0x00 (hcycle 0, no DI delay), which is a point that
failed in the HCLK/3 sweep, while that sweep had selected 0x9c. With
your patch the same board ends up with timing 0x00009c00, as expected.

Would you mind updating the commit message along these lines in v2, and
adding the following tag?

Fixes: eeaec1ea05c0 ("spi: aspeed: Calibrate read timings")

With that, please feel free to add:

Reviewed-by: Cooper Huang <cooper_huang@aspeedtech.com>
Tested-by: Cooper Huang <cooper_huang@aspeedtech.com> # AST2600 EVB, AST2700 EVB

Thanks again,
Cooper

