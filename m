Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B8A606A320
	for <linux-aspeed@archiver.kernel.org>; Wed,  9 Dec 2026 02:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=EEMv4y6z
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkgKy3yBRz2yjV;
	Wed, 09 Dec 2026 13:49:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c406::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796784598;
	cv=pass; b=HGVt/gx7FX2FvOspoPWI3SmmiHvYfhWh8oc9MUAgwATQU7n8rPIeHmWg+62KUCFyyhmyTrEtlP4jQqSgqoTTg5aYTw79kfbje33v+wvqCAUey6IU5gp0lBVVLuDY3Q5FjHLYOx2LNKsax7JoqfWe2UE1ipHT/gKw28bBWEee69rkN8qGQMKs4WSOssCd5VEEPpofURIvSPgLJd5vXNHrfpwqFfph16XQofGfnwjIN4jnVUngmISJ0aedIc+RHzgiVjZNshyqko9/Aj/ry9ByD/ci1nnscgRNCf8QBUKzXzXFukJdTqQuEEV1fs3aoOD74owWk9oyGcxwlA6mCQvWcw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796784598; c=relaxed/relaxed;
	bh=CVXWNE95ymS9xIqd8djwo+pkQLI+dajiUrPnhFAYqno=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=mClkO15DOxXEWyRQVwsLVdY2NrL7VMBr2ytkVQZZ6DqeM6wDqSDgky1eWXMmOMSiQCfs1iYQxdC2Xg6iwuwQDVPNTcBWcuz+FNgipPsgr3xL3pvjnjJSw8amwNOA4VXDeJv5bMu7lkd+RBnlB3sqNRRacQwxAqgrMeAC+h04g9pSd0bXeOzkPfNMgatpHCS2TQFqTmFufXMpt9WMZvGPA5ijxfijeRAUF5PxMcGszOkignKbgvetGmX3KQsa6B9O699Oi1Hu8/Mvddnaa734kDc3VHRZPuHwHqUDaTG1cIRpmV7GiDNW5KWcPWzwoXLSm2e7V9P5jgUsRGyeYIr+8g==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; dkim=pass (2048-bit key; unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=EEMv4y6z; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c406::3; helo=os8pr02cu002.outbound.protection.outlook.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=EEMv4y6z;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=2a01:111:f403:c406::3; helo=os8pr02cu002.outbound.protection.outlook.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazlp170120003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c406::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkgKx3kR8z2y7W
	for <linux-aspeed@lists.ozlabs.org>; Wed, 09 Dec 2026 13:49:57 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UYkSrwr8c7r6oDqPB8lm7eCHGe/gXJz3zTBbQaohiWllfOlCVFTIsNpcpTa/rOYrNjf8+e/9vqhNob3HxmCJtOrDbiKydIXWE8vhnwv4qWAcSCcntqXw1gghoK4so/0xO+g7GDNFgMxgXRzWIk+3ZyDoxmutuUuyDtM5YxsBR0DOU3d2r8YcHyQIDa9OMYL7RiZVbH9A6tAJe+EKz46CkjruiXZKE5VMch5+MNr9Rq7ZHY3BKOV9VPDccHd4jSy0k5I0NEb3aZKyFCVANw18I6d7vbqnYytf8b5yzon95HnfIn5LslpNjGtNyNamxYlRN0K6RzUGgDHDehKBYZLM7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CVXWNE95ymS9xIqd8djwo+pkQLI+dajiUrPnhFAYqno=;
 b=otA/O7LBxizdEvDoRLgWfM55szY7yNSilTcTQtIUzbn6OQe/Ky4XIP/JCu8zQWUf6hSFVPwe4zZLw9SuqmQOAw+V39GziWeAMgGYU6MioH34fx2URxqiq2HfLrhgbCxGfW/njwpwx5GTBh1r2PjLe3Y0gD2YRDlk+zb+ClQ9d17L0yrTsrCjopnLTCmMM1kRYsyBfbtEkWiOH8xwUxinY92lI1+jfQk0qWJDS9O43OUAwY5sD798iuJcAFatiyBI2U5BRziagLS25kN6KZezFALiDEpLdDBAl/6u67EABqqTJNRii25NsLnXVup0czBYH0I64MRLGzbPIIAHLBjGbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CVXWNE95ymS9xIqd8djwo+pkQLI+dajiUrPnhFAYqno=;
 b=EEMv4y6z4cfOMdQMuXcTyhGhnRVY1qDi4kVfX/wU5ItFpfbCF1rCP4YF8Vi9PkIqUScbP8FZd0JgWLEVJzCrwqZ2uquVIH9ZLRE2zCADN+TidefdCLzz2W344Bs9LX09c9IGzRSEzDvHuzaxvJ3WrgPDFEajxrUyvtUUSTa1XKF2GqoxpT/qMT7whRYXeMaBVtGmCsuWe0olQ5uU1esrno85D4leaOD09KE7AjIKTFoVMopAMncPYJAIjM80s7Hlpiok94Rqh1tCT9MzTuKa+VGqCkBLqWnk/dhgyGPPwxDVmao4qc9Pc929aTuKs3JFTdNMAutkgYDp67A7vTxSeg==
Received: from TYZPR06MB7920.apcprd06.prod.outlook.com (2603:1096:405:24::8)
 by TYZPR06MB5506.apcprd06.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 02:49:40 +0000
Received: from TYZPR06MB7920.apcprd06.prod.outlook.com
 ([fe80::f787:b04e:6ef9:c0d9]) by TYZPR06MB7920.apcprd06.prod.outlook.com
 ([fe80::f787:b04e:6ef9:c0d9%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 02:49:40 +0000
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
Thread-Index: AQHdhFMTWDb14JmUO0a9a1MqzovZfbdQcg+AgAONJSCAAASVAIAAAmIw
Date: Wed, 9 Dec 2026 02:49:39 +0000
Message-ID:
 <TYZPR06MB792098CC108E0DF097D3C761F2552@TYZPR06MB7920.apcprd06.prod.outlook.com>
References: <20261205-edac-v8-0-8a27981a6053@aspeedtech.com>
 <20261205-edac-v8-6-8a27981a6053@aspeedtech.com>
 <20261206200701.GCaxXAZcRS625bMHbj@fat_crate.local>
 <TYZPR06MB792039B2F6A3AED7493B6E90F2552@TYZPR06MB7920.apcprd06.prod.outlook.com>
 <20261209023722.GCaxi-4slqb3HUxb3A@fat_crate.local>
In-Reply-To: <20261209023722.GCaxi-4slqb3HUxb3A@fat_crate.local>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: TYZPR06MB7920:EE_|TYZPR06MB5506:EE_
x-ms-publictraffictype: Email
client-request-id: 60aba62a-7120-4cd0-91bb-d9991d1e08ae
request-id: 968e6960-8a91-4050-1b5f-08df559f120d
x-ms-office365-filtering-correlation-id: 968e6960-8a91-4050-1b5f-08df559f120d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|7416014|1800799024|376014|4143699003|18002099003|22082099003|3023799007|10067099003|261028144727099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info:
 l8dLvXEArbLE6RKIe6Ih2SWI1aO6C3z3XUGxNeXBgfYM8xbkyftNLe1P+nUUl05UqVKhHwzqdzsLPfeGmVgJ79RwUrnUIdZpQB/Gs0L2KVSpUBJEFmK37mE2uaBnw+mdqb9+y2gvf+A/VkSKa0H49y1yhP4ZlSjIqFdNwv0QzI4nloyWe2AUkTEMooaiVtlpr7MzFl6vPSbkH7mAmG4/ezbfJoGrhfVCdyYjkOi96rsaGJnxRWvoIqb30vQs6+sFnSEIP4oE/z9Ftskz7p9BFJ+4fM6pczEywqHqssfw/v2AtcZ9cuGqcE9Snf8S+LsB8O79llKdmow4uCVhXjm4YW5qrjRCAgSt+TYMZkbq3kcJNj0yhUDoGXd40iyp9aU9tUazhOMF7VCRWm/0CZY+w+9PODAkTSfw8fGW0BiNVeR/xDs1tLL9Bawym7xll5hx4nXS5LaVM+bx2EyaXlZ4/lqO0+MAJlj8CGUhFFoET9aucfZLgrUEpqLou9NrQT90XrrY4Fe6yXvJh0PYkkb4TykpNC5isR+Ox8ViQGZXZzTmGxZwSuv8jAYFnYA52eIbXvETmWEptuPkRwEjq2ME/8ambMjFFWiFnUOhIs2N3MBe4kNkGF/CfH/F9/r7Mj2FkVvhShE1D4abePIprXEvlvlPJZv5kmeP4r0wcX92NiM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(1800799024)(376014)(4143699003)(18002099003)(22082099003)(3023799007)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Yk82VWkxZ2FXbmdsaFBBT0pTTHl2STVybkZLMzN2SzhncHpsRjI5akhCKy9S?=
 =?utf-8?B?YzV3cEIxb0J5ZU81dlAvay9rUnpKS3NaZktJZjVLL0dPSG1nS1NTZzc5a20r?=
 =?utf-8?B?T2RrYzg2aS9lNDdEc1M3K0Z6RGxtS3gxUGFUQ0ZGN2RIVkhpRUk4N242YkhH?=
 =?utf-8?B?QVloSlpGa3ZqQnBMY0IvSVYxMVQrQy8xc0VRTTBJUFlhYWZ6QldXSHpQeVBo?=
 =?utf-8?B?YXVIdlFkc0lma2pjNjBna1BsdGVGL1JYaGhTLy9sZWYvcm13T0o3cDhJSlJ5?=
 =?utf-8?B?N0hNQUwxb0NJMHU4NjMrRXk2dy9kZGNMQ0xlT2tQSXdXb1hNOFRKRkU5cGxo?=
 =?utf-8?B?aG8zcjZxbjBRL2RTb0NFN2srNU91cVp0RldTaW5YTUJLT2RzSWxsalF0VDBK?=
 =?utf-8?B?TTRRdXRydTZtTUpyUVVpSnhWRlczVmR3aHp1RjVvS241aElPZHY3TzgrTXN3?=
 =?utf-8?B?N2VaSzRYcjZOcC9JVWwwL0FzSjhwTWRCV0h6TmpLdytYcGtiTVhvb3Fid05u?=
 =?utf-8?B?ZTlXbmNVV3BHdkVCaFQrM0M1RFQ2d3FyRWR2YXU2R2hnekliaUx6WGc5NnAx?=
 =?utf-8?B?OUo1d0dnQW9qOWZYd2dHMXF2Qy9JZXdadnFta2gvdkxtVVFuQVN6M01rNXo1?=
 =?utf-8?B?cUkzUlFJZHRIWWlxbEpkWWtSN1FPMXU3b3JKcmJtbmhQVnNxOTQ1WVp4VjUw?=
 =?utf-8?B?TjBaRUVHczJ3M0NvVnVIUlJGV0JlTkdzbXpNOHhibjVYZjZ5a2xsVzVqQXFO?=
 =?utf-8?B?KzZoay9QQlphQTdkd3VuMVBGVWdBOGJ5OVpiNW1XV3ZxekpSNnBYV29CcHpY?=
 =?utf-8?B?VllGUE5JeFVpVHFNa0FmS2VOWmVrWlA5T0lzRmVSanl4NmxVdVkzZldScHd4?=
 =?utf-8?B?cUx3ckdqU3U2NlpUWlIxcFhWM1dXdHY1Y3lYdlhqMEw0OE42RDkrN0FiSTNY?=
 =?utf-8?B?T3FqS3ZsSk1MQ0JxYjEyKzA3V1E3Y0YzTWowQmk0dmN3SVJSbjF6c0tuNTRN?=
 =?utf-8?B?ZllYakwxUjE3UEpidTRYdjRsM3dRd0U5ejZJWXNwZmVNK0dpcVRaZU16NHUz?=
 =?utf-8?B?bDZnTmRHU0RKMzFuaTgydWJMOVVRRGFySlFoWHpweENaUmFoamNVWnB6di9H?=
 =?utf-8?B?UkJqUzhxR3JKQWVnNEZSdmxsUDBIMmtQcUlnd2xkYUprYWFFamtHRG1lbGdx?=
 =?utf-8?B?Qk13VjNwcmNFNTBmT3RVL1Ryd1RhSEJGUkVJRzRibGlEcXRwTFBZOWp0dTBo?=
 =?utf-8?B?dGhBdTFlNjFXeCtCZnhvbml6RmRzclhhMG1FSUo4SFM1MVkvQ1FxdTlzQ0t1?=
 =?utf-8?B?UWNteloxa1FoTXhhUW1RdWRwOGVaNUt0TXF5eDY2ZlBxbTBvZ01uVmV5aDRF?=
 =?utf-8?B?ODZWUGVITHZzSWNnMFV5bWJNMUpaNDdaS2krWkw2NGN6SEdzR0lMc2VxVFJL?=
 =?utf-8?B?VXIxZGEzcklNYzBGeWZKcTIwVFVxS0VqMW40ZC9UOFNZN3RaaU9USWx1VVJS?=
 =?utf-8?B?MmFnMldWUWY5MG1yZ3VrajduNXZONnZhaXIzMG9XWURPSGVZR2NqaGpiTm9Z?=
 =?utf-8?B?ZUdjZFc5VTN5dlI2b0Z0dkZsVzE1UlFHM01ZY1YvRDUrN25WSHVDMDdXQUIy?=
 =?utf-8?B?WTQ5ZkhUaWlBcmFGWU5TN3ViR0VrRmV3cVpGOEdndmwxbTA1azZIcW4wMGhC?=
 =?utf-8?B?YmxBNTFGZ3k0TmVidkVTeUh3bk9xZndnQWxWYnc2QmZudUk5aXlKazEzWW43?=
 =?utf-8?B?QVdObVJuUm1yTEdXQktRYm5maFVLK0U3MVVoOGEyWC9qSnBxYnNuN1NpYUxX?=
 =?utf-8?B?dURHZlNwZ1gzMU9acC9WWHJmd2tFNXVhckVNczZxR01LbjE1a1hxWEpWWExL?=
 =?utf-8?B?VmdkanVnZU1hb1lOQXJ5WlFDRnBMY1U5NjlZSFJtdElFSTlQcEhpK0pkYjZT?=
 =?utf-8?B?WlhCWHlHZ1FSN1NmSllQbi9sV1BvL0lVVVVxTmFaUDhLTVZFaGZCajRzWHdN?=
 =?utf-8?B?eGdHM05udExaa0l1SWxFeU9OM09zL0tOMS9CUE1MTERtbGtRczI1T0Y4RGFK?=
 =?utf-8?B?bCsvb3hneFJ4YS9RQUdzcDVNcUlOZGJ2QXJtWUNNQUFEZTg0djlPYzdwVzcr?=
 =?utf-8?B?bkN4OUFyY1R4Z2xiSzlJbElMeEpQNTU4RStCKzYrSm5RVWZBandMUFJhQW10?=
 =?utf-8?B?a041dGFNdEpZSmFRUlQ4dTBRcUwyQm5Lbnp6QmFVa3JMc1VNRlZ1YVpYS0xn?=
 =?utf-8?B?SlpMWGNZenpEdFlGZUhjck9NU1FoYlIvY2VDUnZpZnRJN3RzNUZPNnFLOFJj?=
 =?utf-8?B?dHhRV1AwVHVwZVJJWFdLSUpKQXVuMmZQSlhaMnY4eUZ3K3QzVlI1dz09?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 968e6960-8a91-4050-1b5f-08df559f120d
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 02:49:40.0465
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: c1NCQdXNs4gRtnSGYmcI+vOc/O5OnN4i4edD6CuVUOaHifSYvH7NMyUJrhnnmgFCUdgBPE60qF0LrpTuaNkzvIq1++B0oA8tJavsjmErVeo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR06MB5506
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiBTdWJqZWN0OiBSZTogW1BBVENIIHY4IDA2LzEwXSBFREFDL2FzcGVlZDogQWxsb3cgcmVwb3J0
aW5nIGFuIGVycm9yIHdpdGhvdXQNCj4gYW4gYWRkcmVzcw0KPiANCj4gT24gV2VkLCBEZWMgMDks
IDIwMjYgYXQgMDI6MjE6MzhBTSArMDAwMCwgUnlhbiBDaGVuIHdyb3RlOg0KPiA+IFRoYXQgd291
bGQgZHJvcCB0aGUgYWRkcmVzcyBvbiB0aGUgQVNUMjcwMCBldmVyeSB0aW1lLCBidXQgdGhlIGFk
ZHJlc3MNCj4gPiBpcyBvbmx5IGFtYmlndW91cyB3aGVuIGEgY29ycmVjdGVkIGFuZCBhbiB1bmNv
cnJlY3RlZCBlcnJvciBhcmUNCj4gPiBwZW5kaW5nIGluIHRoZSBzYW1lIGludGVycnVwdC4gV2hl
biBvbmx5IG9uZSBraW5kIGlzIHBlbmRpbmcsIHdoaWNoIGlzDQo+ID4gdGhlIHVzdWFsIGNhc2Us
IHRoZSBhZGRyZXNzIGJlbG9uZ3MgdG8gaXQgYW5kIGNhbiBiZSByZXBvcnRlZC4gT25seQ0KPiA+
IHRoZSBpbnRlcnJ1cHQgaGFuZGxlciBrbm93cyB3aGljaCBjYXNlIGl0IGlzLCBzbyBhIHBlci1j
aGlwIGZsYWcgY2FuJ3QNCj4gPiBkZWNpZGUgaXQuDQo+IA0KPiBIdWg/DQo+IA0KPiAJSWYgKG1j
LT5zaW5nbGVfYWRkcl9yZWcgJiYgcmVjX2NudCA+IDEpDQo+IA0KPiBnaXZlcyB5b3UgZXhhY3Rs
eSB0aGF0Lg0KPiANCj4gU3VyZSwgeW91IHdvdWxkIG5lZWQgdG8gZml4IG15IHZlcnNpb24gdG8g
ZG8gaXQgdGhpcyB3YXkgYnV0IHRoZSBib3R0b20gbGluZSBpcywNCj4gdGhlIHNpbmdsZS1hZGRy
ZXNzLXJlZyB0aGluZyBpcyBhIGNoaXAgYXR0cmlidXRlLg0KDQpVbmRlcnN0b29kLCBtYWtlIGl0
IGlzIGEgY2hpcCBhdHRyaWJ1dGUuDQoNCkFub3RoZXIgaXMgdGhhdCBjb3VudF9yZWMoKSBvbmx5
IHNlZXMgdGhlIGNvcnJlY3RlZCBjb3VudC4gV2l0aCBvbmUNCmNvcnJlY3RlZCBhbmQgb25lIHVu
Y29ycmVjdGVkIGVycm9yIHBlbmRpbmcsIHJlY19jbnQgYW5kIHVuX3JlY19jbnQNCmFyZSBib3Ro
IDEsIHNvIG5laXRoZXIgY2hlY2sgZmlyZXMgYW5kIGJvdGggZ2V0IHRoZSBzYW1lIGFkZHJlc3Ms
DQp3aGljaCBpcyB3cm9uZyBmb3Igb25lIG9mIHRoZW0uDQoNCg0KPiANCj4gPiBIb3cgYWJvdXQg
ZHJvcHBpbmcgdGhpcyBwYXRjaCBpbnN0ZWFkLCBhbmQgbGV0dGluZyB0aGUgQVNUMjcwMCBoYW5k
bGVyDQo+ID4gcmVwb3J0IHRoZSBjb3JyZWN0ZWQgZXJyb3JzIHdpdGhvdXQgYW4gYWRkcmVzcyBp
dHNlbGYgaW4gdGhhdCBvbmUgY2FzZToNCj4gPg0KPiA+IAlpZiAodW5fcmVjX2NudCkgew0KPiA+
IAkJY291bnRfdW5fcmVjKG1jaSwgdW5fcmVjX2NudCwgYWRkcik7DQo+ID4gCQlpZiAocmVjX2Nu
dCkNCj4gPiAJCQllZGFjX21jX2hhbmRsZV9lcnJvcihIV19FVkVOVF9FUlJfQ09SUkVDVEVELCBt
Y2ksDQo+ID4gCQkJCQkgICAgIHJlY19jbnQsIDAsIDAsIDAsIDAsIDAsIC0xLA0KPiA+IAkJCQkJ
ICAgICAiYWRkcmVzcyhlcykgbm90IGF2YWlsYWJsZSIsICIiKTsNCj4gPiAJfSBlbHNlIGlmIChy
ZWNfY250KSB7DQo+IA0KPiBUaGlzIGlzIGFuIHVubmVjZXNzYXJ5IG1lc3Mgd2l0aCBhbGwgdGhl
IHJlY19jbnQvdW5fcmVjX2NudCBjb25kaXRpb25hbHMuDQo+IFdoZW4gdGhlIHNpdHVhdGlvbiBp
cyBwZXJmZWN0bHkgY2xlYXI6DQo+IA0KPiAJaWYgYW4gQVNUMjcwMCAqYW5kKiBtdWx0aXBsZSBl
cnJvcnMNCj4gDQo+IG5vIGVycm9yIGFkZHJlc3MgcmVwb3J0ZWQuDQo+IA0KPiBIbW1tPw0KPiAN
CnRoYXQgcnVsZSB3b3JrcyBpZiBib3RoIGtpbmRzIGFyZSBjb3VudGVkIHRvZ2V0aGVyLiBJJ2Qg
ZG8gaXQgaW4NCm9uZSBwbGFjZSB0aGF0IGJvdGggaW50ZXJydXB0IGhhbmRsZXJzIGNhbGw6DQoN
CglpZiAobWMtPnNpbmdsZV9hZGRyX3JlZyAmJiByZWNfY250ICsgdW5fcmVjX2NudCA+IDEpDQoJ
CS8qIHJlcG9ydCBib3RoIGtpbmRzIHdpdGhvdXQgYW4gYWRkcmVzcyAqLw0KDQpzbyBjb3VudF9y
ZWMoKSBhbmQgY291bnRfdW5fcmVjKCkgc3RheSBhcyB0aGV5IGFyZSwgYW5kIHRoZSBBU1QyNzAw
DQpoYW5kbGVyIGhhcyBubyBjb25kaXRpb25hbHMgb2YgaXRzIG93bi4NCg0KVGhhbmtzIHlvdXIg
aW5zdHJ1Y3Rpb24uDQpSeWFuDQoNCj4gLS0NCj4gUmVnYXJkcy9HcnVzcywNCj4gICAgIEJvcmlz
Lg0KPiANCj4gaHR0cHM6Ly9wZW9wbGUua2VybmVsLm9yZy90Z2x4L25vdGVzLWFib3V0LW5ldGlx
dWV0dGUNCg==

