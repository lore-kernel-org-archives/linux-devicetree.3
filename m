Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974546;
	b=Tn68bhHxSrpOzJujypfZf01+iUOSAbK3J0p2hRLuw+eZG5qzcn9e01TCyNRVLRM/4fNh
	 uopDin4BOH3q9jGg6U2ckIqc/Yh/knoQxKPeUmSh6oi9uGg1e+xVDduc6hz3tF6wQACB7
	 YImHl5Wsjxy5m08iAOfZkeVxFTYK2e6cmnuduVBFtDH+2A4scNNp3SisASCLBdpp6+iHJ
	 GZXpizUCrg7B2MLNaRcBZx+BluSQsElGc8J+024tI5hI60DXmbcczjoUlEhhg/YsH+tK5
	 k45nFO1fHYcC4BiajN2A8p3ybuzEHzDcUKijlP9KdDnhQZw6RgBsA8bMzlrghCUDUQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PPjhAJ65/7ksB9lX9lZRUMmITbdGbTkjQ+HuSfi2kv4=;
	b=4ilCpLAkjviPcSbsTAZCTnqb2qq66djNXIa6IkdSrZVGqfPV9RXaOCGpU3z5jZcDJrWq
	 iwyew+/RA2qwliBXREiasru1Bw97uONGacyw/3qSxOgCEv2eznVd3hT37MnmWcm9orCYT
	 quGx3MSlM7GhphVPwd3wmcTkrp3siBCBk+sMIzAY24HNwG5R+TNgejKwXIgE6de/7GPjX
	 jAtUlh+A+taP/stoPHDEb8MeTjooSjyHU09Z4rIIXmLlTyWTl9RZ8Teb2qZ5QFnGlkrTB
	 EkkHFbk3VdOHdCa7/apdk8lcD2Jk/iG58CA3CWQnRryzcHYXysLRd+RsAp9/uyF8BlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OU8D7qAs;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E592606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E592606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OU8D7qAs
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdab617ee9so504085e9.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:22:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974544; x=1798579344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PPjhAJ65/7ksB9lX9lZRUMmITbdGbTkjQ+HuSfi2kv4=;
        b=OU8D7qAsbFLEJQNAUdr0fJL7ef+f/wWbG4+Rv8ivjXFnM0OIRSDv8DF3/7TwzfXZbQ
         bx7ZH7+N4a8h2ss/wuARKOlwtpqmezQ/e/mP/Sc64RDUvfktgoChTkXTORYHgq48ARck
         A0bMhblgwPMje/jSoIAR8R1aFXhnzi6e/fyelBt9AV6QsvB0yVLyaRcS8n6aYALPDcAZ
         txQVHbl6pFYp95S+PSHb/XTCGiK9Fxsf7W3VVkaABWSTtAiFa6s60zPKqFNNFIDhA3bY
         RbodTKclLsTa5rIwl8OeUinfBns6fSStzU2cPT0sMRFxY2tLtEGegPf8RTJ4emiynas1
         rEFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974544; x=1798579344;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PPjhAJ65/7ksB9lX9lZRUMmITbdGbTkjQ+HuSfi2kv4=;
        b=nzDf6guKwHeHoS2ifdHhyUidGT1wmuZ79YTanW8E4Mftq60V1rct8na++6kgn14gtv
         shQjUwtc07HPxTNPFOYrL5mvDLh8rhAuL6mkbNjln1v2sRMCL3vOekXuy+QAfFWELujR
         Ibszb3RT+By2A9vxPowQ7ecPBvIMluOgv4lYwBCIb7GV4Tm9bJ1UCiPAGhAjom9VBFDk
         EwddqhUiXFq3QH673M5DvkRRsy4bIq/rLoujvydKyUNvSFEUxt8XB1dB0htBaC4IIRXL
         Vrteg1Yx1UiIkhkcCaUr5nYm4q9B2f3FJpsI0xvJYQJ3fZYdssax+AzLT+9rBQzufyZi
         7LIQ==
X-Forwarded-Encrypted: i=1; AL+hErFdk9D0ztyu+DLjXaU/2BAEYir/RXJgRQM0Fo4TPfHVwORrovOVwaD+vnphqjQ4QYqLvk35BhTHf+zI@vger.kernel.org
X-Gm-Message-State: AB4q+uFHX5xAGVWWKSjD84QeLe6IbeA2/SIfkWYq00XxvxVTSeMEjlsi
	DdfC0D0iDhgpjzaUvqYKHumx4z/xdS8K7mQqXziGxzlwVXw5ua1lZYVW
X-Gm-Gg: AZFdTZcqwcyrG7TQedtWwkPdOsGNvLnytghaR5wEeu2kbdAjznCMJHhPvg2QLrKI5LD
	Fx62f7+CbL+tL4/4zY4IYYxhmLdwDAcc+rIunFmbz3AFSHYh+xFQO/IfhzNaRmnYK2U9rLEacxX
	DhahrQQbC1NdafKGA01Uo+JfQzDdbmQbo/s3Zt41N5DIa48mQ4FzGlFTB0Cz55gTAT/i/D7Cj/4
	RdSJw+JoM82LO6s3MO9frV9ZtvtTfH11Sry8JAaey+TTJIIVc4cozR6h1OpmllMuAyr6YnY6DO7
	Fv00tH4xQnumTVn5br4TJhbQdBh39UlohlK1TGZRLM0pI6gsp/mnJ7bbTdr82VnhGkurNNGGvN2
	KFk+rOISYobXvy9oP5OM7A9wDp1dL1io/rRLBGcIeet4vDNvCCKK9j1LY0I3MomTkZGcheYR5I2
	clj4KBuP0aNakb1w2Z5WpR3vjmRVfSz22xPpw7bHVk0yRi9GS2X+L/wXZ2PUlhwsbKin5U76m9t
	BFaoDJ/MVSmTWirVuwZjNpXTRclo1DeU9AB4GIDLOhn8ANob+FYfDDvxXXvJx+8CxGpyf3NJ+uo
	2/ovqBkDNORtPpgOn86TcexJmxR+f4dEDv+7F6IsJhoM4GWulM/h6SK1+Hpv61mpXZgsaKWpElb
	/1V+ADt6YR3RNRhEb4XRJi1IX8MMxPPYRTvVDwCEVufgagJSJBIR11nLS
X-Received: by 2002:a05:600c:4930:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bdcf89498fmr43958545e9.2.1797974544459;
        Tue, 22 Dec 2026 13:22:24 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm405848685e9.8.2026.12.22.13.22.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:22:24 -0800 (PST)
Message-ID: <d0da09a2-6272-467f-b3a4-68abb242c19e@gmail.com>
Date: Tue, 22 Dec 2026 23:22:22 +0200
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
Subject: Re: [PATCH v3] dt-bindings: media: i2c: dongwoon,dw9768: add Giantec
 GT9764
To: Mingxuan Guo <gmx472@qq.com>, Sakari Ailus
 <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <tencent_D9A0A9BF766957BDB9C77A8EFA5941993908@qq.com>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <tencent_D9A0A9BF766957BDB9C77A8EFA5941993908@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

For what it is worth, this works on a second device. 
The Motorola Edge 50 Pro (SM7550) front camera has a GT9764. With

	compatible = "giantec,gt9764", "giantec,gt9769";

the existing dw9768 driver binds through the GT9769 entry and
moves the lens, with no driver change. This is on
v7.4-rc5 plus SM7550 support that I have not upstreamed yet.
