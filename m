Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203588;
	b=DH10+T+Z4F4yIQAACXHWQRGAXyxUKSuNuUni+JKfqdGMdj2X25senpTcE+jd9DKuxGL4
	 bwAgTekhicscH9vf4na5Ci+nX0QdkLJA3Y0D4Ux8TXaY/hj300JRQ98sHZ31VahJ6k2vU
	 LCHu8GV7UzbMZD1mOsUk1Pt6g9M+Rkb2bkR0CHW9SZJjzzlnG4CxmzItPNgzuH5OqzOGM
	 C2cj/M/IVssb1h2s54iu9sgJaFOcITse0YXnFUYhtuKmbv5pVDXZmzDSrT9DDzhbO+sOM
	 /r4WdHeSMQsOvChqJZLUJUUwNA1YDaBusbhL739i2raImFmDCVNltkmeKw2Ke55QbWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zdYagZsFLVGk9KEDCYdQmSjtwfKgPtD6ftZYDlAKeQM=;
	b=Q2ARD3am8QUQwJ85Un7r9G119+63vLl0DXW6xOjPb0UjF7+bMNlZcssC5o6vuPMFGKNL
	 L6LdRbC3Sg2M8OWSNA4XD1bofVvi7S9D0WqFziCOwGzkaeJZvNG8P1hLlDCJKDIBBWR8L
	 EznZTolxWN4yuJp/ocwSGRXHte9QGIY5SLhJ8xu3q7SHk0xLqMeq2vvGvzfljN6jOvLv5
	 d5gMHQMF6H8xWROqJ/PiCni1NuAzqfuZzd1Bi4Wc1RST/Czt2dbG6CqkmGfDUi7nTIZJi
	 fjz3kMhPUCtV8WEMSl7t6pg4GwY78EstdoSgJbMdFkgVyL6MTM8worCXCawESEQzKdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9Xvxu3B;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A19606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3A19606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9Xvxu3B
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so18294685e9.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796203586; x=1796808386; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zdYagZsFLVGk9KEDCYdQmSjtwfKgPtD6ftZYDlAKeQM=;
        b=T9Xvxu3BLBp73HT9zG5BdTPmfTs4/bjMgd2rnOV5LgQMvVv/pDzHcAoD3JeiVl5CYs
         9wSvzaSQyd08dmDSAXWtXQ8hIMP6Ab2NAKHH+BONvfP7e5x/FEcEsL/D1IASF47w9XyS
         vAYU+ztezytrsNiwItq8TqMZsqJs/rZ+lyi4waxEF8q4Rs8bqqCDz5s+/2/DxZYThRG+
         dVQnQMVC5OPL/ikemEHyK1kABK9aD49xN8OSD21NcxWZHoYQ2Xt5sX+lVSeUfgdJEabn
         fdALWfpcBOujrrqg/gFwPl+0jYXBQnhatckxPDWAMX3SdWhYMG81JC0PTSP4Vlm5aQix
         7p1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203586; x=1796808386;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zdYagZsFLVGk9KEDCYdQmSjtwfKgPtD6ftZYDlAKeQM=;
        b=dfeo3jsFY97dkaDYCdSQg/4iQsuUp4edSL/d1XX+UlcBwtSMynf6eobWpmKy5kYK/0
         WC4UmML9+W0PbY0R9Sx1l8mGnNeEBzAJUT0pnbHgSafQuX0RiGMkZNUjYtvhcQcRMZdO
         shYJQJDaH774cOfmu6tA4ir00S+Z7tLPPKRDEGARJCDrWCRNG6B8LCWdgKHOOSJzcARw
         xkcP9UOZd6ipOYoWGbG3Iy2wtykOnH7jxf69Lc9qLfibgDK21n6mooIQrG8CaBOBJ8Jx
         ijt/Wb8uHFl9SD7RwfjuIDfG+N/s/LsMPyzaTsSS5HBtnMgznET4EzF+D9oevj0b0RC3
         eh9Q==
X-Forwarded-Encrypted: i=1; AL+hErG2m55GOzqnWcAO35rgnIi3a6daq81EieYZv6qYVlwEZIU97YSyO79UuB0UEL9NTxwxo430h+P2i9wT@vger.kernel.org
X-Gm-Message-State: APuU4Z+b8ToJwOoudd+xRR7T8f07DF1VeLPb7xrIx3xOssHF9BsGPHZA
	xKwcWIqB04F+DGM4y1eJI/xzeKCpx0/9fePdX5iGMSpFG1RXcsSU0Iqs
