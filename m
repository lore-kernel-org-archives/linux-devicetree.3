Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.164
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029322;
	b=xdspLAqEeCeHBJWyxuzDv3xytDuXt+llQRIfbUZzGbVgfKMkz3M+1vhkrSLklEpRVb/9
	 JhxZ0iaB09RLBZF5Iy0YWJjxuo4VrMqSK8DCMKtcRtS3sPUThrMAuTR+HxZ8wEyG2GZLn
	 8b4YW9RVQ4sYkYAwO/j3xrwmPofhDpVnj+WS/JAkdNM4qwmt1IfANmpc/I/y3Pk8S5eNe
	 vrfKU03tzV6xafs3U1GErxV+siiTNfwvVxN4yHKDWufv5RDYaS2Tjgp9IcYqQv0JrqPCY
	 y4drzC8X0iQAMrw3/hZvmB6diUUengMjkoQ25npoR9ZoVee2TNRixWCyFIKZiGiCKcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029322;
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
	bh=GmFqUAeg7WW5WE5GOUAUekybWlwkMUf1ykcV/HWx40E=;
	b=C3YQGIg/GflVbzQxtif0K2+Jk2M5gefy29vnWIEnhs6yrCvRg3VUcDeUWYUBVj1uaRHy
	 UfirMss83oaw2Bv66u3iSV48qXpJJyiiWdzi7OOlb9Jgm+43t6OhCrAvNls+Y912XG6s1
	 KenzFRGf9dbZIOdfB3e3mWZM6Rupdxext6aC9/8x4XAShmhXzz0AseXXQpPpwzTkYLl1r
	 +KvYBMVc8ExaVf3oUKv5+3YVPlEjvr9TxL9rJnSWLml0xdCpVk0+V27R1DJuhQ2umHFhj
	 uoG4lcjTI8WPFXgRWh3GsrZJQOQ10YQSArcx4a0gfbXOZGMtbqrOVzPXBTNbekI/2Qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=ZhU9bSSO;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=Nb6o88b7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.164
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24D260A6F51
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 22:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C24D260A6F51
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=ZhU9bSSO;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=Nb6o88b7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=GmFqUAeg7WW5WE5GOUAUekybWlwkMUf1ykcV/HWx40E=;
 b=ZhU9bSSOlM8+AlBzS6hk7HOWwyhmwhFj1OWUtKGEYl0jKbDqEiOCAKwFfJD1wqRV+WRPDxi0CzCp1pMS8du1i2c61PUBCEOSkhDvX/AA7kjebS/J1KWxR5PbFmgpwWG9VIFT2jluH6nMWaNZCDxLRkChs+R69cThXPKLuNHAblSGP64X3T7x6t3fAHa8LdRAR++LDR8bYh/HpTDRO7MFPf+DFj5ZKOpCNoe4FIe4VtnVmmX4SxUzYs53F9v8bQ16XdiJrhV83GHcnVVVQRF6W/gf5NqAAHMMOKc4OpVykNMn1+SBNOtDpFAeK/Sv35opdITqU9C5jj/5RjQCUtASyA==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11022074.outbound.protection.outlook.com [40.93.195.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id D05EC6C0074;
	Fri, 11 Dec 2026 22:48:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Eh+St5Rxs7ZbzSYjaletsG7v9HQ7BnnaGFaMryhdPY3akWUxdg+f6JgalFZKSun9U+aMKJAnb9PIoqphELOKUV+ORIwmgtk7GzM/NREBMWcm/9ecI/0j44U6c83QrnUb7wlQLkmBsyLGi1jx0/1sBSmV/UY7FCugaCeXjLtuz6JUDcEOC92Wlv6YPThKM3eafM7XFxoeg1QdUoMdC+6BVErBwKW9GqPZp2ue5aKRrByzSUE81JjAkAxN4PcGlzoHP8p0Ceo9dcGbDSdyvFHsC6EN3sj1HGCtJqMM9DTBhh7o1+NASdR3JrDO1zmyiFTUOKXul102o7mTe6HAW831UA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GmFqUAeg7WW5WE5GOUAUekybWlwkMUf1ykcV/HWx40E=;
 b=GCW6H02arX8nVOBOHiHynjKSxl1Jc4b/Vnb8SPwDHZk/Y47RhJDnkdc0AnZr6G6nHteJKNjlAa9xr+nfCk8Sm9IjU85OIwB4fj8RuzDbvoQ9sAOyG+21F9NqE/au72Lw2mFOxWE0RK7HUvXMU3ItFPDARhkqBKguerxhAU2wz9JoKAZTl4E9qYDPJuaspK8Cxlk1CAJl2A2bIJ7EQJdN0wcDWVQDg3lrATJwZFnbaEQzrc4t0TVLlXvufbHVKoasFc0WlZ7f3yHSDhgKRCYDZ/K9oRzLey8v1sEdX/5ydypWphR0zAnJAmdcgwonIEmBzTDeDWTLk6RG0N3qHirtaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GmFqUAeg7WW5WE5GOUAUekybWlwkMUf1ykcV/HWx40E=;
 b=Nb6o88b7aMS7eELIbXIIZfwDeOK8thrgLhflj9YoscXcnQEKCTQSDwB5vR23Tp3f8ViiriwNqBeLuP66yWBoCsJ9NyKRsL/8Ig3u8F86/pPR6qh8aF3bLS97XMyifGPISBXCa4GprsWHtWJuU5QmR56aTZDEB/2NIC8dEDNcXMHUIyoTxbZWETwYjInXLNknG0fPWx8GTb98X5oB/SKSq84+r6pxIJqrLxQC9y2vFHho4Mt8vITj3hHpChc5Rc9OgSVRLh9a0fvzOsnt4s2hEMjw/NW64lGjGQVJ+50WxClyo/7qTk/cF5Pj7l37jnA+jl88Io30vvAvU4zv1yxOaQ==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by BL1PR20MB408312.namprd20.prod.outlook.com
 (2603:10b6:208:2f5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 22:48:34 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 22:48:34 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v17 13/13] dpll: sit9531x: model the inter-PLL
 sync line as a pair of pins
Thread-Topic: [PATCH net-next v17 13/13] dpll: sit9531x: model the inter-PLL
 sync line as a pair of pins
Thread-Index: AQHdge76sQOvfcfJ802BEksrQvcUILdKbKcAgA4S+QA=
Date: Fri, 11 Dec 2026 22:48:34 +0000
Message-ID: <20261211224832.7862-4-arouhi@sitime.com>
References: <20261201235202.97645-1-arouhi@sitime.com>
 <20261201235202.97645-14-arouhi@sitime.com>
 <sashiko-outbox-246779@kernel.org>
In-Reply-To: <sashiko-outbox-246779@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|BL1PR20MB408312:EE_
x-ms-office365-filtering-correlation-id: 7f790f39-8be2-4408-0447-08df57d8e30d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|56012099006|261102123227099003|261021121427099003|261022105027099003|261026121527099003|261021123027099003|261026140227099003|261028144727099003|4143699003|10067099003|13003099007|6133799003|261009223027099003|3023799007;
x-microsoft-antispam-message-info:
 J3hNo2SPNS5Yf/Wrwsd2FmNb8yFiNNt9lIr03bLzP0296Mwmj+v2GUraKTJ24yT4wbfddGU316S59e9WUN+DXoJ6eFuVj7osoarDovb+Pkv3HbqNbS2FEBcnTpOp3Wrv2Cg4aACUMy237krgRKJu4K35tB7ZX65hQy6ziCEFg0NYL8JaSUD/wB/0v6s+ZVhv7AiJ4s6ObMExvDBwxgyUsEBO0XSu7XH3fJeph+FwumX+UGMl17XkNhP7rTZWsH0l6V8SpowkfNT99dxfdbpXn/U64IieKEnJso7hsS6QQiZrG29dSa9Xk3iH/LsAVsH0eZ8dKj3495ZTykw/lR9/Lmi/3VQWzUaVe5rlJHoIa+inQPLZc3al8OGbtcFb3o92IiopWB0NG3IVQo7n1zk4uUEOMVP6Q7EO9qgmoaczIIYhiSMMR5PQk4bPXwGFB9cBRpFQy+OZaMyw7BsBNbwkYJgV8K09n5otGIeon+3imv9TFpgRKaXQ8rPoHG1rRLtW5m5iHYK7w0En40Dou/khnDKLsUDAWPfBXNviSNM0oocSaZP/suNORDQ5KnlJdQaEGJRHY9hQ6/To6itTfnIx0T2KCgih5MpUQu9wVmQixpxkW+gDnNK2mZXeCOb07hW07PVPY+9/2vK3qW4MeRbpCLXXsRJoqiT6uoTBjwS8rfE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(56012099006)(261102123227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261021123027099003)(261026140227099003)(261028144727099003)(4143699003)(10067099003)(13003099007)(6133799003)(261009223027099003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VGp5Sll5NnlaNFN4RzBhd3R6MVlpSStZSmhZa1duazdFYkp4WFhjOTZ4eXgr?=
 =?utf-8?B?QzZ0WTZxd3ZCeHgxQVhQNm9zaE5xSXNTVmp5K2xkdHlsaTY0WnkvNE1xWHZj?=
 =?utf-8?B?NFpROUJVUDZheXJ6a0s5alk0R3lOTTZqcXl5NDdIN2traXhhZVQwY2NFUXdF?=
 =?utf-8?B?OExVOENXMVBhUUJydkFpc3BmYVVMaXYydzlOc2szUWxzMmh6TGZuRUJGa3lt?=
 =?utf-8?B?Wm5JY2ZPUG5PbjBYdlJHOTNBdGptTkd2R2UrRG5yWXFrb2dTcVhNN1VhUExW?=
 =?utf-8?B?NmdRbHdveGxRd1UzQ1JFOWlXRXJ6Sy9wOWpZNUFlWUZtaFVsa1BOcnlBV1NV?=
 =?utf-8?B?dTA1bi81R1RzVk1hbmZoeXBKOWg4VjhCK0ZRSGdoeEp2TFFvOUVjUXlJSWFv?=
 =?utf-8?B?ZzhKdmtiWWVBcmJZc1lJVDhmYlJpNXd6UHVBdlRrMW9tTEZzRC9HNVNHK3hN?=
 =?utf-8?B?U3RsKzBhaGxOMTVNTER2UG0rY2hEdWF2WFRMTGZoN29jYTJZMzBTNWlUckcw?=
 =?utf-8?B?QzdhOHUyNSt0cVBDcHhLdHpUR3IxZDlUSjhNT3Jya0FwRVBIRERqa2NLV210?=
 =?utf-8?B?cHVIaldPWEQzVjlDcy9iOHhqZ3JJZ2ZFUUZnaG1ZRmRrUUNjZXpKR21xYkxu?=
 =?utf-8?B?bjcvVHFzTXRZQ3B4VXAzcmJPYkZZWWoxeVRpYmdOMVJjcngrL3AyQXRYbDZG?=
 =?utf-8?B?amtRc05LRGkyeTZHb1gyZUVaa282dThIa3ArMGdIMWpnWGRKb1ZzUEc2SjFw?=
 =?utf-8?B?aktoTmZGN2tvTkhXQ0l2eTJKZ3lJbjBEZU9ubVpoaGN6Sk1BVDRVcGlWWkV4?=
 =?utf-8?B?eTNodC8wL3M2V3VrSHFMTnpTRkJwUEJqbzdQdU5oWk03aTJaK28xTm5laHhU?=
 =?utf-8?B?Rm5BZE5NZlQ5RkhHRk5RcU8ybVdUSkdUUGY0Z3RBUDdoT3pNV1p4ZG9SR2Rz?=
 =?utf-8?B?S1Q3QjJacGp2NVo5bGVtblJiVVVBUlhlZzVCTGQzQkF0WUhWMFN0OG0reTc1?=
 =?utf-8?B?aTRBZldSdmtYMy8wRXRJU3FDRHdtSEwwaFlDTThTT3dRZzlUajJkcHlyM1FS?=
 =?utf-8?B?clRsVi83eDRoWTRVMEFHTkE3cjl4YjFpT1diQ2JnM2NFSGhaRE8vRVVMeElz?=
 =?utf-8?B?U2t0RlhWeklDUmlYQWx5dVpKVWJkOVRtamNIS1lPaEpWOFZOcHZlSXlMWTNm?=
 =?utf-8?B?QVRGdXJyYmRkWFNNSVVJclpHdTh2dUdIM1VycU8yV0RJWlYvd3dOUFAxYnR2?=
 =?utf-8?B?UnV0b1A0bEpxQ1NuSnVhN3kwRWdFVmlJeXo4SnlJbCtSZ2lKTzNmRTIwaWlN?=
 =?utf-8?B?VGU2S2lhSkNYWHVzTVVXdDgrUkJLeGMvWUdaOGxNREQzODZCRzVqUkZ3TTJq?=
 =?utf-8?B?cFVac0RuOCtDNEhoWm9YL2tqUk9WWmZneG14TW5tZSs1aDVSVWpIRFpQbDZ0?=
 =?utf-8?B?WGd6STZJR1R5NWJaZkpORk95WDVMQkxDK3kzTDlQYU0xc1A1VElmZmtzaHcv?=
 =?utf-8?B?cWNwU2U1UmtqVnZQZ3hia29MTEZiVVR4V0hKOVZhUjJKNHRkY0NUNUszN25J?=
 =?utf-8?B?ZHFWaEVWdi9qVktCS1N3cVVrSzI0cTJMV1Y3YzBQTW9IWXdzV2V4clB5THBo?=
 =?utf-8?B?bGlsZEdRSUlSZnpZM0pyUllxQkhwM1FxdlVVSEtlQnlsYlo5OFNMVlRFRUtL?=
 =?utf-8?B?RVhncTByeVg0elZ5VTRnc1YrWktFbkxZWitaZlBaNGxWeXJ2MU5SbFpRM1lz?=
 =?utf-8?B?c2NuMk9Sa3laaktBU0RuYStidzY3Mk1xOVV2eXhUZThsYlZ6SkloVkhpRWEz?=
 =?utf-8?B?WnBScU5STUZncmtiM0VYUGdhb01ORHlTR2g0a0tHZUROblN6Tlc3b05oQ1Jk?=
 =?utf-8?B?RUd0b1hpNWNSQ1QyVll5TkhDbkR2WitxdXpIWGZTMFR1M09BNjN1bGh5czFP?=
 =?utf-8?B?bmlkVzJUK3FNbE1DOUVuc0lhQkRrUTJKUXZpdXp4RExnSkFPK0puYlh1VE15?=
 =?utf-8?B?WVJMOWlVUnVGdzdwaGx2YllnUXFEeUJBZFErYjFUUjB6TXNzT2xnTFZ1aFhh?=
 =?utf-8?B?UVlUZ0J3c3RheHdpK01vNGIydWhRTXFUem1Mc1l5Zldha2NDeUQ3MDlxMTZp?=
 =?utf-8?B?dERXWE8yT0ZnTG02NFdubkhVV0hCVWJNaFQ3alVDdHNLKzgrZ2FLMTF4K2xq?=
 =?utf-8?B?VHVBTDhFcTFESFJOU21YQjl0TEJzY0tORlAyMXZDdjB6a1d1d3pwT2NJcm5W?=
 =?utf-8?B?N29ldk9wb1dKb0NLaldsQVg1UEVJTHBGY1hiZGppY2g3bWo0cTgyYVNkdTd0?=
 =?utf-8?Q?j1D8aYfQw3jPIjg7kp?=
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
	eJR3FYj0+ZqLzvjZrvIwUVFaDlXzRDD8RThgYTV3MBcGIry20KnmjvssLVJ7tkAm2mHT6yVAt6gq+27hWKIkSsj5bHCO7AdvPxpPCt4DoqI2ETcNJ+/yYKO7VEnL2j3JZt7mD9nXJnR4nxkndWVnQu9QhQagO4Z87bacBTJsqf+v4RUCUtGpIlYbUuBM4y1+YThjeTpijRzxfS6ZZh3b3JHtPFlyxpq7y1eL+qe7geLdRF/+h2AyWjDzxXFeeHx7ijpWMQDIukZ97Qm5UgE7f19V+YKl5UTg1CpgkBKRVSEseTy00jnpfCrx29bah32sFFA0Tt8e8MEaHDuekVb7IQ==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f790f39-8be2-4408-0447-08df57d8e30d
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 22:48:34.3369
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qgERSpDuLCQwEq0XX2oXy1OSblwiiDJmNMSn1OeQpLrP5kAUZgErDiXbUNyJNnH7GxArEAzCJjRU5BnWPUGWDQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR20MB408312
X-MDID: 1797029320-WHXTXpmjqf-e
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797029320;WHXTXpmjqf-e;<arouhi@sitime.com>;8c54d860f1f8c5220b7e0e2570bb05cf
X-PPE-TRUSTED: V=1;DIR=OUT;

T24gV2VkLCAwMiBEZWMgMjAyNiAyMzo1MzowMCArMDAwMCwgc2FzaGlrby1ib3RAa2VybmVsLm9y
ZyB3cm90ZToKCj4gPiArCQkJCWtlcHQgfD0gQklUKGkpOwo+ID4gKwkJCQljb250aW51ZTsKPiA+
ICsJCQl9Cj4gPiArCQkJc2l0ZGV2LT5vdXRbal0ucmV0aW1lX3BlbmRpbmcgPSBmYWxzZTsKPiA+
ICsJCQlyZXRpbWUgPSB0cnVlOwo+ID4gKwkJfQo+Cj4gW1NldmVyaXR5OiBNZWRpdW1dCj4gQ2Fu
IHNpdDk1MzF4X3JldGltZV9rZXB0KCkgbGVhdmUgb3V0LT5yZXRpbWVfcGVuZGluZyBwZXJtYW5l
bnRseSBzdHVjayBhdAo+IHRydWUgb24gcmVzdW1lPwo+Cj4gc2l0OTUzMXhfcmV0aW1lX2tlcHQo
KSBydW5zIGhlcmUgYmVmb3JlIHNpdDk1MzF4X291dF9zdGF0ZV9mZXRjaCgpCj4gcmVmcmVzaGVz
IG91dC0+cm91dGVkIGFuZCBvdXQtPnBsbF9pZHggZnVydGhlciBkb3duIGluIHNpdDk1MzF4X3Jl
c3VtZSgpLAo+IGFuZCB0ZXN0aW5nIGl0cyByZXR1cm4gdmFsdWUgd2l0aCBpZiAoc2l0OTUzMXhf
cmV0aW1lX2tlcHQoc2l0ZGV2LCBqKSkKPiBhbHNvIHRyZWF0cyBhIG5lZ2F0aXZlIEkyQyBlcnJv
ciByZXR1cm4gYXMga2VwdC4gIElmIHRoZSBvdXRwdXQgYmVjYW1lCj4gdW5yb3V0ZWQgb3ZlciBz
dXNwZW5kIChvciBhIHJlYWQgZmFpbHMgaGVyZSBhbmQgc2l0OTUzMXhfb3V0X3N0YXRlX2ZldGNo
KCkKPiB0aGVuIGZpbmRzIGl0IHVucm91dGVkKSwgdGhlIHJlc3VtZSBkZWxheSByZWFkYmFjayBz
a2lwcyB0aGUgb3V0cHV0Cj4gYmVjYXVzZSBvdXQtPnJldGltZV9wZW5kaW5nIGlzIHN0aWxsIHNl
dCwgYW5kIGV2ZXJ5IGxhdGVyIHBvbGwgaW4KPiBzaXQ5NTMxeF9yZXRpbWVfcmV0cnkoKSAtPiBz
aXQ5NTMxeF9vdXRwdXRfcGhhc2VfYWRqdXN0X3NldCgpIHJldHVybnMKPiAtRU5PREVWIHdpdGhv
dXQgY2xlYXJpbmcgb3V0LT5yZXRpbWVfcGVuZGluZy4KCk5vdCBpbiB2MTg6IHNpdDk1MzF4X3Jl
dGltZV9rZXB0KCkgaXMgZGVsZXRlZC4gQSBwZW5kaW5nIHdyaXRlIHN0YXlzCnBlbmRpbmcgb3Zl
ciByZXN1bWUgYW5kIHRoZSBwb2xsIGFwcGxpZXMgaXQuCgo+ID4gKwl9Cj4gPiArCWlmIChzaXRk
ZXYtPmZsdXNoX2N0cmxfcGVuZGluZyAmJiAha2VwdCkgewo+ID4gKwkJZGV2X3dhcm4oc2l0ZGV2
LT5kZXYsCj4gPiArCQkJICJmbHVzaCB0cmlnZ2VyIHNvdXJjZSBzZWxlY3QgcGVuZGluZyBiZWZv
cmUgc3VzcGVuZCwgZHJvcHBlZFxuIik7Cj4gPiArCQlzaXRkZXYtPmZsdXNoX2N0cmxfcGVuZGlu
ZyA9IGZhbHNlOwo+ID4gKwl9Cj4KPiBbU2V2ZXJpdHk6IE1lZGl1bV0KPiBBcyByZXBvcnRlZCBi
eSBKYWt1YiBLaWNpbnNraSBvbiB2MTUgWzFdLCBkb2VzIGNsZWFyaW5nCj4gc2l0ZGV2LT5mbHVz
aF9hcm1fcGVuZGluZyBwZXIgUExMIHdoZW4gIShrZXB0ICYgQklUKGkpKSBsb3NlIHRoZSB1bmRv
IG9mCj4gc2libGluZyBQTExzIHBhcmtlZCBieSBhbiBlYXJsaWVyIHBoYXNlIGZsdXNoPwo+Cj4g
c2l0OTUzMXhfb3V0cHV0X3BoYXNlX2ZsdXNoKCkgcGFya3MgZXZlcnkgYXJtZWQgc2libGluZyBQ
TEwgYnkgY2xlYXJpbmcKPiBTSVQ5NTMxWF9QTExfUEhGTF9PTl9ERU1BTkRfRU4gYW5kIHJlY29y
ZHMgYW55IGZhaWxlZCByZXN0b3JlIGluCj4gc2l0ZGV2LT5mbHVzaF9hcm1fcGVuZGluZy4gIElm
IG9uZSBQTEwgaGFzIGEga2VwdCByZS10aW1lIHdoaWxlIGFub3RoZXIKPiBQTEwgd2l0aG91dCBh
IGtlcHQgcmUtdGltZSBoYXMgaXRzIGJpdCBzZXQgaW4gc2l0ZGV2LT5mbHVzaF9hcm1fcGVuZGlu
ZywKPiBjbGVhcmluZyB0aGF0IGJpdCBpbiB0aGUgcGVyLVBMTCBsb29wIHByZXZlbnRzCj4gc2l0
OTUzMXhfcGhhc2VfZmx1c2hfdW5kb19yZXRyeSgpIGZyb20gcmVzdG9yaW5nIGl0IGJlZm9yZSB0
aGUga2VwdAo+IHJlLXRpbWUncyBmbHVzaCByZWFkcyBTSVQ5NTMxWF9QTExfUkVHX1BIRkxfQ1RS
TCBhY3Jvc3MgYWxsIGZvdXIgUExMcywKPiBhbmQgd2hlbiBrZXB0ID09IDAgb24gYSBwYXJ0IHRo
YXQga2VwdCBwb3dlciBhY3Jvc3Mgc3VzcGVuZCwgZHJvcHBpbmcKPiBmbHVzaF9hcm1fcGVuZGlu
ZyBhbmQgZmx1c2hfY3RybF9wZW5kaW5nIGFiYW5kb25zIHRoZSB1bmRvIG9mIHRoZQo+IGRyaXZl
cidzIHRlbXBvcmFyeSByZWdpc3RlciB2YWx1ZXMuCgpOb3QgaW4gdjE4LiBUaGUgcmVzdW1lIGRy
b3BzIGFyZSBkZWxldGVkOiB0aGUgZHJpdmVyIGNhbm5vdCB0ZWxsIHdoZXRoZXIKdGhlIHBhcnQg
a2VwdCBpdHMgcG93ZXIsIHNvIGEgcGVuZGluZyB3cml0ZSBzdGF5cyBwZW5kaW5nIGFuZCB0aGUg
cG9sbAphcHBsaWVzIGl0LgoKPiA+ICsJc3JjX21vdmVkID0gcmMgfHwgb3duZXIgIT0gc2l0OTUz
MXhfaW50c3luY19vd25lcihzaXRkZXYpOwo+ID4gIAltdXRleF91bmxvY2soJnNpdGRldi0+bXVs
dGlvcF9sb2NrKTsKPiA+ICAKPiA+ICsJc2l0OTUzMXhfZHJpdmVfcGluc19udGYoc2l0ZGV2LAo+
ID4gKwkJCQkob3V0c193YXMgXiBvdXRzX25vdykgfCBvdXRzX3VucmVhZCB8Cj4gPiArCQkJCW91
dHNfbW92ZWQsIHNyY19tb3ZlZCk7Cj4KPiBbU2V2ZXJpdHk6IE1lZGl1bV0KPiBXaGVuIHNpdDk1
MzF4X291dHB1dF9waGFzZV9yZWFkKCkgb3Igc2l0OTUzMXhfaW50c3luY19yZWFkYmFjaygpIGZh
aWxzIG9uCj4gcmVzdW1lLCBkb2VzIGNhbGxpbmcgc2l0OTUzMXhfZHJpdmVfcGluc19udGYoKSBy
aWdodCBhd2F5IGxvc2UgdGhlIHJldHJ5Cj4gbm90aWZpY2F0aW9uIG9yIHNlbmQgc3RhbGUgc3Rh
dGU/Cj4KPiBzaXQ5NTMxeF9kcml2ZV9waW5zX250ZigpIG9ubHkgc2V0cyBvdXQtPm50Zl9wZW5k
aW5nIG9yCj4gc2l0ZGV2LT5pbnRzeW5jX250Zl9wZW5kaW5nIHdoZW4gZHBsbF9waW5fY2hhbmdl
X250ZigpIHJldHVybnMgYW4gZXJyb3IuCj4gSG93ZXZlciwgd2hlbiBvdXQtPnBoYXNlX3N0YWxl
IGlzIHRydWUgYW5kIHRoZSByZWFkIGZhaWxzIGFnYWluIGluc2lkZQo+IGRwbGxfcGluX2NoYW5n
ZV9udGYoKSwgc2l0OTUzMXhfZHBsbF9vdXRwdXRfcGluX3BoYXNlX2FkanVzdF9nZXQoKSByZXR1
cm5zCj4gLUVOT0RBVEEsIHdoaWNoIGRwbGxfbXNnX2FkZF9waW5fcGhhc2VfYWRqdXN0KCkgdHJl
YXRzIGFzIDA7Cj4gZHBsbF9waW5fY2hhbmdlX250ZigpIHRoZW4gc3VjY2VlZHMgd2l0aG91dCBz
ZXR0aW5nIG91dC0+bnRmX3BlbmRpbmcsIHNvCj4gc2l0OTUzMXhfZHBsbF9vdXRwdXRfbnRmX3Bl
bmRpbmcoKSBuZXZlciByZXRyaWVzIG9yIG5vdGlmaWVzIG9uY2UgdGhlIGJ1cwo+IHJlY292ZXJz
LiAgU2ltaWxhcmx5LCBzaXQ5NTMxeF9kcGxsX2ludHN5bmNfc3JjX3N0YXRlX29uX2RwbGxfZ2V0
KCkKPiBpZ25vcmVzIGVycm9ycyBmcm9tIHNpdDk1MzF4X2ludHN5bmNfcmVmcmVzaCgpIGFuZCBy
ZXR1cm5zIDAsIHNvIGEgZmFpbGVkCj4gcmVhZGJhY2sgb24gcmVzdW1lIGltbWVkaWF0ZWx5IG5v
dGlmaWVzIHRoZSBzdGFsZSBwcmUtc3VzcGVuZCBvd25lciAob3IKPiBzZXJpYWxpemVzIGNvbmZs
aWN0aW5nIG93bmVycyBhY3Jvc3MgdGhlIGZvdXIgRFBMTHMgaWYgdGhlIHJlZnJlc2ggcmVjb3Zl
cnMKPiBtaWQtd2FsaykuCgpZZXMsIHRoZSBzYW1lIGlzc3VlIGFzIHRoZSBuZXRkZXYgYm90J3Mg
ZmluZGluZyBvbiB0aGlzIHBhdGNoLiBJbiB2MTgKdGhlIG5vdGlmaWNhdGlvbiBpcyBzZW50IG9u
bHkgd2hlbiB0aGUgcmVhZCBzdWNjZWVkZWQgYW5kIHRoZSBvd25lcgpjaGFuZ2VkLgoKPiA+ICsJ
CQkJCQkgIFNJVDk1MzFYX0lOVFNZTkNfUElOX0lELAo+ID4gKwkJCQkJCSAgc3RhdGUpOwo+ID4g
KwltdXRleF91bmxvY2soJnNpdGRldi0+bXVsdGlvcF9sb2NrKTsKPiA+ICsKPiA+ICsJcmV0dXJu
IDA7Cj4gPiArfQo+Cj4gW1NldmVyaXR5OiBMb3ddCj4gQXMgcmVwb3J0ZWQgYnkgSmFrdWIgS2lj
aW5za2kgb24gdjE1IFsyXSwgZG9lcyBmb3JjaW5nIHRoZSBJTlRTWU5DCj4gZGVzdGluYXRpb24g
cGluIHRvIERQTExfUElOX1NUQVRFX0RJU0NPTk5FQ1RFRCB3aGVuZXZlcgo+IHNpdGRldi0+aW50
c3luY19zcmMgPT0gc2l0ZHBsbC0+aWQgKGhlcmUgYW5kIGluCj4gc2l0OTUzMXhfZHBsbF9waW5f
c25hcHNob3QoKSkgaGlkZSB0aGF0IHRoZSBQTEwgc3RpbGwgc2VsZWN0cyBJTlRTWU5DPwo+Cj4g
V2hlbiBhIFBMTCBoYXMgYSBwYXJ0aWFsIG9yIHVuZW5hYmxlZCBJTlRTWU5DIHBhdHRlcm4gb24g
aXRzIEVYVCBwYWdlCj4gKHNpdGRldi0+aW50c3luY19wYXJ0aWFsIGlzIHRydWUpIGFuZCBhbHNv
IGxpc3RzIElOVFNZTkMgaW4gaXRzIHByaW9yaXR5Cj4gdGFibGUgb3IgbWFudWFsIHNlbGVjdGlv
biwgYm90aCBpdHMgc291cmNlIHBpbiBhbmQgaXRzIGRlc3RpbmF0aW9uIHBpbgo+IHJlcG9ydCBE
UExMX1BJTl9TVEFURV9ESVNDT05ORUNURUQsIHlldCBjb25uZWN0aW5nIHRoZSBzb3VyY2UgcGlu
IG9uIHRoYXQKPiBQTEwgZmFpbHMgaW4gc2l0OTUzMXhfZHBsbF9pbnRzeW5jX3NyY19zdGF0ZV9v
bl9kcGxsX3NldCgpIHZpYQo+IHNpdDk1MzF4X2RwbGxfaW50c3luY19zZWxlY3RlZCgpIHdpdGgg
LUVCVVNZICgiUExMIHNlbGVjdHMgSU5UU1lOQyBhcyBhCj4gcmVmZXJlbmNlOyBpdCBjYW5ub3Qg
ZHJpdmUgaXQiKS4KPgo+IFsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIwMjYxMTE3MDIx
ODI3LjIyMjA0NTYtMS1rdWJhQGtlcm5lbC5vcmcKPiBbMl0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5v
cmcvci8yMDI2MTExNzAyMTgyNy4yMjIwNDU2LTEta3ViYUBrZXJuZWwub3JnCgpObyBsb25nZXIg
aW4gdjE4LiBUaGUgZGVzdGluYXRpb24gcGluIGlzIGZvcmNlZCBESVNDT05ORUNURUQgb25seSBv
biB0aGUKUExMIHRoYXQgZHJpdmVzIHRoZSBsaW5lOiB0aGUgZ2V0dGVycyBjb21wYXJlIHNpdDk1
MzF4X2ludHN5bmNfb3duZXIoKSwKd2hpY2ggaXMgbm8gUExMIHdoaWxlIHRoZSByZWNvcmQgaXMg
cGFydGlhbC4gQSBQTEwgd2l0aCBhIHBhcnRpYWwgcmVjb3JkCnJlcG9ydHMgaXRzIHNlbGVjdGlv
biBvZiBJTlRTWU5DIGxpa2UgYW55IG90aGVyIFBMTC4K
