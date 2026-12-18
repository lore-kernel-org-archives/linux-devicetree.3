Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634589;
	b=vBTrYqr4X/IFe8yDIYpYPsUsGqTTRO1c44FXWHdrfeEXAM+J766nXXcx7xqd17PVCj/H
	 +ByQAQB9Kd91HAHORJPjjcvHXjKdQ5LeJAH3CUna6wCP8/Asj/CfTqQG/wsUVx4NU2l8h
	 itmABc4niZcUvL5hf6clz5RXF9eHTgFC1g63fIeDSe3SSsy6IWf+GBML921lL8k4jdLE1
	 aqCa+YlyqOcztdpSHufrj0gTfl9Js4J/7HNHLpAhdaMmrEDV97npFSps20RggbIJnrvek
	 vvsNDpgVnzXXhFaN+5vwZSvKDkG6nAUI7p2CUquLUaQBSjF5LegFl+68Ah6x6daXDsg==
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
	bh=0QWgZWoyGNPHly2JKF+3R0y5+TdfIT2JLBL3bwzylyc=;
	b=XE63pd8g6TR5xhjeGNWNPKwPbOP2CQ/YxqDvPdc99Xh0YK694oj+aGzW1kOAEukX2jPR
	 cWjOTV35suWc90yQCfuFoe8oAW62Ub5b9ciRhnzHfZvybilpPPjg0dUDTRjtqwHEnf/IY
	 BQhQfcS7GVTRbM8YnX2SdOYKryVOEKNwokcz/LY56inGp6TdlpvCZPUesYeVg0VTiJ52E
	 jzb+bZ8rwwVaGQrIU7wTGgMrKuqOmrg6VKy7ZyHv/CLlKcRRjNqy3RtzzOOoWCsb+jfyu
	 3KMRWQSsJHW76fSCPe40T0qxQsa7cSPvn06WyThXyB5FP0N8IMNFjgk+cZUrFE7zw0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=ZYRGTP1K;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=Z5vGFZpa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58181606A333
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 22:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58181606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=ZYRGTP1K;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=Z5vGFZpa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=0QWgZWoyGNPHly2JKF+3R0y5+TdfIT2JLBL3bwzylyc=;
 b=ZYRGTP1KX4RI7cLDIe24IdYxMwKtV24aZ/d96gy66MduXEWvl5FiRLuyLWMm3X83BguEOCsFYHIeM/OzdLwZ/uQsItkfZeOW9vSJBUH17+aefRxh6dsWAUb6lGh8TleeFIsvNYEzuL7V5ym2kkPvrH6OSn6BZAzuk3n2hv6ncfrSymqAK7SLhKkETtOGS/uSrBrdBJTYDZLBRFhazaAoih3Rzb4jV+0eJ8UrcADKSXMFKKCwAYXsk1i2YP9u/1TcIXrHJgBeV0uzRD25c+J7AQPhX85KgKcbn1/qZw04I/SHRoRiSXUJhThCoSVGJalNalc7ons9pIxCIDgdmJWI4g==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11022113.outbound.protection.outlook.com [52.101.43.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 9E8A8A80070;
	Fri, 18 Dec 2026 22:56:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=smasnYZnKPi/TLsuF/Q0Ntv1lQYDvDhynSw1Dw0E5Ysnlg3+Fw6J25RsG8I41aRxw2gicezbqdelsgrxtnKNHuSYHrvSdqNNQZ2acJqObL8PU49VEeBZjQdG52zudKlwrIFZn7mviFbOJDlAtkKRRBa9mLH5JQOpg+HSz5ipnkqSKcH9CrxOWJN+TeSz1jyO0fgEjnS3pwWcirIw7BXK/JpWubbumBB+r8CWDW7GsTWFCfCwKYdx92hCRCpbmu27i1TZdimpY8YV4jMQ5kxAlajjoHfT/2kwPFbJ/w0ExXBKchTk3Y+EJd9rF1aw0bbivdfpr6SB8XfO5i0P+Hixrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0QWgZWoyGNPHly2JKF+3R0y5+TdfIT2JLBL3bwzylyc=;
 b=HrRzyt3CE0twO+LlbRT/E9oQWihTiHEoalsDrfknud3LqzKdQBeZUyxAHWRdg+L5lJddSy6kC+PVIwwoihU3HBKk4KTgg7PrrbtmZEJWp4vk+r7Wa+gAAcK5RB4S7xl1nxp45cymS4pSVwITm3zE93clYwCPMEbbfoZI66KcQsl3s9zL37SAQ80Xx4EmW2JFj6lG1zscLRmCrhTWz1IBrUUBK7XIwFHnpuE4LaTFxoVfmpsgEY4tmlFa7Jt/bRHylIeqm7MEDsByhM7fyqJMTcw1ItK/WKrGP9mJrYzS9I1RG9mbrIrYAOw5111QbZgyR6ttTV/vdwrdnGjY1A3f6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0QWgZWoyGNPHly2JKF+3R0y5+TdfIT2JLBL3bwzylyc=;
 b=Z5vGFZpa+fEfN/Nry9W98Rl+lAyJu5tQ1ESGCE/L1EHSVdL75xluIgf1xmYJ6h6XDNtfnz+ZtYuM9umbEzC/gobYDgTEX8v+33IWT8NDa9aohfc1s9ZbMZLHNFZZO1pFbtELio827s6xU3WLjT70Di3d2L/mwfGyt7XnN4O2+uPo0nZwjeNy7f6b2QGTTtkDWg3D3LiFpYMzYFM3StLimu+HnorLl91L+v+8Q30HPHwRUto/KWwPOvI8ZlQd5ox4hI+3q4eU4lF23Ife5pG7hFXXlpNA034cbDNJbKSjPX9RxjZTlKX7UPfGztnz7meABOrVGvCsKQHroDPWvcIUrA==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by LV3PR20MB6848.namprd20.prod.outlook.com
 (2603:10b6:408:20d::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:56:24 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:56:24 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v18 07/13] dpll: sit9531x: implement input pin
 state on a DPLL
Thread-Topic: [PATCH net-next v18 07/13] dpll: sit9531x: implement input pin
 state on a DPLL
Thread-Index: AQHdicHHlTyzGiG5F0qLUv71Hj5vzbdaAoEAgAlv+IA=
Date: Fri, 18 Dec 2026 22:56:24 +0000
Message-ID: <20261218225623.61752-2-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-8-arouhi@sitime.com> <sashiko-outbox-266100@kernel.org>
In-Reply-To: <sashiko-outbox-266100@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|LV3PR20MB6848:EE_
x-ms-office365-filtering-correlation-id: 8f9d4185-ea99-4ceb-04ae-08df5d5a243d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|10070799003|376014|18002099003|22082099003|38070700021|10067099003|261021130227099003|261026135527099003|261026130827099003|261021133027099003|261022115727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261022113327099003|261028144727099003|261026140227099003|261021135927099003|261102123227099003|261026121527099003|261009223027099003|56012099006|4143699003;
x-microsoft-antispam-message-info:
 lvQWOMc7w+UUh+Gdqay7BwfmFE/RExlxI/bed05QrWB7HEERe1RcN+bD1B4dATBYgjQ1pp7F/0ueMvBan1m7SzJgGxVjF2ePLtuUAzKGD7MsQAV3NTWb8NgjEQ6S2XYsKT0Dz6KX2HShveApJDb7QcQ3jMGkI+DhAqnfsou3htxH6liOFmG0W6AX2skP3IgDqBpa+6By9okKvrsroUGRxWzv0KyXvD0qeolMHQWUGXmlrQjmIezUcJ3y89zwVpyS+qJRych1Esd/tkuTYLZbsbY3VnE5EeSe0yqY7V4s4oUXMNl0zr112o9uyr7BgkoDYzMk8KBd1V9bd3mx9bGgN2OS6fXKN9aOPCr8A0BL081T0TpRrM38xV+mU4Fix/viDbMynPTYJO8PqU6kfS1gyMh+n0LcR2T6eniM6t6ZNPMFALAGADG+cIqulFPJ5g9A2NDgsr/qG177bObkWky/jRm4lmzrChIzABdlq86rbFM4sf39QrBlbahxPZi1tXSk+k2JQiSC/ZDLd7Ow8OKJfpZcDsAWUx91qKtwqn6l8Q5GaSDiOruPideJ42HMPJw+Bfzo5FWTgwtUGXYFJmQmElN5n054HbtABEApZJ7nKfuBP1zqJqo2UeHO5Z3iWE+aGA5yUPXjslgP39wyiteC1yUjeOEF+nW9veu/vPHofZATWFgkMOF3XVoIHOtS/pe33mHpjLFX7EAX41RLO4yP7xI3ByrUTNVAYb9sxVOSfVA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261021130227099003)(261026135527099003)(261026130827099003)(261021133027099003)(261022115727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022113327099003)(261028144727099003)(261026140227099003)(261021135927099003)(261102123227099003)(261026121527099003)(261009223027099003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?jH0LjhPzDCx9892N9ZSbSP0yNHQ6mPIi0sM9Go3RuiUdtalpKklSmTKvvB?=
 =?iso-8859-1?Q?3fieCzRlYBuNMSjseXofFTZyljWrPl1fcORcpcfTFUq7OopXXQLgTVO6Xt?=
 =?iso-8859-1?Q?xEwBcCwOY8DuqIZfZcYSKfbpChV5U7wPnf74vLLzqOML+juBojVh7wlJYk?=
 =?iso-8859-1?Q?ecT+AFmWhTe4Jn2AFG6lpVzpL28PG7EiTV87+ChKzs7OLKgzV9gO1gVtC1?=
 =?iso-8859-1?Q?LblYcruQmF4x66ii2w3Jz+desqFkuCcmsJv8w9ju6cNVtNZmDmcGkWG05m?=
 =?iso-8859-1?Q?0Dns2hvy/E1M5M2XWkyu/JgUgFNiqN1lXD/gVYPXI0HkPQ67BhoknHv77r?=
 =?iso-8859-1?Q?a4fuSQJiDiCLceA5vWCeMuzt1sfb2O70F5HHvN1AqUUUgoSzGicorXvCpp?=
 =?iso-8859-1?Q?yQDFVNj6cEYeyUPc8VsIqs4UjBN8VEYZDRlf2EdANtl5q5SG1tWhYd01Gv?=
 =?iso-8859-1?Q?hkma7wjV0rV1wQ/TaMTDqZnGwzVmYZQBpzFnNsnNnu6MTPJUfdmEK+aW59?=
 =?iso-8859-1?Q?Zpfw/j0y522QXO4NWW7QUSPznVObodxBpIvmf+RL8L1wNW0UIADmIdkE+O?=
 =?iso-8859-1?Q?Bh+TeUgp/RQIMuMBJWC9S0eL9ygrKNIb7WUWO5I9wovYmqwTE9ViiGxh4J?=
 =?iso-8859-1?Q?P9n8yPeJ6DwFA6AiFD+nespZYO/mWimeoLFfQXu5Uokp+8n5zYBNluwmpk?=
 =?iso-8859-1?Q?LFcSFUE1U9Q2cBjqmhkiu/5tZrzN3tvQxpuVfD6Drp3H2vQ22sOI87gukL?=
 =?iso-8859-1?Q?nhIxrZ4MSYVrKWl1kmgaVWpbzbqBefsnUP77BCgM2lSsuRzF13h8cQCIWi?=
 =?iso-8859-1?Q?bMBbA7QBkFZwill4FykVUWsYxp7fmHL3XPeNdkDm5CYfObBEWYqHU2oj8c?=
 =?iso-8859-1?Q?GA8PiIG5P3kAprGV3oAESvFp2XNuhhxyBW/KelnwPmvAD3nVkyAjC4rAHY?=
 =?iso-8859-1?Q?qE1/ZiAiqqtAXXpspRcQ6hG+9Rtjhh/Ft8RczEcyAHNrOFhS+decrjDc6C?=
 =?iso-8859-1?Q?V8QFEF5ejN4pNQ1c4g0KNiBpZCQLSFZAXkFwuNPvGHuO1CDlGKqpncUiKN?=
 =?iso-8859-1?Q?K0pjyo/nAsKF5G1JvzNVPsVP2LoYBUr4hy60CmWewxsT1lHNX3KT67/2uw?=
 =?iso-8859-1?Q?N+dULl0gzH12eBilJJc12PYwdcvAeQbYG931SZcJqwFgUnvLs1bW2reC7u?=
 =?iso-8859-1?Q?p8M8sNPG83QVHZ2rLeFblXE9Lvo7lObUgJWQMfYkT4gMqQAdewkxePOCq3?=
 =?iso-8859-1?Q?9DeL1Vo+lI5kmEKXbxcJI2v7oemK84xfXznVxRCqiSfB7H+g2YKesvk/HI?=
 =?iso-8859-1?Q?xVBOd3hKjITGm1BgEGdm3DFHMPpiInUfWbb1il+eMZAmcK//0c+NddJH5B?=
 =?iso-8859-1?Q?rg4diyeNvTiwVE0awCESB3hzY4We7Xb82qIYUOpIBUm5pvxhk5UQOCswEg?=
 =?iso-8859-1?Q?UAzidKMILlM5eKeswHO/cbDsTdGQ/kWV1GNp/EX+Nx2UbszeunQb5zn9US?=
 =?iso-8859-1?Q?PrtLxQ03St/ai402uPzgqRgpIKlAgi+a1pHn1jedMR7225iXptyZb/jP/C?=
 =?iso-8859-1?Q?z5qhnPfHQLmC5NYPS9rpverwXcIE0FOl1zUElgP5zye5Yn1tJiFAHSc2KZ?=
 =?iso-8859-1?Q?vAKV1vYArmheunrrdlxBnk4NSKKEE9QqkTqBOv2mZa3asAa6YEEBn8jy/O?=
 =?iso-8859-1?Q?hS0fWqHsXbF7SbQOilQjJvai1ADeMwA8P9CMimsf81FseVKi1+bToo/epX?=
 =?iso-8859-1?Q?g9lAT5vJtjbrs+lVO6kELF8qlnvhbGEQICPyuewpMkj2yn5qPRrPXRhe5t?=
 =?iso-8859-1?Q?c2Bb+U9RPQ=3D=3D?=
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
	BzHludUu+vXXHlmDGHdXM0Pu53S+oOLryqeSRtZ8CrlQYEmnLIHkf9X0amdf896N5i/WyA1z46TRyNaJEpJUTJpmmWPMqZPr8mx6b2g2qWPb+g0zCxraPQpPgz21dwOYBtGE0GOBByD7Ci5uRHHOEFbf4ejzhc9OnxSB40efUg+kvr9jkFnUbxiXPjtoQ9Fm1//C9WDnebA/sLDuE8omPb5thF2OCpFji8eDzTmRTUt0v603ClMTM6NiFh3h5mGD3pp/XyZm3CJngv6Z1qrjc1TcMfBuwqEJCf+R39k3kv2tqCRkN8D1I/hYp6uEMrC9no0TB2mQtcTD5T+BhgxDAQ==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f9d4185-ea99-4ceb-04ae-08df5d5a243d
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:56:24.5239
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mSa3ORaRHcEivxul+o6zVn9KwvDtGDq2BmCCy3GUKElaxha5FxApDiMtvPna3KkSvLMTxnTIqHLRQti6r9ZIng==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR20MB6848
X-MDID: 1797634588-ZkZD2rAn8sTj
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634588;ZkZD2rAn8sTj;<arouhi@sitime.com>;8c54d860f1f8c5220b7e0e2570bb05cf
X-PPE-TRUSTED: V=1;DIR=OUT;

On Sat, 12 Dec 2026 22:49:14 +0000, sashiko-bot@kernel.org wrote:=0A=
=0A=
> > +		if (top !=3D chan->live_top)=0A=
> > +			chan->stall_shift =3D 0;=0A=
> > +		chan->live_top =3D top;=0A=
> > +		memcpy(chan->seen_srcs, srcs, sizeof(chan->seen_srcs));=0A=
> > +		chan->seen_valid =3D true;=0A=
> > +		chan->table_pending =3D false;=0A=
>=0A=
> [Severity: Medium]=0A=
> Should sit9531x_prio_table_commit() also clear chan->reselect_armed here?=
=0A=
>=0A=
> sit9531x_reselect_arm() sets chan->reselect_armed at probe and resume, an=
d=0A=
> sit9531x_reselect() returns early without clearing it while chan->prio_ma=
sk=0A=
> is empty (or the PLL is in free-run or inactive).  When userspace later a=
dds=0A=
> a live source, sit9531x_prio_table_commit() latches the table and starts=
=0A=
> acquisition, but leaves chan->reselect_armed set.=0A=
>=0A=
> On the next poll tick while chan->ho_freeze is still set, sit9531x_resele=
ct()=0A=
> commits the already-latched table a second time, forcing another 10-12 ms=
=0A=
> holdover and restarting acquisition.=0A=
=0A=
Fixed in v19: a latch disarms the re-select.=0A=
=0A=
> >  	}=0A=
> > +=0A=
> > +	sit9531x_ref_pll_mask_rebuild(sitdev);=0A=
> > +=0A=
> > +	return answered;=0A=
> >  }=0A=
>=0A=
> [Severity: Medium]=0A=
> Can sit9531x_input_off_retry() power down a claimed input receiver here=
=0A=
> because it runs before sit9531x_ref_pll_mask_rebuild()?=0A=
>=0A=
> If sit9531x_input_disable() fails over I2C after the last PLL drops an in=
put,=0A=
> ref->off_pending stays set with ref->pll_mask zero.  If the chip then rel=
oads=0A=
> its profile across suspend and sit9531x_resume() fails to read a PLL's st=
ate,=0A=
> ref->pll_mask remains zero until the poll runs.=0A=
>=0A=
> On that poll, sit9531x_input_off_retry() gates off the receiver before=0A=
> sit9531x_chan_state_fetch() and sit9531x_ref_pll_mask_rebuild() observe t=
he=0A=
> reloaded claim, leaving the input powered down until userspace sets it to=
=0A=
> DPLL_PIN_STATE_SELECTABLE.  Calling sit9531x_input_off_retry() after=0A=
> sit9531x_ref_pll_mask_rebuild(), as sit9531x_dev_stop() does, avoids acti=
ng=0A=
> on stale claims.=0A=
=0A=
Fixed in v19: the receiver retry runs after the claims are rebuilt, and=0A=
not while a table is stale.=0A=
=0A=
> > +{=0A=
> > +	if (!chan->prio_mask && !chan->ho_valid)=0A=
> > +		return DPLL_LOCK_STATUS_UNLOCKED;=0A=
> > +=0A=
> > +	return DPLL_LOCK_STATUS_HOLDOVER;=0A=
> > +}=0A=
>=0A=
> [Severity: Medium]=0A=
> Should sit9531x_dpll_frozen_status() check !chan->manual_input before tes=
ting=0A=
> !chan->prio_mask?=0A=
>=0A=
> A manual-select PLL does not use its priority table, and the rest of the=
=0A=
> driver ignores chan->prio_mask when chan->manual_input is set.  Without t=
hat=0A=
> check, a manual-select PLL in holdover freeze with !chan->ho_valid report=
s=0A=
> DPLL_LOCK_STATUS_UNLOCKED instead of DPLL_LOCK_STATUS_HOLDOVER if its unu=
sed=0A=
> priority table happens to be empty.=0A=
=0A=
Fixed in v19: the table of a PLL in manual mode is not used for the=0A=
status.=0A=
=0A=
> > +			int off_rc =3D sit9531x_input_disable(sitdev, dpin->id);=0A=
> > +=0A=
> > +			if (off_rc && !rc)=0A=
> > +				rc =3D off_rc;=0A=
> > +		}=0A=
> > +		break;=0A=
>=0A=
> [Severity: Medium]=0A=
> Can operations on a stale N-lane pin power down a shared differential=0A=
> receiver after suspend/resume?=0A=
>=0A=
> When an input pair is single-ended at probe, both P-lane and N-lane pins =
are=0A=
> registered.  If the pair switches to SIT9531X_MODE_DE across suspend,=0A=
> sit9531x_resume() updates sig_mode on both lanes while leaving the N-lane=
 pin=0A=
> registered, and sit9531x_ref_pll_mask_rebuild() tracks all claims on the=
=0A=
> P-lane entry ref[2k].pll_mask, leaving ref[2k + 1].pll_mask zero.=0A=
>=0A=
> Setting that N-lane pin to DPLL_PIN_STATE_DISCONNECTED canonicalizes hw_s=
rc=0A=
> to remove the P-lane entry from the target PLL's table, then checks=0A=
> ref[2k + 1].pll_mask (always zero) and calls sit9531x_input_disable(), wh=
ich=0A=
> writes the differential force/state registers and powers off the shared=
=0A=
> receiver while other PLLs still use it.=0A=
>=0A=
> In addition, sit9531x_input_off_retry() will likewise disable the shared=
=0A=
> differential receiver when ref[2k + 1].off_pending is set, and=0A=
> sit9531x_dpll_selection_state_get() tests the uncanonicalized N-lane bit =
in=0A=
> chan->prio_mask, disagreeing with state_on_dpll_set().=0A=
=0A=
Fixed in v19: an N-lane pin whose pair is now differential refuses=0A=
requests.=0A=
