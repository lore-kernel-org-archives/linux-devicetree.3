Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169123;
	b=p2B5c5u/xSKlijD0E0gXzNwOcLSPLJtMCtUZFsb/PSrMLSWRuIjsrST6T90XItx2Gd2W
	 XrLVZPzaXZGGGc+iBcDGrE44IiO/psmrFmsl7jH6RtGdfUH3gdVeviX7JO3QycaXr2n8j
	 PdFkltL4QziaGjBnDsA+3rrBLncEWCPRoEEQtwJBIjvEpLQ87vkjguEU4crtYuCI7Gz9s
	 LId8h5afL2WpWNapHG7dNdDuHuNzRpkrN/bE9TQbup1r8xTZfmsFLTh0TuSNRlk+MpPFc
	 zDMpAqS58odwJf4lMr+5WbisiSQ2zMlIGhZjKiWdDhnxE5B3CS7teWVjUAChcwCYFJg==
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
	bh=ZtOO+TmFwUxGqa5GCO/4pyf0V8LVks1KWZqp+ODrbes=;
	b=MW9lzAnNJCsaBtMZeS4WhW2TVYZhHDsEVGRFQazjoulur/HV1JzCG88C4LVELyI3r5rN
	 eDW46wwlJKyQCPw/Aasc5vEef3d+X85nMzQ8P5dQrVVjmDojw7lgsT2bFPNxhQKAvJtqi
	 Xvaw0hTqr45q8h7Iwax3DCDT6ly/3SYk49H54xPDufKkGMI0zxwBcEewqJP4zdAUvKNZT
	 LIhDBa3DKDr/c3zHy9J5wBt+QhjnBjOM5oUr3bGPCj5VFBgZp8ahoU1DhNMF2/GTN9mEP
	 fT6bjue9XiV88Ww0C0t9tbRgjkY7xiJuWw/rTcQJmKowczzVsDu16vTDO7+NTGSOlbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=iz161beG;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=lPgq+FaG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5EF606B482
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 23:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C5EF606B482
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=iz161beG;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=lPgq+FaG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=ZtOO+TmFwUxGqa5GCO/4pyf0V8LVks1KWZqp+ODrbes=;
 b=iz161beGonZWl1kftNWUVHGiZn2dM8plvBcE1WjTX6i1gxKNwisAGpAFSsw4Z1+RVvtM0MQbAcjNVUL34FgM/7E4fSk09nWAITa5l73oFivt/g54OgOcMzAO00TUi1RFlRvOeBvVRVTriG3OPfCqSuc6Aq8UOo2m9V4EHRUwG74+ND+r1/LpZv+K4L7eaYsHdo2wAsdBh6zHUdpVW527q9QmsoVyVBYTKOwdjd/jZxIZYNIPNxu29ZkswsZaORUiU5u0EoJLbgka6l/DKqLA81PYwh3bKd/h5qfOrDjeKQllAaU/4jaBA0LGQdicqJHEa7Yj6S86XvFwnhJc9JtNJw==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11020129.outbound.protection.outlook.com [52.101.201.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id DED60AC007E;
	Tue,  1 Dec 2026 23:51:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tIL7UOrJRihD0CGpC9HjnuuFaygUMTfoVPFqgvOpCQAqjiTFWzaUGrExO+7HGjy8LUqBDdG9aRjTaWcDPlI2u//kX+zPb7PuGm7o7x8UIBfbNGT0Kqfk5krI1uLDeaXGCGAUJKyRIwCqSDvImnGfvmWN9WUevr4zwadaGbC+GTrhMz4Sgj8E9dy4Y27CtzW98qt/63st/qE8JwNwokEZTMnN/RNisItK+MA/GUvn56RmUpDj/ddbbMpaKWXhmPNAObPevBjqotkL4YA0P4Wd37ncKFOMRzmwNAgScm/ebkss99sbYikCByfHzn3/WtPiw2KO8TUjnt4RGdhZacfShA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZtOO+TmFwUxGqa5GCO/4pyf0V8LVks1KWZqp+ODrbes=;
 b=Fqwy3pMB7A364mWR8wheEMz14dUkF2gy968js75/qet1hbQLFYt/DVoXGxC2fkZSybICvDlhy+IDGlCoCbmDp+zwgAfjNZEmQmOBqDONnJkZaLRascho4U3zztkat4yC9LJxXK7BSbAarj2d0QzP9HeWqMvTW9SvEmShQ67Pxe6bQMEIRRMj2I7InZeWSKjL6Q1zLggFRpXugEYQxQb0aXqsh6uM2RGfg0RJ6ipZ0BlHCwnRnx8Y6AXbyroVnkNNR089k31UKJuynuV9g9WTCYz14vqbTQ0vdxHgf60oNSkdzGuP3c7r3k/k9SGX3FO+MndAQSY5robAMoOxp6m1yw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZtOO+TmFwUxGqa5GCO/4pyf0V8LVks1KWZqp+ODrbes=;
 b=lPgq+FaGhElvFs5z5OiHRKt0WXHQOnNUleLYiSjEoO36con4MWgYcxzY41fhinJRKkRpl3p3581mKuIIpU8Uub8X40sO+9doK8kEbyLxB8r9h5fY7PvbT+G+ndNtIez8nB0Ud8FkRph2uQ1BfnUnL7CYatxWSgwPJQHqX4nUOPKcY+v0amHzuxFpJ1+xvEKryfssC/HW2J1UVveihISg0ZIL3gYcP2fnaNIdMmnMTftG1ubYixSyELnktr25Y99C4kMXmPjcYvParbIkZeZGIAFGQMgo+X3ELk5ubeTnOFsE9pgPtTvcyzmVZV0rIqNJyPfMc9mntYf2GVejb2asIw==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by SJ2PR20MB6330.namprd20.prod.outlook.com
 (2603:10b6:a03:502::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:51:53 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 23:51:53 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v16 11/13] dpll: sit9531x: add support to adjust
 output phase
Thread-Topic: [PATCH net-next v16 11/13] dpll: sit9531x: add support to adjust
 output phase
Thread-Index: AQHdeHltNDYF/lQ9BUayh2rDWAJ1sbc3lGKAgBFYh4A=
Date: Tue, 1 Dec 2026 23:51:53 +0000
Message-ID: <20261201235150.96443-6-arouhi@sitime.com>
References: <20261119225752.41846-1-arouhi@sitime.com>
 <20261119225752.41846-12-arouhi@sitime.com>
 <sashiko-outbox-226327@kernel.org>
In-Reply-To: <sashiko-outbox-226327@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|SJ2PR20MB6330:EE_
x-ms-office365-filtering-correlation-id: 9ed85420-562e-4148-1ed2-08df5006138d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|38070700021|10067099003|56012099006|261022075727099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|22082099003|18002099003|6133799003|4143699003|13003099007|3023799007;
x-microsoft-antispam-message-info:
 FZiWL0zDIru8nZVomG4cqlrEXVwKuekQ0SVEphCo+btR2FzwE728wsotQNdmhtsKjI/Pjetn/oYL6I8IUiKHPmWNwzA9yg9fEwYBvlypxizlN1OWe5EHHwaBjmZwu8TqEDOuoUUgXOIAXl/tE2FasWsOdchJRBq2tJPzUfslchOOI7YS3AWsMqcxR6pyIq1pm4A1BdTO/5RWr1iY41RQvCaB8mkE1b2uFt23mSuovHHa0RmOXulhGxgHCy3BmKoBuyFM0jdkORbKMWFg4+mFQ5GFrzzsHJR0SMJfO0EZ2dq8PSk21THGhpSMR8PH2WwcnrUUeX8j1Ms/iJ8kqH278+dqNJj1m/5ytCBbrK4h64/vgIu7DzGkKCVbMwtsX3Iu75yRUiXSgUCrsp9BWENIdFYceTyzjZ3WZQTuRdVWt/iFXt986HvmgDoGdzVcPio4meR695/KEQfqR+cpArXL+8aYlPJ0u5YOmol3MxuzcNGlhG10133DSRUcSAFhFmruaW1rIPOjjzZAOnZuvQIahZNpA1L/gP5Y8FS9RK8Ub2nJLwGhssgaVpO3+glLJPuURMMuWQnQ4TiPB1OYVEXG+C1DXzOWAP7CKmJ7fbQkR+BDBU6ZqOI/s+zR20tVe2unMsRvaxkdabodKct0++NCC7RknQ4Qygif1SpOsA8n5+8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(6133799003)(4143699003)(13003099007)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?BSUscSwX6fkJMuTXceHsFCDZlJj3gxV5Pc++UysYDIIlyIPEURlo2f9+Dn?=
 =?iso-8859-1?Q?NDt8Fw/37rA3qfh1O9oSO5BNFUsS4mg77ljsx42HcI0/uvrhZWpsZHojof?=
 =?iso-8859-1?Q?lKtePhEGp2uazp1/x8MAoNH1G6WNQGofTW34PsYQ6gEnDOEfe5/3dgnjwX?=
 =?iso-8859-1?Q?5xhQY3NSSyR3JCHm+p/b1ICPCzaZtd00hL9edeOnyLEc2JJAfSamSzsVlh?=
 =?iso-8859-1?Q?NhrMtwQorlOfF3tsWxWjZb1rr84iHXXHelz4xDNcJ/VhgemjWS7qPHUC33?=
 =?iso-8859-1?Q?CeC3ddx7ukix8bwpTs+hGc4f+dv7BqEDn/A91k8BJFgJpyrbiJDO9CGztU?=
 =?iso-8859-1?Q?no8O5is9Rv4oZqbGB93ZPzVAXm5P+AOZjiqrXOQhUjY6RPG7JP3IKdWVcn?=
 =?iso-8859-1?Q?JMFOVT+nY/Zmesa0VMiXcwnDwwVjQHor/hZA+LjRWGfufVvtbWq/mB7udY?=
 =?iso-8859-1?Q?sI3lkU0rLaCffLwMWEKqeLEuXBO0y8oN+VYS7JYWcWAsv9E9x87pMtiuCY?=
 =?iso-8859-1?Q?+KcIqyhBzlwXbpQkohUGVfyVbP4NapHZ+6Iv18kDwagU2BS4Is13PK7zCY?=
 =?iso-8859-1?Q?pmEXbxZJYx6rbxbIYd5Oo+VB6YqQO6p0fT9zldPToJyUk62ZVLj1SXCGbA?=
 =?iso-8859-1?Q?FWa+CznEzvNGE3jqhY5UDdHX6jXYxrLnyYzrvrn4Vj5lWAbNE3RgDl26jt?=
 =?iso-8859-1?Q?LLBlmCl4T6SupM6wkHtePMSb5XvdPZbNqTXbRmJAIOC3vw1PwQOwl5GBf/?=
 =?iso-8859-1?Q?YfrpH8FnnYchmVhapiKJFdN6X/5VTitdckjrOV84Z+yJjdkTk/8IcI8PJ+?=
 =?iso-8859-1?Q?fHUmfP7kuqTwCzasdYC/L7AbO+wSRr8xpWGEVS/TKfv5j5wmP6gx9F5udH?=
 =?iso-8859-1?Q?iFaad2SDmEnXSlfknaFM2zG6rgwefon5DP2HFhnuvY8GdrNA8iGYbi9Wq0?=
 =?iso-8859-1?Q?Lzit+q28h5Aap7SjWYt94y9ARhjYMs+1esRU+D88M2N++9zLHTi23wjMG/?=
 =?iso-8859-1?Q?6SujJcNQVuqXDcXEopDH77IyHb+MoK9TkEJTprnj7boIvffgAaAM9GoGn/?=
 =?iso-8859-1?Q?oBok3Bisx5tgixZo7+KMOY4VwLlPdhoNAPOlihqWu2dYu+3Hl++UaRqdMC?=
 =?iso-8859-1?Q?z6NQbTjDISrt1sd9cvBnWQXDXW32Cv3SUZnkHTZNmwq1C7FkHlKijDDN/c?=
 =?iso-8859-1?Q?aFieuqM0iN+3PJBCh8rXc8GFiBYBSev0e8qtz24eRRkyex2HmjQoBuc1Gb?=
 =?iso-8859-1?Q?VR/F21e/f1MCQjneQw+3FGVrr4k14BQwK1nLtBCganUwDmHNJJ8JdXzCM+?=
 =?iso-8859-1?Q?MmIEEuK42SoZm/LMLkxNBVpvPliFt2FWPsEXvnaA3U863abFxzhS2nzMbr?=
 =?iso-8859-1?Q?bPg1JYX35lM4Ne+xf1cKxHNZrquOE/XIPCY0ouHi9fCu+2X9F8e07OzPBD?=
 =?iso-8859-1?Q?ic0wgQHaLsFl1SZp94IPWBZ7o17n1T4cyu/0c5Nc3xRQ1RCk2qy3k6pvjq?=
 =?iso-8859-1?Q?ymmCRONH/Lcn7qywzeHB3ZytPJadb9G1UdRKisOGNdXKR40sAV3QH0zIoE?=
 =?iso-8859-1?Q?Yqcn0xwlXhoE286auqMBAp7A3T0AW3svQSIfNRcLuUS7KLZwohnMjqlr7g?=
 =?iso-8859-1?Q?CXmwOmPk2wc5dKrZkYVc/JxhkpHvkFQY15tDkYQ3m9WuiOg1mWU2BLiAan?=
 =?iso-8859-1?Q?s+P7VvxhLXn7AkjpqDjIU/e1WCOxvop9Ku/dLE79h+O68BT66J2PtncnNX?=
 =?iso-8859-1?Q?65ICE7/M6dEusY6NcY9JSUiiYVRAmRpJlvORJs3nd0PgGX?=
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
	Ry+cj1nC38c4VUcBcPIeyyAryKkWy77KYzOzhYlMIp0mmHoqWbF9SUqvn8rGR0AMa6h+KHiEm01GWqqgsr+DaxiKTimGuwUGFl2ROMzgIieGlH+MfEavodo6hgFvQj9MwgalKem60nqwK7KKQSJoq/wZ7Veg2nAoLLpit/z7wwJv2VFugrK5OSNvjx/wGGtw2LF2zyGYIbRZmboCjFBd5r6QplQVHVGhqpLJmpVXqupjok9a+DFinmyrehaQI/ue8uOiF9RBZh9WZyRz+8iGYKjEJ1MkJNQ1Llx6dErL/x5hQ2EunFufZ795aK5ThJXvARgmOK+4w0JFA5jbCw3HeQ==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ed85420-562e-4148-1ed2-08df5006138d
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:51:53.5550
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gikMIA6WZ4PtqI2D1p5IVFbz86mloUTyYOv/dtSL0EJTejHSux2SNnXrNUegdPvq5nw2JTIvij9FFw5Q0aaAeA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR20MB6330
X-MDID: 1796169116-fdlEY2LE4WLf
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1796169116;fdlEY2LE4WLf;<arouhi@sitime.com>;8c54d860f1f8c5220b7e0e2570bb05cf
X-PPE-TRUSTED: V=1;DIR=OUT;

On Fri, 20 Nov 2026 22:58:33 +0000, sashiko-bot@kernel.org wrote:=0A=
=0A=
> > +out:=0A=
> > +	sitdev->chan[pll_idx].flush_pending =3D !fired;=0A=
> >  =0A=
> >  	return rc;=0A=
> >  }=0A=
>=0A=
> [Severity: Medium]=0A=
> As reported by Jakub Kicinski on v15 [1], if the write in=0A=
> sit9531x_phase_flush_undo() to restore SIT9531X_REG_GPIO_FUNC_CTRL1 fails=
,=0A=
> does sit9531x_phase_flush_undo() disarm the target PLL and re-arm the=0A=
> parked sibling PLLs while SIT9531X_DIVO_PHASE_TRIG is still asserted high=
?=0A=
>=0A=
> Because fired is already true, sitdev->chan[pll_idx].flush_pending is als=
o=0A=
> cleared, so when sit9531x_phase_flush_undo_retry() later writes=0A=
> SIT9531X_REG_GPIO_FUNC_CTRL1 low, the pulse can complete with the sibling=
=0A=
> PLLs armed instead of the target PLL and the target PLL's flush is not=0A=
> retried.=0A=
=0A=
No. In v17 the flush is marked fired only after the falling edge is=0A=
written, and a failed restore of the trigger select returns before the=0A=
parked PLLs are armed again.=0A=
=0A=
> > +		if (ps > t_out_ps - ps &&=0A=
> > +		    t_out_ps - ps <=3D SIT9531X_OUT_PHASE_ADJ_MAX_PS) {=0A=
> > +			*phase_ps =3D -(s64)(t_out_ps - ps);=0A=
> > +			return 0;=0A=
> > +		}=0A=
> > +	}=0A=
>=0A=
> [Severity: Low]=0A=
> Can t_out_ps - ps underflow when sit9531x_get_fvco() returns an out-of-ba=
nd=0A=
> VCO frequency above SIT9531X_FVCO_HIGHBAND_MAX?=0A=
>=0A=
> sit9531x_get_fvco() only rejects fvco < SIT9531X_FVCO_LOWBAND_MIN and war=
ns=0A=
> without returning an error when fvco is above the PLL's VCO band.  If fvc=
o=0A=
> is high enough that t_out_ps is less than half of the 210 ps maximum fine=
=0A=
> delay (for example, divo =3D=3D 1 and fine =3D=3D 7 with fvco > 9.53 GHz)=
, a single=0A=
> ps -=3D t_out_ps leaves ps > t_out_ps, wrapping the unsigned subtraction=
=0A=
> t_out_ps - ps and returning an unfolded *phase_ps larger than the output=
=0A=
> period.=0A=
=0A=
No longer. In v17 sit9531x_get_fvco() returns -ENODATA for a VCO outside=0A=
its band, so the fold runs only with Fvco at most 7.8125 GHz. With DIVO=0A=
1 the coarse count folds to zero and 210 ps of fine steps is under two=0A=
128 ps periods; with DIVO 2 or more the period is at least 256 ps,=0A=
longer than the fine range. One subtraction leaves ps below the period.=0A=
=0A=
> > +				out->phase_stale =3D true;=0A=
> > +				chan->flush_pending =3D true;=0A=
> > +			}=0A=
> > +			return rc;=0A=
> > +		}=0A=
> > +	}=0A=
>=0A=
> [Severity: Medium]=0A=
> As reported by Jakub Kicinski on v15 [2], when arming out->retime_pending=
=0A=
> on error here (and in the `retime && landed` error branch of=0A=
> sit9531x_output_freq_set()), does leaving out->phase_adj at its previous=
=0A=
> value cause sit9531x_dpll_output_pin_phase_adjust_get() to report the old=
=0A=
> delay while a re-time to out->retime_ps is queued?=0A=
>=0A=
> Because sit9531x_dpll_output_pin_phase_adjust_get() skips=0A=
> sit9531x_output_phase_read() while out->retime_pending is set, userspace=
=0A=
> reads the old out->phase_adj; if userspace then requests that reported=0A=
> value before the next poll, dpll_pin_phase_adj_set() treats the request a=
s=0A=
> a no-op and sit9531x_retime_retry() overwrites the pin delay with=0A=
> out->retime_ps on the next poll tick.=0A=
=0A=
In v17 the getter leaves the attribute out while a delay waits for its=0A=
update, and patch 1 lets the core pass a request through when the=0A=
current value is absent, so a request for the old delay reaches the=0A=
driver and replaces the pending one.=0A=
=0A=
> > +	was =3D out->phase_adj;=0A=
> > +	if (!sit9531x_output_phase_adjust_set(sitdev, out_idx, out->retime_ps=
))=0A=
> > +		dev_info(sitdev->dev, "out%u: delay re-timed\n", out_idx);=0A=
> > +	if (out->phase_adj !=3D was || out->phase_stale)=0A=
> > +		out->ntf_pending =3D true;=0A=
> > +}=0A=
>=0A=
> [Severity: Medium]=0A=
> Does checking out->phase_stale without `!out->retime_pending` here (and i=
n=0A=
> sit9531x_dpll_output_pin_phase_adjust_set() and=0A=
> sit9531x_dpll_output_pin_frequency_set()) emit a pin change notification =
on=0A=
> every failed retry while a re-time is pending?=0A=
>=0A=
> Whenever out->retime_pending is set, out->phase_stale is also true.  If=
=0A=
> sit9531x_output_phase_adjust_set() fails during sit9531x_retime_retry(),=
=0A=
> out->phase_stale sets out->ntf_pending =3D true, and=0A=
> sit9531x_dpll_output_ntf_pending() skips hardware readback because=0A=
> out->retime_pending is true and returns true, sending a notification with=
=0A=
> unchanged attributes on every failed poll tick.=0A=
>=0A=
> [1] https://lore.kernel.org/r/20261117021822.2220376-1-kuba@kernel.org=0A=
> [2] https://lore.kernel.org/r/20261117021822.2220376-1-kuba@kernel.org=0A=
=0A=
Yes. In v17 the retry asks for a notification only when retime_pending=0A=
clears and the getter has a value again. The two setters send one=0A=
notification for each failed request.=0A=
