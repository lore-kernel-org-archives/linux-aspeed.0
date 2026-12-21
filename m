Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21407606A691
	for <linux-aspeed@archiver.kernel.org>; Tue, 22 Dec 2026 02:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBJPaGzW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtff551ppz3bSw;
	Tue, 22 Dec 2026 13:46:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::730"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797870296;
	cv=none; b=VcWciRoR+ZKtNZ21tshN6JADx5qLvydpqN2ktcLuA9XpZJzEUExQgivHbIhH/eD/SyGdIWH5PyJImnCd+UecOxCPZbImbWhwWEvIpoE5lzmTeS4F0wdn3C6o5rwsw+RvWVvmAfprPevVM/Y+xJGeofQgcUmGq1izGTqaQgUuE8jh6A4cU2lLYXDHxEdmGZkWUvfkD6HILYHMsyw1xBHxtm+HJZTxBUKNrhi7u8VH/xZSD8lG8bTYdCQVgwS06nxabtt/rW89E8wT1SXiqDvjCiwyoYV3SsVGGQLVsR+4QlDAEhH3+2+U15LWP4xAm3ustHk91AQf2BpF/u1SQDKd2A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797870296; c=relaxed/relaxed;
	bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=X98SA7H2nVKhrxyeM5W5WDIewIx2t2LGRzFhrrXygLBpFSFjXh796/cxVVwze7ZEXZHs5jvY6ZvtNom0snBSRtkxQqNrXDtjm9GS9jI8s790NQIfKPmJUwtwYe8azeMh+vT0GO4gtQ0UgzZXCG7Jm1WU5ESlpnD80aC5LnWXGAalnGzwiEztjpZ5Xw0vIGIfVFua2JLFHN8Qfg8aDZaCemFmyOY2/WgdMZi3YUwVEha8TIjX7L0p2PJVFzw28C7PGBjkPewEsUyQ0LchnVOTpDCsq8GAJnXMAcnQvp6LrN+R9Zi0ZZ2kstYEnlNoeSuIMZIqVMLdPkZmEpAcHnN3AQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBJPaGzW; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::730; helo=mail-qk1-x730.google.com; envelope-from=gyf161023@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBJPaGzW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::730; helo=mail-qk1-x730.google.com; envelope-from=gyf161023@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-qk1-x730.google.com (mail-qk1-x730.google.com [IPv6:2607:f8b0:4864:20::730])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtNrk4dktz3btt
	for <linux-aspeed@lists.ozlabs.org>; Tue, 22 Dec 2026 03:24:54 +1100 (AEDT)
Received: by mail-qk1-x730.google.com with SMTP id af79cd13be357-94c649bfee7so315385785a.0
        for <linux-aspeed@lists.ozlabs.org>; Mon, 21 Dec 2026 08:24:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870292; x=1798475092; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=OBJPaGzWDJyREgNNn95XcI5ZDehVkDbXPEsA4VnthXnAwFwn5Uc1rGD9HheHKaZwow
         noy4IX9MfARXJFBqYug4G4jBmuiV+QZecjhYFT652U9lNVm6+IxI83uNkX8JddODiXUr
         U/kC8IntdFL7wqQvnaELi+0sOnlqa/usU5k5qkLsbrnQ1TuvBXFDSa0ncfPzi84zHA/R
         blE75nhQRMLrcpmE1fzG2Hq+OlnKyM3K8z1MlvQl8aitFNRDIHmocmyonBxowIzKX/Xy
         jy+gMPGTL9xVAf0JLpus0gxAxVkAAk/bFn2W43orRwl8p8nVhtgn67vsuVJr5jyLWaE7
         WQ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870292; x=1798475092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=eWjyXwY3OggBllynHGav+goSGNI3042INugyQG7fiPl51KSjqOfMha7Z42MMmuPUpU
         3iD7ixQPwYfvnfEknfqChYhupB0ccyEa0Em8U3cADyRX+kKt57Hh2rvGBgmm7W5dVvNr
         lTmsHQUvy+4Y2VsftHsD9B61H2jf7Zo6ueAKdTqROI+Bybt2liQ83rk/yZyWWmHaz4yZ
         pSzPVZCUZWR6ldAbo4etPeOzzzG0DEzz/8+XVmKENdI/bf+L+RRBH+GNpD4TAeyOLv1D
         AMlBuUPl+UD0beoMafMkw3CWTwbZ1ycWIoTLYowQE15WDl2QLS9SFtwjQUySNVHNkE59
         AonQ==
X-Forwarded-Encrypted: i=1; AL+hErF/mjiCt90zEFlrBrmaQFRFVrNVbgpG3sJNq4QoFTQWW3Ql53HaftPrrsAZfg08znoOC/KY/CjflfsaSIw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEAMkI4OklOlp8Q3dHkX5Qs3vYE2t4p1J7p2N+UTCToylHCJmDR
	r200Iw6VC+SRzJFxn8BnB7YHGy5N4QPPqiLPxGhLPGDe/zP7HeqwePjF
X-Gm-Gg: AZFdTZdFEzxw6EU16O/AbsQ9af7amLSVzcgb+4DdJ5APoRq2Kof8XKmr+jBw0WPc8nC
	/SHSUer078kbOgbV3jkOGMH6mTDYbaPjpCLB0Gn6VQp+eO2l+K/7S1nb6h1PZ6XtVyvGgNOtvRv
	FRnMnN8FsRRwzfpwEVfOOimwilpIuDv2AWTB0EYcD//Z12VEaSQ/cUG60p00J5VjuCiU2+4Rrbs
	DWLEgM7ewBgeLtu+/4MDZfkmq7E6kpgTQCYbK52ZqazG4CMAH6fsPn5cYsBFLDsIj03T9oR1OcQ
	obdEbtq++Sl/qDLtPKKtnimKhVwO+DYayikgqBoRM+ch7dBjyehFSubnc4tl0wUl3fywrB1/Uhu
	btaFqFKhKSAC5nlgGWv39tr8SC9D4yzVXj3K4V/RGOfambEzNE/HsnDbIldH4JD1+l/zUDAknnj
	+psxyLZo4GuUS8sdK2IeqidlBjVfhQlFjxbPEOcXJm5s8q44Q6G6Q9XUSMMbE8REi19HQ0bMLVd
	7v5cW66daurEq7sD+MPqHg5xUy5970QvwB1MNTMj2a/fInLBIJSzYf2dblVVTMkWaHfhRQbkPuk
	IQvdC8scOczDNVp1B0qjWvPdTPU3EYhd+QJgBksdH99MZ8C98qLeF+kyrcbQYQfRxB6eRL/cTMa
	e/9ndMPSLVnDTN2l4VxOBUGjm+K8pMQ==
X-Received: by 2002:a05:620a:4004:b0:954:2a97:922d with SMTP id af79cd13be357-9542a9798admr649953585a.3.1797870291563;
        Mon, 21 Dec 2026 08:24:51 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951e01ce79csm590924785a.42.2026.12.21.08.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:24:51 -0800 (PST)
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
	linux-aspeed@lists.ozlabs.org
Subject: Re: [PATCH] media: aspeed: Serialize resolution work with the v4l2 paths
Date: Mon, 21 Dec 2026 16:24:44 +0000
Message-ID: <20261221162445.12083-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012052.21507-1-gyf161023@gmail.com>
References: <20261221012052.21507-1-gyf161023@gmail.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please do not apply this patch. I submitted it without sufficient testing.

Sorry for the noise.

