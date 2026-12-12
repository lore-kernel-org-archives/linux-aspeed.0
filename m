Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A676606A31D
	for <linux-aspeed@archiver.kernel.org>; Sun, 13 Dec 2026 22:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=dH+tZI4I
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jndk02qSKz3c1L;
	Mon, 14 Dec 2026 09:47:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.205.221.190
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797064825;
	cv=none; b=W2a5Olwdri3R2fFx5UWUvydTfQFHOYRMR/tgLmQHkreaIoFJSVkq5BnHJFuINEFhiNnbKxw4/gYhz2dclaWMdC4RTdX37ljD5CS+J5YD0Au5UYhmyQTRR0RsWAAZ6RsEQKRoTfdKGoCOMlaUW7TdsolWtaB6b2ZRNxa+qBVdUMzZgQaUvx2+zScOy6IzZW6/ptUW+8dieiJtuhGjIQ4mKU9y4cgyZRLtTNhQp+QCDVTdinKBsNxN92iCxrkiV5gz+ff63Ia0Z9V5QvS+pwdKWvmC6Yg6Wn21Ha46VjxHNBWXIP444iwFbXkN9JfZ4wIEBYL7vsIU5KucccFjQj1wNg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797064825; c=relaxed/relaxed;
	bh=W+JLi1fWLNvl71ejTuD7bt03j1gj/sp79PCiOozxUCk=;
	h=Message-ID:From:To:Cc:Subject:Date:MIME-Version; b=j8HVQR4zlMyYpX2lxKh+8MV6H9CxEljpoPBteGmY7XVW9anZgdji7YWZOS4KWZmpBKonAVRD391PW6NsdUdLz6Efy3iVsOhGnQ1t6jqank4nTMznI3V7bYg91mq6cgGL554QqW0bdSdbOwCEQGB1W8r5vNwlryT4Dv6jgU0ryltyeTJe7zec3zyYeM1IjRsQeLV6GarVB72Eib9lL2bS5hnLt3RUXEgYAktnW3Ih546Ny8NHZ1r9UT9r5lsZMq1jxpGk8H9RrFBe5/4RzL8813yQwo9uz3MIoT7vPL7FCa8u3dEvRTIdK9ZD6wdXgwXolUf8snQNMoJmjofNUEJJSw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=foxmail.com; dkim=pass (1024-bit key; unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=dH+tZI4I; dkim-atps=neutral; spf=pass (client-ip=203.205.221.190; helo=out203-205-221-190.mail.qq.com; envelope-from=chenglingfei@foxmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=foxmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=dH+tZI4I;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=foxmail.com (client-ip=203.205.221.190; helo=out203-205-221-190.mail.qq.com; envelope-from=chenglingfei@foxmail.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 130 seconds by postgrey-1.37 at boromir; Sat, 12 Dec 2026 19:40:19 AEDT
Received: from out203-205-221-190.mail.qq.com (out203-205-221-190.mail.qq.com [203.205.221.190])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmfyq466kz3bcr
	for <linux-aspeed@lists.ozlabs.org>; Sat, 12 Dec 2026 19:40:18 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797064816;
	bh=W+JLi1fWLNvl71ejTuD7bt03j1gj/sp79PCiOozxUCk=;
	h=From:To:Cc:Subject:Date;
	b=dH+tZI4IrzlGQRCDdRXKJbqOiEnP4Ce0QU4BAfFb0GU/u/N8t/uZzip+t6oybBJ/R
	 WV4rWo2C0XpX9gkfMKz0ndhiHOd+rlEyxs8iGjbiTOwIYU7FvV53eZI3wnztR0ZNZC
	 Lb7grCOj9xGlH71liHtwVqPtPBVv9D3Zz/fMGGO0=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 92521CE4; Sat, 12 Dec 2026 16:36:37 +0800
X-QQ-mid: xmsmtpt1797064597tjc93y67g
Message-ID: <tencent_E0C0A2744C4441B061783EE3587ED420FD09@qq.com>
X-QQ-XMAILINFO: MZtEYADUG4AgzIvZUFpUiWrv7i2xokZQmjFmUFoIuWKbMwPU0UAj4kauvUQHur
	 X89CQuD7SYPf3VgByoxRIxWE2KQV5rwJ341FOaEDsajHSPpeG9bMFdoninmRPvApnHUEEeKehMo3
	 n95+vgWj5ZK/k2j+Y0c1YI8RVboKzQxHS8rdczuLYneYu9WMGDVVRYyHqoGArEVRgG8pIv7fpJJ5
	 5Sc7vDgoOSDf+lBE1JC/7vYi6SVc8Omv+cCkQVqjiAD+psjVmSyFV8NIk691htLVxjHnbCJU5U91
	 FMQGkUBgGIn9W8qyqTGvXK/iCNPDlPyTRZG+7CFIZdARLw9xyDeFuCaHJv8NzcMBBM3xAsEyMXi2
	 As/7qJRiohxKm740Tw5m/hXftrWQ+vpkBmZO5w/8aZn/x7GQolJVNmUbUgDmpx6o68+P/HarfDqg
	 X3w+ozdgl8XjuqBuNqzLfvFTdtRH/10XWV5zmw/RojYsvcoPxkpSxYJOC8zEGms/GTNGD9sc32L5
	 zXBiCHoeZuDaHl6ck6NVxeweGeOeP0nu72lRe/C6HKbEm19LlzIpkGELRp3VPUXqbbRymNSyFS/t
	 Xb3NW13EmsRwcP3Z6J17zJmP1SeHLfK9mnuj4ZIrEBbLYsWMF93s/ANcggDNV/uF7/tyrR9GIenm
	 qixj1TdNv7JoLc6lP+BZ6HIvVMLbxKedpnNE0Vbw6n4BIUbM1IGBGAaZoz+Xblbo8aOub66RVOIe
	 qve6YIMXhA6K0IA3I0hjCyPcApZZMQenBdWfQ8kgnKhYJmuOA+aNm+6gXLi6HaCqM7UTuyiT+L5v
	 dnvaZqMkT2VexorwVB94+MzyJTc4HA8Wu8iLPtcSu96yMKN/W/0ec8XE5Pnbqabtd8xQgY0oVO27
	 lo1u7Us0pl3aXr6HOfJbJpwDJf7oa1oPi8jVBv4RkEApHxYBuflZzvfVEG1i+7QHhUTwXYLZzFLV
	 UX31HiBRVc436qzyrYL6M4qpZNiDkO9Nsuigd48KKZjYdPD2z+cXLq+Rxj18QB5IXUBRkerq8feY
	 RGcxqoMMlDAeqIgQMyhtebICrf1L1DOzFdBJdnUVWpvpUgANr4yQO4mECFUMShEY4+OLuzmg==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Neal Liu <neal_liu@aspeedtech.com>,
	Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-aspeed@lists.ozlabs.org,
	linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH] usb: gadget: aspeed_udc: free IRQ before releasing the DMA buffer
Date: Sat, 12 Dec 2026 08:36:15 +0000
X-OQ-MSGID: <20261212083629.1113216-1-chenglingfei@foxmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ast_udc_remove() calls ast_udc_cleanup() before devres releases the
managed IRQ. As a result, an ep0 setup interrupt can cause
ast_udc_ep0_data_tx() to write to the shared endpoint DMA buffer
after it has been freed.

  BUG: KASAN: use-after-free in ast_udc_ep0_data_tx.constprop.0+0x37/0xc0 [aspeed_udc]
  Write of size 2
  Call Trace:
   <TASK>
   ...
   __asan_memcpy+0x3f/0x80
   ast_udc_ep0_data_tx.constprop.0+0x37/0xc0 [aspeed_udc]
   ast_udc_ep0_handle_setup+0x41b/0x4c0 [aspeed_udc]
   ...
   ast_udc_isr+0x2d9/0xa00 [aspeed_udc]
   ...
   __handle_irq_event_percpu+0x1a7/0x6c0
   handle_irq_event+0x65/0x100
   handle_edge_irq+0x235/0x4c0
   ...
   handle_irq_desc+0xb6/0x100
   generic_handle_irq+0x2b/0x40
   free_pre+0x98/0xc0 [l207_udc_env]
   kprobe_int3_handler+0x2ab/0x340
   ...
   do_int3+0x28/0xc0
   exc_int3+0x1bd/0x3c0
   asm_exc_int3+0x3e/0x80
  RIP: 0010:ast_udc_cleanup+0xcc/0x100 [aspeed_udc]
   ...
   ? ast_udc_cleanup+0xcc/0x100 [aspeed_udc]
   ast_udc_remove+0x8b/0xc0 [aspeed_udc]
   ...
   </TASK>

Call devm_free_irq() before ast_udc_cleanup() to unregister the handler
and wait for any running instance to finish before freeing the buffer.
Do the same if usb_add_gadget_udc() fails during probe.

Fixes: 055276c13205 ("usb: gadget: add Aspeed ast2600 udc driver")
Cc: stable@vger.kernel.org
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
Tested on Linux 7.4-rc6 (292ac9b693fa) under QEMU using a simulated
device and interrupt injection. KASAN reported the use-after-free in
all three runs with the unmodified driver.

With the patch applied, the test completed without the use-after-free.

 drivers/usb/gadget/udc/aspeed_udc.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/gadget/udc/aspeed_udc.c b/drivers/usb/gadget/udc/aspeed_udc.c
--- a/drivers/usb/gadget/udc/aspeed_udc.c
+++ b/drivers/usb/gadget/udc/aspeed_udc.c
@@ -1472,6 +1472,7 @@
 		return;
 	}
 
+	devm_free_irq(&pdev->dev, udc->irq, udc);
 	ast_udc_cleanup(pdev);
 }
 
@@ -1573,6 +1574,7 @@
 	rc = usb_add_gadget_udc(&pdev->dev, &udc->gadget);
 	if (rc) {
 		dev_err(&pdev->dev, "Failed to add gadget udc\n");
+		devm_free_irq(&pdev->dev, udc->irq, udc);
 		goto err_cleanup;
 	}
 


