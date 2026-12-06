Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B896E606A31F
	for <linux-aspeed@archiver.kernel.org>; Sun,  6 Dec 2026 18:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpLlzu/x
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjDCJ0hJ7z2xGr;
	Mon, 07 Dec 2026 05:24:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1336"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796581452;
	cv=none; b=k44fEQdpVeJkrEbVTx852e+bVO/Frd+WG/nI3sAjmGQSDoeioUd5M7Zo/X64NRSMW9fK0u+oEz4hNn9x/+lbF0AvRfPoztq3uhvM38Gfam8jNqXryMvwRkzF27zjp7gqr+S4cAM+VsipKjeFx6S5JTc+uJO/it3HKpIESQM4LwnKDpHx6RfvfPbRObeJ5PJdwyGN1IozUdX0t9O7ShGIt5neKMAQP5LOas201sZ4Fvv5yOa/x6Xy8KkOF+WRUbkBz4jgNuhLBqsD/zt1C4IAvbsfHuJTL+Hu0I9T3N9JQqop4Jm+8ZA5v72TTrtdRvHmHlNjnRk7rgTrD8QII0GvmA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796581452; c=relaxed/relaxed;
	bh=H0K9JBONbW3ExNAUmfomMSErV8kCnQqP3ZAie7KKNHg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=iq6QmzKZg6QQMeqaFBP3qdY5ln1wlgz+Og5KQs+YfmbnKQCO0YnRo6amBOUnlGUOjfZJJM7Fbu5blFqRXRbrrvFj7HXnLbKR1a88i5VriE3r32mtX5FE2KkukB7QYVNVoFnAmmS2vnzZ6UjXKkWWO/fqlDWO0TxbOhDV/+eJTddFmj/tANRPgucpIMwY00HkWNWEAv8icvBsmkRRHFHn0uTWZTl9KFJ1yzgHrYRbm2ReAK5566Tod670gQja/JwVfSAddvRRsrucMzQ7nWsiAqZc/2H1kVmKv98Gd+BdITjANZipUf7EV6xy8lOW//rtk78ZNn1ddPlIJ6mUKgQIpQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpLlzu/x; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1336; helo=mail-dy1-x1336.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpLlzu/x;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1336; helo=mail-dy1-x1336.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1336.google.com (mail-dy1-x1336.google.com [IPv6:2607:f8b0:4864:20::1336])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjDCG73F7z2xDD
	for <linux-aspeed@lists.ozlabs.org>; Mon, 07 Dec 2026 05:24:09 +1100 (AEDT)
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-385c497bf94so628718eec.1
        for <linux-aspeed@lists.ozlabs.org>; Sun, 06 Dec 2026 10:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581447; x=1797186247; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H0K9JBONbW3ExNAUmfomMSErV8kCnQqP3ZAie7KKNHg=;
        b=FpLlzu/xsJEe95CK1GvrAPpEmRwGDn2VMXUVk3smKL5ygsKBwcXX2t2sJEY4g6fk2S
         ugx27VfmvW75FegJIBgnDJ/kdZW8VLm1CJ4QI5TkvExm0lAz+iueswLhUsV43fprxpvV
         McOCZwt1uwGItgesys9KVweKpWgznt/qZz8RQBPclKA+bs5YdoXSLbKCywsnRXfMlR9Y
         MIGguOSlt4/G1oS/1D+fuegZAxXfAGk5PJN5F5WpDfS9Whk0eVzQ78N0BvYKViC+PJub
         dLjpL3KOthPEZav6ZqD//Z16RBhTDUvzrKYNXmn52hZu1V+MPJQSbuB8yR5oMKuRqpxB
         Ybxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581447; x=1797186247;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H0K9JBONbW3ExNAUmfomMSErV8kCnQqP3ZAie7KKNHg=;
        b=puxVuAJSjZdGCrRdtTXs4HoATi5v6hyKj6D6JaN5dYRa5xfvIcM8auH9rWNtCfQWAZ
         94wW0TJmLhdPrpDg0Zq2LtYfpPBPIGPslwQJnEHmlLBmorWCyAaA2w0c4XNdb8WqGSVh
         UKsH9aUHNTg4Xf9g4y7AgFGlXybak6xeqBuIp7pth7baeJxULH3rzHpv9Nvj3uXuXsu/
         IPgPVhHN17TGvgB9jQGK8NsT3Y44QxoBwfMcIL4SoFKoltFfqj2Yvx0MLtWhMHLYWdtz
         tXL/X4Y5KurW9tk7OVQ73AHpmFUZc/NJ5u5qIVcnyk+7IZ0ehphYMKIwxhe3OQmHVJAW
         +y+Q==
