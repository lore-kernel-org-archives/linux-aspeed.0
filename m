Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDD2606A31A
	for <linux-aspeed@archiver.kernel.org>; Sat, 26 Dec 2026 04:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dWOGAiD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx8Jh00HNz30VQ;
	Sat, 26 Dec 2026 15:10:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1330"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798205686;
	cv=none; b=Xo19Kwy4MM1Zo5bzRYYZTSOxKFwtC0zfycJoJshRQZ22oMRQO3mEk+U7YjrXTy0fJNHBVT+gkZx8myCSwEL+qvpcnHv9EjoNM9r5lJsf3NPXkmRDsXuAPvQBesw5NUAWzWglIvaSxKBFUUiEDbKN9aQMj35QFOjvvAsbrd5l6w1xwG4Ji4+5b+JL7VvKijnE6b7UA28pSFODb+/6KrSeaUIzJWOgInRqUGwi4viZ0ONSmPxwBH55ou3v+H3mqHdW4Y9FAamYMkzHUJLbiRhD61Fr1d8YTKHxyW9Eqe04CKtjjrRxJKRFGKq42t568HJQFfTB6FP/YVSCvW3DCCFT/w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798205686; c=relaxed/relaxed;
	bh=f3mi6loGYaT4U7dPD0YLP9W2z8Z8Ki7cSf4HORyr3QY=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=byMct05KuxMRVMoQy01mfeklpP3PzaWBbROHDaOJwUZkcNatyla6b6aM5y2lHS6TnhQ9IAd/GfOs5ar9CBpYQO5fU8Tw2sL8B4XH4an5t4ZOcyGDY3TsOrGW5Uw0s8Z1AL2a3uM/Gv89U9wsXaTmoXEa6QHzQqV2vhik1UrZ5IYNXZ3I/cba9AlPUWZLy/Yy4EQwjkUrR7cuJeshMeYB5jWNqfYMMblZ5Xf7v2xpYvoitYIrDMR/620hLlmYql6pnQPh1jX7KQDdqi+IVb1JLSO5LTHQMb61FWnIiU7cWtNbl0LuFRzpLL0j8G63i0ECzGfru0Krmxeyd8OyQZfMYA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dWOGAiD; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1330; helo=mail-dy1-x1330.google.com; envelope-from=congnt264@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dWOGAiD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1330; helo=mail-dy1-x1330.google.com; envelope-from=congnt264@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1330.google.com (mail-dy1-x1330.google.com [IPv6:2607:f8b0:4864:20::1330])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwmtY6fxzz2yDm
	for <linux-aspeed@lists.ozlabs.org>; Sat, 26 Dec 2026 00:34:45 +1100 (AEDT)
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-38ab58f2d41so8093941eec.0
        for <linux-aspeed@lists.ozlabs.org>; Fri, 25 Dec 2026 05:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798205682; x=1798810482; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f3mi6loGYaT4U7dPD0YLP9W2z8Z8Ki7cSf4HORyr3QY=;
        b=0dWOGAiDagVwj5UFUdov9VwD1M69GyE8rxSPPe/Gfkz8V71CzF02xSrMKcjDm5IvLR
         RWVax//VR3KsVD7w5mZLzxlYLkRGc1QO2bP+wrDLsUVIcG0nnSegr6va3u7vhOqMafFx
         +uNljkM1fGoYVM6wWSUNcwHl+Nxle3iLwz9jrOiF69b+4ylexTjNLEu1VXyGYvvk4mag
         kmrc9x4QpqZCtT6S039XMKrXJKgVQHyFpPOpF+wbG+75l2RqOoqlaWKmIUlIkRRj2eMR
         Qk6CURDx50nJag4Vra5q+kdxDk14jVm+0bUPiaTO5eRjeZlegiqEsDTn7OJDKswEgORX
         aAMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798205682; x=1798810482;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f3mi6loGYaT4U7dPD0YLP9W2z8Z8Ki7cSf4HORyr3QY=;
        b=e5pgUVtnONjfn9DnVJswFW5KzJkwxLpXbMfN634w2O7Wt3lOeUHCReOsUjtspB8ydY
         lQvGdGOSk+1Bie3CWdx7azahhA88ykH7KFvxZXfCFGX+DJqwA/mvmcFHMUzvjAAEPp9P
         lS+kHSUy/eZdsI2+76m+7psKKM4Bh5yeR8SZpd8VuaY2C3jwO5urDA0hIX4VRZpFWKT+
         NHu9D/nE/uSzRBRtgCVNzUVhRm0nuqQfd+IG67rXk2J7fYC5wNFaNmWeGwNrMsiJAswe
         MCHyUtJ5oz1XoL9dEkLu5nLKwlt2Nu7oUOmxTXoq9V5N2uMlvl6m5/j0cEPbQwDSK1JW
         XxUw==
