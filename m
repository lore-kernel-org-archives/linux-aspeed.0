Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EEC606A31A
	for <linux-aspeed@archiver.kernel.org>; Tue, 22 Dec 2026 02:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=baFUjQCC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtfTs4lvxz3bdW;
	Tue, 22 Dec 2026 13:39:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::829"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797816063;
	cv=none; b=AmTCCX/HpEQGQNpM4mqmAta2SmqLdNtCGugUW/U5WxI7tyEH824VCLOzEJLQiM+zuSn1w1rJ4RaEbjaHtKLunMwy47Lzwx+hfJ5+HmYoIQeppNwM7gkD2PB+ZqyoUBRp8mvxQOUMsOMfO+bXBNj0CdfHGsZ11cr9nhC+vGBQ4EjrrI7/cnz2q1rAIv+YqqmQyP3s3SIig7YmDO+KXYkIlxfOWc5nvrHCpVXdFAEajmAEXe+L+Ma8pIsd1p62qwX6SXWayyourm+oX9J2niRC3TTegNs1dbTpsVZpqp7XmflfkfbaL2Hhi4e5Gc7wAQyrckNLyqNKyMvA6hzKi3G3uw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797816063; c=relaxed/relaxed;
	bh=+2wItnhYH42VvpundlrN5gZqpqRgqKJYe1L2qXJ3bhM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Tc11FUTb/Y5WZtv99TlS4HvxvNDcXX9HSxbxxPgGn4Wnm6uXvDFiQ8hMT+je0bcp2WUVw35v7qlS7cK0jo5Fuy5yd3CzZ8UUUW7pxeqvlf5MHBPO3oDBYUOipdWxelERKlIIHHE/8+2mmZ3DiBp/s381EwlTyaT3oSXiTqej5Ph2SZda6C5r03Ih6xsLgOFJbDWJYWdsekCqraAJ5DHXBBNzWTgS+MOor25unxcBT1oJyJlL54zaWdpYFwPAb4jXKVQ4tP675Ix0j3ZRg2CPSOzWGsLGZ2NqUW/dTJckQTlTSFfg8WHPMskohToFHUJaze0vbFrbllk8BWYH0iXmLw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=baFUjQCC; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::829; helo=mail-qt1-x829.google.com; envelope-from=gyf161023@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=baFUjQCC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::829; helo=mail-qt1-x829.google.com; envelope-from=gyf161023@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-qt1-x829.google.com (mail-qt1-x829.google.com [IPv6:2607:f8b0:4864:20::829])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jt0nn51y8z2ySJ
	for <linux-aspeed@lists.ozlabs.org>; Mon, 21 Dec 2026 12:21:01 +1100 (AEDT)
Received: by mail-qt1-x829.google.com with SMTP id d75a77b69052e-5601f4d41eeso29336311cf.1
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 17:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816059; x=1798420859; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+2wItnhYH42VvpundlrN5gZqpqRgqKJYe1L2qXJ3bhM=;
        b=baFUjQCC/frlxzCohqrE1v59y2t5aJAbZghIhbzi6y2DDv9XlEVwNcDyHfCVH/RQ9L
         SNdTxXcx2W2aPjINM2hZcO/uMu2vfmrFkMB2ClkEKX18K4KrCNEON0bHhp1OK2dsVTFq
         xeGfjeVnYZBeacwJeoLtkJUMzT72210YUaYmROVnrsZXYEuhDB1PuEhiT3fHC4uqECCB
         GMOzEs2UNPf/ix7RWNhzm7Z/013x51SVVgf4V+HhGYF8Pl0HhOgwZitgK1qfUm/mrxsw
         BwIpo2RJ/yO9ymoY+IwQDQin/1rdTS7T0LFfGMvJLISpxGD/i0zRHE+9hNQciSB2OUhs
         bEXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816059; x=1798420859;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2wItnhYH42VvpundlrN5gZqpqRgqKJYe1L2qXJ3bhM=;
        b=2ffdNMzKVTO1i0DfQYczf9meXtPb5JjhYMAFTCvIk79ZMItpW4XVCJpqhEK5ecoHyL
         lTE8h7PGLnpQpofQyX6AM7j9phv1mDdKZYrTeD/9iz/h9G9J/471KCIuCtprGBgKOCn2
         aJ2FzyDr9a8gV/kojclHwTYhOd7sImjgSCvIYtGKDKoYC7sgG7b2ZE51YL9bjbwJUbhu
         aNHeUE0csrPpnSnkWiHD5xk5eI/pAvL5a+8n62JzM2D7Z98gdG8BO1WomQO7fIEiHrGQ
         YootgH1OI3dwZggNEdvTNtUcyWOphiOE//Qvtswtqopceh2fYjWXdzCTnnLCwiCTovRG
         RNng==
