Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169123;
	b=In35vjWAFLfvBoUI0Wsur6NOhMUGv8Lb0pIs+jLdU0MtlDIxWUy+VrZLsSvFcdh87Ft5
	 7ju44MBUcUxEDu13KrYKafdsKDM7DSj8HjrjHW5CdTpeBF3nAGkejwWfBNI7X3OD7iU2T
	 XBUXnudza5GUxH+4DgPqU+XTfueawBclZyZs+uVk/v6SQ4o2L4iMIxMHnWdMrN1hqGfKe
	 duDg6apqwv9szfYLt7K7vxaIewc2XFXooctRwhZUSl3AEBLpGQw3cN6f4RXywEDcYN6Ld
	 EIPIWQNudyOC8VR1corOg/Bten0EEQpCrEFLhIH2W1xVe/lduR6zIkE6W32qZJcR5Uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169123;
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
	bh=D9DykCC7m20Kv/AanexjUB31D0Ng4VIaU5NUK/7hv6U=;
	b=zXBeTwe+uPm/i6ipONJ+A/tLh7P2xiW123JGCAJXuw8SC9G0m6WvTpA5Qj8NpdyA1Yxb
	 SZRQLoptv4dZ03iAMgnJHwLNc03WIMqgAdO45SkEnT/3o/p4QaOQKLNV0qndukVftJ9fD
	 wi+qyjMqEPoLiIWNsiCFWxiA4VtJQQQLYmmjr22Iafnt0WSmakhdcaK2fHup4/4m/la0b
	 lNs68vMmQNm1hs2mBtIPxMtAQKRe2oNw4S0wqLhC2vkF1ODcxoslavZjbzKXY7F3H7dXB
	 T8uiiENy4s3cq1uP6ZiNku6WFuQ7FjHiFnh1rquX7lDwVhyYfU5iGc2dm0zzWETX9ZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=HiaUbJZ0;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b="jiYXTav/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63ED4606A6BD
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 23:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63ED4606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=HiaUbJZ0;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=jiYXTav/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=D9DykCC7m20Kv/AanexjUB31D0Ng4VIaU5NUK/7hv6U=;
 b=HiaUbJZ0ZOUnWJODmhumGLiMqCcgRD800K1iPgp08vUBxIhKTkCL+tjJ5WZzsxZZQ18smWxXlDPSL6ozlEU2ndHngda4NXzOjjJOulK7EQ+o0fz03PW+RbPeuVidyWnC9Lrdr8HvqDXvUFIjqfqQdEM0IAPOVSTlvlG3F/nAZ73IR4FcPIUAuStB5orNBwFY2bJwYQ8Q888ltGxhBp22subwGijjvI8xudBYoDH86Bhuj6LzL2OQy0oL+nHvNmGIqlNAxwpI9+yMcZCu8DrsohuZ4YkQgtLEbNKrtcfHyoREvur+muwcD0uvQ28J5zSkMu+3Eo1aFTOZPAjoqHxyBg==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11020077.outbound.protection.outlook.com [52.101.56.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 4912078006B;
	Tue,  1 Dec 2026 23:52:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jjnec8XI02DnHuLdU44fDr6gws/axvVq7//nENPTPqedxnkFre1UlgRoXCcWkwYE1tLC1RBGFK8NcazLedmB3thGukQnzn3QjtgBzfIgoxWsIJOq2drlwIft10G4p7uG7dSb+fpl5ZV56/3VocqSpD8gC+rCqlCtBcy+frtz0fLrQ2ffJgZZMwxBSLe1bRHU1Hy2PvxKrcX+Asu55Vjhs/H5z6XQyIUVTG5SELATkY6PZiybb1OciVtG3SDFr/xKb0BY+QodfKxOZv5AE5ir7nylM2RW3C6GFXjSyMAo8TC/94+0gguz7qtBW/DYtSqrpW0J7Nv6JOtEQkauuMvdkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D9DykCC7m20Kv/AanexjUB31D0Ng4VIaU5NUK/7hv6U=;
 b=Zd48r17mVUGM27gH0QTMnZZWVQD/WWgrXTmzX/lJjDTWV0Y6A8bjYUvR1tlIb/AJxzMPC6jSWivZO2SqGZT6WcTUU8aBDksbcs82ka3F3nbW/Fffy1mFiFQiIUs2V5DTeecpmR61yR4lsAG9Ot/gZgC0fwaDvZdgTw+Mwy8Svz9J7B/mxbB5QuL1XMaKcnqIejlmpKd4wE2GQFCWOd1px9yfvFoXwHnhBl2C5fq90pM6cWyJoX4Ohu1q+71+mzHxekAqmCUiGHGhGy2xwq9MO5RC4CmPynDCfBnnVUoJ2UBAk8Ah3PxRUMmah5FJhZ1uwqh0w+tUwSgPe7BXERjTCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D9DykCC7m20Kv/AanexjUB31D0Ng4VIaU5NUK/7hv6U=;
 b=jiYXTav/aFLhVM2aIFUKrZc65oe1l2PnY6VMjuB3iRBrC7dZHjfjYFnbOzhFgXit5Fju7IeMaRp+1E7P1Aih4yCcfQ5CTYVk/4Lbkcf3ORdDvxO4uQKeSHjc8nhiXfCf8/vY+mzpaKZDaa46vbdPDVA/4ASH+5VZs8Nu9HdSkD6t/r54LMJsgdw7SIrO2qyBRyRWNf2/00yGBw/Uyi9+r5OwzbfdW0uAvXGKiT0+Md1qA0Fv9Z7LRBLxF91SlhE/dkF2Jll4ecZWdpxYJ8cr+GrhBc2i8JL31Eku8lNpWbL/CVzzEw7VITrGxRUxwk0wCp0lE2x+xl7rk/JZR82B8w==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by SJ2PR20MB6330.namprd20.prod.outlook.com
 (2603:10b6:a03:502::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:51:54 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 23:51:54 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v16 13/13] dpll: sit9531x: model the inter-PLL
 sync line as a pair of pins
Thread-Topic: [PATCH net-next v16 13/13] dpll: sit9531x: model the inter-PLL
 sync line as a pair of pins
Thread-Index: AQHdeHltejn5SXtNw0OgFe5aWWGKarc3lGMAgBFYhwA=
Date: Tue, 1 Dec 2026 23:51:53 +0000
Message-ID: <20261201235150.96443-7-arouhi@sitime.com>
References: <20261119225752.41846-1-arouhi@sitime.com>
 <20261119225752.41846-14-arouhi@sitime.com>
 <sashiko-outbox-226329@kernel.org>
In-Reply-To: <sashiko-outbox-226329@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|SJ2PR20MB6330:EE_
x-ms-office365-filtering-correlation-id: 0b749788-5346-402c-71f5-08df500613c2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|38070700021|10067099003|56012099006|5023799004|261026121527099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|22082099003|18002099003|6133799003|4143699003|13003099007;
x-microsoft-antispam-message-info:
 PkJ5AzQYA/fyDYEdq6+NIccGVKxbJPjadq5OCG7+P/frY4zeBRsKvuVkn+xHaKkeu54PttIPKYnXFYbABKeUxLXMqHBpD/arNY7xsAXW8x3xyW+wyjNVF61hu6X6Yyoen+nxQObV3JS/D3ay1VyHNGaoJr9FqzVn7lhHxwwP3eFF8nJsEi6+DzAwIQyokF2u2fWYF5dKY6Q9f8bxkMf1giMDxyosBmJp2rBDZ30vmqVlrxalaH9cZiNbMkgXVtkYUjNCrQc4g8jeqXKKZg5zd5XN9+XP3yqqonw4+98H0OQ0ZzIXyXA7svOiqmrcKD/A5Ty9n83/8lswxW4YL35mGEBYifHIE/+t4J4JtL2sRYkQCM2UACaO1AWdv41rwLZowecNV4Y+BvxS3MNEIgqgQELP725HQqE/1EajjY+lgKvr6mawPs/JqFju2Oybgcc1plXPiT7t4iAveSfY24DPc4Q9Zd/M8Q4iJO4EzYE5TXJXfjtqGiLllww6dfbFNxr16QmMX1M/LhUrDMDlujfwaSSdzKEwfZX2NKbKSCznustZ+EV4n7UY41NDGLre4VqLfZo+Zt04W/SwGCyNFrge8nYsEMKliPHu8hzFKr7CRR/nofNZZTxZsW1pL24jp7KVyA8QY+n8aXeqBHJ0FWAFA6ndVp5itLjNtzDCV40UqfY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(5023799004)(261026121527099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(6133799003)(4143699003)(13003099007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?r26ggIwGVDZPGtOYvhjrmi+Mj7oAT54+qwEkdL8yTq4LR2s83k2uiEGLXm?=
 =?iso-8859-1?Q?vKgFvrfUjhec785EB8friHUUo+DyDCYxQBQ0wut4gwn51NcEmQDfWbQJ6Q?=
 =?iso-8859-1?Q?C58FXQ0zzw5I4Mfad3emUelqDk+08abAm+DpPiNSNlRpyRmhnXaclu6EJz?=
 =?iso-8859-1?Q?lFnneWcynnno7kwxc5ty/VzN/gHLbQ4pXigBa87ojG2hBwqNFW3jm5udlY?=
 =?iso-8859-1?Q?mcAOY4UARHpbMwWhoKmmGoKS7p6Chjf9dLRmUIGTtkOY3QuRr5eG4X/D45?=
 =?iso-8859-1?Q?YfoYCZ3vgQDawsAk+ENEM/C7D3qeHnB59WBrEziDdVKptA6K9HvaEL5UbT?=
 =?iso-8859-1?Q?ZtLFt5UseohEGjiSl17AfKkFW4+lQFrTejQfbiDz/T/tlxkJOuiORLsKW9?=
 =?iso-8859-1?Q?BQNMPhuGb08vHkpMgqGrlhNQQVZYIcYxQtqoagHqSf2Ih6T0PMU6lBvIHq?=
 =?iso-8859-1?Q?byDzwIceVvXrNkwXgrD+LY/Z00uFFus5QGR105wthsN9cyTxwbx77r2Zle?=
 =?iso-8859-1?Q?ymPJHSi2VpewCs0JTEZ+T9XFUAfgvzHcGbGDc3BFFsI/VN04a1SDDCndUj?=
 =?iso-8859-1?Q?2P1QBQRy0qq9cD+i0oOdzL+MRnp628TM+vzPLctFHC5K+V01wRO9RdBTY9?=
 =?iso-8859-1?Q?BkfYETyHPqNWUm7IcZgKX+W9f1pD/hJROtBeQLdYkr7kgRYvpFbNtIlS8E?=
 =?iso-8859-1?Q?fF4hAQ8xybcGh3J7UdFzFpKmK3KX85/QP1uP+EmeKjIi0F3B02+egklaQM?=
 =?iso-8859-1?Q?RF9yHtzALDRGpH8vGYy2QJu7xnFzXE7XChkQuZf1rdbEuCOi6JxtUUvlK0?=
 =?iso-8859-1?Q?PkadkJGdmWsNwvi+AayN7mgZtxto9wKUzB9T7kGowjtmVA3P4ELqEggrfc?=
 =?iso-8859-1?Q?mf/SP3jdipvdMZGXCwO8LTCh16q8G0H9MlUvo+VU2VY81+Yz5saj2cbC5I?=
 =?iso-8859-1?Q?/Cc4gpS2ab5LNMjLYRlI1zY+dbIwwfZqpTb26M4H4L0dgwMPSBGqA9Mtgp?=
 =?iso-8859-1?Q?O5rZAZqXKsq0tWvcvH6ZVzGOztlJIN8EwmWO02blBah3vwUric1Ep1ZyDs?=
 =?iso-8859-1?Q?qCIWC/SicN7nllH9NbDghXPOvmkhDyyHJalxKWYERvrrQmEa9umOPo37wr?=
 =?iso-8859-1?Q?KwbZx0DNp2GqssdryZE8YdX1ZHhyeL7x8dEMQPLmtoi9C/V3DPwpvywNcl?=
 =?iso-8859-1?Q?9m2hCa4rGmOYUoH/CXfvVPa1Vu8QcCtdZPvlNcbHQTD9IjpNXg87lR53im?=
 =?iso-8859-1?Q?qjXjHS9N4VcDjMz1OHjmCoUAlGLtNKXdRlrQOAvD4E+CCMymYLtKINxwJl?=
 =?iso-8859-1?Q?1JhmZ9CdwE8BI+Wdy4m0sAWGjBEmHFvjAYjXyUvKtQi5E+/D3AXtQaPdgE?=
 =?iso-8859-1?Q?RIbF4jGFSe11Cw/oxgFC5zradqxby3A9OWRl53RX+yQlhMkYG1ZPn2Tg4D?=
 =?iso-8859-1?Q?+AEqbuxiNRmQrNar5bQzColc0MHQZ+7KFzXNc7cIt08bLRtXCeOrLzovM4?=
 =?iso-8859-1?Q?IoWFrkWTsocIWW5tk68Z14cWDLbEuqSx5UE9Tyg7z7bDHrcF53Lw69KV+3?=
 =?iso-8859-1?Q?n83TjFY6ouQPnNdP4/IqdXajfkeoBjabzNrgUke1R6fqfI1G5/ZefTiX3C?=
 =?iso-8859-1?Q?mwbJA6/dXhozA26uHJ77iSyTMhpUBKor4BfYZQiodSdUp+R1rNaBS0YzNZ?=
 =?iso-8859-1?Q?vNz2CjJZVfW5f+jLLfvymuCRov/+IUW4r0UsHliPCpsUjPk9woH0puTT9G?=
 =?iso-8859-1?Q?wTjOg8EUpy7OYNS0Q6nkKucjWzhB/r4AHZCjycjSk6y85S?=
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
	OBEgIuhPn64zqVvh6er6sdbSAu4rcM/IV808u6RdyNGc6POMZqo8HJFAikyBsJ4c1XkwI5B6xCNycoACg3K2jp+BxDSprmYX6nmaXrMT3bmIo9qn1HDZugEf48LXM/b7npd8MqrTzyJ66FEs4gk9u88YllKr4nJzfRJkwr39BrU1stH2rcnt+4FwNzhbkcE+P7xCRIaaADoRdQLOPnuT8mX0UAw0XYhwg7AuoXeKXROd62mXo+/ZY3bVqJG7tre6YLTfqn531Bquad7gE332YwHGnZE6aD5WM5NGEzhmxxZvHuBXbd60Dqr0qSBT9sjAhukJKgcq6DmkX1+VQCrtew==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b749788-5346-402c-71f5-08df500613c2
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:51:54.0122
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zilVnPThEP3UhHIr4yQhQ5Xnheled52VG0BD+F++MOjBP+rIRpdvE/d9u6mwREoHq7eynoNRVs8SQuE2OoHPgw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR20MB6330
X-MDID: 1796169122-E601g2VycUHF
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1796169122;E601g2VycUHF;<arouhi@sitime.com>;8c54d860f1f8c5220b7e0e2570bb05cf
X-PPE-TRUSTED: V=1;DIR=OUT;

On Fri, 20 Nov 2026 22:58:34 +0000, sashiko-bot@kernel.org wrote:=0A=
=0A=
> > +		sitdev->intsync_partial =3D true;=0A=
> > +		sitdev->intsync_foreign =3D false;=0A=
> > +	}=0A=
> > +=0A=
> > +	return 0;=0A=
> > +}=0A=
>=0A=
> [Severity: Medium]=0A=
> As reported by Jakub Kicinski on v15 [1], does sit9531x_intsync_readback(=
)=0A=
> clobber the freshly scanned hardware profile on resume whenever=0A=
> sitdev->intsync_partial was set before suspend?=0A=
>=0A=
> sit9531x_resume() calls sit9531x_intsync_readback() without clearing=0A=
> sitdev->intsync_partial first.  If the reloaded hardware profile has no=
=0A=
> INTSYNC source, sit9531x_intsync_readback() restores the stale pre-suspen=
d=0A=
> partial record, blocking other PLLs from connecting INTSYNC (-EBUSY).  If=
=0A=
> the reloaded profile has the same PLL actively driving INTSYNC, it forces=
=0A=
> sitdev->intsync_partial back to true, causing sit9531x_intsync_owner() to=
=0A=
> return -1 and the source pin to report DPLL_PIN_STATE_DISCONNECTED.=0A=
>=0A=
> Also, if INTSYNC was driven before suspend with a destination PLL locked =
to=0A=
> it and the reloaded profile disables INTSYNC, sit9531x_resume() does not =
set=0A=
> chan->intsync_dropped, so sit9531x_intsync_driven() continues returning t=
rue=0A=
> from the pre-suspend sample until the periodic poll runs.=0A=
=0A=
The partial record is kept over resume as over any readback: it is the=0A=
only trace that the latched state may differ from what the page reads,=0A=
and a disconnect on that PLL's source pin clears it. No change there.=0A=
v17 resume reads each PLL's lock state again before the INTSYNC=0A=
readback, so a destination is not reported locked to the line from a=0A=
sample taken before suspend.=0A=
=0A=
> > +			rc =3D sit9531x_pll_small_update(sitdev, src_pll_idx);=0A=
> > +			if (rc && owner_kept)=0A=
> > +				*owner_kept =3D true;=0A=
> > +			goto relock;=0A=
> > +		}=0A=
> > +	}=0A=
>=0A=
> [Severity: Medium]=0A=
> If clearing SIT9531X_REG_INTSYNC_GLOBAL or latching=0A=
> SIT9531X_REG_GLOBAL_UPDATE fails when the EXT page already holds the disa=
ble=0A=
> pattern (off =3D=3D true, for example after an earlier partial disable or=
 failed=0A=
> enable rollback), does the "if (off)" branch overwrite rc with 0 when=0A=
> sit9531x_pll_small_update() succeeds?=0A=
>=0A=
> __sit9531x_intsync_disable() then returns 0 even though the global enable=
 bit=0A=
