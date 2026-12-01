Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169121;
	b=f1suQAY9RTxqCAN9ePnRObfW8uCkdI+ZTEntxLJ6YR3RfzvsTQU0dga4iIZj4kJvoywH
	 YNk588wx0wUDTPp9/mGZMeEeoqVbfj8d9aI6onAhVor7FYUpjoRf2ebX6hprkCONfRIPm
	 JQ6D5hQfFwRkQnIkwmUi1hs9t+yHxHPomrY7xZYmEfzX+bnSEiYcBo1l6a/tuejVRzDn5
	 MVhehQ7lq+9cNmQJ8+2juT+t+0qfkDMxciCp2gOQnV8ulecoTdZ9ZrRXCIe+uX1BixzDK
	 OfQDuGbH4r+4MgvA9ZBcE0A7kr2ReSHxj9xQYtpLqwWtVVNz/87jpl/ueRdq3EAZ3IQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169121;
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
	bh=PDJ40rRW/lEpjFw+JN1mM5fDvdrQHzoko6OXbrGtUZI=;
	b=vkEyOBvOOtMaLHVg+ZBFbQjUIYrQ6OCZ+R3SS5KEz/WtXjNzOF3je7GOJJ064BHqPldB
	 CijEcEW5oMd+hzx33YmjIyuVAlPj1+O4ym0ytU4/ZNEKpYPHD7rxtaT3pB8p3C0lpyV2z
	 hwAibrJQZoQ4Uh6gLAy9wA7apScBC0V8R9GXW3ycsFyoaBB5Svn8tP7M2X5E8t/jswMIs
	 NOtZFYEzTDiO2obzCE91WOCK6CfNWa3M1H6fRu8DfAAAuthXEWJYNrxISr5QzNdyEAz2n
	 b5IH1mRuVFrxqlRe5r0+4HAFuOXsKmPbHEYc81053hwJC6kQLpZ3sG0azkQ6paxmfSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=iZB08LEG;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=dOLqevIk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADB9606A330
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 23:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ADB9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=iZB08LEG;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=dOLqevIk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=PDJ40rRW/lEpjFw+JN1mM5fDvdrQHzoko6OXbrGtUZI=;
 b=iZB08LEGDlamQpIe7debCjkz8KMvOJXeewNSD2yXVBI6m8shZNQZdlXI8+sQFcNCkTbKAHgK26Y4IFraSoJ721L/BKYiUSZiAmy0MP+GlHcCgwxi9GeKKR2Q6Hi+/kOEMZiTqzof6VU7GiJbTBFm2IRUobZd86Lf/vKCK8rDYMEKqpZsg+VxPXn+yeTyys93reaLsLqMxcmxFTA1dmuyhOHOCDJNPEJBEKTiuqPHgq3Jpg4lx9mYq4whHJMSqxrhTR8gr3v+ADJhS2WS2AYt5g7PusQWtRLgJ8Ydi9NgOdCU5tvAj00TxKtsLZGP/5ra6kDUywhZQ6s8ZrQgXPWSGQ==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11020128.outbound.protection.outlook.com [52.101.201.128])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 6EE6C1C006A;
	Tue,  1 Dec 2026 23:51:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nQOhCb7sww8WHTQYDdzykLC3u+/jMbhxm77db7o+Fp3rXIBcXFecVcdtfaG0VOChg4FgrG7v0vbPHSpjuMpLXWP4wDDOYFmYXLOkbeO0VDAUb9gTEzrlmoqTFC95cj/EJOt96TufNjoNBGki5ygfWL8HwoVnTM27aQnQak1scawCShkgIHBnfTEmSoJRvlGw1Ipk/nwozUKoOUybqAEocbvuOFr2UEam5DkGXWluyOCrZnqFRXCi0Xz3yTHfG6xsWA0VD66N3pLUYwm4pUySv8I+wq/9lS0m2nVNyqPMR7cPUZiEsSi8zj+nllQvnd+arxPS+71kPlt/FwrkQsx2sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PDJ40rRW/lEpjFw+JN1mM5fDvdrQHzoko6OXbrGtUZI=;
 b=cDk5ior+1Y7FW6obT33fhS/329DsPwXWGVQFKOdgIGviHtDs76tiWiWikdGpvASPcUR5tx+wStXJDKBck5XFfPOTc9jIHTvdcbb8xAnzCImafPZdFiYXf1yKgL0JTOoX+3PYTuEhvxnef4ASf4+2FoWTtA7QMhhniJTDrizXVxRKMGb9bW+OsOOuxAJ1ZAVJYbq9HMZIl3VSDsW8yOUQbL2dvqKi4SX2zGk5JhbIGvtF4zRr/OoPBgVx1nS5B3oZ9RbF8OwdsYUMpi/9Ro/+Rt3IXDMsRySoF7qfby1FaA0VdkvLMHn30SHmT7F+vfBfRL56wVAAgoDzM59DxKDtlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PDJ40rRW/lEpjFw+JN1mM5fDvdrQHzoko6OXbrGtUZI=;
 b=dOLqevIkH2tkkRC1ushdHI6CNwnuyoNNYkRZUbVHHbQc1Id5rP5IARmp4UHFJfTuT21r5nhTse31P9iGEBzpnE/WIJs2904vOFVv1yfmUCgA3uqmeeQFXX6vgSkKlE8EW7wApiOSjS36pSWffFyD6Q/LFr9LeeiFuJCiun2iAE4hpa0cXpI5Q7AKqfgre4eHrEfLGnbMWSxK+AI3nSY+B4KlDQgXSi0Jym1tT7LhPQlc6VMNQ5QO/7kc7xP0/riNkIk7NVg/rU+zWdQLG6lq5XstNdyufGNOnKkRAbcnCfwNhTn8KkETm2QeudxYUa2iDFQPdLAZ2ARJKAmSLKeeKQ==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by SJ2PR20MB6330.namprd20.prod.outlook.com
 (2603:10b6:a03:502::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:51:51 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 23:51:51 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v16 06/13] dpll: sit9531x: register DPLL devices
 and pins
