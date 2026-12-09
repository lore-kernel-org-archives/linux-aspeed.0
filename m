Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA1A606A31D
	for <linux-aspeed@archiver.kernel.org>; Wed,  9 Dec 2026 18:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=eOz0rYV7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl3Xj1w0bz2ySb;
	Thu, 10 Dec 2026 05:00:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c20a::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796839237;
	cv=pass; b=jIw7cbB4LvayLh0wLLM0YO3Ls6V1IlIzhq35CAtuO9HaEiaELtQfzKx/2t2Xa2x/8F9jVFcGzZDEAR740/gEy1hOee4+Kxq5pLQjmKmbgH02aVQuCptqb+KN54sWeWvftifOWaK4wlYWH9l0+Nmh/EiuBHeDahDEbh/KJ5AYkL/890SHyTzoXUjrvWXBrlDgx+9qJnP+xgqGUxgBJOgcZAvv8wjrHLWtenXkp7I+2BtiD4K/ixb02VkFo/Vn3BxTCFLaU0VwXUNkntEJcNcH+v28VsEsCMBtwdO4Hgf6t8cnB4c+zHMgAyyI58Ekc5TrkN1tQ0+LLxLn01JWgz5DCQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796839237; c=relaxed/relaxed;
	bh=TQbf+k8w5zuQmhmKlsSCcrf1Juz+37GpbrDJ9X7s8wI=;
	h=Date:From:To:Cc:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:In-Reply-To:MIME-Version; b=gfUPdlfrrsjpZ9mCq55YT1yo8I3yX2i/h6XyIHVwewbPBfQxgEQ6nYWVpC6BsKI4XAoKgBR0hzB7dR7V7p+rzBsP67Tvlr43P+YBLkcc8Ugpr6QT8VziifLvSUHBeMxnfVtJqVS+YIvZICHdnXbh5leRkp1OWO+Y+0sNLDN5Fcq85cBOJEua3i2Z0HzcR0HfIBDDhP3ysvVncPJuAtSWPndecSszUfIfaDgT/ERvuqt5bkrBjI28PpqZRV5avROQHUL76hyknM4v+8L2KgaA9cTecPFxYnVU8uzhAaDucpJkUmfk2M2ubs9enPq4a5B6t5nZrcu4b3teP2dqP2DKOw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=eOz0rYV7; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c20a::7; helo=pa4pr04cu001.outbound.protection.outlook.com; envelope-from=frank.li@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=eOz0rYV7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c20a::7; helo=pa4pr04cu001.outbound.protection.outlook.com; envelope-from=frank.li@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c20a::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl3Xg3rglz2y2h
	for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 05:00:34 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JVQKWJNhWv19eDjNMefdy6VaIhOEu/ncR7DDMq2X8GIJfK/VXeM9OKq+4FGcACwq6e0s0+ulQm0Hi1bSZKL3nVtjciwYq+ofEkHL58+N69AV0MUJyluHVTTMJbkMtJvENJpRp4wLo1Txz7LvLOsa0NtZpOo1jjZAPTJYFMFGbCYN8LR/FzHcrPy+jEaEZX1ny40pvFBRlZNptB1TPedKob6YgD+zykpR0LcXOxXinS5KhKoID7B9ezVZPwY15jiAwSfbAlGsCSs8MLZl7nT2i6Eo5Y0lDqAjFhcBnjxTrc3E1P1niQlaDu6T0gVVJuoPUa0O9JRkQYrTB6BAu/yO5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TQbf+k8w5zuQmhmKlsSCcrf1Juz+37GpbrDJ9X7s8wI=;
 b=clF2fIDtQgu9lj7FyrYiIloam2M6nPvJxUkBl2DhtiKn8l3KoQMJfsm9fd/Nap9E2bisVlXAOzwFlnPIuCShZgK3UCp734U9ayft/UvR2vQtNqLI8Zdskb2c0oaGFDxICFh+HrasytCn+FA7HaYtHPv/NBm8/6hHAaCSjcpAHBAg3MvDDthvLUKeM8iB3yoBk44H1/J3ZixfTqLrKgr0VP3/RjzmmkESWeWu7oX1Oas7qvovYLSHnNzCBukl4D18Is/y4sfxHCxEWGTCDuHN+fz/3mmlIgQ2dRwJ1lWTXbmM5YcN0ruJ9YXIjdYuEz74yXj7PxVQtdNaaCxOfSu4tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TQbf+k8w5zuQmhmKlsSCcrf1Juz+37GpbrDJ9X7s8wI=;
 b=eOz0rYV7Q631NJhPDPDfJhQS7tPNx2GUp9pq9INpdFNbxEpXReuAnXJeznmXddMLlxyAm+skC9Qa9q+1ZRK9cj7c8AotwhaoTAlIeZq+u7kx8gYBsi1dfl4pqBff9ZbqgeVWpM9FKUNOmosoiDPTxsmM4whDtzFiLW+edGSoL39MXJ5bwVC/gmLY6Q49we6Y9caInSIhUlnod82hm9ydQ38DLCaSMwFeiroOg4XWgGrN6OTsv6SD22g+0R8buSADYEdMyJZVEILuKspMhG/jBBIe6E0d+6sUCrfYPX8KEg3QCg7wDnCZPXzMV6yiDC3Ko1CpvjAFW5+tfM0uaNutgw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB9PR04MB8480.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 18:00:16 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 18:00:16 +0000