X-Forwarded-Encrypted: i=1; AL+hErHMb050zmmc4Y2N/JGsQei0A+CZ3KzETGO6nscEuEPzB+SEFi/oQbDSChxTRW4UY5yaUcZCMMwsYQi4MJw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uE7n9CDdROvbkKbh/URQHjpKJuznAD/TKpLlF+Vo/9KyDgVghvV
	a34bqrDak6hKZhYLt4lasgifWwaOx1n8J+leFLcfbQZQpggcWncbr/zu
X-Gm-Gg: AZFdTZc8F9xTCTuMUqLh0JBjWfmazDswE/2WyLzuBSwhiEBaaNz3h0tSZZOz1KcYf5y
	b30E8iPFmllmu42ZeBmOQYcQuf3WSdR6Kw25Smfz30z9/cmEHIa/fLrN3zZZOK6lOXf24BHToQ6
	Xi5DMxebRo1Pw0Ubd4xHpZRXfruqb+7lQa+awHK3p8Jeguhvlni76zBPYr0SV3tNeZoqOjF3ZLZ
	5HkBC0L7kQ4cnT/cSDHM8A3OLCPEkDUG/ycubXksylu8NizwyReiTZX4RtKO5RzaBGgDDSqUhJB
	LmgDsrqlUW/6VAw+9hH7lkTkye/0IrIeo2gIn1G25Xo7LE6YAtueAW0+ZmCN86MrwQzPq0pYU6+
	puNlZrh1F3QQaOUs1dS6UHF5vuD7DHTdB1ax8hVb2So58D6WBVnGYfiY9RGi4fWOxZMuq+mv/Gz
	VkVep8eXF2G4mZyjeqsC8rtMwpZPy4LjUm++CtP9x9GU+tuJmljlpWLPAV4RLf/21iBdwe4xp2b
	byMSnX+y85iiOpAWN8/18plwh7d5hTm6ElC/f9t017zBgkPAHNvurE51N21mSDOPCmux6+U4KBY
	mbr8ZdnPXRiCcQrEGtXDgBwd3cXlrVGcE5Tp3Brc6eQJP62/
X-Received: by 2002:a05:7301:4294:b0:380:d1bd:ed2c with SMTP id 5a478bee46e88-387521d24d9mr8406632eec.27.1796581447320;
        Sun, 06 Dec 2026 10:24:07 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:06 -0800 (PST)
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
Subject: [RFC PATCH v1 0/6] ASPEED AST2600 SSP remoteproc bring-up on B650D4U
Date: Sun,  6 Dec 2026 23:52:58 +0530
Message-ID: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When OpenBMC Linux stops making progress, platform reliability
engineers need evidence of what happened before the BMC was reset.
A proposed recorder on the AST2600 Cortex-M3 Secondary Service
Processor (SSP) would track an A7 heartbeat and record a stall with
the last breadcrumbs published by Linux. OpenBMC could retrieve the
record after recovery if the reset path preserves it. This RFC asks
for feedback on using remoteproc to load and manage that firmware.
The counter ELF is a bring-up fixture for the interface.

The ASPEED SDK loader, introduced by e2eb082ff25b in the downstream
tree, copies a raw image before its first SSP control write. The A3
datasheet v1.2 (pp. 526–527) describes SCUA04 mapping the DDR base to
M3 address zero in 1 MiB units. Its reset logic and reset event log
leave open when outstanding DDR transactions complete or are
canceled. The RFC requires that condition before every overwrite,
including reload.

The driver walks all PT_LOAD entries before returning success from
sanity checking. It checks file and device-address bounds before
computing segment ends, then checks for overlap. The stack and
observation record are outside the loadable window. The core calls
.prepare() after sanity checking and before resource parsing or
segment loading. The rejecting .load() keeps rproc_alloc_ops() from
installing the default ELF operations and replacing the SSP-specific
.sanity_check. Both load and start are blocked.

