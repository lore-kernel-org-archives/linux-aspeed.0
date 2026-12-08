Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 312BC606A31D
	for <linux-aspeed@archiver.kernel.org>; Tue,  8 Dec 2026 22:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Tgd++YKO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkXx86D1Wz2yjv;
	Wed, 09 Dec 2026 09:01:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::434"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796754252;
	cv=none; b=ogDsw6J5m3NMzs/5t4aoKOnBl8S+MfK8ejhPKO/HdPQ0Hd2fr9AxKiSplAoTT6Z+b9O+GRqTJSH2iUftPDmnM/bLu8oD7DQMKKHeW5OmpiONzzDz6+hK0AWX4T6uoouxeJQW8OLBMu2RzIiwln3yEZlLoASwVBeS1Uat9v0e+mxQEjXPxS6MBuyWIOvFTF0fYHTCFdkiyncs9gl70YtvPm0StU+Ue3U59AHjS0mfuB/Hm6G6lqphjqOmEN7MbBTkeSHJgMFfhx2a0rIV1pthlOc7bgAbBJGUwIO6CkF7s1S1+moVPtv2YgMIpB3pYhTrZwjfR0+VHPXUK43ryal7aw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796754252; c=relaxed/relaxed;
	bh=X2kVNyMjXDEQRqNPNaaBVhgCWoxwclcqUNkFbfyXl0I=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=essI0UxHMyaoMcI41qteotz1d280vAt5FhBoPsnMZyHUpoktsjjI228cLDJRwN1JvkK/Akf4BB9Oo1FRxBnP597/D7D/Tft1MQ3krubRqJpwQQO4F5qROBTaQ3Pg44yD3qZkcgZ29bC544TI2RMaLcjtVdl5aVYniVNrLWRu++EaAHOSeBj0uCg4OMxkfv8iCq5PiQj7X1X8ZbcxQwiuVEv7zCRxPYvLESaKeUxm63Mk7B5IddaOFDMCINjnSk+SvWm06srqOwe+/dip+WVBlEPUW39hqOdlQqSYrys+mq+7rKxZ71lCL+E6LSSn04ucRqo/eta3v3EsXuqE3FmFcA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Tgd++YKO; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::434; helo=mail-pf1-x434.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Tgd++YKO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::434; helo=mail-pf1-x434.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x434.google.com (mail-pf1-x434.google.com [IPv6:2607:f8b0:4864:20::434])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkS6L4lFJz2ySp
	for <linux-aspeed@lists.ozlabs.org>; Wed, 09 Dec 2026 05:24:09 +1100 (AEDT)
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so69485b3a.3
        for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 10:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796754247; x=1797359047; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X2kVNyMjXDEQRqNPNaaBVhgCWoxwclcqUNkFbfyXl0I=;
        b=Tgd++YKOTFxxWQgWANBFx08At+1uZ47quVMQwJfyDZiBUavFQar49XNqK/mp8MCYba
         5CJwnDbM+0hNITuMozyXjbE4EYddOTJacugVeMfcINGTVA2rkKfJ4fOXF8p2xDf/Pbj+
         Ck60grTaFpqYwvb+RH2qFcDsvlRyGC/KMRb82ana05xwKqbgt/sc2psiWeUXX9jQ1M9q
         GoqI2HnpmwVgwoBuk4ig0+MJNH6CYFMl31F65mauai1k9NTVD5iJ+sH1bXgbtM19rkCX
         1RRWFKuXSTkwbulOTCV0V6ds5XJz7RBIxcqU9FY6O2AjButD8bT0MBSfy0fPzbRPleKZ
         meWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754247; x=1797359047;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X2kVNyMjXDEQRqNPNaaBVhgCWoxwclcqUNkFbfyXl0I=;
        b=ymaUJRBca4ZXNfPTHOaOWnbF34hSiB5TFF4baoawF83IXfWGb83J7r5zGfTS2GaLVe
         wcoPLCt11OUV1RY1RVohw+43at7fEeA5vLL4tHGxuEH1y2vl99/peuvagKBpIfu2SQXt
         aYajw3zUSoFauxER43SU08OILJq3CJVnt8Mymw6EXiwvFvAJcTlJBTFexkS21oUf5Mby
         cbsn/O4DXnfhM8fR37/glE0Ao38nKrytH7PBDJQ5bu/gzxpf/XLYrwjOf6nraQwAfKXO
         sbtAZRyKwkGw+S8iZRheGcwLAz8v75+D+cdESb0Oy86sQvi8gXhFba4YmOMg0Y4g/AZd
         dNvw==
X-Forwarded-Encrypted: i=1; AL+hErGtQv74N2uaHAr1NKk3OQCmJqG9eDdF5HPe4962e6JJo7Wile8fTCAs4o55m1/XEaRL0feB4a2E5d6eHfg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFdCjKRMedF/RnuDifSKdRbS4DykklWOoJ8pxeUS01DZeyDQRXP
	lIBDg1a8n1kUxAE7s7xN6PKlBRPi19nkar19pyzzI25CrHx3i9fRch3Q3bBSJerPdAU=
