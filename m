Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169121;
	b=0FdYzeXNpWu2s6pmwQcoGH2XOMyxvo7rBN2mTSnWCrXubny4DIQFU/Z0t0eSHJ4n7KSV
	 oVjFBNyW6Z01pcrZMwx4pkes8vQPRQF1RwoF8EspuhYBBL0a1OFhFKtVgYOANAT4H02Je
	 1cI5Ot24XKTpIZXes5mojJ5J+gnFG0MY6of6cSLoxysrzHTXVKLuhum51fHqHgFyo4OHc
	 9h9CcFMjt/6klFUAmc7eZzOJAGyhKrr++Da38ZFQpynqWcdOqJxwo9at2tkljxhTBaSSU
	 xibAnhJN4W1SwEKCW2qPc0GqkO4G33asMDriIgrI+TLm29eEl+PqSfjdIk704OU7yug==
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
	bh=r2VCb32+nwC+POXmbBDD+xyt4tIkXEyIJw9EDZNJyF4=;
	b=di30ORqBBxmGEuNjh0Q4xSE8b6ksYS4mjq+31z3QWdYzFDj9OPVquynmSNqGWpzYnnON
	 W4xiuSU5+K0jhJ0dUzkmzx1Yt0dPFYcZyiWbOmmEcm19uzjbpp2zaULYyXbrYLqEl3gMs
	 RbkHXQ4vO4Zxyp6/61XHuTgWnaikMfIUgisTJyzdM/T2GEb4ftLPLR0AKNrgjayA6X1VK
	 KeUbtLDxmOLdR3jWayRAtMnxPWggfQL2ipes5pHqETq9v0zwrzYuwnlVBiXQsCQM5U5+4
	 SAUGK4zkAVe8vtkws5ixYWEsdJTbKB62AJB4eo8Cn6cdiOYDOVZQHAr71RZ8lFBUfEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=gbfMiK5q;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=zR7DGRuw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6779D606A32D
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 23:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6779D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=gbfMiK5q;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=zR7DGRuw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=r2VCb32+nwC+POXmbBDD+xyt4tIkXEyIJw9EDZNJyF4=;
 b=gbfMiK5qIqI67HYE6cnp9lPKQvrnuobjJzgFInxLRmNvOeHlgeUoCHD5n7rUXDXv3cPAio3feZcRmISVzCPuUjtNjJmRC6fx6Y11PhOVu0GSelveBytK//tMusfEI16MDvBWbYwdCmgG7CqoSOu91l+34UH0RobHy9d4JDk3vjbeEcNRrCriRlzWlnEaJEfXSmu0WoMIgQbN9JkEIIVT/Sf8Uw0hDL1gIOWO/nxTXGJuIBKpFPpmXHmVGESe1BcGUOLR5hc7S1ESblMa38+axYigMnz4e8uxLy7X2aK5RgiL72cxDNcQpCU0wIeasDZG7zMgc6taAZg9NELRa7hsDQ==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11020128.outbound.protection.outlook.com [52.101.201.128])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 5E6651C0080;
	Tue,  1 Dec 2026 23:51:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xotGWR+pblmd6X28U5uiFD7Y5f4vTrcc6WYeXgVKAXvPhR4QT00MFDVo7cY9TxrZgcvrQk+JizlUyIvZc2GbNe8jLXWbpKxivSQzykWdzHnmxBcjNqhi1aJnLNaK7fcZoyJyDq7/cQBEDgU8vRiCdOow6fPshjGOh3Jk4UIY37UKd410r3mmwnZQ7UdISAiVJQNkChOo1mvOZANSHpsRI7zVdAJP0qIlp0xVJXvgW2ZBN0t2B/Eh9FVVov33lcEDXnACRdyGtVRlFDmN0mrRZFal8kPsLgu5tOHu1c1OL2WIxum7mjazXX9u+5AZICYsK1z5/T7t0+x66Ioqm6SU0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r2VCb32+nwC+POXmbBDD+xyt4tIkXEyIJw9EDZNJyF4=;
 b=IjBxaK5NEXFQZ+SWajqS78BZ0Oc+FeR3erDOFsF2WiMAtjA/r5LwhUnk3Czbct2nvrboKejd3D5uCyyeQ3JyiLR+6h77yEocdZRE4q2M5Ox3hgFa7N9YATmG61SfAgOkRxcmzw80V26LtwJHKRLtGyqCfhBU6/M0KunCGfo85uxjqRa0+a0jgOPYl6SG4usID3X7RVMZ4272OQ9oihjFjwe/j14WgYfnEJNtTyBN35EgA3Ec29Lb3yF0Zp2viRcSy6BYtpuOw/veweaD28K/FimNi3LL2WXODRBDuAeFcJ8WVqeABGzMn22cCZaWTK+caVsKuMdjsdTMaUPJMfDIyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r2VCb32+nwC+POXmbBDD+xyt4tIkXEyIJw9EDZNJyF4=;
 b=zR7DGRuw/9gZZPV51odsbUO55fxooV5GoOiP6g2uqDOydiRnxHpXjkiLX2iqklx3hnP7kZGg08sssNJIogHXa2xN6sT6Fx172O3BegEGAnb4BnFnAtd3YCdG9OqT/3vIQnVTgZ92NbeY+fMjGBW+06kDwOcCTSN1it5LKmjSAhrIYdtIDCOWMIyV/HdeEAohK8O7YJFVOdDG68cfWuP/Xb7kwdDzY8X0vWjUJK9S63r64jxt8dCs+y0FIKEOvYimze5arJJqjs91UBpleCW5v/2KMt6AkIiIl25fnASeYRz8dmfzUVKUedd+L2B9DY4hf48l6SySSod00cgsSL0myA==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by SJ2PR20MB6330.namprd20.prod.outlook.com
 (2603:10b6:a03:502::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:51:52 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 23:51:52 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v16 09/13] dpll: sit9531x: add support to get and
 set frequency on pins
