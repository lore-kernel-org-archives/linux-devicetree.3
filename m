Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983614;
	b=0YumlGtkeyo7ABPYkR4kF29uKJMNnQG2CAXLVkc0isj7nDYr9YARdXPE2lgKU5a2Kmce
	 oRGIgcGHIDs5JmUBbxub5QGjjN5OW7jerlt/ks6Dg+zAPasjnL8IkVYZtaDSDJRZGh2TV
	 H56LJ571OMvSuZZ30USC4LbaVAOEfwA7qzRNowKGWznOmJ0XP0yTorRvbilUuBS9NJ+OK
	 EX2QczYO+Z64yWh7eLapXpqkMwB0WRMxB3Nm24cHlaQiTRl+eni82yP81oaiW6rGzAwxm
	 t48SnuTzyhEi0PZb7dyx9rnsQ16cEd4P/OBKu5jQiO1FLGBS6Qgb7YJ2nZqdUdvcRJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=DjiI+oe7GhpppbePQniU0noj9VWjfNbBW8lQWXFVPSw=;
	b=qcmVUv7KID68Zw0CqY+cjj2lWh+WYTBEXnu5Lb4SNQseIPoaG+p7iQwOJ/EVwbUttDIx
	 8AOzF+MhrLq9x/neu2EwQepopTe2xyhaL5PupvOn2oK1o4aFWsuckvDNI1MlxWVvs80g4
	 mlNaVyHuIvIknA8pxbiuco26fwf2ht//7l+UsL0BfDPtecbSj/mAHv6P3djT2FrlVy0qc
	 jX/IhAKLbOKwEGmD7kenZoOI7c2tVpil+/S5t6jghMGixrktVsFd6dFhP6h/Us6E/7T9T
	 5QqzuDbcJu1NdBCdz9PEjz6RqGbS3hZtrvJPuZl1m7VE/BhcIfGvF6b9xcTrjehjhEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o+tgcZUQ;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D94606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58D94606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o+tgcZUQ
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5545be03b2so128352166b.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:06:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796983613; x=1797588413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DjiI+oe7GhpppbePQniU0noj9VWjfNbBW8lQWXFVPSw=;
        b=o+tgcZUQUtVYSMF9ru2zBfQvs/d0bhSzEwzg6E/nZTZNDWQNOLijbvmiTqQ/9RYbpt
         xAabI/u4YJplGT9jUBXImZoaMhyoxu05ULsTN2pXa8jhK9UtZ9A/Zl4ehhc93Vc8PGXx
         EKbEYsESDkTGsnBvCzy/MEHdXlF/CJwflbz7txoqf+6XwN2Zg2GDNz0nc9EnYI4yvY7J
         bu/72f297HHydkl741RDDbh6T7Wl7IVzMQgJE7CmbULQB889LSbzIMZRTDZ/Ac2NWH/8
         y5CO+Z8ed0q2S9hb+MNlLQOnDk6B9WF44991IsTuv/hz+Auhs7I/WOctJAtMr2QXfHEg
         pIUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983613; x=1797588413;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DjiI+oe7GhpppbePQniU0noj9VWjfNbBW8lQWXFVPSw=;
        b=t+FY6Kxf5jH379/dqrd2SaUlV5zD5fq2tyWVtP1VAAjFwNDC2BU05EFsqEEmFUAXZY
         920uzDpuEpn06KBj/qSXBLeO4gDQwSBkYQTLenoQGUWla0T3wbiSsHnmxzp7jdCkIWnh
         87dt/qxQIFCgS6M3yCNf/YYrKbZMkAXodUQKcvIhxytq4Gz0WwVWuA1q81gCOyCgO8c1
         +Kf5Usr3oRTv0f9rknJwDAViWVfctBoT12T+0X/EJnpfUWTQzILJt8mIAR+yKtE8Gqc3
         qgZy6LiRcJOTCkpYtmiDmJvJ+LUSzcJQiD9riZJ/T1aiuwDu7FzeK9DhC1oPuIBu4jZC
         lOZQ==
X-Forwarded-Encrypted: i=1; AL+hErFM7zP0iPxffNkQJNRH9CqZENofQMOPXi5tj3xAa1BT7vEY3shJTbC7lAp6t6n89XpPFewn7JGYRxgT@vger.kernel.org
X-Gm-Message-State: AB4q+uHDv4RljmMiqdbxFfUGHJRzotkN9FQHQS9e1sYeDfETEdTLtSWb
	40rYo09OWivCh8AgLAVYHqwCGqr6J8mSyqOi7DPXl6txnR+I2kcHYafXeyh1P1saWx0=
