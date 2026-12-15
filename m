Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363888;
	b=dU7vy3MiMo3WZdN4KuS96+pUCFuJEpdAC03qX6VGrzh9NsVkUndzxM5HFRsVE8rpjgUg
	 CAl7Vk6Im96bMEth1RetCkmhCNNg38XFtvn9IFajRioVXgR3RDQHt1h1RUhTG59Oilzye
	 cj3NxN2NwiyuVh291/p+tGtABtdE+UE8x7T5WRXZu9VKO64jEK+3j9lT4FGNvIyY+QQ22
	 zELdCgKMh05WLtl8NC4nez9VIbAzPcZOuOaKpwdKs2GDarbszee/G1rDBcNheBBKEEg8p
	 IloXSqUQYPL7uCxrQNnib2GaRRuhxcjrgGPlprgnGSzWpjVVgIG2ZzB5+CK/KDc709g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=r9MU4dqWHosaHO111A3BWN4a1WIm36vUDzw98wLHzA4=;
	b=kDK+A7mhqf+xrY2XNzP4INkTMIxnRmnWISkoneySpuKF12RPa29WpRLRTxkJHqBjYxEY
	 ux3znJtGTMnutfFwdk9rNK1RLj3tZKNCfJvO/XD7fCd3D90qTL6f4leJ5dCFfD2ZfGqaD
	 LUpSf904MlqSfOlLd6ckCkKvZRRO/MnKbIRGNO0GGMGxkevDEX7gR5Xf5aU57YWuEDqgG
	 FeFChgRqx4FJ7PyUDlkLsut5M9n3PWCBCmGJ7SqL2JaAv77uSabHW336nRzWIJUt7QUOu
	 lBw5pFQqIpQgYJ3fPC2qVjXMq3ukIseKZIWjRv8SycbZeQwW1zBgBjUMKtnP24EyWNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=T1WkLRDg;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D969606A693
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D969606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=T1WkLRDg
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so718469f8f.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797363887; x=1797968687; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r9MU4dqWHosaHO111A3BWN4a1WIm36vUDzw98wLHzA4=;
        b=T1WkLRDgV7tsj//z6M/qrJlZNBM0+5Y2nwqPK/OiWzPBG/NLOyiyGPuTKJWgRPGj6Y
         Jk9dAXIYzcIKOikMk7HVUS5/jgQrL6BXeX1JznvxkwWN+3wVshDdSvxIJCRRrWWxJ3NC
         deixXNvPvkJrFRo/ZkykM2HwpZ0cmT0lDj0KnxkUZadvjYFsLXrfyM0DrVQs3Z6DJnIr
         4KfXw5Vc/KIxSJXse3SSWiTsuUW77ONhiWW5F0OzyybsYUP8a1Ouif8sg4w8XtGA7zM6
         E4NFKtnQ3SgZuENOZ9oyr9AfNcuTZsqJuDBqW5c7wjMnFx7aNhofGoXwAZaG0cmNrMcK
         Luow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363887; x=1797968687;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9MU4dqWHosaHO111A3BWN4a1WIm36vUDzw98wLHzA4=;
        b=h0qAbhIl9PWAVA100T2l9ix75dK5L+IVPh84Kzuc/PX37c6Fd5SQZs95bEXVPlK0ob
         5e0AAfw8Jqph3rweh3td9LEHIjMiU6Bb/I4K+K6jqA89GF8le6HMbyvuVaUGeQQFX1Fl
         cb2BQZzQ2Z9IPfL8wguATWfN/OAZJcUjkc2jkQ+muyPe8L8tl5Lb9UCBkS4n3TtRSOjF
         s4lWyY3Pde3AxfalIKKuHsEn6TYMYt0Q8Pflh8jYbOfp2vMVE2I9TQCl9qW6hzLSMwTc
         PnBUmuOjlpZtT+lPh+j5IiSk2koLfkM6+DAR6e/ZCTAIEd1e/LTU1i6O61eRedHHQbAZ
         Bbug==
X-Forwarded-Encrypted: i=1; AL+hErF3kFvpFiQLHv1i/0tyhF3C9tqt+8j3eIbVcvnqeUfp+hkWnmpRjG/73clEr4zCVNDPK9TpSMePLIMX@vger.kernel.org
X-Gm-Message-State: AB4q+uH0rm1gsI0d/DBjvmL8xDKuBUP8XNMBjjzPIH/2LIe3A0g1HsA7
	o+WEZMAmXrzTXUjZhy9uBQZE16NEULVtfg/a1YfX4Opv40tGe5/0ZB5Pl56YJ1IMeQ==
