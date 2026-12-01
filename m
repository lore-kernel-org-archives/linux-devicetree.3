Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169123;
	b=qP6AwQDLs7ZBoS7ok6hGTEjDwJ7bIYQqebVCz1JG5AKUdH68tmP+QtEUDXQ+IotzSoCR
	 snGTnfp3S1IxT/PT0rYw4HnoHSo+9B1WTMnzVlwZL5g16vhDbzYUKcyVxXYDHhDYowu4c
	 Rq3TWIvmUHVXb+H93X7Fbk1vcSTmnm/fVFcEk4CX0OVSW7BsrcVzLT1QWtlmUJFt4Qsze
	 vGNmWLDjyyFfjdwKx21SFlcIZEIQrzhFq22vPayAhHbC20zA423UVcUaY8+qa8d1wD/Xq
	 l44ZE7UbyZhUHtWtzXQtm6JfRhCXgubcHSASIKAnN4dqNWOlDtFYHpUVihk6iVqidJQ==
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
	bh=0q3Oj00qGAA2messmYlGqGgR+DeTo6HcUGXfc88vIJ8=;
	b=M0uKBQpcY2XSFtMnHpEnwTuZqSMaH9/NjCcBkz9eMLVMDTNnXRiFoEpAF5s/+uohUHTA
	 p9djzDIi5hnRm7HErmk6CchIqrPVLOm9JwbMhC86yKhcd2gTx+CLA+CGCMZ7llAQeg77f
	 ti6KsxtuVsps38WtHn6oBB6TlW8m1IVyQDOcqzyp6cpwBo3RqR4++KEQzF3rt8K0IAmkP
	 Vk3DonhQLS/GQW4p+c0fPvsi0VJ9R14qhcswmlST5gcH72HGV6OY7JBqo2MGg9zoHWYMZ
	 R7UufO1uF8QuIjX78AcGn311u74LftOWK9Pxsq2hqsgz3KCQoTI3hhxqxyn0okQqBfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=T4kZPmeK;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=rIic3Ztz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5094E606A6BB
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 23:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5094E606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=T4kZPmeK;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=rIic3Ztz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=0q3Oj00qGAA2messmYlGqGgR+DeTo6HcUGXfc88vIJ8=;
 b=T4kZPmeKEx91KNH429p5qx0TV641iUaN2K2xtKKuZoLhlUArofwW46/W2qPQaPgOaKLsFS4fzNvC4UvwDgEPI+NrZemMkVf16c/l5EqKNznXavRVVfzLtUPh0uvyCqxKCJmwvcgsCp1HMTV+5Q7dpvSNUQOUqIzmXtI0fgBvr3c3jlfPLRTbIHJgUE4UrhwSuUkM7QlXtcwcWI403S5jBHzWH6yRNhOAFyalsCdum4w2UmVl4+iz1x2sWb494qJf4nkA/GDHIIfdB2M1+lHhOolw5vQwqAwMCLASJIyMqgw/w9Rfup1egLl1xqLtV75zHSZuE5gxWWf6HfkfUpzdUA==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11020129.outbound.protection.outlook.com [52.101.201.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id A2507AC0077;
	Tue,  1 Dec 2026 23:51:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xLLEZDrbnVntvp1tjEOY/Ij3eQCmvdXG1bsrTfNcYerZqrGscvVY+G27esLSNcVQhOIg0lVB83RuQb5ltvClGBoa5hYVk/eU6ykBWYXFX9E48n9pjEXzdXfJ76fRsmlVz6O4AV4K5YdUQsSUnQzRMu85uUkqEPbcCgmZF6ChOCoV8ggKall7nX1d0rUkifb7Fbg4Zjjh3rEZ5WiwkBqpovd7o9trv/gF6mv4qq+C4IIHVtNRlPgwS/sBs7kslC3WZJjbaIpwjvat2uEz9rYxry6c4CE7Lj4ufoS5WTx92JeWAPuwRbpmn5zc+Pi37QNaFs/Jbmde3tvrSE2fXT3rYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0q3Oj00qGAA2messmYlGqGgR+DeTo6HcUGXfc88vIJ8=;
 b=qHAa+PBpZmgNBzu8LDbZagwBx4TrW0VjjsBJjAPHrznEv0GrNgOmS6Hr1VC0xClDRSoWOEbIceBji0zeVB96bWtDkU1J4QG+iDGso18Q1CU9Lxntjg7MYGaNDztGqXpRcGZzQi0/s00R7s8V5gNLPaO/yK/yzIhy0nc5E6cSUU/G9bxsdXXJr+lsceL+eI6fguhJSCRMeD0MuTkCC+MxAu5Ib06ak1BujaBjCnNX500IRjqD+5uArv37jtQVoYu4gwqpWwXoi/3wHDr7iZ8oCRzcJaLM6kIRi1yJ4G0gxi/0Arl/jOwBWfYSyuLRcw56UTAlCB5ndhpX6ry8B7sJXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0q3Oj00qGAA2messmYlGqGgR+DeTo6HcUGXfc88vIJ8=;
 b=rIic3Ztzv5vzyfD++RLY8SN05wgnWySoqBDAJ0kOIizSXxaAxkWPT37dIs5ms3HApmTkBzv2vJoc1g4r4Ud4FSElLFfnQLCilGo17hznEbl1jT5ILDipBeKDYEzLGFumJLF7fVMZsVm213eKS1RqaHaIbhEIHGV2dVT9SOk6UM4Uos3x+ZFDIsXMpkdWQ7ZKJgyrPuJCdAXLl6p4oGmXuq29gKYJrELkISkzLpFsmAq93rBqUKpbNjgCsIVbqrEjbA0CuWuB90nJOl+BPwoc7Vxz6XRewD286fR7IWOCOxXgJQH/R6rzaHFvyIsg+hrjJ3C8WO8pVNVlwpFcVoYPCA==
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
Subject: Re: [PATCH net-next v16 10/13] dpll: sit9531x: implement output pin
 state on a DPLL
Thread-Topic: [PATCH net-next v16 10/13] dpll: sit9531x: implement output pin
 state on a DPLL
Thread-Index: AQHdeHlsk+8cHjhV8Eym2wBv1ATEFrc3lGEAgBFYhwA=
Date: Tue, 1 Dec 2026 23:51:53 +0000
Message-ID: <20261201235150.96443-5-arouhi@sitime.com>
References: <20261119225752.41846-1-arouhi@sitime.com>
 <20261119225752.41846-11-arouhi@sitime.com>
 <sashiko-outbox-226326@kernel.org>
In-Reply-To: <sashiko-outbox-226326@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|SJ2PR20MB6330:EE_
x-ms-office365-filtering-correlation-id: d7f3e4ac-744b-4373-c5b4-08df5006132d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|38070700021|10067099003|56012099006|261026121527099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|3023799007;
x-microsoft-antispam-message-info:
 dZj+4JLQu0MtiA8zYYgZEvyjFhlCXgt33hk8aCpTPluu0UxTPkSw4yqvLJu9AAjZGUxscNI64B90JyZfvId0h04fGLEY34tfQQJVsC/pWY2ZVgPyjfXSd5msHJiQM7daFa0YPV3P/kvnXfaY14pPGhevkx1ex90eyWPBO4TTXpW5XUZnBSJ++7Dvl5p2AzOlgcgvuVJ8Oi9L2xSuXMA0hO2pFPlJcHS1uyVZyfZI/2m/E3oXBJDpTS9jXZUR+7qeKMdBLdWN2RXtkcoRBhKS7fu20B06Q0y414YBq1VYaASU+ZHWwDC8VJr5sXs6ICrOHcsoyCbfDRM2+sll11N93WkPQQquOX8dnzsILTsT4+8VlYMEUGp22PN7q5fypDcMuPPyL8O/TucQimzPh5qO2oSod0Zwa0ZFZYLzhgw0fUpl8avmZmXVK5Bx5chNb/MmH3so/ZT8CeEcpZqCeTgglN8h518UkyFDFEqIa7Q7Bld2LOUhJinGz7dXgkJ7I7HFc3bq8LtGG5cR4C6bksG4hQNOkAJDN+N78SvMF5BM6tz9s7l2d4LkqxDmv4c4+FR2QL2+B3ZJ3pWSvcsiWZLXDowd6VEBilFF3LaMFWTO4Hpae9GPVkHZcABLfLHb+hN87UjGY6/QMoDpNFk85ih3Hdnhso7bAiISRKg5RCbnlPCcn9LFYuhLfz+f5Wg4f3SptVh7LM06J0TZULttY79rlw==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?jqSq97MPRvUIGYewR3F/Hc1D7Q7GQAz0VpsKLLH/jz/lf1DPMaOca4jIny?=
 =?iso-8859-1?Q?Q1eBqit8sGJh02Ug8jxt6/GtNwdyLsJaEGxMPIhQvbQ/93Sw29bsFkRniR?=
 =?iso-8859-1?Q?ZZvRmtTwz+RUE5PiFsUONXaiy1CTuQgtLrKsSylgWDJRJdsSHdMpf2qR0u?=
 =?iso-8859-1?Q?IYaHIaoXt5o0o2By2aNaIBnJMS1bgFRF13fyZZe1oGvbuAOfmSczcU/aru?=
 =?iso-8859-1?Q?+jLUK5hoAsbNMbohm/j9vAXLDY4x/0UoIHjhkyh1iEScailZwhnk5i7vZ8?=
 =?iso-8859-1?Q?LdZEI+9+29zm1hnHQakMH8SOa2vWcXc9pQZKSeJfafeFDkzjqiVY/gsVdX?=
 =?iso-8859-1?Q?qqXW+OLKXs39BCMlNfjwuaMnxYlVUFOraKlnDG9Kv7Rt1N1NrrZheYr1d2?=
 =?iso-8859-1?Q?3L7p0oQGZ5pRXjWesCmjXtXco0Ytwjp9q9kBdcCHag+OVJ6xqSMYWfp8g1?=
 =?iso-8859-1?Q?kitRvKFSSY2rqsaeqa6RVz51nt5WEPTmK1aUZYdx9ayDgeK1DjOFkA4ZBl?=
 =?iso-8859-1?Q?F/3EBiiz9d0ZD0SEfp0ZBDdkq9hjOmw1ntQq+NHh7SHgfKhCcFqNbGeIwL?=
 =?iso-8859-1?Q?6qxcLfnXfusp6uvom9Nj8XX/Cz0X65LU4eowPdZ5u/eGki6SERx4HGUKpD?=
 =?iso-8859-1?Q?ECAKUQxExxqJu0Zn4SbvLrq6uV9hwZclp7RbHFYmGczXBHTLU9vYq5Rj4m?=
 =?iso-8859-1?Q?LWrb1t/cuRGmsAgD3q50iSJMj5kcgTnNXmZn7DL2WWk+eV39/3A61AJmun?=
 =?iso-8859-1?Q?02nvVHEbq/xAAOWDOwaTvYoVgfjSfb4/5++uxxX1+W9+Aq6kgRFpWOTFRG?=
 =?iso-8859-1?Q?jpl+yoOmBEPSDJG4x4ivttjkg8T4smTQNLEWshx6Shj+YME74r++vUQlCz?=
 =?iso-8859-1?Q?9pRv85yWy8urzAAk8OUsglF07+O9/euJHF4+Zw+/B9C9N1pkf8OUr6PQXK?=
 =?iso-8859-1?Q?d4Zr1MNttf7iedwlBd56pSt3nJW30ytazVB53e24CguOLGwJUnYupqkwY1?=
 =?iso-8859-1?Q?vCJNt+MdrMmYSS9c5oSFeFb5UG7G1OgPr1yGAbPffTQXxWUgM1zyP/g0W8?=
 =?iso-8859-1?Q?OJHBTWCq9J2t0p2GjqewF4lSyrh4WvwY+tBMDvCuLSG9ySQu+1Mz0ubTiJ?=
 =?iso-8859-1?Q?Lt5PeJeFFwp59wT1Mp2U83VoZiXG1WA7yGrEKYpUpixv0KR2+FaNFpvkCw?=
 =?iso-8859-1?Q?GorTLCkly78W/XXmpVt7GJwy/Ha53ymju3th31GyX1375so/MioXwaaMHu?=
 =?iso-8859-1?Q?AV3fcG77JiF5BeJjwdjO46hTiw8YOF7KDFdGwkvz/lZTmtq4OU8+1V0zcu?=
 =?iso-8859-1?Q?2+EBVPgkAK+TBXMwYohokxpktrDv4vW3P+nlADfCcuF3dLLwuIeLXYdkXU?=
 =?iso-8859-1?Q?FKRA9AvcoqoLdsbP2NBJ+5U6F4drR9rXWxXAAppqvqpbhNPWbgg55RQoXB?=
 =?iso-8859-1?Q?F+7o9xdLsMU0OjsrR+0Y0iJ/VR5zZSEckJEH/iPV27/ZFmGUGAAqv19TaF?=
 =?iso-8859-1?Q?LngZ+HbvUY2hFibRYk/VDB3GE7G2WRWxRQcFlpGuscsgRX+HrTc0/GrepR?=
 =?iso-8859-1?Q?+A+byVuKC4x73ZCLn7QiCI7PDaZtbuXUiirZ4CkhAidTQNlNy50gTKj3w/?=
 =?iso-8859-1?Q?+Orw4TRn3vDP8JjDUh+6PXKomOaeIxyHA+pj3qtSk7VHitVwMNitmZcrwU?=
 =?iso-8859-1?Q?2NDe31cCNSjHHlBBjUwFcBQvp+5MxhRb3sKDMCI8zdwAbWRoqvGDtxAHii?=
 =?iso-8859-1?Q?qMyeRCe8impCMHb97VjE4rvIYfV85SW4zZuBpGAksNVbYu?=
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
	mmEj72G8mpq1b+oEWjatWEAVuCEzio28oom2gzq8LvMvuOuo4IiohOLFIdW8aiomnB2Ki8+e9OHsA4cWxYxE6wr87wT6YndqOBeklMtWiD8QABdaKTR2Rqhk1Wpq+pqOfwC6OqDwiWATmtlwC3jTp0Xvxcdso9xnAO3ku6BmlAOTs/7lqxOP8mr1yblK4lmX9lJP+sEfAgcR6qC+H7SlS1pfcj+OlYlLXbWy+clCuUgScFE47QV/u/wF2fg2vHycFQfSbh3yE/NGxeVjpxtq3osja25RUFe3H/+yHQt2QX2pXjSCNOT1b/CojnSnlymm7buYdNsdmYqrAxGJP2PK5Q==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d7f3e4ac-744b-4373-c5b4-08df5006132d
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:51:53.0864
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1KV0LmmrLnMZiKLdh1p3XFhpqjL6d9Y8iT1wIrI52ukmj0//u4vkp6VvWiVnFHLX3j7zVWKcLf2nxdHF+J6R8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR20MB6330
X-MDID: 1796169116-P5DIpR-Nhy8b
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1796169116;P5DIpR-Nhy8b;<arouhi@sitime.com>;8c54d860f1f8c5220b7e0e2570bb05cf
X-PPE-TRUSTED: V=1;DIR=OUT;

On Fri, 20 Nov 2026 22:58:32 +0000, sashiko-bot@kernel.org wrote:=0A=
=0A=
> > +						  false);=0A=
> > +			if (rc)=0A=
> > +				return rc;=0A=
> > +		}=0A=
> > +		return 0;=0A=
> >  	}=0A=
>=0A=
> [Severity: Medium]=0A=
> Should the !mute branch roll back the mask bits cleared in earlier=0A=
> iterations when sit9531x_hiz_set_bit() fails, just as the mute branch=0A=
> does?=0A=
>=0A=
> On a muted CMOS output where clearing SIT9531X_HIZ_CMOS_P succeeds and=0A=
> clearing SIT9531X_HIZ_CMOS_N fails, the hardware is left partially=0A=
> unmuted with OutP driving and OutN still forced to Hi-Z.  The subsequent=
=0A=
> readback in sit9531x_output_forced_hiz() computes muted =3D pad_p && pad_=
n=0A=
> as false, so sit9531x_output_enable() sets out->enabled =3D true and=0A=
> sit9531x_dpll_output_pin_state_on_dpll_set() fails the request while=0A=
> sending a notification that reports the pin as DPLL_PIN_STATE_CONNECTED.=
=0A=
=0A=
v17 uses one write loop for mute and unmute; a failure in either=0A=
restores both bits of every pair already written.=0A=
