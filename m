Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4645560A5BC5
	for <linux-aspeed@archiver.kernel.org>; Wed,  9 Dec 2026 19:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mvjyYFI4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl5Sf6pWwz2ySb;
	Thu, 10 Dec 2026 06:27:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c207::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796844434;
	cv=pass; b=FyVG+h31CynWBMnozLfKIbCZBjzLBAf/SyQblPm2xmAMcAwXYwSWI93IqqlyCSInW79YylIxu92ggpHWA8/JNFn+UhW3BN4UdR8yvEovIhokypfyIrRy97thD5+PC7tf0+ApQ7sleGoBJp3CVax8a02tn0pIWTW+xG9LTu7BKHxl9aFfZXI9a72OBmPokuE8hSF8NljmfZeiYXtl0WqnfTZDrNnLR45V2S8dK8EdAarhs74FTBAzWV5gGEzkH3aJrJPR6MqQqRnKp7TeORRGlaButR+uCzTozeG6n2TcUv0YoP/+9I+2HC18MIUSAVuOyOSDNzDUQwqYewxxPYwdPw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796844434; c=relaxed/relaxed;
	bh=slCz8hS8z3U5nyflXCaN5yWsk0DVOvUDShtPAtpqF9c=;
	h=Date:From:To:Cc:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:In-Reply-To:MIME-Version; b=CBbRIsJcKDXA/0ULNrl7bIYNSf73Fm3xDhKDgF3caXXqbt3TZMA7M4EB9mVS2Di1rBhoRaUBcneLf4zpc9zK5nV2rYi1R29rrWUMISxLREBhL6DXa244U3WBOSICXQ+rDacvBOQ6fEfP2aMGIh8on7GZnB3WKsOS/tAGP0+MAptFNuD/MT03tXlTGaLqpv7AhOLQalBbQRdZ079KsSyWpDLL6p9BcliU9WAnj0AjpOVprrgVeKhHNcMjkToSKjCNuT3pJSc4uflxNljZwGr8QEAUDZch6xA0Gy6Ix19CVv8vws3iPyZV2NrjYBoBRjiUBzMXFvfhPgjVZkjxkVjlBQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mvjyYFI4; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=frank.li@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mvjyYFI4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=frank.li@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c207::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl5Sc2xFWz2xsW
	for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 06:27:12 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ENEMjcW8UCyUM/xmKawiXInLpHS6B03lrI/FW9ua4gsZLcmfsDx1Nlqd/DN8wKvwXndw/q8iBhUI+IyvXB5SjutdqADm2ahEtOyTqzlSA3AqVAspWXc0OwXlo8E7KnmRyRSK7o+ugUsH32ZThNa23BlYEy2X3MZKZjFu07J8zywfftm+DMnVzs6aSPN25SLuvywBJJbvwKpJE+d+K1R9hb8LXk7uy/2xbHQAELfXqXLl/YtVh/cFeTO96a2ovdY1hOUnnhrfUHR0uYIz0W1t5gxH3SThJu+AaSKNdC75ZPfavzU8Ebs1ouHcLPm1UpjxdtIdXVfb4M39vlb2W3goEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=slCz8hS8z3U5nyflXCaN5yWsk0DVOvUDShtPAtpqF9c=;
 b=ciW/QlXHB5eWTJ/dzIWrtWjw1AobcMG1vvLhNztj7MnnpyLhl1D3O14uQXvTStumuEdGhvPmua2NNBq5e0LMvV4MkKnKv32dTEVv+G4cpxqvMdDcdsfF3h0m/pYG5PNCzibbe3Y2tMMv+U9t9x/qCnnbjpyaMbut+pmLrjOwTgs0zeovf2rp9Q6mpiSHhBnzQjbv2bnVnRTxH73wi/LCZojydEoEpzndoszezzY0QSeLfSmd/c8KBolB9f8rO8edt/aUJrEuidnFXhRQm8mZxty+ragTlKZGhMcB8kQ4KvakrVNsN1+kH3TxpxXDdLxk2mnzwb2tKPo0e9Gdz78KYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=slCz8hS8z3U5nyflXCaN5yWsk0DVOvUDShtPAtpqF9c=;
 b=mvjyYFI4rj3rREUOmbq9sBbQI+esfGZsD+dLTXUWtFK8aAO05xovnBpJQ2GS6/xp3DQTEuZmDObEhoVr7YsW7JykSDZM3RyOekiHORPZq/r3UZMF+zK4AvKcGNG7TCqCAwzW/06XzbEsK0WI8REwpnmpcHeGkIuBmAjEj8vEIT5C7tRYGr0ug4/BbMsRSJ55Gi1N90juiWEjvOwJaBV8pJteGCIk2xLMxEx9cggAHylC0WFM2kVblX5R46AwsTC2cFIxHpkt8SXKUnwdkg+8ppen6RS1Kj3ltmsSzxWHu+25OLlqthuc5e2bXW5W6uM3WSNVFnJpv772oPqnyTlMSg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS4PR04MB9244.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 19:26:54 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 19:26:54 +0000
Date: Wed, 9 Dec 2026 14:26:44 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Billy Tsai <billy_tsai@aspeedtech.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>, tbevis@amazon.com,
	linux-i3c@lists.infradead.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 07/10] i3c: mipi-i3c-hci: Add support for the AST2700
 I3C controller
Message-ID: <axmrdHhLLwrC2731@lizhi-Precision-Tower-5810>
References: <20261203-b4-i3c-hci-ast2700-v3-0-e8b9553560ed@aspeedtech.com>
 <20261203-b4-i3c-hci-ast2700-v3-7-e8b9553560ed@aspeedtech.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-b4-i3c-hci-ast2700-v3-7-e8b9553560ed@aspeedtech.com>
