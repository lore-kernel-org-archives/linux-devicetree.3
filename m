Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192184;
	b=pSF3PVC9FBGgU+8wsFdpNCPbcKuuuyFwsy0ZeHRjE1lSj1dT+n3KG7UwHbWqsQiNcucT
	 uYuUioqkQWAc80yPVdvLqVIbAiTGKDhqxIzKiJv/l25T+hjtWCo6xCp7vUD7CSktB/TKr
	 BsIhdpzTu9MofkEha3F9gZ+KFLjYBk43RLjmIrH8dICENNvoLxOzvEbBVOjTEH6ds1BHE
	 vpMSrOLtTFVpXsT8PxGlbi7KM/mWy6AetzotXdVZzdy6YEXmbHTh/LG9joJReJn0XErJF
	 3ojknW0vv9hFcCSPMT16Ic8sk3EQjWx9hcrKKr5PfrpS20FymxI+5wydbAta9n1yauQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192184;
	h=DMARC-Filter:Received:Received:Received:Date:From:To:CC:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:User-Agent:X-Originating-IP:X-ClientProxiedBy:
	 X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=v80q1uOaLk8U8cnMC7I79Dhb7YNIEZpF4yl+X0OBsB4=;
	b=L9d/LIOTh00R3uhQ7Eb89noBTY5crQxUh+Exqn3huJ67vTgCKhGHdQFD/sIhRLUTm4h2
	 ANj2PCKRvZ0220yTSw6QTDdLjuskefzkXaMNaDcTX7Ye6wu2m7efasnPe7GHIDdzLYMm5
	 s7+mzH6tdE0i/KX1yUwhOVoqaMEVIEja4xUXzAE+Sy8hMt81G/T99D6cJlvE2rKiirsL0
	 fz7JXtnEA8OMyysfP+wizlLaWdUU8f7L1ZgqKed0BhSwoUQW6v9Gw8OK14TbpHaRd1Ik7
	 EYssVsLM/VKXMWBoNEpDs6laAPaah/wgtTqYEOQhEFxHWF9TZOcoENQM5KRCLaikHSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 112C0606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 06:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 112C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs55.andestech.com [10.0.1.155])
	by Atcsqr.andestech.com with ESMTPS id 6B26GJjS079281
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 14:16:19 +0800 (+08)
	(envelope-from cl634@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs55.andestech.com
 (10.0.1.155) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Wed, 2 Dec
 2026 14:16:19 +0800
Received: from swlinux02 (10.0.15.183) by ATCPCS34.andestech.com (10.0.1.134)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Wed, 2 Dec
 2026 14:16:19 +0800
Date: Wed, 2 Dec 2026 14:16:18 +0800
From: CL Wang <cl634@andestech.com>
To: Bartosz Golaszewski <brgl@kernel.org>
CC: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, <linux-gpio@vger.kernel.org>,
        <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <tim609@andestech.com>, <cl634@andestech.com>
Subject: Re: [PATCH 2/3] gpio: atcgpio100: Add ATCGPIO100 GPIO driver
Message-ID: <aw-3ssW26pQby_8E@swlinux02>
References: <20261116040914.368298-1-cl634@andestech.com>
 <20261116040914.368298-3-cl634@andestech.com>
 <22ifazqg6afr6rcybqg6foah3v554xu4px2c4et35y5xzpg74h@kesthgcvnlgk>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <22ifazqg6afr6rcybqg6foah3v554xu4px2c4et35y5xzpg74h@kesthgcvnlgk>
User-Agent: Mutt/2.2.12 (2023-09-09)
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs55.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:Atcsqr.andestech.com 6B26GJjS079281

Hi Bart,

Thanks for the review.

> Uwe would probably say you should only pull in the individual headers that you require from include/linux/device-id/.

Dropped in v2.

>> +             .flags = GPIO_GENERIC_READ_OUTPUT_REG_SET,
>> +     };

> I think you could save even more code by using the gpio-regmap helper here instead. Could you see if that's possible here?

As discussed earlier, keeping gpio-mmio in v2.

>> +     priv->chan_num = CONFIG_CHAN_NUM_GET(cfg);
>> +     if (priv->chan_num > ATCGPIO_CHAN_NUM_MAX || !priv->chan_num) {
>> +             dev_warn(&priv->pdev->dev,

> Use a local variable to store the adress of dev for better readability.

Okay, used a local variable to hold "&priv->pdev->dev" for better readability.

>> +     priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);

> Use devm_kzalloc_obj(). Same elsewhere.

Applied in v2.

Best regards,
CL
