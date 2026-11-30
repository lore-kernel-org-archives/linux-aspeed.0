Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF9A606A31C
	for <linux-aspeed@archiver.kernel.org>; Mon, 30 Nov 2026 08:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hXRes26s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W7UR2JTQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdHmW1WZ5z2y8F;
	Mon, 30 Nov 2026 19:50:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796028651;
	cv=none; b=bE3aKFMW47e4nLSh5QsSvMXg9X5Otscweeoo8b+JGSlg45WicA6ixlBoDGgxtzNtAOWIDLjTB6zUtu9gMZxhEI12cXppFyz9A5dB8J8kkvBjKP24e0/ftntWMWk5Sta+bGw+ADvqubz42Gw17u/4oi4U4NrjuLc6ObXFo0dsJdok3Ss26y6uJjRs3rftVXkxui1FAhiDbrmEBr+07DNt/BXl2Qqf1yCWUoRqVSZApO0Ses8kmh8TWlUptLB5m48zgzyE2jG3tFGS3FVKERr8SCRN8OVVsD4iQ+9WSx5/Tsa1LrmT4NBgZj4EnIeuV4z0a1a/KgQQGRGv6Kzc9RPqvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796028651; c=relaxed/relaxed;
	bh=sRODwAkHyKzKU2fO3/XvqQdTJ56Z4J5PnIE+Taa+CIQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=kXXQmStarzz3dRyzG3D7N/Nli+FU8iPdrtEkqK+6US6+RtIdHUSCPy6QP9XHi73W/2Au2MpLmOLz2hcMKK0UVhK5D1weVvNWo+WhqZh0YyUGnmogkttWO+Pjg+z2cq0GN27+Lhs+TRjzAHLpGD8+/Zt3w+OqUteUYNh3MvIS/ZPhVhCL8MYI2avtFef5BbbMseDS2S6QCZUYpAzB9ut5N/L/AGbu7l3mZKMXryLxkCGHgprBW8w1i9Fm7GJkieuJ5Wsh97xLIzWXHTRviocVSAGl/O/Mr442vL96e+Wf8TrSrfhpd5YlO+9ThM4ieA48vQ8l0KV84DiIKzoDaqoPSA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com; dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hXRes26s; dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W7UR2JTQ; dkim-atps=neutral; spf=pass (client-ip=205.220.168.131; helo=mx0a-0031df01.pphosted.com; envelope-from=bartosz.golaszewski@oss.qualcomm.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hXRes26s;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W7UR2JTQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=oss.qualcomm.com (client-ip=205.220.168.131; helo=mx0a-0031df01.pphosted.com; envelope-from=bartosz.golaszewski@oss.qualcomm.com; receiver=lists.ozlabs.org)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdHmT3Zk9z2xH7
	for <linux-aspeed@lists.ozlabs.org>; Mon, 30 Nov 2026 19:50:47 +1100 (AEDT)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5Giqv787222
	for <linux-aspeed@lists.ozlabs.org>; Mon, 30 Nov 2026 08:50:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sRODwAkHyKzKU2fO3/XvqQdTJ56Z4J5PnIE+Taa+CIQ=; b=hXRes26sAeR3phW6
	rAK//XEl6Y2HYdb/YJDtSqghxRzuUThhUEnzwT8cUc6Et/9BCHcf+Rjdgcq+k60N
	73AOUMv6uL+1Wlwtn+VPHYM/0K6RlsLbc4Qt4RayezEUH/oilo+GW3voGvFVyVLE
	gI6KaMkjl1wQ58vLN0L/phOoJTwJRb12Yz1XI1bMYR6HGGDZ0Zbp7ilfkCeoH2ey
	/CNIioRnONqLVNt7m/4112pJAt50gM4dBm7y9J7Xqv2XCIgeT1gQKsuJiQwoZKuX
	+k+rZ1yiu9trcC37KPCzieqAjRcp8w5f+vAsyNNFLABboYXFHxcTGcnd2xhGTaZQ
	CWL97w==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89dbaa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-aspeed@lists.ozlabs.org>; Mon, 30 Nov 2026 08:50:45 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92134f1eb00so137464516d6.0
        for <linux-aspeed@lists.ozlabs.org>; Mon, 30 Nov 2026 00:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028644; x=1796633444; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sRODwAkHyKzKU2fO3/XvqQdTJ56Z4J5PnIE+Taa+CIQ=;
        b=W7UR2JTQ60ezrqSAByyJZhiCrzXeK0mSi50ZPQf/pdd1UPnCb83GzT5hjlMOhvV7qZ
         LTiwkODTDsL2u7g8RfleSOUooIVsF79ejCDgdsUwAQXBj2usuwruFq1EZhadKXvRqNSl
         OAa5Q9AWA+EXxNGudl6TSXAOG+eBqSG2FqonSpnJoeUIELM22mqkLTdt+SGuGkeLocT+
         Q+tUgjznuBh7w3isQD0dsfuTCdzQpPuVO+Hvgu9HYFqnfnIJprA3dUuhEByDRP1T6k4a
         o5A9EzAhzH/FXH0Ha65U/NwN3DBcDsm+NmVG8PN6iaFbprYxs6de/Ild7I8w7YQSxk+x
         O5KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028644; x=1796633444;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sRODwAkHyKzKU2fO3/XvqQdTJ56Z4J5PnIE+Taa+CIQ=;
        b=TN7ja/J6abbhPOiayJYzCZ7JpeQCb3YkPiY2OXbsmxUAV0+soGmNY16ibWeWm2YuDA
         GL1ayeGVZrM+FnSfDaRwvhO5ZitLipqrTxhWsHeX/X4Vumfj1JEqTlnpkV4ERfOBzLMJ
         8OeeoJua8YMqiJfwzVVV/B36MCL27giSDgl1kuiIQpQMuG6414DeYAfriCAD1XViP9R2
         qCCliTazvKy/W46JP4pawlG0XiEGLI1lpQXu++EBrSvbfsIOO0V3wMIzad3mU/jz2cm9
         GD+gwl0Yv3812eO/vkNZwS1bvSHnhRmIlqFxQ2zd9tI/J4mocje61zUtezMXsOObHD5z
         bUfA==
X-Forwarded-Encrypted: i=1; AL+hErG6uK22Y3FpIHW8iXnlZCZYH+g1D4apHwsz8dQ+tMqdcPtDNqIRzBv27ro49+Z9h/EUdHCmhFLpYyGDahs=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z85CiAW+n/ssbzqnS4vOocGxnjHlaq5KUSkhnQumGO62eH+3xGj
	f4tF7S0sh7iHI8abNOvjPsONttExf1rJaPQK1Z7HRuAbAdSEqF2M1qVrOpUB5YgRNnABQ1qruYo
	DM/7vSJg7jY3UeuJgHOmssD1f1h0WR/LqvBhSv2Ei8jnQafZYqoKd/cHdA4TZXVGMIPfJ
X-Gm-Gg: AZFdTZevkE9yfzeRDIv6cFkKWdr2FC3vPYjoWAyV9s1iJ+E3XmMJ6rU9x6s8spIxlnD
	SWehS3RgtqnTMZJf31Az+YnoG0IHW/boihK1EcVsKUZXoSzsWHTyL7gXXUyjsE7euOI12K/2jgG
	H1IRwwGWBCfN+WN3rW4L31bpCGYw1ubchov1C0TK7elqBnW7VGJTT08j+7ONMXrrIOYNllBrrCP
	yPNhl+Y8fI1aaXE/1idaZTrFmgNcCxSkBRJU/G3YpAg1YCtGDy55ZLFyRU+yj/V07X7UcI639l6
	N0Hudw+zv49j0kQZb3eQFL1nTjBNrBivPs63szDTDcAWFoQJivAM2kcWO3RqYhMzUdqRsLlLpmN
	d6mB5671qFm2zd2Q4yqTB902AsJ0BNPrAPodcQ5ryKHF/CxYd8008MJyUYleEvFm5kgnShOXiNQ
	UCbjE+pO1NsgNo1GB0SdLdmZWoZseHoRpsnLr/7opD+Q8j9ffVqs29tEZONy3GPA==
X-Received: by 2002:a05:620a:4688:b0:949:b7e9:5d18 with SMTP id af79cd13be357-949ba9c4c88mr6056797485a.16.1796028644027;
        Mon, 30 Nov 2026 00:50:44 -0800 (PST)
X-Received: by 2002:a05:620a:4688:b0:949:b7e9:5d18 with SMTP id af79cd13be357-949ba9c4c88mr6056795685a.16.1796028643595;
        Mon, 30 Nov 2026 00:50:43 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989b3sm63166390f8f.51.2026.11.30.00.50.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:50:42 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Eddie James <eajames@linux.ibm.com>, Ninad Palsule <ninad@linux.ibm.com>,
        Joel Stanley <joel@jms.id.au>,
        Andrew Jeffery <andrew@codeconstruct.com.au>,
        Ryan Chen <ryan_chen@aspeedtech.com>,
        Billy Tsai <billy_tsai@aspeedtech.com>,
        Linus Walleij <linusw@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-fsi@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
        linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org
Subject: Re: [PATCH] fsi: aspeed: drop GPIOD_FLAGS_BIT_NONEXCLUSIVE
Date: Mon, 30 Nov 2026 09:50:40 +0100
Message-ID: <179602863897.5601.10739962559732993185.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261103-fsi-aspeed-gpio-nonexclusive-v1-1-1fb040c59386@oss.qualcomm.com>
References: <20261103-fsi-aspeed-gpio-nonexclusive-v1-1-1fb040c59386@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: gzahLQjFCrI0NJ8FEFl2D8ryLIQmjjih
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX3ztCkF5sdfvE
 uv2p6h5G4QYd1cowzKKTxNSdWlVUfuROoYowyIy9e6nReF3TXFsJIl1m0O9LEBY0BmG67Jv0SC0
 12fMs7gKD1Ib3TyVj3wHKVbGkWiEwqA=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d38e5 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=h9Jg0LL12mwih1ymCTcA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX/bAn3uwVPXZC
 1NbbL7b0ltfw6zZRFbXPtIhtKwY96NWcVE40K/J3W1D5l+1jO9lY37dHwMihyUvQZbfcjnR5WN9
 muptasPhJAEH7CQ4mBkmI0T3s9KeHIWhI5vnpKu+5dKaSGY2SU8CfXP47A2+40KVb5hDDaBU06d
 21HY4GV8FXA1bGW4bXsIjzGHvrsvWRcAK3ZKlGG/MuzahfhWSBKbLq4HtWcOFJGUXCnede2V4bo
 Upq9S8Fvu85m/XVjYOHCSrXMQiB2jtn/NR9WbULpyAlyPMVOTuOfcZL19hpdV1gMwBJvGd+QYUt
 PPyoLECSvfDOx2GEcafH1109VbjdFuIqaOKU6+/bEiHqjWkmwACuREqrmJCKlLN1a0V8LFa3T6/
 Ajp/q3pQhBdPJBR3d4w8cyO2QLdYUeZosCVS/QomZyWRsnEEptBmCvDi+EX49YJrmo2yb5oNLV5
 OpDS2fFLG+boy3Gzurg==
X-Proofpoint-GUID: gzahLQjFCrI0NJ8FEFl2D8ryLIQmjjih
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300035
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 03 Nov 2026 14:20:42 +0100, Bartosz Golaszewski wrote:
> There are no users that share fsi-routing-gpios in any of the upstream
> DT sources. Even if there were, the right thing to do would be enable
> HAVE_SHARED_GPIOS for the aspeed platform as this is the preferred way
> of sharing GPIO pins. Don't request the GPIO as non-exclusive as this
> flag is now deprecated and will be removed.
> 
> 
> [...]

Applied, thanks!

[1/1] fsi: aspeed: drop GPIOD_FLAGS_BIT_NONEXCLUSIVE
      https://git.kernel.org/brgl/c/05eb687ea46672020daf27ca7894da46dc15184c

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

