Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F168F606A31D
	for <linux-aspeed@archiver.kernel.org>; Mon,  7 Dec 2026 23:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQGcE642;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DAuvsfCH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjyJv4mGmz2yCQ;
	Tue, 08 Dec 2026 10:01:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796669074;
	cv=none; b=nIdZRTmqpViBwV0+cGX0f4yaKANM962E1L3MG5aMvN89ClHHyg+lUjLzTR1cik4M5RYHPkWY7irZ27Al9sD1ou8xnD5YPEQz8PRcQRFr4hQkJO9pgzdOfjJb99mi4Wlijd756DcIM6/xD4FQwpj8vJ7etVGhdu7iaxX+X6tGBYUNn4z5ZH/Q7TP9h0h0tcERYTPXn5aHh3wysiQYfBCRTylpSRE9B1nCIcm+XmIJ9+Eo/u+glK3wF3hPXCmSGkRcDfOLrmXjq9spAQZaXaKYsVp9AY3whi1ctiClgwojb7AHO6aqf2+4yXv/fnyqkpDRfMPyf1HedS+1jp3wzGPcFA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796669074; c=relaxed/relaxed;
	bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
	h=Message-ID:Date:MIME-Version:From:Subject:To:Cc:References:
	 In-Reply-To:Content-Type; b=TAhyc+1xvwR4vEwHsKFxZZolwbT90wrc6d2rze0GjyJSm+1fERiF0cXAavFBXGh5LIVOaRUX2fsvAiNTpcpOFeeEUIVQC6Il5c/w4vAs2bCsPFZE9aM1235TdsUCcsbLhm9DcCjkur1WW68mEiyAoSPfvdrfDKQA4jUEwK4RqK4yerdz1bL9PFqjuiTCk91f3SsO3vUP/E14H0awJuJClfKSgcgi8Tqny5ZET7g4sJV9EUNb3nHmNaMZsUrlecDTLKLQ2YGej0XrX0FeU9GdK7qzlaUNhaOWVicusS6u49zKC/bYxnM9LqEl1jSoOFh3R42oZG9inwtr0CUFYHeGxg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com; dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQGcE642; dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DAuvsfCH; dkim-atps=neutral; spf=pass (client-ip=205.220.168.131; helo=mx0a-0031df01.pphosted.com; envelope-from=johannes.goede@oss.qualcomm.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQGcE642;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DAuvsfCH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=oss.qualcomm.com (client-ip=205.220.168.131; helo=mx0a-0031df01.pphosted.com; envelope-from=johannes.goede@oss.qualcomm.com; receiver=lists.ozlabs.org)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjrcJ4TQnz2xlh
	for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 05:44:31 +1100 (AEDT)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVv9U887499
	for <linux-aspeed@lists.ozlabs.org>; Mon, 7 Dec 2026 18:44:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=; b=DQGcE642x5ielnhh
	QFcQ9aZsxBytqJ6qmhHrifW3mp9Rusx5eRXwFeO3WAWvZWW7oAri3qC4zgNUNEIF
	zetHukC9ddYex77mOk15LoDHcVyPHtRPSrNTt7+Kh+Pvo/ZaVfUBqsLKeB/VS3BU
	ySYq9yJlGw/tIf3KY0zXUn1pyCQcIJz2tjFsuak+epzzYDQM4ovIH4fdGSXT/tFA
	tBjxUCFLhYkb9e78PSYZmzNvttHoZkFSr/mpy3xW1mK3Fua2rT6bo7eLjbGco4su
	/9iZdUlyKuQ7XkaLagGdTHNaVlf5uO45CL2IM1L0qct6JkrEyonV6hVdjD1BdOaR
	d5dWSg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8jf1t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-aspeed@lists.ozlabs.org>; Mon, 07 Dec 2026 18:44:28 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d3232fso525625485a.1
        for <linux-aspeed@lists.ozlabs.org>; Mon, 07 Dec 2026 10:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796669068; x=1797273868; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
        b=DAuvsfCHAa97wpYg2QgBdH56dF9UyBYFCzUc9Pp+HdAoF0OiSplQxfr6VNsz9/+MGN
         FLcrIOGrMiTP5Bek8XHWTQb04GfzJ7dnfqxzEgZ2qN7fNV1YETKinfT6va+UBuFqwAtN
         B8iZGtEBhCCjjde3XhtkEBIh5BZ6vCF0TlyGnZdm5C4n5w987MM0z6Q/5PmMnTdYzEBh
         QzAFXWQq6kuUT/5k/1oOqC9DTfAjydNcBc96oEhMs7xbjWMQPMDrpLwt0qtUad5G7Oxo
         Csof16QGpsWu/GB5Onnnum/fXpAjh5XQXRFd1nRdexFl+MoMznY7Cf+tMnuQZ4hmyFlg
         zLFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669068; x=1797273868;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
        b=RGYuVK3WPukyxSv0nhtZFyV8u0W5KF5MVtYXkFY2s9OGH8wp9d8tm/Xs/+3MG/dtjj
         +dbky3DcUcOS05OtDByhrj1cdHMz7krky7BfK3aEQe9olKZjUkORH+CYP7VjkoQ7+17g
         ATVUOChV9N9c68o4RnNYSJbVieRWEg6R3tc8zrZZ5V/3iiqo6Pbbb0V2UNm1O0VsKxyK
         tZtKYHa/aTcVXudVd2ydSpqUE4J4O7eaBVyVQDAsbM/7RDbpTCY8qKMR7oCTv1+WrVFY
         ow4bjMEAoNzDfpzaHb5UXg8EmjTG8Nj8XrSB1xr5FG+WRJxRFPvZ6VDwXGLMmNhP3YZp
         NNtA==
X-Forwarded-Encrypted: i=1; AL+hErFq16jQb+5nZztOa3Gil9mr4INJLWCH4AvEFOAhQkln4DovevuofrtctCbw8FamIRBmTWkbNyEv2d4xbFI=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9XWcPuCs4j+tOVUXWRwj2vvFvM+bgLaaso6dgh0AZINmUX3pdB
	J4KgvcsZzBSXBxK7Y0fiPhNmn8prqZ+SGqBdektoZ9DG4zGXgnud/TJaDOMRZTveW53tEVtmll0
	RH9QnQadBohXjwg2opf0jN9zH69A9kMRtHHA64czNcd/euxrY5Wh970AIY3dgw4e96Dl5
X-Gm-Gg: AZFdTZdCvpiBsZT99Wm9MNorGA/+VF+aJF8YXIVlX7I5i8h+LPkUzTEFoFOwgFD0C9I
	kR9gOv61DIZJBMKw4wEiC5t39LNjFQYC4luvGMECm8ZzVcH72Ljok3PrUnlh+eKxWKG+Pg9Kj02
	LxKhyDzkF/PwzzHs2JeBTuc7QSCM46Yfp9P1oR3IcDeSwSiLVjF/dM8I//irubHMNvK4NWyVY3P
	aYrOXRNfvAaRYqA1LPwQeSsupncD/Mc3MGoiWdGm1ojQJErS9j6UHRMTpqN5O7dtE6QSTk2Ajin
	yB1DCbZyrw21bgMOwTKbXNVxQYZhRkyoiUb86twxABQ1OflbLSEHr9HwydDc6p5kJqpROItMBsS
	3/Y5OvXp8xJY0dTXRByPgIP6NjYkFhc3QcjjmBYFbGG7k7X0CAvQRmJZJ3qUN2GNyMKpxNtGGxE
	WTDIQOyl5N67OIIKAkiujQ6yqeoNj0syODTI06LTjePhd8u65PfZ7jxuv4+8BFbORx3xJianG3K
	1IIY7pbdLdS270J6yd44sNDT6lftahi880md3diJA==
X-Received: by 2002:a05:620a:261b:b0:93f:2d10:ea49 with SMTP id af79cd13be357-94a82dee1e0mr1690792985a.45.1796669067490;
        Mon, 07 Dec 2026 10:44:27 -0800 (PST)
X-Received: by 2002:a05:620a:261b:b0:93f:2d10:ea49 with SMTP id af79cd13be357-94a82dee1e0mr1690780585a.45.1796669066747;
        Mon, 07 Dec 2026 10:44:26 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5560a98be1sm111023866b.7.2026.12.07.10.44.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:44:25 -0800 (PST)
Message-ID: <2df09fd4-179f-405c-b3fd-6471978ee0b9@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 19:44:24 +0100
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
User-Agent: Mozilla Thunderbird
From: johannes.goede@oss.qualcomm.com
Subject: Re: [PATCH RFT 01/19] ACPI: LPSS: Pass struct device * in clock
 registration
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Andrew Jeffery <andrew@codeconstruct.com.au>,
        Billy Tsai <billy_tsai@aspeedtech.com>,
        Tan Siewert <tan.siewert@9elements.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Taichi Sugaya <sugaya.taichi@socionext.com>,
        Takao Orito <orito.takao@socionext.com>,
        =?UTF-8?Q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>,
        Andrew Lunn <andrew@lunn.ch>,
        Gregory Clement <gregory.clement@bootlin.com>,
        Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
        Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
        Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
        Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Santosh Shilimkar <ssantosh@kernel.org>,
        Martin Tuma <martin.tuma@digiteqautomotive.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>, Lee Jones <lee@kernel.org>,
        Jiawen Wu <jiawenwu@trustnetic.com>,
        Mengyuan Lou
 <mengyuanlou@net-swift.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Linus Walleij <linusw@kernel.org>,
        Thierry Reding
 <thierry.reding@kernel.org>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Magnus Damm <magnus.damm@gmail.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>,
        linux-acpi@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
        imx@lists.linux.dev, linux-media@vger.kernel.org, mfd@lists.linux.dev,
        netdev@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-tegra@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
        linux-samsung-soc@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-1-c6e928b44ea4@oss.qualcomm.com>
 <axbjbUXrdCii_0qs@ashevche-desk.local>
Content-Language: en-US, nl
In-Reply-To: <axbjbUXrdCii_0qs@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfX0ICg3d27vEiS
 7f+YcxaKilcVzGpjV2Q1M2hgqm5V1D1rzFkABjW5560uA+ETQlmDlmDk43UFSCndCB1W+rtukC7
 kLb3zJIGm9aP9sbgxDzoP71O1sQpf+I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfX/0X5jTi00BFX
 Bm9JKIoKZ7zZlE5XSZI07FI1A9Z2B/LN7ZU+4c+Vji1p6pUZA+Kz4AnlBplWvTmrUuhDNTjlzkP
 gNBjW1ASN/07HABMkvo8dAwjhvReE2lqs0bfDXwOqyG8qKg4OE35or9GYZA888UJKNj4EzB7gfD
 V+pgDoFJW1yQE+peJwd2PACAgvY010EUon0o+MpCit9ybj1sFnIkniE17pNO7QVy1uTjnl2JS1F
 Fkr/2uPUm7sgz/qUEn/x5J/QUnUY8YRxACHL/EsQkz2L2ATWuSPay5c6IpRwrw6cu+1yNnPyA/j
 iVkOdl9cy812+LS0x9vy9mosZNrDgEgHp1KbP6oRKwLujk8n9mK8uh3q3xSYzKDOyPRrDSUCLhg
 GI9kkwnlkSCQtDkuZSNVFxsxfdfkChjHmUvsr5bIGLVg9cedfpTSG7kwmBputWqJJP7PwF9DC1A
 Kzn666E4m+9Qr2b5s7A==
X-Proofpoint-GUID: JCA0Lt8e4EydXUbL8sxcJjyV2UTO6xaX
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16fe8c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=cVjT5PipJKXvpAtJYvsA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: JCA0Lt8e4EydXUbL8sxcJjyV2UTO6xaX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1011 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070064
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 7-Dec-26 17:48, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 05:40:38PM +0100, Konrad Dybcio wrote:
>>
>> Clock registration functions allow the clocks to be associated with
>> their provider, e.g. to track their runtime PM state. Pass the nearby
>> struct device ptr to enable that.
> 
> ...
> 
>> static int register_device_clock(struct acpi_device *adev,
> 
>>  	prv_base = pdata->mmio_base + dev_desc->prv_offset;
>>  
>>  	if (pdata->fixed_clk_rate) {
>> -		clk = clk_register_fixed_rate(NULL, devname, parent, 0,
>> +		clk = clk_register_fixed_rate(&adev->dev, devname, parent, 0,
>>  					      pdata->fixed_clk_rate);
>>  		goto out;
> 
> I'm not sure about this. I think for pure ACPI device we must have a platform
> device as physical representation. ACPI device per se nowadays has to be
> considered only as a virtual companion. Rafael will correct me, if I'm wrong.

I believe you are correct. acpi_device-s really are firmware nodes which are
also a device for mostly historical reasons, but acpi_device-s should not
be used as parent-devices since they are really firmware nodes only.

Regards,

Hans


