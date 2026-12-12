Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE73606A31D
	for <linux-aspeed@archiver.kernel.org>; Sun, 13 Dec 2026 22:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bu7ddR8D
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jndjY4cCBz3c2v;
	Mon, 14 Dec 2026 09:47:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25" arc.chain=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797068006;
	cv=pass; b=mWjehY26Ak8xDpBzAcNHTEmb9daRPHGvSmvTurwWjXDdpkxyBzt4RwsabEiBjjZ4Z6Qq/geM1GxWkUvc4eNqFqKpfhY/kV17EfknEF2f9XbXU6UETpsJOi0M1AoVd+QX3L1I/dJFF07Cq3+bpGIIvmW9/Zzy9lqL+Fw/pDqRttChDWCww9H9vlclkGAmL1NhF+ltNPxdYT7CCy+zsgWnMMaQWCpXDbBZbPvOTcmBfvtjI0yeNiqqRrcq9YTOQ1AoZ9emHO4i9QnEOphBolChEEAw96UhLb/2VU5vMD6Y7dF7Mhs4B3akfcpRgIQ7bRquEnsu7PvT2ySKGUjcq4cTTQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797068006; c=relaxed/relaxed;
	bh=aFUyXRKMwB6njTcJl/topcUedhposJ1mU39FALBTzw8=;
	h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To:Cc; b=DoDHXCMGKz136Ar4lZ1mPv+3bbhmi4oBprvMH3mb5+SVTYqtLrh85aG66KBsF2QaGkReXQX5rKJdUhvRpRcg+nAXSOloZn9rMZsA5OOskMM+uEXVZyD83iIya2C+fmhlRpJQ9+WDZGEj/SV3XZJrxtZtLDIo0Cw+UHIcsApD231B7Wc7EzsyuN6qHkkuTFokUN91k4Vdri9xd2gCBbgwfsBKXVXNKFelXXoaU7mbjaqwvc3dnQHFlTvV75TOqRYTq81FSqSF1hatM3+znhAn//hJ0BsYYSncMXz4bEHp0fnqZNCTTCsh3zATa5ojjVmbpLE9CjfwqiDcH1qD/FbwEQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bu7ddR8D; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=devnull+felixmarti.microsoft.com@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bu7ddR8D;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=devnull+felixmarti.microsoft.com@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmh852lGxz3bgw;
	Sat, 12 Dec 2026 20:33:25 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 01E1861E41;
	Sat, 12 Dec 2026 09:33:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797068001;
	b=uJ3gm8kUEj5TFCCKznXx7wedmLdnmhwZ/Nk7YSkPi9lGn9ukQ0ilf4Hjbx6BX79aDk29
	 coSAshsyIThRxCK00q2sRCvIuZwb0cRwSQPFrACBKRz/uMf/Cq+n7tUaTrSOfi2gTc00k
	 MG0rgIvMdakn7fvqX3KGW5fUMUbgwBmnQF+pHtjGj0G5GEDLbEK7yFzzusIz0R7VzJ204
	 UN+O8eo7gWbdDmKzfyghI9B9BNY6sCUt/KolCiZcPPMHQ50t8qY2Ry+aB6JtcPV2BV///
	 7JP4+ZjfEWBPkbUtdRkiWOoQDTQtgLPDogp1/EObPzWmBxeFfNX3Ey0OGzdXu0HDh7Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797068001;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=aFUyXRKMwB6njTcJl/topcUedhposJ1mU39FALBTzw8=;
	b=lIb0EWLytdMZJ1zoQbZDeXWcSa9juZrNj4uKncEQpBfsrYBX00dJVEStPz6odcEtnyoM
	 Uk4kmiMz/TazMXK362gd7TVqprVqBKOSSvOQhiLnsFxPk/EKHF+jc7XsE6pZ0HMRKEK1v
	 rPQYa7zbwKeWZ5cddsSYhjTF5cA3HU0QkTkurCiTeenYmi3vl80iRdQBDovcXbcUKnQCL
	 egEgTX98UG1AXIO+p0m1CJrYSR4J7xciVUJBwm4Cy4YwqalUVkJ2549HH4kHfZGnA/voK
	 myBKwNZEtnjEv7fPb9TaH6hv0y1Xq9iFHp0z4sdG3DIXTZWUV4LRdWqGHFy5zWassXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B84F1F0156B;
	Sat, 12 Dec 2026 09:33:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797068001;
	bh=aFUyXRKMwB6njTcJl/topcUedhposJ1mU39FALBTzw8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=bu7ddR8DimUDnITgIxNT5NJ/8Svz6lrtuZZPlVwkj9vbwYZcRA51ylY+DdJmadNW8
	 j7VExGaJ7GSAqRuc4I1dp9fdR0xRoTMPz89hgE4z+9qAaD66/kIqX8DdkB23GkL2Vf
	 8GiDL16e/gtL9EY0C16s4VPIjgYMQzflqYrf7ulilSaB5f+OMznb/f2NDrsGwvWKh4
	 XfzIuk6506W7RgbXcCVsihed1OHOUfA2L0GnrZwhAuIvCh4vyxbNUDtf3VPAVaRAfa
	 98VnJG9ztnRY7F/2E3U33KurylzQC1YmOFZUUMxZRn5Frj/wTgNll4Vvo/76SXM++A
	 L9AAgQVCzE+Fw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B95F052D93;
	Sat, 12 Dec 2026 09:33:20 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Subject: [PATCH 0/2] i2c: aspeed: fix transfer timeout stack UAF and remove
 ordering
