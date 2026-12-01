Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169121;
	b=Wnrt0RwEslaYWDr1uRew3IDNg2vSEzR9qRlBmYzoOvDDLVpGsDinVc60j4MaChZP2Y/b
	 8SdiV/LDteVLNZTws0HJrTHNUnF+J46ky6TsXONvbj1y4eXjXh8FObZrFxtu6lSZyOa1O
	 +JS3r+mW0tFhgWAde/chWjQDRhZ89xypxcAMiC75mpB/ua8zEU2Pd+8Nm/fYdxPTFpId0
	 oMFvfiQh2mjCBfNyXABNA1L6LwZL0AeNxfo1zZuvifITZVSTkk8/S2WNvVfeFvaBJ1Fc1
	 Pae8X/P+ajDMlHd+cRZ17lQPG0WoAQidX8O7mBm3eMCVtTyxih2q7vN9csLskerbaYw==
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
	bh=wvoAfUjbD5mfZHCBxs8lp7a9BQZygLVnxuCudCobIog=;
	b=RB99ue1M3ob1onryByolUKeeR5wk073gmfVPz3TQPFZ1AWaKjRM+V0X2DWtMWYg2P4Ef
	 s0loWYwOzHoFgwJY2tmibLoEP6RTLa6c2wIyhOd46ARYNDRg2o+8RvJNXx1Bhcl9zGv5x
	 /+pw89BBDFRqGUqCiYbxp4SWwedkpRmP1o3NhumAiw/3kCUaz2uR/YZXP8er3lOz4caaM
	 R8saoR5DwuTe7Y1RduHtzwLdhs40XTJXTytuWq5xjMk7v5owFonRR4NW7fcI/Nv/kGTsc
	 6oAd3qjSnc7Bx5H4Il9JHnpwlI6U2832TtGzgsVyKsx4xe45PsjxIAIQ9f0dSk8wGag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b="Q1mMq/sf";
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=W1dFuvFw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C46606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 23:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60C46606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=Q1mMq/sf;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=W1dFuvFw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=wvoAfUjbD5mfZHCBxs8lp7a9BQZygLVnxuCudCobIog=;
 b=Q1mMq/sfF2wf+h015n5UPk1Wc9Ekh3HBjzqG0td/b0PC18ieP25ote55vxH3O5TDxzxPUXdonj7faWG8x0gM8jpX5746tRJEs8AQK7Jd0/a14hd6b3xLWYCT82G3MWGOAWUKApeD5RfoliQj3o/00XMvCGNNjoZenYUMYJe05c0bwNRQa7BlBYnur/06gL/bqse0dl1C566z5d5d/WSsD2QBZYfrFO/qPz5XygxzARK1gkB8Q5KGpV+Go3z05E2Fjeipoct28c3+O0GDOue27eBJEzsMm4P6onnQ6zpf5OxXmaKPujNRR1WQ78/2YTyDjjbelKSuhlg2fl+F1CoKxQ==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11020128.outbound.protection.outlook.com [52.101.201.128])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 0D17F1C006E;
	Tue,  1 Dec 2026 23:51:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fH+TFSlwtQVdzpFIJ/4YvY3sh/bmeMidHCj8G7uQA5ACml8/PeYIgXcfMNPBebVPizCPHAeHwpoWy5sXrhvHY0VTMTpDMurhM+16BC+YB6gLanGnB9iSPKcn8wuMp5ziV9V3M61TShNykuWG26/bXw1C+oPyrUtaT+ZqGJuFknRKkPdK2XoorysZcK9o2sByfRMJmAkzTzvYT1Seoq9E3VG0jcoxXZtqrrgOJAvzX+KokYly9omYUiVcCn9HBc5nKTtPLyJkb0X+YgS30NAzpGj75z8vEyEIvtdpMqEYs41ZU8E37C/dUaLOWXqY5Omf3s8b1LjAJ8BvJdz4CfyN7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wvoAfUjbD5mfZHCBxs8lp7a9BQZygLVnxuCudCobIog=;
 b=ejVoTQj3hrTmhQTo3TfgBZkyB4+3ztNoMrFXhVGDfb3yDcIDsrGuzKdZ2QLrnTna567If+wRQ7zFMjvHmYUUAgvTCq8HDEdpJJqbR2egHD5u+gEvrsC9c6W6b3NdKMbLLrMusGqeoBerRRi7ucMT7drZLQxoq5rMPQ8lZBgwGvzhHYeJsZ2H5K+n6JhkEyDXCfvpZ8LCUwP5EzUBaDXx9v91HHmGvqEmXtW6DVcoUBJnLTD2l0qd/aEGlgPZUxGsLGEfZM9X1tJSll5GW+p2h4T/Dm4HlX0ot0fm7FqClWgj3Bcts1nod1Hxrr5ITM3eh6lAwcKFXPgvZzKLU3z3SQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wvoAfUjbD5mfZHCBxs8lp7a9BQZygLVnxuCudCobIog=;
 b=W1dFuvFwf9yeU6Es+xWxmfrbnemxPqoTrUKK43MnuwfGQagnmml05JBcyGcjpoRKmkyTFkVjvyAAPJQZqkJWMWgTykYCInLuI4B2yPTEDT1+LgcORM3ihce8MF2tf2SiNl72/fyn4S/f6XH1rpX4m/TSOLqKH7ysxwxCNIcPOFIYS6/NEho5hUcLrH5+DbFLMEY/ahiDHKgWIUsd8xkWITXpFN7WKCjoNmKohJ9BBCnEdJqWSATnYc/QjSwHR/qM4BZ+IMstti19zhEN6zR5jxqNXzkYZTbBqiIXmh1oJmgqC1zJZkO3cvGdDd5bUHcvDQNqF8P7ttNyIQkxqEa6wA==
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
Subject: Re: [PATCH net-next v16 07/13] dpll: sit9531x: implement input pin
 state on a DPLL
