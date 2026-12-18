Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634591;
	b=eS6EpZzmC0TGTJleHpVvoDUu52P/wrfcWj5jPSgFsOxay9RvfNouHYW4VK10U7ZXqUTk
	 GGsVfMVnJ4txo7KYhOzodVPRXRAzXm9wFXJ0yknuZkNCQOyrgSmU57ajQItqlbp113V2A
	 512IxkI0VG/uaoeIt6Tfa6kmPmwi+FfqW6G06zfukEvKmHuXqa3CxQzDn29890EINEmrP
	 +rXeu3jKHnT9BX1Gy0unjRHGvNta4vNkKI1QJpzubz0kPjUh0DmJZC09sywUUGltCg3DG
	 SNLyRdZDJNalWtsm0DcOjrpz5qOHgHDd3l2d+7VdBtRzWBOBFiKbbtZDVKy84rhonqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634591;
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
	bh=QePbX1bEsF/9e5/omlSOCASoCTfBWSy6joZ2uRIuQ8M=;
	b=kGjkRyeMcZufySmcisGdGcdgSIzcPPt0lt3dtq2l3ZpJB6aQMuB3KSUaEpGesrBJO1b1
	 BsKgKeU7hxpjfIHrFhRTycwDFh3NljN9McZ5lJPq7cta9atVWgxT8lLPkdZxBlKe7PBQ8
	 OQ6yuY+/Lztonyx8/7/yQa39T3+EuyX0STFroDp2V5kr8rGqR2dGgLgwZwFAikbFq7AHM
	 ZANd7dW5ov8kc0RSHr8/qLAfowMUojXBoyFaDJsg5ft5oRo+nxHvtWAkRg3xFNUOwmFxY
	 NaaNjLr6ah9ahVvP8bSeVZTdrd3OAFpQ9FyeFuIoErutYStHcyiRd7dYS6VsqC3qZVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=d48zRhi1;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=1JNNTqAk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85DA606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 22:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E85DA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=d48zRhi1;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=1JNNTqAk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=QePbX1bEsF/9e5/omlSOCASoCTfBWSy6joZ2uRIuQ8M=;
 b=d48zRhi1qR7UCzzkK1sLq3yg/j1Gf1ptNV4p6R5AE/38+O1Sq0ejYyXyy3xZqHNC1ImMtuwxlqQbwh9JGwmiTqD8Rz7psIcps3l//IvuZjsmt71HBUDV9cKABdjXTsKggSJLF3wY2FwpKq9gdsT2EknSiigBm3oADi3Gshhxf587jshU5fuVMXOmSQmTnql9mLEeKIwtMtKfxkmxXiHmvJSUJM/hFXb5qk9ziZDRkZ9Ml6AH3Auju5foyZsOd+I8U4Phpad8HYyOFD2LDyNVydis21JNkQZyDukv2vsjanr55xQ1xvEnA2gRYDdOm7m3gTVxLpD3jMQacCagptazAw==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11022126.outbound.protection.outlook.com [52.101.43.126])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id C73A2C0061;
	Fri, 18 Dec 2026 22:56:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hnhUDaGnfCrkB0CdHXNb9H06dsPa8FRG+XxA9EPZISDUboKZM9Wjm1yDHYtll0xRg/PEslQU2oNEH54u4i8clIMftT0DH3lHvTXDNM+bvr7S+DGF55ZaD6rIBsg5ji2ooFpvEUcdHvNeUMrH2VYw+1klZozbNUAtAmO5xUM+ycqXl1s5K0wYh9OgqHgARvofq79S6iRz0i/OhKXyT+tmKQ1SOqAZLO+J+skw+IUOwifuAhJ9CosOFn/Z6Ac1/U4SUYAAE53S85o2RUFoZQPfqA6ElHOY37mo9FwSHaxUc9Z5P2IKwXBZTR/LbvkmhYp2SkQtjIHLjM89aThcc58GtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QePbX1bEsF/9e5/omlSOCASoCTfBWSy6joZ2uRIuQ8M=;
 b=Pmf4IrKa/RJRZxki7MFx/FIP0NdMF/eoIphBweUJRR9Gz8ODdKbWLdDyRzuFRJgL4Euo0rJUkn8QSr6pyXsFSHnIZII76giDmhS9EjbNFsciQXKCLMtujsCmPol2pINLBBzMC7OMwTsGTn62UkMEb6ml6U/Sx4DyMF8HzNKERpWkcxuFgjEV3mrk7W39oCU7JQUQPhrtzVpm221I6uu1ZLEhYHYHmcd61E5c6kitsIONaO++fu5F4O+JEHs8ybEJvpncOR+Pmg3VPPUburE502wf8W/607jDT1A3JcgOqy8AVylPu+vdVHxjV295ckp/IDT/dsLnwDC4LTtR/L+Lzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QePbX1bEsF/9e5/omlSOCASoCTfBWSy6joZ2uRIuQ8M=;
 b=1JNNTqAkZCE4M5t1OVQCkvtRcNnfUuULLnYHnnFpWci6aqGxgfPlig0+uNAXc6cA4yc2Qqh22IsTtO1keW4Atkt/yOub0loqsH89Y3Bw7YwqoLCPPVw67/DFVjgPN+GMeu5O4ST7LzAcTX9gliui1tiYJuyLHicHm7VTT4A86EPULajqjo/CdVvzxST2SD4l8wBeP8jeRNrIb8z0m9SXkgGr9qyDn+RgySprS9qIZ9eBjyt55OvX7TiiYsGDr2Qv2AwIIbF/9GPa0x9GNKM9FQvSJ/9IrmFmxMqxp/Rw0IdCe4MPNsUKrB/Nj1uUL7zGt/Qf/K9JaQgRxtZD5LRSSQ==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by LV3PR20MB6848.namprd20.prod.outlook.com
 (2603:10b6:408:20d::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:56:27 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:56:27 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v18 13/13] dpll: sit9531x: model the inter-PLL
 sync line as a pair of pins
