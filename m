Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057463;
	b=fV61CfnChnTUrazowmSniOeFWPgp38t296qLDEASecsJtzUCKFcDvER6PHfLrRlarrYO
	 2dhNNsyg63SC1ZRvrlcaEkp7eP0qPpWKAgyiChwWJcpSVD73CrPWVqXTSLOG0k5AMfAT2
	 tiRUzBEgg5Y8pgBDUMn6UDwbV17W9fp8j6dUF71QQWu2m75EY20rdwYqbfX46u/fTkzhg
	 9LTKiI60CRkiceKVKOHal+Bslg8x0w3Ayq9yOEzL0DNiprwNdtuGAQNgUd05G2fEjmk7q
	 OzPwTRDRemBcoLuXsBxJY9Li9v3IBpcApwQ2etaoFb6Jefc1ilh0gA8EccAWJWHIBHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zkw5tOxflYwZkHQrjSG3RhKuvoMOHQzh9gF8+j4NM+w=;
	b=EC5gHUVd/in2RmVfwpzhJhlLsBibpenowEP6siCa0DftQ9O+SyvvYTQkMQCW9Q8t4KJl
	 E6el4LTRqqCf9iyuHW9iq445IohSlcHIihY1LhDyKoQ0Cz/xcHkXDhw1Tp6IYKdEbymKh
	 AyYuaghoN3poMGRITAwC3B/sqAlz/QX8+NxP0fdST2roxD4jiDwWaNi+LC86yXQktb9qp
	 ZI017DkOzaTz3w4ZYcORVIQzi7veZ8xKnMSR0t6Tn1Bzak5gPiOAQUz9ccuGbumOrp6lC
	 BGJqDABqyCI3ddYAMCKwMdbPNcoB/wp5AGmai0T5QreEFiNXck5UAzkF88NF5S/VElA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=H7YAfa9g;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3C2606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 16:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A3C2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=H7YAfa9g
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso9550559f8f.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:51:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796057460; x=1796662260; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zkw5tOxflYwZkHQrjSG3RhKuvoMOHQzh9gF8+j4NM+w=;
        b=H7YAfa9gUlAsg4UzeYomdakakKD3haJ4qGFbD5xtFHcemkBw8hB2czPNxCR19AR0dL
         y0YLF+Nw+G4KewKA42kIpuMCLdzKu29UnGd0PM5sIQG7g6FJpikPr8F68BxHTx1IHbEl
         HsPWi4VAWErGvqTvjKv7nVJq6PkPgEJ1a31vixxapfU5j5zz5XCJKzd39E99RC2bzBPh
         o1z1LXN1dphymepV0xNMblmLcdec+nauRLUxtmBrZVEGRnUxmFAPIIhPflO47rjzbJeV
         SaZy4ZbhrzPoEzH58/2VMhDKW8DjQtIHlK6X7WYCbqtK/nreaN5301Ct88JzVqa1mXE+
         QWGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057461; x=1796662261;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zkw5tOxflYwZkHQrjSG3RhKuvoMOHQzh9gF8+j4NM+w=;
        b=gn+mRxRVS4IkIx73HjK59YxgIocio57FhLOmx+AcULzz0Yd3tfG30wxw8lziTVCrEd
         nr8Er5Fdy8SZGgNY0xFoThH+GvDGpmCiyXFFW3al5/wnyb3fXj6FGcRdwn2EB3EGLu7i
         4syyqiVP3HEgNxiFti4jw7R0g8+lePHA9PTh/kFb1N18j6Hh92+gLeJFtgXwVO9/+Jwp
         oTblfjpsbJDVtP00LosTldgjGVzU7azM+Rn7UHXmHg9F1Ud0ZosTRDznP1K56kBWQhHc
         b1aG97bPyvhbzil8FTYAGIuzFsTeES5F+nwLT0JAfrSSjCmcPah3LMAwBarg3VNQ5KT5
         K7bw==
X-Gm-Message-State: APuU4Z/+a8e327TLoMqqlpEUJ9sraIbkQm6/n465h1jBlc6aXC3FkYDP
	BB/9tmSyZHSDH7Dx2tgzJBxzFCR7dFG3PeTBvKoS+513a/TThNtTcCpxAtFUUOTkCwk=
