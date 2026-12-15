Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BD9606A31D
	for <linux-aspeed@archiver.kernel.org>; Tue, 15 Dec 2026 11:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=qNGjtcZD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpZnz0WmJz3c6q;
	Tue, 15 Dec 2026 22:39:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c40f::6" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797334758;
	cv=pass; b=M1DK/Clhj0KyHysjW6VGet1wlfbjJkd0RvvtzmwVrndNy+BF4nkBJRcENDKs6StYPROY4NgXCqXSreAdeXBYt/LftSHLXKJPvhxR/cdByjYr/ppZ8qivOsrkVH3z9PgZU3WF5bnfLTj7AcuyjZQkyiusNQrbdUlKWMfGbEc2SA1JC275sGz1rcxdQznNF+Jf1SYTh0M7mBpogYoehzczZHtVdBt3ZzU1my/XIzkOI78anHFRbxgqeF4K0eORS/s+iau7vIAM4qt7GsUp2wtqs2sEAc2NF0LNQMO5ld8+riYEdhHAL5Wcy/pGqR/ydH5IobZbkZrjy2Zt3jLgG0zV5Q==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797334758; c=relaxed/relaxed;
	bh=wWFLKX76A6Wn1Vg1i0DfgC7XqP3QOO2O5LsEzmZpv94=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=Y4pJN9C5gCJ+P7FXD8yf8fHhfI9e3RPO3PXk4mXcu2T7jzTAKo8jsFKSEXx25G/fbyO8VzwR5PdhRyGBTte/lkH+daSQ0qyrPV1ge7VtlFXqt4t9B53S8Qauk2C9mcV3KQ51aE7/x6YetDNZ84Z/MeSahtWAioGnz8cP06rtWslZwE8U6B3vt/F8PlU8aLqhXKKNFutKZRi7VQRm6FWYOfG8NH/DHhVmkQs2UfWq6u2pHbDL3coHYBmmMU1fCt0FZK+Ve3o5fH7LC9jbPMQtYwmKNB2GpL2vCzla1eNTL8Z7WeV0tq1PGsLu6jv+Ny3GIu0Ac/OG5Y07sJNGaAsVgA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; dkim=pass (2048-bit key; unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=qNGjtcZD; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c40f::6; helo=seypr02cu001.outbound.protection.outlook.com; envelope-from=tommy_huang@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=qNGjtcZD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=2a01:111:f403:c40f::6; helo=seypr02cu001.outbound.protection.outlook.com; envelope-from=tommy_huang@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazlp170130006.outbound.protection.outlook.com [IPv6:2a01:111:f403:c40f::6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpZnx4Vzlz3c2h;
	Tue, 15 Dec 2026 22:39:17 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k0woLhF38x0Jx50T7mgELoVUL7bxY583eDp+93urrHmjJk+1e1oD9z59QVZ1lbOJrNWyoNBu4bN7pTF1fOuYsEYYBS/9GhVd8DHCxlZ23vXLwB2T/lFibVYyio5roOnriTJxMvF4xjTrL7RzxXMn0R4CEndcYQvuBZDRaK7R32kQW2xtm88oe3rObSbI6oBnrBZ81hRtqiLHzLeUkiR6WYp/0ZjF7Q+mgwHiWab8tuUQIDVhY3oKeziqm/hQ/y2+WTsCLHyXWDhuMsMiO1/FFealna3Y78ynUOgLfMQ1msGGFYvH5kU8XHxlDQDY4WVZd5X9wzw8vu6C8mRfofi0bQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wWFLKX76A6Wn1Vg1i0DfgC7XqP3QOO2O5LsEzmZpv94=;
 b=w5KE9+Jv3LroYma+oceEU2ZFkSWtU2m8TaF7nGwlxdzHdALF0wMaLFaTB5rGJu1QHxlteHf3Evd26o7+DhiX6GhfL9FNuEa1b6cmJWsij84lY5XVMoPchV9p81Ewbt24yIDdBz87u0QRo5VarBf/XTNGATctzZ2fKXJbnK1dqpFU96kCNzTv4Zm+bbSM0c06qXlVeEwWU2XEZMpIuGGWGiE3V0Q7aaii/G9XwLG7mRfo8aahkEVKuBVpZaIilKmWrQkjGNpKV4A4682B7xfQaUelNT7C4InRPylgvCIPUPET7Gh2elYABXLvt4ZEX2Y9sCKR0uEK400ztDRogLkuog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wWFLKX76A6Wn1Vg1i0DfgC7XqP3QOO2O5LsEzmZpv94=;
 b=qNGjtcZDGXve8B09M+guWO1qoDcrJS7mZTX0CRzdrSl7Bww4aD78bzCCBD2DYrswYIIcBy2JQq6Xwk1MXE1bP4/WOO1+s/b+eIuim0tsIbdMaKzztc1DLaMvM1xkpaYGe/D7FzX1jg5xkGO+sSkNUHbfmGEo03eVDXk3s9f7t+Chuor2qVzfQt2lJIiAP6jhVsih8IaafG5PGBj/7HEm21NQzpdl2fmVOOEzKVx8tXx8c7JIoyIE5VlfyKeCsY5oSy1BnFgIXK5LyG7SBmaJ3Z6aXy9dBHSDYlfjVrq86rkZteydk+q/wzzhthTtv3Khjc8dssxQTv8fKVN9IkQbcA==
Received: from PSAPR06MB4216.apcprd06.prod.outlook.com (2603:1096:301:38::13)
 by TY0PR06MB5756.apcprd06.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 11:38:59 +0000
Received: from PSAPR06MB4216.apcprd06.prod.outlook.com
 ([fe80::5531:5f0b:7cc0:f0b9]) by PSAPR06MB4216.apcprd06.prod.outlook.com
 ([fe80::5531:5f0b:7cc0:f0b9%3]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 11:38:59 +0000
From: Tommy Huang <tommy_huang@aspeedtech.com>
To: Felix Marti <felix.marti@microsoft.com>, Andi Shyti
	<andi.shyti@kernel.org>
CC: Ryan Chen <ryan_chen@aspeedtech.com>, Benjamin Herrenschmidt
	<benh@kernel.crashing.org>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>,
	Brendan Higgins <brendan.higgins@linux.dev>, "linux-i2c@vger.kernel.org"
	<linux-i2c@vger.kernel.org>, "openbmc@lists.ozlabs.org"
	<openbmc@lists.ozlabs.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-aspeed@lists.ozlabs.org"
	<linux-aspeed@lists.ozlabs.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: RE: [PATCH 1/2] i2c: aspeed: clear bus->msgs under lock on transfer
 timeout
Thread-Topic: [PATCH 1/2] i2c: aspeed: clear bus->msgs under lock on transfer
 timeout
Thread-Index: AQHdihvXSCP5zpvuAEufOqqBJApzT7dcwyWAgAAKYQCAAS80gA==
Date: Tue, 15 Dec 2026 11:38:58 +0000
Message-ID:
 <PSAPR06MB421674674C929F842959CEC2E15F2@PSAPR06MB4216.apcprd06.prod.outlook.com>
References: <20261212-i2c-aspeed-v1-0-eb797754ee51@microsoft.com>
 <20261212-i2c-aspeed-v1-1-eb797754ee51@microsoft.com>
 <ax_1-cCbG4Oddk1A@zenone.zhora.eu>
 <VI0PR83MB0590B936E1549AEE195C222CF2502@VI0PR83MB0590.EURPRD83.prod.outlook.com>
In-Reply-To:
 <VI0PR83MB0590B936E1549AEE195C222CF2502@VI0PR83MB0590.EURPRD83.prod.outlook.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: PSAPR06MB4216:EE_|TY0PR06MB5756:EE_
x-ms-publictraffictype: Email
client-request-id: e8250b65-a82e-4e7b-9aa8-76479264d9e7
request-id: 99d8b664-e994-405b-ee83-08df5aa00253
x-ms-office365-filtering-correlation-id: 99d8b664-e994-405b-ee83-08df5aa00253
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|4143699003|5023799004|56012099006|6133799003|38070700021|22082099003|18002099003|261026140227099003|261021123027099003|261022075727099003|261028144727099003|261026121527099003|261021121427099003|261022105027099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 Xq98+N+64GivnwHH60P59YHT4eQiWzHBlq38RDNey6SuIfVGKzOgKUXLsLCWnEhsAyv0ph6VmaTfe1nxDl4kGnqe4ZpSzi4yZ+fhWW/5iyGKHvvwJrhWwGWYx/NWCJNjnaskPbuUI5ktq7LbWfDxo1PyihK2IgBHGnnhWxFY1ipCG3IASM3uFcvsHX5f4hNFPKZArCbA1kUgTpY0ghecis/OGKSdb/rank/mSQ1+QLUBEvNeAAO4kAr6Z08gzesAMXjg+Xqcgpu1aWA0W2gQg9BZCLft17G1ZuHqdFR9X21Yw2TAcF/tZ52cLWrqsxweQaYjA4ojGtEFNUlh3YyltLtsKT30eAvCptmxZjLe+O54p/3Vs+0xp/kA13t67rNTG0U3BrKGtiaY7iZv9fOqn6wcq4ptlHXq/QGXWJSLYsSPCbmph6es3B0LdIgQ4jSrOqY12kM72TPT86IuUhAJQE7r/jWZhtzys6E7EDeUEe3truAyRc5tL37RczjMVxvqtpvoSYRILKl1BCTiy1jIHRIo7T9hAo3OENLniLooBZbl+R7CeDX7Cxlo3AFZVRZUQ1djsgCnIrihI7OmG/TgqA7pikex/ibgvgwQ/wTyd1M4BbRQrR9MvIZZ8duTBS22vbXl1eN1ryfT3/uYwIx3CPwQgrSb08hwSMmOCcrly57OqC+m3QPEvLu2fvtbRJzY6n7W9O7tSsYk4n4mqRqef0T0dGKwYTHr/0h6eVsSt1k=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(4143699003)(5023799004)(56012099006)(6133799003)(38070700021)(22082099003)(18002099003)(261026140227099003)(261021123027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022105027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?hylzEVqsj2SoIXhCa8t0Ajl5I0Wi1FDixUuXiypo/4S6btUOm0ZHo3AwswKr?=
 =?us-ascii?Q?U5X9DUkW4bgjoDLmidg8AFoe5zDMAZEchujIViOL7l6FdRzAWmPLqRGtOKnf?=
 =?us-ascii?Q?Y6rhNXgcVmcrFO2/1uOwDROWOrPwW8OxlOo9rD+j2hmCSmXohF46tzE/Q4HO?=
 =?us-ascii?Q?vmFGZOWK+icKMfOi7vaN/Eou0MHRdcuPVSizf9tcL8gWxYbsbj0tkRwe1TEd?=
 =?us-ascii?Q?Enoq8RTMGujwp7qAx3B8hKEAy388jnAEWdYDaylT/CoCiXDZun5zF4thQcpj?=
 =?us-ascii?Q?icIt/fYv+/mva+j3iyAwK0iIwX+MHDrhYRWU/tcXvI1tEpW+85QUlMzvZljM?=
 =?us-ascii?Q?b28qi2KzUfAf1bWtyeSe1t2Q0sXFjAqfsdPtLnXD2wwlgZCaZuvtncSpLt6X?=
 =?us-ascii?Q?Z1btIxgVQl6J5cY8KvRXcaeBXXzYFiEykJn73bio0HPRFi1bB43Nn8X2tpns?=
 =?us-ascii?Q?BUzgLrhHhgW3wYVc6UXXChLiRZdA5Wjr1lIQLntR4i/49akfThaY7xWQoZs6?=
 =?us-ascii?Q?dKkGJbFK+yKo2JgB9s2D5GxDKh5toBEd3jvik1AytpI3UKVbWDcKJ5QoDdLh?=
 =?us-ascii?Q?7qw3AQ/QSKYZcnmHZxdYubvVqMtl5ySNCJSWgxmLfUNJfq00GUpsiGUlsf8r?=
 =?us-ascii?Q?sU/BIZ4VvQUnujvd+KGR0kmEZn1O6uad0McOtSyTMzUuSvZ8CBOtAd2WYVin?=
 =?us-ascii?Q?mbnANBGiQRt3yQT+dsSneyTUkEeEt+ZtNwGmYBQeGkc/JaE6/e6YJKtNjvzA?=
 =?us-ascii?Q?NHbnHgOJdrEZL0WzmP5FH9AdakCw8sclQH2B3jMTVq61pMJ424UiK/wMxhhN?=
 =?us-ascii?Q?lrmXISy3vEguVpqZiEghW2R8qqr5WOyvArZAua1PNLZfopz0bYwaMZpnS/aG?=
 =?us-ascii?Q?ZDLolXrEP0UGbIlYM0oLJFwSzskQH3pVwZzHkNUJuiQCkoJZLJ2h9LrwzZm5?=
 =?us-ascii?Q?SbFgWaeezjDNly8c7pCZI2Gmt4raph9tk1SvUox6hE8jMWRldVbNodr1vpIv?=
 =?us-ascii?Q?kcHYq7KzDZH1qRjLfT46ztoXdrl3gLRX76X3fPmOhho/Fi9ZwE9yowdIy8UJ?=
 =?us-ascii?Q?XgWxE8o77VzelguAH8PlURxaf8CRpBwe5Ff1SQ+YO6D6EpACYrooG5uq6p+e?=
 =?us-ascii?Q?2/5wh+H3pH1tgXjv6qa81xcbHzU/sX08YxejYIVN1GeHywiuSGLSE7JrFziU?=
 =?us-ascii?Q?h02bAgnV02YDcF1BSlNcw4QjmV26JsQTpNpW1adpVqgu0bNGjgNUds0p1380?=
 =?us-ascii?Q?EmLBmGAXYAyR3l/+mtgQpz3t/8YVGRpNdUeCXq2FZVE5R3X/NEGrblONx/XF?=
 =?us-ascii?Q?6NEJS3gbIfKH0ieoeH5AXrVoraCU80LDtCO7g5UFzZyos6zy64OQcVikRXhX?=
 =?us-ascii?Q?hKSsMO6vVLHWVmwgg3llt+alNliZdEyzNnmmVl7ukbd8vSDg+kJ1p49qJBek?=
 =?us-ascii?Q?GR8WaRVg103uwfU/579e7KYMxypfTRnLvc+NtCevZJui5XiD226pzQFVtJzL?=
 =?us-ascii?Q?E1EG+4nqKNB8dZBAWgkte81gLNXTNniwdgcT0NEDINTg0JArFflSbqfadbiR?=
 =?us-ascii?Q?xqtcscyjoga/OUPBt9HSbHHzy9O5CaI0qF1iAGtNybrt5ssZzN7rtZwPlfMI?=
 =?us-ascii?Q?uMcMHw9E8Y5rl5uoi7gN0aCgCPhZb63yGO99V77VrYfcDCXmGLxCmGOIeZPJ?=
 =?us-ascii?Q?1i9Nst7xTm7NEydVdCHO1AMnnus/hny4LcmKgSkFMQb8Wu0LxFJBxByvK1py?=
 =?us-ascii?Q?S6z79DEoQg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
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
X-MS-Exchange-CrossTenant-AuthSource: PSAPR06MB4216.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 99d8b664-e994-405b-ee83-08df5aa00253
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 11:38:58.9873
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ZX1zonQ1Cp91roSE6xl+uMpqDhoeqXywPoN/j5fNHjNsUS5cFabFDlLfX4h25Mz0UzYQVmfMnRwKaR/6Kiqum0nLdLLfTscYcAbXoFVNDxA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY0PR06MB5756
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Felix,

	Thanks for your patches.
=09
	The existing timeout path already resets the I2C controller, except when b=
us recovery is attempted in a multi-master configuration.
	During reset, all controller interrupts are disabled and acknowledged unde=
r bus->lock. The ISR also acquires the same lock before reading the interru=
pt status register.
	Could you clarify how a pending or delayed interrupt can still access the =
stale message buffer after the controller has been reset?
	Is the reported race specific to the multi-master recovery path, where the=
 controller may not be reset?
	It would be helpful to provide the exact execution sequence that leads to =
the use-after-free.

> -----Original Message-----
> From: Felix Marti <felix.marti@microsoft.com>
> Sent: Tuesday, December 15, 2026 1:31 AM
> To: Andi Shyti <andi.shyti@kernel.org>
> Cc: Ryan Chen <ryan_chen@aspeedtech.com>; Benjamin Herrenschmidt
> <benh@kernel.crashing.org>; Joel Stanley <joel@jms.id.au>; Andrew Jeffery
> <andrew@codeconstruct.com.au>; Billy Tsai <billy_tsai@aspeedtech.com>;
> Brendan Higgins <brendan.higgins@linux.dev>; Tommy Huang
> <tommy_huang@aspeedtech.com>; linux-i2c@vger.kernel.org;
> openbmc@lists.ozlabs.org; linux-arm-kernel@lists.infradead.org;
> linux-aspeed@lists.ozlabs.org; linux-kernel@vger.kernel.org;
> stable@vger.kernel.org
> Subject: Re: [PATCH 1/2] i2c: aspeed: clear bus->msgs under lock on trans=
fer
> timeout
>=20
> Hi Andi,
>=20
> > Thanks for your work here, but I'm a bit sceptical about accepting
> > speculative patches generated with the help of AI.
>=20
> That's fair. This came from an AI-assisted code review while we were
> investigating I2C timeouts on AST2600. In QEMU I forced transfer timeouts=
 for
> 1/2 and tested unbind/bind for 2/2. Neither test reproduced the failure
> described in the patch.
>=20
> Our hardware logs show controller resets, but they don't tell us what tri=
ggered
> them. I don't have a field trace showing either failure.
>=20
> I'll defer to Ryan. If he doesn't think the evidence warrants taking the =
series, I'll
> drop it.
>=20
> Thanks,
> Felix

