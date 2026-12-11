Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761B0606A31D
	for <linux-aspeed@archiver.kernel.org>; Fri, 11 Dec 2026 19:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=A4mPMa7n
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmKX658kyz30Tf;
	Sat, 12 Dec 2026 06:34:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797017670;
	cv=pass; b=J1LyX58ZIvEnHsYyLn5Oye7wDIlf+/7GqGcMyrK6h7F9V8QK2XR4EpyHs4IJB4K6pqDV8O3pwDWN/LRk7hfh+R4GOgqxSd7LjCNyDAPlWPKeQVb/NRC+L7L+ltlpLkaLN2lXSBmjljEn1CuMoxl/NiscA8c9pFeSucfH5+NxQ+hqoBwxDt0Qj7EM086PbPCBPBHls7V39hW2Sa+rO+s3z5HTj7cqbuFb7fsYclylk2EzVTeGu9FhkvmDPCX0OMQ3uMYtUN3LlsIkj0gU10KA/xWWET2c8pv50zTErk8obcWskiGsQthMvQc7Yxixrbd0hsJgjq1XryT6MGzsca9GTA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797017670; c=relaxed/relaxed;
	bh=MWkE2mU2x9waKLABNq3rM/Gupz3a/p5in6FNNj0E7lA=;
	h=Date:From:To:Cc:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:In-Reply-To:MIME-Version; b=F0+Ytdbjahw5KZhHn18VG0ZflQ5i+xNF0NBWyGei/Py0iy64YEllZtKSWJQraVRHUPLcy0vopJzeSLrR9ux8g0aaLfWyGRqvkkE0fIq+J3PqJA+UU9KL9BQrzAcdsWMXYN+iflnlMytic/E559yyNyGe4S05KNdQreEhQ+/2DwMqZ9EgnCnqIkRIbfDZHFtGJiAxYapkmdoyBRrkkxIXHWnz9n3KISR0JxGH+HK3OZmQYhOX5nTkIqLExjH5F9B17yTde8VwEmQxQx76nvhaLfQ/xhJjlPU+FEwOqpGUt5i0tyjZhzjbPKmTGvwbbBtlbFmzQgIFd/2pcfN4AZhyIA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=A4mPMa7n; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::3; helo=as8pr04cu009.outbound.protection.outlook.com; envelope-from=frank.li@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=A4mPMa7n;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c201::3; helo=as8pr04cu009.outbound.protection.outlook.com; envelope-from=frank.li@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmKX45Cnvz2yjV
	for <linux-aspeed@lists.ozlabs.org>; Sat, 12 Dec 2026 06:34:28 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yQlfst2v8Z2IwB8RQSFK9bbwz0WU1gaUvNzrZ3c8OjUC3v6V98GJgnjVGLLjC32uquu8+6zXW4071XPlLk7xGjWnUfubVSsE0UN42Mq+m8DNbHnxoAADxRTrCYUlkmvNCgMf7uxjT3W5SMV1ITKnQywHOBkb1MqPKBEUlHuz0f6oJcyK8VZ9YL9yEsFjGoiFGEyY87LuY7Mpl7H1yxsQ70M7WuM8/Hk6mE+/BRIyn6PcQNd5SLDXnd8TWNcafAH/MIUyV+gvD3/VTWNyc8t2HLARwR4aUqvzhrKxRi1yxxG+c04fkJTDNFfituf0MIw1MlZ0uLQIhaVtC6ozRMTrrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MWkE2mU2x9waKLABNq3rM/Gupz3a/p5in6FNNj0E7lA=;
 b=RaJmY9xLiKaSfQnNSxI4ZmD7MS1xEEyy8vsROp+sldLefyimzIzQdVXzjEj0Y1ZsQ/VWoxjYQgg25xpm8pRJAgTGYRQ1ZvKW2dVyudNQfmJpX2jPQho7nBHLyoBtTdQ5C6ohwTGD7Mg8tmTfjxlq5MhUD0l7uqRNf/QeBGTwAVmjgHy6gMGJPRQyg5UTeSeDZL7Yexq5CwvZ81C9AWxLNm+w9jJQEedJqHOFn5s0KS4kD4Krfrppv7zgKhfMnIoG/5ieTSjjg+o94GdPXdw0RzW7df+qE3nMKdvgRxGDat5ws9V5RLtTHZRxyxbB9BDfSKxTFBMlZxFD0JFIODKMcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MWkE2mU2x9waKLABNq3rM/Gupz3a/p5in6FNNj0E7lA=;
 b=A4mPMa7nUIjJnn9cRgiU3eqYRPs/a4yGVY1xRc2AhPAtcD9I2MY2LsdbEKjFPQrj2grA/RO3AgwS6wqgKf7kdeDn+DtHwxBsrpUZ8n3c41roZrqdZdZNl3FYQ6uFUCzmcrq8y/VtdhKafYMa7jl09sEzhh8f2FVvV8yNLV1Am3zMnplCYnKu8x6VzVwNxz7C078RwT2msapR+2BQDvvMCC/mbcLk1GetRRS6vqV0zCvXLtoQ1/ij0j/oMxwms1zDL3MIvGoXGFB9eW1OTPFkQ0/zZCU15tQVT3dDUe9L0z7/jIIiWxiaEymdLHfz9VjSYEipbBulrxU5AhsQquRswQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by WA4PR04MB530977.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 19:34:11 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 19:34:10 +0000