Thread-Topic: [PATCH net-next v16 09/13] dpll: sit9531x: add support to get
 and set frequency on pins
Thread-Index: AQHdeHlsoPKLgadWMEGDWDhGB4q5Wbc3lGCAgBFYh4A=
Date: Tue, 1 Dec 2026 23:51:52 +0000
Message-ID: <20261201235150.96443-4-arouhi@sitime.com>
References: <20261119225752.41846-1-arouhi@sitime.com>
 <20261119225752.41846-10-arouhi@sitime.com>
 <sashiko-outbox-226325@kernel.org>
In-Reply-To: <sashiko-outbox-226325@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|SJ2PR20MB6330:EE_
x-ms-office365-filtering-correlation-id: b653488d-94c0-4bc3-f201-08df500612d0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|38070700021|10067099003|56012099006|261026121527099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|3023799007;
x-microsoft-antispam-message-info:
 0n2QWPyvmidr9pYTsl8OWf3t92BD3E0fMKhL2GKnF+s1CD1cQayyvhThLcZId3emHkjC6awnkOCFDo2s2GGxQLVhQF3q4LawJ8Te37R4Q1UaYYe9izf0KQz2HCiW7prUuXu8DHS4qRzHDi828ZrkZuXcQBBo/QgBSUHJI27pGY2jWNuSXpbnxIy6aNAZFq7eeABRLMxKIrPgNF6+dTwMEwukPqJfdpoTDr2BQFcPqAbXQ+oDUDCXbGKIC7Bq6J1cdSVfE95HjRJ1Cffk3qpVJZNL7lkLLow/ub5rVGdk0G+29tjaMS3ga+Tm/Y+jzxYh6THXb9G19KMt6GPLZ2hQ7Ng+dLl2gyLb78mXP/ATAFJ1ikUeiKt3aRAGx9CE8IPYVsnviEORvGYB2v76VaHhuaS/3kYDMAwsvjAID2LbP/2sUae67nU7WYfX/pxZbOI6HqEUTugE3Ei0xTEznwifCXeaJ2NCAzOdoSEHzZZN8afTCwEBouhAu3C0d/98CiVFudSoz9BLjYfzPKxrA8b7q4Yzwzf1jQceZFNAyRO/5WbHoaHSNWbiJh23fyDRJ6JtuHurvsE5wx+PEKNDxgCM7RvUVNb/ZNRR7tx1WmEXVmXeR/nA30d9dsn/QyhGf0UXN2r3lNR8nWZInPuSHFXKQRMS8h1ZqaTrjsLdbF0HJV0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?DZutYYHMrUNAoxRVEn6GXionfHFpLEl/hNVADDKSY3xD1N7NiJ4WrwSHUc?=
 =?iso-8859-1?Q?RJl9iB9E09tzT35n+eKIUHZk+qQxTq9Z5sF0hl+ZSD4tyH69NOVS75QZhO?=
 =?iso-8859-1?Q?mpOc92eYIWqUYIo2V6ZdAOiOIoLlS2bLw45bBgDPO7i6Fly937DPuGV8eU?=
 =?iso-8859-1?Q?JhhQfCMb4i8AE0Rem84wHOqw/ATZ9FJMY38oMjL7VLKU0siQL4CqDLGun1?=
 =?iso-8859-1?Q?Wm70V5mkdHgbjrQucdQPK0dxz0RJLBePZPIOBKh+EvvTkAxbHMgBk9Oqb3?=
 =?iso-8859-1?Q?QYaW9JxxinnEVzATSRM2NiHGzJmNiwPzPZOddM5RLCp5GBfZpKyzqDtxjB?=
 =?iso-8859-1?Q?zcDQPgJpJsSlrdChlsk78CsVTmfGFvfif0YJp2ZsqgSvHVxhdbOfc5bXxS?=
 =?iso-8859-1?Q?011WEHOGW60WBehKWcp8rzSYQ1jq7h6ir+IZYnRuhYtD0KnjVrwEJvmBla?=
 =?iso-8859-1?Q?ykQKkcWOQ3f71yzeVgdC+lAZ7sDaFWas9o2GijXJINWWZBT75qN5j1tfJU?=
 =?iso-8859-1?Q?7vQrbDvEC9adf3aisu6JUjWZ8w5TVg3NdGtc3pPt0OwhzbXa84dXUskuys?=
 =?iso-8859-1?Q?J5kUXtJs9Bop9b4WiiCeaKpejoKGoR1X46fH5flf9nT5ipbMDgLTTcgEgk?=
 =?iso-8859-1?Q?AwncCuqxXsKXJ9++rNpvF/FD5B5K1IfeXQb8MJsGQPWYka61EbUfRVGfSk?=
 =?iso-8859-1?Q?BIKJE/7gAVzu4dDr8qiW6TZKnFaNw6S/4gnPcYDYphE+NcbipBuRWYWmdE?=
 =?iso-8859-1?Q?n1s1BmxP/BzhScO50yJktykOVfIarWp8kyd0Y5Mxh3mCd5GZ4r0Xlr6m7n?=
 =?iso-8859-1?Q?A2+1iBZcTD7Tq2a/pFzPdevpRE6baZ76cxrS6VFkkGunY1DHYkleEpHWfO?=
 =?iso-8859-1?Q?Rm5lVo5uNyPHWWZNcmjy6Qr+VUv3ZhQV4C5BoFLMr2WjB4lc12fSitbRQf?=
 =?iso-8859-1?Q?4M7JYtU9wJQWS+TBIqCeHCPQyqdCBjy2IQ6gk9h+gSNSVJ0K9OhtGLxbaH?=
 =?iso-8859-1?Q?3Ia8g09amA7uoZMYETHbuHJvaEyyrNQXzthDSlZWZaDjtAy4qmf4v93866?=
 =?iso-8859-1?Q?YTFVwgRiRgIb6tVCIAwvTUuwgONnRk/0oRf/1UeLMaNW5ZN9zKdkY35Yeh?=
 =?iso-8859-1?Q?e8f349VqKw4i73x8vgnYYUN2rW3UOGP7GkNp4JWnHSoPi181e+z+J4T7yL?=
 =?iso-8859-1?Q?N4FSrdgJ+eQ0s+Rdbex7u1MpZxh/KN9izeAxG2q2iGrEcMQUeKQuHEiB7V?=
 =?iso-8859-1?Q?6zzQkHunnDapnj+TmBet315L7geLlabISxclwrYBrgK64qZnS1WJBuK1eB?=
 =?iso-8859-1?Q?FVx3e5sNGI/Tr0eVSLiWX7R2zBBaa9Q6TFSzEmg+hNJ7NIEfMywd3EhrC4?=
 =?iso-8859-1?Q?b2gL1m5rqROWk81cxBbDIXb40vyKNrJIEAT5NkyJheOD/LQrSvnjDR4tKW?=
 =?iso-8859-1?Q?yvyM9ntRf4vdObkgvONhazyG59bkZ/7sUOgfCWHlWL1hwuYyGL7gUr+p5+?=
 =?iso-8859-1?Q?7qdldci0J1DhECubj9IWsZTVRy35AEvYfx7ok6hGdXbbxlnZPlEgS0hFwG?=
 =?iso-8859-1?Q?iFZeVj4dKei16rR7ORozzLSjnZhw70JsUx9j1mYqitW2do6i8Xy5HuZdJu?=
 =?iso-8859-1?Q?otA5Ge+gDvAt4H+nNr97IctpzV/zmCx7AnHZtNYglq6ySpGVHwn4bILM1L?=
 =?iso-8859-1?Q?RZc/IB2RlUGV49Eqq6K2dVbWYRNY7kh+4zeabY5NFn15kR7ql2bfeGEcyI?=
 =?iso-8859-1?Q?fuseNL0WO7kocnrK/AI2W8c2gQkuLSM9IYqG/sykxWK796?=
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
	H7FiLyrqmbibjxegNb6gtBuhUswjCxu5g7HobMZAB08naEjj9x4z/y+ixAF1yiqOnOhHXV+qV3EFHWuXNjhtFESzCMdBhfuq24cw9ExRHhInQ/I+TOiktLE16A7gVFKet/dVD6YT++Bb5NUhm13WXyEY9TLxSiA5owFXpTcvyWULG28EFuTVw6CGtW/Sf7C7tfW1io/As/psTqXVBi3CHD928H2ZyhnOXsGknGSq5xaR0z3pSXdmGnRyAq70rYEKjp26ONnC4f3PqGZ2zzt/MblqSk+vfuvPsjySOMrObUZ3BBqzafxBA288E1OeVlaottiXesYaDIgLd4gWtK2Npg==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b653488d-94c0-4bc3-f201-08df500612d0
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:51:52.5358
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FObk6PKPeVXMgb25KIEougYYc41+LNIenRyW8aqHebEkNiMxePWwjs2i0HCYDjbsLoHTcbFZvNiBu7csIe0WoA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR20MB6330
X-MDID: 1796169115-yHNcoM1XoxTX
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1796169115;yHNcoM1XoxTX;<arouhi@sitime.com>;8c54d860f1f8c5220b7e0e2570bb05cf
X-PPE-TRUSTED: V=1;DIR=OUT;