X-Gm-Gg: AZFdTZcUQjxuSx1dlsrj9OdZYalZBry6RERHP/M3QkfMXUNMxYcnfk9DOuYk7VUD+/a
	pH1xBF6qFzgmz7zbNPv6TyBOXX+iEkhBLe/47O9uKluhXkDSjWtVUPNFWsQ7VHapQrfwOnze8li
	PU+UeKaW5vf+eAguy+1YG7rHYVpooig3JgX1H5RQ/UZxRRWQf+E2oOPO0Es2Bnf5XjuQJmJ90et
	jfqoWER8n16ts0H9P/GDsJ1M4RNUXB7PPJg//Px0J31HeyCRoJEzsCZM4aNI7t57GM+jbcsSR1E
	1cIn+q9IoQOLAbtF0/rCEpw23oY8LsrcfYFnRSz1isKsmY6y3imWUUxY1/tZmr76r8EehEBFyxr
	qKKgomKzmDgaQkE5VUfO46KJ/1+yUvGpLqxChZJ8MRG2FFmtvINAHRgOaoaYitD54e+jg2igkds
	JPobYyMwGEcGtENGcf2aIOCjhCsV9l/IsHhIwyxR8py/ipMTOhi2pw9ilnINnEmhx/5vYOJamOl
	Q1qpfVBvz6RSET1dkGncAVJdAxMOXCQDailMD0jBGSapw2nbokllEZBLyQpZQO8GGlvG0PfIHXE
	xGbDM9HwAv2ZZPdD1ReeFoPznpeb5U0gRcJDPnfKZxB7TRVr176Am6NgICZywDoc+r80mEaWoVm
	GyOg6xXU=
X-Received: by 2002:a05:6000:18a6:b0:48d:fd4d:7fbf with SMTP id ffacd0b85a97d-4abab5ea3a8mr70603899f8f.4.1796057460308;
        Mon, 30 Nov 2026 08:51:00 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:f889:c93:19f8:886d? ([2a01:e0a:106d:1080:f889:c93:19f8:886d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm64272633f8f.30.2026.11.30.08.50.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 08:51:00 -0800 (PST)
Message-ID: <f96e2c90-34b6-4273-9e6f-fe2f92b9cad4@linaro.org>
Date: Mon, 30 Nov 2026 17:50:58 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v8 4/5] iio: adc: add driver for the MAX34417 Four-Channel
 High Dynamic Range Power Accumulator
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
 <20261130-topic-sm8x50-iio-max34417-adc-v8-4-6efef2782816@linaro.org>
 <sashiko-outbox-241604@kernel.org>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <sashiko-outbox-241604@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 17:43, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] iio: adc: max34417: missing hardware OVF recovery in
