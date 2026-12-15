Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346489;
	b=hCfzFcVsdvR/Of6D0UJhl21QGlZXSJCIbBW83TjoJD4D4K0Z75gCXeNMiFhrNJfVk7Gw
	 ttCSTn9PhBet/kT5DfOwEsGEtd1d3Wcms6mi2vyvek6OXMhfUeh71hW6fPJFV40Wv7ere
	 +C5Ft0vkxpmGa4qLilzxd9HK/2bjZTkixnFUQkS77QYKsN3T272gMPTfm9pl9Gzg/eY2h
	 D5DyJojYhgpNaImloosvNUQYbNICyccA9aOfClkN2/iZfSPSz8I1IP+KNfhOY4s4Wniyy
	 GvTNMtjmoU25+K/Avn6KTLaCnouXqCKeSbEylBqXFpogH6/Mp4jMfBViqstmconaxaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=C/laEuXxsRVEoDFRrwWNHsD6GwhhvdTz1aEeUimenqI=;
	b=GDR26XYSDbroWxIwcT5f1nWj/mFvN2HJbB+gzDI1mpx8c5E1NxOHqT30uha2WOzEA7h8
	 YVCNNLj1e09W1AQLP74kIyd45ppQmwG+kjJVNc0XeXeqqKGv60de7v9xALXHUttdtJamq
	 UooEEhPstiZVgmODkzyUcyeh2SrHt1ZZIMuJ8tPAeL/SOiyuxxvBMiEENJV/lImTCF7YV
	 fvF6FKB6v9YKdTdS1YXOVRiReKqwd3/tI/bN4fvznuLQUWQdma0aMvfP/AgQuCaLluNJA
	 9r0rPAj06nq2+DP8AaJe/2WEdaip3hY5DcaliAvrR1Rv6nXDAHGqZdJG5zu9HOwLvew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Zm5Yq3bP;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B0D8606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B0D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Zm5Yq3bP
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-490d59c3edaso592363f8f.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797346486; x=1797951286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C/laEuXxsRVEoDFRrwWNHsD6GwhhvdTz1aEeUimenqI=;
        b=Zm5Yq3bPwVupshmaTZ+KFPONGRLFXLofjb0eDCdArq9Q+/a/1W73NWvJ5f8f+8VLFS
         ozj9+7oZ8oHN25J/Q7SlI+SnMZpjtE9AXPJKtdeED2UfSpQlwMtdoB/C5SjnqTj4n952
         uKmNv+2vRUU1XRE88np/yPCxO/pokB9Cr90NSpTegm/lcO96KiK550dbLbhQuRx/lIPG
         BpXcTZqpo3bZ1aCB4o4DxokkIYUDi3h6jkM+Q0XNM203v5lPahHsNZmSI7a2mwkXbyk/
         j8Hi39+aQGjjhOWiuH8cF8hufdEsVv3jzaM/ksxTmVQw1CxAFFJ9c8J4OAHXWmvvXdCV
         vHpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346486; x=1797951286;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C/laEuXxsRVEoDFRrwWNHsD6GwhhvdTz1aEeUimenqI=;
        b=x+ZsB0tobY/SHAR+JngaZgpnHRqr/3Orx72oZtTWz3gKHtkiGtHsi1LgydNLvIDZeZ
         fxZUGkjzjhYcCtujqJS8tod2Mj4DxaaVEoDrwlcR+WFoe9qkm4yjqgWac2fUZLkMw+pg
         IlvE+jwOLyQvd5OXys5LeZOXK4f+i1j9mdu6pvODpjPULyR604cxSNuApxgknm0AjmmU
         dkZWZhjduBJ7ZdSY3T1LkHUCxZoQh7yKyvzWW/jCG9K1MvfCefBFIc5oSV9GjCxmpvF6
         H05zoDXKc7lC7YWyKZs2a0vrRSZYrzrCez7bLbtUAspzZR3G4X7yQvJ5VzW9zZ4E43Qr
         DCSQ==
