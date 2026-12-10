Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918236;
	b=VBos438zRRIEK3KNGQPaIXXT7FmSSDIbfbWUwIr0s9riP7J947RNcgxaldiKkHxPc9sn
	 xp0RM5+vpm5KY3wxQ8C7T5bYxTB9R69b14NstZKenZW4nfoTcHmoZJpq8+FuBL0qOqO6m
	 I/QTh150Kphf/5IzaZbqGgvVHmJJE51mIdQh5HPTBhIByTjP82zU3i6U5vagDmmCgf45W
	 eJY10XzA+46CXdlEgj7X0i4Ml1/qqCw9VuWP+5wCL8l3cB/5iul1ncfqIrhQy8qCHyJtn
	 h6NSEkwzqfbbSHspWG9i/DN+Bs7GQWjEAb9cwqRwuRv0PrW3w+ApHiSAq2BaB5VGjxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=JkPGnkKNbj8lwvTbzFvfCppkeCLTIUu3Jrjz0aX4O+4=;
	b=wGc0hNba6tFQOJftnwrIHJn7r7lHiNgROenOwJ+QBA/XqtXYoqmuXUW2Iw4ex8aCO8TV
	 Gcg0FjdcCE09ORbeNZN+4U1yHdtx6yvvlUUVTvDF3tMFKQ/uEtGXQ6DjPmBHambyAZwE8
	 GyShZYHl7CZ3T6qbke6lZ7MVX2I42kE63hpBfEQDQU87/y1VSYAHj3FLTPkP+B/eFFY/4
	 FiyQplS42kzjSJn2detF2qKHxAT91QMGeE8A9UppK1WMxOkYh5nsOFzJHPwBEimtdAU8I
	 CY+tqU24XjtMnAn0kHJ+iVpTPl3MwpEISHWePHGaGVWshD/j3VspaeJtLY8RcbxI2hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EEXapJDK;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D6A606A32F
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D6A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EEXapJDK
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so638591f8f.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796918234; x=1797523034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JkPGnkKNbj8lwvTbzFvfCppkeCLTIUu3Jrjz0aX4O+4=;
        b=EEXapJDKyUS+zltN1yE1NoCuOt+s+G2iJ8ZGDsxE+R2e0341R5qeSeo0kRGAtfkEtp
         zMHNXghA0hzvuzuqV6aEr9OWRxYKZFWqy0J1HoTRT64LejcMzGb3gLxMp2aMi48TqBW6
         EeBEOkkcpFbZkvJw7wbV+VFewgGnsrPMCKroiZ6oW3k9k2UGdb8Kgu1GpwtazAkdP74O
         UeJB4X+9S2DyQ1culpOesO8wK7ZXmpE5Ye07tzhDHWRL58atodBqG6e8AyUHhOl0Wz9w
         6DMpe71LOeLDBs+7n5CLkMLwPQkIlxKMnH32kov6bvxO8LSnLSP5P/hSMDQUbitDT1+/
         xnXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918234; x=1797523034;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JkPGnkKNbj8lwvTbzFvfCppkeCLTIUu3Jrjz0aX4O+4=;
        b=QwtrT7N+Yins/dNJO1If4G296cIc+U3tA8vwwebq5dZIuzRPTvoeQNlPup3T8pIAQz
         oG6KezydXq8XBAqw02j7qFvjcGdlgK6DMP8Wj6mujF8G2GDSKJl/kf9iqLDTkIjRXDsm
         hWH8ZKUJcHhMZP7Yr0vVJ281jg87K4t5XvXcFHv1/Ve8xOfQ/hoFa7OmQ12oOkfkyZ6Q
         Rfh6twhmHK+rhdDS6EpUbkDJVyoM9JKKJy9GqcvWbmF5k9WuJUd7QCTaWS6xEC3cX48h
         Ubxy++B7H7Jl4/nqJpVHLQ0K4qS/xAsnKia3+pRG2npUFEAc0I3MvhyQ3VzQjIkVvBil
         zobQ==
