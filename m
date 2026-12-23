Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC021606A687
	for <linux-aspeed@archiver.kernel.org>; Wed, 23 Dec 2026 02:05:21 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvFh02sR8z2y7p;
	Wed, 23 Dec 2026 13:05:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797991520;
	cv=none; b=gEWhkrkqeiANWxrLepHTLHus5OUnRph6sEKbJOAIuG8IIAsBruw22qVVkkHCAEJCnmwD+0tiTu5v+rXLaLJR+8wqbbO398N5/dQpW6vOXTZn/VH+y7YAbRyzso5gKZeogcLnAsoBuoptGC1h4a6z3LRR2c6LTOVsJMyoI4/EbcmNviUAaayDSeLfZAgJEiHR6CnU3XN8YLdd+fgQm3ZYfoSvIKP6JbklM9Z0rvlEcoNdfsLZBLqFqx3Vfv+Wso02F+4yoUs0ncf9NHy2BSwOdiXdnEbUxIArDNFzyNJ6bDl3u9QYuD0RdfZgA44m7eKxE2S74XnjDNUKVl5orEF2KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797991520; c=relaxed/relaxed;
	bh=A/DI/RM6SEfd6w4nW/J6vCHg26XRczMI9uWhQC/NYro=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:To:CC; b=K8dXuQoEuh6wjMu5C0EQ5iFIB28QjOvNN71Hl3pQN3KaV85uBUDGG6nz1xP+juEZpDYSrfolbiIBQ5DeiklHS8ZhH+lXuJSuTJNt+uxtKAEK49AlOX9HYroyjLRqNZcThsUUWaLgHU/m+VPNBe9zm5A82z6WkJ4EkvyjukNP/QGXNtpJj+aMz/Rs88m4/gSaScsf0czeqt8skKgY+bRCjN4XPTZsrh3ftpUSTbHGqdKhyQ3gSN6DXBvgRNYxsJ5wTW+5DBQ+2J+hbAMkc0kIENTNYf+n3MMgrJ5hT0cahy2jDCEewnZFZcr3Jp3MKSCXssb2wYMmpTZk9d5NPlXa+Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=jammy_huang@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=jammy_huang@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvFgz2vjFz2y70;
	Wed, 23 Dec 2026 13:05:19 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 23 Dec
 2026 10:05:02 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 23 Dec 2026 10:05:02 +0800
From: Jammy Huang <jammy_huang@aspeedtech.com>
Date: Wed, 23 Dec 2026 10:05:01 +0800
Subject: [PATCH] media: aspeed: Fix capture mode when only the refresh rate
 changes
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
Message-ID: <20261223-aspeed-video-refresh-rate-v1-1-ac67a616878a@aspeedtech.com>
X-B4-Tracking: v=1; b=H4sIAEwsK2sC/x2MsQqAMAwFf0UyG9CIHfwVcSj2qVlUEhGh+O8Wx
 +O4y+QwhdNQZTLc6nrsBdq6onmL+wrWVJikkdCKCEc/gcS3JhxsWAy+scULHHoJErqE2MxU+rN
 Yff73OL3vB0vdEFFrAAAA
X-Change-ID: 20261222-aspeed-video-refresh-rate-6526263dea0c
To: Eddie James <eajames@linux.ibm.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, "Billy
 Tsai" <billy_tsai@aspeedtech.com>
CC: <linux-media@vger.kernel.org>, <openbmc@lists.ozlabs.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-aspeed@lists.ozlabs.org>,
	Jammy Huang <jammy_huang@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797991502; l=2355;
 i=jammy_huang@aspeedtech.com; s=20251124; h=from:subject:message-id;
 bh=ykJyJM2BSwgPn6M4+UMDiNzCTbAYuWHHj5T21lWziCg=;
 b=WT4rQ9inp+HV+lIC9afmVnqtKjvxmTvSze/lPldTe2NlCZpc/iXkz1AzfG59NkLgDyHSlg2s7
 bL4Va4baH1vBgaF6+4uioxu6e/MWEqwT9huJ1XWACf9vYagxTDJCDr6
X-Developer-Key: i=jammy_huang@aspeedtech.com; a=ed25519;
 pk=E5YwijeJZZcuDR6srvwNlXrNHvLxwipUg3Mb/xxUF9o=
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aspeed_video_resolution_work() calls aspeed_video_init_regs(), which
resets VE_CTRL to its default and thereby clears VE_CTRL_DIRECT_FETCH.
The capture mode and the VE_TGS_* frame edges are only programmed again
by aspeed_video_set_resolution(), which runs when userspace calls
VIDIOC_S_DV_TIMINGS after a source change event.

If only the refresh rate changes, the frame size stays the same, no
source change event is sent and userspace has no reason to set the
timings again. The engine is then left in sync mode with stale frame
edges.

When the detected frame size matches the active one and a valid signal
is present, apply the detected timings again before restarting
streaming. The frame size is unchanged, so the format and the vb2
buffers are not affected, and size changes and signal loss are still
reported to userspace through the source change event.

Fixes: d2b4387f3bdf ("media: platform: Add Aspeed Video Engine driver")
Signed-off-by: Jammy Huang <jammy_huang@aspeedtech.com>
---
 drivers/media/platform/aspeed/aspeed-video.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/aspeed/aspeed-video.c b/drivers/media/platform/aspeed/aspeed-video.c
index 95bb3b75d2f..a6f5c0b7d7c 100644
--- a/drivers/media/platform/aspeed/aspeed-video.c
+++ b/drivers/media/platform/aspeed/aspeed-video.c
@@ -1867,9 +1867,18 @@ static void aspeed_video_resolution_work(struct work_struct *work)
 
 		v4l2_dbg(1, debug, &video->v4l2_dev, "fire source change event\n");
 		v4l2_event_queue(&video->vdev, &ev);
-	} else if (test_bit(VIDEO_STREAMING, &video->flags)) {
+	} else {
+		/*
+		 * Frame size is unchanged, but other timings (e.g. refresh rate)
+		 * may differ and aspeed_video_init_regs() has reset the capture
+		 * mode, so apply the detected timings again.
+		 */
+		if (!video->v4l2_input_status)
+			aspeed_video_update_timings(video, &video->detected_timings);
+
 		/* No resolution change so just restart streaming */
-		aspeed_video_start_frame(video);
+		if (test_bit(VIDEO_STREAMING, &video->flags))
+			aspeed_video_start_frame(video);
 	}
 
 done:

---
base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
change-id: 20261222-aspeed-video-refresh-rate-6526263dea0c

Best regards,
-- 
Jammy Huang <jammy_huang@aspeedtech.com>


