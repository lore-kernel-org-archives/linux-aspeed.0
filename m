Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D5B606A31A
	for <linux-aspeed@archiver.kernel.org>; Mon, 30 Nov 2026 23:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=qndkCrZg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdgql0DbKz2xnv;
	Tue, 01 Dec 2026 10:54:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c405::5" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796082898;
	cv=pass; b=fRn1o9Q7i2I1JvSjvUODCN4KKPKyzkAK7SsVlTrPhleOt5Xo6CmRk4gpAXUu4HVg/d00uAe0+2P9RlWxtG2WY2cibVN9FmaTrQBVXLDqamEZubY8wBT6JVzBWTIzyqhQUUpNUGdAKZqRnVauxOSMfFi7uabnoP4UJ/Nf7soON/FqxkawD6ho6IogxMR4bprNLS0HcGgXvAVH8gCwY9p65Aj3On5rex5RA6VooHw430VbHi1kmRMrgH8Zmqb9kFo5GvxCGUojiEK9LHGXZCHm+RbB5yXGpWhc0KmwgG6mVDcgCO0ehQ1PJf9k5zoPFXm9AqnYry1rlBpGl43vaARX2g==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796082898; c=relaxed/relaxed;
	bh=owOS2uEJ2Cfw3Nk+DPdS5jhRekVz9ku6iJVCIXDu0mo=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=AB1LT+2sN6l7Tar3/kIs3D83gv5QpM4casQbE75HjWvTIKhmdmmK/RayJwYpQK7AOfkwJPLIuGuBYLGY2MVuh5LMXalcPS+jbYZd/4ZWqgK18HdXWx/gFp/uf3l02D5lX7q+P4CzQ5VGCgyLbujbiFEM9GoBFu9uLmnHTDfFj2x+yd/d2rvlPHdmE56d9lpxQx86/8OjoKnPUhm3RoKCfNFOxsEKmIRJmdolRxuM55tLbZl4F8mxeeOQE2UM8mg6IIYfXUzzvxllsg9QZ963DTA6eCwfPjV/8Ibh0iLjwVs2HsOax4JULsoF+8246mhac4PBH9/EcsBtL+Gq/URFog==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; dkim=pass (2048-bit key; unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=qndkCrZg; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c405::5; helo=typpr03cu001.outbound.protection.outlook.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=qndkCrZg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=2a01:111:f403:c405::5; helo=typpr03cu001.outbound.protection.outlook.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazlp170120005.outbound.protection.outlook.com [IPv6:2a01:111:f403:c405::5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdgqg3MC3z2xL5
	for <linux-aspeed@lists.ozlabs.org>; Tue, 01 Dec 2026 10:54:55 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p0L0FjMLAQcKA85VmqA+FlSMcWJvgCr0FTRQFVNKx7u8DotHcjYD/VLh6bXinJiCp/MKgstQkf0OJsZ86iE0HsXgTv3SgIv2HI9xDaWICRyqAeYIIUPxnUMcdg7imS1uOMIZQdO5AkbCUIJ7wayI9fGOoAYVYBylPcXXjdfeR2ffShLvWFZhgSuMLZHxi+l2eb6KCpswDGKOzChPZUE5ZV4WVHSfoJOZ2EGOiFZZVPaQoi364Y/loX3yDiyzKxthqpGgJYtC2xXvpF58V+7VuLYY9Uacygf+MOTNXwxKgQH2YewvOTRuSeZRYtW+nd7RqKZaKKLVgM4Dqz9BAUvhow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=owOS2uEJ2Cfw3Nk+DPdS5jhRekVz9ku6iJVCIXDu0mo=;
 b=NMI6qrO/Pb7VV7wsPit3tgkjpPxuhLAWObEUdRXbPbHz16dUcN008Vv0R0qcUfxNgVu+Hac3PnZP0Oy+fxYKQXFiVt4lDWPchD/ZPJyVDf3YyUT2W5AHc2iS/KYJya4FIUPFTeepi0d8QHdcZN8bjVZHbVZ7d89tem8gjn9oXG1QYn/8jb6T9d1khf0XiSDVzBOo51VOM31oiL12IVBd3pF9ImWhxlulci8oxQe7//UKLC1fgaqQBEsg4GBQ32NYvehhbFxx3BFiCRtLnD9WeZYqNih55P1OXy0f0HebhQHgtZO240dZZVgxmhJobdyI6BIogecvYfDYFoHFExwQRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=owOS2uEJ2Cfw3Nk+DPdS5jhRekVz9ku6iJVCIXDu0mo=;
 b=qndkCrZgNp9iVlPFM5fUk+kMFMlvSgZu3iQou4IbEF3D9pCKq/Wnzr+VLLhH9CLrEc4OTFioFh2wZrdMmCQ/049kWZdWeFstHyFyP4hNPOGtA+2YpzucuElvZ/ER6UAzvtRYWC4cx8lpmqs1WzihzLbwQM4IU1JSJmUyc2MZCIYioStcrA0DhByffZaIFzfzbaIwVby4alRWFpJWXKZ6wNZnMtHJ1Cnju4a9KwAHY6tEF3AZ+U5iBls/zNaAd49rZBkkszCKST7JFxmg7Tt34AJDwLNlP9505TLlwq0CHmH1tYfxlf203ASsQMoqkGUaN8TUHA3CpLfIX4x0T1R6sg==
Received: from TYZPR06MB7920.apcprd06.prod.outlook.com (2603:1096:405:24::8)
 by TYQPR06MB8087.apcprd06.prod.outlook.com with HTTP via P2P; Mon, 30 Nov
 2026 23:54:37 +0000
Received: from TYZPR06MB7920.apcprd06.prod.outlook.com
 ([fe80::f787:b04e:6ef9:c0d9]) by TYZPR06MB7920.apcprd06.prod.outlook.com
 ([fe80::f787:b04e:6ef9:c0d9%5]) with mapi id 15.21.0688.009; Mon, 30 Nov 2026
 23:54:37 +0000
From: Ryan Chen <ryan_chen@aspeedtech.com>
To: Borislav Petkov <bp@alien8.de>, Eric Yun Lin Chiang
	<ericyunlinchiang@gmail.com>
CC: Stefan Schaeckeler <sschaeck@cisco.com>, Tony Luck <tony.luck@intel.com>,
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>, "linux-edac@vger.kernel.org"
	<linux-edac@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-aspeed@lists.ozlabs.org"
	<linux-aspeed@lists.ozlabs.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] EDAC/aspeed: do not fail probe when ECC is disabled
Thread-Topic: [PATCH] EDAC/aspeed: do not fail probe when ECC is disabled
Thread-Index: AQHdd3BGL+x8V/QOC0WV0ABPx0sHY7dHB00AgABWAbA=
Date: Mon, 30 Nov 2026 23:54:37 +0000
Message-ID:
 <TYZPR06MB79206491D18501DFFCB8EDDBF24E2@TYZPR06MB7920.apcprd06.prod.outlook.com>
References: <20261118151907.3949719-1-ericyunlinchiang@gmail.com>
 <20261130184620.GDaw3EfMZIOSEcOjq_@fat_crate.local>
In-Reply-To: <20261130184620.GDaw3EfMZIOSEcOjq_@fat_crate.local>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: TYZPR06MB7920:EE_|TYQPR06MB8087:EE_
x-ms-publictraffictype: Email
client-request-id: 55c698ef-1765-406e-8fe6-026f7cbde876
request-id: baab1cf4-e85d-482a-caf5-08df4f3d4a93
x-ms-office365-filtering-correlation-id: baab1cf4-e85d-482a-caf5-08df4f3d4a93
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|18002099003|22082099003|5023799004|4143699003|6133799003;
x-microsoft-antispam-message-info:
 +spO/e7vxjr4dKQ1JRFeQLe36Gyf1np0Vd+SL3PrkY6zKoxI2uA8LKWhI9u7DEOM1lSPimLfC62nhvF9/zluckht16e2HPUjFEqG35etgOia36hiZHX5ddnANhV/mNwlThrqIJCshVJQG4mIpf6wqdR8qL0C6c7emSXXbFnHQu5RKaiYBDkORzT2ad146EEkjlVxvbjmNvV9YhS7mz+k4PUu67/Kclqc2tsmXz5VTnPbujXgwz6BvDmAHnPLVJJLHHfDAn9mYx2FYJXGMu2ThGRdYZDzFPGutgiqWCEhuKOzk7/j4wFAZJF1+zHSOq9XxWD/nyglnrdujNzXl2c0sGdvmb017YVjObL2Whln2tngM2YVMYGpw1jOwfsdxNIDdbJG1uCKcqJO6ZsNcmyyyyGOb4J843iiV72W+KyrjdJ81MWFsq+Haf9yg4/pxewUcNT3XXhkf0ikxPST4t8gz11URKwSX1jt/8eEaqfFpYLMdOvuJsMf7Ey+bwCJE7kfmprjOA1iyP07dEDTKyODS6fCY6LHBMn53VcTDxdv9JBzG9kLhR1RivUhzmn0A9izXlqtL1LFZ5T7ZqfTCHpfgC9G4zmReLgAW2Ugvs1ZCDBwAL8OohjD8ft4UzYZcuTzj5j+fLIyaRya5zDl3FMchRsO8YXjmvUb6ms1b3wpp8/Rjbdped/HN6ajd+Mtm9Io
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(4143699003)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?eDBud24rOFFob0xCTTVnYllENU83WEpVK0lyRjIrdVM2QjVmVERVZVpXem1N?=
 =?utf-8?B?SytYMHNOeTZIYTdjOG5PejlxRXhZVVFPZVFwSmZxUWVhUjBJZUhxemxybkhV?=
 =?utf-8?B?WlFvTnFNeW41cGlBV2w3NGZielZCMzkyNDU4TXowbTRRRm5pU3BrT3hUYUVJ?=
 =?utf-8?B?UWE4ZE4xMSsyWXVBVER2VmhXV0tPUDdzNllSczl2K0llK0hIcG1jUnVLb1ZD?=
 =?utf-8?B?czRpR1FNd0VLSkxLNmNJQjZjWXNkbUtnRmx1bEF5c3ZGallXM1N4SHNlRXNL?=
 =?utf-8?B?azJyU1YvSkxITXVVSXh1UEhSMUxyRmFmWStIOW4vdXVObXJDRVFFU0pYODln?=
 =?utf-8?B?QWZ0TW9xYng3Rk54enJVMWNDUWhSOXNsbE5QZ0xGSDRqYVIzM21Wb05hcHlC?=
 =?utf-8?B?dC9lN2pBNzNDa3g3M0d2K3NHSXlFaytTZWVVSXFXT2x1R0MzeTNNa2ltQ2k4?=
 =?utf-8?B?elZrUnEvMGR6V2VVOWhCNnp2QUdtaW4rdG9lMmQxWjlybE0rcGN0MnhCOXdS?=
 =?utf-8?B?ZXBQSjFudDVtRWplNi9Oa0NXeHNTbk1hSU5LZFA1WjJ4NEJUWXJqK0tOYjZt?=
 =?utf-8?B?T3dTeEV0aFpxKzBBNjB0bHJPdENmWjBHUVVzRGU0VEJxZWk4bXZDeVI4QytB?=
 =?utf-8?B?bXhQN2xhZHV2VWt0MVFnMzV5RnBvZ2t0bHJKN0ZKRnpMRTBQZ1NURHp6Lzdh?=
 =?utf-8?B?cU1ESkN6MVNqWCt4bjZPTjl4NEd6bjFUUDhFczAwQVVqZnNjak9BS3lNb2J5?=
 =?utf-8?B?NGFMMEl5OVozUnZNNHl3WERZRGZmMmRPRWJCUkFHaHFtanRZaUxuVWxhUkdh?=
 =?utf-8?B?elhxamR5Y1ZDWUs5eDN6YW1KR0UxMVRvbUZZeE5sdjBtSEoydmJvZno2Uy8z?=
 =?utf-8?B?NnpON2lSaVJiQXdndWl4TDNUSnR2dlNTNzF5L2w3VTNaNmJOWFphVkdJMm80?=
 =?utf-8?B?aWw5Tkpkb3hNWUlCVlBSTzVSejI4dnloeTNJOTdVVDJOQXV1TnhRdkk0N05M?=
 =?utf-8?B?Z01RQWZiZEtUdU8rRTF3M1F3QWtlYlZYWmF3VWxKZEtndzNVV3ZaMWlzZTNs?=
 =?utf-8?B?eFM5YVFNcTJrZlc1YUNWT0NaQ0hFTzhJUXBmUmd4UTJsbWNoTTVVdHhDTlhE?=
 =?utf-8?B?aG1VUC9jWFVMTkdlU2hvUnRxT2o5cTVYaVFLVkwvL1l4d3VxOG9Ibnk1NnpU?=
 =?utf-8?B?TWxTWnVjVnRWU09VdkdkZ3MybXBGTU1NUXdJQWJTOHJwaWZVRHdnRDhZSUQ1?=
 =?utf-8?B?QkhCaGJwYmJNcEk2REJoTmJIUjFDU2tFc2JLTEdZbEhZeDJZQkJ3dGwyTnJ3?=
 =?utf-8?B?UG0rOHFoTHJ5ejQ0dW16M2hUYjB4NGVZdFdseGgrSzlQMHR5SlhkMmdWbXpw?=
 =?utf-8?B?eVJaL1ZsTS9TK1F0bDA3THBSRW9RM1pzL3RvbmgvR0N3ZFZ6K00zd3YrdjlG?=
 =?utf-8?B?KzlMUmQxeDhDQXBUWXZ4Nnp1ak1oSnB3TDkvUm1obXJnM09mdkFnTC9Bb29l?=
 =?utf-8?B?bnVmOUZtUkVoSWN6UGN4dEtmaTJvZXNuTHFPNUI2amVBTk1vNnp5SUNSeVdP?=
 =?utf-8?B?LzBhS1gwc2ttOHdGNUZWSUVFSWg5cSs2amtKTkM4c1B5SWFSZngzOXRXZlc5?=
 =?utf-8?B?U082VDZNQ1E2aG9DM2c4MFVCZXVOMUxkVUR4T0xwRzlBQ3pZNHlzV1A1SG5Z?=
 =?utf-8?B?OUUxalN0MEEyTnIyckh4aWZTTTlhRldkdzZpTWNKckxWQUk0VDB1NTNoR3l3?=
 =?utf-8?B?emdselpYbWFscTlzZmhEMUZGWVJSZnIvRE0yUkF0R2tkNy9lYmprWnJIRElY?=
 =?utf-8?B?eG5rSmFMckZYMDB1VE1lNlVyU2ozZDlmRS92TFNIaGs4ZnpwL0dxM0JOVk0x?=
 =?utf-8?B?ZTFodGljNDc2dEdwbEt3emw5ZHo4QjgwMDljWXhMWm9UZU9HTHI2MEVEMkRH?=
 =?utf-8?B?R2kxd0JGSi9jRUNKNExNdVpZMUowdW0vS3FBaDdDT2ZVSnVxaXlTQUZXT2JP?=
 =?utf-8?B?UExISnZ5d2lOanQyK2FqNTFmZGcwVGJIRG45d2tmeVhZdHdWWHJBZ0h2Vk91?=
 =?utf-8?B?aUVlVUpSY0NLcjZYMmFLbHZ4Yis0OGM3YTBtRnVxU2t2bnQ3dU5CSTI3dDVI?=
 =?utf-8?B?OTFtT0MxTDdhMjM3dkdFR0VnNE4zdDVQb2x4Tm5ycGVhNkJrWW0vTG8ydGJ3?=
 =?utf-8?B?QW83K2p4bm9HdkZ4MHdnMm1NTW1CUnVCSGc2em1kWW90WVczdW55WEZ3dldv?=
 =?utf-8?B?RWN1SUV3a2h0eTU4eWoyL3J2akl4RjlFOFRBYTU4c2NhODBwUnBSTWVWYjRC?=
 =?utf-8?B?ajZodFNVV2NBQWhsckFtbHVqTitYR1BtTFlOaXI5dE5jdHphREZRdz09?=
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
X-Exchange-RoutingPolicyChecked:
	ApeJ5IWro54KHpYSjnYfbnl8ABzIp8ZhpVu1Jtj4NcB9qdwk7TUV54MATkkSHnyT8GcBhG7bzXv5IL5gsS/OAZiCIZmcHB5BTzhDx5oZpVf9QhePHDtw6v/ZH+e0kKM3Pz8fz8Ih7WbX4gqnUOHeEW9SJWMeZu5LcdBG0ltae3BpvEOx6SY6NY/3DL4/hGzfVvs0Aow37yTbSWmJCRdkMw+nNIWhLhUFUAoARuYJXfay64ebFN+V92+o18Z06vrKzDJXOTo4VaiP6eZkCLY0E/jNOybnLZQBmMMYMqindOAUvEqojo1otp9zdaA4YhGZlfP5zJ0tRW3YPogaEjMPPw==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYZPR06MB7920.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: baab1cf4-e85d-482a-caf5-08df4f3d4a93
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 23:54:37.2349
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 97QPZqELtHRVCnQjnXGyRJHxhB8BytYQRZ2eZvK3Suba0UyTU7dQOslaQFmgSHvffLLuLoE//j0p+1k64DAdq/cz/02CAdSQqAAg8AlFzBM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYQPR06MB8087
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiBTdWJqZWN0OiBSZTogW1BBVENIXSBFREFDL2FzcGVlZDogZG8gbm90IGZhaWwgcHJvYmUgd2hl
biBFQ0MgaXMgZGlzYWJsZWQNCj4gDQo+IFJ5YW4/DQpZZXMsIGdpdmUgbWUgbW9yZSB0aW1lIHRv
IGxvb2sgYXQgdGhpcyB+DQoNCj4gDQo+IE9uIFdlZCwgTm92IDE4LCAyMDI2IGF0IDExOjE5OjA3
UE0gKzA4MDAsIEVyaWMgWXVuIExpbiBDaGlhbmcgd3JvdGU6DQo+ID4gVGhlIEFTVDI2MDAgbWVt
b3J5LWNvbnRyb2xsZXIgRURBQyBub2RlIGlzIGVuYWJsZWQgYnkgZGVmYXVsdCBpbg0KPiA+IGFz
cGVlZC1nNi5kdHNpIChpdCBoYXMgbm8gc3RhdHVzIHByb3BlcnR5KSwgc28gYXNwZWVkX2VkYWMg
YmluZHMgb24NCj4gPiBldmVyeSBBU1QyNjAwIGJvYXJkLiBhc3BlZWRfcHJvYmUoKSByZWFkcyB0
aGUgbWVtb3J5LWNvbnRyb2xsZXINCj4gPiBjb25maWd1cmF0aW9uIGFuZCwgd2hlbiBEUkFNIEVD
QyB3YXMgbm90IHR1cm5lZCBvbiBieSBmaXJtd2FyZSwgcHJpbnRzDQo+ID4gYW4gZXJyb3IgYW5k
IHJldHVybnMgLUVQRVJNOg0KPiA+DQo+ID4gICBhc3BlZWQtZWRhYyAxZTZlMDAwMC5zZHJhbTog
RUNDIG1vZGUgaXMgbm90IGNvbmZpZ3VyZWQgaW4gdS1ib290DQo+ID4gICBhc3BlZWQtZWRhYyAx
ZTZlMDAwMC5zZHJhbTogcHJvYmUgd2l0aCBkcml2ZXIgYXNwZWVkLWVkYWMgZmFpbGVkDQo+ID4g
d2l0aCBlcnJvciAtMQ0KPiA+DQo+ID4gUnVubmluZyB3aXRob3V0IERSQU0gRUNDIGlzIGEgbm9y
bWFsIHBsYXRmb3JtIGNob2ljZSwgbm90IGEgZmFpbHVyZS4NCj4gPiAtRVBFUk0gaXMgYm90aCB0
aGUgd3JvbmcgZXJybm8gKHRoaXMgaXMgbm90IGEgcGVybWlzc2lvbiBwcm9ibGVtKSBhbmQNCj4g
PiBvbmUgdGhlIGRyaXZlciBjb3JlIHJlcG9ydHMgYXMgYSBwcm9iZSBlcnJvciwgc28gZXZlcnkg
bm9uLUVDQyBBU1QyNjAwDQo+ID4gYm9hcmQgbG9ncyBhIHNwdXJpb3VzICJmYWlsZWQgd2l0aCBl
cnJvciAtMSIgYXQgYm9vdC4NCj4gPg0KPiA+IFJldHVybiAtRU5PREVWIGluc3RlYWQsIHdoaWNo
IHRoZSBkcml2ZXIgY29yZSB0cmVhdHMgYXMgIm5vIGRldmljZSB0bw0KPiA+IGJpbmQiIGFuZCBk
b2VzIG5vdCBsb2cgYXMgYW4gZXJyb3IsIGFuZCBsb3dlciB0aGUgbWVzc2FnZSB0byBkZXZfaW5m
bw0KPiA+IHNvIHRoZSByZWFzb24gRURBQyBkaWQgbm90IHJlZ2lzdGVyIGlzIHN0aWxsIHZpc2li
bGUgb25jZSB3aXRob3V0DQo+ID4gbG9va2luZyBsaWtlIGEgZmF1bHQuIFRoZSBBU1QyNTAwIG5v
ZGUgaXMgZGlzYWJsZWQgYnkgZGVmYXVsdCwgc28gb25seQ0KPiA+IGJvYXJkcyB0aGF0IGV4cGxp
Y2l0bHkgZW5hYmxlIGl0IGFyZSBhZmZlY3RlZCB0aGVyZS4gTm8gb3RoZXIgZXJyb3INCj4gPiBw
YXRoIGlzIGNoYW5nZWQuDQo+ID4NCj4gPiBUaGlzIGNoYW5nZSB3YXMgcHJlcGFyZWQgd2l0aCB0
aGUgaGVscCBvZiBhbiBBSSBjb2RpbmcgYXNzaXN0YW50LA0KPiA+IHdoaWNoIGFuYWx5c2VkIHRo
ZSBwcm9iZSBwYXRoIGFuZCBkcmFmdGVkIHRoaXMgY2hhbmdlbG9nOyB0aGUgYXV0aG9yDQo+ID4g
aGFzIHJldmlld2VkIGl0IGFuZCBzdGFuZHMgYmVoaW5kIHRoZSBjaGFuZ2UuDQo+ID4NCj4gPiBG
aXhlczogOWI3ZTYyNDJlZTRlICgiRURBQywgYXNwZWVkOiBBZGQgYW4gQXNwZWVkIEFTVDI1MDAg
RURBQw0KPiA+IGRyaXZlciIpDQo+ID4gU2lnbmVkLW9mZi1ieTogRXJpYyBZdW4gTGluIENoaWFu
ZyA8ZXJpY3l1bmxpbmNoaWFuZ0BnbWFpbC5jb20+DQo+ID4gLS0tDQo+ID4gVGVzdGVkOiB0aGUg
cHJlLWZpeCAiZmFpbGVkIHdpdGggZXJyb3IgLTEiIHdhcyByZXByb2R1Y2VkIG9uIGFuDQo+ID4g
QVNUMjYwMCAoRmFjZWJvb2sgQmxldGNobGV5KSBCTUMgYnkgdHJpZ2dlcmluZyB0aGUgYXNwZWVk
LWVkYWMgcHJvYmUNCj4gPiBvdmVyIHN5c2ZzOyB0aGUgZml4ZWQgZHJpdmVyIGJ1aWxkcyAoVz0x
LCBubyBuZXcgd2FybmluZ3MpIGFuZCBwYXNzZXMNCj4gPiBjaGVja3BhdGNoLCBhbmQgdGhlIHJl
c3VsdGluZyBiZWhhdmlvdXIgLS0gYXNwZWVkX3Byb2JlKCkgbm93IHJldHVybnMNCj4gPiAtRU5P
REVWLCB3aGljaCB0aGUgZHJpdmVyIGNvcmUgZG9lcyBub3QgbG9nIGFzIGFuIGVycm9yIC0tIHdh
cw0KPiA+IGNvbmZpcm1lZCBieSBkaXNhc3NlbWJseSBvZiB0aGUgYnVpbHQgb2JqZWN0LiBOT1Qg
Ym9vdC10ZXN0ZWQgb24NCj4gPiBoYXJkd2FyZSAodGhlIGtlcm5lbCB3YXMgbm90IGJvb3RlZCku
DQo+ID4NCj4gPiAgZHJpdmVycy9lZGFjL2FzcGVlZF9lZGFjLmMgfCA0ICsrLS0NCj4gPiAgMSBm
aWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkNCj4gPg0KPiA+IGRp
ZmYgLS1naXQgYS9kcml2ZXJzL2VkYWMvYXNwZWVkX2VkYWMuYyBiL2RyaXZlcnMvZWRhYy9hc3Bl
ZWRfZWRhYy5jDQo+ID4gaW5kZXggNmUwNjliMjU1Li5lNmY4Y2Y3OGEgMTAwNjQ0DQo+ID4gLS0t
IGEvZHJpdmVycy9lZGFjL2FzcGVlZF9lZGFjLmMNCj4gPiArKysgYi9kcml2ZXJzL2VkYWMvYXNw
ZWVkX2VkYWMuYw0KPiA+IEBAIC0yOTUsOCArMjk1LDggQEAgc3RhdGljIGludCBhc3BlZWRfcHJv
YmUoc3RydWN0IHBsYXRmb3JtX2RldmljZQ0KPiAqcGRldikNCj4gPiAgCS8qIGJhaWwgb3V0IGlm
IEVDQyBtb2RlIGlzIG5vdCBjb25maWd1cmVkICovDQo+ID4gIAlyZWdtYXBfcmVhZChhc3BlZWRf
cmVnbWFwLCBBU1BFRURfTUNSX0NPTkYsICZyZWcwNCk7DQo+ID4gIAlpZiAoIShyZWcwNCAmIEFT
UEVFRF9NQ1JfQ09ORl9FQ0MpKSB7DQo+ID4gLQkJZGV2X2VycigmcGRldi0+ZGV2LCAiRUNDIG1v
ZGUgaXMgbm90IGNvbmZpZ3VyZWQgaW4gdS1ib290XG4iKTsNCj4gPiAtCQlyZXR1cm4gLUVQRVJN
Ow0KPiA+ICsJCWRldl9pbmZvKCZwZGV2LT5kZXYsICJFQ0MgbW9kZSBpcyBub3QgY29uZmlndXJl
ZCBpbiB1LWJvb3RcbiIpOw0KPiA+ICsJCXJldHVybiAtRU5PREVWOw0KPiA+ICAJfQ0KPiA+DQo+
ID4gIAllZGFjX29wX3N0YXRlID0gRURBQ19PUFNUQVRFX0lOVDsNCj4gPiAtLQ0KPiA+IDIuNTMu
MA0KPiA+DQo+ID4NCj4gDQo+IC0tDQo+IFJlZ2FyZHMvR3J1c3MsDQo+ICAgICBCb3Jpcy4NCj4g
DQo+IGh0dHBzOi8vcGVvcGxlLmtlcm5lbC5vcmcvdGdseC9ub3Rlcy1hYm91dC1uZXRpcXVldHRl
DQo=

