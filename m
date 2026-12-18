Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADF7606A32F
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 00:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OUpmrxqW;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEoZIjdv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMWr29rgz3bjb;
	Sun, 20 Dec 2026 11:21:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797606109;
	cv=none; b=nMbZ5LkDuaS9Y6ed22k+poFwgAcXTEu3JDHnL5qTDaAwfV9HM9f2wzxuKEm5vQFBufKYfG3BekSCfC4c+FzWzgibMl9Nzc9Q7uNYtzUvNbd4KxuSqKpoyR4TEFWQhMSYHjbY3TKhNF7F9cQmZNi+LWxq0rgxhgJEPAhUIqeldNkK6xfRzu+R5n+WWbc8lu7C0QELSemfE8uTe22+dQK/ojuDbKsFesOvGgvVeFTJLSMW5qr7KQvEIDb6z9YjdJBhXAwa7UP/u0sKDvXXpGtmrKXtUZVv3q2OwpVsjJdPV//HIz9wYe3b8hpa2o98i8+xWpKcL2mZhSxTw93OBH4XzA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797606109; c=relaxed/relaxed;
	bh=m0pkedDtRgRGS9s0gZYhOliBqrBYdKKBPw6BQm5vFFU=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=dfq2yQ3ToZ29G469YkFse2obhpRH3PLEUoplq7AEWGx5C2Vl1O2l/UVEizuH/s3MSJ/WCDjIQWayEY3Lzm6HRVTok9knMon/rk0o13AK3ZH/mMXW/FSY3UpwLEo20U6ZhAF8OWGlIP9wrr4jumF28OxwpyRZ10g2X8YchXTcJQhgiIOSo7WQ+jlJEJHo/1YRXxfIS8kWIbAVigbMKznDV5hps11viscwEhnpoKkGnceh05FZtF9wVU8tq4IPYKycyblTEtBN1kizLC7EBMfQU6gf2Jd++qAXoHfxY0+I43RW5ZuOvNH7kicuKu9/M8kq//4wDRyJz5cDSPi/JMzDVA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com; dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OUpmrxqW; dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEoZIjdv; dkim-atps=neutral; spf=pass (client-ip=205.220.180.131; helo=mx0b-0031df01.pphosted.com; envelope-from=konrad.dybcio@oss.qualcomm.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OUpmrxqW;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEoZIjdv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=oss.qualcomm.com (client-ip=205.220.180.131; helo=mx0b-0031df01.pphosted.com; envelope-from=konrad.dybcio@oss.qualcomm.com; receiver=lists.ozlabs.org)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrW8C6qkgz2yqx
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 02:01:46 +1100 (AEDT)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEcZjb3637684
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 15:01:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m0pkedDtRgRGS9s0gZYhOliBqrBYdKKBPw6BQm5vFFU=; b=OUpmrxqWNTxhuW6r
	K2W8twy67zoE0A/M++gy6SnY11RdyOrF34RGGDfAuOhaKLQBi65bCrx9NayMrXq+
	t/DuW6UQ36MINRxnyyBcgw+6exgzwkp/fVlK5FVAM4+GyJieVWN714WwxNS2moj4
	TaGo5o/wn9pTa6Hx4dnG30/I1OUr99dB2/unoM4BRRom0Hur0ng8kCeAVLUENb9i
	z2tUOy/Ja18KnEp2g5si1LSujrGplIuIFpGS0yhaqX1vAz6PLDGiPoHy+HlRjTaK
	1ZfmdP8HfXoT/10XCLD4zulxK6pfsZzdN/H+25EJoToNZT6HP/rwoZhHoKCh0luL
	AQtU9A==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryh5fy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 15:01:42 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1210f6638so134913e0c.0
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 07:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797606102; x=1798210902; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m0pkedDtRgRGS9s0gZYhOliBqrBYdKKBPw6BQm5vFFU=;
        b=iEoZIjdvXOHr1NkET4j5I0pyK5wvKx9ZDD9BWilgHO6VSMscssDw2DNtxY+GNb2+KF
         hG8VzVDmNeg267OzlIbvCI71lh2psDJloPSfKptMkaq5f3J43KQsS+rXynAGHH0xzkUQ
         uqkbqlU3Pi+2IAjO/JV7zyA3wRmIyJt5fF3QyXiDa072L+zNY1YLxfWeWcvVsaCtq8LH
         VH4RPUGJ4XfdYovALMdtrN1rejSHlpeUWjYJ7n1XqdoDmmHAMTxnslKc8fp28EdofBWq
         7FWxaYXHt17kFs2XPmYf3oxqL8/GsOZUBti5pMVyaBCJmMsfJe1/k6q8od4KG/Acdv+j
         yllQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606102; x=1798210902;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m0pkedDtRgRGS9s0gZYhOliBqrBYdKKBPw6BQm5vFFU=;
        b=zEm0rDyZ3Zq6SC5Sm9j+uGonXA6dlpfX/oRFd6TpHQXubZzoX2EE5827Sppkjvbb0y
         SP6J2zdxSZZQ2NK/s4DSyjzwmn0c7DG5WRidBqKZGHF1uqMrnlMomJ9zpYn9M87amuVs
         OO5ig1zFaejZwt3Dvne0qksy324Ia1lZ10ocwmpEmr9/EXo7nl7mQKsSBI2ptYJ5lWzX
         cSCnj4I50Iit7Kkehblzw7rbRgEAU3dqyUb/z4XNRp6qeIQmymC5+Yycka3ZO76b0oMB
         tPzrIgp+wwguBVgVfoFghoBYrsAgvDUHEFzEY2cBJg4KyzoTPRvexFY7GchDfhCh99rx
         xXXg==
