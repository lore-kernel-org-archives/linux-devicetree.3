Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265804;
	b=DNOc6tdbI7DrSMOi8DDScP3E72eWzc5r6YBSOTpmzNySKb6J9WKgaFCYKb20S7nDA5Gw
	 hY95o1H9evgH96MMJoRr00UgZuPXL8hPFu7uZ8QtcpeT6yg/y6E+pbyPyD0penKYHSMgf
	 gymXXIXmmyGLK2YrLnVCmJMIP26rC8jjiRqdFn1KpbHTCy0bNRHh4hJeXmYcSuq8oCm52
	 RTxKbrZ8pC5gEujRaCIrlawchHsPsekvzcBPpUI68rvI22eIp1gYvuFgAej9vEFd+QiNj
	 EoG+vVuDyLkn0qKw+68dX7HCOOLduy4EIzzHDPW9vReHSxtYTPjH8nqKIBYtW6+PQTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IQz6Eyho0ZYcmtJjrNsVlCh42lrosu6r1DRocS4PvYE=;
	b=c1Wg5ZtDWPbDG3uZ8FY3inqEvwUMYwXWErVj2PH+RSavmuyr8E4yHo6hMTJoDLXIp1mr
	 235Q9vMMXjW9WsXR8iWsSQ5Gp3TMFhPYebFMNP6/AhrOUeNLhUuwJ7p6N1/8FyYBU7eIP
	 8H379W4jBP67VRyxccydH+CL5owSZdBNebmgvP4shDivyG4F/Cp3URTTBir+ISKNUs4hH
	 +lbUGuS0jTJceizMc6hM9duf3lglu/BzybHGJTKvqqJ8SqCmmZ6prtLTJIsdTRQq92gZ2
	 zBUJujCPu/LUz1gGrss+Aju+8FUXAr3Iwtixri/9H0CzgR0kOsadK5/jv9kdt1Km1rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FWn+ozjb;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98226606A33F
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 16:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98226606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FWn+ozjb
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-563a0462094so1998272b6e.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797265802; x=1797870602; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IQz6Eyho0ZYcmtJjrNsVlCh42lrosu6r1DRocS4PvYE=;
        b=FWn+ozjbnYnnezXJT3RGPl4dqbu4EiuE1uxUuKA8iMocLEe/QEibdc5Y8ezjtwFp5h
         PN2Gv3sZO+9XNfMfSsDHZiNenAfbC5Knde19cLFInJ/EUD61KmQ+W+M1snTwCy7by/oq
         NNh8vKiySCThKFPtJlPeu9QSUKnOMGcEv1p8bs3lQWL0dVMRDByeZHmtz19ySQMDch9H
         XjzDtgdsWZsxVs4cfPW162jvJoo7B17RTN4ikXHkVZ0bteZ6c25DEczsGV/HJRpIVWmY
         +bz81sJ9Hz7PD7i5S+NGMuw/Y2Z5W/qumKBptzalSwGXoFR2CD6GHavBivjpfTERsfSA
         QQfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265802; x=1797870602;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IQz6Eyho0ZYcmtJjrNsVlCh42lrosu6r1DRocS4PvYE=;
        b=aGpdQhORjJJMCbnuo3Tn1ni6BTF9JB/0apsb8N2xTxqHAXc64DWx4lSBAWWYRfIBHE
         zrAZkyEf512Oi1+3a/+39MiQU3rxWRUFFym1OH/pZ5UQRxw7bPnxUOa0MnXM1C50Zphl
         6AOiYO1OUneZU77cgelDPIiTS0oLlDilK4+W3YUZpSChd8SaJSYUsPuM+VYyVAgiHm+9
         Ls1q8Tu4oN/oYvZ7CNum/crZw8NnVVpiNUOg/Ujs2OBTFE2GHgew5Z9eiWu96vvwB7rg
         HNAR4LP9EIqkQMQN0HKTaqwiWjkb74kTj/gK/2OJafEqznNAaCClgw1yl84UiM6fo9LK
         pFlQ==
X-Forwarded-Encrypted: i=1; AL+hErHkwFrewiR2FNON+4RE7VsH0E3jnmo6zpPyJXu06ZxNkY8ONCJlgHlkjTINT336/CAASv+O6w7Q6hHg@vger.kernel.org
X-Gm-Message-State: APuU4Z9yOVMux6UOEz14D8alTkxezdgNQ+Rz/2AWwT4uRUHGWf4rprY6
	sxxjzvhOtGpQRkCjWAffQtppSxenRM4vuOPbxlHh47ZfR1uEqGdlwvbnsa15CIVmoG8=