Thread-Topic: [PATCH net-next v16 07/13] dpll: sit9531x: implement input pin
 state on a DPLL
Thread-Index: AQHdeHlrFhdWdlAIf0GaWdGO6gGWHbc3lF8AgBFYhwA=
Date: Tue, 1 Dec 2026 23:51:51 +0000
Message-ID: <20261201235150.96443-3-arouhi@sitime.com>
References: <20261119225752.41846-1-arouhi@sitime.com>
 <20261119225752.41846-8-arouhi@sitime.com> <sashiko-outbox-226323@kernel.org>
In-Reply-To: <sashiko-outbox-226323@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|SJ2PR20MB6330:EE_
x-ms-office365-filtering-correlation-id: cc624d72-368a-463b-d380-08df50061283
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|38070700021|10067099003|56012099006|5023799004|261022075727099003|261026121527099003|261021135927099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|22082099003|18002099003|6133799003|4143699003;
x-microsoft-antispam-message-info:
 WpbIZzh9kdorUEGwarc5QA5VTPcSERN7h8omOWOSfb3N9Wv7Qh1QRXHLqvGxu3E7+7sOV5Etfcc1t1w5hoJP9UBATSSG5Fu7y8D+mlgYhgn8M3qEK9g0A0Il2Zp4z04TU3gyvb9lsr61SN+OxJ+4bfZ6LwgKvVrbvYf1C9jJRx3SYCRvF2gvmDg4ByK4nA6X0b7FUjkg8OqY/JAYduE3n0BjXNC7PHI1XzKMgbVLhyHOB2V0XFKagWFw69C/aL7br2hswYCMDvJfgi2CM2ei0eO4wMxpnAokQQFYGCTldgh6/0qVdXHteb29WYll5QG3s6oWW+c/sFdbAB6tvrLIOlR9uq508TQUppbwYSpKuvFyrgohgCTITnhabsRxwnCoBv7b0+voUXY4xNerPv87KYzWklD4cMBrQzoLfirH88ggF7r7gTCiEezxtGT5VbA0sT2RGbcVPCZxjhI0NsqSh6a9PelyRha3/O91o8J1MkGUWum+iqlv/hSxMczGud3WkuXYFmVy/5z5VXlniYhwioaZ8zXlDLvFKGSl+qq0tpI/3wddVQ/ljR3qQJUnevoGNJf8EO67zpVLROtFTw0Y+puWOLLtZE++lYZjTfVQV/37K1M5ZmfoZPNegdBznUkFGpwuM+grUtnXxXK47QX/geO+Ro/N6e4kz05EncADtzV2qs4IhEwVaW/ubiNl5eqoLp5HU7N0jXetu9Lc+Qf0YysZ0ZV+fCMue/eNdBLUPnc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(5023799004)(261022075727099003)(261026121527099003)(261021135927099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(6133799003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?7usgvDAhRt4j4xG0eBLmDqnjeqNTsxjqCMm9BOSNfe1m43vmY+LjltJ2cy?=
 =?iso-8859-1?Q?rTZP2tQYmCG+DoYLXNvLJHG7H4GHGDqu5t+oE5KE3ghmA/R3E/qrmIbqMA?=
 =?iso-8859-1?Q?6PLrOw+Tkl0a4nURzGe2ZE7SRifGEImuJ7mjz020rlxQO7OW0RJtp37M33?=
 =?iso-8859-1?Q?pcRkvMvcWRALuY4RCCF5TvQgDluYEuFxETgmMZWmQaPXhLKpc/lhk6Jm0G?=
 =?iso-8859-1?Q?TDoB12eVoVMqmkWW+iCDkfn9XrJi7hamMoezRTP6wmwN+lvtZ8n7iYsvfp?=
 =?iso-8859-1?Q?/qoHoFsyit4+1aAgp7wSBnglOkPZu6leLviXvrqlnA12Jn7+XneArdMBr8?=
 =?iso-8859-1?Q?QkSZRh7e+Nt6BYkiOkTTyCAAzi4fWNmysNQfNJUlHoEluQdVPcaeNe9SWq?=
 =?iso-8859-1?Q?vhaWYcqQ9lhNPvY1/m/rwaTe2NO8cFaZo+6FU7wwVuakvHdbwC7v9STdeW?=
 =?iso-8859-1?Q?Pw7R+7Q+B9kEI11G8jDlaSt3dN4JUTPZr4SB8xDVLEDckOZlyY14JJBY2e?=
 =?iso-8859-1?Q?tCNNuPsgnSeEnGPEKAR7V0A7T6PPw8qZ2g/ngJlphQiOk6sLtO+rJheUwH?=
 =?iso-8859-1?Q?f8zjw6P83aPvtPcrD5Pm/PBZCdrkFP/QMEu0rq+MM5+9ROC7IXasAWy6bf?=
 =?iso-8859-1?Q?PIYAeAljIj/PhQniSbQJSEDeptpsMLRjEGJMYCcGETNeuzRlJGXTd1YrPU?=
 =?iso-8859-1?Q?u1eZ1AcoCMij7m/PqEziegcxYbZfQl0U1+xiSPh2SvTkz25cFkqCZKlfvH?=
 =?iso-8859-1?Q?J6C6TxIoJ/UqyMhPiT5R0FWyOp49TSr4TuwqFgM59gJ0fILLCCfAUwIMin?=
 =?iso-8859-1?Q?ft4H2yRwbheBoONC48lc+djg/Cltj6FlviAsrswbgEkw5kpvHi11rBtU53?=
 =?iso-8859-1?Q?gh/aI69auWL81Zuh1usR+NxAE07vygfYZZHw+F8a4Mi9tAyEVT9RHV8Pap?=
 =?iso-8859-1?Q?lW4H0VVuIgeZsrogJYRIKKpleBm5nMDozpt1GclaUFrCkkf20p26H7ROfw?=
 =?iso-8859-1?Q?yRcsrxnZGfCZAKnw2CeHm8qDVvLgI0Tp3vCAoHGEUuFzOaR3kh5PkTFzQa?=
 =?iso-8859-1?Q?dUZVeXJoCL9YPURWEtd0Y6WtirsE1nWqRlvbGLaq0wRst/Ia/VoMZ6PfEf?=
 =?iso-8859-1?Q?ZF8ibKP1vT4Hi7/8Rjo9fOwVWelSOQjzeadwPGMDa/RVaRTGGjT/ho2ZkR?=
 =?iso-8859-1?Q?EdkwKJo0HBUl1f3z810dtb2Su+Tr3JN7rLhD4imFXX1ehHS1Mp+OyO47EF?=
 =?iso-8859-1?Q?mb/G8Y8gGDyhBAmb0zFkqQQ/RkUy+CPehWMF+AZNLBXlTM0I6mqahq7Yqq?=
 =?iso-8859-1?Q?JBrBEk+GEddU0pwsHJ0LefpBQK/9Kif1xe4Virin2y1iOhu0WLt0nFnXMn?=
 =?iso-8859-1?Q?yHGrgovWw+DE99MedNGCTDKgH1DfaGCcw2NG4k9ZIPeZoFE6q+/FWd2n/g?=
 =?iso-8859-1?Q?jfnMNp39I8Pvo3jQPLyPQXm9dpY9kp1/5zpu7CrWtnvcAUcbT9MlSgDjNr?=
 =?iso-8859-1?Q?87Go4xw2DWJzwvkZr+PujI+P7gy51aoz9cmTjZH4gXP1KisIjHzDqYrhDt?=
 =?iso-8859-1?Q?TNmcKbyOnWK6fhxA9xNInkcSWE4l9AbabJ43FijnNJD0pBm28rW0t25pqu?=
 =?iso-8859-1?Q?eal9dHXo3CCfNSmYjikxxR6qkl+GMNliqtJmDgiJi2lvw3oDFDMpAqmckx?=
 =?iso-8859-1?Q?i/wGGF3Dn9icMQZX7AFCBZeC0a/nAuNb6UhJXTnZcAGVCNTR15x01MGJq0?=
 =?iso-8859-1?Q?dE/qXHt24tQJKXsR8VYDEnF2qMU51otTTgihCxsvfU0KDt?=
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
	OHnaXiwGTc0MKkZlwzd7AkbwrlNHAsClpoPZJvEl9gS6OUQ1+r82otKXDBhEZVWjNUqTAjLNR0GdfBmzEMRRJsyWY82L6uBbqkZ0aH8kgbjocq1kCLdf7HgcdtD0ZQlM+/b2fAOw4Oq6OjvT/OLkRETEnBMSrl9y7kh1SmpeEJlmflJM6lbsplIXcOe2pGsumhlgfeE8u1hVAR8iv/GkM6Y0IlqrQo5xjMKTQlyytE2KLyy2j9lSwuSJcZJgcTF2+n3s9RsqUT/IeVG9/NWBn9ZZ1Qv+knJdYJA6QfedwKjSVZsAT1OJUlOqCOsgZNwqhYOE1LRe7u9xrVhaY+srzw==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc624d72-368a-463b-d380-08df50061283
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:51:51.9854
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: c5ikd8xm30B2s6QgocG2pCavffousMRT1xkXc4ShDE6OD3pb0weQ/W34QNXRMrsMGXzSWyznBHsvXfpIQ1pwXA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR20MB6330
X-MDID: 1796169114-zxZ0NZGgBr61
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1796169114;zxZ0NZGgBr61;<arouhi@sitime.com>;8c54d860f1f8c5220b7e0e2570bb05cf
X-PPE-TRUSTED: V=1;DIR=OUT;

On Fri, 20 Nov 2026 22:58:30 +0000, sashiko-bot@kernel.org wrote:=0A=
=0A=
> > +	for (i =3D 0; i < SIT9531X_PRIO_MAX_SLOTS; i++)=0A=
> > +		if (sit9531x_prio_src_usable(srcs[i]))=0A=
> > +			return srcs[i];=0A=
> > +=0A=
> > +	return srcs[0];=0A=
> > +}=0A=
>=0A=
> [Severity: Medium]=0A=
> Can sit9531x_prio_activesel_pick() re-latch a lower-priority cur source=
=0A=
> instead of top when sit9531x_reselect() runs?=0A=
>=0A=
> sit9531x_reselect() calls sit9531x_prio_table_commit() with=0A=
> srcs =3D=3D chan->prio_srcs, so old and srcs point to the same array and=
=0A=
> top !=3D sit9531x_prio_top_live(sitdev, old) is always false (and during=
=0A=
> sit9531x_prio_table_apply(), sit9531x_prio_top_live(sitdev, old) also=0A=
> evaluates old against the newly fetched sitdev->ref[].los state rather th=
an=0A=
> chan->live_top).  If the previous active-selection nibble cur names a=0A=
> lower-priority source in srcs[] whose loss-of-signal bit is clear (such a=
s=0A=
> OCXO or an input with qual_fail), sit9531x_prio_activesel_pick() returns =
cur=0A=
> without checking whether the PLL is tracking it, and=0A=
> sit9531x_prio_table_commit() updates chan->live_top to top so subsequent=
=0A=
> polls never re-select top.=0A=
>=0A=
> In addition, cur is canonicalized with sit9531x_prio_src_canon(), whereas=
=0A=
> chan->prio_srcs[] holds uncanonicalized hardware nibbles from=0A=
> sit9531x_prio_mask_build(), so srcs[i] =3D=3D cur and the fallback return=
 of=0A=
> srcs[i] do not match or canonicalize differential N-lane codes.=0A=
=0A=
Not after a full outage. In v17 a re-select of a PLL that tracks nothing=0A=
takes the best source with signal, and codes are compared through=0A=
sit9531x_prio_table_code(). For a user write, patch 8 takes the routed=0A=
source ahead of CLK_ACTIVESEL.=0A=
=0A=
> > +		     chan->prio_mask && !chan->ho_release_pending;=0A=
> > +=0A=
> > +	rc =3D sit9531x_write_pll_u8(sitdev, pll_idx, SIT9531X_PLL_REG_HO_CTR=
L,=0A=
> > +				   val | BIT(SIT9531X_PLL_HO_FORCE_BIT));=0A=
> > +	if (rc)=0A=
> > +		goto release;=0A=
>=0A=
> [Severity: Medium]=0A=
> Should this return rc directly instead of jumping to release when forcing=
=0A=
> holdover fails?=0A=
>=0A=
> When sit9531x_write_pll_u8() fails here, holdover was never forced by thi=
s=0A=
> call, yet jumping to release tries to clear SIT9531X_PLL_HO_FORCE_BIT and=
=0A=
> sets chan->ho_release_pending =3D true if that update also fails (which c=
auses=0A=
> later calls to treat an externally forced holdover bit as driver-owned an=
d=0A=
> clear it).=0A=
=0A=
No. The write may have reached the part, so v17 still goes to the=0A=
release, but decides from the bit's value before the write. A bit=0A=
another writer had set is left in place; a bit that was clear is=0A=
cleared, and ho_release_pending is set only if that clear fails.=0A=
=0A=
> > +				sitdev->ref[index].pll_mask |=3D BIT(pll_idx);=0A=
> > +		}=0A=
> > +	}=0A=
> > +=0A=
> > +	sit9531x_manual_claims_add(sitdev);=0A=
> > +}=0A=
>=0A=
> [Severity: Medium]=0A=
> Should sit9531x_ref_pll_mask_rebuild() and sit9531x_ref_pll_mask_fetch()=
=0A=
> skip PLLs with chan->manual_input set?=0A=
>=0A=
> A manual-select PLL ignores its priority table and exposes no=0A=
> state_on_dpll_set callback to remove entries from it, so folding its=0A=
> prio_mask into ref->pll_mask keeps those inputs claimed forever and preve=
nts=0A=
> sit9531x_input_disable() from powering down their receivers when they are=
=0A=
> disconnected from all automatic PLLs.  Note that sit9531x_dev_state_fetch=
()=0A=
> also calls sit9531x_ref_pll_mask_fetch() before sit9531x_chan_select_fetc=
h()=0A=
> has populated chan->manual_input.=0A=
=0A=
Yes. In v17 sit9531x_ref_pll_mask_fetch() and=0A=
sit9531x_ref_pll_mask_rebuild() skip a PLL on manual input select. Such=0A=
a PLL claims only the input it selects, or every input when the driver=0A=
does not read which. Probe reads the select modes before it builds the=0A=
claims.=0A=
=0A=
> > +			chan->live_top =3D top;=0A=
> > +			return;=0A=
> > +		}=0A=
> > +	}=0A=
> > +=0A=
> > +	rc =3D sit9531x_prio_table_commit(sitdev, pll_idx, chan->prio_srcs);=
=0A=
>=0A=
> [Severity: Medium]=0A=
> Can returning whenever top =3D=3D chan->live_top leave the PLL stuck in h=
oldover=0A=
> when a live source is available?=0A=
>=0A=
> If a higher-priority source IN0 recovers while the PLL is locked to a=0A=
> fallback source IN1, sit9531x_reselect() sees chan->locked && !chan->ho_f=
reeze,=0A=
> updates chan->live_top to IN0, and returns.  If IN1 later fails and puts =
the=0A=
> PLL into holdover while IN0 is still live, top =3D=3D chan->live_top is t=
rue, so=0A=
> sit9531x_reselect() returns early and never re-latches the table to acqui=
re=0A=
> IN0 (the same happens if the active top source drops into holdover and=0A=
> recovers between two polls).=0A=
=0A=
Yes. In v17 a PLL seen tracking and then found frozen is re-selected. A=0A=
PLL that locks and loses its source between two polls is never seen=0A=
tracking; it is re-selected after 10 s frozen with the best source=0A=
unchanged, then at doubling intervals up to 640 s.=0A=
