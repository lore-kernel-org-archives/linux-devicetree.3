Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533693;
	b=BoEp2fYgvv6PAD7qsL4xcoQHCCjV+dObS0C/pFkJa9sav4VR8vhb/FWCZ0Ee44qodB44
	 wx5yvc9gAkEY74m82+BAoCFM9IaF1/iQMokzzAwaTeiHc3XGtqDW7gL/JZNShQJeFgydH
	 Kj5zMAIU96zL66Eb501oFTPkLX34pGroH+stKfgnsikEQOZR2apNczFyHODkt0DD3glJn
	 L6mzyarTsHBiCGwKHH00gU6u6xSnJzKK6sbZa4RpGpQBxGfRzDzZgO0NIM5rCUKrVMBer
	 1LCRUCq75LgSV6Z6tTjyMMNykKeCLc8U7n0Xv7MXUeDLMRIZIeqLoxTsLic69oIObtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=8IisWScpWJrZ7ZbEzaoSqqLh83nWcuagMwv3N6n0sZI=;
	b=LV+NTkajyznWEOMUw+7QUyhHbF0jF+BtM8+7K5gxxgOGuuPEEvLz6qdH4oxZoYl//hYk
	 jpMw0MZwbTeb1TiEUrHat/fK8bTURfx+86Un9kTOGvD23aVsWhWqzKrjKbPXJeYCtUwwY
	 bgHuSD5e6Drf00VZHblv5P+kKl4KhFgEvIN00j307JYAQcT2OxyiAxgL6SNaIAU4Ji5D5
	 Ot8tF8cqXoknnFAjvwN1Ee3dpnB0II9hpFT13/n6XlMwKoEd1Xe5sYSWF8aQzQTM8IXAj
	 338DKMk2il7so3J6MOu1DI1BiF+lI5pnsq5VhdO+2kG87CJLfjicCMkbGldPkLx2gJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eaJ8KmFe;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84C9606A33D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E84C9606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eaJ8KmFe
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so9105825e9.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797533691; x=1798138491; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8IisWScpWJrZ7ZbEzaoSqqLh83nWcuagMwv3N6n0sZI=;
        b=eaJ8KmFeUD0/Adso9KCyzRo5NNYLJvKTWyG87tK1/BHQ7J86BX9kOXfnrKDDz3qrs2
         At5rng9XIKfO5BL+ppHlAyJUdvsC3Y0FeE/+VahDv7l39QXquPcoG24Mc+XcWckpjD2/
         xfk0WdC/MJBGdeocscKc11j1ImdcYh1nOzPZO7GAEnFL/8cNvBe4Vnxk4jPEMwjgtmqF
         eXq7NMxog4PxV6nfmEvY8/c6MF2KJc6cZaEQ2oaLnpqzGexYT8syGJ0LLszOA7IKL7mT
         62GpRhDvOtWugBTfSFgnEIrhK4mXCvPII8MbX7ERDvNzhM1x9IkFKN0AZluyIaI17zaf
         7zuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533691; x=1798138491;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8IisWScpWJrZ7ZbEzaoSqqLh83nWcuagMwv3N6n0sZI=;
        b=tA4NaNrLECPiS9bjG2hMbb8ZXSwjy9vgb8sHFE6z/syGkUI90LZ2L14I3XepDtY4jk
         CGUwWoMjvwQKXjtlqYKyo0clG2CVNn2HS6LL55hCSoC/op7siQySX3q4anWDqFsezt3z
         1A5Kakee+oG8lK/++TRRF2v6nqGcYfCanmLQH1NHmASFhHGGMN5msl61LJrZfc0NynM3
         sIp0eaoLxydrKPAtisT1cmH0as10SgqfKmkD2pL2ob7nsQFCUBkxSOXt4pVhWUtlAJQp
         7C0Jy0wLaLV5AC1AvHQUDxQ+Gxzn6K69rq4G1vrP/spDp3VhzRj74msZOdbwQBdFnWpP
         ebXg==
X-Forwarded-Encrypted: i=1; AL+hErGX9EVyNjh6ckQ39jamGopCuUxwjV/XdyyTJM1plk7Fgc+/tHCF7tKol5jNgOC+8RC/evMSmN8QrSB1@vger.kernel.org
X-Gm-Message-State: AB4q+uE845NG1kF6Ocq3YwaPTr2fpzCOElUhbtsHeCitoewoMq7frbK8
	R+94eTZB904Zju1GMZ3dpSi1vzfkGIE8W5apMV2NFTnoH9nw4w1RkeHmOXd3/glT0Cs=