Thread-Topic: [PATCH net-next v16 06/13] dpll: sit9531x: register DPLL devices
 and pins
Thread-Index: AQHdeHlr3Ba+l0kzNk2KIePxs/B97bc3lFwAgBFYiIA=
Date: Tue, 1 Dec 2026 23:51:51 +0000
Message-ID: <20261201235150.96443-2-arouhi@sitime.com>
References: <20261119225752.41846-1-arouhi@sitime.com>
 <20261119225752.41846-7-arouhi@sitime.com> <sashiko-outbox-226322@kernel.org>
In-Reply-To: <sashiko-outbox-226322@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|SJ2PR20MB6330:EE_
x-ms-office365-filtering-correlation-id: b0770da5-5ece-49a2-38f4-08df5006123b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|38070700021|10067099003|56012099006|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|22082099003|18002099003|6133799003|4143699003;
x-microsoft-antispam-message-info:
 NnNxUdp/2OMZBYR5FPpeOrGBQheUEDCKjWtXnQ2raXxDXHGgiVi198ixkfb5IGiLeMV4NDj6WlC/E/NYif5Mg3CNcgh0gKLj6PYTUsagY1gMS9cUKLuc5h2/2VbCoNE8U8Knvi5Hr8LKWWO3M/ru4JpOqVrE0dWDFDLZxMQ4SJtTrkYGl0pnCnEQdnieS+ayvScnwb8t3TW6SEl6HuAQvgE7yV1T7+tISB4Larld4PYKgkCHpMTUKHgO6QhxzTGX5xZ7oOr6y8YPY8yv2zeFQx551ofXygYRUl8WuOJYDO+77VA59zYI5pMqW5aYZac0Xswd23GBiR9cwAZEf6EyoAfCW4sKpuDZnCkNH5np13+9UrEEnqaRj/cW2hTf8dS+MK3CabY4DzOs1jkJXXxg49nUU+NOSwNQFaV4+FzQv9anOhM8BSH/mC6XNJousxsqowMiOCFfjHO1YTQsS5lUbxcjwNjt8IwXxYKtaMj6brikPzX1gw8/qwC1BuLMP+Hnplu4z2tPRjc1pVFWk0OfzcyzwHywX3czcOG57z6MHyr44MOO+Mm3oiw9bvR9rhphbPIoZ/es/lovI68w1I9ELg9buP4cUajPSGZm7VTjFulqEW6MVUs3MSMZJvEarCUR1MQG5T4JOEAOw/IQbVl0lLpo2l0ahIX/nKOBUjccY9g=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(6133799003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?eRTFndDng3oM1EEyErgHP8V9k/NQzRtB763xUhysPa0g71LxZMU/kA3h0v?=
 =?iso-8859-1?Q?xysnS8Dxzq7ozsO4FEhWM5r7eEmiJwcj/6zGKIJTPfGAYVUyRjhZYMhfAI?=
 =?iso-8859-1?Q?PNstz5n13WDdKt3ldAXHmhq6jI+71/K8bajukbNZgD/cbEAizFve8Qeh7V?=
 =?iso-8859-1?Q?mlWawGxY5lP0K6nhCLt9pnMxc3FIABbC/MRjhFGHsM+A8pZ+d3kkZEPmrb?=
 =?iso-8859-1?Q?XQKrqHPbY9Zjb6xYH3do05w6pTotOzQ+nKBrRSaz+bj3kSZHbKR5x6NStU?=
 =?iso-8859-1?Q?KeLjDh4p1r9VABORWk2GEmFT4xQF4RXkfwZLw9qsI/kbyToFdkUj9FWQLq?=
 =?iso-8859-1?Q?DPtPrNUUc10TtOtAsW3/1Q61lef900zSSLN8qiaCgScl+IChn4zG6ZGdcE?=
 =?iso-8859-1?Q?zLMkZ7vTzO2hO9LhoWhYZTAERULWyBOrVJm3T0mv+nLcvMzGqNqHWwAZeD?=
 =?iso-8859-1?Q?uc80zOdDx3COh007tln6c3Q/3vMyR5OZb22rXI7VjCEiJWxwxG8t5BctUj?=
 =?iso-8859-1?Q?rbc2l0qEcVgUB6jHbmkvWalpns0FPXxWoLzcMCiEO2+vp05N+C0PXvyZLl?=
 =?iso-8859-1?Q?HZKoXPK/XX+VZPB7IGGqLOvihxEw6Bp6kfw9vCkj/J9pdF+KYQrlsES4kf?=
 =?iso-8859-1?Q?5TH/6Xx7JbTAp4ZYxUCgGkaghukyOK0ATazehrs/L2iuAQGB2LRztvp+p3?=
 =?iso-8859-1?Q?H6J3PFJ3xjoYQtfd1iNgAMAiho8FCj7uoHKszsZNkYPCmoVkCBTQYFEb2S?=
 =?iso-8859-1?Q?qzLCTpQiXACFOkb26zo02bM1vROpTYRFFi1Tu+3Fd6nav2tta0pN9VwiQU?=
 =?iso-8859-1?Q?6IEUGEE745qNRH7xnTwlwbQk8TpKv+G3NIF/JEWrsBR9Wxlns8nKPe20/V?=
 =?iso-8859-1?Q?p3phhWPvFw2m2EsYxGtQ9wxNWS61jx0KStvs4hyqqvBdX/TLRQlzk2UBXn?=
 =?iso-8859-1?Q?9+62d/gYctTwSe72x/I4prM5erYCpJuwtkz/AIt5ms6cSD0n29RwjZ8qFv?=
 =?iso-8859-1?Q?gOUdqxH8WehZzepsJe0smvG77MEn5mpHx79/Y4iEQhsO3rOX2kIG7Pk/cO?=
 =?iso-8859-1?Q?YiVbaxMukGPOYOmvbEVzdwGxXlXf8Q+8BlN9ht1tGybLsLIOQQ6ZFcF2dM?=
 =?iso-8859-1?Q?IR/7R2T3XBmsU4lnzVIU7thQxz7UXDvu1n07zy3A2yTSvhEztCjk7M2PRM?=
 =?iso-8859-1?Q?vScANugS7aXWSxq+ej+5wiOqCLll2YYHC/+PgNaj+E1qh7OofKBv/SzXnT?=
 =?iso-8859-1?Q?0MjCtvCmnxo20lpihEQ0i+I4h1zbkER24T36ROtLpYh0UOV5tkzqChxz92?=
 =?iso-8859-1?Q?4iT/0R7gyzwE7H7elL1U7iE1dAj6cnr2DcyXXpKqosvakrBEMht2/McXEi?=
 =?iso-8859-1?Q?E1TtXcQJtXWU/CwbnJqlNcpyXrGQyB5FTVd0ttrueDP3UnAJpwhrIKcyOA?=
 =?iso-8859-1?Q?KYcvOmy2nvMA2K2L1q8BPxJy8I31/zODtEllPmZiRObplhrR+dO5o0kptz?=
 =?iso-8859-1?Q?HKUjYd6+9P/RrdnxsWIgS9DVTx0qgQPD7LsZAiFEFl2M3gP3juux/rOZBQ?=
 =?iso-8859-1?Q?dTnV84gJdLJ+wTkdUW8MbxadOiGp3nfLkNB71flSU50Kpe1PpNtq6Colm6?=
 =?iso-8859-1?Q?AsrroPYjWuItLTPdLmcyC4tWAq7bkOBXO6MenQQlfNQEJFkrDYhLtIuOIy?=
 =?iso-8859-1?Q?7GoOcV9nC+WHZpNUz3Mc8Uj9GYPo1+paBOIdUllpAvtBlkRt0hNV10uaxB?=
 =?iso-8859-1?Q?yCYaJtOgXZex/5emdgIHfsarDNd7zyMNPg0WFjZqZtDpDr?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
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
	inn4aMQRRena24mSRA+M5RHnlh6RmPVR7f7G1Nyt6SNojfV4tTtCtoxpCm/QvjBxiBn6H5ZBkANTyvuwYwEkXWZG3Gz51hFIp+hdZ7W1+TI2BLm0z1578kw0ByIXjdDUXFH49CUIGujt+kAAJWrnAjkhfaFVUhiWia+kP5Uj0KRtoq7I0i+20MjDoQTFyzDrXp79o25wVYqIYRyoVgecQ/mjVdRiBtowzUare40349uqgaIfPQKI97zV0WeO5RbNq2YZcdCvNGrHSbe7OXhy+7ZiMsJz/huSYWumSoQgUnssJaeQeG/CyXJW8E08DH+4qaaJUfk0Z2vkPpAgNxyu8g==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b0770da5-5ece-49a2-38f4-08df5006123b
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:51:51.5008
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: aXXxQCrYpO2AeLsgaRvnnMDi4lvtcT5soy8671majY4UboYWTcurdV3Qe1RjMv2p/I5sE50vfeKXZlTL7zOfpw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR20MB6330
X-MDID: 1796169114-otzmz2hOV60b
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1796169114;otzmz2hOV60b;<arouhi@sitime.com>;8c54d860f1f8c5220b7e0e2570bb05cf
X-PPE-TRUSTED: V=1;DIR=OUT;

On Fri, 20 Nov 2026 22:58:28 +0000, sashiko-bot@kernel.org wrote:=0A=
=0A=
> > +=0A=
> > +	sitdev->irq_ack_fails =3D 0;=0A=
> > +=0A=
> > +	kthread_mod_delayed_work(sitdev->kworker, &sitdev->work, 0);=0A=
> > +	return IRQ_HANDLED;=0A=
> > +}=0A=
>=0A=
> [Severity: Medium]=0A=
> As reported by Jakub Kicinski on v15 [1], can sit9531x_irq_thread_fn()=0A=
> trigger a level-triggered interrupt storm if the device profile routes a=
=0A=
> sticky latch outside the eight registers cleared by=0A=
> sit9531x_clear_notifications() to INTRB?=0A=
>=0A=
> The driver does not program the INTRB mask registers, and=0A=
> sit9531x_eeprom_state_report() reads the sticky SIT9531X_REG_EEPROM_NOTIF=
=0A=
> register at probe and leaves its bits set.  If an unmonitored latch like=
=0A=
> SIT9531X_REG_EEPROM_NOTIF drives INTRB low, sit9531x_clear_notifications(=
)=0A=
> succeeds without deasserting the line and sit9531x_irq_thread_fn() return=
s=0A=
> IRQ_HANDLED on every pass, preventing the spurious-IRQ detector from step=
ing=0A=
> in while firing continuous I2C transactions.=0A=
=0A=
In v17 the handler and the poll read every documented notification=0A=
latch, EEPROM_NOTIF and NOTIFY_5 included, and write back only the bits=0A=
found set. An interrupt with no latch set returns IRQ_NONE, so the=0A=
core's spurious-interrupt detection can disable a line another source=0A=
holds low.=0A=
=0A=
> > +	} else {=0A=
> > +		*status =3D DPLL_LOCK_STATUS_UNLOCKED;=0A=
> > +	}=0A=
> > +=0A=
> > +	if (status_error && chan->inner_lol)=0A=
> > +		*status_error =3D DPLL_LOCK_STATUS_ERROR_UNDEFINED;=0A=
>=0A=
> [Severity: Medium]=0A=
> Should setting *status_error =3D DPLL_LOCK_STATUS_ERROR_UNDEFINED for=0A=
> chan->inner_lol move inside the else if (chan->inner_lol) branch?=0A=
>=0A=
> Because it sits after the if/else-if chain, an unused PLL (!chan->active)=
=0A=
> whose inner_lol bit is set still reports DPLL_LOCK_STATUS_ERROR_UNDEFINED=
=0A=
> alongside DPLL_LOCK_STATUS_UNLOCKED, and sit9531x_dpll_changes_check() wi=
ll=0A=
> emit change notifications if inner_lol toggles on an inactive PLL.=0A=
>=0A=
> [1] https://lore.kernel.org/r/20261117021814.2220156-1-kuba@kernel.org=0A=
=0A=
Agreed. In v17 the lock error is set only for an active PLL with inner=0A=
loss of lock; an unused PLL reports UNLOCKED with no error and sends no=0A=
notification.=0A=