X-Gm-Gg: AZFdTZdaILsSORuM9Bs5X6EO9ouiGnnv7ma5o1ZgER41RqYnZmV0wEUovig/EbummnB
	chHmMD3Jcj3xZ7cY2N+I73e4avijX9A5njA2TciAzUEO1pTIbLcz0IvzBq6Y/NMDY6Q3BafsoI7
	ugBv8bQPgsLsRTgDChYZlAweMRhJCwgb8DxwXqpvfYpILzamd7CWdAuIijrcufAsaOZfBp5Rrw7
	9GOuRTtsMKsPGxDVGSUOHPixf2ECsNSBQZEU0Um+0GoB1KzbJNe1mNlLu6QZz7u8wMjzTVCYY/0
	3Drsnl8jQM/lhkK5fZAVFGttV0OuUBDgXkUfVgODodTqyxmze9kCxvasg5MZDcAtm24JVQo1qCs
	lh2CQ23tv5X/ahsrAujQ8xm+tseG07YeO6OOv+Oari7QZzb109Z0CSQBJclzqut7dd6f77yZl/0
	r1B5EBKPi3Ga36qhDijCHXAY18rM7bTXheTXD05veVZ9KIsoXb9tTNgQa7U+D1j2GPf7LNTfcpT
	c2vT09ceH85YPbpoCYHGKKVerJbS5j5b17RPhghwOIbo8di5GUgpTaiMdC/iWmf9+Sx7p0MtJfk
	PsEUiER57KH9EChOQOel+F1ynaySza3RLymKC99R2CLmdid4RZrqAztAw7XuH5RbPJZcF17QNo4
	NxGhVZMSuVmIWFA==
X-Received: by 2002:a05:6a00:8012:b0:89f:7ac5:9d4f with SMTP id d2e1a72fcca58-8e4fb5bc1e5mr410753b3a.2.1796754247010;
        Tue, 08 Dec 2026 10:24:07 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm231503b3a.1.2026.12.08.10.24.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:24:06 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH 0/5] ipmi: kcs_bmc: Fix probe, remove, and unbind handling
Date: Tue,  8 Dec 2026 18:23:59 +0000
Message-ID: <cover.1796754196.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes probe, remove, and unbind handling in the BMC-side KCS
drivers. The problems were found while making it possible to unbind the
NPCM KCS device at runtime and have the hardware stay quiet afterwards.

Patches 1 and 2 fix the kcs_bmc core. Both device drivers request their
shared IRQ before kcs_bmc_add_device() initializes kcs_bmc->lock, and a
failed client add_device() leaves the device on kcs_bmc_devices with
earlier clients still registered against memory that devres then frees.

Patch 3 fixes the Aspeed probe ordering and adds the missing unwind when
kcs_bmc_add_device() fails, including the OBE polling timer.

Patch 4 makes the NPCM driver quiesce the whole channel (KCSnCTL, KCSnIE,
KCSnIC, KCSnST, and a pending KCSnDI byte) before requesting the IRQ and
on teardown, and frees the shared IRQ in remove() instead of leaving it
to devres.

Patch 5 fixes a use-after-free in kcs_bmc_cdev_ipmi. remove_device()
frees the client state right after misc_deregister(), which does not
wait for open file descriptors, so a process holding /dev/ipmi-kcsN open
across an unbind keeps operating on freed memory. The state is now
refcounted, and file operations return -ENODEV once the device is gone.

Testing: the series builds with W=1 on arm64 with both device drivers
and both client drivers enabled, and was booted on an arm32 NPCM730G BMC
(v7.4-rc6, base 36727e33dc6a) where KCS channel 1 shares its IRQ with
npcm7xx-lpc-bpc. On that board we verified:
- Normal host-to-BMC IPMI traffic over /dev/ipmi-kcs1 before and after
  unbind/rebind.
- Sysfs unbind of npcm-kcs-bmc clears KCS1CTL IBF/OBE IRQ enables and
  KCS1IE (to 0x00), preserves SMIPOL with inactive output levels in
  KCS1IC, sets KCS1ST to ERROR_STATE with SMS_ATN cleared (tested with
  SMS_ATN set before unbind), detaches the shared IRQ handler cleanly
  while npcm7xx-lpc-bpc remains registered, and causes zero BMC IRQ
  activity when the host attempts KCS transfers while unbound.
- kcs_bmc_cdev_ipmi (patch 5): -EBUSY on second open, -EINTR on a
  signal-interrupted blocking read(), ioctls and close/reopen, unbind
  while /dev/ipmi-kcs1 is held open (blocked read() wakes with -ENODEV,
  blocked poll() wakes with POLLHUP|POLLERR, post-unbind read/write/ioctl
  return -ENODEV, close() frees cleanly, rebind restores /dev/ipmi-kcs1),
  and 20 concurrent close()/unbind + rebind race cycles (run both under
  live host KCS traffic and while quiescent) with zero kernel warnings.

An earlier 5.15 prototype of patch 4 was also tested on an NPCM845
board. Patch 3 (kcs_bmc_aspeed) is build-tested only, so testing on
Aspeed hardware would be appreciated.

Not addressed here: nuvoton-common-npcm7xx.dtsi maps lpc_kcs with a
0x40 byte region, which puts KCS3IE at offset 0x40 one byte past the
syscon regmap range. That predates this series and needs a separate
devicetree fix.

William A. Kennington III (5):
  ipmi: kcs_bmc: Initialize device state before requesting shared IRQ
  ipmi: kcs_bmc: Roll back registration on kcs_bmc_add_device() failure
  ipmi: kcs_bmc_aspeed: Mask IRQs before request and unwind probe
    failure
  ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on probe and remove
  ipmi: kcs_bmc_cdev_ipmi: Refcount state across open files on remove

 drivers/char/ipmi/kcs_bmc.c           |  14 ++-
 drivers/char/ipmi/kcs_bmc_aspeed.c    |  43 ++++---
 drivers/char/ipmi/kcs_bmc_cdev_ipmi.c | 157 +++++++++++++++++++++-----
 drivers/char/ipmi/kcs_bmc_device.h    |   1 +
 drivers/char/ipmi/kcs_bmc_npcm7xx.c   |  73 ++++++++++--
 5 files changed, 234 insertions(+), 54 deletions(-)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog


