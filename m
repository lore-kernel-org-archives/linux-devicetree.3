Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.204.237.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595881;
	b=U3lg7WSB938X7CxnlvP2WPa4Y35pbuppLIQ0dRiVFVrLlBRXGnqqz+rwWu2Z87qkkaSe
	 W+0fGbLN8SdeDMszu89RZZr0geL/URwLl1YoU0AsTweM1GFgLC6pW0e0TmoLjdISACU2E
	 uJTDA3OIwCnYoB9MALORIiYeVhWKYG3XrMTSy/Zsa6ScpB8p0GAI7KP/mRzbCafLz9GKm
	 XCJ6uhaBrTftQFYVM/Tv76AToyYG72xTN3my/SSR8y3XjNc+Yb/fDQjXHbO0sPjNwqgUz
	 7aAP8X8diahJw/m6yVJ+0siT5QgzI0QbgP2nXo4+IOffiR1p6rbvAH3vpr5kbyo+wjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595881;
	h=DMARC-Filter:X-MailGates:Received:Received:Received:From:To:CC:
	 Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-originating-ip:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=H0Nh35UlFl1OP5md8f2EysXv1DIXriJNvN/+Sb/L/yY=;
	b=Lx9JVPmsVdxZTJpiBCS+hzUrmmo7XCmsmZ+wI8b9NzfbrGPpOAxycex67TVqUdnRfhFZ
	 zZP0S/4WrZIIO//iehovqc6eUrUAYLNyYu2JqxffxMe6KsQsOFfJ+n0frI1phGG3ahC0y
	 kw7mAlqiaS/fOJXxDH9Si6/o51ZKHD93j4hOQZcF0Cqrf8vB+GeYpUAqxwDPboe67MWA4
	 XUKkx8U37SCCmm2ZAvrDo1E1fHpIbX93GhHu8Vd6phZUI/dfOgh2FSPlpXqVZf4MG3/Mn
	 7v6XdMxvPO7r9ztlT2rIwvG+LSiGHthFnvT6+XStcnEc52WTMGlPrwPmd6Qi7tE8hZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=cqplus1.com;
	spf=fail smtp.mailfrom=cqplus1.com;
	arc=none smtp.remote-ip=113.204.237.245
Received: from mailgates (mx1.cqplus1.com [113.204.237.245])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95F36606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 01:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F36606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cqplus1.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=cqplus1.com
X-MailGates: JQAAAAAAAAALAVATDiMEWnoGbGMzTXwoBj8KdhZ3KAN4dnsMS0QcLHgdfWZ
	e
Received: from 172.27.96.204
	by mailgates with MailGates ESMTPS Server V6.0(70967:0:AUTH_RELAY)
	(envelope-from <qinjian@cqplus1.com>)
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256/256 kem=secp384r1); Wed, 30 Dec 2026 09:59:04 +0800 (CST)
Received: from CQEXMAIL.cqplus1.com (172.27.96.204) by CQEXMAIL.cqplus1.com
 (172.27.96.204) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 30 Dec
 2026 09:57:42 +0800
Received: from CQEXMAIL.cqplus1.com ([::1]) by CQEXMAIL.cqplus1.com ([::1])
 with mapi id 15.02.1748.039; Wed, 30 Dec 2026 09:57:42 +0800
From: =?gb2312?B?cWluamlhblvx+72hXQ==?= <qinjian@cqplus1.com>
To: Andrew Gaylard <ag@ffroot.co.za>, =?gb2312?B?8fu9oQ==?=
	<qinjian@Sunmedia.com.cn>, "soc@kernel.org" <soc@kernel.org>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>
Subject: Re: [PATCH v8 5/6] ARM: dts: sunplus: add Tibbo LTPP3G2 board
Thread-Topic: [PATCH v8 5/6] ARM: dts: sunplus: add Tibbo LTPP3G2 board
Thread-Index: AQHdl5vJWV/MaOt+ZUmZVw82avBCRrd00v7Z
Date: Wed, 30 Dec 2026 01:57:42 +0000
Message-ID: <a09a87550cd249609eab9b7bbbdc9244@cqplus1.com>
References: <20261229135107.209293-1-ag@ffroot.co.za>,<20261229135107.209293-6-ag@ffroot.co.za>
In-Reply-To: <20261229135107.209293-6-ag@ffroot.co.za>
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
