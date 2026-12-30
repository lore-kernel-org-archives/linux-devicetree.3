Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.204.237.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595908;
	b=s+c+/6q/g/CiaHwFuvkA+2a+BlU7Rjm59q9hSRgYMai/LuKLuBgOdtSqu8rtxUWalq67
	 /hFUcn+NHND6IbzbmcuZNordemMZjq5OvpHCwIFSvPD3lfdDDNPGJ1pII9U+dqQw1NrDD
	 z6ZdEdciaND6yIb2ie1TwGSFmjJNRxJe9CI+pAFMwTmjjxbK71hQtyQXBP1JIfXssl6vh
	 djyHlWW5IRq5OEhqEXOFm8OWcBSI4PzjVjUT33SfKaSG3CGUOsdqCN5eYGbpKCkEakSzw
	 JL/ouIc1JYaCoddeMwrOa1kc9DDEmFW/LvrpwpBk8W/QQQJ/haBoiLbJ5tzTo84rpyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595908;
	h=DMARC-Filter:X-MailGates:Received:Received:Received:From:To:CC:
	 Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-originating-ip:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=H0Nh35UlFl1OP5md8f2EysXv1DIXriJNvN/+Sb/L/yY=;
	b=K/9VtXesLcpJVhlF9vGj6mUONj8WI8q/8A/Foevq63KG8ZRYf+C3ffVbbtAmNDQTHUiG
	 mE+iwSXi050Uy2zJdwumGVF1HEufY6zCMA7quyd2JCXb//C8XbmyXuNXMVl+IvbmtU3kn
	 y5ewQgaAbjbiVLPf5Oknbt/532ALdzlwJagtpE2rgqX16oN3T3bEtXrwWPk6SoMSnNiLz
	 sq+2nV8yBPmnWXpzJ5iImoBBwolVKE5f0zASBNQTK0CRlI4/1L5TMhD3yQPZp5jqFMxje
	 CJIPuITOKFmXS2K/dS3mfep/fvAHARAse3uPQM029K2XmcJ+ZdUyWP7G5UzHYUcJiQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=cqplus1.com;
	spf=fail smtp.mailfrom=cqplus1.com;
	arc=none smtp.remote-ip=113.204.237.245
Received: from mailgates (mx1.cqplus1.com [113.204.237.245])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7BBC0606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 01:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BBC0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cqplus1.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=cqplus1.com
X-MailGates: JQAAAAAAAAAaB1JwFxQIVm5xdGAUXTh/MnxnBh09DAYqfSAdbB8cMCBhNGF
	e
Received: from 172.27.96.204
	by mailgates with MailGates ESMTPS Server V6.0(70955:0:AUTH_RELAY)
	(envelope-from <qinjian@cqplus1.com>)
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256/256 kem=secp384r1); Wed, 30 Dec 2026 09:59:31 +0800 (CST)
Received: from CQEXMAIL.cqplus1.com (172.27.96.204) by CQEXMAIL.cqplus1.com
 (172.27.96.204) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 30 Dec
 2026 09:58:09 +0800
Received: from CQEXMAIL.cqplus1.com ([::1]) by CQEXMAIL.cqplus1.com ([::1])
 with mapi id 15.02.1748.039; Wed, 30 Dec 2026 09:58:09 +0800
From: =?gb2312?B?cWluamlhblvx+72hXQ==?= <qinjian@cqplus1.com>
To: Andrew Gaylard <ag@ffroot.co.za>, =?gb2312?B?8fu9oQ==?=
	<qinjian@Sunmedia.com.cn>, "soc@kernel.org" <soc@kernel.org>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>
Subject: Re: [PATCH v8 6/6] ARM: configs: sp7021: fix defaults and enable
 existing device drivers
Thread-Topic: [PATCH v8 6/6] ARM: configs: sp7021: fix defaults and enable
 existing device drivers
Thread-Index: AQHdl5vNLzNZ4hh5jEG6/JOh7+BYy7d00x/q
Date: Wed, 30 Dec 2026 01:58:09 +0000
Message-ID: <6a4f33c890c1481895d5972646b55ff7@cqplus1.com>
References: <20261229135107.209293-1-ag@ffroot.co.za>,<20261229135107.209293-7-ag@ffroot.co.za>
In-Reply-To: <20261229135107.209293-7-ag@ffroot.co.za>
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
