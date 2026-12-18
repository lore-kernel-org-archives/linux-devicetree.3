Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634589;
	b=Bf1GWqo5ymgN/E90rjZe8wZFZ37ujJG293i4WWdQDzPRggivBW9VZMz6Rm/yky3xB1Oe
	 YmB5ta+EwnvIYtkSsbJtKkIO/7Gy1J4jzD3/4PxS0m0FObb49p72B+88O68sq8ZNPQ7vP
	 Qgpo3XIdfMhfrjROi8cOPefqXfy9BttK3CsMr/EabqPOTCywuEtEGbyofv7eIrUqDEIwL
	 f3BzDrZvB0YHloKqBYyeC1CFP1eUfAP/MwOj+7yMiQEmDNv4T3yvCurNbK/lgEBQ0IAD/
	 /eC8nFSeIyY6XI8xDofaSZPKG8PVfr6qFmU+wEwbxqo7Z8CqEOZqRWcighu5YXDGuaA==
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
	bh=dGB0xXWzB65S7w/E0KUhyHaJp+B1zcVlaLWcBuTHxJw=;
	b=wdwWn7tjQZSYxtMQDLHvrLmbcDN42grhZNP6EpB3Cbl2v8tPkQ9dBX/S3J1uSWU705//
	 Ol81bFT+iwiBH2VIO7M7WBqOC6cO0D1eKPmw7KRXpJPSjXpuoxswdvLLyvmCP6JeCVqso
	 9HlBFgTo/kVgt2NaMjYPDcbyseJswpJzbptsg+7n7gANaIKLye2DEWzzYmeYCF7uFM1Rp
	 z7t/pnQj8LkNbctxHsc77IOCEK6CZsstJ/c7z3dEPf4cJkEdI6/y2vKBo9goOdVIpF64R
	 iW27fLrY3k0ibI7xVbQCbvJmpAq2XtdlEPP37AHDhlkpeDK4oiGrE1IGiZaNUvPAcEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b="gx95/JAl";
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=KaL9wsD6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3304D606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 22:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3304D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=gx95/JAl;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=KaL9wsD6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=dGB0xXWzB65S7w/E0KUhyHaJp+B1zcVlaLWcBuTHxJw=;
 b=gx95/JAlH1/1JfsL22mucgFR4fSEy4101sMwa7GtzAq7OTd7n+20xzc8tGGiONI8hYpOgiFeYm6XqY6jwECw4oSZgoPNgNQE1gbNIXv18aiAtocUBhRrEuIXwUmLECnLWkk0R/pBHY8CvlVZiAjZkMPSKhV+R1n0qPe/c7w7+vmKV886s8gThuMeRq/8xvEtb1IAeiDPm5pnHutW2n94PXpFKOOzFBe73HF0CoyvviwGgkIGNxTwFpLAFINOOLDQoFg7D/qtYHTkGBtyP+YLNdufHiVxIHXhvP7VgE7PpR3Elo2mmNSqCWRFQpUIGtMGGv52tSmN3LOAd1nG+vmDjA==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11020078.outbound.protection.outlook.com [52.101.61.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 9319310006E;
	Fri, 18 Dec 2026 22:56:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LPmy8I/ocU0cIgcgZs5mcq4tUeYAXGJED3rBJ+CSsJt/HjAizhp3tYzifj4Ce4jf7m6fPTrJ/q6ptqoHSYWrgyvAd0HeoRwKVNAJ8DfI8EZ9Im7zCZZUxFmXob0kIqGi0NxXDP07y6euasldeal0h9loefmDJPfrH8Yb4GwhSUGSFnZSr1NThEeNCOEqPsrR04Yr0LnQ9hjHCSb3+GBY6AwJPIiD1jmXSrZ/Dzd7R1U4pgHTvL1H7Ya1aUpwKRlxKI22zNvvX3q6BS9jwY9s9HOPXKqdPGqprbnWpQZglEop8uUjh0zdKLtuD+T8NLA4h4CVMKMW1BZ8baQJo6g0fQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dGB0xXWzB65S7w/E0KUhyHaJp+B1zcVlaLWcBuTHxJw=;
 b=Rjd0XS6w91V6uMQ9zB/G9E5r26BxRoVuEWxhPT2YI4Gb8Ph9nIcYeZ09ODUqXG6ISlrLWLx8kkajkEwlVWLHjb0435CC99KVjX5Y8ozOW0rt0ghyshNN7uyY5tFxeLeD+MYhgunMigIUJgk3Mw0zKO+VAXkImzAzUOMsoIICxuzJHTfQiR+46Km5h9z7npwIuW8BV45RvIOWVshUYqeFXwrz8kZmxyfA6r0o6Wm2dIXrcB3EST8fTK03bvGB6WTV96bNdWL+g1uObbklTkmUgI5Xc++bOuOmupJc/ZTj36kjLA+h3eqczyQNg5Oicx/0CVySusbO8M2bcamobrMUxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dGB0xXWzB65S7w/E0KUhyHaJp+B1zcVlaLWcBuTHxJw=;
 b=KaL9wsD6GCy542lY+9Gl/GOFkI96ZXZk1d7qYts3aHaHIhxWN9vTEb1Oe/TiHshA9vlfeYXf+KtLvgcvJxTvGX/QCjHoXAI9NzhTXtU2N8zCNKZK4nysO7JS20+AnLjTwlUQ2xvxrfkeS0wC96WjMIIt+npMEknmIEGIC/X7icRxNtBx4O3zXdvICadDqbV6kbOq2QW6tgs3+c5ZDtPUU4HDiAH0Ms42MK1xT2ffGkI52CycJdbiJxsZi7rBIutbMUgfwD0zVLyviuxvQw2ivmB5cr0x/4+aur1PR7wDLyXb469yXJH21O+5yLJOyABNtjWhtSze3F6jHgnJtvZ5eg==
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
Subject: Re: [PATCH net-next v18 06/13] dpll: sit9531x: register DPLL devices
 and pins
Thread-Topic: [PATCH net-next v18 06/13] dpll: sit9531x: register DPLL devices
 and pins
Thread-Index: AQHdicHHLchpt1N2qU+Y3rZ+sV0QirdaAoCAgAlv+AA=
Date: Fri, 18 Dec 2026 22:56:23 +0000
Message-ID: <20261218225623.61752-1-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-7-arouhi@sitime.com> <sashiko-outbox-266099@kernel.org>
In-Reply-To: <sashiko-outbox-266099@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|LV3PR20MB6848:EE_
x-ms-office365-filtering-correlation-id: d0358e5f-8075-48c9-499c-08df5d5a23dd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|10070799003|376014|18002099003|22082099003|38070700021|10067099003|261022075727099003|261022105027099003|261021121427099003|261022113327099003|261028144727099003|261026140227099003|261102123227099003|261026121527099003|261009223027099003|6133799003|56012099006|4143699003;
x-microsoft-antispam-message-info:
 lkB+/iz+r0ovVsn+WDw3dQ8jp16hbvvyagvnQHpSAsQHz4IuxmXiIoOxeWSr4PRf0uuI5c0OHsPbmZoEhWdbRqbnoBfCAFnc0RhClekRzuWVlKUayCKVNk2gxX0oWC2F/H+IFV/wFcbqSQ9uYM3fWtxM1my1oBdsq2K9Wu/yk3DCE9l+Hc97fC2fqWcjimQNaaDOi1y92WnDxBcqn3Sq8LgE2IY4Uw0Nnx3jdBYMPQOoiZZBCbYwI+yEigISmmkcZWqeSpQuGhNq31yVO1Jy0taRrjPW2/jCAtpqZ8fZiNJbz+TIYUFZ04GTz65MHFdZ9+dVohYxokfLv+2+EJoi4IFKCVwRnzjcWxypEXQuiNf49lfdVRMnLzSw9ElcAYV8OJcmHDU38ZBtQWLSBAYU/sZX5Bu7+JQnG/kEydPxzKL1buKx/DSlpp+z4QKHEdPU1G/FFaix+tjbB4iFGazuhngXQTuMhbp0Gj9otygVlGjnQjNeIPEHhrgI0TAw8azzmj56h1MpYy7sOTa/vquRO9f1L3DjlDjbIzbYGY21GRav5IhPTFIHkbWvgwRuTI42NQg3pNDnoDqqS1ePUlZqnHectHPW3YiHqoq/6Nly89hHXvuXhujtgOLYKxFfO6NE3jNSC/ODohrtukxnqx7JC9DJ7BN6kq9iBkTN9ey+G1Q=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261022113327099003)(261028144727099003)(261026140227099003)(261102123227099003)(261026121527099003)(261009223027099003)(6133799003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?kVZZzppkzHGtv59hsq88zP1s6AQupeQR50zmsAo1qUmtBlUKthNQ1+f/WX?=
 =?iso-8859-1?Q?Vk+qqI4TugasNA2thdIo6NX9U53aLiQiSxoqkfjZpWNyuPyWG9brUenjXw?=
 =?iso-8859-1?Q?DNBcb1nb8Dr4G01Ta9SzHCAUHz44XpsvTPS4n8hD9ihS+JfNVUPvHg+rze?=
 =?iso-8859-1?Q?uKqrNzK6qX0+Lk4GZ1dXjdYGPqvOnvMN28uk2yaYzkb5s4WtgrIN8KXNt4?=
 =?iso-8859-1?Q?vVS4bcKRacduebLqt3aVwE3x/lUcXIMmqzaM0ttLJUsbGRZqUKCJfM7vqj?=
 =?iso-8859-1?Q?ECFgD34C8bBLo8BskI7aTCAgzvYQgrV2SRPp+etgSdljJGesc501ZaZiFk?=
 =?iso-8859-1?Q?n1R3Rf12Q4unJgbIllI1yzHMj1BzHrHAZAboaW2EvNNEHv5HYrtsJTZ8rV?=
 =?iso-8859-1?Q?ToPS8/LStjn2EdCIOY+LJsnDU1EBP6kBrGHSUOCDXAlFw2KCsBLBELmZ62?=
 =?iso-8859-1?Q?CmGgfeRIG0fE6zvr6aPtPQdLQS+duByxpuKeji4l2X8UQHE6iFgvWwLP6r?=
 =?iso-8859-1?Q?qWr4052oM90abLzOCeVSYlcisdcB6CR9SBIdQQlXlLVDvSLpYr6HV1NrvZ?=
 =?iso-8859-1?Q?JiLlzUyWm2FO1+u+EcdLWs3quSZuHC7vaSjP4CoQ8cW5jTCJtkokIRcFQ6?=
 =?iso-8859-1?Q?xwjEho/L8Ngp/xPjq6+AnaSeNbVCleo1HR2jpszm90au/gNcJBBIMYBj5e?=
 =?iso-8859-1?Q?gCgofR+6WVFO4n2PEg4v+z6kBiOkSIQEqnE0u3ZRfCxkXgAfDLzNCoheB2?=
 =?iso-8859-1?Q?K7CTK8UtWINkBMB2lbJNQqkdkAke17dJI1aaNZFcxPgsV28VtfrG2xWy1I?=
 =?iso-8859-1?Q?j/v8qgFiNqpIh3KhcXXW+hYal6fcTRhlT29epQm2UGEWQpF2uC3q6Eay4s?=
 =?iso-8859-1?Q?cGOcv9n9HcOAOH+z+9CglqiwySYPYVU/fw5wYcONT8tp7njsuPhLCPml2c?=
 =?iso-8859-1?Q?uIat/6QHFLpRolGv10Zq+uKw+QN3fhR/uY/S2ANEZSh3G9PZeKsbw957yb?=
 =?iso-8859-1?Q?0FOvN4XVapFO9Y5fuD5duVrvVCVP9Q1vYP9aZkMQs8jig6o9z/JK4pGqGf?=
 =?iso-8859-1?Q?xa7ocRdeDJZTyU0ssdZwgsA12yYauU37VgvalAOXuuUlCQ5S9QofmdAPbz?=
 =?iso-8859-1?Q?7whHQGm/4A5uOgJDCbElA4E6FpJ8JfM2vW97aqjJm105CRVXn7w5QzU6Hi?=
 =?iso-8859-1?Q?kzkm89ntn21cqm5XIdzRLBdXK2hyMsHn6ovbapwNKWaVhsFMpKGQOusAH1?=
 =?iso-8859-1?Q?H225HfG27V6+K8vfxBF9SwW9Q2GBc4rP1vOc0A0to6vrQMZDxYuAANiR8E?=
 =?iso-8859-1?Q?HBZovdzGpgaPVdJ09c6fNt5oMmbg/fQ7rkB62tiODVuBnxjZt9S8zyfbZm?=
 =?iso-8859-1?Q?6cl75w61/mCP0xOKXjgX4ViRqetuS3MldVnJlUdTIdsgI/7RxTPk3BJyA/?=
 =?iso-8859-1?Q?mV59cdQ/a+AjV2Ti/GHpzamNB/nAX7RltAWtIe0klklDNBbeQcWx3Pu42N?=
 =?iso-8859-1?Q?2ZX+prLBv/V0x6ryZRUYRc+AFkYOxBOnYYM5uV/FG/Wcdqmdj7zq3V9Y+k?=
 =?iso-8859-1?Q?Fj7dMl+MuvZ6LUw5cUdir5O1ZrvKaptlegN7F6WXydrFSJBaYwFTP8pIcB?=
 =?iso-8859-1?Q?osXYGv+Ojk1yMMtCQz9f6tpklF6844yZ7f/GlBR91g5A06kzwY80nMhNJI?=
 =?iso-8859-1?Q?rZzT7nNMEUsiI1QV66Q6EQUEehq09HnAVZGGZuZrNwXSLANnslVCNEoZhx?=
 =?iso-8859-1?Q?5154ypAatE/gRWqrZx4T+pbJyLh/T8hiodYz6bydgyP5tJQ9ZEXqbd3Jpn?=
 =?iso-8859-1?Q?3ziMQrrPpQ=3D=3D?=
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
	JrtPxbCsPNvw0EEwUqqOLKn+8TDSdmg9HWa7w3hjIlkk2rbDyQDHp0jVWIfTm0wPIW0YyvgBdpEhw/DgdZ3c4mERmya0Sx9KiWwHPEpXPdD7ZVV2eHDuvBIaRBq5JsVAnzcNGjhcc8LNpAY9IUYNwjXVo2baOLRr9tXZ40EFU8J3icoyae5FM5DuSJzOo29FEnH6zb3vszOr7mUPolglGrzJ52tGpOGf9ISdWGGahCpdbUHfdMlbR88Du1WQ7nc88CohegscI1Y6ck8NgUQAFYuO2juDAtquHfPrS410SVAGkxLDNspxJDF0K0FT7tqRiEZubTCoa10VUT3XBTdL8g==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d0358e5f-8075-48c9-499c-08df5d5a23dd
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:56:23.9473
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lS7DnGCnZa504DPLkPoY8/YsSA2FPFTiCL4YGI8HfQ2GGxFs9n6VXLsnCJEHV1wRjJLcetDCuZu4jiecTJKklA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR20MB6848
X-MDID: 1797634588-ua7xcSozc6oa
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634588;ua7xcSozc6oa;<arouhi@sitime.com>;8c54d860f1f8c5220b7e0e2570bb05cf
X-PPE-TRUSTED: V=1;DIR=OUT;

On Sat, 12 Dec 2026 22:49:13 +0000, sashiko-bot@kernel.org wrote:=0A=
=0A=
> > +		dev_warn_ratelimited(sitdev->dev,=0A=
> > +				     "Failed to clear notifications: %d\n",=0A=
> > +				     rc);=0A=
> > +	sit9531x_dev_ref_states_update(sitdev);=0A=
> > +	sit9531x_dev_chan_states_update(sitdev);=0A=
> > +	mutex_unlock(&sitdev->multiop_lock);=0A=
>=0A=
> [Severity: Medium]=0A=
> Does holding multiop_lock across the entire I2C polling burst defeat the=
=0A=
> poll cache and stall the DPLL subsystem?=0A=
>=0A=
> sit9531x_dpll_lock_status_get() acquires the same multiop_lock just to re=
ad=0A=
> the cached chan fields, and the DPLL netlink get and dump handlers=0A=
> (dpll_pre_doit() and dpll_nl_device_get_dumpit()) call lock_status_get()=
=0A=
> while holding the global dpll_lock.  When a netlink query overlaps a 500 =
ms=0A=
> poll burst, or an unresponsive I2C bus where the update loops do not abor=
t=0A=
> early, all other DPLL devices, pins, and notifications in the kernel wait=
 on=0A=
> dpll_lock until the I2C transfers finish.=0A=
>=0A=
> Reading the registers into local snapshots during I2C I/O and publishing=
=0A=
> them into sitdev->chan under a separate lightweight cache lock would keep=
=0A=
> netlink callbacks and dpll_lock off the I2C bus.=0A=
=0A=
The fields are one sample, which the poll writes under that lock, so a=0A=
call waits for at most the I2C reads of one tick. The comment in=0A=
sit9531x_dpll_lock_status_get() says so.=0A=
=0A=
> > +				       enum dpll_pin_state *state,=0A=
> > +				       struct netlink_ext_ack *extack)=0A=
> > +{=0A=
> > +	*state =3D DPLL_PIN_STATE_CONNECTED;=0A=
> > +	return 0;=0A=
> > +}=0A=
>=0A=
> [Severity: Medium]=0A=
> As reported by Jakub Kicinski on v15 [1], is DPLL_PIN_STATE_CONNECTED alw=
ays=0A=
> right for the XO pin regardless of what the PLL has selected?=0A=
>=0A=
> include/uapi/linux/dpll.h defines DPLL_PIN_STATE_CONNECTED as the active=
=0A=
> input of the phase locked loop, and sit9531x_hw_src_input() maps=0A=
> SIT9531X_PRIO_SRC_OCXO to the XO pin so it participates in reference=0A=
> selection.  Unconditionally returning DPLL_PIN_STATE_CONNECTED makes=0A=
> userspace see the XO as the active input even when the PLL is inactive,=
=0A=
> locked to another reference, or in manual mode with another input connect=
ed=0A=
> (leaving two connected inputs on the same DPLL).=0A=
>=0A=
> Deriving the XO pin state from the PLL's priority mask and selected=0A=
> reference would keep it consistent with the other input pins.=0A=
>=0A=
> [1] https://lore.kernel.org/r/20261117021814.2220156-1-kuba@kernel.org=0A=
=0A=
In v19 the XO pin reads like any input: SELECTABLE while the PLL's table=0A=
lists the OCXO source. It is registered only where OCXO_SEL makes the=0A=
oscillator source 5. Where source 5 is PLLA or PLLD, the pin is named=0A=
after that PLL.=0A=
