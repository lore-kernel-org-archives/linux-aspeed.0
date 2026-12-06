Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00B2606A31F
	for <linux-aspeed@archiver.kernel.org>; Sun,  6 Dec 2026 22:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WutxQ4tK
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjKwd4Snfz2y7r;
	Mon, 07 Dec 2026 09:41:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::42b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796518570;
	cv=none; b=aJWYQ47YKITqwfVHuWzepqnoU+LG8sHo8VdTUb6Hs0wpWtS7kwilHuqDCcikHswwxvfWKcJwcpKxujNjec6NskJxkDhFwq7OvozRXtsDy2sZXtZaNW1u9l2ZNGpAZouK+/ojD7b+0Bmc/miVcmHTL5bOxWXVZZQ9lop5TDW26T5N4Ass2ulowFVM/1FagI/yYbOMXMkdls0leB0EheT/vj37SSMdBOl7BklKPsDucFut2nZ0kuZpEY8D4ZWlQydPAAPD9iDaj4BHDCbTLcQI/y3cI/WZZL7LrHZglHnsH6Cbm+kNjJWWz3RgodL2+iY/ozoZNbkc3aTguJb3nQXXGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796518570; c=relaxed/relaxed;
	bh=jrVxWffjNTHZmD9Ka3vmPKlGSpJacYJa5q3us2N7CkE=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=R3L5TIF3iMfHuAAxuxpeiActcvK3MKb2PnbyS2y21QkTkkwRGYMVMSwfDfBw9w0WEm0/cKO7Dka7EnhxpGo0Ct3WZ14J60rL7R3ovO1Q8w1aw7PMDU1jTt1TA5TF2LDY8O7I4mUaLi314ErEatf8bNtcRmFWUreuuuu9JtJgGpIf07GPRzyJSkZvQK4BmjRYcK4ed8XdqYpp2CBWdDTsaBCuxFtOrQZnW7c3VHCO3iBFZ1TV8z0CsrSO3l43UcFEB7a1sGSAIg1HyuGknIy2y/TTtmZMDV4J4UEMeHI3jPzW6088KjQ69Kq5f0NCOyfjNrI3JWx6pTkHg6eHYb7qOA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WutxQ4tK; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::42b; helo=mail-pf1-x42b.google.com; envelope-from=takano32@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WutxQ4tK;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::42b; helo=mail-pf1-x42b.google.com; envelope-from=takano32@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42b.google.com (mail-pf1-x42b.google.com [IPv6:2607:f8b0:4864:20::42b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhmy15WTxz2y8m
	for <linux-aspeed@lists.ozlabs.org>; Sun, 06 Dec 2026 11:56:08 +1100 (AEDT)
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8dff56e9033so253395b3a.0
        for <linux-aspeed@lists.ozlabs.org>; Sat, 05 Dec 2026 16:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796518566; x=1797123366; darn=lists.ozlabs.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jrVxWffjNTHZmD9Ka3vmPKlGSpJacYJa5q3us2N7CkE=;
        b=WutxQ4tKoIzaho6fHNUdm+ix4HtWbl3LetXYktBeAImXpfWQzRhGL7Q27Hj3QspAm0
         Ebm5pVZfmC6g9knaNrJEyajJMiGW3xt5yTA3wQNGiPDKpQGOyLvWdEPjDJCQ7obbEJdb
         IrxiwRk/NA+zJeJ1MnrE15LDSuMMjs1NC+WfaH1f3418KphaJ8QuPAaPl+VE+pQOJzcD
         9r1dFEhHq55FHl10UaxynoQdhOfKWxjIFfCGOXbMXcfWs7GjeomGSsOuRIuYLmC7vY9X
         gwcM7dsi98VJC2UBWRTwzhQovzLFC/1Ao/l2bsGN+hQxIG1IzHNDdrawCDmHWfWjVFy7
         YaLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796518566; x=1797123366;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jrVxWffjNTHZmD9Ka3vmPKlGSpJacYJa5q3us2N7CkE=;
        b=Akp6vW7EDB80oGk1QN/5OyVMZwRaTQ9t7HfVQpP0/JO2yBL60X9olZyIqMTDbtufPN
         fhb8z/DRoA0w1dZCd6Tygrrj3qXOmrWkAwzyfsVUXOTQnMiERw1+u4XnQ8nUk6qXPVR6
         aXDtN8ieMcRWgPhOPj9iA2snrdTfytMOuSCHUMgjEQJi68zAMyztN+3qc3xhn7s+uYYr
         O/4vAeHkyLATtulVmbWp2r6jM5/J57ORtIU22qF9T/TOcBW5lRuG/68TccPiE/6GnGOi
         fizKoeBvtTCU/JWdof4toltmbIjUyB+xcstXq+gPOPXGwOVG1I7xl7GPtV9w262jmn/p
         oNmg==
X-Forwarded-Encrypted: i=1; AL+hErF2rxI4lCpwPHfb48NnTH2808VzxJkuIdAlgZS95Z+Faq3ywviOQbjnuek8uOFdkW4nOgp2IImdJgs1vD8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFHB3S/Ur7PRlMtPeLhfXZWBpggf+g7d9jaI5bmIQ+Ywom+cDQu
	3tHkdQvYwUoZQjRhRxHQyGpkxh+UWlrzqqipPxZCclLFNQCbM8y8kIf5
X-Gm-Gg: AZFdTZfsGex2k7w3pToPNfKJ9pPn5s4gxH0BsoXNzdwEDbmO7I1c28aVCx26iKKbu7I
	UIFfhLpOfvq1CYqOw1EkQF8glIOicuiHvtDytWMH5p/5zkPV9hdh1yWDjQDQNbAGSqEWbT7gz8f
	WrCRAtI50bLFtJsLfBm8gtjTZO4aKV+a8ohpanpmoK09lfkV5wW+9QgXWobQVRrhxXTm0160ADO
	hW922ip6ru0diUHOv8U1wzxx/zBTiIwoccZYNHHbj+99w8IMliJKQW8/mgQBlnkncA7NuJpW9iw
	TnitIORFO1lO+YoMCf/3C8teqtMyg243ZvAmuJIsvYFZl0oZ9OIwd0Uf9ZLIEGlMymxP7QUmDKY
	FnSQXSdFFK81gBpfoZrkdeXfR2cV2sIXqZGETYynoJk1SmmvvFUJTpi/32fq5K+M6gMTeUugMxP
	uWCw62tf5uzPoD5uevzH7m2i2yccL49ZAivY1qqKh8IFTz7JNO+RJ7Sf40UHnX7nmmPseSzWD7B
	ZZLh56NiBOsdWyoNZchhiYt//z1eopEDlnjMEnP4ur1enQVPryKiTvipBST2VmvCDdHmgvCFcka
	w3kUvgocBKErtfnO2ycOK9wkKnoZYiipKLx8pDF9NKlW7eSVN+Lo5GAO1LjQwezpkDZCx4StrRF
	ZJhoXJetURkYL0cfN4b4oV2wcfPkL/44RK34pjA10OwmL
X-Received: by 2002:a17:90a:d607:b0:3b4:1220:36fa with SMTP id 98e67ed59e1d1-3b5e0567aa6mr6232221a91.5.1796518565971;
        Sat, 05 Dec 2026 16:56:05 -0800 (PST)
Received: from ip-10-0-133-213.us-west-2.compute.internal (ec2-3-42-157-84.us-west-2.compute.amazonaws.com. [3.42.157.84])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b616502ab2sm3118979a91.0.2026.12.05.16.56.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:56:05 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: Joe Wang <joe_wang@aspeedtech.com>
Cc: Neal Liu <neal_liu@aspeedtech.com>, Neill Kapron <nkapron@google.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
 Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>,
 linux-aspeed@lists.ozlabs.org, linux-usb@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 TAKANO Mitsuhiro <takano32@gmail.com>
Subject: Re: [PATCH] usb: gadget: aspeed_udc: validate pointers before
 dereferencing in ast_udc_ep_enable()
Date: Sun, 06 Dec 2026 00:56:04 +0000
Message-Id: <179651856449.2285.12959616748149535994@gmail.com>
In-Reply-To: <20261203072647.3026031-1-joe_wang@aspeedtech.com>
References:
 <20261128-b4-aspeed-udc-ep-enable-null-v1-1-26e41e0cd96b@gmail.com>
 <20261203072647.3026031-1-joe_wang@aspeedtech.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Joe,

Thanks for checking and explaining the usb_ep_enable() guarantee in
udc/core.c. That makes sense -- please drop this patch.

Thanks,
Mitsuhiro