Date: Fri, 11 Dec 2026 14:34:02 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Billy Tsai <billy_tsai@aspeedtech.com>
Cc: "Shulzhenko, Oleksandr" <oleksandr.shulzhenko@linux.intel.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	"tbevis@amazon.com" <tbevis@amazon.com>,
	"linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-aspeed@lists.ozlabs.org" <linux-aspeed@lists.ozlabs.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: =?utf-8?B?5Zue6KaGOiBbUEFUQ0ggdjMgMDEv?= =?utf-8?B?MTBd?=
 dt-bindings: i3c: Document generic bus timing properties
Message-ID: <axxQKtm2ZI6FIpPs@lizhi-Precision-Tower-5810>
References: <20261203-b4-i3c-hci-ast2700-v3-0-e8b9553560ed@aspeedtech.com>
 <20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com>
 <c8c02595-f61b-419d-8f71-3f540e3299ee@linux.intel.com>
 <OSQPR06MB7252AC140445A0B26107E9DF8B532@OSQPR06MB7252.apcprd06.prod.outlook.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <OSQPR06MB7252AC140445A0B26107E9DF8B532@OSQPR06MB7252.apcprd06.prod.outlook.com>
X-ClientProxiedBy: PH8P221CA0058.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:349::7) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|WA4PR04MB530977:EE_
X-MS-PublicTrafficType: Email
client-request-id: 99685792-b26e-4e9c-9711-07b6422de485
request-id: 07633e9e-9e88-4a0d-4070-08df57bdbaf9
X-MS-Office365-Filtering-Correlation-Id: 07633e9e-9e88-4a0d-4070-08df57bdbaf9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|19092799006|18002099003|22082099003|10067099003|261028144727099003|261022105027099003|261026140227099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	EICH0sKNJSaNENiMoawHyfYTUQE6E1nFeEs2ATmTuiuqeFzi5S5Ht03NgwjSJxLz2DvFphuD4iTRtjeowEaZYIZabZu3pop03KLfU60mWE3eyCuJ4wsxfGCtSyXf6lFqHpLVp7Sgv+Q4bqQ7p4hKfyj/iDMHpmgr4P2Q/47BiWmaj8vQVtpcPZqrKucgaEemOTA3ZkiJA5drhXttaBXwXrvgyFDiVD0jaLMNviY3OspUIi19a3Xkaj/FQowGEpsOqAnbp5P7Ufu6GMK8L7NiYC34uQAC+nt0KrkENTSny3ixLrsdyQfsPA9HAWTbfsqu08rPqIaEDuBj+IOTfsjgWWt2dJZfOTCDAUBqAR6GA35V4FPBSctcXeXM/ffn3dltQckBgMkldSoyZ5f21rHdXGtDGzdI8JhtBKD7VaV3MEKgQo3Vnn7NrHgJ1wuzylqKttpCDm+XQm95EBhRvKal8wt6DlucHBgW+EelA49HBPFjAVq+sg2gTtxpw91hLEF+tJUoGyud7L/RikLtgMJQNt5ogFmteqUzGJqgL4NxuMUf0+LVrPqITz10T1lUy2gzX/6dqDA1LJ4zYNKwAO+5kL17Zjqa4ieOraQ2mVJ/n3HeGU9OGUm4a2OF3BlyLDNPbKpAVJFmcoKyHcDiqU1EpUplGoKiLkXgMJu3PqIS1hY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?P6y8QylpNxtlYJM5yXpf8tDtUZzk0F7lLk4erydluzhDc//Xyk2bSW5MB0Ie?=
 =?us-ascii?Q?xLNB/n4qTlTxzDqaTHptuPPhCLkawrqqpCP9GGBzcNccZ8IxgDZIkBCoz9kI?=
 =?us-ascii?Q?xhhdxsjX0Scb26tid4QtFHWA4Qv+B5BD3gdQJ5KJxl2eTOlFNSM9G/qitlG5?=
 =?us-ascii?Q?8c5R+t04UbKl1LLTrPD+tY3cKw6iRNtUACg5TH8c7AT6G03g0A9tR4yodGGt?=
 =?us-ascii?Q?ruM/fT3lZaPkLAMJHTARwXhhqvQJM/0/7Wiz2z1nVTmekH0lPg9p98B7Tjkd?=
 =?us-ascii?Q?OcL667ywvt4gfupCgKjvbTWuUUNBy7xNYm2OEIHZGTjzWQ9HKPccA/aBHp15?=
 =?us-ascii?Q?juaUaTrzpsfKouTgqO/g7HbNgNwALTV/hG0wwcDsWLKTr+g3cSpVKaUjMQVa?=
 =?us-ascii?Q?lVA+hoNhFDVjQnEEUpFYuCGkj4eIVQRu9LNK4UnIIWMyMLaqmC77pcTrNLrk?=
 =?us-ascii?Q?dJYxOexnslz+/wytc+kB7opHGouDsApwTvKXYuXL8MPfwhqEr0n9c8WPicH7?=
 =?us-ascii?Q?lM69Z/BI0oNSlCthK8RJA/1NtC3enyHOQigoK0Th3stYiTXlgyftixR7ruEs?=
 =?us-ascii?Q?6Bz6vKis8D0CwYvDDliOK4pjj50SF9IABqXY7SAaX3SCBRa63S+kA8GJHGW2?=
 =?us-ascii?Q?kjsh38hH8xDtpqJNmP4QhPy1X1T1ZUNA5/+GFzWRPtH3/pgYpNP5NhyRFpbc?=
 =?us-ascii?Q?sSm7n4DvDyFq1UpHW8wsrvo6QWVJujAsmzoxEGs5ljgSgHJVQBKIkQxiVq/A?=
 =?us-ascii?Q?WPLdFzV55ThWwhh+fLUBqJQEjsmfxZjyRbXUAIXEdGNHJ6Scn/FK0g9gKfr9?=
 =?us-ascii?Q?GHm+FxIYUjmnfNsDUgA6T4UB4FuhAwqHtFNHYiPswXdon1JnhV2wku2yti8O?=
 =?us-ascii?Q?2UR1/CSCTJvPjvNnw72BELTxM2QKEkbxC8urZeZJsK0+qL+a2/9MuBQV1vx/?=
 =?us-ascii?Q?mDkO7d+vxAdg5kq2GJ7lbdnbqDAFeFbAa9ftEhgLTz+dXaEcovVHHhuN1E7E?=
 =?us-ascii?Q?a4s06Ayw+zjir0Y4Uv+RORWVjJbdKIrwVIOYJ2ymhvNMEB81k4OJj+XLKMdv?=
 =?us-ascii?Q?6M342fbhi1XAbaAl1TvBJi3+63jMAlw9vmk+tT8Bfy8MtyPaQHt3ltMxyNeQ?=
 =?us-ascii?Q?q7N+JcMTTvjEMaFbOu/mmu70/TCeLAptSfIV+zG6VemCxv5xwWR7ChxiCYqP?=
 =?us-ascii?Q?XnkwKiiMCiaiOCMOl8E0lGz2JoJT1V7eW7qKg50QBEn9uGmKwsIZD28Tk/JR?=
 =?us-ascii?Q?92snM2lmZpY+GziqZFtpypP5yWOKUKPkA9YN6ulPbnEPXPlngMERh89z08xq?=
 =?us-ascii?Q?bm2StW4aDSVW/V71yPsflhY168FfOhiQpjtMEATJVsWrDyQ2klVTFM2QkBil?=
 =?us-ascii?Q?qlFX6EPfrIozg+xnLhzruVYHhQjcMDcodr+yDOb2NHDjSEepju9d85QUneWg?=
 =?us-ascii?Q?DrbCr2nhtFteNUM0+Ltbactc/fG2GpAw/Ip5A/4LWcujFM4d7J7Mjd9c+PS5?=
 =?us-ascii?Q?8VDSoZu/77E/hMpp+KzgwBOM7QWE40Gt99NeNpdN67Ny1jgS4NR0xWwEp6TB?=
 =?us-ascii?Q?LEMTd184Dg9eXRUhOIkdwrJbXSQt7SygEVrZjQl0YwuZYPpkmqL/rJQsVWaI?=
 =?us-ascii?Q?w5zgCDpVfgTNl+sjFOkuDgsFZafThxG1M6jutCV3XRPISVpFKfrtuQhYyWX1?=
 =?us-ascii?Q?6C5ulCjMF+PoRCIbk3edBbrhfHxXS3z+hplj5l5IXWJqZ3iLsW2NbXhZaVFY?=
 =?us-ascii?Q?klP6KCMbyqM+7pZNS8qUNKkTxcZbw3uo9mto4hAziTKUrvcXYfGs?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07633e9e-9e88-4a0d-4070-08df57bdbaf9
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:34:10.8557
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +CgE/ZL2UslOOYTk7swZIdV0m5uzuuWf23KpKAzI2AepC9tjRs4N8i5iWAgd56efYMKTK8MK2LwWTDeoXetf748Tv/G4t7PawkAXaT5a76caLkn9SlQ3jhfuZDMH4w4n
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR04MB530977
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 10:45:24AM +0000, Billy Tsai wrote:
> On 12/11/2026, Shulzhenko, Oleksandr wrote:
> > Hi, would you mind submitting this binding separately?
>
> Sure. I'll post it on its own, with Frank's Reviewed-by and the
> description style fix he asked for, and Cc you. The AST2700 series will
> then depend on it.

Needn't post it single one if not other person depend on that.

Frank

>
> Thanks
> Billy Tsai

