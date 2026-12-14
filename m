Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCC9606A32C
	for <linux-aspeed@archiver.kernel.org>; Mon, 14 Dec 2026 02:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=a84ipK7M
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnk5y2GZLz3bkg;
	Mon, 14 Dec 2026 13:05:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c406::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797213910;
	cv=pass; b=Lm6Uxm5rQhXHNW8BlxWAJaHVfThLjpWy3b3eXeB1A97a+adJ9qvr5VwVbKJRw3YJSaUjuEHJxrotSBhBjDv7cMRqatKZkmw0dV9Izl2lFqhIy5R2NxWqo9wQg2wn55ckNQCONOOLSZCPF+59TomrbgR9svNPQ1fvWcMcq262+MVRMzgPRKsdgCa8sCh8p/j3exh5fOAgYUTPrE6e+o4KBXm0aYe4nsE7eYAW4w7lseYMghBC1NYv7fTomD4Dwpy0quNPHA43Wl/ML3R4pyMGfR7WeQYf/wH5NvOsz3mgPN8L+J8yJeqL2UrTkWmC+mubHVBsJOaJzpOLKClZwhl8cg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797213910; c=relaxed/relaxed;
	bh=XqyYOcJozgve3TIoSaeWHl1B7uHLjBwffsFrY8QgCwQ=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=GO8ZKdYmg8Dac0hZiFVM7W0RJZQLcm+nqkjXGS+7gVfg+qQ16HGKiCbjeNolcbbjhbkXs6ahtIEkCuekGMtGBHLGA1DEDr41MAkKlWCjFmPdBztVVgdtGMlH3t4yHhYG2X7l7hGoML2gOwKJJI8W2c37a4p+OHPA52NdxKFwRiJ52Hp2PQ2ULSSaZ/iW7Hza4qlr9mUjOK2R9cJ49x1wVoDknYK86ZtBmSU3/lXxym9SlJVUdM3/zT7W12SM//+HznFWqfshR6TR+978M+w/qhxeUd+YCZoUZ9XSp43UgJ+GAjC4ojuTwyae/WdTeul5ZCyV84Xrh3wFVSFrMR2kqg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; dkim=pass (2048-bit key; unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=a84ipK7M; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c406::3; helo=os8pr02cu002.outbound.protection.outlook.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=a84ipK7M;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=2a01:111:f403:c406::3; helo=os8pr02cu002.outbound.protection.outlook.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazlp170120003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c406::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnk5v6LGgz2y2T
	for <linux-aspeed@lists.ozlabs.org>; Mon, 14 Dec 2026 13:05:07 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=abMOzmRyAkHtba+GJ8FuvG6cmzH/y3NroGf1A7xkYqMyC5ZpdjiXfjQ/JEvalzESJoK/+xMf6EjrZUr+MIoo7xVZlesYaMFF4nrs+jKyfhrt9PfG+zCjOKJpBXNaZfpAga2xgSdYgZf94/+EQKmY12mFeAVqsmXcNHY+KWltZkOy2Of23F2hHG8J9rgxxFQoaT64G2AQNhF3ePkwKnGpDdf6Yb8N1BYWjd4JVHR15eO39/WxDQiFxi9YswkhHtumfTrsWAjA55TEmI9tfY1pMkcJTO3QdiNXXugElxsu4rR95xefJfmTxdvVMsCxEK7eDRfg/+Q4e4gPai3qn9bMDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XqyYOcJozgve3TIoSaeWHl1B7uHLjBwffsFrY8QgCwQ=;
 b=wuR+Tta6gPqZGzvfvfas/gNg0KWjrTJCMa3AA8E1Focnw0mFuOLVhp/JbbTVxnbA+dd6fUiKY5NxziRSyDCI/yIZCpCiuAcAVtwD1EJaGBfmrDl3pPlh/3HoJVIEoM/xSRHvMdRVBgjADkOiEzAzXbnmaXYW5TyR7gWGJQAHMFRzN2VsBk5lFObGyYu0ZYLSCCFPiYhX/7yf6Si380sj9yHE+rPvJv9EZhzplLZSWuz+dwsXRundghA5pEJ4SRmY8NMh0HXmJ/B/4i6vnO2fPTT3ADPri4Ff0qpvyWm6/6Nc6hSkoMDcKboMjrRHhLnI2JbecnSvLZ1dEPdBTZWVzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XqyYOcJozgve3TIoSaeWHl1B7uHLjBwffsFrY8QgCwQ=;
 b=a84ipK7M9l3OXvvviXnuRFmL6rjh2f5kJ9/sVzQhG7dy3gi6i+UkmR56jKYuUXNg1SxGu4yW5UOFgm6jw+XCspWkVEgKNBpWQVqYsKQp5G1NZU3MY/wlvNfRSj6c0q+WpUVVKCbWkZscOfqdmGwrRDSgeRU/CoYyIc35Iqzlqt0QHs3vGczl7y+qYyYxQ2PoLHUoZVdlCy/xEq261qK5HTl6oHVt30okYKUgPjMqA5TIJsO9t+mwCUNF9Qfn05QJeGwystth5ZtUwQWWedg1+Gcz+m0YTFMAHJ4WKCCnYTArt+xAGc7Z0Cn13q8BT8DWCAj/PWQYjbrKVlR657uVkg==
