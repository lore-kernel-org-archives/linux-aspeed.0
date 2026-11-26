Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57BA3606A31C
	for <linux-aspeed@archiver.kernel.org>; Sun, 29 Nov 2026 23:31:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YrjLyzQb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C+hoKOS4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jd3Lx2Bh0z2y8p;
	Mon, 30 Nov 2026 10:31:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795702280;
	cv=none; b=IXO2qQnzw4ktK6fccDspBbFg2xpeKAo2faERyTT8eO8gkFhM98shjfM8OEmu4SDwYkfo7r3DLYDJ4uOteNvrFo1xGy3xn0eZYoa6+E28JVEpAJcow44/h3zVdYFy0uCElMvivXowUogUZV1AZPL0TTWXe6pYN5Pea9O6mO9Jqim/VuP14mbG/r0tflelhqGUHE+1Br6sCwI5T6YnntP6mP6wwPbhCw/T7hSeYdDPdkKHYUSeoazuEvA62/3b+3FW1lpkg6s/TYD6jNoR9scr0a3jFti8ko8V+aPBQ/L5Qipl6f1OQqQl4nNkbt8Ibzfo3/vJ4BfCtcmfaGUmUMnJhA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795702280; c=relaxed/relaxed;
	bh=WbQv9VmMv519RrDxoB3V8STwBIfdnMTFREJPjfzwsyI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=Wr/xChc8uU87ssAnLavbz0DOfVOuVYbNgEy1so7/88e9rxbL0XjdNW0QuznKUWJ1oKj7tdn2EFu76CWwoF4gAEi3lng48gPqBX8siLU0i+QdnAGCBIzdqrv63yOXAbM/IQyNaBbhgTmzN+EwagZ2RMHXvAWkDOVNeb9aJqIF22Pk71oGh2dbLvUXg9AGhE+CaA3vdbqebSKt4c8ybBx/2qbaOKl5HA/+ojFfmlRYZov/fUoCnXPJPSf7nSZF+1GcbW/hrmJTPCEpfiQ5zhqlTSCJTwk0M5exLTeGxYkNw9YnKMMX+jtsbpGSyNU3/6+R3a2BacJhmT5rcBpLGE04TQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com; dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YrjLyzQb; dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C+hoKOS4; dkim-atps=neutral; spf=pass (client-ip=205.220.180.131; helo=mx0b-0031df01.pphosted.com; envelope-from=bartosz.golaszewski@oss.qualcomm.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YrjLyzQb;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C+hoKOS4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=oss.qualcomm.com (client-ip=205.220.180.131; helo=mx0b-0031df01.pphosted.com; envelope-from=bartosz.golaszewski@oss.qualcomm.com; receiver=lists.ozlabs.org)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jZz462QZCz2xMt
	for <linux-aspeed@lists.ozlabs.org>; Fri, 27 Nov 2026 01:11:17 +1100 (AEDT)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AQBVnYL633206
	for <linux-aspeed@lists.ozlabs.org>; Thu, 26 Nov 2026 14:11:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WbQv9VmMv519RrDxoB3V8STwBIfdnMTFREJPjfzwsyI=; b=YrjLyzQbPQuqAF13
	fLqFZi0YYUDLach/z+WWj8mJg/W+n5athvKnEyI9CHfbsjKmmOqTqaXzkk80+iCG
	rTweA0qcoZvgRjLPgMoQL6kxZR3/yYbTtYTv6Vopyox86SWAcbW3ZAa6iuByCBhz
	c0WVYOZZTeKEZtyqLjd40ceb3chelKE4TlGObJXbtCgrn0C1Jz1ryuQU5ZeVKwd1
	6+edBF/CTISzVEEy4qaflp02Ji+Ogm74MuZaNRK+KX+hnfT/OMHUivSNdEnEuUTN
	vLPbK3Sd9YEqLhAIaIW798IJxrObK6Wlp5yJCbEQCaSU7JHBVEFiLN5ai/L4uT4F
	jSxj0g==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j6gne1bp8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-aspeed@lists.ozlabs.org>; Thu, 26 Nov 2026 14:11:13 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b50256700cso98729877b3.3
        for <linux-aspeed@lists.ozlabs.org>; Thu, 26 Nov 2026 06:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795702272; x=1796307072; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WbQv9VmMv519RrDxoB3V8STwBIfdnMTFREJPjfzwsyI=;
        b=C+hoKOS4M5mM/oNRwmo3rUy1hk9y+JTNI8+dlQqwfYkstKATQ8gxvr+CwejObv2FsT
         DkeAESCoOVdlQhggqln+rkdQ9CVUPA5wzfJL7pUAEWNYo1Ad7YoC2Ed1tCSqHfEi8NuK
         wIgkK1nFqafcMPEr/HRIO72D6gMLEmDpEvmLjBZ1vA8U2orsPD3zpSc5Jef/pOiteZgY
         yN8ZpJIz7xBHQjJZByggHB8Jykie2tHtD1frlqq4k3NGR2Pykh2DbpDYldvW7efbrRQY
         EuVwKNwr1RS5F9iGHzM5x1BX7npj3wirXZHVfRIIKQhdGsnV6YFlPTWAXIRXo2zPIBEl
         m6mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795702272; x=1796307072;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WbQv9VmMv519RrDxoB3V8STwBIfdnMTFREJPjfzwsyI=;
        b=KDjaiRLcso/FJ6pMyFzhNXBUxd/Y1UiwqPRM1/4HQcVFcSNUTFxUQD6gmLGd5UTNqU
         W4QR1zn3DLPyMcC9ca49XIo0/mYhLdEK2EjqzMKcQwuevp6Ky/cBnaiuxiGtY0QHm8yG
         Ys4Un3ckufJVJRw0r/O8ZrJnnx6U4BEF+62fozwYsOj6LCB/KNbuHIi39uDxjRFxzWIn
         LsAiufzWSsqU2zzEnQEE9swfaUH5J3jNKjXY9Nwp6eLLq7jXVt64cgKmRrIgB2vZGnqN
         OK07UXcTYdFbnYuN5rh5uajkmTOb55jIumInFdT6XPcqOdUt9//OFrAARrKephwetSOQ
         yi+g==
X-Forwarded-Encrypted: i=1; AL+hErErrjANfiJWHURhFGuisGoDfryb6MhD5gymOI1H9PnmQGDXitQfyzXwxvXeUGtrk5inre67ekGD2TZYxSo=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z89wIGYQqhZxlA9a8ac+t5M/5FUUiZoifpif7FL7N3fQYbdbU87
	mCnlOM69hzFNvVGxeqU9wr8HoBG+maeEQ4uRMLPczaDskGd2kS9DzHoFlSDhMUqoeXs+FBoPMee
	DiyeGME0G0pSZwuLPwxdZh949iwl60Cx20shdzn26k+fD0001WIZZNShi18Y6UfW9JyeU
X-Gm-Gg: AZFdTZeiUWjvCnKHaNCFDhjxxA9zuaD9hYmQa3ggQinwwrO59GMqTm7XkYL4XK2zt51
	0RLQqcy6yVO75UZFinfiPgVzcy0UU67Ci2Le41suOEeV3cYnolfTrjux2nyLcYn39YMlLaxVtaT
	gJ7YayAUfcEwnWr6XbIMuSrEM20yVZ4ylE1oHPVFjxr8m2N4sfpp/n69XSX98u1gGchyfQkRTeq
	PuWM0oi7gDRGcaM4G/V+vtEkaFaSp1nTclXKev5tKzGZJOJrkWTz0NyQkwiUuRwUPD8HCv6yZW5
	DaC3HqZcV/b674JGGjOD8dD1uvtFvd5yi718PEiux9tKABxiBJd0WrF08PlVkpVRIOmC/SN2/0U
	6+T9iiC1BknjVZCHuEpgWPupn/l8PRDHN26qnFXdv0V2YHV16QhmuDNKU/6tSrST/MmeDhX/a2u
	yNUvMc7AfFFoKcj/k5nzx9n2dfFSGljG911OTGmmVBdokVqIEQY3zXEKtuR2neww==
X-Received: by 2002:a05:690c:9a8f:b0:8b4:dc8e:2e6f with SMTP id 00721157ae682-8b520514f25mr71918317b3.63.1795702272492;
        Thu, 26 Nov 2026 06:11:12 -0800 (PST)
X-Received: by 2002:a05:690c:9a8f:b0:8b4:dc8e:2e6f with SMTP id 00721157ae682-8b520514f25mr71918127b3.63.1795702272013;
        Thu, 26 Nov 2026 06:11:12 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm42005648f8f.2.2026.11.26.06.11.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 26 Nov 2026 06:11:11 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Joel Stanley <joel@jms.id.au>,
        Andrew Jeffery <andrew@codeconstruct.com.au>,
        Ryan Chen <ryan_chen@aspeedtech.com>,
        Billy Tsai <billy_tsai@aspeedtech.com>,
        Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH v2] gpio: aspeed: Fix potential coprocessor bank map leak