X-Forwarded-Encrypted: i=1; AL+hErH6NO6K9gTN19ZND3eBdq1W6SPP1R1I3Ev/aMjjjeStbkDwmzPSjVkRKvQIGeC3G0K54+PZg+t8xr23hCM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFfZXGJc+7k+1/JoQ2ZffNtKNGxoATsIwGR57kwR5hB4hF8dHu+
	3N6Qdq2j/KJv2y/xBWjs4UWq42XVvbx+Ee4RJSo8B18bLnb4WQ6S4jdusXIBa0Fvb9pjJg7XvHQ
	DxO7tU9VIp3hRntbZ/aXvgQGdtl5MQDx0uzspWy1Dqi6R+2t3mMBSHlB8qOV/TTsGDHUF
X-Gm-Gg: AZFdTZc6DvoxfTu5ie78R5N57BGmg2oepwdx7Zd+um6Wt+dFePGm1Vq+oRaaZcgDmsI
	qxd7i9nHI2C50v3Tyg2FRYVZlakPQCqWSAhKmX6gnTsmbGV86ezhwBLQE/QTLAxYFslrOCsxPUL
	pEQe46SwovszVOPfNXnEM4xtogpmQdQTdsidoVHKd9T7ohnV3kj/vyRb2Dbqw0jabs1LVqodMNB
	A6/g5AAG1ttuMyYvf7Npi5kTh+N+Q34rIgLJGxPl+IgHwERxtpzTozqUwj5wvXF2yHK2vJz1t6h
	XT+ng7AsRznxZsr+ho3Z+2+ZcW+vvVlMvAw8i9ZqqWsRAU1nJ6PI/T686zpdb1R0ZVxW6Hxcber
	+lTwFVkuj4hXtc3ZeuTHOLEASzpbYW04WXuZxZdPQA4esZI607quoq0PLa6UYcZ1N8zOEQU24a0
	l9eXGYXg==
X-Received: by 2002:a67:f610:0:b0:7dd:7d86:d9 with SMTP id ada2fe7eead31-7dd7d860253mr988249137.1.1797606101282;
        Fri, 18 Dec 2026 07:01:41 -0800 (PST)
X-Received: by 2002:a67:f610:0:b0:7dd:7d86:d9 with SMTP id ada2fe7eead31-7dd7d860253mr988101137.1.1797606100494;
        Fri, 18 Dec 2026 07:01:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c243sm2507904e87.49.2026.12.18.07.01.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:01:39 -0800 (PST)
Message-ID: <084d6fb1-a671-4e59-abf6-7e1cde2c195b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:01:31 +0100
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
Subject: Re: [PATCH RFT 11/19] clk: imx: Pass struct device * in clock
 registration
