Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169125;
	b=MvqoasDGQWGmMbMFEN/F8eTvgb/KAMVTA4w2VJSBQI75ZfIlek+Mc6XK7R4oHedsp02k
	 UymEbik86RwvJPofU6FLxk9h2JZZOMmr0QzFc4zag8WxTqIpxkunOmVzAy+dBUXhbSlSg
	 02tdcs5wrS+MRvgWo36C+hujr9kbgXvBhtZnbWC+jOaW3ydB1H2H6ur7kG6g9sy4jhD0y
	 btIhkJsRWvV4rBLDZ+ea6LuuRt4GCv1jip64yzEedAbt6lNaOu6A0fdQdNRCS/I2Hdlor
	 olB+ZldIo9uA6n+5telPbtwyc4pu8u0xEsEAv/HUZv/iywYDRUMcWRLYUcf1pWZ0N+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169125;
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
	bh=acgHjOz4WZWT9zG5+vSXORJrYkdP5Rpcv7E+7qrDdjc=;
	b=FCad21fVZGh16apfPjEvKApni1RNaaDOMu/a/vFZ26A4aaxZgbYOmZcrOIvcKgVzLA2t
	 4eR4pYKr5NqhPZriiEpEMRKDPsdt1qkoLAaC8Tsk+hCnmvATJXAUjo4JIARhP/w97TEA4
	 FhM7BTzof7QKgmpJt8feuzJf6GhtHQ5LOVNngZNFxzbHg0qEzpJGCCTqpYnKCqdbtFphx
	 Bm3sAUaIcWd7l/K8JA30f3QwSOESDno96bUn4AsBWPpspVpFmqD4hXr9PzA+0MTbN0FNr
	 XkFRui/NQJiu765dfeEAteapi8Udo3Es1ew0yfAXEkP+i5pEBksluuH1WqSj7Au9FZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=G3DWdJVC;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=0IwwoxY+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540C1606B4B5
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 23:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 540C1606B4B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=G3DWdJVC;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=0IwwoxY+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=acgHjOz4WZWT9zG5+vSXORJrYkdP5Rpcv7E+7qrDdjc=;
 b=G3DWdJVCydasJbarxXBUa2VDvCgaXrKvhaS2Y9z6LFijNlGxsGoXwqu93UxFnfbLd8TtkQ3WkBJi+gk4cSGs6A9YW1Mc5305BUb37jALKzn99xL1eM5qJWOOJvh7Vp7/oSBn2lblGkvDCPW/p64Ygagd8uWVw/DR3YvryxepmwHcMq6Ku3B5FKMB5C36lszd0A2hf/qQPw407JBs+L7IOJ4wdwF5S15AZI0j4cw+mzpPsJMZlGiJGEWszXNyfARhWXz4pXMYWauG4XYn5htXxIGDMRzM8tVPawg3Cqd88CJfxuUN1720vJEYA6rnIkONGr3SCuQlCrHspFnIDAIt1g==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11020117.outbound.protection.outlook.com [52.101.46.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 17E68C00AB;
	Tue,  1 Dec 2026 23:51:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tfaj9ZInl6EY85LHpQ/Jcc9eJ+DHS4zKbz6DtO+3cda2UZV9tWm+uCTST397hnHWWDtBs4ud9VXXEBPgCphl1l67nYvEnogE+cBfiXmo4qXmgT/Yl9cVTsFxevJ8ADYeJHIieJGkDYWACM3IE7Joeeyvg2sg3FfxeneLvdzlW/Od6vWIMskJg3nfwrfKNlMW+fMcudLfWE2xopROL2YDKfB1oUVY3HY5sS0lcYgye+jWT/MYVu17kav48Jz0WYa9uZzwcCDPsS7hZw/se6C0e9loKGIslcgUq3ZwbOK/6zo4z/8twMYZX2AzH1KNTaVBtbGFQjeTqfnJWo4tGkX5Uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=acgHjOz4WZWT9zG5+vSXORJrYkdP5Rpcv7E+7qrDdjc=;
 b=RNjjOeRndt5dodU4FYsUnZPWUh5D6KUOCz2v+pkce+czL9hh0m2zj2+ktO+GxWfXAUmuNFsMArLftLZ1nZN3IcRmu0lyHKaLAICu9l5AVeW3dUWlRlBjSDA8aj4Ha3MIguGYiGrnRmxbqyIVwzbE1pPJm7+VvO2MaQM0ul+X3ZPxMlOKl99OXvZVn6hOhs+jPYPWbs5AEFycO3YPcR6SczjBPm/RMcOTxQ0LrfhPCxzZ/jWZHhB3LQ9eLXi+B0FGY/IT0aCLSuVaYzCPIcB0DFCoeL/RMtZNPJjO4vBUItAX+h906F4oV9LKt7dN/Bu/3yNntW4nGGcwh+WZf9pxsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=acgHjOz4WZWT9zG5+vSXORJrYkdP5Rpcv7E+7qrDdjc=;
 b=0IwwoxY+ZtJClSZ3E8aO9YDCkLLKhMyqqDni2rZEKTjJZzAM0EBFv1WpxG1uD8ZK0MRBkBM13RBjrgeViXxAS/mJpV4M75ViOSkfxbKUuF3iMF+2KxEYeDai9/aS0IvygEIl82oz9m1Bm7tdSdEWb+70sA1tbD+iDSm4AEbxr3fiyp2IFSSroIb4e4E6jp8/yrrEkbMWFoMa2e/HzZqZcejzUX2b3tl5Mwf6hR/2glxW7ChZnbevrEOV+sxVY4rnUe3i+h3nz1GK/BkJg7DHf6HndMZ8h3QqXoCqseOtE/+5izeXEkBtYgRSh7ol4J5wreaGcBWVzLU8QEW2P9bu4g==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by PH0PR20MB5775.namprd20.prod.outlook.com
 (2603:10b6:510:28c::9) with Microsoft SMTP Server (version=TLS1_2,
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
Subject: Re: [PATCH net-next v16 04/13] dpll: add basic SiTime SiT9531x
 support
Thread-Topic: [PATCH net-next v16 04/13] dpll: add basic SiTime SiT9531x
 support
Thread-Index: AQHdeHlq1OdqxbhZdEW7PoIhuZdsp7c3lFuAgBFYiAA=
Date: Tue, 1 Dec 2026 23:51:50 +0000
Message-ID: <20261201235150.96443-1-arouhi@sitime.com>
References: <20261119225752.41846-1-arouhi@sitime.com>
 <20261119225752.41846-5-arouhi@sitime.com> <sashiko-outbox-226320@kernel.org>
In-Reply-To: <sashiko-outbox-226320@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|PH0PR20MB5775:EE_
x-ms-office365-filtering-correlation-id: 49943da3-f2e1-4571-1b2f-08df500611eb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|38070700021|10067099003|56012099006|261022075727099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|18002099003|22082099003|4143699003|6133799003;
x-microsoft-antispam-message-info:
 6OXMxh9GXRSEdUm39PVCttnCSS4g/Coa0jp+2VWL5G2poIXBUOPV6V6ss18XUfj0V1Y5IJ2/5TTUDZa5sfwTd3TEqUPniCflkLkqZAESCLALTalYsXaaHueNSXXcdsImBAYnkLjKSDmuHv2OIh/97u5B5T2SbF+Tc4nOsNDa50Ui++Sq/EGg0OGDOIzQpuWRTN7230ZYl1nx+donfpXnggaHnOWv5nZeVATOMo2uiw7tyd22XL+AM4bVcu5rSwnTuDmlpIpIZJu0834AlJfCxpfJGWJlaxnjPdmAmZ07Oi9VkuS1IMkKZ9Pq9/gcWqHU+l/CQonKl7LooKf+AFJNv3LEoIclv3Tfirwc+r0b5H9oP01Oon+TpEnZKJWROH4xGRtBQY0ZaS/97TQ2+Or3QquBYAD5VqQPxnwe1k9HVuQW0YrfqiGRLwHV79v5AvWDLcTThiVHbspU3jH737501fZgO7Ri5sSDrHUSj7dtaz5jvoWmk1tf+svjoMFc57iIatebPKfR3Jgnyq3G4oA4efoN0eZTRVrjwIuNBg6rVf1mFLOjy/tZWFWQPtOTnX7CaM4pAGBNScuUxUxam5QRw2MRO9pcA0quG08U3ldWGt8rKEpkq/zR8QjPb4bxwj1OnJeOwVMBH4F3hsyR/zxkm8BY+NGp+4UdyhW/5ndoErw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(38070700021)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?3Z2Lk261rii9cGMjOgoz2/6v2l/uHnYnbFCadx/SMI64o0GJNeF9ZDpGQk?=
 =?iso-8859-1?Q?VYDnk9heeHj53jNW9WSTHXgzZH0AHmyu5JJDCMO3oQZMPCNS76ONtekwbz?=
 =?iso-8859-1?Q?1wsFw7RVJ74+d2LL1vJcGN/618OY6MWOsmkGB2pqArHBRAOVn5wDJD/cgo?=
 =?iso-8859-1?Q?KrGVWFKp078vIVD/0b9A02DFH4aAWxsCKMwnQVZtoLxDaTzTlHmvG6NuEz?=
 =?iso-8859-1?Q?/RB4FJZYerYrq1+fZ1Ha0ZMEXttTFtRPY/uJEwlVS8erAbFk57VCB1BFxq?=
 =?iso-8859-1?Q?HO1VBRSvrkEMSs+iySk/vbz0Jryb+tcBTRwzZ5xBtBsc3ragdwf2xcLpj7?=
 =?iso-8859-1?Q?yMWmxcAfrrjnxK3u42Cj6wQqfkUAksSLgUtvio8Nstuj1TtzJojKrpWsU9?=
 =?iso-8859-1?Q?CiAfJ0QJmZsG7rQqnPiKSoT0nBCRx5/LAKWrrMe4GKLXr8zZWqPFBr00Xq?=
 =?iso-8859-1?Q?fXB5UbBG2C/YUYEPReQ0QQHvlF5Bab+j8znyBYKz6BSv4RB5KpugX8CXXi?=
 =?iso-8859-1?Q?b9kIfSFj1ZrLmijWATY8NKNjzYYoJ3TjNry1ZvMEAg3szOKoRQrgHzx7e6?=
 =?iso-8859-1?Q?dXCcqBkZYxebwmz+cHSEmyw8FKwhL/uJ/iFWJeBtoaVltkL8oyBD6Tiami?=
 =?iso-8859-1?Q?v5MBANCT72YPJ+v08DI5zqEPHCmAkZkI/QyUQ+kiByPBcup/xbVq/Zvqtk?=
 =?iso-8859-1?Q?IZ4bYRgMnCO4wauyMN71ERY1jJ/MeGikDrAxE/pVypCl50Dh88lb+mZYhh?=
 =?iso-8859-1?Q?ENpU/vM80LELoB6y5881Qmzh7QeBwngu+d7Us7hFN8XB1aQNNTptTEONtr?=
 =?iso-8859-1?Q?2JEaUAH0hEPERB7MgpVNcjbcZBtr5m+WIfNMWH/0XyIzZt03ghsA88fqA4?=
 =?iso-8859-1?Q?2AXw6VlqSyMOCi7w+0WA+M/77MzC67EKloa1AI78Zaw3S533Zi/hka0FM+?=
 =?iso-8859-1?Q?JAuyJJZ6dLtpl1nClT+c6FCihbqgnS4K0O6+UXBSpYuY/0nndjwYnYp/Ip?=
 =?iso-8859-1?Q?aC2d72NytI90NUp3X+nGJ3Rw9s8IVEZ8EbpI9Izgow96nFirYokHPppeZL?=
 =?iso-8859-1?Q?fgJsEHf2dg/g1gqZBy+TTCjqzwWNU+RN6blH9Twc3AiQ5C6guycRUGq+7Z?=
 =?iso-8859-1?Q?WE/2+soxmkgeF33I6rD6Y/u0bA5PqS14pNLVeAP+t/74B/iaAjtw9ZAHaj?=
 =?iso-8859-1?Q?Xc9d5wwjeByk81oElRGtn3ah44vf14wpLZnZzHwJW02yT59tQzeu9sJGvT?=
 =?iso-8859-1?Q?fGSQ8vTPLg8GiUxOUzI1zL4uHFUNeycU8IjB30DPB6LMxj27EdEFXRaLwg?=
 =?iso-8859-1?Q?moZx9yD1s5ZPnFfJLIG5vS/Ft1IriUJxLWY7nnvxp/Y3UzByY8WAKRqrqb?=
 =?iso-8859-1?Q?k5OU/AMBvjo2QEllcmP9Hio2RAT7w1reFAwNdsOMZloGkgxwbH9hzNYEaE?=
 =?iso-8859-1?Q?BQbxONrp/vcH38BgYpizyCCa1ZA9GCeqYaDfvrCD5veotvzmojJaMW1K6S?=
 =?iso-8859-1?Q?qFfLoiQFb6l5Ilc69mu14NI448WEr5Cquigd+n56FXoSLeSYaFCgmnY+43?=
 =?iso-8859-1?Q?U/g7i40mPmm/w6Tb+6zWvsbYnGaGhfUCYVCFJlzxs+/mnMsEjebb1wOvXm?=
 =?iso-8859-1?Q?vPwcegOF3cYxMBFumFiUKeWYxPgoyQe4ejxWT74hED+n7zlwwMd3R9zGoU?=
 =?iso-8859-1?Q?mvDHtrcWS8NGeST9zqk0znwl4F+m6wWJI113p/df8gEM74IuVb6WG+nZSP?=
 =?iso-8859-1?Q?k8TZAFeMkQ6rPf5kxMjtWcfumf+UCP+BImCwOOY/+BBzdB?=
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
	VR5fIULn/5ZDIQlYQUjLcMLZqrD50YQAYNW88WDLGi2Rzf4Y7Sl2xfClD/siVpRf10hkuuZtHTu/DySSdztpMe1+do40pbMrEjRZh3Wgaj8WbQ1XQta0p/Dmq7A9YbC1toer0vBVsFoTgPTMGb+hlXMTKBi9D7lzu8FZm1DFHulGITigLuDrUS1L/hobW4B81hXIJWyk6HkfRp+3HXx9CRBYAz+xqThXb6BCS1DH0/dR9tBAWHTPlGvk9KwqovBQ8Mwc7RWcs1bkusmvzjF8xb+6dWDOnW5z29WnT1ZAFfgihYJkBAtnaL88FP32gknWrc19TBisMO2oyDKGR+jGZQ==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 49943da3-f2e1-4571-1b2f-08df500611eb
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:51:50.9943
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lXSpZgJ/c8f+MHc4xh6+QAiPvqIX9cs1tz2mk4anzcWCaGulhLEjqLPN8Ebvu9Br9adWWdhsVn5iXmB2Z9BO5Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR20MB5775
X-MDID: 1796169118-P96Tl4Tb0Xe9
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1796169118;P96Tl4Tb0Xe9;<arouhi@sitime.com>;8c54d860f1f8c5220b7e0e2570bb05cf
X-PPE-TRUSTED: V=1;DIR=OUT;

On Fri, 20 Nov 2026 22:58:27 +0000, sashiko-bot@kernel.org wrote:=0A=
=0A=
> > +			return dev_err_probe(sitdev->dev, rc,=0A=
> > +					     "Failed to release the reset line\n");=0A=
> > +		fsleep(10000);	/* internal boot after release */=0A=
> > +	}=0A=
> > +=0A=
> > +	rc =3D sit9531x_read_variant_id(sitdev, &variant_id);=0A=
>=0A=
> [Severity: Medium]=0A=
> As reported by Jakub Kicinski on v15 [1], should sit9531x_dev_probe() req=
uest=0A=
> and enable the device power supplies before releasing reset_gpio and perf=
orming=0A=
> the first I2C read?=0A=
>=0A=
> The sitime,sit95316.yaml DT binding defines vdd-supply, vddin-supply,=0A=
> vdds-supply, and the vddoN-supply rails, but the driver never claims or=
=0A=
> enables any regulators. On boards with switchable rails that are off at b=
oot,=0A=
> sit9531x_read_variant_id() will fail against an unpowered chip; if the=0A=
> bootloader left a non-always-on regulator enabled, regulator_late_cleanup=
()=0A=
> will turn it off at late_initcall time while the driver is bound, powerin=
g=0A=
> down the device and losing its configuration.=0A=
>=0A=
> [1] https://lore.kernel.org/r/20261117021809.2220080-1-kuba@kernel.org=0A=
=0A=
Yes. In v17 probe enables vdd and vddin with=0A=
devm_regulator_bulk_get_enable(), and vdds and each VDDO rail of the=0A=
variant when the board names it, before the XO and the first I2C access.=0A=
Probe then waits the 10 ms start-up time, with or without a reset line.=0A=