X-Gm-Gg: AZFdTZf7xxoZocz8ER8lF8tPUWHsM6f6wjo8nRU23SHvzlwctwCfhy88X/DSC0D8PZZ
	1ziy/hIkKpAciN6ecb1h6Bh4Kf08ly21gH0XF1C6IMl+vGUkvRGM4jX9To1kyZNJ4YrvYIWdfWD
	aWAe8YzCQKudC93tcBmAQYeEcYiOWMZf2LltTAeNRTHrganDtTq/zLNq75aSLAHnw473fpqzsZB
	ucnekeA+6Ol04Zac6Uc2nazKCB9XqNWXUWt8oKnehKAREGGenftFRUudrNeSxH7wqmvKMthTu25
	2k0SgvG3RBPMhYQoLMt8IacVS2uU6iiLZf4pyF298C5J4y6jBpOwS+GBbJxakWaQPiiUnGxM9yX
	UVCNN5wtwRPedkKOoCk0Lvki7D0evifV62q93udCTPS/J38lRrlVLRw3OgfBOk0sVIbzzdB4HDA
	vyUsKHoL4A/rqM0RIMjDkxAQudATSpcvnEGr4kZSX79g47rGA0ma5/ufKLNW+Yoi08E4ZuAhfUV
	6oFXOR35ZlV8FEuUdfRVHt5OJYin7iLVAwIubW/RSEOVbg2HweOoKAOv7g24+zTABIO/ecklmin
	6Uv5/U9D7ilKVqO5rmqhFzTC1vrRHiLXvrOCtYaCGkebbxPLorwVQj5qvh//hg4gUGF99WbOFiD
	Te8ZRSzB6C2sMBxLDHS1DBqw7
X-Received: by 2002:a05:6808:c16a:b0:4d6:92b3:c1b7 with SMTP id 5614622812f47-57fe9b818b5mr8737837b6e.58.1797265802362;
        Mon, 14 Dec 2026 08:30:02 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:300e:26ab:7b88:ccd9? ([2600:8803:e7e4:500:300e:26ab:7b88:ccd9])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff50423ce4sm5502529fac.0.2026.12.14.08.30.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:30:01 -0800 (PST)
Message-ID: <edc8f4f4-84f0-470c-8b7b-25657abd599a@baylibre.com>
Date: Mon, 14 Dec 2026 10:30:00 -0600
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
Subject: Re: [PATCH 1/2] dt-bindings: iio: adc: ti,ads1018: add
 ti,dout-pull-up-disable
To: Jonathan Cameron <jic23@kernel.org>
Cc: Kurt Borja <kuurtb@gmail.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, Chris Hall <c-hall@ti.com>,
 Patrick Edwards <pedwards@ti.com>
References: <20261210-ti-ads1018-dout-pull-up-v1-0-a9857d195917@baylibre.com>
 <20261210-ti-ads1018-dout-pull-up-v1-1-a9857d195917@baylibre.com>
 <20261213041550.29a8c38a@jic23-hlaptop>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261213041550.29a8c38a@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/26 10:15 PM, Jonathan Cameron wrote:
> On Thu, 10 Dec 2026 17:12:33 -0600
> "David Lechner (TI)" <dlechner@baylibre.com> wrote:
> 
>> Add a property to disable the internal pull-up resistor on DOUT/DRDY.
>>
>> The chip has a weak (400 kOhm) pull-up on DOUT/DRDY that is enabled by
>> default and only active while CS is high. Some boards may need the pin
>> to be high-impedance instead. For example, when another device on the
>> shared MISO line drives it low, current flows through the pull-up. Or
>> the board may already have its own pull resistor or bus hold on MISO.
>>
>> Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
> Can we use any of the pinctl standard properties for this?
> 
> bias-high-impedance seems to exist for instance.

Since I wasn't implementing a pin controller, I discounted this idea. But it
does look like we do that quite a bit already. I would use bias-disable in
this case.

> 
>> ---
>>  Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml | 6 ++++++
>>  1 file changed, 6 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml b/Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml
>> index 81ee024be2e3f..4c86b5560a4c0 100644
>> --- a/Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml
>> +++ b/Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml
>> @@ -45,6 +45,12 @@ properties:
>>        interrupts triggered by an SPI transfer.
>>      maxItems: 1
>>  
>> +  ti,dout-pull-up-disable:
>> +    type: boolean
>> +    description:
>> +      Disable the weak internal pull-up resistor on DOUT/DRDY, so that the pin
>> +      is high-impedance while CS is high. By default, the pull-up is enabled.
>> +
>>    '#io-channel-cells':
>>      const: 1
>>  
>>
> 

