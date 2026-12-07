Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632275;
	b=ybUwnuzoQqtmSbvxHwgMW2cNCsyKdQepsCpFJkhPLy8zrhDP/zBD+4+txTOO4xT537d9
	 yLtReTQxblsSOZ/a1yhVFcDh/aGTvY8qZ3ONIdy8fCbGD2idVibJEeRL67e7CEFj0ItqS
	 kYHL4pdvUORXUW4AdapjqqT6rpUwttMHwDoBpRZRh/yWWP7usXpKkjAEp2w3CUaCgLf1W
	 cyYRGphmi1FkLEBnoEBmT/I6HyVkNAeSd0WvY05zoOHtP8q2zwAXMOaervmg9Ls6QYsxJ
	 b0h32htBIB7XOxYXw3rh6A5YLbARRFqt2h3N6rhdkHLniLg8w/QTo+MI6MT8e7P47lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=QmpXuBbQQo69gzcKFMxEX/6UjiLkhMJzNrE1kHbt+5o=;
	b=EZg3kukqKfZ6OL7yeAgKXVRjc7ZHleN+T8RwXjjju3Q18w+hOig6oQvY2ppLkE5dNw9T
	 oqvTHU4ko2A3EIftPeMv+v/4r6HHeajqjNskGkouiKu/eDvuDaB4YGnLyAB4pknOOXC/6
	 NVw3rsX8sLVuTiwfJ4JzRRFe6tB7XPLVFPPN8Zb13b9Y/1RuoHDbvCIJYrLKX34M8C1jy
	 A6sEFYjryxnu+bZSH/zo1m7qovQYFQa7dxncpC9SRXUXZ75hcnRM2ojdSaVcWTSI4KogP
	 HiaTF9BwRxSXT2Y/0htNsAx80v6wiciqsj9nI9pUqw8QMvg5xuEq5PsfbbOxykiegGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ja7kc3HC;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE2F4606A322
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE2F4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ja7kc3HC
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1748310f8f.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 00:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796632273; x=1797237073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QmpXuBbQQo69gzcKFMxEX/6UjiLkhMJzNrE1kHbt+5o=;
        b=ja7kc3HCIuqf5yrB4zKHkdfpRMG/1OP/A0m56ENDpGZ9GJSQa1TdmByKx2SgwvrOwM
         L+rZJD0Vs9ms5OpcuqWvzg/PLAG5IIkhvErI8v/zE38BCrBjtEX6KO+TO6iNUMiyqXS7
         /36Ehzx82tJ0c7Zp+5wfO/5KhgaQfzCOjU1DuGZbNSSYCUN0alcq/v+YpJFIHIQ0PlsN
         HwTxx2F92BsgzQjphSscWJDWbCEcYfzrFYaFFC2LIA0TPwbqzVX9tK/Eqcm23rST3Usv
         NEjSGjZhHYAJg3+oKOYEKUyTq4RUjnCxosHhNAqWztU8aOxMsPrFKR9Oa+vhz0jFzsq3
         We3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632273; x=1797237073;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QmpXuBbQQo69gzcKFMxEX/6UjiLkhMJzNrE1kHbt+5o=;
        b=wcoAMC7ZidANdel1/vc/TcqgIRVzquTJZ/cKn9tJHhWjrOikTiLAWhdGt8tMgV/ybe
         2FBrEmIUzkRA78g8MbeGFBuOwz7a/BRzOJEv8pgk+OWygpevGHVcLlXPHaO9pG+HUjB8
         JXTqYPvzg/F2MjcjaqpfGLErTSqIoOetaO0steNnEQ7XGpxra6v4RcaifGYpzcSsTkQj
         JYBzrTe/qV8VD6LB7e9E5gifc1NioauuQFYdr3iCu8LdbjlzVw19ajg80Pec5bfI1h2s
         H6bShySlLvUf4syUC/f1YPRV030yJp1Uq/G/EfAlcTn1f5yzwGlb2TQahexyrwNtPWnR
         6NUw==
X-Forwarded-Encrypted: i=1; AL+hErH66fxUaFTPkA3IdBcSnDvcajeQ3FwidNk3ZW8mB42O/JTcm9Ge2TSBIuvdeZE13sbTEo0mWAdiC61i@vger.kernel.org
X-Gm-Message-State: AB4q+uHA0y3UtOegtTUEyZzclPBWa21KgpNYeX8vcRtXJ+4kKLDbtqWV
	0qpoVRFvRQeQxjtcAuMLQCN3O517nY8KzIDChd89k1YVwcJh1gjdHKbbjvleGi/W/aQ=