Questions for review

  1. On A3, what stop or reset completion condition guarantees that
     outstanding SSP DDR transactions have completed or been canceled
     for a previously active core? If a status bit or delay is required,
     what does it guarantee and what bounds it? Do the SDK's 1 ms
     delays cover DDR completion or control timing? What ordering and
     cache handling are required for reload?
  2. Is .prepare() the appropriate boundary for taking ownership and
     establishing quiescence before loading? How should a future
     driver handle a failed stop during unbind or teardown?
  3. Does the draft binding describe the SCU and reserved DDR resources
     appropriately? The 32 MiB window and 16 MiB allocation alignment
     are SDK lab choices. The default board DTB has no lab SSP node.

The first two patches carry the B650D4U board prerequisites for
Linux 7.4-rc1. The remaining four cover the SSP binding, fail-closed
driver, counter source and opt-in lab DTS.

Validation

  * Physical ASRock Rack B650D4U, AST2600 A3, with
    7.4.0-rc1-ssp-rfc-v1-g2409f80e903a. The lab FIT RAM-booted and
    reserved 0x99000000–0x9affffff (32 MiB, no-map), clear of the live
    16 MiB CMA pools at 0x9d000000 and 0x9e000000.
    remoteproc0 registered as secondary-service-processor. The
    66,200-byte counter ELF matched its SHA-256. One manual start
    reached .prepare(), logged "SSP DDR quiescence is unverified",
    returned -EOPNOTSUPP (-95), and left state offline. This verifies
    the rejection path. Counter execution, DDR quiescence and record
    retention remain untested.
  * On the 7.4-rc1 rebase, offline ARM W=1 driver-object builds,
    default and lab DTB builds, SSP schema validation, counter ELF
    build and vector inspection, and the QEMU gate test passed. The
    later Kconfig help-only edit was outside the board-tested FIT.
    This copy of the RFC was reconstructed from the surviving sources
    after the original temporary patch directory was lost.
  * Earlier physical 6.18.47 lab run
    (6.18.47-ssp-lab-00196-gd899c05edb9d-dirty): the same fail-closed
    outcome. This is separate from the 7.4-rc1 result.

To build the counter from the root of the tree:

  fw=tools/testing/selftests/firmware/ast2600-ssp
  arm-none-eabi-gcc -mcpu=cortex-m3 -mthumb -I drivers/remoteproc \
      -c "$fw/counter.S" -o counter.o
  arm-none-eabi-gcc -E -P -x assembler-with-cpp -I drivers/remoteproc \
      "$fw/counter.lds.S" -o counter.lds
  arm-none-eabi-ld -T counter.lds counter.o -o ast2600-ssp-counter.elf

Build aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dtb explicitly and
enable CONFIG_REMOTEPROC and CONFIG_ASPEED_AST2600_SSP_REMOTEPROC.
With the counter ELF available to the firmware loader, one manual
start on the SSP instance should return -EOPNOTSUPP at prepare.

AI assistance was used, Driver Design Decisions & Development, offline checks and
patch text & The board runs were performed by the submitter.

Prasanth Kumar Padarthi (6):
  dt-bindings: arm: aspeed: Add ASRock Rack B650D4U
  ARM: dts: aspeed: Add ASRock Rack B650D4U BMC
  dt-bindings: remoteproc: Add ASPEED AST2600 SSP
  remoteproc: Add fail-closed AST2600 SSP bring-up driver
  selftests: firmware: Add AST2600 SSP counter test image
  ARM: dts: aspeed: Add opt-in B650D4U SSP lab DTB

 .../bindings/arm/aspeed/aspeed.yaml           |   1 +
 .../remoteproc/aspeed,ast2600-ssp.yaml        |  35 +++++
 arch/arm/boot/dts/aspeed/Makefile             |   1 +
 .../aspeed-bmc-asrock-b650d4u-ssp-lab.dts     |  26 ++++
 .../dts/aspeed/aspeed-bmc-asrock-b650d4u.dts  | 135 ++++++++++++++++++
 drivers/remoteproc/Kconfig                    |  13 ++
 drivers/remoteproc/Makefile                   |   1 +
 drivers/remoteproc/aspeed_ast2600_ssp.c       |  98 +++++++++++++
 drivers/remoteproc/aspeed_ast2600_ssp_elf.h   |  84 +++++++++++
 .../remoteproc/aspeed_ast2600_ssp_layout.h    |  12 ++
 .../selftests/firmware/ast2600-ssp/counter.S  |  40 ++++++
 .../firmware/ast2600-ssp/counter.lds.S        |  18 +++
 12 files changed, 464 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp.c
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp_elf.h
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp_layout.h
 create mode 100644 tools/testing/selftests/firmware/ast2600-ssp/counter.S
 create mode 100644 tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.47.3


