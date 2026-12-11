Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029316;
	b=b929Nz+JKQZ4C6Ap/eT+s8+1fv2oSOLFFJ1ZPmJE56onrsOVCDi7OrFq/QX9eF5jMipG
	 rSsavB4uku8ji9pUalIbyzwavjc4SzOFDWxTc8RMm+7tmMUMu/66IOq11s0nBIS+cVMh+
	 HcRWx/DBwCipZsvgfRAFX32BuyCI8ns7hZ7S2IDCCk0MrJ33kcfJeZDNMM7koKqxWIPKS
	 tr0aHqyLyVihOIsAGDFsS+XPciG8966MyQNjDPWyTkVgQgv88Qsz+eDzZzOA7N3BFqgZ9
	 t6QBWLhEAj7M7JGjiPXypH3uCIT7mR2Y4CNm7VwMnttrv9/IsaZoiMB1UduSCjd8ofQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029316;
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
	bh=CmWH3l5+52Wrvf5Kz1BncCwob3rqz4N0SRuD2wHL2VA=;
	b=34h6iepQCNF79AYy3Ad3n3fG+sbwZziZ/rRR3fBOvOOso1Iqka9fkYtIfcBKck4nc5Mr
	 zv68awtAZi4GTJNwFbaPV78XV0nGJZlW9ETbsDdYalrImGSlfpprvzm06xnsykm7575g8
	 0P89216jMawAvPXPw2smYiN+YW9VmuwzdK3rrIkXM/4fLrB7nEXtgLmIwBZlI5TfEJHEa
	 Q4BOqJ+TYAK03fluShGN6+KLbG0w+nMrookhunMP1rqbFRQv/BTMm4OWGrB3sS4Sgzh3i
	 vTaWwVVAOBXqpX9wRTViQ0wmJmR/emzEg5MisJfp/4SQpgDKSesJDsLCLMlHKWuG5XA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=bRgZVBbA;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=KIankIrA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7015560A2634
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 22:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7015560A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=bRgZVBbA;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=KIankIrA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=CmWH3l5+52Wrvf5Kz1BncCwob3rqz4N0SRuD2wHL2VA=;
 b=bRgZVBbALiCXb0CFlURWGN13XCSiqzhlkQg7zLHeyaIbvI/p+pU6OeAyTBLeSEU9ihYK/di5hRD5iJ/87oh47cDrbiaBXkcD0PEMSCZBaUe5N3BHvrs9l1QZw8cVcnWnukeoasQ2qV1FAZIjQ3aUOwZ6qlwlDB7H3fyW/vgt6ZX6I5zzfNWZ/IjBP3/JglaZgaow/NmtJC5axo6XZzRkOOX5VMMIxCYD+MN8wW1x5faa6cyaLyDM/VyOfWic0WMzl9ZcZTmaa7tJiALR0nhPEllcQZooO0lSCiYi3JblFjuE3TkzPVbHyvMQ/L6cETIdTTiU/LoL7q42y+5g1/nFBQ==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11022141.outbound.protection.outlook.com [40.93.195.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 3B77BB00066;
	Fri, 11 Dec 2026 22:48:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G/4DGgZiIdUKu6jQVfuuPFfpjyF1LymOLGhinBUk7ZbpxGB2OkQTBubIr9pzxZL+E3J0XbGaxMQBGB0Gm3iv+V9oArjTBg5FZ3rm0pdu56tu7MRCj6qx1tCxyOC8Pp8SgFDu6N6DVxaZgo8lLNYv616VCWFhxMDdLS9DVM/PR1v6Q0FuQszX2AheuFXL3dFWSprwrgYGdzVkVAFZ+a5xa6ooJ7Lm4evT6KTMHazMJTRIBQZa7EC+e+4krxjpZ7NyDXQhUu5kwBiH5IWAeBHjquL8Lh77GOFo/K9krnv/eh9gat9GyVvs6nxxXNHANX1Ir0eopJvPzHTGT0pJ0+23ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CmWH3l5+52Wrvf5Kz1BncCwob3rqz4N0SRuD2wHL2VA=;
 b=XYs/0xDNDJaXociCIGxL+j+jgHrOxPEQ3p+4H5kyxXHOc8YAGzGRlCPhbLckBaOFMwAwDuOkODAROWCZuauPi7Wumg+vU7seUsHrRXQiXuvGvbhtkBYtTdx2GFDxvLTC7DzdxLhA/Z7BSFUaugAFlkDj0yworTyLCEyLNxaGAKDZMpP8wSBzuYsR5DZD4FQqDOAG0WIaEHD2D4WVzE9uLa3Yae1pdbu5RdGWPVPhZMSNeJ89seY221z7rXwowJNERGtJttrR/4TlYszwAosIWBgyuuNSpoNyGs7UwxVgwm+yv/VtDNtjCGQYg+xzGvVqPqO/GZshqHkEmbhvVMN1OQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CmWH3l5+52Wrvf5Kz1BncCwob3rqz4N0SRuD2wHL2VA=;
 b=KIankIrA+7CgQb5f99/cZcBUgHTBQJoIjMAol5gBKFbPAobmOE34b15SCDXr8dF7XZC78GiSRCZiEDnOR8IZ/wFD/gjceccrDM2H1B9DyJe4kSJ2QenM9GIuvgZ1qGohCB0UKrxShPzBSst/kWPNUAnbKVn9gxUWkXGhTZymAuOadytM8QT4je3QTO4LRLnFDx0MQKDKzXRtkDTjhFcXb5RGwcaZYMr+iusVhy2pDAyttiPIB8DIU+ze0LRIqfHkJ7dle8TIS9308UvsSfwxEWxe3ifVdsneSHE/8OPwFb0zvi40cDfa6aLfNh7CKkev/LEQl5xHvxVcjcTMS0OyRQ==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by BL1PR20MB408312.namprd20.prod.outlook.com
 (2603:10b6:208:2f5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 22:48:32 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 22:48:32 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v17 07/13] dpll: sit9531x: implement input pin
 state on a DPLL
Thread-Topic: [PATCH net-next v17 07/13] dpll: sit9531x: implement input pin
 state on a DPLL
Thread-Index: AQHdge74Je8ZjEY8MEO3SOCvCP9oDLdKbKUAgA4S94A=
Date: Fri, 11 Dec 2026 22:48:32 +0000
Message-ID: <20261211224832.7862-1-arouhi@sitime.com>
References: <20261201235202.97645-1-arouhi@sitime.com>
 <20261201235202.97645-8-arouhi@sitime.com> <sashiko-outbox-246773@kernel.org>
In-Reply-To: <sashiko-outbox-246773@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|BL1PR20MB408312:EE_
x-ms-office365-filtering-correlation-id: b0683f5a-61c4-4417-a50b-08df57d8e1f4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|56012099006|261026135527099003|261022113327099003|261102123227099003|261021133027099003|261022075727099003|261021135927099003|261021121427099003|261022105027099003|261026121527099003|261021123027099003|261022115727099003|261026140227099003|261028144727099003|261026130827099003|261021130227099003|4143699003|10067099003|261009223027099003;
x-microsoft-antispam-message-info:
 VC2vjX66C/OASoq94scm967SEvls8BENwjQs3k1Q56FyIbiejZQ3TR9CKjWxVUnKVmk/Fy3cQA75ZxbFJR2B/llUgeDSxm+JVHv92G2/snKSIk4x6TxG+vo5cc1Ro/fzyiuXIK7/VnSie5FoX3GtnI7vpkdylEzDtKdELxqklB2hzLDw06dEzy1lYorgdBjNCqi41oPBr2c8PbrvjyV9R5mM9thZbszKPKihqQLDab42uryXuOwLTglXQpwCv+0iz/2dFWWIGZjedM/WilT+cYwISaatK0thDfN/dpxq7dU5TFG1tER/uPnvJHAbcWLdmvWPT1sbXnvZMNVxBFxQq4DtifjJAX0esPPWgvfgv6fJ/KkiEaZeq/LEgZNB75FCMQbBJcamkzDSnaR+kr5C+R1yMhnSCjxzkJV8hRE65cjBtzM74c857PhHBL1f1R1qwaLPzcjsDCHyegqtLx2V+q/6qRP6Bu4vEw2wET+1VTmnYGBDUQw06W7KBYNmys4K5F6UC+zH4VeD5ZEKYlqDnlL93zDUlTPk740n7nINtT48fgskATc7njrav2TKXLPuHd3BJOTktfO7EbLs1ljs1bq60QNtGHmmwy3k/lRT3Cu2i1BBplz2KEcS1/rgafCmRgzePDPJgF56HSVLDmjYeRO+oKeDCiXMsZJsw9LGBL/HGB0dInFiJpR4RAdBAWrXytHWnh4Ljuamn4HvOIpD96XBDCQ72nNUDClH9WIif0k=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(56012099006)(261026135527099003)(261022113327099003)(261102123227099003)(261021133027099003)(261022075727099003)(261021135927099003)(261021121427099003)(261022105027099003)(261026121527099003)(261021123027099003)(261022115727099003)(261026140227099003)(261028144727099003)(261026130827099003)(261021130227099003)(4143699003)(10067099003)(261009223027099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?aE1ON0JOdXljRUx4VjN6YkZXYmNZTXFtTGJnM0tqU0VBYjVEZnAwTzF6clJF?=
 =?utf-8?B?dUZBZXRtUFQwUkI0TWN2T1pLcFJhb2dUZlBXYjVxRGIrd0U4bmFUUDJiUVFv?=
 =?utf-8?B?VWlhUDVhZDN6R2NBa0wxcGw0UTlSOFdpNm1xWnEwOVFjaE0rQVM2YndFdFFX?=
 =?utf-8?B?U1RQR1lOcU5GV0VYOGJiU1lKb3FoRTFoMzR1QUJOZE9mK2dLNDBjNzNycEdm?=
 =?utf-8?B?QnhtM3ByYnphNTBaV2docm5FcUhlUHZwL01NcU5oeFludW9DczJHcExudzZR?=
 =?utf-8?B?cDBCSUJtckY4UzVHUElJdEdiejYzT1BnSUhxQUE0YjZURjlSRVhvMVYvSVdB?=
 =?utf-8?B?RThnMnZ0akloZjZnWEdQNkFZanArNWpQYzVZcnd4aENDYXJVRnIydHd6OUlw?=
 =?utf-8?B?TFhDVk5zTjM1UzB1T3A0bW1EODh3VnVpcVFTcS9HN21YakFocXZQUWV1RlNY?=
 =?utf-8?B?UkJCOUNKL2dMVmpHdkhhMUVIVGNKdW00WkxjRGh1cTM1cFFXRlUzMHJLV3FS?=
 =?utf-8?B?RXg5NGNEVVFvalEyVndnMDBVN0xiWVBEeUdzOFdNbVVpTlNFT0ZYRXY0Z0Jh?=
 =?utf-8?B?bVBkUHhYNXFrNjkxa0UyaGFiU2QvOUFCV0ZmNlVKUm8xM3hxeFV2MkRkMkRm?=
 =?utf-8?B?SzBaRWg0aTNkbW5QejhINFAxU1VqbDVEa05qMkdGQjVLdU4xRHI2MEVUWnFh?=
 =?utf-8?B?bC9RZmhubngwVEhseU4wNDBzQ0JUcmZLZTJ0TVlPd2poRTVBMjdRTFpIZytH?=
 =?utf-8?B?UUJsbUdCclUzYUVkMURaSEQ0SUJ2R2FCRFp6cXc0VGhPZEdUZVZZOHBDd0RG?=
 =?utf-8?B?dFpFb01wTGp0MEJnN0pjdUZCL0RJUkNFWHV1L2pROFB0dER0d1ZDeUozQjdl?=
 =?utf-8?B?WWZOODNxTWsydTUyUEljNklaQ3V2bGEwR0wxL08rM0RublhKRmtMa21MbEcr?=
 =?utf-8?B?VUJkQWxHRGkyTEM2SGJGRXBnVjExUm8yYmtJNm9OalBESk15ckNvejNlSndu?=
 =?utf-8?B?QU9hRU9ZMDFQUGVaSzlZbzZpdy95djhEaVF4Yy92RXFmamZISDB4bytOMDc1?=
 =?utf-8?B?OGpaU202L1Uxd0hRc3k4MEVLNUM2a2hHUFQyWVFwbnp4eGQ4Y2lSN1ZQTE5l?=
 =?utf-8?B?SjNxSzVvbkp6OURkN2pHL1paQXNlMmNwM3RlUzJ1YzNxY201NzdhRnRGNWIz?=
 =?utf-8?B?QkZ5VmFIVElzY2tuSHdncVJwYjhkb0YyZ29EcTVkNURGOWw5NkJIelQyVHhC?=
 =?utf-8?B?R2hRT3FtMmFOMDhLaWFPelpacnNVS252S2IwdFZxRmdLbmp5V0JwZm1WQnd4?=
 =?utf-8?B?Zk5VMkE3U3F4ZHllUVl6dFZoQy9laVQxOGVYOHlGbDBlRFN3WnpCTHIrcjJ6?=
 =?utf-8?B?SXdXVDM5RURBN3lXR0c2bnZ5ZS9hVytFQ20vOG5DUDJFL0VVdm9lZ3ZoRm1t?=
 =?utf-8?B?cDM5aklVdnNYbWNOYVlOMDY4aG4zQ1NISXJqTEhxaWFDZ3F5U0taT0ZTVm9N?=
 =?utf-8?B?Zkk5cGdZUzM0Zm9Ec0kwdVZWNU5TTlZkbng4RHZ0REQ4N3BIMVQ4QWhHbG9P?=
 =?utf-8?B?T3FqNGJGbndaR05xVUIwazRXQVJxZUU2akNocGV1WU1pTG5QbEtnL1JxUUtr?=
 =?utf-8?B?MEdqMm1yZmtwbXMxdlEzRHovL1pSQkhOdXZ5aU1ra0ZNRWZCOGluRGd0YnBs?=
 =?utf-8?B?YzBHTHduYzNxMDBkZytvTHE4b1hpV25qSUdVZEhUemdrazV2NEVaeTN2QlAy?=
 =?utf-8?B?dXU5dnY0bGdQbGdhdncxUVZmM0c5dElFSGhQSG5STEZMMEozcGNMOG5zNUZN?=
 =?utf-8?B?QkNzYVd2alpDSkNnbUNtdytvYjI0MG1oVE5MNEcwWThsdCtCUHN1ZFU5alBI?=
 =?utf-8?B?SW4zOHRsTzROb1laZjg1WExRNlJ6eGZZNkNOdTNhRGJORnhnRkRsdW8xbmVW?=
 =?utf-8?B?YXM0cjMvOStpZno2cXdjKzJJdi9aNVZHTEdFYXZ3NGlPUDYwQ2U0dkN1bHYw?=
 =?utf-8?B?bit0Y1h6MkpJVVFBSURpYTYwdExwNXlUY1ZacGlBNFFMN2NDYlJDOEZvRE1I?=
 =?utf-8?B?MmdYZFNVNTBlSHRWWVZzd3lxazZlSzlzUGtpdmd0NG5jYlVBRXplaUtpQkh5?=
 =?utf-8?B?THBMaUFoMjJNVjc4cHNaOGttbnZRTzNtalZSeWU5ZHp6YXJnOEQvMmQrRkNo?=
 =?utf-8?B?d0FvQVdsS1ViRmNkYytNV2Z3enBUVG5GRC9JR3BMN0hod3BsREZtcVFaYktL?=
 =?utf-8?B?R1o5MG1tU3pTSFVNZWJUMnNjTDlESVlqNDNkMGpyUXdwUTBVYUlXeXUyMjdI?=
 =?utf-8?Q?B+nH2EDbWjLm5ShP9s?=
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
	IcaQAgzei1WeQJ79/0uH22EqWEKEmjCSDgplGJWxwz2oyyt2NGFQLbur8+NX3sHlQsUo9FVyVBoUwIa5L+c79Ikt07aUnt9MEsLMVEyXpXWiJIRZe41J6+DiOE8wEmAzkBsQkE6gZo12QR8K2HaW616P54z+qyofQvDgLp1P9DZmkvwe0+PDpgSW5PBEuVRdMbcqP+mgyW5SMwlvlv4PFib3nTIYgCkx7XhrMieA+VXnyebKl5ouzmnN/Qk277dx3MJ2+5gFpXpTC6rUtXX4dukk8cpHA1q9JvUtIMYWBmxJxu447aqSXWMksXEcXtjZrnFd+FQa51lcP/tmNhgrZA==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b0683f5a-61c4-4417-a50b-08df57d8e1f4
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 22:48:32.5181
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: U4kiHpAGOT+EDdmJk4d0Y0qqj4kJlbBi+Djs+gGdpgk/po3/t+U431lKQNL/IHX7Puu3GMcQqjsC7bwh2+qy1w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR20MB408312
X-MDID: 1797029314-fAGRyIoy821S
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797029314;fAGRyIoy821S;<arouhi@sitime.com>;8c54d860f1f8c5220b7e0e2570bb05cf
X-PPE-TRUSTED: V=1;DIR=OUT;

T24gV2VkLCAwMiBEZWMgMjAyNiAyMzo1Mjo1OCArMDAwMCwgc2FzaGlrby1ib3RAa2VybmVsLm9y
ZyB3cm90ZToKCj4gPiArCQljaGFuLT5jZmdfa25vd24gfD0gQklUKHNyYyk7Cj4gPiArCX0KPiA+
ICsKPiA+ICsJbWVtY3B5KGNoYW4tPnNlZW5fc3Jjcywgc3Jjcywgc2l6ZW9mKGNoYW4tPnNlZW5f
c3JjcykpOwo+ID4gKwljaGFuLT5zZWVuX3ZhbGlkID0gdHJ1ZTsKPiA+ICt9Cj4KPiBbU2V2ZXJp
dHk6IE1lZGl1bV0KPiBEb2VzIHNpdDk1MzF4X3ByaW9fY2ZnX3NlZWQoKSBsZWF2ZSBzdGFsZSBl
bnRyaWVzIGluIGNoYW4tPmNmZ19wcmlvW10gd2hlbgo+IGEgbW9kaWZpZWQgaGFyZHdhcmUgdGFi
bGUgaXMgcmVsb2FkZWQ/Cj4KPiBUaGUgaW5pdGlhbCBjYWxsIGF0IHByb2JlIHNldHMgZXZlcnkg
Yml0IGluIGNoYW4tPmNmZ19rbm93bi4gIElmCj4gc2l0OTUzMXhfY2hhbl9zdGF0ZV9mZXRjaCgp
IGxhdGVyIGNhbGxzIHNpdDk1MzF4X3ByaW9fY2ZnX3NlZWQoKSBiZWNhdXNlCj4gdGhlIGhhcmR3
YXJlIHByaW9yaXR5IHRhYmxlIGNoYW5nZWQgb3ZlciBzdXNwZW5kL3Jlc3VtZSBvciBvdXRzaWRl
IHRoZQo+IGRyaXZlciwgdGhlIHNlY29uZCBsb29wIGNoZWNrcyBjaGFuLT5jZmdfa25vd24gaW5z
dGVhZCBvZiBzZWVkZWQgYW5kIHNraXBzCj4gZXZlcnkgc291cmNlIGFic2VudCBmcm9tIHRoZSBu
ZXcgdGFibGUuICBTZXR0aW5nIHN1Y2ggYSBwaW4gdG8KPiBEUExMX1BJTl9TVEFURV9TRUxFQ1RB
QkxFIHdpbGwgdGhlbiBpbnNlcnQgaXQgYXQgaXRzIG9sZCBjaGFuLT5jZmdfcHJpb1tzcmNdCj4g
c2xvdCByYXRoZXIgdGhhbiBTSVQ5NTMxWF9QUklPX01BWF9TTE9UUyAtIDEuCgpUaGUgcmVwb3J0
ZWQgcHJpb3JpdGllcyBkbyBub3QgY2hhbmdlOiBwcmlvX2dldCByZXBvcnRzIHRoZSBzYW1lCmNm
Z19wcmlvLiBXaGVuIHRoZSB0YWJsZSBpcyBzZWVkZWQgYWdhaW4sIHRoZSBzb3VyY2VzIGl0IGxp
c3RzIGdldCB0aGVpcgplbnRyaWVzIHJlbG9hZGVkIGFuZCB0aGUgb3RoZXJzIGtlZXAgdGhlaXJz
OyB2MTggZG9jdW1lbnRzIHRoYXQgYXQgdGhlCmZpZWxkLgoKPiA+ICsJCW1hbnVhbF9yZWYgPSBj
aGFuLT5tYW51YWxfcmVmOwo+ID4gIAo+ID4gIHJlY29yZDoKPiA+ICAJY2hhbi0+bWFudWFsX2lu
cHV0ID0gbWFudWFsX2lucHV0Owo+ID4gKwljaGFuLT5tYW51YWxfYW55ID0gbWFudWFsX2FueTsK
PiA+ICsJY2hhbi0+bWFudWFsX3JlZiA9IG1hbnVhbF9yZWY7Cj4KPiBbU2V2ZXJpdHk6IE1lZGl1
bV0KPiBXaGVuIGJvdGggU0lUOTUzMVhfTUFOX0lOX1NFTF9GUk9NX1JFRyBhbmQgU0lUOTUzMVhf
TUFOX0lOX1NFTF9JTkRJUkVDVCBhcmUKPiBzZXQsIGRvZXMgc2l0OTUzMXhfY2hhbl9zZWxlY3Rf
ZmV0Y2goKSBwb3B1bGF0ZSBtYW51YWxfcmVmIGZyb20gdGhlIGxvdwo+IG5pYmJsZSBpbnN0ZWFk
IG9mIGxlYXZpbmcgaXQgYXMgU0lUOTUzMVhfUkVGX0lOVkFMSUQ/Cj4KPiBBdCBwcm9iZSwgY2hh
bi0+bWFudWFsX2lucHV0IGFuZCBjaGFuLT5tYW51YWxfYW55IGFyZSBmYWxzZSwgc28gdGhlCj4g
ZmFsbGJhY2sgdG8gY2hhbi0+bWFudWFsX3JlZiBkb2VzIG5vdCBvdmVyd3JpdGUgdGhlIGRlY29k
ZWQgdmFsdWUuICBJZiB0aGUKPiBQTEwgaXMgdW5sb2NrZWQgb3IgaW4gaG9sZG92ZXIsIHNpdDk1
MzF4X2RwbGxfc2VsZWN0aW9uX3N0YXRlX2dldCgpIHdpbGwKPiByZXBvcnQgdGhhdCBwaW4gYXMg
RFBMTF9QSU5fU1RBVEVfQ09OTkVDVEVEIGV2ZW4gdGhvdWdoIGluZGlyZWN0IHNlbGVjdGlvbgo+
IGlzIGFjdGl2ZSBhbmQgdGhlIHNlbGVjdGVkIGlucHV0IGlzIHVua25vd24uCgpZZXMsIHRoZSBz
YW1lIGlzc3VlIGFzIHRoZSBuZXRkZXYgYm90J3MgZmluZGluZyBvbiB0aGlzIHBhdGNoLiBJbiB2
MTgKdGhlIHJlZ2lzdGVyIGNob2ljZSBpcyBkZWNvZGVkIG9ubHkgd2hlbiB0aGUgUExMIHRha2Vz
IGl0cyByZWZlcmVuY2UKZnJvbSB0aGUgcmVnaXN0ZXIuIE9uIHRoZSBpbmRpcmVjdCBjaG9pY2Ug
b3IgdGhlIHNlbGVjdCBwaW5zIGl0IGlzIG5vdApyZWFkLCBhbmQgdGhlIFBMTCBrZWVwcyB0aGUg
aW5wdXQgaXQgbGFzdCB0cmFja2VkLgo=