X-Forwarded-Encrypted: i=1; AL+hErG3AIHS30A95dMOyPRpeTnJSCB1rIZmdxNpkL0Qeb4KozADQZ8R3CR/c0iTQgUuHee2BsuwdVoSasQ30ok=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFrYBibg24SGCCmblHGidpJlfTwWPJ2l2M1TVeOciLm7Bm+5wre
	IewDDzgdIawIymuzdNhuwZtGvCx9WxboKLGUg/+NHn6cKC92rBnc2cpN
X-Gm-Gg: AZFdTZdHkGMV9XeS3A/YF1WfKlM4xehghmeXmzjtp3o4dSpMLwNXTWeJLu2mOwzJ6Gz
	IEXyAN6vh1x1xP3H8UYtAOE3I2x8PRh6hg0P+44LbQKgs3fOqfyWH6td6tfFf9EJ08FSvFLgP+C
	zIa5jo5l8JC3qA2NGre7GgmlbI3YdnefObbgm/JZlksBLiHZOik1uakTLBHaKFVVNpf0gCZYVi/
	gyQDmVgYnHRAdDrmWUSgCXXBVdlbdpd2qHQWWhJqos7E9L7fsEwOlMHLFkzv9z7aScMN2abrDjv
	YEQLhH14Eup7yOyo0CjjU7e2hqzgSPgVjbsrwNucI9NQEuXad00NBTgrNedRBK7SVDGpSzTs0Fs
	qxZ7OOSE1+EreBp295igtNMbHv9ZCxdiZsHxrU8Mb6ZUzlc/2AD2Wk8dONZfemS26nmAPcaj7m0
	isY0kBX/ilYCHmfjIuBpjNCDUTT3LKgxRJVxeSTKzb68IQRx8fipYZgUhg3BvA7xnWC66T9xQm8
	GyaqjExRuhQGvguy3r1Z+Xpwb69X9a/orFX0wQJiXkLexJtpWpZoPtcORjNXi/55iqi6Zq2MRFT
	n9Ww/7Q1NOz3dI86A2VFuKmNW9OzXG1FiDKTzfIGxh/uDQ==
X-Received: by 2002:a05:7300:7301:b0:376:203e:7d7b with SMTP id 5a478bee46e88-38b181e9ac6mr15332066eec.2.1798205682425;
        Fri, 25 Dec 2026 05:34:42 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm58089787eec.4.2026.12.25.05.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 05:34:42 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Neal Liu <neal_liu@aspeedtech.com>,
	Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: gadget: aspeed_udc: cancel wake_work on remove
Date: Fri, 25 Dec 2026 20:34:36 +0700
Message-Id: <20261225133436.1077014-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ast_udc_wakeup() schedules udc->wake_work, which accesses device
registers under udc->lock. ast_udc_remove() frees the IRQ and calls
ast_udc_cleanup() without cancelling wake_work, leaving it able to run
after the clock is disabled and udc is freed.

Cancel udc->wake_work before ast_udc_cleanup() in ast_udc_remove().

Fixes: 055276c13205 ("usb: gadget: add Aspeed ast2600 udc driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/usb/gadget/udc/aspeed_udc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/gadget/udc/aspeed_udc.c b/drivers/usb/gadget/udc/aspeed_udc.c
index cb0da726e45c..dc55bea6ded9 100644
--- a/drivers/usb/gadget/udc/aspeed_udc.c
+++ b/drivers/usb/gadget/udc/aspeed_udc.c
@@ -1473,6 +1473,7 @@ static void ast_udc_remove(struct platform_device *pdev)
 	}
 
 	devm_free_irq(&pdev->dev, udc->irq, udc);
+	cancel_work_sync(&udc->wake_work);
 	ast_udc_cleanup(pdev);
 }
 
-- 
2.25.1