To: Peng Fan <peng.fan@oss.nxp.com>, Konrad Dybcio <konradybcio@kernel.org>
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
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Lee Jones <lee@kernel.org>, Jiawen Wu <jiawenwu@trustnetic.com>,
        Mengyuan Lou <mengyuanlou@net-swift.com>,
        Andrew Lunn
 <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Linus Walleij <linusw@kernel.org>,
        Thierry Reding <thierry.reding@kernel.org>,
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
        linux-samsung-soc@vger.kernel.org
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-11-c6e928b44ea4@oss.qualcomm.com>
 <axdRgpptABbVUdj9@shlinux89>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <axdRgpptABbVUdj9@shlinux89>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ZpRn6bdjtOXUmKcxLoka7pFYDXlOL6Ej
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1OSBTYWx0ZWRfXxQVhHVcrls1t
 ToAdM8d6/f2yjNLAQ499CS85FdDkjGcA/cg5gQmqjSPE7FQHfVeHT3Vjsw8I1p20DvyGhAVyHqo
 GI++zsfK6ATot1U4QbRPLsqyRfpFcZSgwnv75gP3NxCZFnxBodbTPLdW1X0yBH/JqzKsxYG3rx0
 f7fI38FSL/fqTGWi8rd94KgfORU28z4s2bGguipy+kPGYNq7Z+yhV75xjZ4oZk7WMgyS09Ipmq2
 aooNj4wmQKuBBgLyF8BL6lF38XsTcpfqFybiaiw/+Dhzpqm1FuyjqTMYbw3PCxtlkO6uhooeAan
 Sz9pf+e/9BysRK4O68w8qd8h4mi7yJ3gPPxY3PvbbUGeQc4qPNFrsTYNxd2lTuMPcf2+5DfQLQM
 Oa+mMlQMggJhFiymaIT8U0b6Oo7th5n/2hROglr89lvJ1HqIZifyAlHOWyL4EBKIjPZat0NPTQE
 sv3V41Trj04vwVBdpog==
X-Proofpoint-ORIG-GUID: ZpRn6bdjtOXUmKcxLoka7pFYDXlOL6Ej
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1OSBTYWx0ZWRfX2mZesvx5fUed
 OYHJFyOwCVIAk2cnuQqUDVwUXz77ab4zOMOfEfwW85lydKgvfu++qo+h/j4wYyOMijHx6p4P6AS
 lr0diVtIHIFrroDlFRVXXNf14fwqO7M=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b254ad6 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=6Ci8Ao-O2_WJugAtvMEA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180059
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 1:38 AM, Peng Fan wrote:
> On Mon, Dec 07, 2026 at 05:40:48PM +0100, Konrad Dybcio wrote:
>> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>
>> Clock registration functions allow the clocks to be associated with
>> their provider, e.g. to track their runtime PM state. Pass the nearby
> 
> For the SoCs listed below, there is no runtime for clock generator, they
> are always on when SoC is powered up.
> 
> Not sure whether there are other benifits.

One thing I failed to emphasize or even mention was that there's
added (and perhaps unnecessary) complexity in the clock core stemming
from device-less clocks.

My intent was to get rid of the cases that we easily can to shrink the
number of them, and to squash the remaining ones which require more
insight later on.

>> struct device ptr to enable that.
>>
>> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> ---
>> drivers/clk/imx/clk-composite-93.c | 10 +++++-----
>> drivers/clk/imx/clk-frac-pll.c     |  7 +++----
>> drivers/clk/imx/clk-fracn-gppll.c  | 18 +++++++++---------
>> drivers/clk/imx/clk-imx8mm.c       | 24 ++++++++++++++++--------
>> drivers/clk/imx/clk-imx8mn.c       | 24 ++++++++++++++++--------
>> drivers/clk/imx/clk-imx8mp.c       | 30 ++++++++++++++++++++----------
>> drivers/clk/imx/clk-imx8mq.c       | 28 +++++++++++++++++++---------
> 
> For i.MX8M, seems composite clks are not handled in your changes.

Right, I asked an LLM to start with the trivial cases first.

Konrad

