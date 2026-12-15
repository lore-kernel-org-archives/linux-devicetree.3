Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313735;
	b=jSAAUZKJuvVzTO9OqOfdljt5SRoIW+WSzBiNt9yY+lSQqhbUSk1US+dV9x8UE3ZkJpRy
	 2xSjDfyfnypW1d1tQnb0OAC9AHoyYaLiG/oy4E18gPVLE3qoIMHY5v0e9eM/uX09dcsIG
	 rUqkatZ3+dElI5BVczR1A0+g0Pi3j84Y6mkgH1fdPy/iXYvp5rBAyFqudGCCO+txxW32/
	 enueGEC35LF2jYaTN96Dyt8Udj/K3S6jZLJfRsDLnJfL94Ck8ArUmM1ygrE/4MWFP0j1W
	 iFV5EH325c5u0JniEZnhtYMgR4Q6PuSsMFhadyf3nLmb/ukr7bzjLDzRBDJsGGJtv+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=u7VDhc/hAPkVsN66DW4ufNVLqKISMapG1IazI0W1doU=;
	b=IGKwjj2yX3zj71CfmvjGgPAGzmBBAmAgr/xXhyvmilrwo5XvDM+BeWCpq8ehTzT5gg3o
	 vh40UWeAQkj3D6dK9JA/3iuqYuuNBT6SoeyxIn53fl1ZG31tZJAxaJEpifLAqFCJLdiKE
	 lT6loun7iRrLq/TrE7IBuYdSnSnq/Gc29ElDJliGPRD2r8Z0e1fWYIsnvazNNDtP2xSw7
	 KMudzFizXe6LzuKwFyeDn9lv0BpJ0cPpnZYP7kkiIlB/2sdXhP3lHFjkTGsMpe8hVxC2J
	 vJiIeCzeVnioImvAy0iE6Q4a7lvp1tKKcSrY+v22ADe/0S7Drs2turOCbeZvSs8uN4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0q5ApQ5;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1018606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1018606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0q5ApQ5
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so234290a91.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 21:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797313734; x=1797918534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u7VDhc/hAPkVsN66DW4ufNVLqKISMapG1IazI0W1doU=;
        b=e0q5ApQ5tPB4t4gQs9PiPNjQ+K45VO/pAUm4D7bWC1NgilbTDAOBoUODSaa9i78sKx
         UZVMuSZIBxcqga5c52pOn2qXThyDOAg/Jy+TSaVWSU2W8HBlYqGtG88FNIR7y2AlbTwg
         ZPr3FtbJZh+VJnzJ/difAGQ2s+OLqpsSkHTdZD8T3kvpx7Kk+LxyNeYMUDBRxna2wUEC
         JtaDCdthQEKrF4B6kQvosU9VhDwaD+Vplnefg/KIHpNStqMehpSVa1t1gO+NAYxy9/IT
         04VgnZFZleUvt0mzco0Xet+P+wh+0Nl+VczF4pasWt8NpKWfBPDTCsY6O2E7pMsQ/2dT
         jFeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797313734; x=1797918534;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u7VDhc/hAPkVsN66DW4ufNVLqKISMapG1IazI0W1doU=;
        b=jZkkorWeyKajoZtTjP7frSqjvdQQB6+wdCEvS+ItWit+noZc7X7MtLONvWIYsSwgim
         byVmapbOdYmJtPLYlvL5lVYlgwPyU5QChE0vWDwGaGd8zdMsID2DftIHPeyCAFKCbcDt
         kcjNZjHavHNFHx/D0Uufy84qqezYnPmi1g2RA71aiKhK/WRT1RsGQYuFEKNVminX1/VV
         LYEj9FL/Nyxi/eyv0n1HkwrmcGlpMQUJtrRsjM8fAH6O9rxJkbMfhOLXHuhuANVl4gYR
         Bf/dX8mjac2G3vcLyixB5H7F9fUUUfaSJI7bsYG5VDnzN4bSDnECwxItSsyjv5LSRYKC
         0Ltg==
