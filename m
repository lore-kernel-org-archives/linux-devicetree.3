Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825247;
	b=wlxf79mra4FUSnrTb87sTqhCAvH9i3+tfboO2z2wtqYdSAKxYCY1YSbOnRRfpWnnY6vj
	 qAPXrCNSl8E64a9TSd8swVDFqxSnfJBNl4IlDgIiyhrQmvJ6OhLA/mbHmyiXzpYe4LfG3
	 6AFbs+wSsOibDW63r6TyZgxM/m7p/1q0TgAIgnPcnnuIsfn3umGeWIWEIGQl9SW/ABzbt
	 KdHCm8dDEulqwUjqmHDOoBW6Jcml+s5WIHRvZYUwjhnx/E5v6DQzVWPjsuXG6S5exK1ka
	 6r3U1883rL95raih00wPUgxosj3gSJeNjgB6k6psGZR8wS1H+79YOWqcTmu3xibI+bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vzOTfGw/W3Ab2RFX1EsoUMxj6K0FUN+11uhJqw2yYo4=;
	b=Sd+3y9FlfnVRuNFpRRPGsl57CcmaLZqqAOfCREZix0jikBKxoUsAsnLHlnY8Gx3DCH3T
	 EH0QCiFIfhlytpt8+jxwBE15UP2COLqf+PJ4UkAS/g2jzX1oeStvE9uaUCApC4PriUS4R
	 JK+d4f4qsAgYNCMcwgLrMdGKr+kr4Lm/TF3ouhdHjVZggJPBraWwU2Ihcf5knFlGewCTi
	 W8asGvtTZ+qgRdIcpTLNhjXXlXpXP3IzrnLUzz3lxmNqhlhvkSC+nVigyKqac8sbx5XK3
	 no1miiX4m9HT8lmEiOwsY/Arcdq1aLILpM4NIMhQNky7UakLywHU/JwabeGbnZrq9vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SzBRhfRO;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B15606A338
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4B15606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SzBRhfRO
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so7146795e9.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825245; x=1797430045; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vzOTfGw/W3Ab2RFX1EsoUMxj6K0FUN+11uhJqw2yYo4=;
        b=SzBRhfRO9ypscAxC+gqRbyfZYIAPerEgXwnFbrkNX8/Xv8/gSLPSY92LgGn6NDenPs
         PNCqCjFfstWxcceg1UtvqyYaePwnr+aA+QsGmym8z2oVdF57R4lLhFcFd/M0C1lLeCcB
         mWyElcnwaOGHBYWw4bjubqG0uAALuxHIn72voWxqsCKaX+SqxMisM3lFx483ZUhfIjFx
         exxrSdFXsFC1nbVn3Rw/UTqmFIqebnK0HkIHgmVafqtT/R6+we7Wj+34fCSlG10K6JMt
         uprkwd05gXsINYJrLx2qkoR+76AyaWyP0EV0bl5Z7trVmAROB2ShGV8eQq5FSC8l0WSk
         82cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825245; x=1797430045;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vzOTfGw/W3Ab2RFX1EsoUMxj6K0FUN+11uhJqw2yYo4=;
        b=GpWOqNzKEVVqUYsfBYXAYXQE9tVuKd9zS9MqRkY2VdwlZq7e637qqZ94HdhovlXdtb
         yahcCMfk2FSdt20fYVOMjL8yF48xpg5+O1ebwMtuxHUDv3W5rkhgmgPFY3nPwzahfyw6
         BPEdOdNEwV2GmBF4mQKNOxU/mzxW9y5KZYIw+dyrKoKXyCmWuA+t6sY0sEolgfnaItWS
         vpB2A0QhU3/NW8rciw0pmvdSSmjKHpiepJAYB9ZjiOTmKh4HaMDbe5fGKIwWpmh3RCc6
         KDI7Jf6QDgKAJHSmjxuN1vZt350icntTVUuFL2LJ5Bm2UPYP7DKFXkmufkHjyvFp4V3g
         GnGA==
X-Forwarded-Encrypted: i=1; AL+hErGHfWEeXUTGzjgZwjecpKAsCXJl4AlSGs4VxDkk7SbgHnVdgd5Rc7xm2VEYt46I3KKexYBE645kQskG@vger.kernel.org
X-Gm-Message-State: APuU4Z83Ms46H5P+lvD8M8L8dFWBXK4GpDFR8HMCjLWxR+KmTtcvzhm2
	QMeyCG3IrHmVpwmVXSaH0RNbI9huMGBtUbGoAJ5ob81cA6+nN1wyR+o7