X-Gm-Gg: AZFdTZezSeQ4wyQuK24gX/3fqI2bpyxYniBr3eXXn9urzBBloaN44Iv54f3RlwIRlwf
	Tmy7R+5eCm6wn3qHxHHBYFzT07oKwMdDkMeQHjJhX0NM+JGE7l2P4ChGEqvk0G7pjdlCqfOEObO
	XL1Ir4Er3Y2cCc4eGWA+vQUAloOBFif1HKBcYzEKHf2rSSx2jWVX6jgY/vE0fqTWpgAo/ntZH1w
	oPPh1hTfoLfZcNjq+eVz3HUybuAXOxqw51jDjV+uTaxvAnvxs5rFnqFkrhLs6HoPKKIkd+jTXah
	Dx+JxjwkiZWja3JMZlzocc3+hMkcHZLK2bmW6NUBjPgTGCyNFgmZ51BlpU7cx9qRNYC1jqOLB5I
	B6NYPb5925Y0BkQv91NXMeBM0SSL9fy01VcAjngzhX6Ak09pCEPrQ+6j3sK1QvzN+ikOMIMwcZO
	jTqgDPX/+dK/6nLs+7bV1VYrxRMsdl1GdeXC3BEPAPEpxvheGzJ9JsEn7K7Lf7EcZG3fYSeZ49h
	x5UL5Ap6BAwnB/uw6rHSLcAXl3zUuiQOUjifVC5DomTrx1+nrsIS5EPF7SImgNwidoy5VjaBG1W
	kP9gUiBYhrplyQF2atFJjN2h/divciWHasacaVkn3UL0sag1tEYJ37gUL87J5DAwvU9gTm8yqbn
	hhEZseckR47ZxDBZI
X-Received: by 2002:a05:600c:2191:b0:4bb:7f4a:63eb with SMTP id 5b1f17b1804b1-4bb86147f3fmr685511815e9.9.1796203586271;
        Wed, 02 Dec 2026 01:26:26 -0800 (PST)
Received: from [192.168.15.3] (83.8.143.7.ipv4.supernova.orange.pl. [83.8.143.7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab5ffcad11sm73772536f8f.0.2026.12.02.01.26.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:26:25 -0800 (PST)
Message-ID: <9c2f7724-292e-4b55-b900-419baa8b3d3a@gmail.com>
Date: Wed, 2 Dec 2026 10:26:24 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 21/22] ARM: dts: BCM5301X: use gmac2 as the CPU port
To: Rosen Penev <rosenp@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Hauke Mehrtens <hauke@hauke-m.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261121002603.25254-1-rosenp@gmail.com>
 <20261121002603.25254-22-rosenp@gmail.com>
Content-Language: en-US
From: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
In-Reply-To: <20261121002603.25254-22-rosenp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

W dniu 21.11.2026 o 01:26, Rosen Penev pisze:
> Port 8 is the switch's IMP port and connects to gmac2, which is present
> on all Northstar SoCs. Several boards with a single CPU port use port 5
> (gmac0) or port 7 (gmac1) instead. Switch them to port 8 and assign the
> nvram MAC address to gmac2:
> 
> - AC87U: the MAC address is assigned to gmac0, but port 5 is disabled
>    and port 7 (gmac1) is the CPU port, so the interface that carries the
>    traffic never gets it.
> - SR400AC, Luxul, R6250 and Meraki MR26/MR32: port 5 is the CPU port.
>    R6250 had no nvram node, so add one. gmac0 got et0macaddr through the
>    SPROM fallback, which gmac2 (et2macaddr) would not.
> 
> The Meraki port 5 fixed-link only repeated the bcm-ns.dtsi default, and
> bcm-ns.dtsi already describes the port 8 fixed-link and links port 8 to
> gmac2, so drop it.
> 
> Boards that use several CPU ports, and boards whose MAC address is only
> known from the SPROM fallback (Buffalo WZR-600DHP2/WZR-1166DHP/
> WZR-1166DHP2, BCM953012ER), are left unchanged.

It's some huge mess with all those
label = "cpu";
and
status = "disabled";

We really should not have any of those. Just drop all of them.