X-ClientProxiedBy: PH0PR07CA0087.namprd07.prod.outlook.com
 (2603:10b6:510:f::32) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS4PR04MB9244:EE_
X-MS-PublicTrafficType: Email
client-request-id: b67096bb-c3d8-4171-8afe-0945c25e0c3f
request-id: 26011ca5-6ac4-4a38-930e-08df562a620e
X-MS-Office365-Filtering-Correlation-Id: 26011ca5-6ac4-4a38-930e-08df562a620e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|7416014|376014|11063799006|4143699003|56012099006|18002099003|6133799003|3023799007|22082099003|261026121527099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|10067099003|261021123027099003|261009223027099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	wme74ZqCiEeZb+cTZ/mpMBxMID22JDhUQBQkmi5hG3k6bHaMfS722yK9pa6HAG+AjCUSefEGb1pPxI2XTZMhPOyGwc7BO2Ed08jnzJxJXo1IehGqPNPPljmnsPWaMqgSAFV1IH2PPuS21MLYDN+xZqNg6Aka/+SYRUZHzl+XYK7rgOVKYrrSy4Uarhq8dReuBwrjmamPaHVEkkIR4fpcntl2JFzzVq6qb31FU8Z3O4ArP4/KsPlQQrg3iHKmyrH2/ou4PFkew4lGlHE5+Cv98A2hZvCV06bs3PvA+NSrNmvgvip8BfPZfHLbnkRhwPmpmhkrCbyoVG+2a06RNFts6umesViG+d0/eFfvdGJmWR+JRpU70HCHPXDO8T5wFlArxXAPzbeGIfeeo51IaA3IQ4ExfvPq87Q/MHuGem8AQ44vOjdhbEdKa6bCU50wiMnK6ChzFTMWbhZAgWnhzSuNfj9s9oRMuh2BSkDET5FE2cQvDbHcNJHbao5mWjEduwLsijkSJIr6xaYD1jGApSkeiyvgmhuDRfsMYA/WhQ5ucZgG/ngw9AdQ7yAraSNSRo+Ihv6+avcjHRNeYMY0Nb6r0HHTfYNvVWhzN7H9i2DCnwcY8lZQETSUJXr2dU9paSrknuGbpqhC1beU6Ss/3Xo5zAOoEWoi/H6EuYlY+FNSqu0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(7416014)(376014)(11063799006)(4143699003)(56012099006)(18002099003)(6133799003)(3023799007)(22082099003)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003)(261021123027099003)(261009223027099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jCy18fcFZZD8BLkAivEwmhAjLqyqaa7angd8C2sOZqoDMA9oQQ7KSertHsJA?=
 =?us-ascii?Q?prJ4PSibb35Y6K6AZjvdPoCRwNV16QI3Sr1nhiib7BJpbwvrSMeN6zqpuL5t?=
 =?us-ascii?Q?lU6UYyZ7uQmZrBLZD+MROLuuiRkhgzdtTkd9forETj/PZNaKx6DkENUxQHkg?=
 =?us-ascii?Q?WBd+8gMq+DfgQJsKqibdHOyxZOAi94Uy2Ebb5c6ejxB+N/KPkbbzLnhwi7cS?=
 =?us-ascii?Q?Sm7ScRR0D157HTD8IpWCUu9sCikps01VfMkcnNtaaA5leyJoB3kVRJyw1uTC?=
 =?us-ascii?Q?Nmq/Yt6Ml7DyeGlqklFkDAUOby1MSnUcsWT3r3sxLPbFwlKUAm6fBL2OH1II?=
 =?us-ascii?Q?1Gsg7YSH9jnc5O2Sw1qdA3xl5zlIRF9JuM+gp95i/rf76Y9yEyu+dXfGltjz?=
 =?us-ascii?Q?ob7tp4tqVj1QOUJgk6GlP0jl90MyWBmY5urX5wqbOUYD2ryyBf0VfjMUE7+y?=
 =?us-ascii?Q?uttfj3E20xtdRgEo7GIQbm2kuvBXI9QZc73Hfmildx5bvhFMfgCVh1bLPLWm?=
 =?us-ascii?Q?0uwEdXEbXy2zJ7chagLaZbtbfEyxzKLo7Mc0yvZ4/0qggz1gEqW3M/sJfUxq?=
 =?us-ascii?Q?DZRgYCif+s6eflh9TT2HSmaTfjKgTO8QuxsmziIOFOtbAeZBU3LCGPrdtgmQ?=
 =?us-ascii?Q?4jU3RtYvMU3svb0C5G2v7liGjW00qayIhT0SRrJC+AEJPqDGNUPPe04/Q7UU?=
 =?us-ascii?Q?/MIyXAIBJ/RSWTw9iQpJigO6NfLR3wssuT9LNsROaqM/0qnP4CJEdQIRVQbs?=
 =?us-ascii?Q?c6x3ct1zZp7gux0FcPXXN92N7EyLJAsPelFr9UVUovr31YarWG9FyybAGSFa?=
 =?us-ascii?Q?hbcNoySlgd7ub8COqIlvuQTMID5h6O+6MAGPSr1yxMK1BMI03tgx6Higc58X?=
 =?us-ascii?Q?A6dIX36tJRASNSUpSftWgaI6XY54Qf78QKBUPsA6KNcY3YIOoD9PfAIPQq3V?=
 =?us-ascii?Q?UARdqYGJBwcy4UkQVFIRqT57Gf1cLWFMk8zV08Nwhte0W0zX73ob7niSEuGY?=
 =?us-ascii?Q?s+6v5MpUopZqWUt/wIIxNekdirq+et5OPUjdQRo1ftGAzGfkNaPhGmcP9/eo?=
 =?us-ascii?Q?LSvGuafH0uHS07bvcsYrtAQ10imKDpL7GYdCOSSvZki69qWVVa3lq65zrvnI?=
 =?us-ascii?Q?6Omv3rh/L/ynzEc6gVQTQZbXX3CKe8LHuFRFSMoFcgFrYSDcXSOTmg65PVpl?=
 =?us-ascii?Q?CoQIavSz+eAGeruA+p9WS0LQZsGGteQ0Nna2eHz5JVvYa9WOSaXQ5jvYHiRf?=
 =?us-ascii?Q?7ISLT1i+7rYmkNrh+Lsq0+Q5MmIVe3SwE63HY7wZuR13je/RVJ88+fnrTekn?=
 =?us-ascii?Q?uQlMg5dq2XuXs+yFAGG/tLRCtDBVtAFtTXjZO7o0tSFRJM5inBWoMYXQResu?=
 =?us-ascii?Q?cTWVCdXlq3obwloKOsrvD0mtm30+77nhKAO+JRkrWG3+FPl4033wpWCZ7m78?=
 =?us-ascii?Q?2RNGGVWUYXLNWMruIjU/WT+dFHThISdGMufERmZpZ3Eym61+QiXKtCTprPkS?=
 =?us-ascii?Q?UFKm52PZ6HsNJT3la1oVmA/n9D9Jl7V+1I3dbn+oVbb1kJCiauW3rjBIf0Kk?=
 =?us-ascii?Q?0M6lAg8tlip/Ve7z0dPh7rurPYGZByakzoOXSc5UcrOnLB8wLvLGVme95Usn?=
 =?us-ascii?Q?kp7GH0fOZ/PW9SnARfwwqKay2bl3OlQ4PoB/M3vOZlj2qyLYS/iAURzWUNBo?=
 =?us-ascii?Q?4Rpa3lirZEyng8ocXUWJYs9++8Vy378h2FqxesSDesGtcS/EjjnG/nUKGZO0?=
 =?us-ascii?Q?/gklCaZF3TY1HBMJh96MG85vdG7n8cxLJWyDFBKvwmmnrdLyWmAT?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 26011ca5-6ac4-4a38-930e-08df562a620e
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:26:54.5106
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NO0gMgx7KXHqcddAnnC03t1/t6LE3BeqNh6hs4fohCWXFeO2e8vumClEnItYPMjvsXPnufunbI8HYL5xVq08dpOxBVWaZHpaidW1WklZNJqMg5haLo64ON+DF52jZFxV
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9244
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 11:07:32AM +0800, Billy Tsai wrote:
> The AST2700 I3C controller carries an ASPEED vendor extended
> capability describing an in-house control block and a PHY programming
> window. Recognize the ASPEED MIPI vendor ID in the extended capability
> parser and cache both register bases via the generic vendor_data
> pointer, which other vendors (e.g. NXP) also populate. The capability
> is parsed only for controllers matched with HCI_QUIRK_VENDOR_RESOURCES,
> which allocates vendor_data, and a zero offset leaves the corresponding
> base unset, as for the core HCI sections.
>
> Bringing the controller up for transfers needs more than the generic
> HCI reset sequence: the vendor block has to be switched to master
> mode, PHY timing registers programmed from the selected bus rate (with
> i3c-*-ns device tree properties to override values derived under
> nominal bus loading), and all interrupts funneled through a vendor
> summary register whose handler dispatches to the same core and IO
> handlers as the generic path. Master clock stall is enabled alongside
> master-mode init so an underrun pauses and resumes the transfer
> instead of aborting it. Hook this initialization into bus setup and
> resume, and acquire the core clock and reset-names resources the
> binding describes for it; probe fails if the vendor capability was
> expected but the hardware doesn't actually expose the register blocks
> it needs.
>
> During normal operation, the vendor DAA index registers must be told
> which DAT slot is being assigned during ENTDAA, clearing all four
> index register banks each time since the controller scans forward
> across all of them for the first bit set to pick the address to
> assign. The PIO/IBI FIFOs also need resetting after a DMA error or
> abort, which the core already implements behind
> HCI_QUIRK_DMA_ABORT_REQUIRES_PIO_RESET, so set that quirk.
>
> Each of these behaviors gets its own quirk bit
> (HCI_QUIRK_VENDOR_BUS_SETUP, HCI_QUIRK_BOARD_PHY_TIMINGS,
> HCI_QUIRK_VENDOR_INTR_SUMMARY, HCI_QUIRK_VENDOR_RESOURCES,
> HCI_QUIRK_VENDOR_DAA_INDEX), set together for the
> "aspeed,ast2700-i3c-hci" compatible alongside DAT_INDEX_IS_ADDR,
> DMA_64BIT and TX_START_THLD.
>
> Signed-off-by: Billy Tsai <billy_tsai@aspeedtech.com>
> ---
...
> +int hci_extcap_vendor_ASPEED(struct i3c_hci *hci, void __iomem *base)
> +{
> +	struct aspeed_i3c_vendor_data *vd = to_aspeed_vendor_data(hci);
> +	u32 offset;
> +
> +	/* vendor_data only exists for controllers matched with this quirk */
> +	if (!(hci->quirks & HCI_QUIRK_VENDOR_RESOURCES))
> +		return 0;
> +
> +	offset = readl(base + 0x04);
> +	vd->inhouse_regs = offset ? hci->base_regs + offset : NULL;
> +	offset = readl(base + 0x08);

Can you define register macro for 0x4 and 0x8

> +	vd->phy_regs = offset ? hci->base_regs + offset : NULL;
> +
> +	return 0;
> +}
> +
> +bool aspeed_i3c_vendor_cap_found(struct i3c_hci *hci)
> +{
> +	struct aspeed_i3c_vendor_data *vd = to_aspeed_vendor_data(hci);
> +
> +	return vd->inhouse_regs && vd->phy_regs;
> +}
> +
> +static void aspeed_i3c_core_rst_assert(void *data)
> +{
> +	reset_control_assert(data);
> +}
> +
> +int aspeed_i3c_alloc_resources(struct i3c_hci *hci, struct platform_device *pdev)
> +{
> +	struct aspeed_i3c_vendor_data *vd;
> +	struct reset_control *rst;
> +	int ret;
> +
> +	vd = devm_kzalloc(&pdev->dev, sizeof(*vd), GFP_KERNEL);

new API devm_kzalloc_obj

> +	if (!vd)
> +		return -ENOMEM;
> +	hci->vendor_data = vd;
> +
> +	rst = devm_reset_control_get_optional_exclusive(&pdev->dev, "core");
> +	if (IS_ERR(rst))
> +		return PTR_ERR(rst);
> +
> +	ret = reset_control_assert(rst);
> +	if (ret)
> +		return ret;
> +
> +	ret = reset_control_deassert(rst);
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_add_action_or_reset(&pdev->dev, aspeed_i3c_core_rst_assert, rst);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * Unlike "core", "dma" is shared across every I3C instance and the
> +	 * DMA engine behind it does not tolerate being reset once running,
> +	 * so it is only ever deasserted here, never pulsed.
> +	 */
> +	rst = devm_reset_control_get_optional_shared_deasserted(&pdev->dev, "dma");
> +	if (IS_ERR(rst))
> +		return PTR_ERR(rst);
> +
> +	vd->clk = devm_clk_get(&pdev->dev, NULL);
> +	if (IS_ERR(vd->clk))
> +		return PTR_ERR(vd->clk);
> +
> +	return 0;
> +}
> +
...
> +
> +int aspeed_i3c_phy_init(struct i3c_hci *hci)
> +{
> +	u16 hcnt, lcnt, total_cnt, min_tbit_cnt, cas_lcnt, cas_cnt, cbp_cnt;
> +	u32 pp_sda_hold = 0, cas_ns = 0, cbp_ns = 0, sr_p_low = 0;
> +	struct i3c_bus *bus = i3c_master_get_bus(&hci->master);
> +	u32 pp_high = 0, pp_low = 0, od_high = 0, od_low = 0;

In dt binding, these default valure is not 0.

> +	struct device_node *np = hci->master.dev.of_node;
> +	u32 sdr_ctrl0_reg, ctrl0, ctrl1, ctrl2;
> +	unsigned long core_rate, period_ns;
> +
> +	core_rate = clk_get_rate(to_aspeed_vendor_data(hci)->clk);
> +	if (!core_rate) {
> +		dev_err(&hci->master.dev, "invalid core clock rate\n");
> +		return -EINVAL;
> +	}
> +
> +	period_ns = DIV_ROUND_UP(NSEC_PER_SEC, core_rate);
> +
> +	hcnt = aspeed_i3c_ns_to_cnt(ASPEED_I3C_PHY_I2C_FM_CAS_NS, period_ns);
> +	lcnt = aspeed_i3c_ns_to_cnt(ASPEED_I3C_PHY_I2C_FM_SU_STO_NS, period_ns);
> +	aspeed_i3c_phy_write(hci, ASPEED_I3C_PHY_I2C_FM_CTRL0,
> +			     FIELD_PREP(ASPEED_I3C_PHY_I2C_FM_CTRL0_CAS, hcnt) |
> +			     FIELD_PREP(ASPEED_I3C_PHY_I2C_FM_CTRL0_SU_STO, lcnt));
> +
> +	hcnt = aspeed_i3c_ns_to_cnt(ASPEED_I3C_PHY_I2C_FM_SCL_H_NS, period_ns);
> +	lcnt = aspeed_i3c_ns_to_cnt(ASPEED_I3C_PHY_I2C_FM_SCL_L_NS, period_ns);
> +	aspeed_i3c_phy_write(hci, ASPEED_I3C_PHY_I2C_FM_CTRL1,
> +			     FIELD_PREP(ASPEED_I3C_PHY_I2C_FM_CTRL1_SCL_H, hcnt) |
> +			     FIELD_PREP(ASPEED_I3C_PHY_I2C_FM_CTRL1_SCL_L, lcnt));
> +	aspeed_i3c_phy_write(hci, ASPEED_I3C_PHY_I2C_FM_CTRL2,
> +			     FIELD_PREP(ASPEED_I3C_PHY_I2C_FM_CTRL2_ACK_H, hcnt) |
> +			     FIELD_PREP(ASPEED_I3C_PHY_I2C_FM_CTRL2_ACK_L, lcnt));
> +
> +	hcnt = aspeed_i3c_ns_to_cnt(ASPEED_I3C_PHY_I2C_FM_HD_DAT_NS, period_ns);
> +	lcnt = aspeed_i3c_ns_to_cnt(ASPEED_I3C_PHY_I2C_FM_AHD_DAT_NS, period_ns);
> +	aspeed_i3c_phy_write(hci, ASPEED_I3C_PHY_I2C_FM_CTRL3,
> +			     FIELD_PREP(ASPEED_I3C_PHY_I2C_FM_CTRL3_HD_DAT, hcnt) |
> +			     FIELD_PREP(ASPEED_I3C_PHY_I2C_FM_CTRL3_AHD_DAT, lcnt));
> +
> +	hcnt = aspeed_i3c_ns_to_cnt(ASPEED_I3C_PHY_I2C_FMP_CAS_NS, period_ns);
> +	lcnt = aspeed_i3c_ns_to_cnt(ASPEED_I3C_PHY_I2C_FMP_SU_STO_NS, period_ns);
> +	aspeed_i3c_phy_write(hci, ASPEED_I3C_PHY_I2C_FMP_CTRL0,
> +			     FIELD_PREP(ASPEED_I3C_PHY_I2C_FMP_CTRL0_CAS, hcnt) |
> +			     FIELD_PREP(ASPEED_I3C_PHY_I2C_FMP_CTRL0_SU_STO, lcnt));
> +
> +	hcnt = aspeed_i3c_ns_to_cnt(ASPEED_I3C_PHY_I2C_FMP_SCL_H_NS, period_ns);
> +	lcnt = aspeed_i3c_ns_to_cnt(ASPEED_I3C_PHY_I2C_FMP_SCL_L_NS, period_ns);
> +	aspeed_i3c_phy_write(hci, ASPEED_I3C_PHY_I2C_FMP_CTRL1,
> +			     FIELD_PREP(ASPEED_I3C_PHY_I2C_FMP_CTRL1_SCL_H, hcnt) |
> +			     FIELD_PREP(ASPEED_I3C_PHY_I2C_FMP_CTRL1_SCL_L, lcnt));
> +	aspeed_i3c_phy_write(hci, ASPEED_I3C_PHY_I2C_FMP_CTRL2,
> +			     FIELD_PREP(ASPEED_I3C_PHY_I2C_FMP_CTRL2_ACK_H, hcnt) |
> +			     FIELD_PREP(ASPEED_I3C_PHY_I2C_FMP_CTRL2_ACK_L, lcnt));
> +
> +	hcnt = aspeed_i3c_ns_to_cnt(ASPEED_I3C_PHY_I2C_FMP_HD_DAT_NS, period_ns);
> +	lcnt = aspeed_i3c_ns_to_cnt(ASPEED_I3C_PHY_I2C_FMP_AHD_DAT_NS, period_ns);
> +	aspeed_i3c_phy_write(hci, ASPEED_I3C_PHY_I2C_FMP_CTRL3,
> +			     FIELD_PREP(ASPEED_I3C_PHY_I2C_FMP_CTRL3_HD_DAT, hcnt) |
> +			     FIELD_PREP(ASPEED_I3C_PHY_I2C_FMP_CTRL3_AHD_DAT, lcnt));
> +
> +	of_property_read_u32(np, "i3c-pp-scl-high-period-ns", &pp_high);
> +	of_property_read_u32(np, "i3c-pp-scl-low-period-ns", &pp_low);
> +	if (pp_high && pp_low) {
> +		hcnt = aspeed_i3c_ns_to_cnt(pp_high, period_ns);
> +		lcnt = aspeed_i3c_ns_to_cnt(pp_low, period_ns);
> +	} else {
> +		/*
> +		 * Each of hcnt/lcnt is programmed as N-1 (the PHY counts N
> +		 * cycles for a stored value of N-1), so pre-subtract 2 here
> +		 * to cancel the two implicit +1s and match the requested SCL
> +		 * period exactly. Clamp the pre-subtraction value so
> +		 * total_cnt cannot underflow when an unrealistically high
> +		 * scl_rate leaves less than 3 cycles per period.
> +		 */
> +		unsigned long cycles_per_scl = DIV_ROUND_UP(core_rate, bus->scl_rate.i3c);
> +
> +		total_cnt = max_t(unsigned long, cycles_per_scl, 3) - 2;
> +		if (hci->master.bus.mode == I3C_BUS_MODE_PURE) {
> +			hcnt = DIV_ROUND_DOWN_ULL(total_cnt * 2, 5);
> +			lcnt = total_cnt - hcnt;
> +		} else {
> +			hcnt = DIV_ROUND_UP(I3C_BUS_THIGH_MIXED_MAX_NS,
> +					    period_ns) - 1;
> +			lcnt = total_cnt - hcnt;
> +		}
> +	}
> +
> +	ctrl0 = FIELD_PREP(ASPEED_I3C_PHY_I3C_CTRL0_SCL_H, hcnt) |
> +		FIELD_PREP(ASPEED_I3C_PHY_I3C_CTRL0_SCL_L, lcnt);
> +	sdr_ctrl0_reg = aspeed_i3c_get_sdr_ctrl0_reg(hci);
> +	aspeed_i3c_phy_write(hci, sdr_ctrl0_reg, ctrl0);
> +	aspeed_i3c_phy_write(hci, ASPEED_I3C_PHY_I3C_SDR0_CTRL0, ctrl0);
> +	aspeed_i3c_phy_write(hci, ASPEED_I3C_PHY_I3C_DDR_CTRL0, ctrl0);
> +
> +	min_tbit_cnt = DIV_ROUND_UP(60, period_ns) - 1;
> +	ctrl1 = FIELD_PREP(ASPEED_I3C_PHY_I3C_CTRL1_TBIT_H,
> +			   max_t(u16, hcnt, min_tbit_cnt)) |
> +		FIELD_PREP(ASPEED_I3C_PHY_I3C_CTRL1_TBIT_L,
> +			   max_t(u16, lcnt, min_tbit_cnt));
> +	aspeed_i3c_phy_write(hci, sdr_ctrl0_reg + ASPEED_I3C_PHY_CTRL1_OFFSET,
> +			     ctrl1);
> +	aspeed_i3c_phy_write(hci,
> +			     ASPEED_I3C_PHY_I3C_SDR0_CTRL0 +
> +			     ASPEED_I3C_PHY_CTRL1_OFFSET, ctrl1);
> +	aspeed_i3c_phy_write(hci, ASPEED_I3C_PHY_I3C_DDR_CTRL1, ctrl1);
> +
> +	/*
> +	 * tCAS and tCBP default to a value derived from the SCL low period
> +	 * of the applicable bus context, clamped to the MIPI I3C minima
> +	 * (tCAS >= 38.4 ns, tCBP >= 19.2 ns). Explicit device tree values
> +	 * are used as-is; the binding carries the minima as constraints.
> +	 */
> +	if (hci->master.bus.mode == I3C_BUS_MODE_PURE)
> +		cas_lcnt = lcnt;
> +	else
> +		cas_lcnt = aspeed_i3c_ns_to_cnt(ASPEED_I3C_PHY_I2C_FM_SCL_L_NS,
> +						period_ns);
> +	of_property_read_u32(np, "i3c-cas-period-ns", &cas_ns);
> +	of_property_read_u32(np, "i3c-cbp-period-ns", &cbp_ns);
> +	cas_cnt = cas_ns ? aspeed_i3c_ns_to_cnt(cas_ns, period_ns)
> +			 : max_t(u16, cas_lcnt,
> +				 DIV_ROUND_UP(ASPEED_I3C_PHY_OD_MIN_CAS_NS_X10,
> +					      period_ns * 10) - 1);
> +	cbp_cnt = cbp_ns ? aspeed_i3c_ns_to_cnt(cbp_ns, period_ns)
> +			 : max_t(u16, cas_lcnt,
> +				 DIV_ROUND_UP(ASPEED_I3C_PHY_OD_MIN_CBP_NS_X10,
> +					      period_ns * 10) - 1);
> +	aspeed_i3c_phy_write(hci, ASPEED_I3C_PHY_I3C_OD_CTRL0,
> +			     FIELD_PREP(ASPEED_I3C_PHY_I3C_OD_CTRL0_CAS, cas_cnt) |
> +			     FIELD_PREP(ASPEED_I3C_PHY_I3C_OD_CTRL0_CBP, cbp_cnt));
> +
> +	of_property_read_u32(np, "i3c-od-scl-high-period-ns", &od_high);
> +	of_property_read_u32(np, "i3c-od-scl-low-period-ns", &od_low);
> +	if (od_high && od_low) {
> +		hcnt = aspeed_i3c_ns_to_cnt(od_high, period_ns);
> +		lcnt = aspeed_i3c_ns_to_cnt(od_low, period_ns);
> +	} else {
> +		hcnt = aspeed_i3c_ns_to_cnt(ASPEED_I3C_PHY_OD_SCL_H_NS, period_ns);
> +		lcnt = aspeed_i3c_ns_to_cnt(ASPEED_I3C_PHY_OD_SCL_L_NS, period_ns);
> +	}
> +	aspeed_i3c_phy_write(hci, ASPEED_I3C_PHY_I3C_OD_CTRL1,
> +			     FIELD_PREP(ASPEED_I3C_PHY_I3C_OD_CTRL1_SCL_H, hcnt) |
> +			     FIELD_PREP(ASPEED_I3C_PHY_I3C_OD_CTRL1_SCL_L, lcnt));
> +	aspeed_i3c_phy_write(hci, ASPEED_I3C_PHY_I3C_OD_CTRL2,
> +			     FIELD_PREP(ASPEED_I3C_PHY_I3C_OD_CTRL2_ACK_H, hcnt) |
> +			     FIELD_PREP(ASPEED_I3C_PHY_I3C_OD_CTRL2_ACK_L, lcnt));
> +
> +	hcnt = aspeed_i3c_ns_to_cnt(ASPEED_I3C_PHY_HD_DAT_NS, period_ns);
> +	lcnt = aspeed_i3c_ns_to_cnt(ASPEED_I3C_PHY_AHD_DAT_NS, period_ns);
> +	aspeed_i3c_phy_write(hci, ASPEED_I3C_PHY_I3C_OD_CTRL3,
> +			     FIELD_PREP(ASPEED_I3C_PHY_I3C_OD_CTRL3_HD_DAT, hcnt) |
> +			     FIELD_PREP(ASPEED_I3C_PHY_I3C_OD_CTRL3_AHD_DAT, lcnt));
> +
> +	of_property_read_u32(np, "i3c-pp-sda-hold-ns", &pp_sda_hold);
> +	hcnt = aspeed_i3c_ns_to_cnt(pp_sda_hold ?: ASPEED_I3C_PHY_HD_DAT_NS,
> +				    period_ns);
> +	lcnt = aspeed_i3c_ns_to_cnt(pp_sda_hold ?: ASPEED_I3C_PHY_AHD_DAT_NS,
> +				    period_ns);
> +	ctrl2 = FIELD_PREP(ASPEED_I3C_PHY_I3C_CTRL2_HD_PP, hcnt) |
> +		FIELD_PREP(ASPEED_I3C_PHY_I3C_CTRL2_TBIT_HD_PP, lcnt);
> +	aspeed_i3c_phy_write(hci, sdr_ctrl0_reg + ASPEED_I3C_PHY_CTRL2_OFFSET,
> +			     ctrl2);
> +	aspeed_i3c_phy_write(hci,
> +			     ASPEED_I3C_PHY_I3C_SDR0_CTRL0 +
> +			     ASPEED_I3C_PHY_CTRL2_OFFSET, ctrl2);
> +	aspeed_i3c_phy_write(hci, ASPEED_I3C_PHY_I3C_DDR_CTRL2, ctrl2);
> +
> +	of_property_read_u32(np, "i3c-sr-p-scl-low-period-ns", &sr_p_low);
> +	hcnt = aspeed_i3c_ns_to_cnt(ASPEED_I3C_PHY_SR_P_HD_NS, period_ns);
> +	lcnt = aspeed_i3c_ns_to_cnt(sr_p_low ?: ASPEED_I3C_PHY_SR_P_SCL_L_NS,
> +				    period_ns);
> +	aspeed_i3c_phy_write(hci, ASPEED_I3C_PHY_SR_P_PREPARE_CTRL,
> +			     FIELD_PREP(ASPEED_I3C_PHY_SR_P_PREPARE_HD, hcnt) |
> +			     FIELD_PREP(ASPEED_I3C_PHY_SR_P_PREPARE_SCL_L, lcnt));
> +
> +	aspeed_i3c_phy_write(hci, ASPEED_I3C_PHY_PULLUP_EN, 0);
> +
> +	hcnt = aspeed_i3c_ns_to_cnt(ASPEED_I3C_PHY_OD_DAP_NS, period_ns);
> +	aspeed_i3c_phy_write(hci, ASPEED_I3C_PHY_I3C_OD_CTRL4,
> +			     FIELD_PREP(ASPEED_I3C_PHY_I3C_OD_CTRL4_DAP, hcnt));
> +
> +	return 0;
> +}
> diff --git a/drivers/i3c/master/mipi-i3c-hci/aspeed.h b/drivers/i3c/master/mipi-i3c-hci/aspeed.h
> new file mode 100644
> index 0000000000000..7ff1f66b67cd9
> --- /dev/null
> +++ b/drivers/i3c/master/mipi-i3c-hci/aspeed.h
> @@ -0,0 +1,160 @@
> +/* SPDX-License-Identifier: BSD-3-Clause */
> +/*
> + * Copyright (c) 2026 ASPEED Technology Inc.
> + *
> + * AST2700 specific MIPI I3C HCI definitions
> + */
> +
> +#ifndef VENDOR_ASPEED_H
> +#define VENDOR_ASPEED_H
> +
> +#include <linux/bitfield.h>
> +
> +#include "ext_caps.h"
> +#include "hci.h"
> +
> +struct platform_device;

why need this? missed include file?

> +
> +/*
> + * The AST2700 vendor extended capability points to an in-house control
> + * block and a PHY programming window inside the controller's register
> + * space, plus the core clock and reset lines the AST2700 binding
> + * specifies. All of it is ASPEED-specific, so struct aspeed_i3c_vendor_data
> + * stays private to aspeed.c; everyone else reaches it only through the
> + * functions below.
> + */
> +struct aspeed_i3c_vendor_data;
> +

...

>
> +static void aspeed_i3c_bus_setup(struct i3c_hci *hci)
> +{
> +	/*
> +	 * Enable master clock stall: when the controller cannot keep the
> +	 * data pipeline fed it holds SCL low instead of underrunning, so a
> +	 * transfer pauses and resumes cleanly rather than aborting.
> +	 */
> +	aspeed_i3c_write(hci, ASPEED_I3C_CTRL,
> +			 ASPEED_I3C_CTRL_CLOCK_STALL_EN |
> +			 ASPEED_I3C_CTRL_INIT |
> +			 FIELD_PREP(ASPEED_I3C_CTRL_INIT_MODE,
> +				    ASPEED_I3C_INIT_MST_MODE));
> +}
> +

You already have aspeed.c, move aspeed's implement to that files.

>  static void i3c_hci_set_master_dyn_addr(struct i3c_hci *hci)
>  {
>  	reg_write(MASTER_DEVICE_ADDR,
> @@ -153,6 +168,15 @@ static int i3c_hci_bus_init(struct i3c_master_controller *m)
>  	struct i3c_device_info info;
>  	int ret;
>
> +	if (hci->quirks & HCI_QUIRK_VENDOR_BUS_SETUP)
> +		aspeed_i3c_bus_setup(hci);
> +
> +	if (hci->quirks & HCI_QUIRK_BOARD_PHY_TIMINGS) {
> +		ret = aspeed_i3c_phy_init(hci);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	if (hci->cmd == &mipi_i3c_hci_cmd_v1) {
>  		ret = mipi_i3c_hci_dat_v1.init(hci);
>  		if (ret)
> @@ -880,6 +904,47 @@ static irqreturn_t i3c_hci_irq_handler(int irq, void *dev_id)
>  	return result;
>  }
>
> +static irqreturn_t i3c_aspeed_irq_handler(int irq, void *dev_id)
> +{
> +	struct i3c_hci *hci = dev_id;
> +	u32 status, inhouse_status;
> +
> +	guard(spinlock)(&hci->lock);
> +
> +	if (hci->irq_inactive)
> +		return IRQ_NONE;
> +
> +	/*
> +	 * The vendor summary register ORs together the core HCI status
> +	 * (CAP), the PIO/DMA ring status (PIO/RHS) and the in-house block's
> +	 * own status (INHOUSE) into single bits, so each source is
> +	 * dispatched to the handler that knows how to service it.
> +	 */
> +	status = aspeed_i3c_read(hci, ASPEED_I3C_INTR_SUM_STATUS);
> +	if (!status)
> +		return IRQ_NONE;
> +
> +	if (status & ASPEED_INTR_SUM_CAP)
> +		i3c_hci_core_irq(hci);
> +	if (status & (ASPEED_INTR_SUM_PIO | ASPEED_INTR_SUM_RHS))
> +		hci->io->irq_handler(hci);
> +	if (status & ASPEED_INTR_SUM_INHOUSE) {
> +		/*
> +		 * The in-house block has no dedicated handler; just
> +		 * acknowledge its status bits so the summary IRQ clears.
> +		 */
> +		inhouse_status = aspeed_i3c_read(hci, ASPEED_I3C_INTR_STATUS);
> +		aspeed_i3c_write(hci, ASPEED_I3C_INTR_STATUS, inhouse_status);
> +	}
> +
> +	/*
> +	 * Unlike i3c_hci_irq_handler(), this IRQ is not shared
> +	 * (IRQF_SHARED is not passed at request_irq() time), so a nonzero
> +	 * summary status is always ours to handle.
> +	 */
> +	return IRQ_HANDLED;
> +}
> +
>  static inline bool is_version_1_1_or_newer(struct i3c_hci *hci)
>  {
>  	return hci->version_major > 1 || (hci->version_major == 1 && hci->version_minor > 0);
> @@ -931,6 +996,11 @@ static int i3c_hci_reset_and_init(struct i3c_hci *hci)
>  	 * Bit 0:5 are defined in IP version < 0.8 but not handled by PIO code
>  	 */
>  	reg_write(INTR_STATUS_ENABLE, GENMASK(31, 10));
> +	if (hci->quirks & HCI_QUIRK_VENDOR_INTR_SUMMARY) {
> +		aspeed_i3c_write(hci, ASPEED_I3C_INTR_SIGNAL_ENABLE, 0);
> +		aspeed_i3c_write(hci, ASPEED_I3C_INTR_STATUS_ENABLE,
> +				 GENMASK(31, 0));
> +	}
>
>  	/* Make sure our data ordering fits the host's */
>  	regval = reg_read(HC_CONTROL);
> @@ -1014,6 +1084,15 @@ static int i3c_hci_do_reset_and_restore(struct i3c_hci *hci)
>  	if (ret)
>  		return -EIO;
>
> +	if (hci->quirks & HCI_QUIRK_VENDOR_BUS_SETUP)
> +		aspeed_i3c_bus_setup(hci);
> +
> +	if (hci->quirks & HCI_QUIRK_BOARD_PHY_TIMINGS) {
> +		ret = aspeed_i3c_phy_init(hci);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	i3c_hci_set_master_dyn_addr(hci);
>
>  	mipi_i3c_hci_dat_v1.restore(hci);
> @@ -1191,6 +1270,11 @@ static int i3c_hci_init(struct i3c_hci *hci)
>  	if (ret)
>  		return ret;
>
> +	if ((hci->quirks & HCI_QUIRK_VENDOR_RESOURCES) && !aspeed_i3c_vendor_cap_found(hci)) {
> +		dev_err(&hci->master.dev, "required vendor capability not found in hardware\n");
> +		return -ENODEV;
> +	}
> +
>  	/* Select our command descriptor model */
>  	switch (FIELD_GET(HC_CAP_CMD_SIZE, hci->caps)) {
>  	case 0:
> @@ -1215,6 +1299,8 @@ static int i3c_hci_probe(struct platform_device *pdev)
>  {
>  	const struct mipi_i3c_hci_platform_data *pdata = pdev->dev.platform_data;
>  	struct clk_bulk_data *clks;
> +	irq_handler_t irq_handler;
> +	unsigned long irq_flags;
>  	struct i3c_hci *hci;
>  	int irq, ret;
>
> @@ -1253,6 +1339,12 @@ static int i3c_hci_probe(struct platform_device *pdev)
>  	if (hci->quirks & HCI_QUIRK_DMA_64BIT)
>  		dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(64));
>
> +	if (hci->quirks & HCI_QUIRK_VENDOR_RESOURCES) {
> +		ret = aspeed_i3c_alloc_resources(hci, pdev);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	ret = devm_clk_bulk_get_all_enabled(&pdev->dev, &clks);
>  	if (ret < 0)
>  		return dev_err_probe(&pdev->dev, ret,
> @@ -1264,9 +1356,15 @@ static int i3c_hci_probe(struct platform_device *pdev)
>
>  	hci->irq_inactive = true;
>
> +	irq_handler = i3c_hci_irq_handler;
> +	irq_flags = IRQF_SHARED;
> +	if (hci->quirks & HCI_QUIRK_VENDOR_INTR_SUMMARY) {
> +		irq_handler = i3c_aspeed_irq_handler;
> +		irq_flags = 0;
> +	}
> +
>  	irq = platform_get_irq(pdev, 0);
> -	ret = devm_request_irq(&pdev->dev, irq, i3c_hci_irq_handler,
> -			       IRQF_SHARED, NULL, hci);
> +	ret = devm_request_irq(&pdev->dev, irq, irq_handler, irq_flags, NULL, hci);
>  	if (ret)
>  		return ret;
>
> @@ -1301,6 +1399,16 @@ static const __maybe_unused struct of_device_id i3c_hci_of_match[] = {
>  	{ .compatible = "microchip,sama7d65-i3c-hci",
>  	  .data = (void *)(ulong)(HCI_QUIRK_PIO_MODE | HCI_QUIRK_OD_PP_TIMING |
>  				  HCI_QUIRK_RESP_BUF_THLD) },
> +	{ .compatible = "aspeed,ast2700-i3c-hci",
> +	  .data = (void *)(ulong)(HCI_QUIRK_DAT_INDEX_IS_ADDR |
> +				  HCI_QUIRK_DMA_64BIT |
> +				  HCI_QUIRK_DMA_ABORT_REQUIRES_PIO_RESET |
> +				  HCI_QUIRK_TX_START_THLD |
> +				  HCI_QUIRK_VENDOR_BUS_SETUP |

Can you convert .data to struct hci_drvdata, put callback function call
in here

	if (drvdata->alloc_resources)
		drvdata->alloc_resources(...)

	to avoid below pattern,

> +     if (hci->quirks & HCI_QUIRK_VENDOR_RESOURCES) {
> +             ret = aspeed_i3c_alloc_resources(hci, pdev);
> +             if (ret)
> +                     return ret;
> +     }


Frank