Date: Sat, 12 Dec 2026 10:33:17 +0100
Message-Id: <20261212-i2c-aspeed-v1-0-eb797754ee51@microsoft.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMMQqDQBBG4avI1FlwBhX0KiGF7v7qWBjZSUQQ7
 +6q5Ve8t5MhKoyabKeIVU2/cwK/MvJjOw9wGpJJcqlYWJyKd60tQHABZc19UUlZMKVgieh1u2f
 vz2P7dxP87zrQcZxrYdZSbgAAAA==
X-Change-ID: 20261212-i2c-aspeed-de591f462541
To: Ryan Chen <ryan_chen@aspeedtech.com>, 
 Benjamin Herrenschmidt <benh@kernel.crashing.org>, 
 Joel Stanley <joel@jms.id.au>, Andi Shyti <andi.shyti@kernel.org>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Billy Tsai <billy_tsai@aspeedtech.com>
Cc: Brendan Higgins <brendan.higgins@linux.dev>, 
 Tommy Huang <tommy_huang@aspeedtech.com>, linux-i2c@vger.kernel.org, 
 openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
 Felix Marti <felixmarti@microsoft.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797068000; l=1894;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=5ObxqpwmWhgvmXzftcfsjpaLtQdHpU9i7GFWr3c9G/I=;
 b=wQtUFdDYc7HxFPo256mEdjlnPdfquLgPwBB7oHNN0K1nD/lDzN5I2vFHfE3PHtLQry2cCpmVh
 t2WPfjxep59CYAKHcA/m1FH4bS6EBnsA0MUVLbt7WkP2FSqTsH7dsMR
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two bugs in drivers/i2c/busses/i2c-aspeed.c
(targeting i2c/i2c-fixes):

1. Clear bus->msgs, bus->msgs_index, bus->msgs_count, bus->master_state,
   and armed master command bits under bus->lock when
   wait_for_completion_timeout() expires so a racing IRQ on another CPU
   cannot dereference stack-allocated i2c_msg buffers after
   aspeed_i2c_master_xfer() returns -ETIMEDOUT, and allow
   ASPEED_I2C_MASTER_STOP to complete when bus->msgs is NULL.
2. Unregister the I2C adapter before disabling hardware, ack latched
   interrupts, synchronize/free the IRQ before asserting reset, check
   probe reset/IRQ errors, and quiesce controller registers on probe
   failure paths sharing bus->rst.

Tooling disclosure (Documentation/process/generated-content.rst):
GitHub Copilot (Claude Opus 5.5) was prompted to audit Aspeed I2C
timeout and controller unbind paths, draft fixes, and perform iterative
cold code reviews; all changes were reviewed and validated by the
author.

Validation:
- Compile-tested (GCC W=1 per-commit bisect and Clang W=1) on
  i2c/i2c-fixes.
- Regression-tested across NACK transfers, disable_irq()-induced
  timeouts, and repeated sysfs unbind/bind cycles on 1e78a080.i2c under
  2-SMP qemu-system-arm (-M ast2600-evb, CONFIG_PROVE_LOCKING=y; no
  physical AST2400/AST2500/AST2600 silicon attached).

Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
Felix Marti (2):
      i2c: aspeed: clear bus->msgs under lock on transfer timeout
      i2c: aspeed: unregister adapter and free IRQ before asserting reset

 drivers/i2c/busses/i2c-aspeed.c | 120 ++++++++++++++++++++++++++++++----------
 1 file changed, 92 insertions(+), 28 deletions(-)
---
base-commit: 05095bfe7562ed171e2b1154139dd70f3f63117f
change-id: 20261212-i2c-aspeed-de591f462541

Best regards,
--  
Felix Marti <felixmarti@microsoft.com>