X-Forwarded-Encrypted: i=1; AL+hErEASnwPVzQDmdhEdhEdPwUTm5F07P9JURCU1zZlnUWHTJLfD9Y1ZkFMPXXIyE7dDoMeqwEpk91I2P0tjsw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uENW+Jks4WfP3DpnBO97rcIdIZ7togABy6vWs2T4dal7ev7ZDso
	tPcBiUBx7F+5VRBtL1oJyDtI2ojJp5pjXbTbMnRUGM+1RURGfQ6b31pm
X-Gm-Gg: AZFdTZeLrgPDBEgqMZL1j/EZG6NAuJnqNFwRYCLkE01qNqg50tMpL4+KeMCGFGzy/zX
	3grphZYjNOdIPRYmY+tL41r7W1hTeRdvaioWPGAo6A5jXd37YRCd+4dukxikX7qiJhAlRSmsFwW
	Ajk4g3430vTYnj3mr/noo8nTM1b5tZYzGZrplu5//ZjJv2ciqrX+1pOaJlGFRIny5sOWRmYZO8t
	yvhf6ho84aSwn68Xv3SnQEBJeJiZeKs/jVQ//Lze6yGX524fR4SnaFSBjHRY2T2yIYMNVjyY4Ys
	NUX9NGqOpxCZJVuiVJGyCmJxUkyj6rswBdkOz4hO5ysMA22UDBL8TKa5D9T9Pa+lm3BTNsw5cxW
	xcaalZRSQkc66G5jkCp50GDTi2b0d1D/AQXWaDrff5+9d/hhyMm6y2jImLfjbP4hOztk/N7h6Ti
	D1oerji07e4MnNcgTJWc8fHMPJK5x9xVsjQ4KFdhQGAFZGI+U37tzZjcULa/54xRVa994zHwEnw
	0VPMl8P92GacGf9ISJq2BpceFybammob5iSMuduw6/SvDzpOKfwGbxCaBm2tCamD+hTASeMh/vG
	yKNMxzi6IikACnf57vC2EHot6wWvWtNFz0tLcjvSATer0czadNIxpVNCJqdu6X3HQXhQFJ0Jo8T
	oi1xRvmMbhTj4UULXcZoR5c+kA8k5+w==
X-Received: by 2002:a05:622a:512:b0:55e:e89:9f32 with SMTP id d75a77b69052e-56066a01896mr109311371cf.37.1797816058801;
        Sun, 20 Dec 2026 17:20:58 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606fb3b58fsm42628741cf.11.2026.12.20.17.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:20:58 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Eddie James <eajames@linux.ibm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
Cc: linux-media@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH] media: aspeed: Serialize resolution work with the v4l2 paths
Date: Mon, 21 Dec 2026 01:20:51 +0000
Message-ID: <20261221012052.21507-1-gyf161023@gmail.com>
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

aspeed_video_resolution_work() runs mode detection and starts frames
without any lock, racing with open(), S_INPUT, start_streaming() and
buf_queue(). Concurrent detections steal each other's results, and
concurrent frame starts can leak the BCD buffer. If stop_streaming()
runs between the worker's STREAMING test and start_frame, the engine
DMAs into a buffer already returned to vb2.

The worker cannot take video_lock, so add hw_lock nested inside it and
take it around mode detection, frame start and the STREAMING clear.

Found by static analysis.

Fixes: d2b4387f3bdf ("media: platform: Add Aspeed Video Engine driver")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Compile-tested only.

 drivers/media/platform/aspeed/aspeed-video.c | 27 +++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/aspeed/aspeed-video.c b/drivers/media/platform/aspeed/aspeed-video.c
