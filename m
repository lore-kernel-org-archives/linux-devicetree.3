Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674392;
	b=NBYzVarjkZus9k0afHKAodVZJotEa5mZaWe1iv45J5Y0oVScYCF4u9HaNS/q2Lj++lhX
	 VF6EUYS7JLcasYHD4mrcdlI7WNRZuFT8Llznfm5sUUgNV9jby4SaviPNdvduZK7Eeor1J
	 KyO6AGRQYZNoUajlpd32E52/2EdTMoJyYfQqrQly47TQE+sbtKO/vDg7X6YvPC/JMsE3S
	 XUg3yeZbeu2ZciU5x3+zZuLCNCIJtvhXpZYukQpCMDT60gw6V8SqV5jJ0QZmy6yZY9Xx3
	 cuePpbxd3GMPjuKRoz+W4lngoqoPhNkdb3GHRCwkThUgEGysgSuyKlWrjUgXCcOZv+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tJ5UuFxUMLB2XArg9yTybVgfHVSWm47bDoDb1cdPkMU=;
	b=UXvYu/7aiWxB6GAJ8kmEcyRahQpGUCUys0lfw1E3LrHM0hz4QPgPoBnHKcOhe3xViOqX
	 5u3jnqGSD9WhEiKQC0FmbFzH3W1dx4Tt9F9cu0GejvzNov3+Zc5M/Qy+9NLsm8Su3ttFX
	 f5gky5vyNJkYyR84YQanayw6R2bngBNMFme4+iHKcQ3tLit2o7xZBzuW8h69AVQ1afslC
	 /V6yuRAadj87emTgJncvFNo6YLL1eaCH5/8mjibktNnv9GYt9YdNUiCTGtC1u+L75Rt75
	 k+hIjR9MtFKd+NrS/F2J5OvYQ/Al8PG43l92oz40Qi1faSzzCoymA5rK+4UZ4EeJYxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=QQCO3+wv;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B30606A31C
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 20:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B30606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=QQCO3+wv
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so23228215e9.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1796674390; x=1797279190; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tJ5UuFxUMLB2XArg9yTybVgfHVSWm47bDoDb1cdPkMU=;
        b=QQCO3+wvsEASWt/m5XI67fShalRU4EeA4lTWP+R8QSEXEAVKBwN1fZRWwaFt0eKh/v
         59zkDXnEk9w2BNwVgRLhpt6YXmS8w13TVHJac9QX6Bn6a2Nqj0xzTiHu1ysS6Fit0ORU
         kzdrCiK84bI7vlxhTLNFfAbLaGf2lCXmGMFgrLZIb5oxPnSyKJu4+8oLmNlWxnvtTw14
         jOenVbKCEKDS9hHYFSpKn66WApd46N018xyS/MJA/LqyYHKenMe2Peo6R+leFM41pcWg
         25Bq4x92uWHv41HaLnYZVKmXI/kD4EfXpvta1ou0f+/QQushGjkTLdVczAyqxUI3CxDi
         KflA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674390; x=1797279190;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tJ5UuFxUMLB2XArg9yTybVgfHVSWm47bDoDb1cdPkMU=;
        b=oDQvnV0Mbj8FNqDT+8eVp5rDLoi9LyAe105/3jCV9SXxLnL9ima3ceISaxIAHHCDrj
         OvRzWo2POQjcmYRAZaf99qD3kNVw47xoDbE4u4cBlcd6Hdh4nOI0DfOcgSTPDImTqnNm
         AQaiYIDw2pjN5y+YLSVwNTBlgbcLL58eIueXwf9lpM7InauJDWaI15jt2RanjQezCPXH
         qLG8vTBYZMMlu5zE3kIhoF2/8ixTB5KTuh1QBMXsb5sf/iPkoUmxOpskJFfO0EooQUtb
         3AliIkSRXm6mkPPPK3pA+14wtfgX2fKt1lrhQ3nzTtorzE0/jPHNfJGVpT4yDIVC8MSN
         7FUw==
