Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634589;
	b=m5MLJF2rydDczpgCh2mklNgOsf8Rjai21FdZ/ODtloLCWGhtiRLxe5Iy5+OUmYyA4p7s
	 /0uGGPzufOAAjNMUhgYwIIPlO95XYMhxmpYycxEkTly19FC3LzmUKFBFA5cxjPX2jVai8
	 p+nmislPAjx/1FcDQx13h7Zz+VpuLQw/Eq5Y2w8GniF+CQ5/aoK0O/uZ+agk7FFKCBJY1
	 Xjem/x5wC+t5aXMR0yG3xmWqi8eCIrNfdx3Dqxx56/aZ3ggaMC0aKVffIq+Hd08CbP6Ch
	 jdu2bqxbP42m/lWD/8b6ZewVonQiz9vjh93zShZilKVfkN1WR8VPKR/8v+zpjdQHL2w==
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
	bh=mUcB5D77on8hhm6m7vZJnl2B06BpwbIuNCmhY1ac3aw=;
	b=UAOTj7VpUYtfC+RFpAfZYjm68Zdm3lQ2YeV2DA4oSZCr3VRTj71U44Gam4/RmzCFCh3Z
	 Kh2rkgNukBf83MoklVsyVN9MqYwzqgAIwiMw6EVmTZCa7ITBpxejpdQJNYziVgargGyTr
	 lESABtp7epX+IBwZt6uNqLU4L5X43U5gbvwRMEUA0EbcP/fskc6ig1F12clao2yY/TkSn
	 g/zxAL3ckhx8VetetddoWNayzuY29q/9xdb5kE7jUesipXDLZLb4yC6RKkb/8cQGtoPed
	 2tRBYKvrCnh/KZG0qR9FfH2jY7LE3uImmV97eqm/meS/U0pY9trQGozF/NxXX1tqXGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=RntnSfK6;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=SGVFdREm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B27606A334
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 22:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84B27606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=RntnSfK6;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=SGVFdREm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=mUcB5D77on8hhm6m7vZJnl2B06BpwbIuNCmhY1ac3aw=;
 b=RntnSfK6Da1tm4viAjaNAxB1tKNW1/zgzdEgIEjkRC/BDExBkvCpA3Dbwnv/rYahFm6wrZFHdaTim36uaoB6rx9Aq85HLf19SOoUamWdjN7NDWBnF+B5SKNzrXCmXteYZIM9NGXM1YWuiTeh+cF6ANzVYiVghHX2xOAW/65FfKXvx/uu0fcwLcdvXCCup3Izq31Ysw0yi3xU5WF9geFSejVfo3++PwUNf9WWmYNO/UwYpp2jB7KitlxW+SwEE5YXSGBX13+a5Xzlafg9AZ0lqCldTe0nIIiZaZ5A5udJKKgav5xK8KGPtKk3RqkOeGLSK92tyUytYC39PMs8ZAVdOw==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11022113.outbound.protection.outlook.com [52.101.43.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id D83B8A80079;
	Fri, 18 Dec 2026 22:56:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y4syAudfn0bDM0PbP8hc6TcrsnkiUIBaaSuJyxKXyQmPcVCgnqd3vdx1Da63sqpyTG+2Vu6Hq2R+wMFG6ydi5K+ik0waEGM7KueY2NAeX73Q/ZzGHGBQby8ZOwUyCpunP0/vLYgY7AS5+W8VcHGl9f1irvsKJ2cHPGjrvviYUN6iStNTsSNRZJVVcG0jByzt0j33M9fSMnAcXa+BB5BYc7zwG2zQbaJ+mKN+mKmpYGl8cXOaW6IUUEBncp5fFqMCPkJttTUcqGpkF5hfhstpk6OtSm6O+nY7xUw0oZE116N0dd5TxAxlDlxGUl3/03u/g66Te2CMok8KIl0wp08TiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mUcB5D77on8hhm6m7vZJnl2B06BpwbIuNCmhY1ac3aw=;
 b=tELiVcD3ql7m61vXx/WNAigY5SQK98fsej+Y97+199IWYo3vp2pn/WA/ATHi5EZHte2CfaeTKZuQWzgB6wEsO3hFmVl5JimEpL8sZFJZ/9dG661LjHCJbdFFIxOJFwl+X4vtUHT67IiU9bzaNJXeaQsLqXq3eehvf8XxP8fZlpDyILh0/0eq/F5NoCjgzUXWAElkM1Ckw3lGSTduzpTeHjQFSX63kqwYFWtceZp5sfzw+Cox+8Ws9Xtl+wAwEs/X69rHL9j/ws/TVtw0+UsMVawK/gFdhXZ57MBkfNEoAtMN0rvEp/DhWqmN4cf9hvOAagigK/WgUvBzmfnx71Qbnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mUcB5D77on8hhm6m7vZJnl2B06BpwbIuNCmhY1ac3aw=;
 b=SGVFdREm42vIopIJ3mdV4QhuCzlXlJ4KgIL9xFEt/h22+q6UV7BBVyh77WcbEO2anFnSeQdi6zqV9fU7WYqIl+fEpOX7HCMMCD7u5TFNxoiVha0FuwZd3qdvOsYT9UQrlJL+T9eRaskIZosKrzZAA1BRUuJf8hr/FDe4KGoq0zHyHMJ9ekOj8wGwYGAQ94bZ23MkZdJ46USb1i5ETJ8XkQYW2QNvTdo1RTHf+e3horOmjoq7gZeKd2RbhmZAhNXXQpPfBONZFiaWMqAo+F3TcTbs0PWsuHOrufE8mkR/uSb+jwfQeKAUZg993YzT5m2iuBR/l5G1z0QrQ5I3haJwXQ==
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
Subject: Re: [PATCH net-next v18 09/13] dpll: sit9531x: add support to get and
 set frequency on pins
Thread-Topic: [PATCH net-next v18 09/13] dpll: sit9531x: add support to get
 and set frequency on pins
Thread-Index: AQHdicHIKO4JKtv72UOCPk0cnEQMILdaAoKAgAlv+YA=
Date: Fri, 18 Dec 2026 22:56:25 +0000
Message-ID: <20261218225623.61752-4-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-10-arouhi@sitime.com> <sashiko-outbox-266102@kernel.org>
In-Reply-To: <sashiko-outbox-266102@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|LV3PR20MB6848:EE_
x-ms-office365-filtering-correlation-id: 2f33f15e-54b5-4afc-baa5-08df5d5a250d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|10070799003|376014|18002099003|22082099003|38070700021|10067099003|261022075727099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|261102123227099003|261026121527099003|261009223027099003|6133799003|56012099006|4143699003|3023799007;
x-microsoft-antispam-message-info:
 Pux4uslS+wxyf8oTf8EmgP+UHn0Pca/GnPeSPxSUBiSc9uL1RlgqUk/irJ9TEW+tCKgAAX+XWsvfa1AjVOKArCvxH6GLGDXKKiyzAaOqWsj6YHg7slrfK9tUfaEaErtHLyT0dGTpAqxRdcBppcT+ooTjffPaGUN9H5mxU8KNMod2RgIHDaFJ/U5CmgVAZpw2i50wDxs/T9IbEHyH7AlaGkxxQaG2xH57z8ReUn+mHS//44xXYLCGs+915ABXTf9hAgoe/04DVJhaK9xKZ5tzSFPBiXWuo5OeSJi7r1j5rquW0A04Abs+lGLU5DnNFlWd20vwnHQMFm7ZM5BUZyEEzWNS7/5KOVopztel59HY9nlyivH0sEIn8BNWNFJ5F+oHhFq5QXhKAjLobR6Av+5JLNx4bITBacHxNTzoMjhCGWJPGDiB2zjlbpxzhZ9ZcpWTHC1YZcVngGZyMbCYRoE2cXtSP5PPQcKYzknZLhYHqPlaPUEdcWth6JxaNdQpuJbhM9fGddhHjwYM+EtG8KqY6K4Kq+PECLK6JkDBE7rJiP17/20SGs0TSG3UZ0TkKpEksORWEQklluHiNPEujw6S6hQaSWTt5JtR13SgR2XNbsrs4nrkT07fbj6XpSOOvpKO/BlRU7NV0/0Kq4ujiLXMSn1jUQvalkfTEQtZPGX4r7k=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(261026121527099003)(261009223027099003)(6133799003)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?ZShXUbhLH1R3MmBhcJ6q/NaqQBqXphA00mu1cAGPc/80H+5e7rThBsZ60S?=
 =?iso-8859-1?Q?ZeVLMy4w3F/I16UkYu7EFw6NXikN9gi421BCjDfA1QyKsJ0rA4yGegXHQj?=
 =?iso-8859-1?Q?Ho3Vv7byZJX4YDsTBdD6maUdBaPH+ZySRiiTzwpv0rJ2iz90Qx1Qhhpclw?=
 =?iso-8859-1?Q?7YgtIW8l35e6lmhD+w5YzDF+qGQ2d7UBU8M8mx2kmsXQOOy/kheWZ8h4nd?=
 =?iso-8859-1?Q?xbYnqNfOuKuYZoEfOlP9AXBAOsOi3ZqpgLNo1L00faQJa1+0J8ui1+VuX5?=
 =?iso-8859-1?Q?PxU6QOPF6cO+XTsxy/yW46PoR2MoYq1RMKnxN0sjRqbUBoGSO+A4IrKH3E?=
 =?iso-8859-1?Q?sTkuVnm2e7660jX+zfv+lckNecoqfBR4ZGvezAaTygwQdKFOhtOtxGAWuC?=
 =?iso-8859-1?Q?5v8LhhiElm9OZKAnBVr8dXPUpEoq0KNGAbXXXby0GHrV5bNLfqIew0/VsG?=
 =?iso-8859-1?Q?my95SGogBJS2BnzyvsJouaLQ8eg/kpNDcooSuw563fGAVhElQSoWmMRNJZ?=
 =?iso-8859-1?Q?5llFCN/KM7ocUDFVeapSb+oxuEIU1hYITijTLzUrU/0R4v3Ewa/+gd4BrG?=
 =?iso-8859-1?Q?Mt06OkxD+9c7IYOz5T5TIawyFqnbnmI1BTF5Zfgmlhg5V8NNEb4LlB7rLO?=
 =?iso-8859-1?Q?9ouxp4fTYYPicf99ydDWYJ8R4FRthPb/Cd+RJ4F21rA/10EQ21G/0nUAvz?=
 =?iso-8859-1?Q?IwPO7qzz3TwWeLA2W4JMlF5GitrRNhsgAHk1EolLApQuX1Eu6ijfiMx5Lg?=
 =?iso-8859-1?Q?iBlqiEkLeF3LqxjdiaM2OQCrB6hWevkCa9Xp2ua2Kx8XYmHgA2lTFU4ByJ?=
 =?iso-8859-1?Q?LSf0vBaEVCmtp0S5JwuXG3PhNPoG7zu+dwMHmjUmTK4DOQ3FL69gYm8NHa?=
 =?iso-8859-1?Q?/tmwXZowUgspGTlgkobtL3ajOrr310+U0TKVPeJGjGuet72kVbtn1tOulO?=
 =?iso-8859-1?Q?bAb7EeMkKBEXagJZ77QpsYrq3NY+rWTJJ/Ih5TO3GLdntJ7ta4PqqjgoCg?=
 =?iso-8859-1?Q?lXhxCll1rjX00mjX4oQVX8LAdvnILRuPRGnNRStz/WbRAZ1WCM6qc+ytVw?=
 =?iso-8859-1?Q?vxsEXI1Dg9JP62Or4llMV0Rsk4mFMKsE8lzZpMgUibV03/udumfzPm/OnF?=
 =?iso-8859-1?Q?SBchNE2KpBY9/AJw8JR9yE1g7fpvxUrkqNJ18L1/lN/KrWnJqEJ9EW8gxL?=
 =?iso-8859-1?Q?ajPp7+I0xPdbAQ1+5j7pKU/vnSmGa9bjZ0/KnjoYmxNzOmdEDarweyL4dl?=
 =?iso-8859-1?Q?F1q80i7j7FSRJCMrSVqF9DSif/8aA3DDza0eZ6iU+d4CUTxpPGXOjIxQNJ?=
 =?iso-8859-1?Q?T16cTN7qP49/sWzUOFWbAAklRmq5tMJa1UzglScIvyEdm55x/euBU6nitk?=
 =?iso-8859-1?Q?skI/NU5/CVPC1AowhsEqqLbdKoVlNU9VTYjq2Fx/X3tuqQhXRrNggrAyHi?=
 =?iso-8859-1?Q?ys3h4pw85oWhx/ngQnzcr9wEHUQEmiFNk/5XND/DauwiWt4ccf+ZkRrC6z?=
 =?iso-8859-1?Q?fsMpdpgRb5/su1w8HwrlHO0YeaZXjvyYm4iK7Yo3rxlBxfl0QuJSnGd+tU?=
 =?iso-8859-1?Q?Hqz5/J1b77DGQG6KbgP6TtBcigbe+SaCYvBhbcZqo4oLIxTFg9le2ocOeW?=
 =?iso-8859-1?Q?476CnHJIvQgppEkv6gZ/leqAhwlB+WIWV0kHDINkjZFS1EISQc0p0kkdaW?=
 =?iso-8859-1?Q?LNJJizbp62ov2e7+uuHLKthfq8o44ADjRLiNmhUuldyT/eUK+dzyWlhBDN?=
 =?iso-8859-1?Q?Q/dU05/3e9CePLQEMsGVgXTe8s/XTBJ7tthN/rJCyotFne5A34ARK6G/uc?=
 =?iso-8859-1?Q?pp6nLOpocQ=3D=3D?=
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
	AT85Qjm3WgKipczrGRsvuUU6mA+OmmXIT5SMnpxPRoSkh3ZhWZ0VM8yQehTdAbNvHpzu8rrnjcE+yecyXgF+2LBeYIgeLMUOZrPEn1LO22fr8X9duIoqANPA8oEfCdKiGBqhOZu5VDLmeZBd8hyyp2PMEDvsE429u4vr3rwfn69rUemXBvLjjQVP5CWe05RJMFtd5ej58qKfpnUsRbpLpv+mYcbOBxuJpw+9AfMyuvYNF9CmqWwJ5ZrN1ANQP5tPd7kPS3UZJ6foxLoT1uhbr5BAEXBn2lqN2vKgc5AwkoC4QUJeaJlLxQ496s+BdJanIXJ8mE4/RCub5bZzD7xgXg==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f33f15e-54b5-4afc-baa5-08df5d5a250d
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:56:25.9183
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ibxDnpX4M3kwqR0s+jQjz8PHzn8ud9CBRaeB14BOGZmAwwOUI53iwFa7JiyxjXTIjpK5cHQRZGCJMCdPprB20g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR20MB6848
X-MDID: 1797634588-f80Ts2sPZlWm
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634588;f80Ts2sPZlWm;<arouhi@sitime.com>;8c54d860f1f8c5220b7e0e2570bb05cf
X-PPE-TRUSTED: V=1;DIR=OUT;

On Sat, 12 Dec 2026 22:49:15 +0000, sashiko-bot@kernel.org wrote:=0A=
=0A=
> > +	/* NVM update and loop lock */=0A=
> > +	ret =3D sit9531x_prg_commit(sitdev);=0A=
> > +	if (ret && !rc)=0A=
> > +		rc =3D ret;=0A=
> > +	if (rc)=0A=
> > +		return rc;=0A=
>=0A=
> [Severity: Medium]=0A=
> As reported by Jakub Kicinski on v15 [1], can sit9531x_output_freq_set()=
=0A=
> commit a torn 34-bit DIVO into the active NVM bank when a partial write=
=0A=
> and its rollback both fail?=0A=
>=0A=
> Here sit9531x_output_freq_set() ignores both rc and back and always calls=
=0A=
> sit9531x_prg_commit().  Even after commit "dpll: sit9531x: add support to=
=0A=
> adjust output phase" skips the commit when back is true, a failed rollbac=
k=0A=
> still leaves *back false, so the mixed divider bytes are still committed.=
=0A=
>=0A=
> If SIT9531X_UPDATE_NVM_BANK also fails, sit9531x_prg_commit() sets=0A=
> bank_pending so sit9531x_prg_retry() commits the torn divider once I2C=0A=
> recovers.  A torn divisor can drive an output past its 250 MHz LVCMOS=0A=
> limit or to 0; skipping the bank update on any write error avoids this.=
=0A=
>=0A=
> Separately, "if (!rc) rc =3D rb_rc;" in the rollback loop of=0A=
> sit9531x_output_divo_write() is unreachable because rollback is only=0A=
> entered when rc is non-zero.=0A=
=0A=
Fixed in v19: a divider a failed request left in the registers, part or=0A=
whole, is written back before any bank update, and reads as the old one=0A=
until then.=0A=
=0A=
> > +				      frequency);=0A=
> > +	if (rc) {=0A=
> > +		if (!sit9531x_output_freq_get(sitdev, dpin->id, &hz))=0A=
> > +			moved |=3D hz !=3D was;=0A=
> > +	}=0A=
> > +	mutex_unlock(&sitdev->multiop_lock);=0A=
>=0A=
> [Severity: Medium]=0A=
> Does sit9531x_dpll_output_pin_frequency_get() need to perform 18 uncached=
=0A=
> I2C transfers on every get while holding dpll_lock?=0A=
>=0A=
> Each call to sit9531x_output_freq_get() switches across three pages with=
=0A=
> REGCACHE_NONE to read DIVN, the XO doubler, and DIVO.  A DPLL_CMD_PIN_GET=
=0A=
> dump on a 12-output part runs 216 synchronous I2C transfers under global=
=0A=
> dpll_lock and multiop_lock, stalling other DPLLs and IRQ/poll work.=0A=
>=0A=
> sit9531x_dpll_output_pin_frequency_set() also runs 18 transfers on any=0A=
> error, even when sit9531x_output_divo_calc() rejected the rate before=0A=
> touching hardware.  Returning cached sitdev->out[out_idx].freq (refreshed=
=0A=
> on set, failed write, or resume) would avoid bus I/O under dpll_lock.=0A=
>=0A=
> [1] https://lore.kernel.org/r/20261117021818.2220307-1-kuba@kernel.org=0A=
=0A=
Fixed in v19: the rate is served from a cache, read again after resume=0A=
or a failed read.=0A=