X-Forwarded-Encrypted: i=1; AL+hErFgu5qquM08JlJQXn9MRCJKj5ujolLlu630ALe61YgH1fara6xeve2+aagAn1NZpBt0mtjg1h4FDcOe@vger.kernel.org
X-Gm-Message-State: AB4q+uHFXoBlA0yE/4IBwwbEkS8KHmYu2D+Yckt5ZQVVJj40/VDtM4kb
	K8TYBJGq8dJWjuKUeXJoi2jI2jkJd7f560Zy5+QB3EZFJd5u72MdRiUk
X-Gm-Gg: AZFdTZdmmDC4cxQtI+Ayc5v+qn7sEEdTgEH4xb6DQ5sqF9VEWyw4sy/EaIgXkI67gGd
	7h+aFLT5ZyYjmJ+86xGdqsITDwPwjLI+1us/A3AW2zJd3FHX31pOm6iEZ85x+GABkpwooG0XV+w
	5FVz25xznS+3x33sWF/We1K18VsSFUqWoDlEEiKKWyPmjz+8IN5RDAKy0FGzYqKFi1RnAPPSow8
	6cZyCZ3V7SdwQmDKlc07le5Ui41T78aeb+INL8hJhA5lqXed4PWMVYiS8PDo0w2HR0SBvdoSIVe
	XIUWABxAbxc/+eptrdp6OC2HsKS1E2hINIMCeFLmrPYT8o9Imxq0xdteQOy9IR288FDBYbEFOm7
	SC7Jk320DKSdVms/hjf2IviBSXqfOWQ3sPRTAr27Y02KCqYiMLpEoeeMy7C3sW+traWgNdjDwQm
	aRiyzqMcp5ULtHOwnMIWMOtlYDkXzPaeuzw6TJ5DJKbbA1A5stkzB3zPti9CU9nkTvIGlKtEFtz
	b90jetwc45majX4DxkWn6MjrHaAs9i88eqzUjz7Ukxleeu56YIhtJsgIT94rs3GIEUf3quQXrwy
	LCMIXnNevvGBUMRv9rf8kf5QPr4GZrCH01rmjgivl5rSV1HZchQO3A6NB2LxYnxPhsenbZkaWCT
	RtSyWqOfEIqB/dtTqLKcbNNc3uoUd23Q=
X-Received: by 2002:a17:90b:1dc1:b0:3b5:776f:b4e8 with SMTP id 98e67ed59e1d1-3b931377806mr1244302a91.65.1797313734016;
        Mon, 14 Dec 2026 21:48:54 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm1487343a91.17.2026.12.14.21.48.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 21:48:53 -0800 (PST)
Message-ID: <eccdeb0a-bf8f-4320-aa4f-80c1653ba03c@gmail.com>
Date: Tue, 15 Dec 2026 13:48:48 +0800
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
Subject: Re: [PATCH v4 1/2] arm64: dts: nuvoton: ma35d1: Add LXT crystal and
 clock-names
To: Miquel Raynal <miquel.raynal@bootlin.com>,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>,
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>,
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org,
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
 stable@vger.kernel.org
References: <20261210-perso-ma35d1-upstream-dts-v4-0-67e778368c77@bootlin.com>
 <20261210-perso-ma35d1-upstream-dts-v4-1-67e778368c77@bootlin.com>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <20261210-perso-ma35d1-upstream-dts-v4-1-67e778368c77@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


> The clock controller takes its two crystal oscillator inputs from the
> board: HXT and LXT. The LXT crystal is not described at all: add the
> fixed clock node for it and reference both inputs from the clock
> controller node, with their respective clock-names.
>
> Fixes: b69af0984732 ("arm64: dts: nuvoton: Add initial ma35d1 device tree")
> Cc: stable@vger.kernel.org
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
> ---
>   arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts | 6 ++++++
>   arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts | 6 ++++++
>   arch/arm64/boot/dts/nuvoton/ma35d1.dtsi         | 3 ++-
>   3 files changed, 14 insertions(+), 1 deletion(-)
>

Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>

Best regard,
Jacky Huang