On Fri, 20 Nov 2026 22:58:31 +0000, sashiko-bot@kernel.org wrote:=0A=
=0A=
> > +	if (rc2)=0A=
> > +		dev_err(sitdev->dev,=0A=
> > +			"output loops left unlocked after programming: %d\n",=0A=
> > +			rc2);=0A=
> > +=0A=
> > +	sitdev->loops_open =3D !!rc2;=0A=
>=0A=
> [Severity: Medium]=0A=
> As reported by Jakub Kicinski on v15 [1], what happens when=0A=
> sit9531x_output_divo_write() writes the new divider bytes, but the=0A=
> SIT9531X_UPDATE_NVM write in sit9531x_prg_commit() fails while=0A=
> SIT9531X_LOOP_LOCK succeeds?=0A=
>=0A=
> In that case sitdev->loops_open is set to false, so the background poll=
=0A=
> never retries sit9531x_prg_commit(), and the new DIVO register values are=
=0A=
> neither rolled back nor committed to the NVM shadow.  On the error path i=
n=0A=
> sit9531x_dpll_output_pin_frequency_set(), sit9531x_output_freq_get() then=
=0A=
> reads back those uncommitted DIVO register bytes, updates=0A=
> sitdev->out[out_idx].freq, and sends a pin change notification for a=0A=
> frequency that was never committed in hardware.=0A=
>=0A=
> [1] https://lore.kernel.org/r/20261117021818.2220307-1-kuba@kernel.org=0A=
=0A=
v17 records a failed bank update and issues it again from the poll and=0A=
at removal, inside the programming sequence, so the divider the error=0A=
path reads back is the one the retry commits.=0A=