Received: from TYZPR06MB7920.apcprd06.prod.outlook.com (2603:1096:405:24::8)
 by SEZPR06MB8861.apcprd06.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 02:04:46 +0000
Received: from TYZPR06MB7920.apcprd06.prod.outlook.com
 ([fe80::f787:b04e:6ef9:c0d9]) by TYZPR06MB7920.apcprd06.prod.outlook.com
 ([fe80::f787:b04e:6ef9:c0d9%5]) with mapi id 15.21.0731.004; Mon, 14 Dec 2026
 02:04:46 +0000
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
Subject: RE: [PATCH v9 09/10] EDAC/aspeed: Add AST2700 support
Thread-Topic: [PATCH v9 09/10] EDAC/aspeed: Add AST2700 support
Thread-Index: AQHdiRyhpLqgTBmlX063025TzBjNybdXZfmAgAFo/wCAAv2JEA==
Date: Mon, 14 Dec 2026 02:04:46 +0000
Message-ID:
 <TYZPR06MB79203275C2689DCB4A765E82F2502@TYZPR06MB7920.apcprd06.prod.outlook.com>
References: <20261211-edac-v9-0-c8fa9101bb42@aspeedtech.com>
 <20261211-edac-v9-9-c8fa9101bb42@aspeedtech.com>
 <20261211065151.GGaxudh9xevJw45GNX@fat_crate.local>
 <20261212042354.GFaxzMWjErptOmzAZx@fat_crate.local>