X-Forwarded-Encrypted: i=1; AL+hErG9Vy8M5dhxCiv8/09woWoAlbbZDnuLevAY5BogwN3N70L1iuKzrf1nrey4MOJZPJsTXfB9GOJTtpTF@vger.kernel.org
X-Gm-Message-State: AB4q+uFI3z+CvqZHYi+//+/PI9eMowamOwza7Lb5d7AZjE+Fi0WCiCWy
	kMsLM0u6dUkKzo7yxkgh/DtV2j5nMCIBS70JYPHmAgz1RrpA2fHL8exhtW26TSevioCu1yD6hI5
	6hJ0G
X-Gm-Gg: AZFdTZexTu/HaKGNIsXd9KrrzIlpEcAxw9SEnbmt+xpk9ULLwtNrEF2OUl/sn2//bW7
	8Mbbe+zKfN5OpWTleTsk2vsIzfvLOGTEatdDEeCkcXT5B7eZXIpdRjyphOvWASXGhaFW9153Jiv
	pA5NKjLaQ0cIJLsTDGEs7K7mNpOtygTA4qXHGUxUpTtv5z4pFnEiqlvbIKCvHO1p9TOIFPXGjet
	KJ9zK4s7U/Qe8ACk7pLIvjSr4kt/shz2mDJw1cPNNX0nZeLC/IDnq7stxSW2mFfjtWK/nXQBvwC
	AcTIWvUgiE/jQg3aWzFnWEMEpepsOEllyt0tyYfpvtN3UnmnsBMfsB+pxFbburFhqAZ1AcLjj5F
	JjJC3SX29O8yk3Rkiu03OiUfH57lcOH6Oil3WMORGP9f/I5g4gHk3g5/+oWVmKlJI6ToAxyHKfZ
	c/j7I/JFmxVHgFnTvrlfTPdaqIsg6ZFR9wLh6NkH+ekY+W6Z2GuFx8G9fh4uyQdEZAd9tVinfj8
	YRUAVhjbXINV2cc/m47zY2cO4L7fEX6jfewlvAHUZbhIT65OS8AW9bdi157dIJ2BkRaILW0s3Md
	4paknnw3MbRLqfHaJJbEvlSIkbThPR3uvQp3OCnVRVPJED3z3vzof0HpxDiB4jI4z5a6WgEUliG
	4UaS34SmwFH+C8ZyyNT0KXQo4Kn9TfCgDVuPc+bBhOsdwK9tOmQGo0lrn4ObHONq0klaLZkagEf
	NI1lxOs62z
X-Received: by 2002:a05:6000:603:b0:491:cd7:e96b with SMTP id ffacd0b85a97d-4e90502fa22mr5728417f8f.15.1797346486525;
        Tue, 15 Dec 2026 06:54:46 -0800 (PST)
