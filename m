Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.164
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029320;
	b=feTLVk1UOqYLmzWxG7WfJAioUrZPPrdFgQQyiwBOtS7dI/T2Md6MHy3V1I19thkOT2p4
	 98d9iU3H/R1ch2+XmVckr+/enm7CD0Ncujdqr724Tgl1AqUUVLddcnGFfA97WiHHIphcG
	 6VZG9MzXrBMA668RX/23fIkZFQirWhi8Is/nbBfIUHu+yZp9hNiNjuzPf3Rk9NmQTOz54
	 s1MPPkuTgQgs6uNT9/I3Gu3JFKIIITzyu1fh6XC0vPEYcUVQzvE78g5Dm0EoeMkROUZKe
	 zlPj3LRINJYYPueKOu/LEtUzcFr5SuVBVSkZm/ViT3FO+6iQLk8ZcjtnWKCHMqjivTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029320;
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
	bh=UC9c9w8DQ0EYVh2GW0R4LI2Tp2idDjfon7EfLinBoUo=;
	b=jWh3DNAlEy3VSTjYIpDW7R9V86xGZaL03Gqt92DrNTsf9N0hUsG2OZHevjzH7pkgKb9s
	 U4kyQ3XC+GdlqhiQ3rNNwr5S/55b5YuNSjlKiTXBaN0Q38EiBBgau38/LbQyul5E36Abu
	 5hPaROSmjEVSPgnJ2FbMvPFZ9gTpvZAp2y6PBtUxtbXbU+hCuPBw3OartyoFW7jm6Fh6C
	 jSVtgQ48txA/5z59MKIXugJ7jLdhAf9YMdLfOxLtuk8lHMeXm2cjS02HSK6itwBEi0PzR
	 ozv2gkcECD7umh6wj3MVs/3JX/9lkNnwzN5JxUG3nITrKyA5Si876nuzsfrOdkSId9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=HEzTUaFE;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=aixaRkeI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.164
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11764606A68C
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 22:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11764606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=HEzTUaFE;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=aixaRkeI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=UC9c9w8DQ0EYVh2GW0R4LI2Tp2idDjfon7EfLinBoUo=;
 b=HEzTUaFEYpPIjMPQUykv/o55fE3e79Vn76tD6v1zCfMbGBHC5p6lduPQvfwyH7u5NsEzwWDbdPGDLHdeVxfWvBLtyxcB5Xj5fVkzEuqo4qGO8KPsUjpMrmtEXA8RKtzzong89XLU1Zsuvhyz+zg98uMwHpdqFeodo6xmyJWAov32vuApeM0Eg9thPOEpiRsoaG4Nfew6Zt68s2YNLE8iLG3MA5YGDO+2lnMym0xy4ZKx+0L88v2kMaXgn13en6tikLM5hwBolZIBg85yOGpRoGoOQPKSxGEpj4JOWEn8D04Q5LA4RYOMUbNegkmBA+navVcRZFkostmeR11yTWR1cQ==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11020115.outbound.protection.outlook.com [40.93.198.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 301AF24005B;
	Fri, 11 Dec 2026 22:48:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RQNXrJytL4HYJLjvSHDOmOF3OIfJHQ4ZgXdhJuaFCg0jIA/EnRh2DmJwQyFCI82hC4FwuJSKYrRpG2I5iJ5Y5SXgLn9e0QvnJQf+j5MtgyZf5l7fQ3gkGdxM+kJxX491yAqQgupxXUrHm52fMjkgNzTbDbMFxGr7TKMiLRPf6bB8MxsMfSAcoG8l6o4e+T6SfahlpBYofeZcwEXIvTYMhH4HnuEiEGubtOa2yINtgcGLuJUJo8G4Nso6DgSi8czfPMMp4ZpFv1fzX0PHhdrZBUEEir1H2iudURis9uKn4phqd4a34CLopcCwzOwmH1MAhRcw+V4+NsGhqGZmWFZdZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UC9c9w8DQ0EYVh2GW0R4LI2Tp2idDjfon7EfLinBoUo=;
 b=IJJX2ZaVWYz29H8kByHIFqqa6FaO1UjgHVU8koLWeABw4yoAtsT8w+SVuOAi3vCfCUgdLuinhZrD7RddG3117so9q0wc0Y7TxwZXR1eOH23VFPL035mARTa3ycjgk3dyheW8j8qWY56R2rOg/wQcz+MgienFjD3xCO5cpaapeXZaHLRrCSP7aCDZMsW6OLhgLLt7tbPsJEYXRqENiQv3At9yGRlM4FJaJ7RI3eDz9Sfod7/gIVf6J6YNQIm3jbfiBkUSAcGBq+1MZzmAwfivuB+oZlrepxEnFiqXeKYxgfrOr9CdQPrwH39noA2jb7raki7wZZIbVQZ47664MPWx+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UC9c9w8DQ0EYVh2GW0R4LI2Tp2idDjfon7EfLinBoUo=;
 b=aixaRkeIcFIXzTxHTqSdI76dCYTEga/ML+Vy2J8Gh9j3qsKnUs04axZt5xm/CpCA1CctKNAvB7IfHAjyPuyIbrrD6Fd4FXMc2mAKJkmNmflToHcsyMeJXm39Udwp3XwQDkOF5psb892hfNRauQ0TyP4jmf6IkjhkcnrLGr9a+NTxucY53VT6ukPxD9sZrv5aao9HsHZehd0jiuoQROIhIftRNx4OZu0WHmkKSSaEEV3OUaoKywVQEo8lo4bhcUZ8ooEwS1QtCOdo+z1K+B9SXdJ+9uGYYkacoACgHYbtzdeOjMzOaLABr7oY6is+l4TPLVC9kefA7u2+RkouYnIARQ==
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
Subject: Re: [PATCH net-next v17 08/13] dpll: sit9531x: add support to get and
 set priority on input pins
Thread-Topic: [PATCH net-next v17 08/13] dpll: sit9531x: add support to get
 and set priority on input pins
Thread-Index: AQHdge746Y1cfhhY0UufjhFCC2nKrLdKbKaAgA4S+AA=
Date: Fri, 11 Dec 2026 22:48:33 +0000
Message-ID: <20261211224832.7862-2-arouhi@sitime.com>
References: <20261201235202.97645-1-arouhi@sitime.com>
 <20261201235202.97645-9-arouhi@sitime.com> <sashiko-outbox-246774@kernel.org>
In-Reply-To: <sashiko-outbox-246774@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|BL1PR20MB408312:EE_
x-ms-office365-filtering-correlation-id: 8610ab67-b7fb-4898-6ff1-08df57d8e24d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|56012099006|261102123227099003|261022075727099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|4143699003|10067099003|6133799003|261009223027099003;
x-microsoft-antispam-message-info:
 4hrdZmyV02QcgvixiBuhqfGmmJWjtalpZmixo32L98oqEXAgDJLHxcxQIC9qQ8A//maSyMmHuhsDqvtyhKG4C9IyRp5NG+RtHAIyI2AV2Q+mnIpSkVifK7sNlz2GzrenNZfkz2F0cD3/37rZhFb8nab9PzZxQfx0W9yIYf4A2G8nSHmT+SvOZolIxr9UGyMoVphmHbNIM+0mmLBkEbfthv5bIiCpjDdnGMf8S9pz3trINTv7IQViA2ntLDJ8ORNBy0/ROdcOD3ViWcXvbUSb++zEdekcB5dmfQfWeZsIYI26Ms0W/nLy7ltoX65fHPjAhi0j8gQRefrCnyHirRb8flRRd0t9ynL1wr5QtNZfkHNgNR1xi1jDfrKhmdqD+gKMBObQSk4JxBZXSnRvEQg+f361N0ozt+Hp0+fuD2jTrqK0FmkRyTE1AOWMFRBStDUrvr693CyWwuH86pJjsJ54VxxC5hGNPoGBWxhC2hmzx0d0qUTMvCqF3MypBCdRO5rvNeB6LKMhdMEGH/kPQTzJaiAUeVAjxBaHIjHUA8Se7L0zPSl1xvjWbRgN/ImfAmxVJMj13WwPVABRbE+khn9c6Tom8ayCFVpqjobbyBCyE43HdqRcQb9iK3t3ZFisKFbLxQedqlZTcZkW7p/qyvwtjkw6CJX/CRyVlT5TsndLRSfkOuRB/LqHQni7kOLNmaUGqAC/TrSMAU/VZyre1jcHZznGwGIQZtJu2ebkG3xDqhI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(4143699003)(10067099003)(6133799003)(261009223027099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?blZHZWxocnI5bzFhTDF6RU1HUE4zelNRV05HcWl6RlFwTGU2MkJHNkljZnBq?=
 =?utf-8?B?NzdJU01CTjd0aFl6dmkxanU2T3dGVG5ZNFJXQTNrOGZrTmhCc3BTOE92R1dO?=
 =?utf-8?B?MzM4RmtyYjU4YUFNdVlxWVpTNndnMTRjaFhMZ251SWNrdFN4YjZSV090Lzd1?=
 =?utf-8?B?d3d6cE1jUWE5VmRRbnh2SGhZSkhYTm9LOFRhZEQ1aHA4NVNyUUVhMmpsUy9D?=
 =?utf-8?B?dWtpeEtRc3p1ZjEvNjNEb2JtalVETlM4ZmN6T1pzNHFZMXVKdDl1RTAwZkpq?=
 =?utf-8?B?L1E2VndGSzRXQ3hteU9GUWFjQXlKOE9xMFNZUjJJV3U1WG9EcEUybjN4eitV?=
 =?utf-8?B?VmJhYmhVUm15c0plWGRFbXZvKytSRkVxblBIZmFFQ0t3MDZsQW1tbDc0bHNJ?=
 =?utf-8?B?STliWmNML2thOWprR29aNURjUUdMQW5vT1RrTUhOekNmRlpFNVlqdmo1Y0F1?=
 =?utf-8?B?V0VVV3g4MDJsQzlRRmFtZWhLR0RkUGwrcTJFV3NCUW16c1NRaXlEeFp3TUJG?=
 =?utf-8?B?T1M0Y2krMU9RTHJwLzY4eUxiSjduc1FHL05DZ095YUU2Y3BSUHN3UUFvQ0du?=
 =?utf-8?B?bytiR0Jja0dua3huNFBNOWR3MnR4Y1k2LzFndXRONFQzdTVvVEFaMm5LVWRi?=
 =?utf-8?B?dXNaSERNUlJ0RnYrd3Q1RmNkeTFvSHpTRm02blFaNzk1UGVMaHlHWWU0b3VG?=
 =?utf-8?B?Vk9mRElFZ0ZnTFBIbzRtSjdCOVBVMW9kU01zMTBZOEVYYUpTYmVETTlJQWY3?=
 =?utf-8?B?aFNVVjB4bE1pZHBTb21ERVMyTDhUbFJ6dXA0QmdqcVg5TG5IemlQTndhWmJO?=
 =?utf-8?B?cktZdC9YcnVEQzQ3bU5UTlZoMXBESmZGS0FnUVFOVlEzNTZuZ1hoYldjQ3V1?=
 =?utf-8?B?bm5mMmc2RHh4NXdkbENENlMycUgwM2xNcUxCTWhMbmdseFZtV29lOXBlbjFO?=
 =?utf-8?B?WVdFZUVIc3NlbUVob3llSDlqSlhEblRZK2hweTY5bnFmZWpyQ2xMMmpaZkpi?=
 =?utf-8?B?TWtzM1ovL01qdk5RbWcyOGFQd28wMTNjcGVvMVNvR0U1enYrYWhmdGc4VGx6?=
 =?utf-8?B?UFJRRTc0L1h3VWZGOG4zM3hkcjdNRzFmK2k2QUg5U0hOc1QxbjFlZUd4Mnov?=
 =?utf-8?B?M01HcVlsY1Jrb280MlhFbmVLd1Z2RWZmeDJVeENaRGpqZ24wTjlFZG0wK2NT?=
 =?utf-8?B?TFpyS3VIV3hTRlgvYmdDcTJQODg5alJ3MEVHYkd5dGJlbHEvMUVnQzFXOEhV?=
 =?utf-8?B?QWhjcW9uemtBdDE5TldISW1iZnNQNS9sRVRORXNTcnkrYm5SckNra1ZMSXhv?=
 =?utf-8?B?Zm5LVmNmdzVkb1c0Y1BOVVBrWjlnOUplWCtWZ1did0FrdS9aV2NDVjI0OXdx?=
 =?utf-8?B?c0NCZnAzU2NLMU56T1MzTjVhQ01TUTdnei9IdFcvTTBsS2RDcy9BT09jaVN1?=
 =?utf-8?B?TFdzaEFmejBWVmdrVERvZXU5TTFKenA2ckJlMmMwUlhyZDVKSktTTkMrOURV?=
 =?utf-8?B?cDBxUDlmeGloT21oUlhycC9lcnhlaVpGUG00Rzgra1QvNjd5OC9iNmgrci9D?=
 =?utf-8?B?UW9mWDRPWS9vV3M3SUs0aTVWTTdpR08wdkJtWlFyMnVHVkdiSTJyT1BvR0pt?=
 =?utf-8?B?NnJaSGdSMFo5OUE5cCtlNFRLempGWllLMVdOM1ZHU3ZVQllWb21WUlgvVWlF?=
 =?utf-8?B?VmUvZzlFYjg5N3p6UmlpTnV4a3VRaEltMnZBVThvWFlJQ3lRRDh0ZXZwSVpD?=
 =?utf-8?B?SVZJSWFJSC9CS2NZMit4bEovM2E5MHliWXkyUHA4bFR4ZnpZTzAzTy9FTldF?=
 =?utf-8?B?WmJRN05FWUhUM1dzNmIwdmkrbGNsZ090czUrUXNXUnRjbjhINERldjdBMHgv?=
 =?utf-8?B?OGhoS3VOeFFadnRpTGR6b2x0OXBUaVZDR3pyOWh2QkcyaW9YalNEcmRMMmNx?=
 =?utf-8?B?UzU0RmZSdEdMU1p2ZThyVHdER09BS3FxN0lJSUQzZkNmYVJSQ2phaXBkVW9n?=
 =?utf-8?B?a0xYc0VUVFNoU2pGVDhEeFBnODVRWkl3U1JsOW5xYVdQRTZzSHBYblhFVjB1?=
 =?utf-8?B?NlAwTHNGQzdrQ1Vmb0poMGcvZ2ZzeWZrMm1KVGFaQVVsSHI2UnJUSmQzbzdH?=
 =?utf-8?B?K0lZWXFOQUxsVUI2VzZTeEdSV1VmbDh5cUNEelluUDhKTEt0YXcrSnIwKzNs?=
 =?utf-8?B?d0N6dnlHK2hkWmlNSEVDUmVhS0swTXpVdFViVlI2enVsdEZVSVFGbks0d2Vn?=
 =?utf-8?B?WjZrWDgwTEx0Nys4dFdGVWVQcVljRFg1RGFlNW1GdjYxZ094UnpaTy9maEdU?=
 =?utf-8?Q?2rPbcXDf9APBS2OvlO?=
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
	dg5KlRNjznr3gTFds1rtmljmCwDFc9lBOcFiIDm7Q2e9Tja/gWvKX/Jpt7unPdWNuqzIhDgpEwq2GDLuwmrH4G22wjMcfOkfFAcSN686jhSrftH/a8d0TjIOSlZOZjDy2H5D2f43vK9bYv1v+QWeh8iUB5fKysQPQXLD6lmmDSN0n3/W+80EkdPyGZu2w2QkXJL23e0JxvgsyEfRhOQKdAhRkhgRXdQSvu3yStLtHNhrp++Oe5eskF+JK08qUy5g41H4bCkdjecEN8OAyWaHA2P6y4Va1x3jKQWWPBHxooJb77rlsaLEjnsaCbeMxmvLeBJs7+jFlT0ingBewQAj4A==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8610ab67-b7fb-4898-6ff1-08df57d8e24d
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 22:48:33.0661
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hAaaxK+HE58DlQB6vMUieMBYaKZrdF+lBHpybu0rfmF00uXC9J6fqPYdTiHZkazY3ma4h6pce9ae3vb6VTZamw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR20MB408312
X-MDID: 1797029319-FqsC7xj_wVkH
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797029319;FqsC7xj_wVkH;<arouhi@sitime.com>;8c54d860f1f8c5220b7e0e2570bb05cf
X-PPE-TRUSTED: V=1;DIR=OUT;

T24gV2VkLCAwMiBEZWMgMjAyNiAyMzo1Mjo1OSArMDAwMCwgc2FzaGlrby1ib3RAa2VybmVsLm9y
ZyB3cm90ZToKCj4gPiArCXJjID0gc2l0OTUzMXhfaW5wdXRfcHJpb19zZXQoc2l0ZGV2LCBzaXRk
cGxsLT5pZCwKPiA+ICsJCQkJICAgICBzaXQ5NTMxeF9pbnB1dF9od19zcmMoZHBpbi0+aWQpLAo+
ID4gKwkJCQkgICAgICh1OClwcmlvKTsKPiA+ICsJaWYgKCFyYykKPiA+ICsJCWRwaW4tPnByaW8g
PSBwcmlvOwo+ID4gKwltdXRleF91bmxvY2soJnNpdGRldi0+bXVsdGlvcF9sb2NrKTsKPgo+IFtT
ZXZlcml0eTogTWVkaXVtXQo+IFNob3VsZCBzaXQ5NTMxeF9kcGxsX2lucHV0X3Bpbl9wcmlvX3Nl
dCgpIGNhbGwgc2l0OTUzMXhfZHBsbF9waW5fYmFzZWxpbmUoKQo+IGluc3RlYWQgb2Ygb25seSB1
cGRhdGluZyBkcGluLT5wcmlvPwo+Cj4gV2hlbiBjaGFuZ2luZyB0aGUgcHJpb3JpdHkgb2YgYSBs
aXN0ZWQgaW5wdXQgcGluIHJld3JpdGVzIHRoZSBwcmlvcml0eQo+IHRhYmxlLCBzaXQ5NTMxeF9w
cmlvX3RhYmxlX2NvbW1pdCgpIGZvcmNlcyBob2xkb3ZlciwgbGF0Y2hlcyB0aGUgbmV3IHRhYmxl
LAo+IGFuZCByZWZyZXNoZXMgdGhlIGNoYW5uZWwgc3RhdGUgdmlhIHNpdDk1MzF4X2NoYW5fc3Rh
dGVfZmV0Y2goKSBiZWZvcmUKPiByZXR1cm5pbmcsIGFuZCBkcGxsX3Bpbl9wcmlvX3NldCgpIGlt
bWVkaWF0ZWx5IGVtaXRzCj4gX19kcGxsX3Bpbl9jaGFuZ2VfbnRmKHBpbikgd2l0aCB0aGUgcG9z
dC1jb21taXQgb3BlcnN0YXRlLgo+Cj4gQmVjYXVzZSBkcGluLT5vcGVyc3RhdGUgaXMgbGVmdCBh
dCBpdHMgcHJlLWNvbW1pdCB2YWx1ZSwgaWYgZHBpbiB3YXMKPiBEUExMX1BJTl9PUEVSU1RBVEVf
QUNUSVZFIGJlZm9yZSB0aGUgdGFibGUgcmV3cml0ZSBhbmQgaXMgdGVtcG9yYXJpbHkKPiByZXBv
cnRlZCBhcyBEUExMX1BJTl9PUEVSU1RBVEVfU1RBTkRCWSBpbiB0aGUgaW1tZWRpYXRlIG5vdGlm
aWNhdGlvbiB3aGlsZQo+IHRoZSBQTEwgZXhpdHMgaG9sZG92ZXIgYW5kIHJlLWFjcXVpcmVzIGxv
Y2ssIHNpdDk1MzF4X2RwbGxfY2hhbmdlc19jaGVjaygpCj4gd2lsbCBsYXRlciBjb21wYXJlIHRo
ZSByZXN0b3JlZCBEUExMX1BJTl9PUEVSU1RBVEVfQUNUSVZFIGFnYWluc3QgdGhlIHN0YWxlCj4g
ZHBpbi0+b3BlcnN0YXRlIChzdGlsbCBEUExMX1BJTl9PUEVSU1RBVEVfQUNUSVZFKSBhbmQgbWlz
cyBzZW5kaW5nIHRoZQo+IG5vdGlmaWNhdGlvbiB0aGF0IHRoZSBwaW4gYmVjYW1lIGFjdGl2ZSBh
Z2Fpbi4gQ29udmVyc2VseSwgaWYgdGhlIHByaW9yaXR5Cj4gY2hhbmdlIHN3aXRjaGVzIHRoZSBQ
TEwgYXdheSBmcm9tIGRwaW4gc28gaXQgYmVjb21lcyBTVEFOREJZLCB0aGUgbmV4dCBwb2xsCj4g
dGljayB3aWxsIGVtaXQgYSBkdXBsaWNhdGUgbm90aWZpY2F0aW9uLgoKWWVzLCB0aGUgc2FtZSBp
c3N1ZSBhcyB0aGUgbmV0ZGV2IGJvdCdzIGZpbmRpbmcgb24gdGhpcyBwYXRjaC4gSW4gdjE4CnBy
aW9fc2V0IHJlLWJhc2VsaW5lcyB0aGUgcGluIGFmdGVyIGEgcmVxdWVzdCB0aGF0IHN1Y2NlZWRl
ZCwgYXMKc3RhdGVfc2V0IGRvZXMuCg==