> was never cleared or latched.  In=0A=
> sit9531x_dpll_intsync_src_state_on_dpll_set(), rc =3D=3D 0 clears=0A=
> sitdev->intsync_partial before calling sit9531x_intsync_readback(); with =
the=0A=
> global enable bit still set and no EXT page holding the enable pattern,=
=0A=
> sit9531x_intsync_src_detect() sets sitdev->intsync_foreign =3D true and l=
ocks=0A=
> out all future INTSYNC connects.=0A=
=0A=
In v17 a failed clear of the global enable writes back the value read=0A=
and returns the error at once, before the off branch. After a failed=0A=
GLOBAL_UPDATE the global enable reads clear, so the readback finds no=0A=
enable set and does not mark the line foreign. The 0 is right. The EXT=0A=
page of the PLL on record holds the disable pattern only after an=0A=
earlier enable or disable failed part way, and both write that page only=0A=
after the global enable is cleared and latched. The line was therefore=0A=
not driven before this call, and the failed latch here does not change=0A=
that.=0A=
=0A=
> > +			sitdev->intsync_stale =3D true;=0A=
> > +		}=0A=
> > +	} else if (changed && detect_rc && sitdev->intsync_conflict) {=0A=
> > +		sitdev->intsync_stale =3D true;=0A=
> > +		sitdev->intsync_ntf_pending =3D true;=0A=
> > +	}=0A=
>=0A=
> [Severity: Medium]=0A=
> When sit9531x_intsync_enable() or sit9531x_intsync_disable() fails, can t=
his=0A=
> error recovery leave a false partial record wedged or falsely report an=
=0A=
> active source as disconnected?=0A=
>=0A=
> Because setting sitdev->intsync_stale =3D true is in an "else if (detect_=
rc)"=0A=
> branch, if sit9531x_intsync_enable() fails (even after a clean rollback) =
and=0A=
> sit9531x_intsync_src_detect() also hits a transient bus error (detect_rc =
!=3D=0A=
> 0), the first branch sets sitdev->intsync_src =3D sitdpll->id and=0A=
> sitdev->intsync_partial =3D true while leaving sitdev->intsync_stale fals=
e, so=0A=
> sit9531x_intsync_refresh() never re-reads the hardware.=0A=
>=0A=
> Conversely, on DPLL_PIN_STATE_DISCONNECTED, if the very first write to=0A=
> SIT9531X_REG_INTSYNC_GLOBAL in __sit9531x_intsync_disable() fails before =
any=0A=
> register is changed and unlocking the debug window in restore_global also=
=0A=
> fails, *owner_kept is set to true; even when sit9531x_intsync_readback()=
=0A=
> then succeeds and sees that the PLL is still a complete, active source,=
=0A=
> "if (owner_kept || ...)" forces sitdev->intsync_partial =3D true and emit=
s a=0A=
> notification reporting the source pin as disconnected while the PLL is st=
ill=0A=
> driving the line.=0A=
=0A=
The second case no longer happens: in v17 a failed first write of the=0A=
global enable returns before owner_kept can be set, so a disconnect that=0A=
changed nothing records no partial source. The first case is unchanged.=0A=
It takes a failed enable and a failed read of the pages, and the partial=0A=
record it leaves refuses connects on other PLLs until a disconnect on=0A=
this PLL's source pin clears it.=0A=
=0A=
> > +						  SIT9531X_INTSYNC_PIN_ID,=0A=
> > +						  state);=0A=
> > +	mutex_unlock(&sitdev->multiop_lock);=0A=
> > +=0A=
> > +	return 0;=0A=
> > +}=0A=
>=0A=
> [Severity: Medium]=0A=
> As reported by Jakub Kicinski on v15 [2], should=0A=
> sit9531x_dpll_intsync_dst_state_on_dpll_get() (and=0A=
> sit9531x_dpll_pin_snapshot()) force *state =3D DPLL_PIN_STATE_DISCONNECTE=
D=0A=
> when sitdev->intsync_src =3D=3D sitdpll->id?=0A=
>=0A=
> When sitdev->intsync_partial is true on a PLL whose priority table or man=
ual=0A=
> selection also lists INTSYNC, both the source pin and the destination pin=
 on=0A=
> that PLL report DPLL_PIN_STATE_DISCONNECTED.  Connecting the source pin o=
n=0A=
> that PLL then fails in sit9531x_dpll_intsync_src_state_on_dpll_set() via=
=0A=
> sit9531x_dpll_intsync_selected() with -EBUSY ("PLL selects INTSYNC as a=
=0A=
> reference; it cannot drive it"), while hiding that the destination pin is=
=0A=
> actually selectable (or connected in manual mode).=0A=
>=0A=
> [1] https://lore.kernel.org/r/20261117021827.2220456-1-kuba@kernel.org=0A=
> [2] https://lore.kernel.org/r/20261117021827.2220456-1-kuba@kernel.org=0A=
=0A=
No change. The v17 pin-state contract states the case: the destination=0A=
pin is DISCONNECTED on the PLL recorded as the source, whole or partial.=0A=
A disconnect on that PLL's source pin clears a partial record, and the=0A=
destination pin then reports its selection.=0A=
