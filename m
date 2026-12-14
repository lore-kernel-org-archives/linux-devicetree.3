Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280522;
	b=UpcDZt3Z8B+yGN3NbuBaKiyaJNGZ2/LlyxBes6vaoqwuq6Acor3CxHT9eW9uoMCUJdNp
	 jhPXzGHYZ0vTvPOYfpDEWkRT7kB53DVSrjn3E4pj86+nQ7syB+UyAwlTKbSditHJFOMAk
	 03apKC+vyquBRncRfc2clVl+Axg1yR+SpzvgwiQFciW9pk2yfavCLK/IONlJSYHjfmv8Y
	 dgKEZv1PQyMqckNYhuga+RWTnns6RsLJ4Yw6aUsDxDKZXMys49DMc5tdVwuvDl15AkiRj
	 a1abUo/3uwtt5E9GiQXZ909m4xU0atjhBvWSDBrAI6/3IVrqHMTlcSyCVm3uBy7SiNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yVsohu5fdEP5wyyKaXIwVw04TBHW30/YSPXsgf/UIfM=;
	b=dQf7RFv1pf1bdsf7cZQyBgvN15O2P6f9ACUZfJe/Iu5RT6xZHBxYsPq1uGg21rNWVXrX
	 mjxeLCdGsGhU0g/ffa2Hbfpa2fiGbkV3PBv/2XFZ2/BYLxju2/Va1j7Fq31aSGrLL9lGf
	 xmdsiaPumWfPLZcN6BWl6hDIAwIk0bzr/AWGT46cAu76k2Dvn+6Quzs9TwGCssBzu3RoU
	 w46DkGQ5JYVsn7pmFjvN3O0FTOpUXgRlDoJweFpL6f5B+Re4UXlpkNG7pvOAAy0/lwQPZ
	 7CRH807dd4l+EJtNfnXrkhcE+tWeDSkNkqeRSewO5vc6w1WTnEh21HlHhDVO3DMPstQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=A5ECRqMR;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB1A606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 20:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=A5ECRqMR
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a32576da88so1097f8f.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1797280520; x=1797885320; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yVsohu5fdEP5wyyKaXIwVw04TBHW30/YSPXsgf/UIfM=;
        b=A5ECRqMRDcMyhV+YF95l2mD/bcODs7r5U40knTY0zknBObn0/3j+tfSXlRfyuF0Yhv
         0ftEzjmIatM/TWuaP87QpxOMf6BO8gAN+ew9LlJ60g2Fsxv6gCu1QCNIvFP8JO/ZW1xy
         /VH1KDts4LSif0YHStaa0q+yu8Ro137Qr/XQ5o8uo+BYm1j3IzThfzHjmqEVKQyZ/XNt
         xDYgsDACvvhGLwV9+Kr28fWKYPiAJKp/FFA0ss7EN8cBLneAS4klnbrs/zQpDb6fyrRq
         JMXJzAaL4C4kYtW1OzFb50oRJZHJs2Clwyrqm65wXfm/vySGcdHgVnC8p21GjJsyeYQp
         rcuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280520; x=1797885320;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yVsohu5fdEP5wyyKaXIwVw04TBHW30/YSPXsgf/UIfM=;
        b=Ljzom0xtmRrC3jY2zL70snGdZ9sQsRv6Pk9ncxjQkKFNOu37TTMwE/O9c1RK+HPlLF
         M/RT4whPbrisylXr39GC5QakODwSuHKugsGGYD2UXsq5eXnbEhtHkjMBHH0jE7aZkHa4
         RK199+ZJI1P6x4CVn5YFGI8faOW/RPD1s0Z3EsITd/YN3p1fnHLsZoTZalaYwgzqwH/3
         l9gI8UW4Woaa3taD8u5pByEZO2LPXSc8Vgd+9Q2e5Ua9UbMkgv3E1s4qIn3Dy9PxJPKi
         s+JZYTILobxXZM0yJaxfa5Rj4vgoqFkP6LJdCKiW6v0WiQBANuvBhI3a6pJ49fQTTe0d
         Qr8Q==