Thread-Topic: [PATCH net-next v18 13/13] dpll: sit9531x: model the inter-PLL
 sync line as a pair of pins
Thread-Index: AQHdicHKptRocA8NaEGfYDIXyMwua7daAoYAgAlv+IA=
Date: Fri, 18 Dec 2026 22:56:26 +0000
Message-ID: <20261218225623.61752-6-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-14-arouhi@sitime.com> <sashiko-outbox-266106@kernel.org>
In-Reply-To: <sashiko-outbox-266106@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|LV3PR20MB6848:EE_
x-ms-office365-filtering-correlation-id: 5099f44b-e7a5-4d1d-180d-08df5d5a25b2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|10070799003|376014|18002099003|22082099003|38070700021|10067099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|261102123227099003|261009223027099003|6133799003|56012099006|4143699003|5023799004|3023799007;
x-microsoft-antispam-message-info:
 ig9ONoGE45nYEy5csgSQEvDIfY0tK5huWVurLdgfuluzN0qhZMOlnCgJ4Ylpqj/jjkEx8c0ijtMBrVg2Q68ZYI44NHV785w5OspDL1k7Lf1daS5kbPHIQbi2PPnD9aboYF9w1Hp0RbAaqazfS9jygp4sD84lJBP+Wpzg3uuJTUDi7nNkzqfnKiEuowQI8qpqrS9U4yjSWcGZPrwbuc3Yq1KvL5fAUXYQ1Vma1u1mJYbSOjdvQ+uoIdC661RroL83DtfkRX+EjM5VpiFytj0qqg1FhxKMCg7ezS5W5Wl9jmhcdRLfngJxpiqW8qw55esNpwxsJu2pQwDajavdr1hs3AuCUU3BUyhWjIkvqZjJH3GAdl/o0YwMsTzrsl0gucx8wI3RnR3ZNd1vKujGurgWrdUD51ZlWJGX2g7iKSHO8ebkFugu1q+lPqS50CrCdUVcmFonSgEsO05FwbGkSNvbR3yzSXtDc1NTzVklXV5dofWM1ax4356QewqGI95ipCkiBYsAGrp/Oa1h+ON7kQfiAbgo5e3rJvanKkEQg73fWW17EnW6OMDi96XJSRV897wxo/rgY4aa11nSoi20d+bU/jF49fI+loAyrC/rdAH5PeYZYCRfidEMf4xfMjCQwlKy/N9wNlffZqicW33D8evUdxMzq6r6EQ5TYljZj44vV7rqKYS0koQ1hU3PudMzZ9+MvlhazjGtQ4BWl5I40XD6QM5Nr4pWeLYZCGQYiyvaBH8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(4143699003)(5023799004)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?8pyiBNHjMPDJkZ9A4RynIO937LSLIA6byn621bKg438pyKeZWqdcGcH1Fd?=
 =?iso-8859-1?Q?9SG9HWveKuDFne4AIJFC24XGkHPzpkT0Gsd+R6aS7/ZfmLsxba5jQmooKp?=
 =?iso-8859-1?Q?iWKZ4xtMSJ8LyBCkmeDIo/LlXXeCUAOG9MKZxC5UU0i9EiQmq+MaiywrWf?=
 =?iso-8859-1?Q?cw1ZFiKKs4fMuZkAVebOX6Hkme9mwyNa+d8V7ZwcV0Jh2wSt0FDDXOR0c4?=
 =?iso-8859-1?Q?kkEUQIAOQpqtW5C56w4JPlCH27rIimKenBAnpXO08czmaHDrCLOT914P0W?=
 =?iso-8859-1?Q?+31qg4ObqwWg7HlM9mOjlP5Oq0v8t+6EVBqxH6qZqIvUVXX28OIMCIc/An?=
 =?iso-8859-1?Q?hPgODIcrEiAKxyHHqW//HAlNBu3ZEFOgoQgkVhrnhYuzQzn0ZBGu/3VELF?=
 =?iso-8859-1?Q?2y7gkrmPcUorlH1p7rF9he9L4EoPG6xfcFCsF87aaaJkHS4eTdAlGD0q80?=
 =?iso-8859-1?Q?MAPitAjHcTCRPra37Ezx6Xc1qYbYZRwPz5RA49xyd5LNMmSmSc65etSxqG?=
 =?iso-8859-1?Q?TMBuNK5pnZ7AhoSWHElPB9kFVTA3epFKeG2+kpgcZL2fHkB8MZiMubgB/C?=
 =?iso-8859-1?Q?iz8Gnqe2SirNzY61Gd1yrQlYqYveP5VNruH6PBjdGaoVPXuKqDzwZ6cYQS?=
 =?iso-8859-1?Q?pP9Ch1KAycNqOlPez78GuRruyH5ibAP+ig3xvCmFo8BSX/99ajf5e+yJg4?=
 =?iso-8859-1?Q?rC59oP8Mj06vbEHTR8mScEpFzGJ9fNpjeEC6Xx4GKKPma99PMdsd3qi6ZN?=
 =?iso-8859-1?Q?D5RVa6jqQynoNApFAhg9J1nEk0zKYgn++ShDNMEfEwSthbsAX5zrXbkGza?=
 =?iso-8859-1?Q?++yMvt+SGGKlxJDCLiLH8mt/xup/kkHZEat2zOiSveaCFtkstIIWeQNfH9?=
 =?iso-8859-1?Q?2IIQsBEKD5fxe2nLbpBZ3m0FR0WbzF2xuuZjRjRFnNSWTUsS66/eRQyIE0?=
 =?iso-8859-1?Q?/R0mZwroj0NUpHQNPTdvEWZvS2g0YrPPWirgZPPHtGlTFWkFy9aUiPAnZq?=
 =?iso-8859-1?Q?ClQ1VMquwZSQ2bRF+t4T9hvlOWXp/AqnLs4GIHHrst8rYIxgdGJPr7S/Lt?=
 =?iso-8859-1?Q?iqtv/oiCYEGNgzPVVqnlSP2UqRfMSgqADkNiDLcp2/mY/yE7snTaD0XCIq?=
 =?iso-8859-1?Q?e8uURVoRjaQGx7fA96GeIg+4uL8BhHuSb/B9vBla1fT6JAaBQH+IP7jGxK?=
 =?iso-8859-1?Q?AQv/TaXZQZZ/RGUKEluf4z3SbWFKZnLUbycm7XswL0BSrJHdspZTFK4hEC?=
 =?iso-8859-1?Q?uXpmSf/o2gHa21wN8wJ3dqinH228qxruLWyoC1OYGGmQSt+Gjt1QuKT/DW?=
 =?iso-8859-1?Q?xt2dWFicT9cAw34ziqW60DkAspmvimnsvyrMtq8UwcUF2ONSAUE4wnDDa1?=
 =?iso-8859-1?Q?xRLSSYLzRgaxFDU8RFStJMsUcCGMkvAYRDlEpEBKqOnZFDqvLnlTbP7wml?=
 =?iso-8859-1?Q?1tqcDMci31kMI9LwAmYYNhIqpyFlVy3kSlyCMydtsk6NhX1CESTiLykTez?=
 =?iso-8859-1?Q?LIJNyF3ncFzU7yAyW02Ug3wV7NDEz8oSNLaP9ww3CkAo7bCDMg6p3zUjEV?=
 =?iso-8859-1?Q?8wBJvtR8SryyCbB1ZJqBLoOs6oNkVGXN3WsrKZyo9dgyVh4+BrubguLWOI?=
 =?iso-8859-1?Q?OI+G0n2v0A78nDasFpdSYenIhmMcwqqve9VLRjI+feLPBIkm63tSIqQ0+i?=
 =?iso-8859-1?Q?pw6FJP8Q8uyy0WSWnkLkdttAS51SIyUWKLsY9yh9+7ScMkvu59uhoh2MiX?=
 =?iso-8859-1?Q?m1jP/113nXYUeiGHTsAXiMxBmL80kXrZ6QQTq+TLIv253IvTNEyMCSE7YU?=
 =?iso-8859-1?Q?WMunsfH6+g=3D=3D?=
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
	MtTG84+FQTZTJM/U3MPtJm+IHdR2vjLMdvgQK5++1A9sRl86gNy0LgfwYPRd+Kc+c0AeBZCTu2TrbvaoHvn/+/1wLmP0O/EZTuYWvN801dz2nX1/xpLbjmStBUjvOL4BeAz9zMUBAznjtNyJicQ4X7W0mAh9f2P5o1bMKT3uvNnH2xTYtbCzGOqDHgcH8kuW/2xsz6aLsI7+cJ6KqE9Fih+adOy43w8vX3Y1gF0r7Zq3HW3BkqbuEfymJnw8/btKYDpBMbH9BAyiJFPC57MgKzkri+hDzhTiUGqJt6WimCquErRqlGLcEit9eCjMLHf9vOU11ZrnSn8HqmltDGiXrA==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5099f44b-e7a5-4d1d-180d-08df5d5a25b2
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:56:26.9798
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FgQMHTfAhj3uWm7JRq1fU3Twl2SNn+2aOGqVNK57O6cOHsce+cgOKxah4Oj3dksI3opFqWEJ1TtlmhZ9obTfVA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR20MB6848
X-MDID: 1797634589-Eqg85SpiABiN
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634589;Eqg85SpiABiN;<arouhi@sitime.com>;8c54d860f1f8c5220b7e0e2570bb05cf
X-PPE-TRUSTED: V=1;DIR=OUT;