X-Gm-Gg: AZFdTZd0LLCw5fRTVvUhlsSD+8T61EnIskFZklhagV8S98JcvrV6gHbwBDM+qPxNYbo
	wTM82JxSmD1ip5Gg+TdB/MdIqwoA7VrbXezISd4rT+AQ5VnqNTYskLqzs3q6E/ZwBHiX1wH5KDT
	DeD3WdLXZVkQG8iU5Exl1g1xyEAifjaSG65TvegZ0KTOY3pKV+ORm2+nlScR+3nMog1m7yc9Mq1
	R7stcp6axhyde7yOOP60S96bbR6LrU3RNTcyxv7r89tD9j+q7SA6Z/dWh96b7/nei/+bVWbTsZx
	O5SnimWlgBLdB12jM9jc3Yxts8+n4N3+Hb2tKazJxDu9QbK2etN9mOiplcInqRk7y+OUgFkHAg1
	ZfnAn9lE2U+0bmP8cgJUBMz12OMyLDQZ78CmcE/WYeQpCLzNrFspkH7mqttKZ7FTj/xQNS3vgQD
	Hp0Fy7JYz22J96+5zQT+zwYIo+1wePNbC4/Sf42/ZefiMQc9COjDnU3d+f1B9v4ZRQxRWpJLGOI
	Q9TRETomveeapyDFSUm++119kuchy0k+227CHvkAZ1WdT7F/3q/8EV5WaugG290v7OdZAQCurs7
	EnKjHVVTGIyAFhkit23WIFH5owiAbRbh5sBQ
X-Received: by 2002:a05:6000:18a5:b0:4ad:2699:74ec with SMTP id ffacd0b85a97d-4ea5c41e2a1mr558399f8f.39.1797363886605;
        Tue, 15 Dec 2026 11:44:46 -0800 (PST)
Received: from localhost ([2a02:908:1578:7a40:3fc3:ae4:1500:f645])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm510757f8f.58.2026.12.15.11.44.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:44:46 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 20:44:44 +0100
Message-Id: <DNLKBLU9H3UE.SJRXC37W8KJ6@9elements.com>
Cc: "Conor Dooley" <conor@kernel.org>, "Jean-Marie Verdun" <verdun@hpe.com>,
 "Nick Hawkins" <nick.hawkins@hpe.com>, "Philipp Zabel"
 <p.zabel@pengutronix.de>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Andrew Lunn" <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Heiner
 Kallweit" <hkallweit1@gmail.com>, "Marcello Sylvester Bauer"
 <marcello.bauer@9elements.com>, "Russell King" <linux@armlinux.org.uk>,
 "Tan Siewert" <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-3-8197af91cffb@9elements.com>
 <20261215-hardened-wilt-936ef44e4a49@spud>
 <f8685bf0-0e88-443e-968d-7097119e8139@lunn.ch>
 <DNLK8K325Z2Y.2H94BB2EA7IWM@9elements.com>
 <8e0a21fd-bbf5-4c33-8d7c-a8463dbd29e8@lunn.ch>
In-Reply-To: <8e0a21fd-bbf5-4c33-8d7c-a8463dbd29e8@lunn.ch>

On Tue Dec 15, 2026 at 8:42 PM CET, Andrew Lunn wrote:
> On Tue, Dec 15, 2026 at 08:40:45PM +0100, Michal Gorlas wrote:
>> On Tue Dec 15, 2026 at 8:28 PM CET, Andrew Lunn wrote:
>> >> > +  use-ncsi:
>> >>=20
>> >> Missing a vendor prefix.
>> >
>> > The concept is generic. faraday,ftgmac100 also has it, due to aspeed's
>> > BMC chipsets using the faraday MAC.
>> >
>> > It should probably be made generic within the DT bindings, added to
>> > ethernet-controller.yaml.
>>=20
>> About that, should I move it up to the ethernet-controller.yaml as a par=
t
>> of this series? My initial thought after the bot mentioned it was to do
>> that as a separate one (which then also adjust ftgmac100 bindings).
>
> It can be part of this patch series, just make it a patch of its own.
>
Alright, will do.