X-Forwarded-Encrypted: i=1; AL+hErF652pDjGl2rYbxcz7Mh/tuhkdTHwv6HJ6QzcPL4B5DSpZnqFXY51WO4saU6i9jPM55TV+6nnp6xDS5@vger.kernel.org
X-Gm-Message-State: AB4q+uH7aQodHXb1Qv3Eqw9CHMSY3zhK6tEDK1ldirvPDanHbNjdULV7
	a0cn2HN7mEHxXT73ND4OOQwJnumuzKWVxbSgV8rX62lZW5ZHrzmFXl37225KJLWsCK1nuaVeT6o
	xI4Dk
X-Gm-Gg: AZFdTZeX5k69i71iiElB6keEQ2dv1T3eXGcLINnXtFfZ9r8eQXfglxQI1dbqrt6c3HL
	razHdHRWZpVcF0nkLECfqyOVtcRHoTcOUlL56i0utoxU9ouVjfnYtOSPazZ4ULBlY3N77MW20iD
	9u0nq9EG+t+0xajp0QCPk7hAVcQm5UTc/kGgMU885eDWPUwYYNvPXNJsty4hbWIkcyKdhTdmFrV
	CZwJqD5iCTkPdV5PJiF6ZLhQh/jPRj1rwMWdpq7nelZ5vwDr+O7T1KW0s/HdT/1eWh90f8RHvoo
	anNcw2MKun3rk49Ty58Vhosyy2seevz9rCzMwpapM2063X3TQ3opGYJe+478ZrikCU2bLouqM85
	VV450STxwCLCOdaqPV9zC1lYoZpRAfzvKmXSBWjm/MlawBmrLssYCSoAiHcUU32JO/n67nRKWJE
	seMi26TNVNMLAoNd1X4sAinx0sYqvaeHCZAAq4BjfJX1if/3LYuUzY5OyWwYRkzQOjuTvmYCUSx
	cji08MG9r7ZqdFARiviFmuwhjTFJ0oAYoWzBcEq6Cn9iZjzFG/kJZJkyHX5avByqhYa6clVwkJJ
	/A1cmTB8Ej2jmGBuDWd3Wn4cM5PtqJmJZD0FyA==
X-Received: by 2002:a05:6000:1869:b0:49c:192f:cf20 with SMTP id ffacd0b85a97d-4e557100690mr13185302f8f.6.1797280520460;
        Mon, 14 Dec 2026 12:35:20 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9041c2f2dsm258962f8f.33.2026.12.14.12.35.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:35:19 -0800 (PST)
Message-ID: <6ac56f32-d118-49ee-94f4-cf3ed1bdd9ae@tuxon.dev>
Date: Mon, 14 Dec 2026 22:35:18 +0200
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
Subject: Re: [PATCH v5 14/16] ARM: dts: microchip: sam9x60: Add OTPC node
To: Alexander Dahl <ada@thorsis.com>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Ryan Wanner <ryan.wanner@microchip.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>,
 "moderated list:ARM/Microchip (AT91) SoC support"
 <linux-arm-kernel@lists.infradead.org>,
 open list <linux-kernel@vger.kernel.org>
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-15-ada@thorsis.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261207091603.37152-15-ada@thorsis.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/7/26 11:15, Alexander Dahl wrote:
> The One-Time Programmable (OTP) Memory Controller (OTPC) is the secure
> interface between the system and the OTP memory.  It also features the
> Unique Product ID (UID) registers containing a unique serial number.
> 
> See datasheet (DS60001579G) sections "7. Memories" and "23. OTP Memory
> Controller (OTPC)" for reference.
> 
> Node disabled, because not critical for normal operation of the SoC.
> Can be enabled on demand by board dts.
> 
> Signed-off-by: Alexander Dahl<ada@thorsis.com>

Reviewed-by: Claudiu Beznea <claudiu.beznea@kernel.org>
