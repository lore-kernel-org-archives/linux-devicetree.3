Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634590;
	b=rA1Tk1bmHsvJHe24KPXQiv+AZm3GmpfWN+SCnV2dl5kPb4WdUcvIGYm7kvQZthqTO6AX
	 g3fJ8ORcKEFFZhpboXnji1V/bWVzUo9bLtWEZ+H6D5zXStVn0vpJOVBCovDb215ghf/II
	 iM721TYC21w8QnFjl9G/UZW8e2rwufABlawRjfVmQIR6uMfwYUNGDdtQEKs6IPltlOOq1
	 0U+hE/EMwV1xoySUEgU8h5snvtHQs9sIZj7VKOsLYlJDixuj4ufU8vHGXt/7sHMAkj0BW
	 LcDG6/9YJ5ZZlXXUZyBsVFa6CouKxzRg42OhHMIu9u57XzN5SsQuVZIIKBQJbrn52VQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634590;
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
	bh=+2GZzBIUwGt1pYI1UvMRNUtEfx++mN833wfZ0mHmf9o=;
	b=RjaqREzjjd7nMyrBoJzglVeVW1L4Zd2vUSjS7kUdLkvmonVkXwcr/M1Ed8WaF+L69g4Y
	 PV+xrpVGunVSGwf2kpW0zGYg1xei+EqUFjkgoPsmESk/NOxreIYeT6mBMTrmSmrg8K0uN
	 BppYBrSLfzC/OjC6wXf2pJ+T1h2lx03JzSyZe10TywV6Ukp9c23nhzj3qeQcRIr5bPkVm
	 5hvJy27uOZO5ymVSLJvZnlWSiWohrpf2NSKe3KcwLoGb/cv32QInNT92YzIZLU4XUts8v
	 e2Yypi3DmRRqoPthBQZTMIIOyteC7f3NYfegNeL/7EuzHltwe3wj+e5SKPk5ms5wMkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=h8FQHx1Z;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=ei5hSpRv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D34606A33A
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 22:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6D34606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=h8FQHx1Z;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=ei5hSpRv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=+2GZzBIUwGt1pYI1UvMRNUtEfx++mN833wfZ0mHmf9o=;
 b=h8FQHx1ZQh43Ukn+JVuTEKkPatI2y7khiofMxFRNvR6pZa/sGBr7xT9m0iCE3iKWhLdEOU5Pj6UGEZETewSDD6Sr3ToxfjX04tqQ0ptfezacihm3JNC+ZrBNk40LRMYuIZlbbqpgyeCC1tujUT/+Fcq3k05ZVTwRYGNpuiA/TZvTS+BIQbzA26I0W+ro5L4wkYnEfMYJGKhSDhQsf+PGT6Wm7BPOCZQdDer4suuwIhHqMfz5j7+rb2gCTlplyp9Hbd7cCmUj0dv/h1DXILpt8hVyPEUviVTEPM71khhmdjmHuHSqwlVyeonkZWW2b5XTdzp55GWg7ppPqSghdKGK3w==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11022113.outbound.protection.outlook.com [52.101.43.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 27450A80069;
	Fri, 18 Dec 2026 22:56:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rOi/ctbHldMurPkRo+PbGWG9wgsIkEP3qCUHfQxyR/LIOuP98s5MNs1Pjzh2olSsvfHBzrAWSFfNMttF8qE3es4nX9ySXp7er5HmA9TCmIGNTYfnJbm9ZGKCFwYWkYoroVQ5AkP7KNCQTufcgT27+Mz3DZkD1WKmeDpolu36UU8oDQedxahb2KT82bdT9X1CQFBFMca1+DGL8WDvTscWwBMbfHxn7n0CtcobRSo+vZMhGhV7qg26JXuysvGCPkgUmIquK6UTstdGh+HoT9NYC73W0+LaD10Dhg4PbxNTNUGRqP0/5RjXExicR8fkuYKHcLKFTAN919Mu29Ktsb/d1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+2GZzBIUwGt1pYI1UvMRNUtEfx++mN833wfZ0mHmf9o=;
 b=RgW2MgoRn87n60zJ1hdym5p8QK4tjF2DuGDGokpmSmZm0Xc1eXyGaS11wXHW9OhI/ccze9Lrny2L+rk5SB2X/rpVsd0ojWIBLrsA1dYpCtBrXf1ZAELOHTknMI1ucBNf/XO8BAhaB4AvA3SmB3zbzQMuUNKfvwHDh/LqL2djRQZL2v/5QLx6rshb3iSo0f1edE4g1iUWhqzk7bAzpaUTaSsgGK7W9oWW5cOscg7C24OUmGaNEHqMVNauurXQ0V+xjuAmNBwoiFLUg02OsTf1uOJeEhsmn7a8i6NC5qD5eavJEPcqyW+hPtBzKIOlJIwHme+p3qbsWM1rWJDxDBj48g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+2GZzBIUwGt1pYI1UvMRNUtEfx++mN833wfZ0mHmf9o=;
 b=ei5hSpRv3Fvk/ig12QpKouQwmvea/dyJJ/1qtbtytv5mxUSAPAzT3shcYirlhG0TdsNUUcWa5P6HSyjW2qqF2osvjCfxrU+rmU/Yi/UDnWSL31vrfRcLdzvEIbrOtffabbOB+pxkoUKF7d04DOsEbq8euvMWzRTX7mVhQHCnAKGfzqwR7b/5u+gxiNqfj2KSHkVaBkFpMP+yqZij30o3WOKC6QHLs+Dsz7jHlXldVZ4/bXfJx0tYOakx1BkMijztuaameCmJr6ZbuL83YHvcUZ2rrJQL6vMutgJiX2BO2D1SXNrxyqGtJCooLfnnfXWtv00jVEAkBt9R7wsGr3QqgQ==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by LV3PR20MB6848.namprd20.prod.outlook.com
 (2603:10b6:408:20d::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:56:26 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:56:26 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>
Subject: Re: [PATCH net-next v18 10/13] dpll: sit9531x: implement output pin
 state on a DPLL
Thread-Topic: [PATCH net-next v18 10/13] dpll: sit9531x: implement output pin
 state on a DPLL
Thread-Index: AQHdicHIlfcpyLLHmUezEP0t/ALle7daAoQAgAlv+AA=
Date: Fri, 18 Dec 2026 22:56:26 +0000
Message-ID: <20261218225623.61752-5-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-11-arouhi@sitime.com> <sashiko-outbox-266103@kernel.org>
In-Reply-To: <sashiko-outbox-266103@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|LV3PR20MB6848:EE_
x-ms-office365-filtering-correlation-id: 84ac5498-ce99-4486-e63b-08df5d5a255e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|10070799003|376014|18002099003|22082099003|38070700021|10067099003|261022075727099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|261102123227099003|261009223027099003|6133799003|56012099006|4143699003|3023799007;
x-microsoft-antispam-message-info:
 KKcjO09o00fch5muoSNK9SF1zHjcp4HqnSq2dpL18AJBGg6wPlgPVTlEgX2uJGh5I4m3SHnHCwycQaHbUszwZ3EMgP49FeFo4XHgbTMgisDHhhRqcfY+vikwKzb3Iuq/XhJwBqQzMOdWY+v0d/GyX/WX365s2nMqUO/BbS8tSm0z7RO0X0gZFiGJlL0rxMgFT95dqmiYI52ElTl48zug5p/9M0gBNCnCVCgTICy0tPUOYS3odQyuQb/eCTd3IcbNQ+UyQkZmutbI7tBG4nCzdBPLYuosgbPTZzH4H5aGujHKGLas+3X525VgCDAkzabMgWPqVPzn6Q1qYyu3NMfE8yfdlPlooeqUPvI3EinYU1cLPi/e+LIxVaQLGQyhUmkA8T5t1PdcpoXw0ozupJFFlQXTBXmUrxMHetmB58WotrT9wOBosJOU9Cp8au1b5WY9lRt0QAhO5AymH5dqUxE+XXanCaCgIkNcEAb2yvx3YJWGe29UUwr4wGgpRYUfilAYyA1wz9KmAdQ57TaGjC1z2sNb0OUbe6Ocy2CxI/w91oHKeMS8WXkrpCPeLDQoXnBpfP1uZ8xih2jJe7bd3y8lAphYZu4Ldwf8yN7sANZ4QaFbqg3twyj7yiaHlhkqmTS501QCUv99Q5WleKC/9Gxdoh1YsIl7ebK8J/PhZziFX4a6mxwe/0D1p8syMhuc5IpvFn0DjU774opVqTAlucqioK6voclALbKeZEXWrYhpxO0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?qliGwSCWNvrGeXjxsyHOZL93Hn84mMH0h1ylVZGXqEUT5bY/yV40yDmOrD?=
 =?iso-8859-1?Q?PvQCV/mOpFUUaw34u5AM5crqZKBagj1D+OHV9pIrrhvo9lxsU8MKBjVn8V?=
 =?iso-8859-1?Q?bPFOveV+DidKf8dh7BBQIz7bOy89X6TieLvYt90QSL2LvX5mWPP/M/5ZsO?=
 =?iso-8859-1?Q?NzgGW/+nR1pY977YLa1/LeifAVGdYQ4xgy/678fNmBOLXUzqf+VtFkskFk?=
 =?iso-8859-1?Q?ddWxXfs3EEHpZtMwNWDzwQ1mR7KKOdI96y2EZ78OI0WdQjMgbtbx+9o960?=
 =?iso-8859-1?Q?v8E386lsKbLpibvKZqiZsMNKg826axlE4vnb9JQccICWQvXVKMAcXTBi/Y?=
 =?iso-8859-1?Q?yxS4YjmtyGvZwUhZ1fTAzTOTU0B4AX2Io8kdlxipsWjpwfyqCqKEonatMH?=
 =?iso-8859-1?Q?kI9pvwjoq8sg5LpIYutqtdYoBxu3mDHljNrENrBw5+au7OLczXcn0Oe5J1?=
 =?iso-8859-1?Q?+gbJ6MXFBQGvBSzLVcxrCjsSsa/WBDx8qZ/aFPwfVEvSryYPj3KXgq9eCv?=
 =?iso-8859-1?Q?39YbCxF4xJQGe4/Y0X3o6maKmz8mSNyYBvsTv96Kw81isQR8kFtJTPHGOt?=
 =?iso-8859-1?Q?ZXcHWgpZ5JzFFEnsL7so9Lp5OZl6Oks89nn8c9kClq5e1d0m9El2KSljJq?=
 =?iso-8859-1?Q?GZ2R0CTh2vxNnEVYTRp1yphJTCoHmqoqFmR32w9jfkm66/rSO//NqGB2X5?=
 =?iso-8859-1?Q?UbMDCfDADl2f0BdpAxeroXBPxwXmMM6WQuXKEaDU4ES8qluFwXc5YPXUtZ?=
 =?iso-8859-1?Q?SjcaJc5WzgTRmthKRsN1qwy3HzNr+A1DHFn9q/AUyi/aGDSMUNPN6oRX4s?=
 =?iso-8859-1?Q?0Klf5fQ3urLatsBR+hw7RCinlRVZCXEkZ6O+Sq0v4IC+nYLPkhq4Lfppo5?=
 =?iso-8859-1?Q?dUvknDui4Bxdwcy8aMpTNIaSN50hIWCbPUWnyXA2uy6stbzzu7Fvlqu7Hi?=
 =?iso-8859-1?Q?8fUr6BzVaoBShHRjW7Jsl62qXP4bOVIL7sqW4Rh0U0sUHX4YpGC04flH0N?=
 =?iso-8859-1?Q?Ul+oMTq/623/Cveshp86yJ/VbNn0sZIy1EJK7bKR7u2iHauHFpRKFQZv4P?=
 =?iso-8859-1?Q?2hkbtGoyeICmDZUB363V94RUHhG2lasnyS1l0rWAO0I/dKcqRgIqxJeJQV?=
 =?iso-8859-1?Q?PoE1q0mN5jr2hnA8GEOT4JeE8LRlrR6WYhhlfMV9JhLLU/CD3AjdemsKpI?=
 =?iso-8859-1?Q?Tg9IJ71tuU58OE2arBcmB9T24lxCYeyE+lRyibDABhp/UJCTAKMjwaxHwr?=
 =?iso-8859-1?Q?6ayFPJwgRcqqRhfZkkkKDotHC4ZWiTmJ4QtLUNswCMtXjNFhZbvfGO3gjg?=
 =?iso-8859-1?Q?OP6+OGZUrGEbj60D0ewDSCbh9iIUpLsXCPQizwfa3bR5N1/lOiJ5IB3e9B?=
 =?iso-8859-1?Q?NPXdAxTwOHrQJT3IeUX5SuuwSZtV+CsjHVstvt8PDZwjVWAdDjEjd+TjyT?=
 =?iso-8859-1?Q?xUbyWkZsJGqBoadLzSlIdxXBMC7nDFesRDVfrS27ubhVihGOmxeqvxDfBb?=
 =?iso-8859-1?Q?ac9O3h6jwiVyZ1ZYOPFQU1BFsLqyrFtXhSh9nG1YCc13LplbGTmWwqW0vS?=
 =?iso-8859-1?Q?RcHIgfKmKlHd04c1IFPIBgcJ6M5ZRAw6JRnM90C6/yvwwEKIAEfdvG1P4K?=
 =?iso-8859-1?Q?m6WYsl4tQBUR+scTsnnpcpTr38noL5pDSDwdChqloIUNOfoIt4BhzCdaWO?=
 =?iso-8859-1?Q?HionMEdt+ESl0MZG82i8ADyq+4S9o1XjjAKf9o3IR7PgJR0PcxtYeQwVC8?=
 =?iso-8859-1?Q?mbE2CYoHVNOFJmOJBJRQgO1dMFOehiXR8Gr5SwcnezVqOZa2LQNAjImSnW?=
 =?iso-8859-1?Q?8DFDXGWx6w=3D=3D?=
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
	XHzMvmCCMeai7lgY9fOrKhCSFotCsRKF4tISHK0Y9Uoz73ek4pl1BESajKRplYm2fcooVBNa8tyaiwaV/UGVyciAMift7R8htRqz4Wz4xYD9Hkoej+ng5WKgHxZEJhRMnhPbNuiNAlcwVo4AxJlnks7ili6lnxh+QS0eyuAo0vG35EZDLiVmPwVuAwljmJslhadEScUwloM1JQ5ihl1/IP+3QwjX5arO1/7sLtRx49RVv/KG+iQDoPMUG2QgQG1JEYpw9cXKpsV6FhxeJTkmv79eNo0RLDbu7mhyrOHehZYWOrdEX1hiOtji49U/yN3YB6egTVbEAxmU/tbXLc9w6A==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 84ac5498-ce99-4486-e63b-08df5d5a255e
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:56:26.4730
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FzrLy9NlMsONMG69JWlmQekEowP7dD63yHeYPU/6k3OwCQ98xSZwvGviRu8k0PNF7one3msQwBUeEFKxSjvygA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR20MB6848
X-MDID: 1797634588-LQZIdnESELbK
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634588;LQZIdnESELbK;<arouhi@sitime.com>;8c54d860f1f8c5220b7e0e2570bb05cf
X-PPE-TRUSTED: V=1;DIR=OUT;

On Sat, 12 Dec 2026 22:49:16 +0000, sashiko-bot@kernel.org wrote:=0A=
=0A=
> > +	sitdev->out[out_idx].enabled =3D !muted;=0A=
> > +	sitdev->out[out_idx].part_muted =3D part;=0A=
> > +	sitdev->out[out_idx].state_stale =3D false;=0A=
> > +=0A=
> > +	return 0;=0A=
> > +}=0A=
>=0A=
> [Severity: Medium]=0A=
> Should sit9531x_output_state_refresh(), sit9531x_output_disable(), and=0A=
> sit9531x_output_enable() check out->routed before updating out->enabled o=
r=0A=
> writing Hi-Z registers?=0A=
>=0A=
> When an output becomes unrouted across suspend/resume,=0A=
> sit9531x_out_state_fetch() clears out->routed and out->enabled while the=
=0A=
> pin remains registered on its original DPLL.  If the slot's Hi-Z force=0A=
> bits are clear, a subsequent state_on_dpll_set() (or state_on_dpll_get()=
=0A=
> while state_stale is set) calls sit9531x_output_state_refresh(), flips=0A=
> out->enabled back to true, allows Hi-Z writes on an unrouted slot, and=0A=
> reports the unrouted pin as DPLL_PIN_STATE_CONNECTED.=0A=
=0A=
Fixed in v19: an output routed to no PLL reads DISCONNECTED in every=0A=
path, and a connect on it is refused.=0A=
=0A=
> > +		return false;=0A=
> >  =0A=
> > -	return sit9531x_input_pin_is_registrable(sitdev, index);=0A=
> > +	return sitdev->out[index].pll_idx =3D=3D sitdpll->id &&=0A=
> > +	       sitdev->out[index].routed;=0A=
> >  }=0A=
>=0A=
> [Severity: Medium]=0A=
> Now that up to 12 output pins are registered per chip, can=0A=
> sit9531x_dpll_output_pin_frequency_get() stall the global dpll_lock acros=
s=0A=
> hundreds of synchronous I2C transfers during DPLL_CMD_PIN_GET dumps?=0A=
>=0A=
> dpll_nl_pin_get_dumpit() holds dpll_lock across every pin and calls=0A=
> sit9531x_dpll_output_pin_frequency_get() -> sit9531x_output_freq_get().=
=0A=
> With REGCACHE_NONE, each call switches pages three times and reads 15=0A=
> registers (18 I2C transfers per output pin, up to 216 per SiT95316 chip),=
=0A=
> stalling every DPLL device in the system as well as the driver's own=0A=
> periodic work and IRQ thread.=0A=
>=0A=
> Since struct sit9531x_out already caches freq, serving out->freq unless a=
=0A=
> stale flag is set (like state_stale in=0A=
> sit9531x_dpll_output_pin_state_on_dpll_get()) would avoid bus I/O under=
=0A=
> dpll_lock.=0A=
=0A=
Fixed in v19: the rate is served from a cache, read again after resume=0A=
or a failed read.=0A=
=0A=
> > +		if (moved && dpll_pin && __dpll_pin_change_ntf(dpll_pin)) {=0A=
> > +			mutex_lock(&sitdev->multiop_lock);=0A=
> > +			sitdev->out[dpin->id].ntf_pending =3D true;=0A=
> > +			mutex_unlock(&sitdev->multiop_lock);=0A=
> > +		}=0A=
> > +	}=0A=
>=0A=
> [Severity: Medium]=0A=
> Can treating -ENODATA from sit9531x_output_freq_get() as moved =3D true e=
mit=0A=
> a spurious DPLL_CMD_PIN_CHANGE_NTF notification?=0A=
>=0A=
> For an output pin whose divider or PLL VCO is unresolved (which probe=0A=
> permits, leaving out->freq =3D=3D 0), a rejected frequency set fails befo=
re=0A=
> touching hardware and sit9531x_output_freq_get() returns -ENODATA.=0A=
> Treating -ENODATA as hz =3D 0 (matching sit9531x_dpll_output_pin_frequenc=
y_get())=0A=
> instead of an I2C failure would avoid notifying when the reported=0A=
> frequency stayed at 0 Hz.=0A=
=0A=
Fixed in v19: an unreadable rate counts as 0 Hz, as the getter reports=0A=
it.=0A=
