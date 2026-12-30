Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.204.237.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595862;
	b=LfbvaJWymR8ci3hTC6c0YIB3uC++arewUdPlcOSOwtKr3sx2s/6rJUw2+fewPDExU6Ei
	 h8otopzp1BtKuu5ek0VCve1kfBx1MJwrU3RaLNA2oPzuqmp0a9Lt/Ohao92Os0whFBnrU
	 ABsAhO85xOpYwXNKnl37+oflPzufBLGf1Ix7TgbDfMx8V2xCB7JlQzPXyzWD0CtXtxzeq
	 yp6MzH4jWJQvydkMPmw1KF0zwrhjKEzObD+kxR1HJDXXk7EVWylCUHXR4ZJxC8aO4zAgX
	 9tdpVvKTfFvh02W4pzB+JEmLU9njO3T963ejHmC785LinZCELczXb2poVZ5sLf0zVPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595862;
	h=DMARC-Filter:X-MailGates:Received:Received:Received:From:To:CC:
	 Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-originating-ip:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=H0Nh35UlFl1OP5md8f2EysXv1DIXriJNvN/+Sb/L/yY=;
	b=lWuhJyCC140/DUWNkLmuXF/GeoD4QUpmAyNbDpNGzKV8cNjyhcsvaJEV42NLHYnaRzjH
	 3GehjBSLpML02pBZoZQZJz/rf1ocwr4Wa6uLxQrBQ8MIFu/YtamtYZfNsCPMPDXdVOwMK
	 jIWenIIfxkCRJVIyvXxQy3+PHv9Bp/a1U6OrtW4/HGPLsLGPzaIH86JZc++RmIOp7Bdih
	 d9xexf/hX3inWPhYukjA1RHRjpIgcajVlwBvpck7jjQrGKHYTLLA471swdf2DpHxg4t2B
	 G/Dd8aJZA4YrnF+tZYCD+55/YPUtLN6Y3rqXZlWshwi2+oUQY0lQwZiHpmOgxIWLikw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=cqplus1.com;
	spf=fail smtp.mailfrom=cqplus1.com;
	arc=none smtp.remote-ip=113.204.237.245
Received: from mailgates (mx1.cqplus1.com [113.204.237.245])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 327BB606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 01:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 327BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cqplus1.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=cqplus1.com
X-MailGates: JQAAAAAAAAATHgVjKTEIVWQqYg0XHioNb3AabyMzfD1gDWYEQnJrI387BX9
	e
Received: from 172.27.96.204
	by mailgates with MailGates ESMTPS Server V6.0(70947:0:AUTH_RELAY)
	(envelope-from <qinjian@cqplus1.com>)
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256/256 kem=secp384r1); Wed, 30 Dec 2026 09:58:08 +0800 (CST)
Received: from CQEXMAIL.cqplus1.com (172.27.96.204) by CQEXMAIL.cqplus1.com
 (172.27.96.204) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 30 Dec
 2026 09:56:46 +0800
Received: from CQEXMAIL.cqplus1.com ([::1]) by CQEXMAIL.cqplus1.com ([::1])
 with mapi id 15.02.1748.039; Wed, 30 Dec 2026 09:56:46 +0800
From: =?gb2312?B?cWluamlhblvx+72hXQ==?= <qinjian@cqplus1.com>
To: Andrew Gaylard <ag@ffroot.co.za>, =?gb2312?B?8fu9oQ==?=
	<qinjian@Sunmedia.com.cn>, "soc@kernel.org" <soc@kernel.org>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>
Subject: Re: [PATCH v8 3/6] ARM: dts: sunplus: add PWM, watchdog and MMC nodes
 to SP7021 DTSI
Thread-Topic: [PATCH v8 3/6] ARM: dts: sunplus: add PWM, watchdog and MMC
 nodes to SP7021 DTSI
Thread-Index: AQHdl5vCiyQfa6zlNU+wcGSdBvg2I7d00qfc
Date: Wed, 30 Dec 2026 01:56:46 +0000
Message-ID: <a1e8f7d7f42e441580f52bb6f34e72b1@cqplus1.com>
References: <20261229135107.209293-1-ag@ffroot.co.za>,<20261229135107.209293-4-ag@ffroot.co.za>
In-Reply-To: <20261229135107.209293-4-ag@ffroot.co.za>
Accept-Language: en-001, zh-CN, en-US
Content-Language: aa
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="gb2312"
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

QWNrZWQtYnk6IFFpbiBKaWFuIDxxaW5qaWFuQGNxcGx1czEuY29tPg==