X-Gm-Gg: AZFdTZfaBSvbwYkRIbbNtl49mSA5cnJN3zfqR5eNtdIAndYZEpsJn2qE6RJ/F8S/I2r
	jnm7iUi4ocn1iJggoHvrLxn3C0pafpw5Qg1VPaFYMIxO3aMe6punXuyT7CfVducdgt1d7zEo/MY
	jwkZRY9fHrK3VC5jx0tc6s1fNU75OncYnrSRnAdtra8XfYT69W15/g4Awvr+1F5gT3pjuLEcdfc
	A909/OqEBDwCAF/FoWQcFaDQ9oN97WarnfRJiI1I9rIaJhEK5FwKNC0tIXZsS6epKaX/78uixBB
	zHxEKcdFgfkYqUeQihjQpboOsDuGUG5gBgEmm0NdoxUJCJk3shqIpDuqxz6hD4UP1I1C7vC6M8+
	tkH/x67B3ZAbhqNKLNKxWtmoaWVpFlQYU1+9Tu+B1PIgqiOupSMQeY0j3TNsBZEYgmzGKswsi6s
	AaZnASxt6Cotzjl943sLt6o7iOKwVYWIfgxOdfISvoMGUHOxCmkDczwLTloWx/MJJz3L9SFE5BW
	qm6vQtzkzTSOexN6fEiQq6cbBg5D69CIfpxLf2uCcRUX1MDokMbJyLJf9LyYtF+XbHRK7ewxyg4
	aE0GmOxD7ib7WAdcSHzpiMPCds45By0FfQf02pXTebby4WiroqQNx71k6Zzv++gXb/iUuGvBZrr
	iHqwfK4/lk0rZZ3+86juBbEahdgG6
X-Received: by 2002:a17:906:9f8d:b0:c51:24a7:deb7 with SMTP id a640c23a62f3a-c55d0cd2f34mr155783366b.3.1796983612567;
        Fri, 11 Dec 2026 02:06:52 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:1642:30f4:8fc:e2d2? ([2a01:e0a:106d:1080:1642:30f4:8fc:e2d2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e7bsm4541670f8f.10.2026.12.11.02.06.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:06:52 -0800 (PST)
Message-ID: <c140dfbb-7cc3-43ea-aa87-c79ed824aa18@linaro.org>
Date: Fri, 11 Dec 2026 11:06:48 +0100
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
Subject: Re: [PATCH 1/3] arm64: dts: qcom: pm8550b: add USB VBUS regulator and
 Type-C nodes
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
 <20261125-topic-sm8650-deckard-tcpm-v1-1-4af33e89ea9e@linaro.org>
 <dd9a14ab-3811-4fc3-966c-710eddaf9cec@oss.qualcomm.com>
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
In-Reply-To: <dd9a14ab-3811-4fc3-966c-710eddaf9cec@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:58, Konrad Dybcio wrote:
> On 11/25/26 12:54 PM, Neil Armstrong wrote:
>> Describe the PM8550B OTG VBUS boost and the Type-C port controller with
>> its PD PHY, both disabled by default.
>>
>> They are only usable when the PMIC Type-C block is not already driven by
>> the ADSP firmware through pmic-glink, typically when Linux runs at EL2.
>>
>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
>> ---
>>   arch/arm64/boot/dts/qcom/pm8550b.dtsi | 47 +++++++++++++++++++++++++++++++++++
>>   1 file changed, 47 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/pm8550b.dtsi b/arch/arm64/boot/dts/qcom/pm8550b.dtsi
>> index 74d23b8970f4..feb2395e920a 100644
>> --- a/arch/arm64/boot/dts/qcom/pm8550b.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/pm8550b.dtsi
>> @@ -45,6 +45,53 @@ pm8550b_temp_alarm: temp-alarm@a00 {
>>   			#thermal-sensor-cells = <0>;
>>   		};
>>   
>> +		pm8550b_vbus: usb-vbus-regulator@2700 {
>> +			compatible = "qcom,pm8550b-vbus-reg";
>> +			reg = <0x2700>;
>> +			regulator-min-microamp = <1000000>;
>> +			regulator-max-microamp = <3000000>;
>> +			status = "disabled";
> 
> I think
> 
> /* Owned by ADSP firmware */
> status = "reserved";
> 
> fits both better

You're right, I'll switch to that.

Thanks,
Neil

> 
> Konrad