In-Reply-To: <20261212042354.GFaxzMWjErptOmzAZx@fat_crate.local>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: TYZPR06MB7920:EE_|SEZPR06MB8861:EE_
x-ms-publictraffictype: Email
client-request-id: db3155ec-c3d6-4abf-be2d-5c940f7f211c
request-id: 9b2aecfd-7a51-4cbf-9b16-08df5986a09f
x-ms-office365-filtering-correlation-id: 9b2aecfd-7a51-4cbf-9b16-08df5986a09f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|18002099003|22082099003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|6133799003|4143699003;
x-microsoft-antispam-message-info:
 I0K00N27r61bOSok3LNIRvOHrCLqXqDojkQK6U29qpRP7q9vXtr6w/VbxbkTp61NNlCOKWzXmsmce3lL/QYNjE+qD30aNEBccJx5MSxgADjns1Xb3x4dEIECVTOgQFPCVtTiJEqxN99indHlEOi9g09KxQ5LXsmAq1qX7LxC+z84vEg78gWY4llvXlRrJodUxIVrXmk3ZKnDO44nRh48u4B3hioCTlutCja00a8+TWSFEWR3DHltcjF6XAmcxKYYuPKyJ3miMmzW7A/Nm/nuUX5vAaibp1bCoecTTTGkI030E09a5dNNQFlV5rJy4SwaYjO6qYdMbwSdFWtY+uz7T+73Z7HVLjBqniE7mcm5vx9Bzh7yPAl9kn0N7lKeHUfzk954PV5cm7Ms82nH6ORNufuUU6/1DIWZ1PeKke/5jCkBtlHpsUDmJhSbbBW5ezXyxVEhmWnCnSu87hdGDoChgCiOoJD4jcp67Y7cFQwlgl1pueGsy3w5ewKTy3dneemFQqvv1NeHfowXkl2XOx3729Iy8i+3g3iCaz+IaQoczMmyWsTXw+LqjfNe9Rl7gbFO/8dikYlkg7VugY30aRZmzQy4LT8NKCnBYnxvoF4h/oJrhrlhkIWZFkWAZS5NH7lf4FJWWSjOEBb9mMk2EAZBSwxr2RqkTCDI2t5eWAMLUMM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(6133799003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dGcrUkRaYzVaelJCc2ZKbGRibWdacHhDTU5BZGxlSGppSE1icGwwV3Yydzlo?=
 =?utf-8?B?VFdGRVZsUUtiOVQwNVFubVBTSGRKWDV6UCswQnZYQ09FaGJjWW9GUUJIN2RR?=
 =?utf-8?B?emxkYlFMVWlxZFRTcndmeUJzTXdFMEx5LzBlYjZsSUdWTVRrZThxTmNHVHZT?=
 =?utf-8?B?cnNhYVZ4NkJOQ2lwZFdKNUcxSFVXZzcycU5hWmlEQmhwM2FQanBOaDNnVTIx?=
 =?utf-8?B?cFUzbEpORmdENC9taVF0eFo1dWN4M3czV3NKbDMxMkhNV1JTbUdXa3ZvdHkw?=
 =?utf-8?B?UGJvMXFuRm9KTWU0ZUVTc0ViODhRQUNyUnl5c2dFSXNGM1NaMjVsaS9qSTdS?=
 =?utf-8?B?aVBFVWJNbDRIUlhnbS93RWszVTFVdjc4Q2xFY0xHajFlL1RjV2ZsUDlvZXo0?=
 =?utf-8?B?WWRVVTV0UDB0aVQzWjd3SDlvZzlLUWswSWNRQ0FhR2hIZEg0VEdydHFWNWxa?=
 =?utf-8?B?VGRGa2RxWmlvTk9BekNBTC9XMmVRaGVNZmFXRlZNM0VJaEVRdTYzRmsxRVFN?=
 =?utf-8?B?emVqTGZSTG52OStiWkhzaWhwdWRob1UwUFd0RXpPWGhlTHNGQmU4bGpyK2ZW?=
 =?utf-8?B?aTIxNEZjVXJTNDZGOHZuNjVqTk1vTDc2UmZkeUpVRUU4ZTVqeGhHMXR0K3Vk?=
 =?utf-8?B?MWdPMk5LTTNLdWNjRE4yb29DcStZM3pWdERJa25HbDBJSGxQc05TMk50ZnJs?=
 =?utf-8?B?cURrejgvSy9YWWIxRjE5aEdrOE1Uc0JmY0FJM1RhdXVuYks0SGRGWjArR09y?=
 =?utf-8?B?LzhTaUpJWmphQ3RibmNHcFF5eHNsdUhIelc2WDNlN3pnR3o0c2pVWWJKVEl6?=
 =?utf-8?B?K01NZ0ZYNFNwa2lBbEVVb3F1OElES3ZOcVZyY2FmYkNCSkRKbkNVL1JRREJG?=
 =?utf-8?B?dVo5U0lFVDhsa0RHdnZRTk4rc1FwYlc5clJhVjlnNkNsWnVBNEJvMGIxZXQ0?=
 =?utf-8?B?K3d6VWp5M1BIOE96bExPSjJFL0t5Nnl5Q3hCMXUvdUF5T2EyOWNiM0F4ajZz?=
 =?utf-8?B?TEVJUDRiODgyemVZb0szeWkydzBTRHJ1Sm5vVzdjQTk4M0FjVUVWb2NNbjhk?=
 =?utf-8?B?bHdVVU9hMUZYRHpPdk1wUGd0b01sei9ZekIyY3lnYTAzQmIycWEwaXIzVjd0?=
 =?utf-8?B?aUVRYmREWHdWcmp3Y1RyMWtGcW11R1pKb3NQOHQwSjhXeE91MnRyZGRabHJF?=
 =?utf-8?B?dTNtbmk3S2dweGpTcHhRQUQ3b29lOFU5Z2NjZzhFbEdoRTYwUHdWVUk1VVl1?=
 =?utf-8?B?V0VFNG9ISkRzR3E3UFNzbTl1Wi8wS3o2K3laOVAyYUwxTnJYUzNMTjMxMHVK?=
 =?utf-8?B?b3BCQnlKeUtVcjdOUmRHWWc5WE1DY2VTWm5OT3NGV0VsU1FFSUgrTVVId2lu?=
 =?utf-8?B?TE1ibGpHdERMOVRpcU51cjhDNXZVNElPOHJOaGZXRGhKM0RvNFlSVk5jK0xp?=
 =?utf-8?B?YWpjWHZQR0ZKZjZxZXlKQU1RaCtNc2xlaUJHTjNGdytTZ3phYnRsYUwvSk1j?=
 =?utf-8?B?WktwZEFwUmxNRmZFcWdROUxlMWpSS3RiMEhRUDZCWkZvTEJwN2tVMHRjMXVL?=
 =?utf-8?B?UVZjRy9rR1k2TjdhNlNoenFuQXVHN0FWY0FPRjhaZFZoZmV2VHRqMnUzMVFJ?=
 =?utf-8?B?YStEZ3BvTk1Ma05iQUFzNGZmenY2SUJ2SGZIcEFta1hiNUgwcndNZTdhTmpk?=
 =?utf-8?B?QkE1WmV1K0lmV0xiYTBFQkFGbCtjRDJVMENVT3JqSmF5eG8yZ1F5UkhWbUQr?=
 =?utf-8?B?OG5JUTBod1A5QnZUUGgySnltdTVWVzhxQlJhQmE2WWdRUVkvdlhpVTdIZm5x?=
 =?utf-8?B?UlpJdDFLMXZIZjlWUUhuVWZLTjVTOHExZERjdUNMb2gvcFY1b0NrSHpucTJa?=
 =?utf-8?B?SkNlNW1uWVdiTDF0SktaTzMxTHg4bkdkMVpFL2J5K1J6dm82eC9KWm9oZEpZ?=
 =?utf-8?B?RVpnS0IrYzExWXJCSkRpdG52WnZoelpZaDBnVUlsZm44TlVUMkhIRElQWGxE?=
 =?utf-8?B?c2o3dHpHbFJlUTdrWXZtYkx3Z3ZadTVoYVVubTVjOGZwS3NKWE8zY2NUSkhh?=
 =?utf-8?B?KzdtVno1WnZWVFkrRDQ0QUJQQ0hZdy9wSEVHK2dSVGZHcHFqNnRTbEgwclJp?=
 =?utf-8?B?R3RHbWc1Ym5yTXl1bE1Fa0NYbXd5VjFXWm9VN1hHSDdIbXFpUTROek11eGhP?=
 =?utf-8?B?a1lOUzVGRi9nZGgrL2NJaWN6R0VnNGZ3c1ZqQVVLditiK2xkV1c2aFRUS0JO?=
 =?utf-8?B?d1owOUtKaUljbmtDZitQZkk0ZFJqSFVRRnF3bXJDbWNUZ0Rwang1MTIycXl3?=
 =?utf-8?B?cDlhSUpoV0ZMa21vUDYvOXRPQnRHRHdtZTVFMVpkMWZXaDI0K1F5Zz09?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b2aecfd-7a51-4cbf-9b16-08df5986a09f
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 02:04:46.5057
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dnMxhKzoZfE5PckGeqNeOKhPrldoFVLwADfMggbOlVnIqj0Wr6EfKVjgsUkqEUfW4dpwAWJAvI8Xs0mtV3SoxDowwMXW7kvuXOWMjndB0u4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR06MB8861
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiBTdWJqZWN0OiBSZTogW1BBVENIIHY5IDA5LzEwXSBFREFDL2FzcGVlZDogQWRkIEFTVDI3MDAg
c3VwcG9ydA0KPiANCj4gT24gVGh1LCBEZWMgMTAsIDIwMjYgYXQgMTA6NTE6NTFQTSAtMDgwMCwg
Qm9yaXNsYXYgUGV0a292IHdyb3RlOg0KPiA+IE9uIEZyaSwgRGVjIDExLCAyMDI2IGF0IDExOjA2
OjIxQU0gKzA4MDAsIFJ5YW4gQ2hlbiB3cm90ZToNCj4gPiA+IEFkZCBzdXBwb3J0IGZvciB0aGUg
bWVtb3J5IGNvbnRyb2xsZXIgaW4gdGhlIEFzcGVlZCBBU1QyNzAwLg0KPiA+ID4NCj4gPiA+IFVu
bWFzayBvbmx5IHRoZSBFQ0MgaW50ZXJydXB0cyBhbmQgbWFzayBldmVyeXRoaW5nIGVsc2UsIHJh
dGhlciB0aGFuDQo+ID4gPiB0cnVzdCB3aGF0ZXZlciBtYXNrIHdhcyBsZWZ0IHNldCwgc2luY2Ug
dGhlIGRyaXZlciBkb2Vzbid0IGhhbmRsZQ0KPiA+ID4gdGhlIG90aGVyIGV2ZW50cyBvbiB0aGF0
IGxpbmUuDQo+ID4gPg0KPiA+ID4gU2lnbmVkLW9mZi1ieTogUnlhbiBDaGVuIDxyeWFuX2NoZW5A
YXNwZWVkdGVjaC5jb20+DQo+ID4gPiAtLS0NCj4gPiA+IENoYW5nZXMgaW4gdjk6DQo+ID4gPiAt
IFJlcG9ydCBlcnJvcnMgdGhyb3VnaCBjb3VudF9lcnJvcnMoKSBhbmQgbWFyayB0aGUgQVNUMjcw
MCBhcyBoYXZpbmcgYQ0KPiA+ID4gICBzaW5nbGUgYWRkcmVzcyByZWdpc3Rlci4NCj4gPiA+IC0g
QWxzbyBjbGVhciB0aGUgaW50ZXJydXB0IG9mIGV2ZXJ5IGVycm9yIHdob3NlIGNvdW50ZXIgaXMg
bm9uLXplcm8sIHNvDQo+ID4gPiAgIHRoYXQgYW4gZXJyb3IgY291bnRlZCBhZnRlciB0aGUgc3Rh
dHVzIHdhcyByZWFkIGlzbid0IHJlcG9ydGVkIHR3aWNlLA0KPiA+ID4gICBhcyByZXBvcnRlZCBi
eSBTYXNoaWtvLg0KPiA+ID4gLSBSZXRlc3QgYW5kIHVwZGF0ZSB0aGUgbG9nIGJlbG93Lg0KPiA+
ID4NCj4gPiA+IFRlc3RlZCBvbiBhbiBBU1QyNzAwIGJ5IGluamVjdGluZyBhIGNvcnJlY3RhYmxl
IGVycm9yIHdpdGggdGhlDQo+ID4gPiBtZW1vcnkgY29udHJvbGxlcidzIGVycm9yIGluamVjdGlv
bjsgdGhlIGZhaWx1cmUgYWRkcmVzcyBpcyBhYm92ZSA0IEdpQjoNCj4gPiA+DQo+ID4gPiAgICMg
bXcgMTJjMDAwMDAgMTY4OGE4YTg7IG13IDEyYzAwMDgwIDMxDQo+ID4gPiAgIEVEQUMgTUMwOiAx
IENFIG9uIG1jIzBjc3JvdyMwY2hhbm5lbCMwIChjc3JvdzowIGNoYW5uZWw6MA0KPiA+ID4gcGFn
ZToweDQwNjA0MyBvZmZzZXQ6MHg1MTAgZ3JhaW46MTYgc3luZHJvbWU6MHgwKQ0KPiA+ID4NCj4g
PiA+IEVhY2ggaW5qZWN0ZWQgZXJyb3IgcmFpc2VkIG9uZSBpbnRlcnJ1cHQgYW5kIHdhcyByZXBv
cnRlZCBvbmNlLCBhbmQNCj4gPiA+IHRoZSBpbnRlcnJ1cHQgc3RhdHVzIGFuZCBlcnJvciBjb3Vu
dGVycyByZWFkIGJhY2sgYXMgemVybyBhZnRlcndhcmRzLg0KPiA+ID4gLS0tDQo+ID4gPiAgZHJp
dmVycy9lZGFjL2FzcGVlZF9lZGFjLmMgfCA3Ng0KPiA+ID4gKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKw0KPiA+ID4gIDEgZmlsZSBjaGFuZ2VkLCA3NiBpbnNl
cnRpb25zKCspDQo+ID4NCj4gPiBTYXNoaWtvIGhhcyBhIHF1ZXN0aW9uIGhlcmU6DQo+ID4NCj4g
PiBodHRwczovL3Nhc2hpa28uZGV2LyMvbWVzc2FnZS9zYXNoaWtvLW91dGJveC0yNjI1MTUlNDBr
ZXJuZWwub3JnDQo+IA0KPiBJbiBhbnkgY2FzZSwgYWxsIGJ1dCB0aGlzIG9uZSBlbmFibGluZyBB
U1QyNzAwLCBxdWV1ZWQuDQoNClRoYW5rcywgSSB3aWxsIHVzZSBzYXNoaWtvIHN1Z2dlc3Rpb24g
bW9kaWZ5IHdpdGggZm9sbG93aW5nLg0KQW5kIHNlbmQgdGhlIHYxMA0KDQotCWVjY19zdHMgPSBy
ZWFkbChwcml2LT5yZWdzICsgQVNUMjcwMF9FQ0NfU1RTKTsNCi0JZmFpbF9hZGRyID0gcmVhZGwo
cHJpdi0+cmVncyArIEFTVDI3MDBfRUNDX0ZBSUxfQUREUik7DQorCWZhaWxfYWRkciA9IHJlYWRs
KHByaXYtPnJlZ3MgKyBBU1QyNzAwX0VDQ19GQUlMX0FERFIpOw0KKwllY2Nfc3RzID0gcmVhZGwo
cHJpdi0+cmVncyArIEFTVDI3MDBfRUNDX1NUUyk7DQoNCj4gDQo+IFRoeC4NCj4gDQo+IC0tDQo+
IFJlZ2FyZHMvR3J1c3MsDQo+ICAgICBCb3Jpcy4NCj4gDQo+IGh0dHBzOi8vcGVvcGxlLmtlcm5l
bC5vcmcvdGdseC9ub3Rlcy1hYm91dC1uZXRpcXVldHRlDQo=