X-Forwarded-Encrypted: i=1; AL+hErEYDMHQafcnb0G4f1nBoJV9NUCe3PEdvuex3IvTEZhHIAC2q/B1sTO6PQn//0UQiOb2y1pm3OF1UNEy@vger.kernel.org
X-Gm-Message-State: APuU4Z+KZhISftkAkiiJi3OVCVx/QNkXuGy1PEWSi2bx5gLJgwHq0bVu
	RkoOBQC436aIcQXUkaEFiVB5Q8rVB9QvrueSnUBof+W9gVBQ3i6EFxcMZ7HtUkdZrxc=
X-Gm-Gg: AZFdTZcHCytRTrWzxTHv2UyCL48QXQz+4BefzaCBvWi2r06fOtBnFuLE5Txdo6jnt6l
	rq5XJ9ZZqj8/u4bzndHEQl+bYNbSsJQtF5wp2hlyTFiDvCqMnCN0QFNkNETSHcPE3VNetLJe3m9
	exbzHX/Vb89IIOmJHUHNXMDWUBFBmITwzI3PmlktU26jvStKbRtwmHGQ0S8aECVATdY0it5BnX4
	XyRMSDzw2+puJsFu6RBWhpCu6JZm/IMdWgDoPgv1E+aC/TdtrHVfL6pUNNJb9RW/i8IIUwVnGQa
	03a9MBqHFgF4XEle9vEf6vZ4cB70XiK2BztuIvfcsThCgVRtTRknnbwDN0iaHE9cKrS04UbMSmC
	7p1fOReM/VmOWeVSiaOMmqhIZxI79E2WC/2hRLSA4MmkwrgZs+XStsCM2Npl8Sypw7XL05i0OJ5
	YzI9XYEAEkUiCHdZW3kUefwDeEusUpH1APThL+um0Jz7zgOK0W5dmZet7ncLxOUHhnxkIokvGPR
	iS7jL+ZsU7FsSVWWKIJsQ2b+ZkuBF2pdXP/CGtrl21DrP6SThJ1QvsRRCcvi1vVvPGBdLOCFnIU
	BFtfIHZu27o1fFRl8VuJNj1DuLUSwUL14s8=
X-Received: by 2002:a05:600c:3543:b0:4a2:a9:ed5a with SMTP id 5b1f17b1804b1-4bbeb8cf033mr229142835e9.8.1796674389808;
        Mon, 07 Dec 2026 12:13:09 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.35])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm25323467f8f.55.2026.12.07.12.13.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 12:13:09 -0800 (PST)
Message-ID: <59c8a7d6-0a8b-40b2-910b-493c913493f2@tuxon.dev>
Date: Mon, 7 Dec 2026 22:13:06 +0200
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
Subject: Re: [PATCH v7 10/18] nvmem: microchip-otpc: add tag-based packet
 lookup
To: Varshini Rajendran <varshini.rajendran@microchip.com>,
 Jonathan Cameron <jic23@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Eugen Hristev <ehristev@kernel.org>, David Lechner
 <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261202070458.87970-1-varshini.rajendran@microchip.com>
 <20261202070458.87970-11-varshini.rajendran@microchip.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261202070458.87970-11-varshini.rajendran@microchip.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/2/26 09:04, Varshini Rajendran wrote:
> Add support for accessing OTP packets by their tag which is a FourCC
> while preserving backward compatibility with the existing ID-based
> lookup.
> 
> The OTP memory layout can vary across devices and may change over time,
> making the packet ID approach unreliable when the memory map is not
> known in advance. The packet tag provides a reliable way to identify
> and access packets without prior knowledge of the OTP memory layout.
> 
> Two offset encodings are now supported:
>    1. Legacy ID-based: offset = OTP_PKT(id) = id * 4
>       Used in DT as: reg = <OTP_PKT(1) 76>;
>    2. TAG-based: offset = 4-byte ASCII packet tag (FourCC)
>       Used in DT as: reg = <0x41435354 0x4c>; (tag "ACST")
> 
> The driver resolves offsets matching valid legacy selectors (multiples
> of 4 within the packet count) through ID lookup, falling back to tag
> lookup for other valid values. This ensures existing device trees
> continue to work while enabling new tag-based access. During probe,
> packet meta data including the tag is read and cached.
> 
> The stride of the nvmem memory is set to 1 in order to support tag based
> offsets, comment in the header file is updated accordingly.
> 
> Signed-off-by: Varshini Rajendran<varshini.rajendran@microchip.com>

Reviewed-by: Claudiu Beznea <claudiu.beznea@kernel.org>