X-Forwarded-Encrypted: i=1; AL+hErFJQEzazEJiOp/KUMqo0wDRaGmUI2ExQSUNxW2H1jWbqPp4CniZ2Q59EQeqgdBvFJkQtpGSNtpQxrOm@vger.kernel.org
X-Gm-Message-State: AB4q+uFldn+RRwyvGQ2I8X+zrh5lXrL8Gtcqwa32B0+Q2Tmb93qY4DLK
	2q/xDmTdZD3qVVgWyOVJpSkg92CCghMvbdELoEkkctJ9uFY6bkNLtyvD14ir621YZrecHk6klNc
	QIuha
X-Gm-Gg: AZFdTZfKxc4k8hZCQNaWBanvKRm1C01JWTVG1IF63Wy0s7e8YteKXMAWvXuqXuIcJWK
	Gq/XKEG8KvjM5cR55A2wI5G9Zq2ju7nC8z6bEN1r28ceovF/5XcQtLaq0PSvwSSK/M7WpdNB7JT
	DniuP0qvovAUDOYvQ6y69zoY4SpYExTQEGRCPXF9lx9HQEvFtPnNlsgqSAQ8RuCeu/Ra2buWPAl
	LkFJXXvgr7lzyeyWOr0O7qPApXTyC3KD3HoRgNLC5irklO8siKBnf8hLhpL+Iq8lGQmroDbZipN
	K3VPd/ZgrqimzditKKjhG2mZM3E4VzwK36/za7iWnStoq+7T1BXfrj4o5AG9m/l2hs0KXFyZOf7
	SNeG9g6ky0jJSYI36sAyslmr16MVhjZVerUO4QaOLQNDzvmNCta45pwkUFqp/OoGGkzyM1nh5kx
	pnjF5xEgAwwevYwFuXhyXAOXwvydKjoJw3o53nHHfb3QnRttyuvzMaVtymtgZXdmha6ms3ENu2X
	HXk5S/l9zhVVyjiClLDSdPgk15T6CvN4YKrqXKniotURVLSAv86S7/ClrVjUR12kIfVzpo3egd4
	+HCC+zxLem4yzkQ/UlVcxy/tigSLfgcZavX6qHsM6aMPJm6ylyoMMP/I8XlmEFNfBiwiUVZElv/
	d3YxKYU/R
X-Received: by 2002:a05:6000:40c8:b0:498:1a65:50ce with SMTP id ffacd0b85a97d-4e0466ffd73mr11896460f8f.22.1796918234342;
        Thu, 10 Dec 2026 07:57:14 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:89c4:c895:3c9d:1268? ([2a01:e0a:106d:1080:89c4:c895:3c9d:1268])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671642sm13216490f8f.26.2026.12.10.07.57.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:57:13 -0800 (PST)
Message-ID: <992b2937-3f50-44aa-b2af-0948c0d091e1@linaro.org>
Date: Thu, 10 Dec 2026 16:57:12 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sm8650-valve-deckard: Add the
 MAX34417 nodes
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org>
 <20261210-topic-sm8650-deckard-iio-max34417-v1-1-602e53b62f57@linaro.org>
 <9b172276-d2a6-45a8-b187-95fc7ef2d6f5@oss.qualcomm.com>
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
In-Reply-To: <9b172276-d2a6-45a8-b187-95fc7ef2d6f5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 16:56, Konrad Dybcio wrote:
> On 12/10/26 3:56 PM, Neil Armstrong wrote:
>> Add the 3 MAX34417 Power Accumulator used to monitor the major
>> power lanes of the Deckard headset.
> 
> Are they present on all hw revisions? Usually vendors shed them
> in MP

Yes in all revisions

> 
> [...]
> 
>> +	sensor@10 {
>> +		compatible = "adi,max34417";
>> +		reg = <0x10>;
>> +
>> +		#address-cells = <1>;
>> +		#size-cells = <0>;
>> +
>> +		vdd-supply = <&vreg_l2b_3p0>;
>> +		vio-supply = <&vreg_l15b_1p8>;
> 
> nit: please put the cells propertes after the supplies
> 
> and please order the sensor nodes by i2c address (so above the
> eeprom) lgtm otherwise

Ack

Thanks,
Neil

> 
> Konrad

