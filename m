Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634589;
	b=e0CzZw7XEhNLBxaLWZa//5RYCaYoap6tWfALE8tFzMzaFlZal9fVFwU/drbYEr9qRIjP
	 CXaDESD4uIgfnG634rHqf6TTrS77rXJa7cOQboXEno8WeN15+t8DRUcPa/6h9A9jCHVZb
	 QaToDlJZKXBIsTxdWTxyQyCMLaDTyQ3xfkM9vawXusUqD5O9sIekj76fBsvtQPd8bCSDw
	 y0rIgeqjXUDqK4JAZ+Np3ocqgZGntdsQzEGYqAmdbVoN1sE9U+IadThxw/fcMtyxwjhWu
	 13BLyuHkF0w6j6GEfcwnIHsycZSXxEJhdXYcI/8NGXmZrNcAE9/7MdRMgzYUpcji+Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634589;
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
	bh=MH03Dwg49p3Rs/ESXjXgFa1lgdxHzIyoeEvrVu3ywOs=;
	b=iAjWpr6z4WZFUnzX3Bo631J28VO16rrdD13cD75+AaoKqbc9ST8BkVFwfYOiUlkj5aI6
	 YAfVKVERGEDs+WSMKjS5he+THP5in6c9E7fDeCdluft1IMrtB2Y8ozXm5zoYJN3ip3v88
	 a6Av1C7zxgaj7UBLM/LxgbuI9JzeHag1AO2afg/s/dWXPU46WIMy1CfgzMinGs5NB4J6k
	 tPAM2g64rZnyUqCoi8M2dlci7Fk0BrGWdEWIw5wVWdwTKYyGPiNEYz7sGPt/QBBjAnXpO
	 5GhIslcAsCiNHI7xU5junExC400NeWcUPWDL4Al0/B+n9umlzo4dIdZNd/J755hwrHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=NKT2f8Mv;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=HmLH3SIL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39974606A331
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 22:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39974606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=NKT2f8Mv;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=HmLH3SIL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=MH03Dwg49p3Rs/ESXjXgFa1lgdxHzIyoeEvrVu3ywOs=;
 b=NKT2f8Mvbck/52XY7b8oVQUiM9WDM89eTEP6mCE1IuxBOIc7LoPFyiJDtJ+7XrzsGixPhc3Qj0k2bjQ8tqMem7foyyQfXY7gjPVJrtw/rYw8bBkJcvbK1IeQMbs7EaN0UnX5PH7LDG9fPFC29AG6sGERoooezg15IdgZPO01OREBnykfls6FxYHEiG9dEkj3AsJOcd4tEXdxX07SJG8HcLhOs1Vn4+CHdAvkCwiheTo9w4Jy7DYLevGlUhvuyhaqreb8Pk6xMIjGVf0beDSe4HXeO8uRJp8o2cSE647oYukDUB91OClkVtMrAl6k8d8Ghv4k/F/LJ1IX/J+SxdzA2w==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11020078.outbound.protection.outlook.com [52.101.61.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 57280100070;
	Fri, 18 Dec 2026 22:56:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NpoqvORrqAq+MzTHf2FjSRAe83SG7IQODG7JzjxIYr+C+4If/wDElEq4Ag89KtDdvrmNaIG7FYlEI6zUktfur6uflJO6RS02f1OpCC5efsLqvPpcZUvOTDSAF1hp2FtFg7h0P/7azQKhlEtTo68aBo5ZVJtOkwPNpoAc1Qe4wOqQob4CvT697LmOUQaTSXD1dQgcKiiMmO0Xz06veFj9JLsw8lAt5qVeZPfg0ViqrJhAGBAtOuJA9GSC+DX0zghNj40RStewFoy2GoOV7qeHJ8rxqiEBIJdr+LnJlMmSI7QAh8JnUC2oD8LLLEfu6teGhOdbpclk5WXKlk3QL852Eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MH03Dwg49p3Rs/ESXjXgFa1lgdxHzIyoeEvrVu3ywOs=;
 b=a5fKXTtjzXtpWzsUD5Cj1B3Z4L3titRTBw8g6Z9kRhlXzOqI92VEjVNZ/MBIEkJRttsVOAyrYqAqdkkUh0osyvY7puzJZCv4tY+gefZ9/oVkURz8EzAT+CqHX4cE1dBHNfG5C5l/bZ3Ge2pvca/1BxEShjyt4OpwtQY0wlGukHVv3rjAwpY6/5zpnRISDB7ysLYvjETnM184/JiDrOdtVXsIXIS5NWbsmBRa+os7s3VEHFIUe15NH3pQ2sxk4/TJtxKKEmFW+Ykbj/56s/0BPSxASivw5XBRdfLgoOsZ0BiEPxtWTQ6JY+XLWV+Ww0EQP/gEKDYftQHaF6oPfmMuMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MH03Dwg49p3Rs/ESXjXgFa1lgdxHzIyoeEvrVu3ywOs=;
 b=HmLH3SILz6Dl7y+ZdfgG51zyfIpo5Qj3tSoHR9sPPZcVkvjSu375HOGhLHVZLi+QeJ+Yfb3PsXPrlc9Rw7m9JsJvOGVK3D6Z4+jEbi9g/f1zYHwfnDl9AjWtFBt3+H1UUypRDgLbLIQoTjnhv+oULQSfEdY1YioZkbaOsRL6EIb8BGh7rfIHxNC6nMiAGbGOvjt8IFeKpsHZBOjfSBUCc+/BYutuj0wAJkRHNk9xfgySv94znRv7Gznz6UZP6lasC939WMP7+MDeerRdmfx6YM+xtjoCSlXIPuGdOPCl3GbehDqoOV4vfaR3eBsDwvibNbhRgopjplIG0tfDbAJxmg==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by LV3PR20MB6848.namprd20.prod.outlook.com
 (2603:10b6:408:20d::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:56:25 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:56:25 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v18 08/13] dpll: sit9531x: add support to get and
 set priority on input pins
Thread-Topic: [PATCH net-next v18 08/13] dpll: sit9531x: add support to get
 and set priority on input pins
Thread-Index: AQHdicHID0SkLEegfkScOeYfFVNVjLdaAoEAgAlv+QA=
Date: Fri, 18 Dec 2026 22:56:25 +0000
Message-ID: <20261218225623.61752-3-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-9-arouhi@sitime.com> <sashiko-outbox-266101@kernel.org>
In-Reply-To: <sashiko-outbox-266101@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|LV3PR20MB6848:EE_
x-ms-office365-filtering-correlation-id: 5f266692-5c48-4855-26cc-08df5d5a248c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|38070700021|10067099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|56012099006|4143699003;
x-microsoft-antispam-message-info:
 esPg7whGkAVftgfeB+HY2d3T/stLblAYbYkEY9dCSP1IumAKWt8sqgIdazj4qJdtKCpWrDx/zi7l5DazH1S3D6pHyXztMLd7sHnuI5bEWBUTIw7ZFRl9/q7VRVv+P1MLBdR7+8H3OQPk09uK7lQDIH0pK+TIbFhCZKs6UxI0nnfja/N3dw4Lnv4/0baSJfqBtaP47TdfTy7CglrezK3lvCrCQ6zVvsQYsL1gXABwklDNptIE6S43GoT56Lv5bGznrZQZaJi+2wVsMhF7fYXc75GdcDz+R3qOmRSVEvUXD7wt5Vyn567cz4q7+uYf+gOwnloxRYLLRtS/V5cECh2ELMHlVY7Am2AIJLUHIRpOP8AgAhZnkiMlM9lyKLCmlPYWj158w5W8z+0OaoLzWWtlJlGDXQJR0Dt3IgjqsDmEWP1u/hiv4jwskYA8F6BcBFUy3rW91lK/Q9esNqdzUENKzqUlENEmRsHBaLIpvmxR+v3VCi3Ovfu3QEkFQxQngzCnnB8OekSyChpdjX7IrXBXQtU3qaVdfWZM+GbZ7RcqblXwkf7ybKjizrHixcUFtoRdBYrEKgn70VcaPWbQ7J2m9/pqjMFtA7cjp99u4rlkyqNdx5pXFlzAyfAhvuV57Wc3b+UPSKHSuSOIFRFZQabpM045uaR+0nzV/w6yaMdwKIPyfSllMA1K0pYpeX+RmhuaFu9o9rXNz5xohMBavXUGA/gJg5T41p6a2WxEp1ns/nU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?MUix3slnipgbZ9fc/iqbUaFgwSXdITd58epP5hItrtFbOAP8zMl8lf8mHH?=
 =?iso-8859-1?Q?gfQijcm+rofaZUUNdj+KNLkIGdl3sKUcs1zA9MxRZCqMrlEHafSpgqydPf?=
 =?iso-8859-1?Q?IyG5pNwGEn6JmE/rD3VSSEaq4LZwsaPA6F0CQ0qjSwjH0NamQ3QzP3w7/C?=
 =?iso-8859-1?Q?Nc8HqEI4iEXNEXJa+4G9IUuqXsbSDPyJhKV+fp33U8GgiiWVnhsRk+T83y?=
 =?iso-8859-1?Q?o3vx9JqbghWZMTqXjfWtS5Ug5LEaoakY1ZjDijWeykwOWSWqx6WsUEZjJq?=
 =?iso-8859-1?Q?9GaxqUsupw6EkhgSRGXPL+a5bfQJlIPPahOt9AWzQ4R2DtDxDVbN+L2d/w?=
 =?iso-8859-1?Q?RqHxt2yw5d8OI4urZzM4LgyiA/RFg/wDNZDtZd39po3fWx3hsrwrEnHMxu?=
 =?iso-8859-1?Q?7qexcDW2gRuzF2v30w7Hs50+6RJ9J4MNpqIY6z8iA4uYGson/pFhpmUdxa?=
 =?iso-8859-1?Q?hgkKu4JHYZPCR9DeL8oE6IEWpwbPXihXOF7ccbYOoWF56VzANcHm1gdCgW?=
 =?iso-8859-1?Q?eGrnkT4SxkXFMcafHHEJF4B9oTvhYhPUSKaxgXsNluVCA3KA05FjNeIMb0?=
 =?iso-8859-1?Q?viwVkExdfjUqiKknvlcffCKAuIEMp7ApGPFekRkAcmXj5cQGPDN2GZybZU?=
 =?iso-8859-1?Q?46dITt3gDoAC/uj7d0r5Gc3Skvm14ZcPweuQkM4jB4P3vEeFcMHuUOvmcF?=
 =?iso-8859-1?Q?bHwDUz/RQDhYNEnK4CTHotZaMV3ck9CksTFuYYTsH6q8aL7J8JGsBDusvP?=
 =?iso-8859-1?Q?hxoyCmi6K/5cEdHDiiw1h/DNZbOkDYhfTPA+evGyqgaFdpyBHMgWLq0PJO?=
 =?iso-8859-1?Q?QvQFaTiQ6Wb2CR2G8Epe4dlu9k68Tt/861R678wohfsp8Mcp5dg452HGVn?=
 =?iso-8859-1?Q?V6ad8wSNWr5MSnxdIkDL6bJzeq00IzKcrax3OHRUW+FRfBaDfeWZjgcpC7?=
 =?iso-8859-1?Q?pHFpEZRPU2onn5FIw/C7f9f4DzWus79/VW9I0TFSNKRM8omaaRYO95PD2O?=
 =?iso-8859-1?Q?kuX9SRZi9uqalOoAfjK9gSGakjXUZc3pe5QHsK1kDjuZa211zJDZKW0yYQ?=
 =?iso-8859-1?Q?8AY93OM6waZC4BtJ5x9d+fa08nSGeEG4/cBHAZu6cOsEW1tCVzdz7cvKS3?=
 =?iso-8859-1?Q?2gTmhF2LsfU34o7ZX6H7K3761B5JMXtT0OX+0Ea/f328fQ/1r84TcMebsj?=
 =?iso-8859-1?Q?byu8UDp4Im5JC6zw7OD7Ex2dwNzoPiXzXZ1NRU18m0bDrCkdhO+8rp8mSx?=
 =?iso-8859-1?Q?maWUPeDzA+Xas897I/ZzuJ8tFxUdUwCpkKEnDw3k0TjGYfsXYjXrhzo2OG?=
 =?iso-8859-1?Q?UYG3QBvnwROTRnB/ipt9d+JjejuSPbS/Pt2WcbIT4GKB/A2ARv4W7suNI/?=
 =?iso-8859-1?Q?+YIMLdJvI1q8RPjRZ++FLUW9TeGrGwI0MuRsXLwhPoP05njQB+ZLXecD8g?=
 =?iso-8859-1?Q?lSdgkDl/mHyyWUxTwHEDKOeWXJDAL3yxelyzFyzzIj6nDN6epI3iXrxg6g?=
 =?iso-8859-1?Q?VrU/wm5ubFVWR5MozTaz+oM8g2bquOpCsbXARnaxrs3WplNLyahtxmWePI?=
 =?iso-8859-1?Q?+5mkxdWcCZYWN0uff6aWnCcxOFEd459cQY9ua8wctKbzC9p+WkjmPxmemo?=
 =?iso-8859-1?Q?NH4U2naDcg+uwoAhxygZgAu6zEbbHInIEKNfXIsB7EhIdNTG2U0nb77KsC?=
 =?iso-8859-1?Q?kKyqVZqzFPUFgLmCl1aJyCjUzQQrZhpkofTK1y7Zyq0fa5/Z8BtpHUrQl0?=
 =?iso-8859-1?Q?CT4OjI1NZqch6/pWTJSK18kQ/r6KCEKQD7pFsNMgwDRZFb?=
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
	ZPjjanQuupHitTpaucxGndXku/x+4mOtK8Az2x0Zj2CHk5srctdhMDQdEPhoedfEgJTQFojHwRzPtoCQL+h5Qu3jpZszGZ+OfxZIVshZjL832Z0Jo94NVhLDFpNO8x5E4gHccYYJb1qEc3WXglAYWlW0VUU4c1CcXzt81Ui4mTgWifiOb+jgUmyZPTutoJK8xnFvUQttQp97c5G+lKDmcMZRK1TiIetvGSw7qy1p3BRMGoPID5UTBmPmIuv6cAQYd/DpjaAJ8BvIktWxTgr3CV2nJmUhajl6GY9iAk7ux7xx4Y5a7wrLnknuQ5iygnZrbWfdoQ0GKcOeJHIwHeNSug==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f266692-5c48-4855-26cc-08df5d5a248c
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:56:25.0688
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tIe8cp+9EKFX/AmHAt9vHZpV1Bjk5iyuEl9j1YJB50hqVSjW7wnzrEdHLo+QUjaxaxlATG0qLnbPB/uYQnISSA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR20MB6848
X-MDID: 1797634588-G375Ismx-kWw
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634588;G375Ismx-kWw;<arouhi@sitime.com>;8c54d860f1f8c5220b7e0e2570bb05cf
X-PPE-TRUSTED: V=1;DIR=OUT;

On Sat, 12 Dec 2026 22:49:14 +0000, sashiko-bot@kernel.org wrote:=0A=
=0A=
> > +			return rc;=0A=
> > +	}=0A=
> > +=0A=
> >  	/*=0A=
> >  	 * Treat a forced holdover as set by this driver only when the table =
is=0A=
> >  	 * empty, when the driver kept it for an empty table, or when a relea=
se=0A=
>=0A=
> [Severity: Medium]=0A=
> Can an I2C error on the SIT9531X_PLL_REG_HO_CTRL read immediately below=
=0A=
> leave chan with a partial sample that is not marked stale?=0A=
>=0A=
> sit9531x_chan_lock_fetch() overwrites chan->active, chan->locked,=0A=
> chan->mode, chan->routed_ref, chan->inner_lol, and chan->ho_freeze in pla=
ce=0A=
> without refreshing chan->ho_valid.  If reading SIT9531X_PLL_REG_HO_CTRL t=
hen=0A=
> fails, sit9531x_prio_table_commit() returns directly without setting=0A=
> chan->stale =3D true, allowing sit9531x_dpll_lock_status_get() to report =
an=0A=
> inconsistent lock status until the next poll succeeds.=0A=
=0A=
Fixed in v19: the channel is marked stale.=0A=