Date: Wed, 9 Dec 2026 13:00:07 -0500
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
Subject: Re: [PATCH v3 01/10] dt-bindings: i3c: Document generic bus timing
 properties
Message-ID: <axmXJ3hBexNS-3Pq@lizhi-Precision-Tower-5810>
References: <20261203-b4-i3c-hci-ast2700-v3-0-e8b9553560ed@aspeedtech.com>
 <20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com>
X-ClientProxiedBy: PH7P220CA0024.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:326::11) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB9PR04MB8480:EE_
X-MS-PublicTrafficType: Email
client-request-id: 807805de-187b-4759-9f83-175bf806e348
request-id: 8a8bb431-9179-4a34-79e9-08df561e47f1
X-MS-Office365-Filtering-Correlation-Id: 8a8bb431-9179-4a34-79e9-08df561e47f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|366016|376014|1800799024|19092799006|261022105027099003|261026140227099003|10067099003|261028144727099003|56012099006|261102123227099003|261009223027099003|261022075727099003|261026121527099003|261021121427099003|18002099003|22082099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	Y874Np46Nen7PjhJHscpn4qmRf5yYvL/5mwd3OVH/n+DAJ8ESMlmHb+HdMCSJWxb3D2VZslOcymuqayU/UtBP/qYMygNfqv/tyS+a8LVAuUKS62u08ixWjA9sf8JLOT5ujHLJrp0nOJc+jfqIYoiFqnYuSRwqBoAI5EaE+yrkU/Yp24MSxCM2BKMerWBeF8fCd9cbZvAWWsnSuvqOla5rKYAN8NGHKb4/jLYnrmkeylt4REx0/v0AqUjnBymFt6sZO7JjslpvTltyaiS4kRukN728YRDPApHNVNUSDCiZmwK+vIBLmmuLCKQX/F3FP3ZsMKCBZOGpEXA5ynL5S5yW71OPY94fuwflXHy+nchOhzwBSZRhKj7Ff62l8pBsvg7dmZswLyeVqTVaNtL3lofBSkCXsqilEkZh+ziv7vAKnAm1gu66Nk9B0Hp75ckSXjU3Aj9JYhHjvKiJc2K7M7GxId/4+eJOZqsV4KAFbkhsgXBWBezRSjL3wbgfLYcKCjsp8wk5JUrSHVM5yeIDSF6ROjlDyEA8VktjfiNC+/+nQ2YdQnqskFSA/0WH+Nnwh7KD7iBZ3gbWT0a08sTAMhKL6So/wi7ZFt6D5qZKsJH1sqgD9u8h2w2bH5uJaaOdrOFoVl4YInPeaZ09+RFXNgaUYwTSmTUnxGKd+gdECMk+E8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(376014)(1800799024)(19092799006)(261022105027099003)(261026140227099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261009223027099003)(261022075727099003)(261026121527099003)(261021121427099003)(18002099003)(22082099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KOwu5cZpBem2jgBLznsMfVV9tfDM8XKiXtkw78mZrU8dsyju0d5ITNnBRbae?=
 =?us-ascii?Q?I6n5ANogR85cbJZBBUSxg4P+LZLhO4RIXaZ3jWN9PBIS7J/6LwKKovW8dPGz?=
 =?us-ascii?Q?6oA66QQZhx9dgFMiB2xTS0Avw8WXXVZSYzFScJlF3aBWDgKnOASSJQwapNLo?=
 =?us-ascii?Q?9r9GD1Omuj+uu4Mlxpi0yatJELJ78ljHfUCfUHgzs3dcYI25nLEGTot9yII6?=
 =?us-ascii?Q?I00Y3NdBQYDQxVgNnjROcklALLhGDLcZ87ZSIFoATjqra79kkD3NLEwgk8wR?=
 =?us-ascii?Q?WeRKlf6VTgPqH6E7h2tkQG/rHQWuhBA1Rn4o7wjZPjR2GfRYiVTtAnCqBr7b?=
 =?us-ascii?Q?Ntzt3Roe1UFAyJIWtcNN6shQ6fEjyctwJtTLV3vU2HzOpKB5j/l6lY1+PVkp?=
 =?us-ascii?Q?Fixw9Y7DlWfw0TcAAKLnH/gwjih2PUxnI8c0T9qBGoHMZH0LsopCc0tZiTTQ?=
 =?us-ascii?Q?o2BQAzlv7MisaHg1nFgc4wV3hiHmfDCidhQnddeYTENjP1sKbNrrJLnWIih+?=
 =?us-ascii?Q?l/HJzB7HBmQoiclYLm195hCFhORh+Fh3e+MvdiaCuUj5KycWotnxCWHpo2Ln?=
 =?us-ascii?Q?o2nDqHoMy5OKJT5NGne4lKGGiKs0Pzs8+34ngPEoqZLu58M4x3ZQt6j6N9ML?=
 =?us-ascii?Q?RgP6oU9zivG58kGUEddPYCeM/x1OFHcmkSe4XkoDqJl7xTN/3FkZ9X64mhTu?=
 =?us-ascii?Q?8cdAEQlFDC5+WFn19ah2eEOwoNjbi8ASDKIHz/x81LJTkV5Jctcc+RPYfhzj?=
 =?us-ascii?Q?5dAQLSTRzPwBNHxEc5XicM2PuxsVapvXX9Ck1tm+JpMPBgWX2CcUnKzP/uVc?=
 =?us-ascii?Q?6OaHcQI2McmWTSnDE5/SZ1HwOWHFrOATMHvr7XNlpqhx90gIVBkFZDeryouv?=
 =?us-ascii?Q?wuI7PATcLP5JZozJFzL4KII96XeaOS5lSz/P9VyWshj/puogaqMKXQ2CnWdY?=
 =?us-ascii?Q?dIN/IdLefD40W4wuJ4UPljawOIPRYc9N/WMhrKTVlF8Ih5xGYG+HPK9ErZSx?=
 =?us-ascii?Q?6NfmOnaY7df9R4dqhWWjma6aN9AXjYYnVp/3RoD4KROlrsDHeHDl+5mKYnKx?=
 =?us-ascii?Q?y8nTV88gfiTUd80wbw0l1vcLz0CN6/2JbOUhe1kmWUTEwPQKxDsN1PFXvfZp?=
 =?us-ascii?Q?R7YhP37G1hNWNDezMKxztpor4zeyHEU5N6k+SGnAbOeTYWve+5eOvUe9/028?=
 =?us-ascii?Q?PYqAHzKeJOorw5SAPvK0qYZ680HEXn/IJkMAzolbGibZ1jDzSO0ZCU+4DCsQ?=
 =?us-ascii?Q?J7X7b6z0t342UjhjpKhGCsZLEPrd5xRR2cXLIFPY6iRb1nZg4v5XbVaFHcae?=
 =?us-ascii?Q?DMYMV7jNJrhXa7EjKhBdHNejLBa0JGqxm/3d0sqVGC21ZzsaIIAgS07mu+Jv?=
 =?us-ascii?Q?gPMxL0vOYSP50FmJeYvfmZB0NMjUhGaEAF+W/yA4NvGnDqj4cjL+RWjPfIE5?=
 =?us-ascii?Q?EAWOF1dr2+PDaNzHG0bSoqob17TuEF3L1xa9qgW1bLRxbYvwWtdZWzXNbAMc?=
 =?us-ascii?Q?crbAb2Ls2UUMiS0x/LROKeL9ON3rRdv8uN/mvp2Y/zsZxmdVSIVYQfiJ1Rfy?=
 =?us-ascii?Q?2e8Vs1C85gBY5YPs7uYmRUDEhBEq0MZ0Gv+r2oTXtyhiwKn5oJJ2XOya5LmI?=
 =?us-ascii?Q?HP/E/iZ0W6u4CZKvs448Ik5ulO0lENSD61qN0nLKrSZ8AQCRTvUZCzHi2bIb?=
 =?us-ascii?Q?Qn/+fgdio2V5Mo9vsblyFwQySzRb5SBJeOSN9w7lJ2FlRfTA3O+GE8cRelr4?=
 =?us-ascii?Q?kkLxMkOsIhtvbqMo30yzstH3EtAYui903oNMmBs+w32C0w5Ul99T?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a8bb431-9179-4a34-79e9-08df561e47f1
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:00:16.6903
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OBYOZjZF91mFDxN+xlf+spR5nsTh8rImvndUJNNAhYjp9hJHCuYWNUWYwQNBhpncGFZS7GcS12SEHRVM7IykSVqktC/xNPJi2z4jojdLSzpK0N1cEL2L/wJkaFRzb1cQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8480
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 11:07:26AM +0800, Billy Tsai wrote:
> The push-pull and open-drain SCL periods, push-pull SDA output hold
> time, and the tCAS/tCBP periods around START and STOP conditions are
> normally derived from i3c-scl-hz, but board-level trace length,
> pull-up strength and capacitive loading can require different values
> than what that derivation produces for a given board.
>
> Document properties to override each of these independently, naming
> them after the MIPI I3C Basic Specification v1.1.1 timing parameters
> they adjust:
>
>  - i3c-pp-scl-high-period-ns, i3c-pp-scl-low-period-ns
>    tHIGH, tLOW: Table 87 (I3C Push-Pull Timing Parameters)
>
>  - i3c-od-scl-high-period-ns, i3c-od-scl-low-period-ns
>    tHIGH, tLOW_OD: Table 86 (I3C Open Drain Timing Parameters)
>
>  - i3c-pp-sda-hold-ns
>    tHD_PP: Table 87 (I3C Push-Pull Timing Parameters)
>
>  - i3c-cas-period-ns, i3c-cbp-period-ns
>    tCAS, tCBP: Table 86, Figures 144/145 (I3C Open Drain Timing
>    Parameters). These carry the protocol minima as constraints.
>
>  - i3c-sr-p-scl-low-period-ns
>    The SCL low period held while a Controller stalls the clock in
>    the T-Bit phase before a STOP or repeated START, per Section
>    5.1.2.5 "Controller Clock Stalling" (Figures 19 and 20). The
>    specification describes this requirement qualitatively and does
>    not assign it a dedicated timing symbol, unlike the other
>    properties above.
>
> Any property left out keeps the derived default.
>
> Signed-off-by: Billy Tsai <billy_tsai@aspeedtech.com>
> ---
>  Documentation/devicetree/bindings/i3c/i3c.yaml | 89 ++++++++++++++++++++++++++
>  1 file changed, 89 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/i3c/i3c.yaml b/Documentation/devicetree/bindings/i3c/i3c.yaml
> index 5603f2e7807d..7bbc6a66cf88 100644
> --- a/Documentation/devicetree/bindings/i3c/i3c.yaml
> +++ b/Documentation/devicetree/bindings/i3c/i3c.yaml
> @@ -57,6 +57,85 @@ properties:
>
>        May not be supported by all controllers.
>
> +  i3c-pp-scl-high-period-ns:
> +    minimum: 24
> +    description: |

Nit: suppose use > should enough to maintaining line breaks on double line breaks

Reviewed-by: Frank Li <Frank.Li@nxp.com>


> +      Push-pull SCL high period override, in nanoseconds (tHIGH, MIPI
> +      I3C Basic Specification v1.1.1 Table 87). When undefined, the
> +      value is derived from i3c-scl-hz.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-pp-scl-low-period-ns:
> +    minimum: 24
> +    description: |
> +      Push-pull SCL low period override, in nanoseconds (tLOW, MIPI I3C
> +      Basic Specification v1.1.1 Table 87). When undefined, the value is
> +      derived from i3c-scl-hz.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-od-scl-high-period-ns:
> +    description: |
> +      Open-drain SCL high period override, in nanoseconds (tHIGH, MIPI
> +      I3C Basic Specification v1.1.1 Table 86). Open-drain timing is not
> +      a function of i3c-scl-hz; when undefined, the controller uses its
> +      own default.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-od-scl-low-period-ns:
> +    minimum: 200
> +    description: |
> +      Open-drain SCL low period override, in nanoseconds (tLOW_OD, MIPI
> +      I3C Basic Specification v1.1.1 Table 86). Open-drain timing is not
> +      a function of i3c-scl-hz; when undefined, the controller uses its
> +      own default.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-pp-sda-hold-ns:
> +    description: |
> +      Push-pull SDA output hold time override relative to the SCL edge,
> +      in nanoseconds (tHD_PP, MIPI I3C Basic Specification v1.1.1 Table
> +      87). When undefined, the controller uses its own default.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-cas-period-ns:
> +    minimum: 39
> +    description: |
> +      Clock-after-start (tCAS) period override driven after a START
> +      condition, in nanoseconds (MIPI I3C Basic Specification v1.1.1
> +      Table 86, Figure 144). When absent it is derived from the SCL low
> +      period of the applicable bus context, clamped to the protocol
> +      minimum.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-cbp-period-ns:
> +    minimum: 20
> +    description: |
> +      Clock-before-stop (tCBP) period override driven before a STOP
> +      condition, in nanoseconds (MIPI I3C Basic Specification v1.1.1
> +      Table 86, Figure 145). When absent it is derived from the SCL low
> +      period of the applicable bus context, clamped to the protocol
> +      minimum.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-sr-p-scl-low-period-ns:
> +    description: |
> +      SCL low period override used while extending (stalling) the clock
> +      in the T-Bit phase before a STOP or repeated START condition, in
> +      nanoseconds (MIPI I3C Basic Specification v1.1.1 Section 5.1.2.5
> +      "Controller Clock Stalling", Figures 19 and 20; no dedicated
> +      timing symbol is defined there). Kept separate from the push-pull
> +      SCL low period to satisfy that requirement. When undefined, the
> +      controller uses its own default.
> +
> +      May not be supported by all controllers.
> +
>    mctp-controller:
>      type: boolean
>      description: |
> @@ -67,6 +146,16 @@ required:
>    - "#address-cells"
>    - "#size-cells"
>
> +dependencies:
> +  i3c-pp-scl-high-period-ns:
> +    - i3c-pp-scl-low-period-ns
> +  i3c-pp-scl-low-period-ns:
> +    - i3c-pp-scl-high-period-ns
> +  i3c-od-scl-high-period-ns:
> +    - i3c-od-scl-low-period-ns
> +  i3c-od-scl-low-period-ns:
> +    - i3c-od-scl-high-period-ns
> +
>  patternProperties:
>    "@[0-9a-f]+$":
>      type: object
>
> --
> 2.34.1
>