On Sat, 12 Dec 2026 22:49:18 +0000, sashiko-bot@kernel.org wrote:=0A=
=0A=
> > +	sit9531x_drive_pins_ntf(sitdev,=0A=
> > +				(outs_was ^ outs_now) | outs_unread |=0A=
> > +				outs_moved, src_moved);=0A=
>=0A=
> [Severity: Medium]=0A=
> Should unread outputs in outs_unread be notified synchronously during=0A=
> sit9531x_resume()?=0A=
>=0A=
> When sit9531x_out_state_fetch() or sit9531x_output_phase_read() fails on=
=0A=
> resume, sit9531x_drive_pins_ntf() calls dpll_pin_change_ntf() under the=
=0A=
> global dpll_lock for each failed output.  The getters see state_stale or=
=0A=
> phase_stale and immediately retry those failing I2C reads for up to 12=0A=
> outputs, stalling resume and blocking other DPLL operations right before=
=0A=
> the poll worker is queued with delay 0.=0A=
>=0A=
> In addition, when the state read succeeds and only the delay read fails,=
=0A=
> sit9531x_dpll_output_pin_phase_adjust_get() sets out->ntf_pending =3D tru=
e=0A=
> and returns -ENODATA, which dpll_msg_add_pin_phase_adjust() treats as=0A=
> non-fatal.  That sends an incomplete notification omitting=0A=
> DPLL_A_PIN_PHASE_ADJUST during resume, followed by a duplicate once the=
=0A=
> poll worker recovers.=0A=
>=0A=
> Setting out->ntf_pending =3D true on read failure and excluding still-sta=
le=0A=
> outputs from the immediate sit9531x_drive_pins_ntf() call would let=0A=
> sit9531x_dpll_output_ntf_pending() retry and notify once the reads=0A=
> succeed, matching how intsync_stale is deferred.=0A=
=0A=
Fixed in v19: the poll notifies them once the reads work.=0A=
=0A=
> > +{=0A=
> > +	struct sit9531x_dpll *sitdpll =3D dpll_priv;=0A=
> > +	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
> > +=0A=
> > +	mutex_lock(&sitdev->multiop_lock);=0A=
> > +	sit9531x_intsync_refresh(sitdev);=0A=
>=0A=
> [Severity: Medium]=0A=
> Can calling sit9531x_intsync_refresh() and ignoring its error in these=0A=
> three getters repeat failing I2C sequences under dpll_lock?=0A=
>=0A=
> Both INTSYNC pins are registered on all four DPLLs.  When=0A=
> sitdev->intsync_stale is set and the bus keeps failing, a=0A=
> DPLL_CMD_PIN_GET dump holds the global dpll_lock while=0A=
> dpll_msg_add_pin_dplls() invokes state_on_dpll_get and=0A=
> operstate_on_dpll_get across all four DPLLs.  Because each getter returns=
=0A=
> 0 and leaves intsync_stale set, one dump runs sit9531x_intsync_src_detect=
()=0A=
> 12 times in a row (8 times for a single destination pin query or=0A=
> notification).=0A=
>=0A=
> When the page-0 read succeeds and EXT-page access fails, each attempt=0A=
> also runs sit9531x_intsync_debug_lock() -> sit9531x_write_close() with=0A=
> three retries and usleep_range(1000, 2000) sleeps, stalling all DPLL=0A=
> netlink clients across the system.=0A=
>=0A=
> Since sit9531x_dev_periodic_work() already refreshes intsync_stale via=0A=
> sit9531x_intsync_stale_retry() with backoff, serving cached state in=0A=
> these read-only getters (like the other input pin getters) would avoid=0A=
> repeated failing I2C transfers under dpll_lock.=0A=
=0A=
Fixed in v19: the getters read no registers.=0A=