Date: Thu, 26 Nov 2026 15:11:09 +0100
Message-ID: <179570226688.21819.14587859111511548697.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124135833.2275409-1-liguangshuo@mail.sdu.edu.cn>
References: <20261124135833.2275409-1-liguangshuo@mail.sdu.edu.cn>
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
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=XpVvqlF9 c=1 sm=1 tr=0 ts=6b083e01 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=TMjF35BhI2Zkm1y86xwA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI2MDA1NSBTYWx0ZWRfX/mb2UYZCaEgq
 D0tFEDwkKDGKM7lrgUxISQYVR1/Q0bgSgjNHg7xfW8AXj9l0r6vtuQMf4Lqvx4GTUxDO4Zf08/d
 Uae0Ib+IvveAanUwMgLOcRdKgmB+jQIEnTXiGaoxlAuraRhWqTBif//6BuJSELAqTQdcQzVTkZm
 byCLtTxMgrduLjOFVwtdzQkTDv75GFMTAxRKmBxoqigktAGtY6TbU2rdyUscI/NYYGGGlFbFKoQ
 HomuirUknmPXMJHkjnDX/NXkqeotBJdcSoFWknagl/80vl0DrRgTPa21Zkh6Zt3qY/2Pldmm1BS
 L2xpuBPmINOIKVRrma1PUAirb6DcwrsVJVLuB62jrtTh7UZQEhoQXhqXrUUr9HOyIPA6AAQsS9a
 emsWpFLv9zYyEbgnpsZYIbpN9ZzI1EppGx+vsORQGZvsVluemPnmyxJiZBJRgdo25VZKc6xIc0h
 EEnaC4hySEIQJnL8Frg==
X-Proofpoint-GUID: ccy0-z9ocfSzarhz8Pge0TVq0hiOwThc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI2MDA1NSBTYWx0ZWRfX8aSCWK7qj5Tu
 Go4JXogBkq3X7S1AkIb6KJOtbPhYnUji9cevG4fncdBXQrfFP4v/y1gT/4QW4KTqchtsCMeTKiG
 9O/Nu2shDlDL8NTSbCTpwZuehJnDd7Y=
X-Proofpoint-ORIG-GUID: ccy0-z9ocfSzarhz8Pge0TVq0hiOwThc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-26_03,2026-11-26_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611260055
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 24 Nov 2026 21:58:32 +0800, Guangshuo Li wrote:
> The coprocessor bank map is allocated lazily but is never freed when
> the GPIO controller is removed. Its only owner is the device-managed
> GPIO private data.
> 
> Allocate the map with the controller's managed resources before
> registering the GPIO chip, so chip removal finishes before the map
> is freed. Round up the bank count to cover a partial last bank.
> 
> [...]

Applied, thanks!

[1/1] gpio: aspeed: Fix potential coprocessor bank map leak
      https://git.kernel.org/brgl/c/f18a4698b0124f77549c23600fa5105bac2951f2

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