Received: from ?IPV6:2a02:842a:aa82:f701:d0cf:8b55:c45a:2d6c? (2a02-842a-aa82-f701-d0cf-8b55-c45a-2d6c.rev.sfr.net. [2a02:842a:aa82:f701:d0cf:8b55:c45a:2d6c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f59aasm4199649f8f.30.2026.12.15.06.54.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:54:45 -0800 (PST)
Message-ID: <9ca66c2c-d4d9-43fa-9d3b-5804c09392e7@baylibre.com>
Date: Tue, 15 Dec 2026 15:54:44 +0100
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
Subject: Re: [PATCH 07/10] hwmon: (pmbus/lm25066) Add support for LM5066H1 and
 LM5066H2
To: sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
 <20261214-lm5066h-support-v1-7-d8d49ec150d3@baylibre.com>
 <sashiko-outbox-268782@kernel.org>
Content-Language: en-US
From: Julien Panis <jpanis@baylibre.com>
In-Reply-To: <sashiko-outbox-268782@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/14/26 15:54, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] hwmon: (pmbus/lm25066) unscaled b offset in lm5066h_pin_coeff
>    for 10/12.5 mV
> - [Medium] hwmon: (pmbus/lm25066) 0xa0-0xa4 collision in
>    lm5066h_read_word_data()
> - [Medium] hwmon: (pmbus/lm25066) wrong write order in
>    lm5066h_set_current_limit()
> - [Low] hwmon: (pmbus/lm25066) lm5066h_setup() writes registers before
>    DT validation
> - [Low] hwmon: (pmbus/lm25066) missing Kconfig update for LM5066H1 and
>    LM5066H2
> --
>
> commit bd790abae4761912cfb4201a1d9127d6061f41ed
> Author: Julien Panis (TI) <jpanis@baylibre.com>
>
> hwmon: (pmbus/lm25066) Add support for LM5066H1 and LM5066H2
>
> This commit adds PMBus support for the TI LM5066H1 and LM5066H2 hot-swap
> controllers to the lm25066 driver, including their conversion coefficients,
> min/peak/average telemetry registers, and device tree properties for current
> limit and ADC full-scale range.
>
>> diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
>> index e6617f47ca84e..8f0fba02fe469 100644
>> --- a/drivers/hwmon/pmbus/lm25066.c
>> +++ b/drivers/hwmon/pmbus/lm25066.c
> [ ... ]
>
>> +/* Input and output power, indexed by ADC full scale range and current limit */
>> +static const struct __coeff lm5066h_pin_coeff[2][LM5066H_CL_COUNT] = {
>> +	/* ADC full scale range = 1 x VCL */
>> +	{
>> +		[LM5066H_CL_10MV]  = { .m =  4256, .b = 6690, .R = -3 },
>> +		[LM5066H_CL_12MV5] = { .m =  3404, .b = 8003, .R = -3 },
>> +		[LM5066H_CL_15MV]  = { .m = 28370, .b = 4699, .R = -4 },
> [Severity: Medium]
> Should b be scaled down by 10 (669 and 800) for these two R = -3 entries?
>
> pmbus_reg2data_direct() computes (Y * 10^-R - b) / m, so changing R from -4
> to -3 requires dividing both m and b by 10.  Compare the 2x FSR entries at
> R = -4, where b is 6692 and 7998.  Leaving b unscaled inflates the offset by
> 10x, shifting power readings down by about 1.4 W (10 mV) or 2.1 W (12.5 mV)
> on a 1 mOhm shunt and shifting written power limits up by 6 to 7 counts.
>
> [ ... ]

The values are the datasheet's, verbatim: SNVSCT1A lists m = 4255.5 x
RSNS, b = 6690, R = -3 for 10 mV and m = 3404.4 x RSNS, b = 8003, R = -3
for 12.5 mV, consistently in the READ_PIN, READ_PIN_PEAK and READ_POUT
tables. I agree they look odd: they are the only entries with an offset
of 6 to 8 counts, all the others are below one count.

I checked them on an LM5066H1EVM (250 uOhm shunt, 48 V, 4.5 A load),
comparing READ_PIN with READ_VIN x READ_IIN converted from the same raw
readings, at every 1 x VCL current limit:

     current limit      PIN / (VIN x IIN)           PIN / (VIN x IIN)
                                 published b                    b / 10
     10 mV                0.981                    1.018
     12.5 mV             0.967                  1.022
     15-25 mV          0.942 to 0.977 (0.958 on average)       -

With the published offsets, the 10 and 12.5 mV points line up with the
other thresholds. With b / 10 they would sit about 6 % above them. The
board only develops about 1.1 mV across the shunt at 4.5 A, far below
the datasheet test conditions, so this is not conclusive, but it does
not support changing the datasheet values either. I will keep them in
v2 and ask the datasheet owners to confirm; I will send a fix if they
turn out to be a typo.

>> +	if (new2 != *setup2) {
>> +		ret = i2c_smbus_write_byte_data(client, LM5066H_DEVICE_SETUP2,
>> +						new2);
>> +		if (ret < 0)
>> +			return ret;
>> +		*setup2 = new2;
>> +	}
>> +
>> +	if (new1 != *setup1) {
>> +		ret = i2c_smbus_write_byte_data(client, LM5066H_DEVICE_SETUP1,
>> +						new1);
>> +		if (ret < 0)
>> +			return ret;
>> +		*setup1 = new1;
>> +	}
> [Severity: Medium]
> Can writing DEVICE_SETUP2 before DEVICE_SETUP1 transiently activate a stale
> current limit on a live rail?
>
> When LM25066_DEV_SETUP_CL_CFG is already set with a 10..22.5 mV threshold in
> DEVICE_SETUP2 and probe reconfigures to 25 mV or 50 mV, clearing
> LM5066H_DEV_SETUP2_CL first immediately exposes the old LM25066_DEV_SETUP_CL
> bit until DEVICE_SETUP1 is written (or permanently if that second write
> fails).  For example, switching to 50 mV with a stale 25 mV bit can trip
> overcurrent protection on a live rail.
>
> When *setup1 has LM25066_DEV_SETUP_CL_CFG set and new2 clears
> LM5066H_DEV_SETUP2_CL, writing DEVICE_SETUP1 first while DEVICE_SETUP2 still
> overrides it avoids the intermediate state.
>
> [ ... ]

There is an intermediate state, but it can not trip the rail: it only
exists when moving from a DEVICE_SETUP2 threshold (10 to 22.5 mV) to the
25 or 50 mV setting of DEVICE_SETUP1, and the stale DEVICE_SETUP1 setting
that shows through is then 25 or 50 mV, i.e. always above the old
threshold. In the example, the threshold goes from at most 22.5 mV to
25 mV and then 50 mV. What can happen is the opposite: going from
22.5 mV to 25 mV with a stale 50 mV bit briefly loosens the limit to
50 mV.

Still, there's no reason to allow either, so v2 will write first whichever
register does not select the threshold yet: DEVICE_SETUP1 first when
moving from a DEVICE_SETUP2 threshold under register control to 25 or
50 mV, DEVICE_SETUP2 first otherwise. Your suggestion alone would not be
enough: coming from pin control with a stale DEVICE_SETUP2 field (it can
be stored in the EEPROM), writing DEVICE_SETUP1 first would enable
register control with that stale, possibly lower, threshold. Writing
DEVICE_SETUP2 first is the right order in that case.

>
>> +		ret = lm5066h_set_current_limit(client, cl, &setup1, &setup2);
>> +		if (ret < 0)
>> +			return ret;
>> +	} else {
>> +		cl = lm5066h_get_current_limit(setup1, setup2);
>> +	}
>> +
>> +	if (!of_property_read_u32(client->dev.of_node,
>> +				  "ti,adc-full-scale-ratio", &val)) {
>> +		int new2 = adc2;
>> +
>> +		if (val == 2)
>> +			new2 |= LM5066H_ADC_CONFIG_2_FSR_2X;
>> +		else if (val == 1)
>> +			new2 &= ~LM5066H_ADC_CONFIG_2_FSR_2X;
>> +		else
>> +			return dev_err_probe(&client->dev, -EINVAL,
>> +					     "invalid ADC full scale ratio: %u\n",
>> +					     val);
> [Severity: Low]
> Should both DT properties be parsed and validated before writing hardware
> registers?
>
> If ti,current-limit-microvolt is valid and ti,adc-full-scale-ratio is not,
> lm5066h_setup() returns -EINVAL after lm5066h_set_current_limit() has already
> modified DEVICE_SETUP1 and DEVICE_SETUP2 without rolling them back.
> Similarly, if the second write in lm5066h_set_current_limit() fails, the first
> register write is left modified on the device.
>

Agreed for the first part: v2 will parse and validate both properties
before any register access, so an invalid device tree leaves the chip
untouched.

For the second part I will not add a rollback. A failed SMBus write at
probe time means the bus or the device is not working, so a rollback
write would most likely fail as well, and probe fails anyway. The next
successful probe rewrites both registers from the device tree. With the
new write order (see the previous point), the first write alone never
changes the active threshold to something else than the old or the new
one either.

