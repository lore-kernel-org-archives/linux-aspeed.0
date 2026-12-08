Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25556606A32D
	for <linux-aspeed@archiver.kernel.org>; Tue,  8 Dec 2026 06:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=OyxJD1Yd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk8bW63cRz2y2B;
	Tue, 08 Dec 2026 17:44:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c40f::6" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796712295;
	cv=pass; b=N0CxfgKheCUF3gHGwvXWvXMkdk80F6hiRwgez9sArSmMF6oa1YWaqG4UBgzi1dhO58fKQ627zDoot6XOBypfLGaaZiuHn/9ytJsP8z2lFUGxG+4lvUpW1cecHJFqtlhUXVhJn8f2PApjRSP/SvDP69Ca18B4UEQJiSclG9ekUpjjxn8XFVHS1aiALhmNkTSP4lCspSBsecMt8mkyvH4cTjfqnVf07LWscEngYwOUTYYgjEuU9g7m43pHpgbiTtKjMI9EqU3IF2nujcf/j7HcKAh+kX8juFYyVwCj2gRQQV6lPWsKQbltTStRnTyM3ryMsYxmfAcO66f9XGO4N0GVUQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796712295; c=relaxed/relaxed;
	bh=Km624XUW4S3eIgrZJD+OmIVJQ1ZcY9igDhyg1GeOw/c=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=b+pptkmddB9FvvZLYNi32R6FJ1mTdgja+o6iMrpNlrYuxw5lMId3jhv73Mbr27i5I4eL99G4epl5msLKfAA5HrA855N0bISLU9D+t7kim0DBAI+cyBClXTXuUsYQv41vZuzLahXB1SxIxdKrclEwkzKtDmPLnhqUbIZ+AyPXAJeHlpMMe+A9nbgGH1oOyTt2Ootlb98d6kCiMrmFNtAvjs+0EBenaYp3Da1QptjZWuOX+7EcjiF8XzCT1VE9dDh3AT9JnJlV3z/1CIMXzqERbrnSQFPaMZ7Ra1cMU4tUQVkqUVwJW73LdhPjp9OzIkC/fST7MzBA6TTUzH5dLR/tNw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; dkim=pass (2048-bit key; unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=OyxJD1Yd; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c40f::6; helo=seypr02cu001.outbound.protection.outlook.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=OyxJD1Yd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=2a01:111:f403:c40f::6; helo=seypr02cu001.outbound.protection.outlook.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazlp170130006.outbound.protection.outlook.com [IPv6:2a01:111:f403:c40f::6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk8bT45PYz2xqL
	for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 17:44:52 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H4MTA76lbCqI1yIYkkxxEzJiPCeVcqeuPn40MyYSs8cYhWoxGsqAElhn7F8qB8ATmzjCw1NrQE9gYziTUfGWT8By/FTUCGOxLhc5t+uCY2wiEH9q4VE8kJhPpxI9+hESV0446vIOjxB/eOn27dZMq3lY7Zeri+3bc7D9fu8igco2av76AcokZVSEa5czAww444A/FldKrbtab0poJtJ24YY8EMLIgSjzyTZdsQx6hMtsfY67J957b/xHxboxsSMmsphtacQwvdJbRnM5zTT5fPpasiMHTFjZG8y/H6YuNCYkDxyrq36+2voCq53xOEimFu96yycfIUQfFIJX0fW9gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Km624XUW4S3eIgrZJD+OmIVJQ1ZcY9igDhyg1GeOw/c=;
 b=YJkYgcf9fL4jzjUMpq/98Nx0f6LMyX3HPXvAshLCUnMzPFLWcYNzJV3PbSibeMkXk6BuMespJpEgA4kQB3s2b++Lsdzjl/SN9kTJJKXhaCJeqTvXcgKrfBwckzLe32L5sVu8bUlCKJEgPT3/obKYCkXYqURCwOn9z/79NV0h/yKyCzUZeBCDgGgG0Mk8SgxyXtqXhdaPWaxDFVKwEPHOauHHsrQJAuItLJYS1ooAQMJKV136nKxJ5Bk6zGP5YXvvjt5YXlaTq4eg5763QTGoDEACnt/L2lef4QGKxVEWgvIZzEzTLjVLBpdFv/ZUnTVsePsmfgF+mvRNaILaakeSCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Km624XUW4S3eIgrZJD+OmIVJQ1ZcY9igDhyg1GeOw/c=;
 b=OyxJD1YdD1XAZwihjMMuwQjUV2y5jaPRjmvZU0QWKy9Qu3aOkmlsGR9WgzL4YNSN1u3WdPAbiQAjTBk+xci3utULX/OWx5r31yNkHG24vOxS/p1S5uXi069VNw5rL5GLlDJWjuLFeE4q/cZCMngBRo5xaZLyL20/42mDutwbxSO9uNxhoUks/QyFzI6x2IWWB7aloGQbSqYMjHqD1BaNttHqF4xMBCpZazbkn/IUx5oV/fCMknL/yA9VNJ2AnIwyyXsKgXGVTOb7KV20qh8Pj8gZNG5uygZtSHxpCn2k5Wh7EbBrCs9RLYVI+arToAc4X44CoY4XvXWgWttOktv6KQ==
Received: from TYZPR06MB7920.apcprd06.prod.outlook.com (2603:1096:405:24::8)
 by TY0PR06MB5595.apcprd06.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 06:44:36 +0000
Received: from TYZPR06MB7920.apcprd06.prod.outlook.com
 ([fe80::f787:b04e:6ef9:c0d9]) by TYZPR06MB7920.apcprd06.prod.outlook.com
 ([fe80::f787:b04e:6ef9:c0d9%5]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 06:44:35 +0000
From: Ryan Chen <ryan_chen@aspeedtech.com>
To: Borislav Petkov <bp@alien8.de>, Eric Yun Lin Chiang
	<ericyunlinchiang@gmail.com>
CC: "Luck, Tony" <tony.luck@intel.com>, Stefan Schaeckeler
	<sschaeck@cisco.com>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-aspeed@lists.ozlabs.org"
	<linux-aspeed@lists.ozlabs.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Thread-Topic: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Thread-Index: AQHdg4ptfiA4OjVF1EqTXCioVWz7qrdNC4MAgAO4RQCAAAXwgIAB7j0w
Date: Tue, 8 Dec 2026 06:44:35 +0000
Message-ID:
 <TYZPR06MB7920E0F8FBC963EE914CD211F2562@TYZPR06MB7920.apcprd06.prod.outlook.com>
References: <20261204005637.2354401-1-ericyunlinchiang@gmail.com>
 <CH8PR11MB40343352584477366613868821FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com>
 <20261207005355.2257138-1-ericyunlinchiang@gmail.com>
 <20261207011509.GDaxYInVKeePRqcpkU@fat_crate.local>
In-Reply-To: <20261207011509.GDaxYInVKeePRqcpkU@fat_crate.local>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: TYZPR06MB7920:EE_|TY0PR06MB5595:EE_
x-ms-publictraffictype: Email
client-request-id: c43f7c5e-1895-4edb-bc41-9cd08c63f89c
request-id: aa68ccc3-391c-41ac-baa6-08df54f6b966
x-ms-office365-filtering-correlation-id: aa68ccc3-391c-41ac-baa6-08df54f6b966
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|18002099003|22082099003|38070700021|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261009223027099003|4143699003|3023799007;
x-microsoft-antispam-message-info:
 G2WtG7QyFpEtswsJrcW4iPLU+dWW6eccAj3oq+EprjZfcr4lWqISktiuLTCOinUyLbHYaTEu/CE7uYGIEhAMxRFjx0oSI6yEUaGxGkkLjpcT76Fci2RsYA7VK+K9u8tZwrCwt8U4C4ZaKdd1PidfRiMKsQoMHUmxc6UXWQc4t7GNFpWuwKxyXB6onxr7zKkDtcpFg/6kjKXcOdcpJMgdk/IN+TlcpbiXRZJSuNoOOp6LcUGTGN/pCDM1FdYTeqkIAdRsRnNhEd6itqdLo3UWlYihp//NtH4iUCn6INQoxPKGrpver5aJ2hZta51Y2l8SnUyeXZg2wQrFQHMUhROAxxeiO1AQRQLCctK0v3ZPJvYh0FeqdN5fnSbpcETOldTVpojiSWelvAoZZa3qD2R0oOSE8kzwks6+YwKlRpz6HHBMTI14veSKmuwUMNX7tkmCVvrwF0+d4+WpS5vZ7+S+R7cm+ryjFXCzxkFD0h3k5rRtaKzcYUibGs7A8ikf4sFxIKJfNR+DjxC1T5bdD8qRxL7Bs1pFnwFDBHOfiTYsyDJe2hljgYXUuepYXZR7yHTGaMgsLocD6Pd4rKtPivao5HCPFRzts4BVa7+0VoP9P03QQkVLy6Ia7jI4JB1TqAeFXRRXdgNAG0pUKFo+xOhJJvcrnl2ihPpxn080DwxT2Dk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261009223027099003)(4143699003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WGE1TTBhQy9QRDJGdWVpS0lLNGZuTWk1aWlqNzV2SjBSdS95WmxnYkRMc0NY?=
 =?utf-8?B?RlJRbTREcHdja3VBMFVSSWpnM0FNUGhIR2JKWEt0SlJtUUxQRE9xTUN1YXk1?=
 =?utf-8?B?TFVkM21NNzhIWTdPaFJ1R0RwNmE2eTlkSTJCMlErdmxZUGNlSFZ0endSbUlH?=
 =?utf-8?B?MldxclhKWVRZN3hINVNPd3kzNDJGVk0wS0duZTNSUWMvaDlLT2VwQlpQMFBW?=
 =?utf-8?B?UFIvVVNLd1Y4VkdKSXJQOXUraEg1dzJIL1M4RGM5STdXRmJCTHFqbEJuOGFD?=
 =?utf-8?B?VE51Y3hESnNpNmdpUmlCK083ZFYxTjZ6VmNyOHdUYXJQRnc1dU5RQXZ0RnE4?=
 =?utf-8?B?elhvaE1oT21UQWtCWGtkU0xmNTFxczZudjZIalpLa3BRR2xadEw5cW11Z3Ew?=
 =?utf-8?B?bHl1aVlrV0x3S1FpTVlWOG1HVjJtZXhuUkNJL1plQ1VVMEpDQk1tTUp0Z1Mv?=
 =?utf-8?B?b0xGSkVZMnNzYVhNb044YUJXa0tNOXlGV0lZMmsrZWwwOVVROEh1bEJOSVcz?=
 =?utf-8?B?S2FkR0pCVHV0bGphOFVPeFdIbVI3dTdDZ1hIZDkrY3FpNk9vOHVWYlJWTnl0?=
 =?utf-8?B?czN6Z1ZFLy9HVTc1TGc2dlJwSmhaRnZ2ZnJxdzFkRi9nQTRHQm9JYUlqeVVt?=
 =?utf-8?B?L1JZYW1EMXlHS0FCWGZDOFJLVFlud2V4eEdjU3RPczl4cmQ3SjNxT2RiRjZs?=
 =?utf-8?B?L0k4K2dGUktQRVUzNUZLSU1mSmk2RzRrY0hCRGdGTXdBZDlaTEhJZUJXbkxP?=
 =?utf-8?B?UGc0TzNYU1VPOHd2aFQ2RWVvQk9obys4ckF0UGdxNkZUV2JaYnFXQ0tvbjY2?=
 =?utf-8?B?bndvL0N2VmU0ajdvejRXNStXU3lxOVZpaWs1QnlNTE1BdFFPeXM4b0tIOERN?=
 =?utf-8?B?N0daNU1KNzVjbXNLYU9CWmVCL3RZU0FpUkRQUFlaZ3Z1dVI3MnNxQSt5bFVu?=
 =?utf-8?B?ZHRmY0M4SXZzV2lPaUt6OGpBWHVFc1U3KzhuZWhyS01XSngwVXhJMWNiQ1lo?=
 =?utf-8?B?N3BFTS9Ca2RkYmVMWGdMTWMyOFZXc3FEbFVHSFI5QWRDOVhuamRONHFNY3VO?=
 =?utf-8?B?d1ZMdzdjbjI3c2J2NUg3TFdCRVFjLzNjbmV2cnVyWDNhZkg5bkZ6Y3EwVEl4?=
 =?utf-8?B?QTFJRTlxdkdhMU9BdWlUYjh5WlYxdGFBVFNiaXZRSWpqRDJQUWNjWTNPcHNI?=
 =?utf-8?B?eXdNZmJ6cWlUWFNuMWJSUGJBTUE1Zk9hZ2pFU0p4eUovdGFHSjVkTUZJTmhz?=
 =?utf-8?B?SDFHWVhTU1lQK2tCby92ckVJSDNoNnExUG9Bczg4T0JUbjk4OEZSUGE2enpr?=
 =?utf-8?B?eEJQZ2VEQzJ1ZEZNM045d2JHMm9tYUVQb1hEcUVRbmN3QjdrU2x1UzdTOFov?=
 =?utf-8?B?eVVGekpRNDNUcDB2NkN3elp5OVRYWGNLNW9CYlZSbkhiWkVuZTZFL2NMWldz?=
 =?utf-8?B?Sk9tMWswK2hobGJ1cjBsNWpzSHRUbmRqY3FiRUo3MmdXVjZ1eTZDdExPZ29U?=
 =?utf-8?B?cXNHYzBudWM2LzY5R1IzUFhHOG4zdndXbGhaeUJLUlNYZWdvQkI3a2FLS2t0?=
 =?utf-8?B?azZLWnlmcGlESEUzV2lLVS9YWVk0U2t2UGNUZXo4Wk5IcjZocXlMK29IS3pW?=
 =?utf-8?B?SmphRnZXdkRsanBPOHROblhxK1hKcCtxVzVPMDhlVkgyeXNtZlhHTk1JWGpR?=
 =?utf-8?B?TmpRMHEwSG9ENnltUVhLb2RwbldOSThaNzYwa1p1YndHNTA0RGVQUHA3NWRh?=
 =?utf-8?B?L2xhUnlPYVdaaGNkZGd2TEF1bCszMWdpcmRTTFE1ejdxNHRRYlVSMzdSeUtU?=
 =?utf-8?B?aVB5TVUxSEsvTzdMV00yWWdTVFQvL2RGbkg0TE1La0U1L2tRZTJNY1cwZXZS?=
 =?utf-8?B?eVVocGtuTHptTUtDU1gzT2lBUGo4bVFUZGFOcXdUSHFZTFM5NE5MVXRPTUtY?=
 =?utf-8?B?Y2tZZWV3M1lWSkF0eklKM2trNkxWSWNwMmxtS0JwVCtiU1lSbTNZRHJhNk1I?=
 =?utf-8?B?TzdmeVdKMzJXb05mNUZndCtLdjR4VWZacDN1WGwwV3phT1ZWMmU3Uy9qN0hk?=
 =?utf-8?B?dEJ2ZFJpblFuWXNkVHZNRG1pTGFQWTBuZVpNaUc4Wm0vVVVrZHFnakYzNGN5?=
 =?utf-8?B?aUJtVmFjZjd1UFU3U3BTL2syTmZtRVJIeWZBYytGazVRVlJvanRxaSsyL29w?=
 =?utf-8?B?d0l1ekxuSXFFemJiemxwL1c0RHNSMUpjVkZpeDVycTJkWjZGNS9Gc1RIdHdT?=
 =?utf-8?B?WjVkeSsvUnJEMVFkc3VzQ3cyaGpvUE5lT0FSTG5vSmZub2RFTm1KeTRteHQy?=
 =?utf-8?B?OFUvdzRrL3FkUDEyZFloaDVZTFp1NzZqT2cxenZubFdVV3Z0TGdRQT09?=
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
	UIbwJAvu/x52G8j17RwPJRu9StPNBEZmSAHQ/1xFElQ6Uy/oDaRhTXL2+uqmzUbZzAuY0A2JfPY8/5In91XYmoYdHXmi2d/TqxhWkV/YMLi5i69ExPi8sYTKd+mVywz3d6t0f6jcL0WYKb/LYmYJmlp8h7Wxyn4CWnUv/+sDLjzqDrwICDC94rykrJ9JgKesNJq0AQodFwEjrfpbt5Z49Bh9IxrkJ39R1OYZH17yH0qNS2/IE4dnnADmbvEgGQ81UsHC0gpNgd2R+ud2CmdR5Y6DTDd1Eem4wigT9wV5oqfbPFpHz0etqeFsDGvsc5LG0wWym5z8HAT3/OxCI0xgEA==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYZPR06MB7920.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa68ccc3-391c-41ac-baa6-08df54f6b966
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 06:44:35.8591
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: XZkuqivcqI6Gm3EkKAuJtaWgiWaTs/1FRgXlLy7oPejsyMz+Zun3PeJRQidCCqLC+bugO1nkmrzuEmCMaQqmL6N8dy1eFD27i8YZwDCeqKU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY0PR06MB5595
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiBTdWJqZWN0OiBSZTogW1BBVENIIHYyXSBFREFDL2FzcGVlZDogZG8gbm90IGZhaWwgcHJvYmUg
d2hlbiBFQ0MgaXMgZGlzYWJsZWQNCj4gDQo+IE9uIE1vbiwgRGVjIDA3LCAyMDI2IGF0IDA4OjUz
OjU0QU0gKzA4MDAsIEVyaWMgWXVuIExpbiBDaGlhbmcgd3JvdGU6DQo+ID4gT24gRnJpLCBEZWMg
MDQsIDIwMjYgYXQgMDQ6MDU6MzZQTSArMDAwMCwgTHVjaywgVG9ueSB3cm90ZToNCj4gPiA+IFdo
YXQncyB0aGUgdXNlIG9mIGFuIEVEQUMgZHJpdmVyIG9uIGEgc3lzdGVtIHRoYXQgZG9lc24ndCBo
YXZlIEVDQw0KPiBlbmFibGVkPw0KPiA+DQo+ID4gTm9uZSwgYW5kIHRoZSB2MiBjaGFuZ2Vsb2cg
c2hvdWxkIGhhdmUgc2FpZCB0aGF0IHRoaXMgcGF0Y2gga2VlcHMgaXQNCj4gPiBzbzogd2l0aG91
dCBFQ0MgdGhlIGRyaXZlciBzdGlsbCBkb2VzIG5vdCBiaW5kLCBhbmQgaXQgc3RpbGwgbG9ncyB3
aHkNCj4gPiAoIkVDQyBtb2RlIGlzIG5vdCBjb25maWd1cmVkIGluIHUtYm9vdCIpLCBhdCBpbmZv
IGxldmVsIGluc3RlYWQgb2YNCj4gPiBlcnJvci4gV2hhdCBjaGFuZ2VzIGlzIHRoZSByZXR1cm4g
Y29kZS4gVGhlIGRyaXZlciBjb3JlIHJlcG9ydHMgLUVQRVJNDQo+ID4gYXMgInByb2JlIHdpdGgg
ZHJpdmVyIGFzcGVlZC1lZGFjIGZhaWxlZCB3aXRoIGVycm9yIC0xIjsgLUVOT0RFViBvbmx5DQo+
ID4gZ2V0cyBhIGRldl9kYmcgKGRyaXZlcnMvYmFzZS9kZC5jLCByZWFsbHlfcHJvYmUoKSkuIFJl
dHVybmluZyAtRU5PREVWDQo+ID4gd2l0aCBhbiBpbmZvIG1lc3NhZ2UgaXMgd2hhdCBpNTEwMF9l
ZGFjIGFuZCBzeW5vcHN5c19lZGFjIGRvIHdoZW4gRUNDDQo+ID4gaXMgb2ZmICgiRUNDIG5vdCBl
bmFibGVkIiwgS0VSTl9JTkZPKS4gYWx0ZXJhX2VkYWMgcmV0dXJucyAtRU5PREVWIHRvbw0KPiA+
IGJ1dCBsb2dzIGF0IEtFUk5fRVJSLCBzbyB0aGUgbWVzc2FnZSBjYW4gc3RheSBhdCBkZXZfZXJy
IGlmIHlvdSBwcmVmZXINCj4gPiB0aGUgY2hlY2sgdG8gc3RheSBsb3VkLg0KPiA+DQo+ID4gVGhl
IGRyaXZlciBpcyBwcm9iZWQgYXQgYWxsIGJlY2F1c2UgdGhlIHNkcmFtIG5vZGUgaW4gYXNwZWVk
LWc2LmR0c2kNCj4gPiBoYXMgbm8gc3RhdHVzIHByb3BlcnR5LCBhbmQgbm8gQVNUMjYwMCBkdHMg
aW4gbWFpbmxpbmUgb3ZlcnJpZGVzIGl0LA0KPiA+IHdoaWxlIGFzcGVlZF9nNV9kZWZjb25maWcg
KHdoaWNoIGFsc28gYnVpbGRzIEFTVDI2MDAsDQo+ID4gTUFDSF9BU1BFRURfRzY9eSkgaGFzIEVE
QUNfQVNQRUVEPXkuIFRoZSBBU1QyNTAwIG5vZGUgaXMgc3RhdHVzID0NCj4gImRpc2FibGVkIi4N
Cj4gPg0KPiA+IFRoZSBvdGhlciB3YXkgd291bGQgYmUgdG8gZGlzYWJsZSB0aGUgbm9kZSBpbiBh
c3BlZWQtZzYuZHRzaSBhbmQgbGV0DQo+ID4gRUNDIGJvYXJkcyBlbmFibGUgaXQuIFRoYXQgbGVh
dmVzIHRoZSBkcml2ZXIgYWxvbmUsIGJ1dCBFQ0MgYm9hcmRzDQo+ID4gd291bGQgbmVlZCBhIGR0
cyBjaGFuZ2UgdG8ga2VlcCBFREFDLCBhbmQgYW4gb2xkIGR0YiB3b3VsZCBzdGlsbCBwcm9iZQ0K
PiA+IGl0Lg0KPiA+DQo+ID4gV2hpY2ggd291bGQgeW91IHRha2U6IHRoaXMgcGF0Y2gsIHRoaXMg
cGF0Y2ggd2l0aCB0aGUgbWVzc2FnZSBrZXB0IGF0DQo+ID4gZGV2X2Vyciwgb3IgdGhlIGR0c2kg
Y2hhbmdlPyBJJ2xsIGRvIHRoYXQgaW4gdjMsIHdpdGggdGhlIHJlYXNvbiBpbg0KPiA+IHRoZSBj
aGFuZ2Vsb2cuDQo+IA0KPiBOZWl0aGVyIGJlY2F1c2UgeW91J3JlIG5vdCBldmVuIHRlc3Rpbmcg
aXQgb24gcmVhbCBoYXJkd2FyZSBidXQgdXNpbmcgc29tZQ0KPiBxZW11IGNvbnRyYXB0aW9uLiBB
bmQgaWYgaXQgZG9lc24ndCBoYXBwZW4gb24gcmVhbCBodywgSSBkb24ndCBjYXJlLg0KPiANCj4g
SSdsbCBsZWF2ZSB0aGlzIHRvIFJ5YW4gdG8gZGVjaWRlLg0KPiANCj4gLS0NCj4gUmVnYXJkcy9H
cnVzcywNCj4gICAgIEJvcmlzLg0KPiANCj4gaHR0cHM6Ly9wZW9wbGUua2VybmVsLm9yZy90Z2x4
L25vdGVzLWFib3V0LW5ldGlxdWV0dGUNCg0KSSdkIGxlYXZlIHRoZSBkcml2ZXIgYXMgaXQgaXMu
IEFzIFRvbnkgc2FpZCwgdGhlIG1lc3NhZ2UgaXMgdGhlcmUgdG8NCnRlbGwgcGVvcGxlIEVDQyBp
cyBvZmYsIGFuZCBvbiBhIGJvYXJkIHdpdGhvdXQgRUNDIGl0IGRvZXMgdGhhdC4NCg0KRXJpYywg
dGhhbmtzIGZvciBsb29raW5nIGludG8gaXQuDQoNClJ5YW4NCg==