X-Gm-Gg: AZFdTZfB+ccEAXjUvgPDONIOQWiy9u59C5bjur1Ynkc5Pe4L8WsfLSLgGufq3gwMeqn
	hdgkW0UZWQeR+L1BIf4H2PzXjhuT3k9IkEKGzoI+c3hYu4lK7G0SD5NU2JOX+E3wbul998nhx74
	o8ChTP3jQDzDYWaXxXpUyfd/LGnsWD7YpR4c7yJsnsUJqQEmBurKc5fQrSA75ko2YJ2vnIeKS9h
	EF8LOHsXtz4rXNIfiCn58aXjlISmszWSthi+LG6vtwHjrvCltSZeQCQ1tfmimvQLvFrLAiM1s/J
	3IkMwEoy4KlldfQy24i+/8/RhaQLYHMYaZQaS73FEldAs7Vb9cbiS8fvu7fgUF++dGrqnUZtw1X
	ruyaHNMkXbduswl3hn510XdsatOxTpr2Nvry6rtJmHkBQvlqiku7oWLfeGLT6qNETEqwZXQcHjH
	atb12hbSEw2QMVbe5zOInINesBsfHoHILDV0tai9uFku+jWY0yxH6DxOptoQU7Nth66UoKnXJq8
	ToiYdHujgJpnLS4mVn67Ehwaeo5cxy0ZBsQJ9yy+N2GpZHEKYDwV3DemyJvb9MaaGX4RDiTE+pw
	yXEN7jD4LjEkye/bp52waz4i0kfNHiYMq/8XgWlwlMRw7vVrBg6EHZ9k5iKJmiQuiCdzFrDB1ve
	Rha7iheq4UQoCe2/kW4ARz4Q0oNSBH+uHXI3YkrhjRfhn3JBlXPDx
X-Received: by 2002:a05:600d:3:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bc155dbf70mr121205e9.26.1796825244915;
        Wed, 09 Dec 2026 06:07:24 -0800 (PST)
Received: from [172.24.138.145] (ipservice-092-208-244-106.092.208.pools.vodafone-ip.de. [92.208.244.106])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a521b70sm6933287f8f.58.2026.12.09.06.07.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:07:24 -0800 (PST)
Message-ID: <01ec2ff1-bc47-4310-9c98-5bc6403aa2ce@gmail.com>
Date: Wed, 9 Dec 2026 15:07:23 +0100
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
Subject: Re: [PATCH 01/18] dt-bindings: iio: adc: ad4170-4: Restrict AD4170-4
 only properties
To: Conor Dooley <conor@kernel.org>, Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Ana-Maria Cusco <ana-maria.cusco@analog.com>,
 Conor Dooley <conor.dooley@microchip.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
 <20261203-ad419x-release-v1-1-18578ab50524@analog.com>
 <20261204-yiddish-gauntlet-64a38b6b68d6@spud>
Content-Language: en-US
From: Janani Sunil <jananisunil.dev@gmail.com>
In-Reply-To: <20261204-yiddish-gauntlet-64a38b6b68d6@spud>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/4/26 18:46, Conor Dooley wrote:
> On Thu, Dec 03, 2026 at 04:19:41PM +0100, Janani Sunil wrote:
>> The binding also covers AD4190-4 and AD4195-4, which lack the integrated
>> DAC, the XTAL1/XTAL2 pins and the third and fourth excitation current
>> sources of AD4170-4. Gate all three on the compatible so only AD4170-4
>> can select them.
>>
>> AD4190-4 and AD4195-4 also cannot AC excite a bridge through their GPIO
>> outputs, their CHOP_ADC AC excitation codes being reserved. Require both
>> excitation pins and both nonzero excitation currents for AC excited
>> bridges on those devices, so that chopping of the IOUT0 and IOUT1
>> excitation currents remains the only AC excitation mode.
>>
>> Fixes: 1b3cee41235b ("dt-bindings: iio: adc: Add AD4170-4")
>> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
>> ---
>>   .../devicetree/bindings/iio/adc/adi,ad4170-4.yaml  | 81 ++++++++++++++++++++--
>>   1 file changed, 75 insertions(+), 6 deletions(-)
>>
>> diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
>> index da93213d12d4..ef5ca2ed8210 100644
>> --- a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
>> +++ b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
>> @@ -134,17 +134,86 @@ properties:
>>         maximum: 8
>>   
>>   allOf:
>> -  # Some devices don't have integrated DAC
>> +  # Only AD4170-4 has an integrated DAC. On the other devices, the DAC output is
>> +  # not routed to the multiplexer either, making mux input number 20 reserved.
>>     - if:
>>         properties:
>>           compatible:
>> -          contains:
>> -            enum:
>> -              - adi,ad4190-4
>> -              - adi,ad4195-4
>> +          not:
>> +            contains:
>> +              const: adi,ad4170-4
>>       then:
>>         properties:
>>           ldac-gpios: false
>> +      patternProperties:
>> +        "^channel@[0-9a-f]$":
>> +          properties:
>> +            diff-channels:
>> +              items:
>> +                anyOf:
>> +                  - maximum: 19
>> +                  - minimum: 21
>> +
>> +  # Only AD4170-4 can be clocked by an external crystal. The other devices
>> +  # have no XTAL1 and XTAL2 pins.
>> +  - if:
>> +      properties:
>> +        compatible:
>> +          not:
>> +            contains:
>> +              const: adi,ad4170-4
>> +    then:
>> +      properties:
>> +        clock-names:
>> +          const: ext-clk
> huh, doesn't this say implement the opposite of the comment?

ext-clk and xtal correspond to two different clock select settings. The restriction is to allow only the ad4170-4 to choose ext-clk.