X-Gm-Gg: AZFdTZd3mDhzjxBvor3h63obfRJ/lCQR9u3m1VN+KzTLY2jlcPceOAvb4CPFbkz896y
	Dp4FCxnEWbQ/QiLlP+V42fVLz0ezPUNhBUFnr6npPtXjcxlw7Su5cy7tkvB1E+nOKcunm3Dh396
	dWNMBhenJQVIRcgDh02Ncf57BDkJ879GzfQrKz7zb0z+HphDkSyTjyZtItB7BgtV19EBYzSqt4k
	YECQhcWoNgolyh5PMAd4YCttSlXNiwv/EyqeBA7cnH7hlG3EZrPg1szHf3UtSZsBtZhP/SXXzLV
	MV4x9viY8NQqM5CfO8wlkTbS1uGBrXnQV5M+mbEYGV4xOQ6GA978/zM7DJ7jALddFRFeDvP+3Ja
	BtbvAT9s/loBmCL7hh+vE/iwp8Ew9bVQshwguAKKTUiN8t/xVe9fgTKi5Xqkqx0lqrpr8KA9teN
	xOSQFuZeVtENEjVRCjQfN5T4xlcZVBZ5SIReslAlH5070mucehSUMXIIgBOosz+wSZTekm38vuF
	xnViCbGTd8+k0RIGtw3wTUmvJwEEmjigxIqC6kqKywWIEk1JVP6ijoBSiF4XEup8BAmqTO/zlC1
	0hx4ax12UoasYgu88oIF0zqzeFj6dg7q419eKocvycfsPdI1qghasOc2Uqm/FC42odkIj7/K+fp
	P75fX59j1N+oB3Q9ePwzclRVzUXw=
X-Received: by 2002:a05:6000:2310:b0:4a9:4dfa:c150 with SMTP id ffacd0b85a97d-4d1ea1d5f3amr19982448f8f.33.1796632272987;
        Mon, 07 Dec 2026 00:31:12 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d450:3fe:c800:52b4? ([2a01:e0a:106d:1080:d450:3fe:c800:52b4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb80sm23406623f8f.36.2026.12.07.00.31.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:31:12 -0800 (PST)
Message-ID: <64514cc4-5f34-4cb5-b7ed-fcedad0bbff7@linaro.org>
Date: Mon, 7 Dec 2026 09:31:11 +0100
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
Subject: Re: [PATCH v8 0/5] iio: adc: add support for the MAX34417
 Four-Channel High Dynamic Range Power Accumulator
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Michael Hennerich <Michael.Hennerich@analog.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux@analog.com,
 linux-doc@vger.kernel.org, Conor Dooley <conor.dooley@microchip.com>,
 Marius Cristea <marius.cristea@microchip.com>,
 Andy Shevchenko <andriy.shevchenko@intel.com>
References: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
 <20261205224220.26f7fed2@jic23-hlaptop>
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
In-Reply-To: <20261205224220.26f7fed2@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/5/26 23:42, Jonathan Cameron wrote:
> On Mon, 30 Nov 2026 17:30:34 +0100
> Neil Armstrong <neil.armstrong@linaro.org> wrote:
> 
>> The MAX34417 is a specialized current and voltage monitor used to
>> determine power consumption of portable systems. The driver supports
>> getting the channels voltage, average power and accumulated average
>> power and energy over an I2C/SMBUS serial interface.
>>
>> The MAX34417 datasheet only specified on how to calculate the
>> accumulated average power, but with the Sample Per Second rate
>> we can easily get accumulated Energy in Joules.
>>
>> By default the IIO driver only supports single-shot Voltage
>> and Power sensing, but the accumulation can be enabled by
>> enabling the Energy IIO channel which then enables the
>> Continuous Accumulation Mode.
>>
>> The counter is common to all channels, so when reading a single
>> channel we will copy all accumulators to registers, so in order
>> to permit reading individual channels we must accumulate the
>> other channels in the driver when Continuous Accumulation Mode
>> is enabled.
>>
>> The get_unaligned_be56() helper is added since we effectly
>> get an unaligned 56bit value from the HW.
>>
>> While Analog Devices originally provided an HWMON driver for this
>> IC, using IIO makes much more sense because it provides
>> much more flexibility to support getting the power values
>> and will make it easier to support trigger to dump all
>> channels in a single shot and then support the Bulk Update
>> feature to update all MAX34417 on the same bus via the
>> trigger mechanism.
>>
>> The v3 implementation has been completely revised since
>> v1/v2 to better match the capabilities of the MAX34417.
>>
>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> Applied to the testing branch of iio.git, so lined up for next merge
> window.  Make sure to check out the minor things Sashiko called out
> and send patches on top if they makes sense,

Ack, thanks.

Neil

> 
> Thanks,
> 
> Jonathan

