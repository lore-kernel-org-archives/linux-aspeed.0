Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BCD606A31D
	for <linux-aspeed@archiver.kernel.org>; Sun, 13 Dec 2026 22:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=hEhxtkz/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jndk66Rpzz3c2G;
	Mon, 14 Dec 2026 09:47:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797049470;
	cv=none; b=k6tFGIHypf+mGAS4Mg373NV55fshD6ucs+742t5I+DCSy9Gc+smneSA7q+Krr9Ai+fmCiv9UXmzxJVhuHk8SmM7CC0qmjCE8DHhcWfZIidz0Ez7+Vo9y07vBNHhApm3hse8cMkMX6OQkTyKwhOjnv5s2lnKqiUwSYR1BnaStch1dn94u9M7UKXMvYmIH/+Z4y0yoQOdIkAF1B/ZQVZ5jn8SeAFs6rzY8esRKT8/3tne7EWkm3cv2K/MqqvilkFrMz0zw6hGERO4DrHl4TAweuG82nIcHo0vfg81lL+zyv5DXAymrc4DHloj+H0twB2SLpK61dLXAkIQhaWywK5vRww==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797049470; c=relaxed/relaxed;
	bh=whKvd7oOqqWRp/vdw2W8DeIdSpv6rAVJK3uloaG7h0w=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Av9cfEnozsVzo1GXf0sMkaDU3xQ1thKfN1UUdUsEuAU1fS4a2VkvgIPJ0zDLv3nZnaXq94tjRqYxBpmAzCh7zkjqvFDHGHQlgsI3+Q4Svf/zf5Fi+52+SrR4DPRCna5/c4IBwCXQYuMyzg4vwGIwW/yuyZt/bjbxyEFe0kvsZXCgix7yhZZqSyc/CvDIfnPt2k8Sgv/AaGzeorzmjnIu4SrdyrqoyK/BiDDvtd8tPYvAQk9kAWRRQupaNno3QBO1xtbiXTq3EVU9h8mrwhxVyY4SI2pmCSc0ez8S4le0hXxu+HzXx6kVnzayMXRv0LvTpbY4LSZ4VKniFodA/X3Fqg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn; dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=hEhxtkz/; dkim-atps=neutral; spf=pass (client-ip=45.254.49.198; helo=mail-m49198.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org) smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=hEhxtkz/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=stu.pku.edu.cn (client-ip=45.254.49.198; helo=mail-m49198.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org)
X-Greylist: delayed 305 seconds by postgrey-1.37 at boromir; Sat, 12 Dec 2026 15:24:27 AEDT
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmYHb2zQ3z3bQm
	for <linux-aspeed@lists.ozlabs.org>; Sat, 12 Dec 2026 15:24:26 +1100 (AEDT)
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a9ddd9a;
	Sat, 12 Dec 2026 12:19:17 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: linux-hwmon@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org
Cc: linux@roeck-us.net,
	joel@jms.id.au,
	andrew@codeconstruct.com.au,
	ryan_chen@aspeedtech.com,
	billy_tsai@aspeedtech.com,
	c_mykolak@mellanox.com,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] hwmon: (aspeed-pwm-tacho) init cooling device before publishing
Date: Sat, 12 Dec 2026 12:19:15 +0800
Message-ID: <20261212041915.2913945-1-yuanfuxie@stu.pku.edu.cn>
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
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2687a064b03a1kunm154ff7d010234a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSBlOVhgaT0pCGBlCSU8fTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=hEhxtkz/vbbQmJn1E8tAp5pmUMiwGE+QU2tkyg4DtH5wIvdnyQ5ld+tG544z41FBWe5wsBWhezWR1bxYKxGkL127IZsjJvC6nqc5lHFTupXuK66q2KBMXYPfuVbQy7Wjk6ZoFXhauxlmUM3r7l8YHIBS71Bdrb9ATRMNhydiR1E=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=whKvd7oOqqWRp/vdw2W8DeIdSpv6rAVJK3uloaG7h0w=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aspeed_create_pwm_cooling() publishes the cooling device to the thermal
core with devm_thermal_of_child_cooling_device_register() before assigning
cdev->priv and cdev->pwm_port.  The registration reaches
thermal_cooling_device_add() and completes device_add(), so
/sys/class/thermal/cooling_deviceN/cur_state becomes writable while
cdev->priv is still NULL: cdev is a zeroed devm allocation
(devm_kzalloc_obj) and no other assignment writes cdev->priv.  A write
to cur_state in that window reaches aspeed_pwm_cz_set_cur_state(), which
dereferences cdev->priv to store the fan control value and crashes:

  BUG: KASAN: null-ptr-deref in aspeed_pwm_cz_set_cur_state+0x8b/0xd0
  Write of size 1 at addr 000000000000004e by task sh/81

  Call Trace:
   aspeed_pwm_cz_set_cur_state+0x8b/0xd0 [aspeed_pwm_tacho]
   cur_state_store+0xe1/0x140
   kernfs_fop_write_iter+0x1f3/0x2b0
   vfs_write+0x5fd/0x7d0
   ksys_write+0xc9/0x160

The 0x4e offset matches offsetof(struct aspeed_pwm_tacho_data,
pwm_port_fan_ctrl), i.e. NULL + offset of the array indexed through the
uninitialized priv pointer.

Move the two assignments ahead of the registration call.  They depend
only on the function arguments, not on the registration result, and no
failure path between them needs to undo them, so this only removes the
window without changing any other behavior.

Fixes: f198907d2ff6 ("hwmon: (aspeed-pwm-tacho) cooling device support.")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on Linux 7.4-rc6 (292ac9b693fa, KASAN): with the unmodified
driver, a write to cur_state during the probe window crashed in 3/3
runs with the null-ptr-deref above; with this patch applied, the same
trigger succeeded in 2/2 runs and no splat appeared.  The window is a
few instructions of driver code on real hardware, so in the reproducer
it was widened to 1000 ms with a kretprobe module on
devm_thermal_of_child_cooling_device_register() and the device was
injected through a device tree stub; the target driver itself was
never modified.  The patch also applies cleanly to torvalds/master
b83b037f934e and to the mirror master e844957d (no runtime test
there).  A reproducer is available on request.

 drivers/hwmon/aspeed-pwm-tacho.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/hwmon/aspeed-pwm-tacho.c b/drivers/hwmon/aspeed-pwm-tacho.c
index 9e64b3d5a787..4b3ccab0cd87 100644
--- a/drivers/hwmon/aspeed-pwm-tacho.c
+++ b/drivers/hwmon/aspeed-pwm-tacho.c
@@ -841,15 +841,15 @@ static int aspeed_create_pwm_cooling(struct device *dev,
 	}
 	snprintf(cdev->name, MAX_CDEV_NAME_LEN, "%pOFn%d", child, pwm_port);
 
+	cdev->priv = priv;
+	cdev->pwm_port = pwm_port;
+
 	cdev->tcdev = devm_thermal_of_child_cooling_device_register(dev, child,
 								    cdev->name, cdev,
 								    &aspeed_pwm_cool_ops);
 	if (IS_ERR(cdev->tcdev))
 		return PTR_ERR(cdev->tcdev);
 
-	cdev->priv = priv;
-	cdev->pwm_port = pwm_port;
-
 	priv->cdev[pwm_port] = cdev;
 
 	return 0;
-- 
2.43.0


