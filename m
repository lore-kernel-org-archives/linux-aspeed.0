Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0166606A31A
	for <linux-aspeed@archiver.kernel.org>; Sun, 13 Dec 2026 01:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=1l1IiJ9x
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn4n415bQz30Vr;
	Sun, 13 Dec 2026 12:03:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797123800;
	cv=none; b=OrFJoWTNQX9GZhbpOgJgrIXfE9XSZCOngCequMo3D7g0dTa0WVMxe9Du2zr9OSHWpyzS9RnHOJHKBWHdlxXEx6R4CH2lVUtQg0i0Rc+2v/+V8NRxc4g4hlnSUOK84h1nVHfrd5lG4Yz9CCDAtBvhtpkLCOHROTydMEem24iwXPJpFtXbm8QgbONwjsQI8/phbvkfZrpPDM4YCZuVgSAlGpmaS9Wbz4gilUicKE/n9I1c0yzen07VCkSK1JGAT2SFQBY3so+4Ys8hMuTbgoU8zqaUgO9x/0ke86l0JhNRjQrVCQLMA2Fho5SAcCJjI/vuikdhd4HripXAKdu+hklf4g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797123800; c=relaxed/relaxed;
	bh=07lOWLTbHgMNamA0eJ/A7pjgAP7ePLc7gYht0kGtu2o=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=oL2y+s8iwFA2ShWDIqn+2XhguR8fSpG0RsuxHanEy2/OvyjzkphPMfjRSmTOlRPxpLNFXqos2sMys7PaGL1avf776VJRUi9PfoAuYLNhTU6cyjTagvfbWQCZ9Zawpu4N2U6fS8XqdxY5OFaw1txrvf4YWOISmKs6dUMIzzRtLyxmLyK4/AOavgrCEv2qkmKlPI4Gan30C1QVZ4HCJkWT59GVGFCQVmrNiT2VOvwVDDRecADV1UzTufsXov8TK3DnRnfjXnWVgTw+/95CHrPe5cThjqMOcN4XMVswY+cBiwDvP1jj+BFux7VmdPmNTdOpaMku8MDZi9LdWmw/xZC+sQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=1l1IiJ9x; dkim-atps=neutral; spf=pass (client-ip=209.85.214.177; helo=mail-pl1-f177.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=1l1IiJ9x;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.214.177; helo=mail-pl1-f177.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn4my2x47z30B0
	for <linux-aspeed@lists.ozlabs.org>; Sun, 13 Dec 2026 12:03:14 +1100 (AEDT)
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f47a86637fso10618255ad.1
        for <linux-aspeed@lists.ozlabs.org>; Sat, 12 Dec 2026 17:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123791; x=1797728591; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07lOWLTbHgMNamA0eJ/A7pjgAP7ePLc7gYht0kGtu2o=;
        b=1l1IiJ9xjFkHY16+jY9U2KUM2Yd4/GO/hu3uCa9B7+av0T32PiTsQX+cQBdE+Fme9E
         A9IjMSs36+012UDSb2ic9jqS+i2XtOCN7wCmkT3m4FsWhxtTifRNo4mxmM+qdgxZkVxd
         AoGaK7DCdCQh+ySAuC8gK/Z/tvEz+z57HqqIo+mUneO41tNu74KYI02mlPlM8G+HNi0f
         q/4XSLQdRumveGvOZMHdpq/5EYuf5rZlj/LXTithJdYkX3KJpPsjorD+PJFC2oW4GsUt
         nRY9ogudOcW6OOjG/piw5mcSH6QU5ito2W8onjp3fXINC2sbFjJcoMaWyc/+HGnnFfu8
         bNeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123791; x=1797728591;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=07lOWLTbHgMNamA0eJ/A7pjgAP7ePLc7gYht0kGtu2o=;
        b=sZH9xKjiSPYYorZDJQNVgshiUY4KFeDp1fzKSO/z2XM+lMBxT62OnRhQZKrCFS5HTe
         Jybw6CEtrlePG8yc7U2iDU+EyWod5iKzzSzx2JZ2ZC0tykmKJC+hU67zSfYe0562QbIz
         a/BgUZiORDSGTJi8lkTYRWlbU1jvmL7SzJSi5mCEeTRUPX1clYNwwCKAJLsyjLEhwLyU
         NlbuMWHKUiE53iKfA3ov6u93MdSSEJ1Ru5w1K+0PV5aYVjFhl+zi931THX/yeyI9Jqt0
         MAKo7VTbAvY23sqzG7hLbHl/tuhma9G3sJ5VLWaySzN4I+maEBiBLN6PzVJmTPpWJ1Vc
         GFrg==
X-Forwarded-Encrypted: i=1; AL+hErGw+hopBeYLJNCgvzHFs9L+LVXMDd56pRVrNYTjrgLqC9s61WNGlT1kewjf+J+zYKYVxqfXPr4EnnqqcHQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEfl5ZHcMtdRVtJX41+z12cEDepd1dkbHyxFPmRfncPE+F76G7Z
	rqyAzPBVkVD9JRBoeUPZIJIoNghmmwlFTvHRZnUpYUxk09Ixbb4LcOkApBTwndgbDQY=
X-Gm-Gg: AZFdTZeVB0gmEqCW65pY8nW5b5k7U0Y3wOzzAujYq19bk3n3KzNxpJjveErP3bn0Xmz
	KYx8mzj+BBjKmN+IpUD7uScI11gVN4CyxJ1bYAHz91R6hx4OIFemmvtM1N+JZ0R2dp1F2NrVT/Z
	dzJRPFp1sf3xrUkI5vRIazaQ4Ue8Im6flsGnCGBdYx1nffY6gQ8WPAbFhqMOFT0eS2WVcRkrtAs
	ce/PjldwKYHK2lCeu2UCYg+tGTXb1dIqFxzqAe0mHHqLJUErP5lbnVb9Vsyy4ioOn8pOukqjSQE
	lCTyXohwjb9cEGSvsjF+1fzgY1DsT+Cmb/q9dLeOA377wo+0a1NCLF8Eqopdu2aaT4xoH+TS8E8
	0bxI3rCWkz5v5t1ril8Z5FXd5o54OKJtXSC61GGQfGlOUd92lyUpGpn7fyL+svgCme3kzGI5Ea0
	R+0/LQ58BKN/53llwZ/v97YASs9YHQzq48NQYw04gXNvIKKgx+uPv0aLoi5EFY+n7SUWI7hrCwk
	jG4dXpKRQN5dxYOXGGRsFrNTo0uSdFZdySfqiCGMSUPgkcbOecHVKlPBPeqUEWF/WBUrAixrOnB
	QvM6vkDEmnsnWxbeGJa5P9UHH4tSBtBX6LEA5GFfiYzW7stb6HDWzWIYLW94XZ1B6quo1nwckO7
	B8PtOvV/OCHnCpfA=
X-Received: by 2002:a17:902:f60b:b0:2f0:25ea:8fb9 with SMTP id d9443c01a7336-2f49f5797fcmr22760045ad.13.1797123791425;
        Sat, 12 Dec 2026 17:03:11 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f63sm9830005ad.12.2026.12.12.17.03.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:03:10 -0800 (PST)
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
Subject: [PATCH v2 5/5] ipmi: kcs_bmc_cdev_ipmi: Refcount state across open files on remove
Date: Sun, 13 Dec 2026 01:03:04 +0000
Message-ID: <4bc57c386d2d71ad98d7d5531a0df58c8eca8701.1796936388.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796936388.git.william@wkennington.com>
References: <cover.1796936388.git.william@wkennington.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kcs_bmc_ipmi_remove_device() calls misc_deregister() and immediately
frees priv and its buffers via devm_kfree(), even if userspace still
holds an open file descriptor. misc_deregister() does not wait for open
files, so subsequent read(), write(), poll(), ioctl(), or release()
calls use freed priv memory and a dangling kcs_bmc_device pointer.
kcs_bmc_ipmi_release() also calls kcs_bmc_ipmi_force_abort() without
priv->lock, racing with IRQ handling.

Move priv, its buffers, and miscdev.name off devres onto a struct kref
acquired in open() (serialized against misc_deregister() by misc_mtx)
and released in release(), add_device() error paths, and
remove_device(). Serialize open(), release(), and remove_device()
hardware teardown with a dedicated dev_mutex, and gate IRQ event
processing on priv->active under priv->lock so release() aborts under
priv->lock and remove_device() clears priv->active and priv->client.dev
under priv->lock before kcs_bmc_disable_device() releases exclusive
kcs_bmc->client ownership to peer clients such as kcs_bmc_serio. Mask
the device's IBF and OBE events under priv->lock before clearing
priv->active, so a level-triggered IBF interrupt cannot fire unserviced
between dropping priv->lock and kcs_bmc_disable_device(). On removal,
wake blocked readers and pollers, return -ENODEV from read(), write(),
and ioctl(), and report EPOLLHUP | EPOLLERR from poll().

Fixes: d4e7ac68f771 ("ipmi: kcs_bmc: Strip private client data from struct kcs_bmc")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc_cdev_ipmi.c | 180 ++++++++++++++++++++++----
 1 file changed, 153 insertions(+), 27 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c b/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
index b303d5929..2e1d3e574 100644
--- a/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
+++ b/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
@@ -8,6 +8,7 @@
 #include <linux/errno.h>
 #include <linux/io.h>
 #include <linux/ipmi_bmc.h>
+#include <linux/kref.h>
 #include <linux/list.h>
 #include <linux/miscdevice.h>
 #include <linux/module.h>
@@ -68,10 +69,12 @@ enum kcs_ipmi_errors {
 
 struct kcs_bmc_ipmi {
 	struct list_head entry;
+	struct kref refcount;
 
 	struct kcs_bmc_client client;
 
 	spinlock_t lock;
+	bool active;
 
 	enum kcs_ipmi_phases phase;
 	enum kcs_ipmi_errors error;
@@ -86,6 +89,11 @@ struct kcs_bmc_ipmi {
 	u8  *data_out;
 
 	struct mutex mutex;
+	/*
+	 * Serializes open/release/remove ownership changes; unlike @mutex,
+	 * never held across user copies.
+	 */
+	struct mutex dev_mutex;
 	u8 *kbuffer;
 
 	struct miscdevice miscdev;
@@ -268,6 +276,10 @@ static irqreturn_t kcs_bmc_ipmi_event(struct kcs_bmc_client *client)
 		return IRQ_NONE;
 
 	spin_lock(&priv->lock);
+	if (!priv->active) {
+		spin_unlock(&priv->lock);
+		return IRQ_NONE;
+	}
 
 	status = kcs_bmc_read_status(client->dev);
 	if (status & KCS_STATUS_IBF) {
@@ -290,16 +302,69 @@ static const struct kcs_bmc_client_ops kcs_bmc_ipmi_client_ops = {
 	.event = kcs_bmc_ipmi_event,
 };
 
+static void kcs_bmc_ipmi_free(struct kref *ref)
+{
+	struct kcs_bmc_ipmi *priv = container_of(ref, struct kcs_bmc_ipmi, refcount);
+
+	mutex_destroy(&priv->dev_mutex);
+	mutex_destroy(&priv->mutex);
+	kfree(priv->miscdev.name);
+	kfree(priv->kbuffer);
+	kfree(priv->data_out);
+	kfree(priv->data_in);
+	kfree(priv);
+}
+
 static inline struct kcs_bmc_ipmi *to_kcs_bmc(struct file *filp)
 {
 	return container_of(filp->private_data, struct kcs_bmc_ipmi, miscdev);
 }
 
+/*
+ * Stop servicing events for a device this client currently owns. Mask the
+ * device's events before clearing priv->active: once it is clear,
+ * kcs_bmc_ipmi_event() no longer reads IDR, so a level-triggered IBF
+ * interrupt left enabled until kcs_bmc_disable_device() would fire
+ * unserviced. The caller holds priv->lock.
+ */
+static void kcs_bmc_ipmi_deactivate(struct kcs_bmc_ipmi *priv)
+{
+	kcs_bmc_update_event_mask(priv->client.dev,
+				  KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE, 0);
+	priv->active = false;
+}
+
 static int kcs_bmc_ipmi_open(struct inode *inode, struct file *filp)
 {
 	struct kcs_bmc_ipmi *priv = to_kcs_bmc(filp);
+	int rc;
 
-	return kcs_bmc_enable_device(priv->client.dev, &priv->client);
+	/*
+	 * misc_open() holds misc_mtx across ->open(), which serializes against
+	 * misc_deregister() in kcs_bmc_ipmi_remove_device(). The base reference
+	 * is therefore still held and priv->client.dev is still set here.
+	 */
+	mutex_lock(&priv->dev_mutex);
+	if (priv->active) {
+		mutex_unlock(&priv->dev_mutex);
+		return -EBUSY;
+	}
+
+	spin_lock_irq(&priv->lock);
+	priv->active = true;
+	spin_unlock_irq(&priv->lock);
+
+	rc = kcs_bmc_enable_device(priv->client.dev, &priv->client);
+	if (rc) {
+		spin_lock_irq(&priv->lock);
+		priv->active = false;
+		spin_unlock_irq(&priv->lock);
+	} else {
+		kref_get(&priv->refcount);
+	}
+	mutex_unlock(&priv->dev_mutex);
+
+	return rc;
 }
 
 static __poll_t kcs_bmc_ipmi_poll(struct file *filp, poll_table *wait)
@@ -310,13 +375,26 @@ static __poll_t kcs_bmc_ipmi_poll(struct file *filp, poll_table *wait)
 	poll_wait(filp, &priv->queue, wait);
 
 	spin_lock_irq(&priv->lock);
-	if (priv->data_in_avail)
+	if (!priv->client.dev)
+		mask |= EPOLLHUP | EPOLLERR;
+	else if (priv->data_in_avail)
 		mask |= EPOLLIN;
 	spin_unlock_irq(&priv->lock);
 
 	return mask;
 }
 
+static bool kcs_bmc_ipmi_read_ready(struct kcs_bmc_ipmi *priv)
+{
+	bool ready;
+
+	spin_lock_irq(&priv->lock);
+	ready = priv->data_in_avail || !priv->client.dev;
+	spin_unlock_irq(&priv->lock);
+
+	return ready;
+}
+
 static ssize_t kcs_bmc_ipmi_read(struct file *filp, char __user *buf,
 			    size_t count, loff_t *ppos)
 {
@@ -325,13 +403,21 @@ static ssize_t kcs_bmc_ipmi_read(struct file *filp, char __user *buf,
 	size_t data_len;
 	ssize_t ret;
 
-	if (!(filp->f_flags & O_NONBLOCK))
-		wait_event_interruptible(priv->queue,
-					 priv->data_in_avail);
+	if (!(filp->f_flags & O_NONBLOCK)) {
+		ret = wait_event_interruptible(priv->queue,
+					       kcs_bmc_ipmi_read_ready(priv));
+		if (ret)
+			return ret;
+	}
 
 	mutex_lock(&priv->mutex);
 
 	spin_lock_irq(&priv->lock);
+	if (!priv->client.dev) {
+		spin_unlock_irq(&priv->lock);
+		ret = -ENODEV;
+		goto out_unlock;
+	}
 	data_avail = priv->data_in_avail;
 	if (data_avail) {
 		data_len = priv->data_in_idx;
@@ -345,14 +431,22 @@ static ssize_t kcs_bmc_ipmi_read(struct file *filp, char __user *buf,
 	}
 
 	if (count < data_len) {
-		pr_err("channel=%u with too large data : %zu\n",
-			priv->client.dev->channel, data_len);
+		u32 channel = 0;
 
 		spin_lock_irq(&priv->lock);
-		kcs_bmc_ipmi_force_abort(priv);
+		if (priv->client.dev) {
+			channel = priv->client.dev->channel;
+			kcs_bmc_ipmi_force_abort(priv);
+			ret = -EOVERFLOW;
+		} else {
+			ret = -ENODEV;
+		}
 		spin_unlock_irq(&priv->lock);
 
-		ret = -EOVERFLOW;
+		if (ret == -EOVERFLOW)
+			pr_err_ratelimited("channel=%u with too large data : %zu\n",
+					   channel, data_len);
+
 		goto out_unlock;
 	}
 
@@ -364,7 +458,9 @@ static ssize_t kcs_bmc_ipmi_read(struct file *filp, char __user *buf,
 	ret = data_len;
 
 	spin_lock_irq(&priv->lock);
-	if (priv->phase == KCS_PHASE_WRITE_DONE) {
+	if (!priv->client.dev) {
+		ret = -ENODEV;
+	} else if (priv->phase == KCS_PHASE_WRITE_DONE) {
 		priv->phase = KCS_PHASE_WAIT_READ;
 		priv->data_in_avail = false;
 		priv->data_in_idx = 0;
@@ -397,7 +493,9 @@ static ssize_t kcs_bmc_ipmi_write(struct file *filp, const char __user *buf,
 	}
 
 	spin_lock_irq(&priv->lock);
-	if (priv->phase == KCS_PHASE_WAIT_READ) {
+	if (!priv->client.dev) {
+		ret = -ENODEV;
+	} else if (priv->phase == KCS_PHASE_WAIT_READ) {
 		priv->phase = KCS_PHASE_READ;
 		priv->data_out_idx = 1;
 		priv->data_out_len = count;
@@ -422,6 +520,10 @@ static long kcs_bmc_ipmi_ioctl(struct file *filp, unsigned int cmd,
 	long ret = 0;
 
 	spin_lock_irq(&priv->lock);
+	if (!priv->client.dev) {
+		spin_unlock_irq(&priv->lock);
+		return -ENODEV;
+	}
 
 	switch (cmd) {
 	case IPMI_BMC_IOCTL_SET_SMS_ATN:
@@ -450,8 +552,17 @@ static int kcs_bmc_ipmi_release(struct inode *inode, struct file *filp)
 {
 	struct kcs_bmc_ipmi *priv = to_kcs_bmc(filp);
 
-	kcs_bmc_ipmi_force_abort(priv);
-	kcs_bmc_disable_device(priv->client.dev, &priv->client);
+	mutex_lock(&priv->dev_mutex);
+	if (priv->client.dev) {
+		spin_lock_irq(&priv->lock);
+		kcs_bmc_ipmi_deactivate(priv);
+		kcs_bmc_ipmi_force_abort(priv);
+		spin_unlock_irq(&priv->lock);
+		kcs_bmc_disable_device(priv->client.dev, &priv->client);
+	}
+	mutex_unlock(&priv->dev_mutex);
+
+	kref_put(&priv->refcount, kcs_bmc_ipmi_free);
 
 	return 0;
 }
@@ -474,33 +585,37 @@ static int kcs_bmc_ipmi_add_device(struct kcs_bmc_device *kcs_bmc)
 	struct kcs_bmc_ipmi *priv;
 	int rc;
 
-	priv = devm_kzalloc_obj(kcs_bmc->dev, *priv);
+	priv = kzalloc_obj(*priv);
 	if (!priv)
 		return -ENOMEM;
 
+	kref_init(&priv->refcount);
 	spin_lock_init(&priv->lock);
 	mutex_init(&priv->mutex);
+	mutex_init(&priv->dev_mutex);
 
 	init_waitqueue_head(&priv->queue);
 
 	priv->client.dev = kcs_bmc;
 	priv->client.ops = &kcs_bmc_ipmi_client_ops;
-	priv->data_in = devm_kmalloc(kcs_bmc->dev, KCS_MSG_BUFSIZ, GFP_KERNEL);
-	priv->data_out = devm_kmalloc(kcs_bmc->dev, KCS_MSG_BUFSIZ, GFP_KERNEL);
-	priv->kbuffer = devm_kmalloc(kcs_bmc->dev, KCS_MSG_BUFSIZ, GFP_KERNEL);
+	priv->data_in = kmalloc(KCS_MSG_BUFSIZ, GFP_KERNEL);
+	priv->data_out = kmalloc(KCS_MSG_BUFSIZ, GFP_KERNEL);
+	priv->kbuffer = kmalloc(KCS_MSG_BUFSIZ, GFP_KERNEL);
 
 	priv->miscdev.minor = MISC_DYNAMIC_MINOR;
-	priv->miscdev.name = devm_kasprintf(kcs_bmc->dev, GFP_KERNEL, "%s%u", DEVICE_NAME,
-					   kcs_bmc->channel);
-	if (!priv->data_in || !priv->data_out || !priv->kbuffer || !priv->miscdev.name)
-		return -EINVAL;
+	priv->miscdev.name = kasprintf(GFP_KERNEL, "%s%u", DEVICE_NAME,
+				       kcs_bmc->channel);
+	if (!priv->data_in || !priv->data_out || !priv->kbuffer || !priv->miscdev.name) {
+		rc = -ENOMEM;
+		goto err_put;
+	}
 
 	priv->miscdev.fops = &kcs_bmc_ipmi_fops;
 
 	rc = misc_register(&priv->miscdev);
 	if (rc) {
 		dev_err(kcs_bmc->dev, "Unable to register device: %d\n", rc);
-		return rc;
+		goto err_put;
 	}
 
 	spin_lock_irq(&kcs_bmc_ipmi_instances_lock);
@@ -510,6 +625,10 @@ static int kcs_bmc_ipmi_add_device(struct kcs_bmc_device *kcs_bmc)
 	dev_info(kcs_bmc->dev, "Initialised IPMI client for channel %d", kcs_bmc->channel);
 
 	return 0;
+
+err_put:
+	kref_put(&priv->refcount, kcs_bmc_ipmi_free);
+	return rc;
 }
 
 static int kcs_bmc_ipmi_remove_device(struct kcs_bmc_device *kcs_bmc)
@@ -530,11 +649,18 @@ static int kcs_bmc_ipmi_remove_device(struct kcs_bmc_device *kcs_bmc)
 		return -ENODEV;
 
 	misc_deregister(&priv->miscdev);
-	kcs_bmc_disable_device(priv->client.dev, &priv->client);
-	devm_kfree(kcs_bmc->dev, priv->kbuffer);
-	devm_kfree(kcs_bmc->dev, priv->data_out);
-	devm_kfree(kcs_bmc->dev, priv->data_in);
-	devm_kfree(kcs_bmc->dev, priv);
+
+	mutex_lock(&priv->dev_mutex);
+	spin_lock_irq(&priv->lock);
+	if (priv->active)
+		kcs_bmc_ipmi_deactivate(priv);
+	priv->client.dev = NULL;
+	spin_unlock_irq(&priv->lock);
+	kcs_bmc_disable_device(kcs_bmc, &priv->client);
+	mutex_unlock(&priv->dev_mutex);
+
+	wake_up_all(&priv->queue);
+	kref_put(&priv->refcount, kcs_bmc_ipmi_free);
 
 	return 0;
 }
-- 
2.56.1.987.g2ec0ab4260-goog


