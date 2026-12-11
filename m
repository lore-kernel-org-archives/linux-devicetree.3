Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.183
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029321;
	b=c9uHDmGzRzesexsQvaFbPtvynB9j+Xpu1HAd0ojNDU24qE7AYXyINoGPijzBYrneZUqH
	 bV6XLR1kL6OgU1OdHnVLB2upJIUJYgwex4fqQ5+Na/wozhA9RPLCJzCu55O58GhEAiIG9
	 xtXwgBv1Ndk+PrQW0YaGXnAZca63ishQIUMv7ifFyzato5fmZwjTttf2z5Q5zgWhHjLdN
	 XBSR3E0rtwYqAgniLUNCz+PWB6BePprBDtwc0WEP2Ik+7RORfjFYQwSh73KkMVyAIEYUh
	 OFxlny+mg0vd4M7Hn9+jlczhw1PjnXixkuWGg0Ge6sM3TtlEumPsyJwlYrI0QYFCnGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029321;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MDID:X-PPE-STACK:
	 X-MDID-O:X-PPE-TRUSTED;
	bh=uf7z+3Ee1CqujZI5LfZ9Wi4Ck1+LSUwwCQyc9tMlnh4=;
	b=dT5BMCylKM/zgxdfWmQTSyLpgCiqOLamTnDppTiU6EjkpDGsW6udkUdv4xkYHAI7ncEe
	 ZZnZhCWhG2yrMhlWtG571ewA2XC0qMBggVpO6i/AxD/Qec+Qph1OpnDwR+YhNKgWEUmez
	 NrEBMdMiLOofNiguJDhk3bc/Ibc8Z/hx8nKnaOd/9v2OZ6ZkHHliIzjKFMcn+i0971OdC
	 u+m4NKXgRi4/yLcdhpHqtjqIczGj7R6DwovsYEgd1dE1mMt2y6oQFwjkaptN55lVsY2tR
	 7QrkRlsoN7ScYcrzUyog5tf9ytu1h2l/JBK/Y3zuEsHSFCxFihLtT3q5jrfO2yW28iQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=DNCts7RM;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b="xu/ZZVGh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.183
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CAF606A696
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 22:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39CAF606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=DNCts7RM;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=xu/ZZVGh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=uf7z+3Ee1CqujZI5LfZ9Wi4Ck1+LSUwwCQyc9tMlnh4=;
 b=DNCts7RMCQaRT0OlVRSZtoaHTLU9blR7G4rhw/zVE0KLj/XUTMPuFgo0AxaG2ea0K0yuqadRpTj3kpLED3M4Dpmfcs4WJ98lct1EDrFaBQZnntZkNvCLRYnIgKXqE/68ZgPvHolUkTaXwMNR83U3Tjxh7LJYvOWpCMlE7K/2iLDFUcAvhtpxNG3UxeQirDzgLZDKDP2WmSBweBAT/QC2XZ5X/6t4BRBFbD3We+NKLoAr1bJKYIRLCY29zMFgH4xrX/y800XIGeYnhWbascz21TgEnLo6COIs/RMVq245znjXicVh1c0Rl45zZLOtr3j85L32WNX/k4LzUx6WTqHhrQ==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11022074.outbound.protection.outlook.com [40.93.195.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id A864A6C0077;
	Fri, 11 Dec 2026 22:48:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=En/Pa3kNP9QqD485uLjY+uBrbfn+5dzIxx3H4xd0NkFbPPldtliaVXLvwRIsH7NxXONXk0gHgjHdIK9/XUVqXiWyLiEtO0jMMsVSqfs/G/bmFJ8y+7ijnrdflLAinoryVvYmlf6+CsQdiKknVUT89a6n48rMWRTpypdmpizn+pFD/ZfY4jjzigi6F1AxDdIZgzNf6hBIvVwJcUXT1Csn/VRTBQi/sIjcnpmehugmDsh/4cecCgYho3lpBj3RQ1xZVuBJTHXlH+R77ldeajUGrceiwO8EbIIAdyZ/pfCRY+IDRVAtPD0cCWeLbmIY/TAHqdiWUM4v2rrEThUiAui78g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uf7z+3Ee1CqujZI5LfZ9Wi4Ck1+LSUwwCQyc9tMlnh4=;
 b=CbXrPHvchvVeGoN67U2MzKYu3KOtMHVGmgdg4ULI2F3Yff1xpIxjCtADOv56KXz4eBXiiUWO7/fSE0ijKyxABZSBajBb1fp1aYOdiCECjKe2M4uLm16Zi+lduOk6pT+gppYWdvzkv4NB0SFfbZqZPAm2z4hcFHnHW8fHgbwW3/rkE7KfNxoIAZ90bw/oZrIL8tGaylet1ton8uS4FfTNpzJIJhCsQUwipUud5dUbFM8YDgySDVjaRNKM6kC8ZN6/UdXmiY+qJCw1CCZCSyByDk72O5uMO7t2ZFqtsYEylRQZM9L62xcBiSbZEkQqwNSe+Gb+jDAzDMZoQYvZf48Cdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uf7z+3Ee1CqujZI5LfZ9Wi4Ck1+LSUwwCQyc9tMlnh4=;
 b=xu/ZZVGhkLMG5DY5N2iTPI5K0bgeFfDmVA8hu4GwdxVw6WhJ39gDCQ72/b/6sAwfLLYvskk14zsjCdI8S6kzGqUg4Hap3G8XihGqNLP52UbLhu4tYi24f+xnxB5j/9FroZnMFHcBmAd8cfDN0CQRwaU55wx4zemvOW6/UV5XKHgljHfOzLTNtTFUBGmWkzSA68XCxLfwOyLFOmMuMWcF/mx02uTGdRyTIvkUn20LmXG2Isr9F0ez1ONrrXElNFw8wYgy3NDWQEtCfSCjUoXpqR1RkGAaO+AdpJm7vRzJ3jf9zQrBA7kdaieWvLNW4h5+WQAAnlN37ZM/PwGZklnOCw==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by BL1PR20MB408312.namprd20.prod.outlook.com
 (2603:10b6:208:2f5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 22:48:33 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 22:48:33 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v17 11/13] dpll: sit9531x: add support to adjust
 output phase
Thread-Topic: [PATCH net-next v17 11/13] dpll: sit9531x: add support to adjust
 output phase
Thread-Index: AQHdge75HQW/AVadLEGzJ18q86f4Fg==
Date: Fri, 11 Dec 2026 22:48:33 +0000
Message-ID: <20261211224832.7862-3-arouhi@sitime.com>
References: <20261201235202.97645-1-arouhi@sitime.com>
 <20261201235202.97645-12-arouhi@sitime.com>
 <sashiko-outbox-246777@kernel.org>
In-Reply-To: <sashiko-outbox-246777@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|BL1PR20MB408312:EE_
x-ms-office365-filtering-correlation-id: bae80d5e-4e5d-416b-960a-08df57d8e2bb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|56012099006|261102123227099003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|4143699003|5023799004|10067099003|6133799003|261009223027099003|3023799007;
x-microsoft-antispam-message-info:
 5TV2MzBjOkQzVGibtMjhHRAycqeHMyuYGK+9XZf5yJzarUCXwkuBqc/n1FNzTIVCQdVLtdBMTE6p1dWv5ZS74Vjt0kOuglW9Qu8LozLKrYATRWAtjJvsH+nv9zzUiGTjGCdAGB8Q6ml59ErVwT2UkX86mrwHIeRCgf8OTzrCNLTlj9xWTLxX19IDLTJnTBZ2NvcsqZRqDKJxqED9zOhLDUUBsq8DwmwXqjfMMZjDP/U5a69FSjF7JRdHaOF1cnPvNuvvm3470tUCG7jKNidco8LBVrvMweoGdiCD3nLBlfPxnzzGqRnPhEMBh8G7SJn1JVHO5du7BCpVGvVhk+wH23JuMcBi+Bw2sJaWI6Hsrm0KE/vVD5GXDK311W9FWJjtXvM6gzKXe0hkMzdr5gxCfKeSk/hltr2hZmXtwDwe1RSyWzO3KEYHRIB7L1eryDnXSN27UwOOSAi5Gkr5+q1X1FZ+psUS6vBblengRDw/iDmo9lMqhefEmgcAVAenlNzmZDuKk3qZPn8R6L0j5KaretbsEiCzEQEjX5opv1nQ8PVmTYy+yB57UMdroRTYUo6K/AJu+YD1nfM9iDjmIyyBWA5tzZLM57hYOHmaqfU36tGm/TNG5McGCU1A1xjELwiYUjVFF0Jvy+B1f1n6dRFy7Fru93u7rNQPLm2d5nWV+Xifti34ewTxIlig95XEWWL02ciEdYyyS746vZW+bbl69XtGLLIvFDEq1GSYSOsfE3Y=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(56012099006)(261102123227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(4143699003)(5023799004)(10067099003)(6133799003)(261009223027099003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?M1RMOGhjT3k0RVgvdHZVRGEzcDFSQ2xsVThLcGk1QktiTWkxd0pBa3JoNzAr?=
 =?utf-8?B?VWtZeGQ4MUQrbysrcFhySmdqemNRMU5XRHVML3h1VWNRVHBnY2UxNFVKYjJ0?=
 =?utf-8?B?dWtKcjFFNmZtQVFCbUtERHRsR0J2dmc3OUtaWTE0ZkVZV3VnUlFhYmlrSjBQ?=
 =?utf-8?B?UTk1TWZhdStJNkIvU29SZ1FoTXFYLzBtY2x4RE1vL2RhcEl6cW05WmJzTC83?=
 =?utf-8?B?R2pRdHUrNVhNK1hudkV2bTlDK25VVVJJdjRmNXZPTVM5RlM4NVowSG9GUW9i?=
 =?utf-8?B?dE9pQkE2dXIxSW5McWMvY0tpSXFqbnkwT0l1Kzl1dTAwc0RNUGxVRkdJM2wx?=
 =?utf-8?B?WUpGMnlEK2JpeGNlckhLK2d3T3ZMTWRBK3czRWxYUU5tM1BRZ1ArZm1IMW1t?=
 =?utf-8?B?TXBlZUR4Q29oZkxWRG82c0NMdHNnQ1prNUZQenI4MGhYdFMrckpTMFRseXQ5?=
 =?utf-8?B?YkFNVGN5TlRLQkcwdVdqdDdpTHBqT2l6M2FaeURVa1NtanI5R3hWdVExcGVa?=
 =?utf-8?B?SkVHU2dacGVWNWFFWG8wQWh1TVc4bEMwWjhpWEZXYUFkTU9ZOXZNYndsdUd0?=
 =?utf-8?B?WU1hQ3phLzRML1VSUncvUGJRN1lkSkNmZGpLVjZsR2hlM1ZNdDJrTHNHWHRQ?=
 =?utf-8?B?WDgxR3VtazlwOTlHZ2NDTXM3U2JEbFl5SG5NSWxXaFFMeXc3Y1VnREQ4SmYx?=
 =?utf-8?B?SjVaYjl1c3VQYVVMMld4VkhwMTVYMjlibHQ3WklXY2FDVnZKTUliSU5Rektn?=
 =?utf-8?B?QzNibG9HUTdSMEJ0ZEFlZWp6VGFiU1BjYnQ0RmJYVkc2SFlJamxORW9NalZj?=
 =?utf-8?B?YjBjT0E2OXdHaEZicHVZSUxaTXEwM3RUMEZ4T1NwK04zNWpxSmpTeHdEeUtY?=
 =?utf-8?B?ZWFaNnBXSWdMSmNEejVXR29jR25kNEx1bG93b0l1UUpGRXI4allnVFZLRFVK?=
 =?utf-8?B?c25nMHFacE9yT0N5QyttUDErTjI3RUFDM3NrWGVaRTc1QlBJK2NtalZjdGwy?=
 =?utf-8?B?d25hTXpzNGZoTVVoQlNOVFlSaUdrbzhYWFp3dmFrM2ZpNVpLYjQ0UFpsRWVq?=
 =?utf-8?B?MUhyZU0zaUhXQkFuVzV2NDNjTXEyak5QY05aSnU4TjFaZHlWejNZRGFYczZx?=
 =?utf-8?B?ZVNwT29RNHRXOUphck5sMkpsVm1TdlNkMlRpdzRNQmhvcDFHYUlsdnFGY2o1?=
 =?utf-8?B?aGZ5QldkVm1Scm1LQ3A4eDF3Z0tIL1loR3Ura1BZaFY2SFFjcXlGVHZmTFh1?=
 =?utf-8?B?bFc5eHcvcHZlNk5xZUVGOUhSTUhKQWdFb1plVWltRUJlZ3ROUTFtNHJjRUgr?=
 =?utf-8?B?Rkt2Q1duNWdnM3M4T1ozeDE4Sit4Mm1kb1djUXdwRnpBRHBtNTF3MnVzazJz?=
 =?utf-8?B?c2JlZFdDdUZwRkRLVGRJL1d1RWFSSHo3QmNqcVFZMFdiRmdzN2lzN1VGeWhO?=
 =?utf-8?B?UFpaNVJYdW04UU1TcGdXVEM3eTB2TXBOVnRNOE9KWVhOcnc5U0o2TEhNb1JO?=
 =?utf-8?B?aDBiVUJLcTJUdGQ2Qjh2ZjRLWXFZekNOV0tOM1JHRUIyZHU1NjBmRXYrOFMx?=
 =?utf-8?B?ZjdoYVRuSzQ4ZjNmblA3cXg1ME1lenlZYzJQbVN1WmFZd1ZiTFh4K29jWktK?=
 =?utf-8?B?OGpmcFFHU3lYSllDWnh1MkJvVlRxR2doQytoVUtQYlAzNGhMVk0rWEVieElX?=
 =?utf-8?B?Q0h5RG1YMm4vU3BTRWRBbHBkYy92UnVaa3lzQTRNeXlnVVlwZjhnc2pOQVdY?=
 =?utf-8?B?Skw5b2E0ZktlUnpYWWhtRmtGWDFXN2kvWVFNQ0IzTi9PMVNOMDlZenNqZndt?=
 =?utf-8?B?Z2lhNUhmTW9kMW9CZ1ZIbGNyMmU0WDVDU001TlpmdlR5cERGQ0pSQXVkMXlv?=
 =?utf-8?B?eVVkUWwycThjZEsvVzRTVjJES2JjMU1Ecmo1Zkg0bHpzZzhsczR3WTMvUzhF?=
 =?utf-8?B?elhkc3ZadUlTVG9DNFp3TnI4R1ppelVNUlFpTDdHWG9NREQxQS9NSFhkNWZx?=
 =?utf-8?B?ZWttdUh6cVVjbGdIUW0vRld6alAzTTJDNjNYc2l5OWhqbmR6Y2VaYVNUOEJm?=
 =?utf-8?B?LzVZUEV4V0NYQ29BTjUyS0dvQUZUWnBGNHpOVllCRnd1ZnVpNENpOHpBUmo3?=
 =?utf-8?B?OEllM1kramZRMGR2YmIyRmFvUGllQnVVcWM5Q2QvRFg1KzVPb1FqVE5yNUxq?=
 =?utf-8?B?bHppZ0xnZjBvNk1ZTHA4N3V2b1laZHdIbERMNW1vN2dnNCtMVVRGQWQrcHh6?=
 =?utf-8?B?MkVyZTZlcmp2SXQ0T1RlOGUrVFRxNWR4WDkyS2I2WGdJQTdlcjV4TThlTHJs?=
 =?utf-8?Q?IbT8NJEAmnGkfYylK+?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	IykNcbmmSKNjC6lonho18E9SzupKJyZYZZM9qBOZeReX1z9tMxitk5mfjYZsb44B6em+rIS3ijV/kQdIw3t4gjYxxfap2Ok04b5l51/Pim/lQJsH/22s4Kpo65zIBjKWIZeTytRF+SliLxPPvoPB68w3je+nqBr4Dj17vIkT6JF5wyN7jdlGv7ddR/HqiQFIocMx8HZkCfUQS9XkrZjq23ru1mLjfrgMvU2wh5U6A07gX4O6ixpjdRvXJXVAZb9+znqKdzj8iRJkm0osBimUUHSpP8VPevwARrkgtLi+0bmk5zFj3G1NubPogdMtRgCaAYnMFCm6Zm3H9yysRri4Tg==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bae80d5e-4e5d-416b-960a-08df57d8e2bb
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 22:48:33.7899
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 48Bbz+Mjv6vKFTPeFwoH42VmljH+Z97EN3ZVUIL7Kj+IjK61Vovi/A8NyCTRp+GMGB4fdK7/IhI1oE1iL+Efrw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR20MB408312
X-MDID: 1797029320-LAQNSScoRDW8
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797029320;LAQNSScoRDW8;<arouhi@sitime.com>;8c54d860f1f8c5220b7e0e2570bb05cf
X-PPE-TRUSTED: V=1;DIR=OUT;

T24gV2VkLCAwMiBEZWMgMjAyNiAyMzo1Mjo1OSArMDAwMCwgc2FzaGlrby1ib3RAa2VybmVsLm9y
ZyB3cm90ZToKCj4gPiArCQkJbXV0ZXhfdW5sb2NrKCZzaXRkZXYtPm11bHRpb3BfbG9jayk7Cj4g
PiArCQl9Cj4gPiArCX0KPiA+ICsKPiA+ICsJcmV0dXJuIHJjOwo+ID4gK30KPgo+IFtTZXZlcml0
eTogTWVkaXVtXQo+IENhbiB0aGUgZXJyb3ItcGF0aCBub3RpZmljYXRpb24gaW4gc2l0OTUzMXhf
ZHBsbF9vdXRwdXRfcGluX3BoYXNlX2FkanVzdF9zZXQoKQo+IChhbmQgc2l0OTUzMXhfZHBsbF9v
dXRwdXRfcGluX2ZyZXF1ZW5jeV9zZXQoKSkgbGVhdmUgb3V0LT5waGFzZV9zdGFsZSBzZXQKPiB3
aXRob3V0IGFybWluZyBvdXQtPm50Zl9wZW5kaW5nPwo+Cj4gV2hlbiBhIHNldHRlciBmYWlscyBh
ZnRlciB0b3VjaGluZyB0aGUgaGFyZHdhcmUgcmVnaXN0ZXJzLCBvdXQtPnBoYXNlX3N0YWxlIGlz
Cj4gc2V0IGFuZCB0aGUgZXJyb3IgcGF0aCBjYWxscyBfX2RwbGxfcGluX2NoYW5nZV9udGYoKS4g
VGhhdCBpbnZva2VzCj4gc2l0OTUzMXhfZHBsbF9vdXRwdXRfcGluX3BoYXNlX2FkanVzdF9nZXQo
KSwgd2hpY2ggdHJpZXMgdG8gcmVmcmVzaAo+IG91dC0+cGhhc2Vfc3RhbGUgdmlhIHNpdDk1MzF4
X291dHB1dF9waGFzZV9yZWFkKCkuIElmIHRoYXQgSTJDIHJlYWQgYWxzbyBmYWlscywKPiBzaXQ5
NTMxeF9kcGxsX291dHB1dF9waW5fcGhhc2VfYWRqdXN0X2dldCgpIGxlYXZlcyBvdXQtPnBoYXNl
X3N0YWxlIHNldCBhbmQKPiByZXR1cm5zIC1FTk9EQVRBLiBCZWNhdXNlIGRwbGxfbXNnX2FkZF9w
aW5fcGhhc2VfYWRqdXN0KCkgdHJlYXRzIC1FTk9EQVRBIGFzIDAKPiBhbmQgb21pdHMgdGhlIGF0
dHJpYnV0ZSwgX19kcGxsX3Bpbl9jaGFuZ2VfbnRmKCkgcmV0dXJucyAwLCBzbyBvdXQtPm50Zl9w
ZW5kaW5nCj4gaXMgbmV2ZXIgYXJtZWQgYW5kIHNpdDk1MzF4X2RwbGxfb3V0cHV0X250Zl9wZW5k
aW5nKCkgd2lsbCBub3QgcmV0cnkgdGhlCj4gbm90aWZpY2F0aW9uIG9uY2UgdGhlIGJ1cyByZWNv
dmVycy4KPgo+IEFsc28sIG1vdmVkIG9ubHkgY29tcGFyZXMgb3V0LT5waGFzZV9hZGogIT0gd2Fz
IHx8IG91dC0+cGhhc2Vfc3RhbGUsIHdpdGhvdXQKPiBjaGVja2luZyB3aGV0aGVyIG91dC0+cGhh
c2Vfbm9uZSBvciBvdXQtPnJldGltZV9wZW5kaW5nIGNoYW5nZWQuIElmIG9uZSBvZgo+IHRob3Nl
IGZsYWdzIHdhcyBzZXQgd2hpbGUgb3V0LT5waGFzZV9hZGogc3RpbGwgaGVsZCBpdHMgcHJldmlv
dXMgdmFsdWUsIGFuZCBhCj4gbmV3IHJlcXVlc3QgbGF0Y2hlcyBhIGRlbGF5IGVxdWFsIHRvIHdh
cyAoY2xlYXJpbmcgcGhhc2Vfbm9uZSBhbmQKPiByZXRpbWVfcGVuZGluZykgYmVmb3JlIGZhaWxp
bmcgYXQgdGhlIHBoYXNlIGZsdXNoLCBtb3ZlZCBpcyBmYWxzZSBhbmQgbm8KPiBub3RpZmljYXRp
b24gaXMgc2VudCBldmVuIHRob3VnaCB0aGUgcGhhc2UtYWRqdXN0IGF0dHJpYnV0ZSB0cmFuc2l0
aW9uZWQgZnJvbQo+IGFic2VudCB0byBwcmVzZW50LgoKWWVzLCB0aGUgc2FtZSBpc3N1ZSBhcyB0
aGUgbmV0ZGV2IGJvdCdzIGZpbmRpbmcgb24gdGhpcyBwYXRjaC4gSW4gdjE4IGEKcmVhZCBlcnJv
ciBpbiB0aGUgZ2V0dGVyIChvdGhlciB0aGFuIC1FTk9EQVRBKSBtYXJrcyB0aGUgb3V0cHV0IGZv
ciBhCm5vdGlmaWNhdGlvbiwgYW5kIHRoZSBjaGFuZ2UgdGVzdCBhbHNvIGNvbXBhcmVzIHRoZSBw
ZW5kaW5nIHJlLXRpbWUgYW5kCnRoZSBuby1kZWxheSBzdGF0ZSBiZWZvcmUgYW5kIGFmdGVyIHRo
ZSByZXF1ZXN0Lgo=
