Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576523;
	b=YuKLAKpiLrLlj66cvuMNgA1JL4T3lBByiZRGhREv5JIFdVqTXt0AxscRIsqHp/4Gcucx
	 n6cRRC7JxkMc1lTbgejgCbxYuSI5fite7BgzONqyWwaaq5uju98YWSkA78qxepTp9fcFo
	 Nb25vxxOvIyOgZPDFxUQQeVFS4MKfSinDJNkutf0ZVhA9PKhNjPdM2+bFO9LeuPKYUCyT
	 rLLNOBPNb+ZCEspg7qPvXus57oYWFOfM4pxySQbpZ+6kOQQcqECHxXdAVhBV69xPYO7GT
	 tz615SclHX78Q6vrPMo0lxS7zdW4SSnuZmh8aJYC2xSqzdCdtoCFzg9EdvRvLGT+LuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kAiQQnkItABlASeamdqTi6VCloy/oXA/bWeaQXbyvXo=;
	b=PDRN3BblowIdBJz0riSM5zhZJfF6PHfJUw6BO4pfAEvsxfTBzRyPLYVRXk/eM0U/R2iE
	 GlWYtPpJymSrOniGHrHzoaoqw0QPCSGOtJRvssNKyHBJ4TDRB7u4N7IFi2NyMoG5Y25ks
	 pm71KlTNUpsstVy7aBq8fIBpoISzuSyqXKfx6ueMQ1uu0i/YL0SuV42vlNkJeuAgjjOUj
	 z/kdOeovmvq4URThvAjCeBTGmLxY3NDErxG7fvx7MJW+JDogzB8qrrk4WmquHoW5YPLZb
	 Hwnnf+WAvDj1/HtS7l/1OANqoFW+Zu2mn0bcREhYRHyrrs4RGSWE9cVjOO9dS4CP90w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nw7a4U4V;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0455B606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0455B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nw7a4U4V
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so13790031fa.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576521; x=1798181321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kAiQQnkItABlASeamdqTi6VCloy/oXA/bWeaQXbyvXo=;
        b=nw7a4U4VkL7PXNcHR53Tn6T6OUnc0WybF3zWHSfsv7kLDMy9xyqkJQRXGEW6XTlWey
         ynPDtiDs6lIEoNgLmzQxyxV81TOBmKH5v1QmbmgfFkxjqProLReKU1kqzRpbRO41bmkx
         w6MX8ptT02H4Pq/EakQTuzZPWIcXjfAafFVF7hCc+KLhA4luJ5fVnTzrvOb67HG0DrwX
         KSxekT3qjKOuMstIauC/cdsSHbJdNJ2FkojLE2Z9h2YOVctRNPEV9uQCkG7PpYLbYxZb
         /A4mMKzG9HkJ33adRgMLeLEY5hCZkz5EHdpUaqbR97DvNDNkG/GvrycNAyXOoj/UBYwu
         p9gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576521; x=1798181321;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kAiQQnkItABlASeamdqTi6VCloy/oXA/bWeaQXbyvXo=;
        b=OhBanWAkagZEIPaqtSP0pvNeCZamQi71N6ib6/4Gcagnns6mnXoNOZyZdFHfa7b8Sh
         2JNKPbk8DnL8ANAabuow9eghcAwbW8H0Wlc24VM9SSCmJ95mM3Sf2Ga1Uuh1GimHk/6D
         DWL0ufZKSUqAyTnqyN+omxLMS4eBPsiDNmrTiLv8p8xAmIHOcMJg0tAzFlMeAcSkceB0
         HkeWc/pFGqn7YsxnXggJX8TR5N902cOIzhXEsDyVoHz2Ia7MF4vWxRWIixuUGrEAsn6R
         Z0FJ+b4Jwu5vip0zWggu6crp4y6MPn46ROVLEKAaEZAt2YyLy9h9BnzqsF9o6W4+vkNB
         tInw==
X-Forwarded-Encrypted: i=1; AL+hErFDEmAhPmlITtdKRL/Q48Hop6UPHRR0qQON7nQPqtvgb+YRCZNWT6M2rtXRUat3y4m7cQCbusWJlbdz@vger.kernel.org
X-Gm-Message-State: AB4q+uGb7dQRMWXVaROJMO5cxikeDey8aNSpB/yW7BeRzWu2j7ruvKLx
	1hMCx8U1HM5VEB3MXO2oGLg0sjcWADEHozdi2yhLjGvuWYxgJ5YHLr2m