X-Gm-Gg: AZFdTZcuQZcwllpkhlqX7zjGVaxHITbvM+TBNjRa5SzqAyguj8d8KKaBFYtEYMDElGD
	015siLZtP0vQJyWkMM6q1cDOkXy2VwUmoVZ5tn39EFYztHxwJDTuDCfOe802H3GXbxgG6UfmFn2
	FTH5anfTavaFkTAXxkIEJX/ilQM2/221MFIrWxFGVP6fGYijvL9oPsB8S6pFQZ2ZAzSWNodNicM
	0PE55PcJEpt9A44YCQ4zoIZdpFfrPEsRJ31+dIytFZFFyn8IR5IqK0g6NvrMtQei+Gu1mXkyBLu
	4JRpOzK8LCUBltik9TvsCXIC5XZG6i47N0yUEJSjMA3NA1Ujqr99ulldAHc13MiGnvTq+n2hodA
	RRe68rzi+ttQhpGjMhZ2GgAmfn3xxByFWK9/YR4SZDOny41HT9LGO9GychGIpHvMhy9PMVRXMSM
	44YCX6y5yzms8YKuBqNf5SdsgrWnAWAfheh6/jwJzSmoJhoPOXii61u4zx8dfj4iTFDk5brbYcn
	T21O+Xz6Q/H7uUdXi96I7x8eJweJSehG7jghFWu0mmovhto4B5l2Siof5Z3JEFQIXO6V1VjC1aj
	mw2PGjESglD+ntA7yvatm++EUdalzvnRVDfwvyGWSozdZTgChu3jdWYzacGMDYGtE94cRMs=
X-Received: by 2002:a05:600c:628c:b0:4bd:88e5:58aa with SMTP id 5b1f17b1804b1-4bd9e0badd5mr58796155e9.15.1797533691362;
        Thu, 17 Dec 2026 10:54:51 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebec508575sm6367189f8f.5.2026.12.17.10.54.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:54:50 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Andrew Lunn <andrew@lunn.ch>, Alastair D'Silva <alastair@d-silva.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, Maxime Chevallier
 <maxime.chevallier@bootlin.com>, Maxime Ripard <mripard@kernel.org>
Subject: Re: [PATCH 5/5] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro:
 Enable GMAC0 Ethernet
In-Reply-To: <9d53ad67-33c5-4626-b98e-98c86393ecba@lunn.ch>
References: <20261125130613.4191841-1-alastair@d-silva.org>
 <20261125130613.4191841-6-alastair@d-silva.org>
 <292b18e4-dbad-42ba-9f1f-cfbe2af52148@lunn.ch>
 <20261125211335.719843-1-alastair@d-silva.org>
 <9d53ad67-33c5-4626-b98e-98c86393ecba@lunn.ch>
Date: Thu, 17 Dec 2026 19:54:50 +0100
Message-ID: <1jpkuz3fgl.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On mer. 25 nov. 2026 at 22:26, Andrew Lunn <andrew@lunn.ch> wrote:

>> For v2, I will switch the board DTS to phy-mode = "rgmii-id".
>
> Good.
>
>> and drop
>> tx-internal-delay-ps so the YT8531 PHY provides the standard ~2 ns
>> delays,
>
> Good.
>> while keeping ERXIE = 0 and setting rx-internal-delay-ps = <2160>
>> to compensate for the RX clock phase (matching existing dwmac-sun55i
>> boards).
>
> Not good. Please fix the clock inversion. Since this is a new
> compatible, there is no need to preserve old broken behaviour.
>
> The majority of boards should not need rx|tx-internal-delay-ps. The
> RGMII standard says there needs to be 2ns. phy-mode rgmii-id means the
> MAC/PHY pair will add 2ns. That is typically all that is needed. 
>
> rx|tx-internal-delay-ps are only really needed for badly designed
> boards where the lines have not been kept equal length.

Hey Andrew,

First, thanks for pointing this out. It allowed to unearth something odd
about this SoC, though not really in the direction you would hope.

Here [1], I was telling you that the PHY strap should have put 2ns on
the Rx path but, still I needed a 1.8ns delay from MAC to make it work.
This was not aligned with what we were expecting.

I tried setting ERXIE = 1, changing the clock polority, which is
basically worth 4ns one way or the other. Why this, on the cubie A7A,
no rx value between 0 to 2ns work. I pushed to absurd values and it
started working again from 4.68ns to 5.58 (maximum possible)

I think it shows that the PHY on my device does add the 2ns delay as
the documentation says. This SoC, somehow, needs a total of ~4ns.

I don't think unconditionnaly setting ERXIE = 1 would be wise. When
a PHY adds the 2ns, like here, it would put us in a tricky position.

We could add a 2ns offset in the driver, so the value in DT make sense
but we would have to make them signed. It seems simpler to just accept
show what the HW needs (1.8ns on my device, ~4ns on the one used by
Alastair)

Please, let me know what you prefer, I've change the driver accordingly.

[1] https://lore.kernel.org/all/1jecec3xnd.fsf@starbuckisacylon.baylibre.com/

>
> 	    Andrew

-- 
Jerome