index 95bb3b75d..32dbee9a0 100644
--- a/drivers/media/platform/aspeed/aspeed-video.c
+++ b/drivers/media/platform/aspeed/aspeed-video.c
@@ -287,6 +287,8 @@ struct aspeed_video_perf {
  *
  * version:		holds the version of aspeed SoC
  * res_work:		holds the delayed_work for res-detection if unlock
+ * hw_lock:		serializes mode detection and frame start between
+ *			res_work and the v4l2/vb2 paths
  * buffers:		holds the list of buffer queued from user
  * flags:		holds the state of video
  * sequence:		holds the last number of frame completed
@@ -323,6 +325,7 @@ struct aspeed_video {
 	struct vb2_queue queue;
 	struct video_device vdev;
 	struct mutex video_lock;	/* v4l2 and videobuf2 lock */
+	struct mutex hw_lock;
 
 	struct regmap *scu;
 	struct regmap *gfx;
@@ -1408,6 +1411,8 @@ static void aspeed_video_init_regs(struct aspeed_video *video)
 
 static void aspeed_video_start(struct aspeed_video *video)
 {
+	mutex_lock(&video->hw_lock);
+
 	aspeed_video_on(video);
 
 	aspeed_video_init_regs(video);
@@ -1417,6 +1422,8 @@ static void aspeed_video_start(struct aspeed_video *video)
 
 	/* Set timings since the device is being opened for the first time */
 	aspeed_video_update_timings(video, &video->detected_timings);
+
+	mutex_unlock(&video->hw_lock);
 }
 
 static void aspeed_video_stop(struct aspeed_video *video)
@@ -1546,6 +1553,8 @@ static int aspeed_video_set_input(struct file *file, void *fh, unsigned int i)
 		return -EINVAL;
 	}
 
+	mutex_lock(&video->hw_lock);
+
 	video->input = i;
 
 	if (video->version == 6) {
@@ -1565,6 +1574,8 @@ static int aspeed_video_set_input(struct file *file, void *fh, unsigned int i)
 	if (!video->v4l2_input_status)
 		aspeed_video_update_timings(video, &video->detected_timings);
 
+	mutex_unlock(&video->hw_lock);
+
 	return 0;
 }
 
@@ -1846,6 +1857,8 @@ static void aspeed_video_resolution_work(struct work_struct *work)
 	struct aspeed_video *video = container_of(dwork, struct aspeed_video,
 						  res_work);
 
+	mutex_lock(&video->hw_lock);
+
 	aspeed_video_on(video);
 
 	/* Exit early in case no clients remain */
@@ -1873,6 +1886,8 @@ static void aspeed_video_resolution_work(struct work_struct *work)
 	}
 
 done:
+	mutex_unlock(&video->hw_lock);
+
 	clear_bit(VIDEO_RES_CHANGE, &video->flags);
 	wake_up_interruptible_all(&video->wait);
 }
@@ -1966,9 +1981,10 @@ static int aspeed_video_start_streaming(struct vb2_queue *q,
 	video->perf.duration_max = 0;
 	video->perf.duration_min = 0xffffffff;
 
+	mutex_lock(&video->hw_lock);
 	aspeed_video_update_regs(video);
-
 	rc = aspeed_video_start_frame(video);
+	mutex_unlock(&video->hw_lock);
 	if (rc) {
 		aspeed_video_bufs_done(video, VB2_BUF_STATE_QUEUED);
 		return rc;
@@ -1983,7 +1999,9 @@ static void aspeed_video_stop_streaming(struct vb2_queue *q)
 	int rc;
 	struct aspeed_video *video = vb2_get_drv_priv(q);
 
+	mutex_lock(&video->hw_lock);
 	clear_bit(VIDEO_STREAMING, &video->flags);
+	mutex_unlock(&video->hw_lock);
 
 	rc = wait_event_timeout(video->wait,
 				!test_bit(VIDEO_FRAME_INPRG, &video->flags),
@@ -1995,11 +2013,15 @@ static void aspeed_video_stop_streaming(struct vb2_queue *q)
 		 * Need to force stop any DMA and try and get HW into a good
 		 * state for future calls to start streaming again.
 		 */
+		mutex_lock(&video->hw_lock);
+
 		aspeed_video_reset(video);
 
 		aspeed_video_init_regs(video);
 
 		aspeed_video_get_resolution(video);
+
+		mutex_unlock(&video->hw_lock);
 	}
 
 	aspeed_video_bufs_done(video, VB2_BUF_STATE_ERROR);
@@ -2018,9 +2040,11 @@ static void aspeed_video_buf_queue(struct vb2_buffer *vb)
 	list_add_tail(&avb->link, &video->buffers);
 	spin_unlock_irqrestore(&video->lock, flags);
 
+	mutex_lock(&video->hw_lock);
 	if (test_bit(VIDEO_STREAMING, &video->flags) &&
 	    !test_bit(VIDEO_FRAME_INPRG, &video->flags) && empty)
 		aspeed_video_start_frame(video);
+	mutex_unlock(&video->hw_lock);
 }
 
 static const struct vb2_ops aspeed_video_vb2_ops = {
@@ -2331,6 +2355,7 @@ static int aspeed_video_probe(struct platform_device *pdev)
 	video->dev = &pdev->dev;
 	spin_lock_init(&video->lock);
 	mutex_init(&video->video_lock);
+	mutex_init(&video->hw_lock);
 	init_waitqueue_head(&video->wait);
 	INIT_DELAYED_WORK(&video->res_work, aspeed_video_resolution_work);
 	INIT_LIST_HEAD(&video->buffers);
-- 
2.34.1