X-Gm-Gg: AZFdTZdjeprzN2Ets0sWJHsMejcjn3YNPOuiqT6BbJu7qusCHItrae87kgEzbpTUEg7
	4Nm/n0mFA/KcJisBPR6aoG57btesiSFjnGheRUn/1itqMZgLecg3KmyKN7rPu//fcyfMyaENqxD
	/+dq83uBLgvh/JVF4iS5r6I0zf2Ys/pW6OBbr6lRu9tWKPp8gZO1DpkPZ4mCsbxNfTFRY8R9fT9
	B+TZCMGN+QYDsEj8l/M7e1o/zN8ddNWhublp2M5QTrYVvq8vk2jgQYT/95uxVjsfIH7gVJK/UfV
	IdFhzGVHbnN60rujXfXqnsMtlnvcMlgFm5wGN1cyUVLwX0y4D+RFlckojW6JWPhElYkZL7RlsLg
	egTiPzsTDuhkVoV1MCMh9Cbu+xpJjEeRlD1aFOr/cZO6DyUBlRf0PpWFAhdsG5Ctj3rRnmWxVyX
	OSLlwphWwrTe8QR63iuZG+Tw0p8rrRtZ3cKVrXE4J4fs9CUzVrnEsyLu7OiVQmSjuuWirhMEnFJ
	/DXgrz/bwi+UB6XvwEokNv3uFIXjXleTBqkW9PCbU+KPg7fPQLhgrCPldaiZkB8BnjzQsAu9j66
	KdNWRlz/eOqzZsN9dixFV7RZH3T06uzCYpKfifSwhOgzcBzGFXokRvb2wNa9iyx7BovARNsSxds
	FuQco5SnQUQrBrytoWejLXAYUAuQynHw=
X-Received: by 2002:a05:6512:2526:b0:5c5:3c5b:2a49 with SMTP id 2adb3069b0e04-5c55ac45ab3mr1138104e87.7.1797576521023;
        Thu, 17 Dec 2026 22:48:41 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040ca62sm2228743e87.53.2026.12.17.22.48.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 22:48:40 -0800 (PST)
Message-ID: <8de6e465-cdd6-4ee6-a1e4-45bfaa78df1e@gmail.com>
Date: Fri, 18 Dec 2026 08:48:39 +0200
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
Subject: Re: [PATCH 1/4] dt-bindings: iio: accel: kionix,kx022a: allow SPI
 properties
From: Matti Vaittinen <mazziesaccount@gmail.com>
To: rva333@protonmail.com, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org
References: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com>
 <20261217-6768-kx022-v1-1-490d0ccd4c57@protonmail.com>
 <d50238a2-9b85-4093-97e9-7742059b27df@gmail.com>
Content-Language: en-US, en-AU, en-GB, en-BW
In-Reply-To: <d50238a2-9b85-4093-97e9-7742059b27df@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 18/12/2026 08:34, Matti Vaittinen wrote:
> On 17/12/2026 15:30, Roman Vivchar via B4 Relay wrote:
>> From: Roman Vivchar <rva333@protonmail.com>
>>
>> The description says that the chip can be accessed using SPI, but
>> currently properties like spi-max-frequency will fail the check. Add
>> support for them.
> 
> Great! Thanks for adding this. I actually think this could also have a 
> Fixes-tag, since omitting SPI properties feels like a bug.
> 
>> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> 
> Acked-by: Matti Vaittinen

O_o ??

Acked-by: Matti Vaittinen <mazziesaccount@gmail.com>

(Sorry for the noise!)

>> ---
>>   Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml | 5 + 
>> +++-
>>   1 file changed, 4 insertions(+), 1 deletion(-)
>>
>> diff --git a/Documentation/devicetree/bindings/iio/accel/ 
>> kionix,kx022a.yaml b/Documentation/devicetree/bindings/iio/accel/ 
>> kionix,kx022a.yaml
>> index f07c70e51c45..2e2b516c9e5f 100644
>> --- a/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml
>> +++ b/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml
>> @@ -50,7 +50,10 @@ required:
>>     - reg
>>     - interrupts
>> -additionalProperties: false
>> +allOf:
>> +  - $ref: /schemas/spi/spi-peripheral-props.yaml#
>> +
>> +unevaluatedProperties: false
>>   examples:
>>     - |
>>
> 
> 


-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