>    max34417_read_voltage()
> - [Low] iio: adc: max34417: integer truncation in
>    max34417_calc_input_correction()
> --
> 
> commit 9ace5564b012f4fd085ba7d50f6b5c2ae73e3e15
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> iio: adc: add driver for the MAX34417 Four-Channel High Dynamic Range Power Accumulator
> 
> This commit adds an IIO ADC driver for the Analog Devices MAX34417
> four-channel current and voltage monitor, supporting voltage, power, and
> continuous energy accumulation over I2C/SMBus.
> 
>> diff --git a/drivers/iio/adc/max34417.c b/drivers/iio/adc/max34417.c
>> new file mode 100644
>> index 0000000000000..71a24d62c59c1
>> --- /dev/null
>> +++ b/drivers/iio/adc/max34417.c
> 
> [ ... ]
> 
>> +static int max34417_read_voltage(struct max34417_data *max34417,
>> +				 const struct iio_chan_spec *chan, int *val)
>> +{
>> +	struct regmap *map = max34417->regmap;
>> +	u8 buf[MAX34417_VOLTAGE_READ_LENGTH];
>> +	s64 delta_us;
>> +	int rc;
> 
> [ ... ]
> 
>> +	/*
>> +	 * Move the new UPDATE data into the SMBus read registers.
>> +	 * This will also reset the accumulators, returning the power accumulated
>> +	 * since the last UPDATE.
>> +	 */
>> +	rc = regmap_write(map, MAX34417_UPDATE_REG, 1);
>> +	if (rc)
>> +		return rc;
>> +
>> +	/* Save the timestamp for the next read */
>> +	max34417->last_update = ktime_get();
>> +
>> +	/* Continue reading voltage even if local accumulation overflows */
>> +	if (max34417->cam_mode && !max34417->overflow) {
>> +		/* Retrieve all channels to avoid missing data for other channels */
>> +		rc = max34417_save_accumulators(max34417);
>> +		if (rc && rc != -EOVERFLOW)
>> +			return rc;
>> +	}
> 
> [Severity: Low]
> Does skipping max34417_save_accumulators() when max34417->overflow is set
> also skip max34417_check_ovf()?
> 
> If a hardware accumulator later saturates while in Continuous Accumulation
> Mode, MAX34417_CONTROL_OVF is never cleared and the device stops measuring,
> so subsequent voltage reads return stale values.  Calling
> max34417_check_ovf() when max34417->overflow is true would keep voltage
> measurements running.

Overflow is a software overflow, and the last max34417_save_accumulators
call already checked OVF, but yes if someone enabled the CAM mode, left it
run for 4 days to reach software overflow and then suddenly stopped reading
energy (which would return -EOVERFLOW) but only Voltage, it would probably
return stale voltage data. But according the the datasheet the OVF bit only
stops the accumulation modes, so the voltage would probably still be valid.

> 
> [ ... ]
> 
>> +	case IIO_CHAN_INFO_SCALE:
>> +		switch (chan->type) {
>> +		case IIO_VOLTAGE:
>> +			/* Scale to mV */
>> +			*val = MAX34417_VOLTAGE_CORRECTION_SCALE * MILLI;
>> +			*val2 = MAX34417_VOLTAGE_FULL_SCALE_BITS;
>> +
>> +			return IIO_VAL_FRACTIONAL_LOG2;
>> +		case IIO_POWER:
>> +			/*
>> +			 * Scale to mW
>> +			 * (1000 * (Power Accumulation / Counter) * Correction) / 2^30
>> +			 */
>> +			*val = max34417->input_correction[chan->channel] * MILLIWATT_PER_WATT;
>> +			*val2 = MAX34417_PWR_AVG_FULL_SCALE_BITS;
>> +
>> +			return IIO_VAL_FRACTIONAL_LOG2;
>> +		case IIO_ENERGY:
>> +			/*
>> +			 * Scale to Joules
>> +			 * P=((Power Accumulation / Counter) * Correction) / 2^30
>> +			 * t=(Counter / Samples per Second)
>> +			 * E=(P * t)
>> +			 * Can be simplified to:
>> +			 * (Power Accumulation * Correction) / (2^30 * SPS)
>> +			 * And scale expressed in Femto (10^-15 precision):
>> +			 * S=(Correction * 10^15) / (2^30 * SPS)
>> +			 * With the maximum input_correction of 2400, it fits in 64bits
>> +			 */
>> +			num = (u64)max34417->input_correction[chan->channel] * FEMTO;
>> +			den = (u64)MAX34417_FAST_SPS_CAM << MAX34417_PWR_AVG_FULL_SCALE_BITS;
>> +			scale = div64_u64(num, den);
>> +			iio_val_s64_decompose(scale, val, val2);
>> +
>> +			return IIO_VAL_DECIMAL64_FEMTO;
> 
> [ ... ]
> 
>> +static u32 max34417_calc_input_correction(u32 rsense_uOhm)
>> +{
>> +	/* Derived from Table 14. Correction Factors for Various Current-Sense Resistor Values */
>> +	return (MAX34417_MAX_RSENSE_uOhm * MAX34417_PWR_CORRECTION_SCALE) / rsense_uOhm;
>> +}
> 
> [Severity: Low]
> Does integer division in max34417_calc_input_correction() truncate the
> correction factor to whole Watts before max34417_read_raw() scales it to
> mW or femtoJoules?
> 
> For a shunt-resistor-micro-ohms value that does not evenly divide 2400000,
> such as 33000 uOhm, 2400000 / 33000 truncates 72.727 to 72, giving a power
> scale numerator of 72000 mW instead of 72727 mW.
> 

The precision could be enhanced for low shunt values, it could be a follow-up patch.

