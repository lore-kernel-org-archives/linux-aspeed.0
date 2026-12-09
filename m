Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8690C606A320
	for <linux-aspeed@archiver.kernel.org>; Wed,  9 Dec 2026 02:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=GcCqQF1Z
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkfjg1Wprz2yjV;
	Wed, 09 Dec 2026 13:21:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c405::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796782919;
	cv=pass; b=KhZ1FrInLf1UXSLNYBXF0YTJvwMD2/KxUkleFwi0pWGeM7Fxe6UJkHCvdNlghYYJGu58ccqZH1VKo9YixAzUvgFL0EBvTMSrosZXgjChn3UpDc8OdSMe0x88P56MAsm2u5o3HOVJem2VKM1nrMNle+Ee+0u/1XmtyjiGLaxnVZM58+GXGKV5pf0M3FW0o355aTWX4GVyVtqpefcsSvkdyCrm0or2Ebcswur0rHHSMECBVW9OMw6fV/ozMrJB+ncPqi/pNCSoHQKS87IvGmx5bLAsymxbapzECxvxE1HKKfJ/0psGwkVP/fYQymTZXvV3FuCANvQgiJo8/nG68379ag==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796782919; c=relaxed/relaxed;
	bh=7N646dpRwemuJqFZwfGipDpni8vAEZHIUih7R8Mdmf8=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=GD0b1H66awIhrk+aeesjw+rK727Z2zVC7P/t24YnSVBf1SnOh4l5sB1r6NLZrUTH5gi9L757ncB+eTCirowOBJ3J2Zxz9jyuNnA3QHS4CH3bFLrPqV0U/h2SIOzSbMPQ+vMtNUSJsbLGm4ZO+2EQQAAMoOoyUNLH6Vhb/EMyYiY342nopr1to5zo+A+Tm2HL38G09f4lHy79MxPXuHAgQj6ZObYigciaE8lKY1ISOmWYr0FCbi43lQR+0jC5dc0scU1ThpkL3uUM4MbY8jTdymTQogeozKJVP7JE4qT6rRITMwW/TZNa0GFbVstVYV6mS2cd2spymEnQ9vw9htZjaw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; dkim=pass (2048-bit key; unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=GcCqQF1Z; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c405::7; helo=tydpr03cu002.outbound.protection.outlook.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=GcCqQF1Z;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=2a01:111:f403:c405::7; helo=tydpr03cu002.outbound.protection.outlook.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c405::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkfjc3wMfz2y7W
	for <linux-aspeed@lists.ozlabs.org>; Wed, 09 Dec 2026 13:21:55 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sy/rDTu4XDcG54UIauXbxRT6/cGBgwANmfb22rrxhkfOG3F9JaOqkdObhtRRjt6sTkVlQ/LOCuvkyyUWMg+NvRhoHzOB/EWD1vDFe6cumRuYTAjtw4XmZTmbaib+rFSlySXvIqjANyw2F7dofDxQd5no80+e7/e1PGsFSYOr26vPqm612MLjeth7/fFm6GAybZM7+tNLt3n6F0N9aDchkj6vXTJborsZ3/WK9/zhW5mIVjb+PZK8dQ2vzQ/WPxN8svJ0EW/HFqJO3xWj674lHgyCXgel9dK+OgtxLhAE6/PH6L19iyJNbQ6Cvdv2+q/Z15dwOk89s+JCttFpJT73Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7N646dpRwemuJqFZwfGipDpni8vAEZHIUih7R8Mdmf8=;
 b=m2jjh0ClntCCrv/dij5Ly5xIrCa+ks4koaH07gj7TlArOPPfp3zj7l4qkobR1AKLijQzrOsHy4wxY76/A0Vk8kjMVNyCnb01tHEtJk2z7cQOAZjU0Tm/sdiXSRbevX06tF1aItmIPYKLMetVC79zWRq/V7rUSjlLiOi8mJHJ19BDWF9mahGaVrXBP09AN+LpDC4wS1YyxVXFiRQpMLUszb8emMhNA6BXozjygeVaFXs8bedOcnTTDVBDnZR2a6vCmCgmqk4UdryqYVY4iMfq5ZnffXGaj3ngvDdLZRH/RhZM5W+gJgm65J4lS7PpZNDz9wE8hlb7lCwXmoO8qrQ1Iw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7N646dpRwemuJqFZwfGipDpni8vAEZHIUih7R8Mdmf8=;
 b=GcCqQF1Z5KovJG42mnakjG+zQ2CoosChJIz83Xv6On16paEtY/smO8saa/knMC/hyRuty9ojLY/WxcKZvg2848+zW2yaZZU9C13/qwcfUOvbGZCDg9Bbt2wxZMFofTnnJDbTKezDuImy5FIjVxRb2eq99DD4njJg41U27oF6nnRQp8jUolg0RiftztOdiLbnFX66QNwpI1y746dsKxNLfPRYUDXo8Ekmr2Br4Ge2NG6ocGCqYxHsagRJiiakzwThtBhTICDz83jJSwU916Y4S01TNDeWDRhjirlSgvU33DrVsw4LwAVKJzbIv9oYn3akrBXcygYXpB3Z7XlNVM1FHQ==
Received: from TYZPR06MB7920.apcprd06.prod.outlook.com (2603:1096:405:24::8)
 by OSNPR06MB8811.apcprd06.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 02:21:38 +0000
Received: from TYZPR06MB7920.apcprd06.prod.outlook.com
 ([fe80::f787:b04e:6ef9:c0d9]) by TYZPR06MB7920.apcprd06.prod.outlook.com
 ([fe80::f787:b04e:6ef9:c0d9%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 02:21:38 +0000
From: Ryan Chen <ryan_chen@aspeedtech.com>
To: Borislav Petkov <bp@alien8.de>
CC: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
	Tony Luck <tony.luck@intel.com>, Billy Tsai <billy_tsai@aspeedtech.com>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-aspeed@lists.ozlabs.org"
	<linux-aspeed@lists.ozlabs.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-edac@vger.kernel.org"
	<linux-edac@vger.kernel.org>
Subject: RE: [PATCH v8 06/10] EDAC/aspeed: Allow reporting an error without an
 address
Thread-Topic: [PATCH v8 06/10] EDAC/aspeed: Allow reporting an error without
 an address
Thread-Index: AQHdhFMTWDb14JmUO0a9a1MqzovZfbdQcg+AgAONJSA=
Date: Wed, 9 Dec 2026 02:21:38 +0000
Message-ID:
 <TYZPR06MB792039B2F6A3AED7493B6E90F2552@TYZPR06MB7920.apcprd06.prod.outlook.com>
References: <20261205-edac-v8-0-8a27981a6053@aspeedtech.com>
 <20261205-edac-v8-6-8a27981a6053@aspeedtech.com>
 <20261206200701.GCaxXAZcRS625bMHbj@fat_crate.local>
In-Reply-To: <20261206200701.GCaxXAZcRS625bMHbj@fat_crate.local>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: TYZPR06MB7920:EE_|OSNPR06MB8811:EE_
x-ms-publictraffictype: Email
client-request-id: 040b1f4b-dbb9-479f-8fca-8dc65f3fbdf1
request-id: c83ee209-0ab3-46ac-c440-08df559b2784
x-ms-office365-filtering-correlation-id: c83ee209-0ab3-46ac-c440-08df559b2784
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|7416014|366016|376014|1800799024|4143699003|261009223027099003|38070700021|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003;
x-microsoft-antispam-message-info:
 KbrG+kl383jXpWTfQNjOA57LhdwUZcvmAz6nnaBBndSQKVJQg1O+SIya5SnU/AqpTd7dQmLkAp8FbWUaQbHyirk4XgioQ+KGOtnh/ObHrXFxYjK9FmSOen+mjiAIX3cs5lc3lIY9JmKh5B1c3yrBmG/Z3ryU+SSYE1oq88+r8L8Ib+RvXbi1JMjcoxv5hug4B52UeWGBVN6haDmenPQFOf1xlCvAkeUP+5BxCeJgCPa41+0vOA6Ij4KDo4LA8/vVO+cFbN+30m0bBmF9RmgbQ7tY7j1bWr+wan/aTJkuOIpYtWsQP44Mh5S2+qp1QzBWURio/bt8RlmSxvvehyiQD7Ht7/qnElHBNil3YBxE3aYAT9LGutSe5Sm/f4sOCmhd9O/j4ma4F1moq3nox2tTE3ZQYzrMcVv/dSSsxDxU07Djcgq9b9pLxqzojLuf6Q+fZ2zcWHgK9JsPfu/NjVzeq1HPs9LfEdbeIQl6lLMS95fAmBMVbWvj7zwxiIj6S/iRg8+QFaeMwN5Ay0O3p0wGylYw4yMN48N/5mMF/nnHmuO9t0OLxxRSJml9XYEBlGp4DyMsKEvv4zrWqpw8Yw7ddlNd1Upi+EDjsU1jcI6VJnnZsQm74+XIP8VM0wggrnKSmirqTye6o7Bm3EVB4CdVpQqIyrTrqrLYyPFFiA8KyOM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(366016)(376014)(1800799024)(4143699003)(261009223027099003)(38070700021)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?YnBhMk0xR28vVFR3cWVKL2pvQkltWTFvVUt4Z2pRU3dVUzdORUkyZS9MK1BU?=
 =?utf-8?B?VXRlYXBWQkRNMm5QcDBHbE5iQkhabGZyL0g3UTNLbkJ0ZGlNZmpvOVJGYXo3?=
 =?utf-8?B?ZEpvbVhzc3IreHBKNmZBM2NpdjJ4Nmg3blhBU1o4SFlWczRld2YyRHRzam13?=
 =?utf-8?B?V1QzdHI5YXBReU1UMGRKQjY0YzlkekNVTTJ3STZRRVZQRVVDZXEwQzgzRHlC?=
 =?utf-8?B?dHQvbm1RRHQvSkl4emFlUkRQQVFJRUxwQTdFMGROeXZhdTRnYlR5dkg1cDFG?=
 =?utf-8?B?U3poLzU5YTRLS01aclRXWmlqSmtaMUcyV1orQjcyTEZWS2dDaWxkVjJkalUv?=
 =?utf-8?B?cHNrMjNUaHhVMzlRZjJSYzNmSjA5UHF0Uk5oL3puSnBXVWsxaEFPSXAzMWIx?=
 =?utf-8?B?ZW9aSTltVFRxUWJUWDFISzZUSjFwTEtBMTIrNXp5Y1UzejJkNTB3ZjhZczds?=
 =?utf-8?B?VVFRb20rVWQ2VXpmWFpIY3lxcWhZUU9DUTlXMzlka1VRWEhUKzRRbDRVMUIv?=
 =?utf-8?B?SXpuNGtYdngwYi9UUm1iVGRwUm50WTVuYVp6T0dSeFdKZGxqcUxHMk5ZWTE1?=
 =?utf-8?B?Z2xNd1prQ2hXTm1VaFlZL2wrUUFhSmVGZ1hDZjRBcC8vODJ2T1JVbitXZUJM?=
 =?utf-8?B?SU1vL0pFWnRjYWVXZE4waVpoS0J6SXRCVTZOd0p4blZURkU4WjVrQWk3UUZD?=
 =?utf-8?B?bllnN1JwNi9jbGc4WlEyNDErWE91UlVPR0FvOEFMYVRVbytrWGo4azhlZkZ2?=
 =?utf-8?B?NWFBTmUzTThjb3ZzQ1N4UWc4OEU3MUUxSWF5Z2tzanhIQXZUM2Q5YjNBT0da?=
 =?utf-8?B?eUNTZ1RIbmFSV215b3dOWVkvSzB4SnQraytwUTV4akZ1TzRnenNUUmVvcUVI?=
 =?utf-8?B?ellWdUE1ZitsdWVqaUZTcnhNYXg0ZlQ0Rmcxb0JMZXZhTFVGQ0VJeUhESFhZ?=
 =?utf-8?B?QTdZNkpQZUgyZGlmMkZTL09QN1JEckRCMkRpaW1kVFhyVXBzWVAveWZrRzFY?=
 =?utf-8?B?Rms2M3pid1dNUEpHM1B5dWZuSmc0N25CYnIydlk0bHhvT2FUM1NyV0J2alcv?=
 =?utf-8?B?VEJzUUVCQUtTcFNBczZpb2V0ejVjYW5kTkNvaHppWjBITEh2aDlyV1Rza01O?=
 =?utf-8?B?V1d5am5ZQmZaaldLVU1HTzZFNTVEZXJibzdLVWZZVXFmMDMyTTg2UGRJUVBV?=
 =?utf-8?B?c1NRZTh2Z2lTaFFwTEk1dk9SQlpyUGNSei9mSnJMZzZzRTR4MFNGY0ZPREoz?=
 =?utf-8?B?MVc0OWdOTlFVdzBUMXZpNnorZnB0VWNRWFFCbGJ6M0RvZmlzMzJ4d3E2S3lN?=
 =?utf-8?B?QWFBZ1g1K2RyUmdFY0lMNzZZV1liQWh1cVhkS0VEMUw5YVhBWnBSaHQ4eDFi?=
 =?utf-8?B?NFZmSys2U0dKQUZxN3V0U2ZMeDRrTHpOMDNXT1dKSHl5ZDJETnpOcVNQZzZM?=
 =?utf-8?B?RWowRlZEQ1pCTGR3UUhTOU5QYmFmam9nclpBOE5SakdQUEFPL2lBVUJaTjRn?=
 =?utf-8?B?RExTdnB3TVZ2YW1QV0tQaWE1U1RZNjBycnVsWW1ZdkRpTy9iV1NDRGVZK256?=
 =?utf-8?B?NFNJMVNHR01yaXh1Vy9jZFpQeUVCdngyK2pQVlRMY1VGWFdzemx0WXd6cVdp?=
 =?utf-8?B?VGhLaDMvZ3UrWkFCdVRxOXNweDFpdERONGdVYXNnQkhZcW0wZ1hkWWVyWW1H?=
 =?utf-8?B?MmQzQnozY1o1ZmdvN0N3Y3R2eWovRUFJSy9uR3B2YklORUw3SGl1Z1preS9o?=
 =?utf-8?B?cm9OaEs3a21WVTZHSmJLOUpYQmNVUDZBN3doOUxKVmJOdVpxWHdSSkJ2Zkth?=
 =?utf-8?B?UFJRY0xGSmRGWFhoVCtCMURVQVpjcHMxQkZrVFJPNUZ1dG90Mkt0L0JnUTdI?=
 =?utf-8?B?RTFSdGMva2pNZ2w2ZjlIV0tETFEzQWxvempzeW83RFFvd0g0SWcyZVdoVkJs?=
 =?utf-8?B?T2lRdWVFNC9GSzVQQnlvdnZETW5YUkwvZGJaeW9qeVhMaUtWZUVmcGVlZ3Fl?=
 =?utf-8?B?bnlNaGE4aWJMWmZTMGVvZzV1VkVGcXZBalFsdjVvWGN5UEdjK0cxaEI3b2xi?=
 =?utf-8?B?V2dqRG1UQno2akFvNUhLRSsxcW1Tbnd4N1poVVBJdmRrSE5YbG4vdHpBWVh4?=
 =?utf-8?B?V2FpRHUybkxXSXVvZXI1UHlVQURyNXFUVmkyTHRGVi92cjFkTzljWWhuaHFM?=
 =?utf-8?B?VVV0VG9uODFGOW1pc2NSV3V4aElUTFpEekxUaTlVZ0dDM0VjblNNQWI3Qk1H?=
 =?utf-8?B?MmV5UXpJNXVZSHVuRDg0T25DSERRY21ZQm56WVlnWDBLVkJkT2hKWjBIVkE2?=
 =?utf-8?B?S3dHT0dTcXFXemlxOSttZnoyTUE2MTcxa1pERmJQRWhmYjBPNHh6Zz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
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
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYZPR06MB7920.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c83ee209-0ab3-46ac-c440-08df559b2784
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 02:21:38.1089
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dM26LVjKZ6dls2zIdk1uH1Sj39LgmpnJlYhGhcgK0KG3HjFqv/00frxGQFbZui4YrCs3DUdGfXioqn4BoEvnlC8iH6DKY6ETQn/+3AeXCPg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR06MB8811
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiBTdWJqZWN0OiBSZTogW1BBVENIIHY4IDA2LzEwXSBFREFDL2FzcGVlZDogQWxsb3cgcmVwb3J0
aW5nIGFuIGVycm9yIHdpdGhvdXQNCj4gYW4gYWRkcmVzcw0KPiANCj4gT24gU2F0LCBEZWMgMDUs
IDIwMjYgYXQgMDg6NTM6MzhBTSArMDgwMCwgUnlhbiBDaGVuIHdyb3RlOg0KPiA+IFByZXBhcmUg
Zm9yIHRoZSBBU1QyNzAwLCB3aGljaCBoYXMgb25seSBvbmUgZmFpbHVyZSBhZGRyZXNzIHJlZ2lz
dGVyDQo+ID4gZm9yIGJvdGggY29ycmVjdGVkIGFuZCB1bmNvcnJlY3RlZCBlcnJvcnMuIFdoZW4g
Ym90aCBoYXBwZW4gYXQgb25jZSwNCj4gPiBvbmUgb2YgdGhlbSBoYXMgdG8gYmUgcmVwb3J0ZWQg
d2l0aG91dCBhbiBhZGRyZXNzLg0KPiA+DQo+ID4gU2lnbmVkLW9mZi1ieTogUnlhbiBDaGVuIDxy
eWFuX2NoZW5AYXNwZWVkdGVjaC5jb20+DQo+ID4gLS0tDQo+ID4gIGRyaXZlcnMvZWRhYy9hc3Bl
ZWRfZWRhYy5jIHwgMzgNCj4gPiArKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLS0tLS0t
LQ0KPiA+ICAxIGZpbGUgY2hhbmdlZCwgMjMgaW5zZXJ0aW9ucygrKSwgMTUgZGVsZXRpb25zKC0p
DQo+IA0KPiBEb2VzIHRoYXQgd29yayB0b28/DQo+IA0KDQpUaGF0IHdvdWxkIGRyb3AgdGhlIGFk
ZHJlc3Mgb24gdGhlIEFTVDI3MDAgZXZlcnkgdGltZSwgYnV0DQp0aGUgYWRkcmVzcyBpcyBvbmx5
IGFtYmlndW91cyB3aGVuIGEgY29ycmVjdGVkIGFuZCBhbiB1bmNvcnJlY3RlZA0KZXJyb3IgYXJl
IHBlbmRpbmcgaW4gdGhlIHNhbWUgaW50ZXJydXB0LiBXaGVuIG9ubHkgb25lIGtpbmQgaXMNCnBl
bmRpbmcsIHdoaWNoIGlzIHRoZSB1c3VhbCBjYXNlLCB0aGUgYWRkcmVzcyBiZWxvbmdzIHRvIGl0
IGFuZCBjYW4NCmJlIHJlcG9ydGVkLiBPbmx5IHRoZSBpbnRlcnJ1cHQgaGFuZGxlciBrbm93cyB3
aGljaCBjYXNlIGl0IGlzLCBzbyBhDQpwZXItY2hpcCBmbGFnIGNhbid0IGRlY2lkZSBpdC4NCg0K
SG93IGFib3V0IGRyb3BwaW5nIHRoaXMgcGF0Y2ggaW5zdGVhZCwgYW5kIGxldHRpbmcgdGhlIEFT
VDI3MDAgaGFuZGxlcg0KcmVwb3J0IHRoZSBjb3JyZWN0ZWQgZXJyb3JzIHdpdGhvdXQgYW4gYWRk
cmVzcyBpdHNlbGYgaW4gdGhhdCBvbmUgY2FzZToNCg0KCWlmICh1bl9yZWNfY250KSB7DQoJCWNv
dW50X3VuX3JlYyhtY2ksIHVuX3JlY19jbnQsIGFkZHIpOw0KCQlpZiAocmVjX2NudCkNCgkJCWVk
YWNfbWNfaGFuZGxlX2Vycm9yKEhXX0VWRU5UX0VSUl9DT1JSRUNURUQsIG1jaSwNCgkJCQkJICAg
ICByZWNfY250LCAwLCAwLCAwLCAwLCAwLCAtMSwNCgkJCQkJICAgICAiYWRkcmVzcyhlcykgbm90
IGF2YWlsYWJsZSIsICIiKTsNCgl9IGVsc2UgaWYgKHJlY19jbnQpIHsNCgkJY291bnRfcmVjKG1j
aSwgcmVjX2NudCwgYWRkcik7DQoJfQ0KDQpUaGVuIGNvdW50X3JlYygpIGFuZCBjb3VudF91bl9y
ZWMoKSBzdGF5IGFzIHRoZXkgYXJlLg0KDQpSeWFuDQoNCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMv
ZWRhYy9hc3BlZWRfZWRhYy5jIGIvZHJpdmVycy9lZGFjL2FzcGVlZF9lZGFjLmMgaW5kZXgNCj4g
YmM1ZjRiMjJmMmZkLi4yNTdkOWQ1MGNkZjYgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvZWRhYy9h
c3BlZWRfZWRhYy5jDQo+ICsrKyBiL2RyaXZlcnMvZWRhYy9hc3BlZWRfZWRhYy5jDQo+IEBAIC0z
OSw2ICszOSwxMiBAQCBzdHJ1Y3QgYXNwZWVkX21jIHsNCj4gIAllbnVtIG1lbV90eXBlIGRyYW1f
dHlwZVsyXTsNCj4gIAl1bnNpZ25lZCBsb25nIG10eXBlX2NhcDsNCj4gIAlib29sIHVubG9ja19u
ZWVkZWQ7DQo+ICsNCj4gKwkvKg0KPiArCSAqIENoaXAgaGFzIGEgc2luZ2xlIGVycm9yIGFkZHJl
c3MgcmVnaXN0ZXIgc28gb24gbXVsdGlwbGUtZXJyb3INCj4gKwkgKiByZXBvcnRzIG9ubHkgb25l
IGFkZHJlc3MgY2FuIGJlIHJlcG9ydGVkLg0KPiArCSAqLw0KPiArCWJvb2wgc2luZ2xlX2FkZHJf
cmVnOw0KPiAgCWlycXJldHVybl90ICgqaXJxX2hhbmRsZXIpKGludCBpcnEsIHZvaWQgKmFyZyk7
DQo+ICAJdm9pZCAoKnNldF9pcnEpKHN0cnVjdCBkcml2ZXJfcHJpdiAqcHJpdiwgYm9vbCBlbmFi
bGUpOyAgfTsgQEAgLTc4LDYgKzg0LDgNCj4gQEAgc3RhdGljIHZvaWQgbWNyX3VwZGF0ZV9iaXRz
KHN0cnVjdCBkcml2ZXJfcHJpdiAqcHJpdiwgdTMyIHJlZywgdTMyIG1hc2ssDQo+IHN0YXRpYyB2
b2lkIGNvdW50X3JlYyhzdHJ1Y3QgbWVtX2N0bF9pbmZvICptY2ksIHU4IHJlY19jbnQsIHUzMiBy
ZWNfYWRkcikgIHsNCj4gIAlzdHJ1Y3QgY3Nyb3dfaW5mbyAqY3Nyb3cgPSBtY2ktPmNzcm93c1sw
XTsNCj4gKwlzdHJ1Y3QgZHJpdmVyX3ByaXYgKnByaXYgPSBtY2ktPnB2dF9pbmZvOw0KPiArCWNv
bnN0IHN0cnVjdCBhc3BlZWRfbWMgKm1jID0gcHJpdi0+bWM7DQo+ICAJdTMyIHBhZ2UsIG9mZnNl
dCwgc3luZHJvbWU7DQo+IA0KPiAgCWlmICghcmVjX2NudCkNCj4gQEAgLTg1LDE2ICs5MywyMCBA
QCBzdGF0aWMgdm9pZCBjb3VudF9yZWMoc3RydWN0IG1lbV9jdGxfaW5mbyAqbWNpLCB1OA0KPiBy
ZWNfY250LCB1MzIgcmVjX2FkZHIpDQo+IA0KPiAgCS8qIHJlcG9ydCBmaXJzdCBmZXcgZXJyb3Jz
IChpZiB0aGVyZSBhcmUpICovDQo+ICAJLyogbm90ZTogbm8gYWRkcmVzc2VzIGFyZSByZWNvcmRl
ZCAqLw0KPiAtCWlmIChyZWNfY250ID4gMSkgew0KPiArCWlmIChyZWNfY250ID4gMSB8fCBtYy0+
c2luZ2xlX2FkZHJfcmVnKSB7DQo+ICAJCS8qIHBhZ2UsIG9mZnNldCBhbmQgc3luZHJvbWUgYXJl
IG5vdCBhdmFpbGFibGUgKi8NCj4gIAkJcGFnZSA9IDA7DQo+ICAJCW9mZnNldCA9IDA7DQo+ICAJ
CXN5bmRyb21lID0gMDsNCj4gLQkJZWRhY19tY19oYW5kbGVfZXJyb3IoSFdfRVZFTlRfRVJSX0NP
UlJFQ1RFRCwgbWNpLA0KPiByZWNfY250LTEsDQo+ICsJCWVkYWNfbWNfaGFuZGxlX2Vycm9yKEhX
X0VWRU5UX0VSUl9DT1JSRUNURUQsIG1jaSwNCj4gKwkJCQkgICAgICFtYy0+c2luZ2xlX2FkZHJf
cmVnID8gcmVjX2NudCAtIDEgOiByZWNfY250LA0KPiAgCQkJCSAgICAgcGFnZSwgb2Zmc2V0LCBz
eW5kcm9tZSwgMCwgMCwgLTEsDQo+ICAJCQkJICAgICAiYWRkcmVzcyhlcykgbm90IGF2YWlsYWJs
ZSIsICIiKTsNCj4gIAl9DQo+IA0KPiArCWlmIChtYy0+c2luZ2xlX2FkZHJfcmVnKQ0KPiArCQly
ZXR1cm47DQo+ICsNCj4gIAkvKiByZXBvcnQgbGFzdCBlcnJvciAqLw0KPiAgCS8qIG5vdGU6IHJl
Y19hZGRyIGlzIHRoZSBsYXN0IHJlY292ZXJhYmxlIGVycm9yIGFkZHIgKi8NCj4gIAlwYWdlID0g
cmVjX2FkZHIgPj4gUEFHRV9TSElGVDsNCj4gQEAgLTEwNiwxMCArMTE4LDExIEBAIHN0YXRpYyB2
b2lkIGNvdW50X3JlYyhzdHJ1Y3QgbWVtX2N0bF9pbmZvICptY2ksIHU4DQo+IHJlY19jbnQsIHUz
MiByZWNfYWRkcikNCj4gIAkJCSAgICAgMCwgMCwgLTEsICIiLCAiIik7DQo+ICB9DQo+IA0KPiAt
c3RhdGljIHZvaWQgY291bnRfdW5fcmVjKHN0cnVjdCBtZW1fY3RsX2luZm8gKm1jaSwgdTggdW5f
cmVjX2NudCwNCj4gLQkJCSB1MzIgdW5fcmVjX2FkZHIpDQo+ICtzdGF0aWMgdm9pZCBjb3VudF91
bl9yZWMoc3RydWN0IG1lbV9jdGxfaW5mbyAqbWNpLCB1OCB1bl9yZWNfY250LCB1MzINCj4gK3Vu
X3JlY19hZGRyKQ0KPiAgew0KPiAgCXN0cnVjdCBjc3Jvd19pbmZvICpjc3JvdyA9IG1jaS0+Y3Ny
b3dzWzBdOw0KPiArCXN0cnVjdCBkcml2ZXJfcHJpdiAqcHJpdiA9IG1jaS0+cHZ0X2luZm87DQo+
ICsJY29uc3Qgc3RydWN0IGFzcGVlZF9tYyAqbWMgPSBwcml2LT5tYzsNCj4gIAl1MzIgcGFnZSwg
b2Zmc2V0LCBzeW5kcm9tZTsNCj4gDQo+ICAJaWYgKCF1bl9yZWNfY250KQ0KPiBAQCAtMTE3LDIy
ICsxMzAsMjUgQEAgc3RhdGljIHZvaWQgY291bnRfdW5fcmVjKHN0cnVjdCBtZW1fY3RsX2luZm8g
Km1jaSwNCj4gdTggdW5fcmVjX2NudCwNCj4gDQo+ICAJLyogcmVwb3J0IDEuIGVycm9yICovDQo+
ICAJLyogbm90ZTogdW5fcmVjX2FkZHIgaXMgdGhlIGZpcnN0IHVucmVjb3ZlcmFibGUgZXJyb3Ig
YWRkciAqLw0KPiAtCXBhZ2UgPSB1bl9yZWNfYWRkciA+PiBQQUdFX1NISUZUOw0KPiAtCW9mZnNl
dCA9IHVuX3JlY19hZGRyICYgflBBR0VfTUFTSzsNCj4gLQkvKiBzeW5kcm9tZSBpcyBub3QgYXZh
aWxhYmxlICovDQo+IC0Jc3luZHJvbWUgPSAwOw0KPiAtCWVkYWNfbWNfaGFuZGxlX2Vycm9yKEhX
X0VWRU5UX0VSUl9VTkNPUlJFQ1RFRCwgbWNpLCAxLA0KPiAtCQkJICAgICBjc3Jvdy0+Zmlyc3Rf
cGFnZSArIHBhZ2UsIG9mZnNldCwgc3luZHJvbWUsDQo+IC0JCQkgICAgIDAsIDAsIC0xLCAiIiwg
IiIpOw0KPiArCWlmICghbWMtPnNpbmdsZV9hZGRyX3JlZykgew0KPiArCQlwYWdlID0gdW5fcmVj
X2FkZHIgPj4gUEFHRV9TSElGVDsNCj4gKwkJb2Zmc2V0ID0gdW5fcmVjX2FkZHIgJiB+UEFHRV9N
QVNLOw0KPiArCQkvKiBzeW5kcm9tZSBpcyBub3QgYXZhaWxhYmxlICovDQo+ICsJCXN5bmRyb21l
ID0gMDsNCj4gKwkJZWRhY19tY19oYW5kbGVfZXJyb3IoSFdfRVZFTlRfRVJSX1VOQ09SUkVDVEVE
LCBtY2ksIDEsDQo+ICsJCQkJICAgICBjc3Jvdy0+Zmlyc3RfcGFnZSArIHBhZ2UsIG9mZnNldCwg
c3luZHJvbWUsDQo+ICsJCQkJICAgICAwLCAwLCAtMSwgIiIsICIiKTsNCj4gKwl9DQo+IA0KPiAg
CS8qIHJlcG9ydCBmdXJ0aGVyIGVycm9ycyAoaWYgdGhlcmUgYXJlKSAqLw0KPiAgCS8qIG5vdGU6
IG5vIGFkZHJlc3NlcyBhcmUgcmVjb3JkZWQgKi8NCj4gLQlpZiAodW5fcmVjX2NudCA+IDEpIHsN
Cj4gKwlpZiAodW5fcmVjX2NudCA+IDEgfHwgbWMtPnNpbmdsZV9hZGRyX3JlZykgew0KPiAgCQkv
KiBwYWdlLCBvZmZzZXQgYW5kIHN5bmRyb21lIGFyZSBub3QgYXZhaWxhYmxlICovDQo+ICAJCXBh
Z2UgPSAwOw0KPiAgCQlvZmZzZXQgPSAwOw0KPiAgCQlzeW5kcm9tZSA9IDA7DQo+IC0JCWVkYWNf
bWNfaGFuZGxlX2Vycm9yKEhXX0VWRU5UX0VSUl9VTkNPUlJFQ1RFRCwgbWNpLA0KPiB1bl9yZWNf
Y250LTEsDQo+ICsJCWVkYWNfbWNfaGFuZGxlX2Vycm9yKEhXX0VWRU5UX0VSUl9VTkNPUlJFQ1RF
RCwgbWNpLA0KPiArCQkJCSAgICAgIW1jLT5zaW5nbGVfYWRkcl9yZWcgPyB1bl9yZWNfY250IC0g
MSA6IHVuX3JlY19jbnQsDQo+ICAJCQkJICAgICBwYWdlLCBvZmZzZXQsIHN5bmRyb21lLCAwLCAw
LCAtMSwNCj4gIAkJCQkgICAgICJhZGRyZXNzKGVzKSBub3QgYXZhaWxhYmxlIiwgIiIpOw0KPiAg
CX0NCj4gDQo+IC0tDQo+IFJlZ2FyZHMvR3J1c3MsDQo+ICAgICBCb3Jpcy4NCj4gDQo+IGh0dHBz
Oi8vcGVvcGxlLmtlcm5lbC5vcmcvdGdseC9ub3Rlcy1hYm91dC1uZXRpcXVldHRlDQo=

