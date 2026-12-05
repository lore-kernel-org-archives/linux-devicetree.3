Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464131;
	b=Qqurt6Nq2DZU1KzXTnAgK1Fr+4VuZv2do3gjk080p5I1Uk1WFM7skNljqtjpauSNtb0h
	 XIW4qbSOGb3aoTuOizz3x5LzYYCKBAv16XSWVXTGFIN+hQP1hgxsm6wVh8Xp5ub/LehDV
	 D6KI4vP7d+jjExKN7BlkS3c5oAbLVOsFXPeAkU3Kp9ZKfe20q74/YJFWpg3gJ2CLE9q01
	 j3hIfJJ5MQuuUw0oNNxGS3LwRD0IZ8fH0xbD4tpFVcHV3jXDn3omY57hJdqTLHok3PKQB
	 cZEdk59u+iZxL4lGN33XljWFpxSyrcE5+pZirYiU2uklujiPJPzTK3BcN2VeH8uog6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9mJHLNVQpCfaWcUzk9ekFlROqv6SX97yZAQla5NgQLo=;
	b=n6uZRJWYAHjVtYSmsOopEJ0Us1DvJTxtVcvxKQ5ytM2nIyRMUkxvVAsAqHEvAC5ko7QO
	 MsQALX3CzXOQBlkLrA+9eSeh2s4mTOom2XGId06zTz2ew95z8zCXX/tXhQSplqN8Yc8Aq
	 aagnw8vG5Fi1pcD3NL74gwGUSEuMhMh8qXYS2DaqAqtTY+YOQpXD/cIZXzmJDaYJQNbmA
	 hJR/uqCgcIpofBaZ3RzKIhiWTTBySeI27yuP9DYoxiVw3PJPK7K2r5QXA04xN/wWjReAe
	 e0PdLglKrJzcqvJGCC34xHdk+QMLHFUt9HLGPHHGzG+Zl/U89Tez88zIGd6JYNDPVpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=reyro92L;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 037AC606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 09:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 037AC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=reyro92L
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so17032255e9.3
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 01:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796464129; x=1797068929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9mJHLNVQpCfaWcUzk9ekFlROqv6SX97yZAQla5NgQLo=;
        b=reyro92LnXzTyz/zwyiKT7KQTELDn0LzAFQzsWXhjTThZbj8wq5cEuQflaX3Fe7Jt2
         zkYLr0BUFvo8LN9+B8biq6dejVawlgfzPOjLEHPIMbyZ5yshaRcnvv1oNtuhD80bE+nK
         nzyMwSEKT+fI92/WIKxmXSLi7g2RhixQDddhzLWjaT9MJuEo8bVMsrkejPFMIEsQgpqV
         t2onaafWD6FtywizXTNPzG3acO+CbOzrDrxH4NeXY2hmg7CGo5Qk/u7DzyR3Qb3JR4Pf
         jC9aEaIRmUCFqKu4DSt08cl3+E0aYEFGvp3aIk0gey5047k75ls23tL5JT7k3rPUCXVH
         SSgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464129; x=1797068929;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9mJHLNVQpCfaWcUzk9ekFlROqv6SX97yZAQla5NgQLo=;
        b=fOCNQzFjLye6X4pTKmaDQYK2FHzFuLDxJ+9Y+GZ/Bzf6d0DEv4fTpElGPFKQ+hX1Yz
         O9EsvZo3rwfDfb6j6LsdjwkyHfG74TnTaoE1dHV8CIjQ45tEdJmYXDTthMUNjthw0YlW
         xliZJeJCyKs89HchaCvajCxi1ttyM43fLmv4zfgrY42VYcj8nVJS8D/C+RlFkXKx3/FB
         m6Vqg/HuCtkh7ewmZBhAU+A9bdGycmiN9tuv9LHT0wkEW3/alMcepV3Iv1bP86Ptguf/
         dX7MtdKFHthSAUeRESFilYfQ9X1MlSe00sx0MjKD0KbOTC7Hy7mAzTJ9P6LlFEQ4JTo4
         +/bQ==
X-Gm-Message-State: APuU4Z8e24ZEa1iuTgBUCoIcQwzsWDpXytzgl/4k7fn8zlYF0SGnm4wc
	8lI93cxW03XkLZepDwGKA8ylw/OuXPhjycf016mQxjuyeOclsOnpw9DxiBT0qvf6oiE=
X-Gm-Gg: AZFdTZd6rgg1xL7i+MfhHUhgzbLGPnB9+5R0AGYjdiRYJ4Q098WZVjvR4mUC6K5cy2b
	ieSeH7NrH6jStQgMHheawIn+a/SqE80a26at/U+oQAON7F3NRIVyF2CZqkQjWiEV+kyFwl+g0Vu
	HvtD+0pXHhU9K+ZWJBax13uznr5Cpi8G467c7RvqVPtAfKpAHR8aScH+/ePsSoLBTq2NR7K2zM8
	MVTao6sMONApDkOgMQniS99kB/I/Qb33GcD7Qc+nPFXhSmH+MMuDJy9qWDin+r3iNFiQ47vFBCu
	AX6BYt3Pv/bfbjpW6txIgGcfB+QqfE7TIeQ5No0q9Al3NwjA3z7zvNUG77mkbPzu/xzEx08OA7H
	PCvif3wCLpAlK2X52DevHxm2BiyGmLqbHQETo6O22/gOBGA7LkBTcXZYBZEBsUGyEku0jFpV9Qs
	hJMnBF5UVr+zt2hEDo+ui5nV46oaR4f0uF0Kf5Bsr9boLPIdMkB6lQ4CkTNwrYYN9BqFrroZiZ3
	/yaJYBe9B/gdar7rJldKXWKkbqyFlM6bgy9XgCSw27liaMvKcO9drwiUGqXXFbmYqfTx5gca7wO
	A0yH2qttkD3vN3WVekelR8fBHFxRTKY2k+2SNUEEY7TILzLLbZD/VOPy9/6+c2AFedSzeDzIipm
	YiKlfBsA=
X-Received: by 2002:a05:600c:3f0c:b0:4b8:d17e:da27 with SMTP id 5b1f17b1804b1-4bbeb8ecc6bmr88104395e9.27.1796464129274;
        Sat, 05 Dec 2026 01:48:49 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:3b8b:1116:906e:ab5a? ([2a01:e0a:106d:1080:3b8b:1116:906e:ab5a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0030c6fsm239176285e9.2.2026.12.05.01.48.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 01:48:48 -0800 (PST)
Message-ID: <8d73eab5-b009-4d09-93c9-e9583436c7dc@linaro.org>
Date: Sat, 5 Dec 2026 10:48:48 +0100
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
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
 <20261125-topic-sm8650-deckard-tcpm-v1-1-4af33e89ea9e@linaro.org>
 <sashiko-outbox-233329@kernel.org>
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
In-Reply-To: <sashiko-outbox-233329@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/26 13:03, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] arm64: dts: qcom: pm8550b: unmatched and undocumented
>    compatible on pm8550b_vbus
> - [Low] arm64: dts: qcom: pm8550b: undocumented compatible
>    qcom,pm8550b-typec
> --
> 
> commit cf2d4fe502182acd6818991415b674bdb540bbb6
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> arm64: dts: qcom: pm8550b: add USB VBUS regulator and Type-C nodes
> 
> This commit adds the USB OTG VBUS boost regulator and Type-C port
> controller nodes to pm8550b.dtsi, disabled by default.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/pm8550b.dtsi b/arch/arm64/boot/dts/qcom/pm8550b.dtsi
>> index 74d23b8970f4c..feb2395e920a9 100644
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
>> +		};
> 
> [Severity: High]
> Can any driver bind to pm8550b_vbus without a fallback compatible or a
> matching entry in qcom_usb_vbus_regulator_match[]?
> 
> drivers/regulator/qcom_usb_vbus-regulator.c only matches
> "qcom,pm8150b-vbus-reg" and "qcom,pm4125-vbus-reg", and
> "qcom,pm8550b-vbus-reg" is not documented in
> Documentation/devicetree/bindings/regulator/qcom,usb-vbus-regulator.yaml.
> When a board enables pm8550b_vbus and references it as vbus-supply on the
> Type-C connector, no regulator is registered and
> qcom_pmic_typec_port_probe() fails indefinitely with -EPROBE_DEFER.
> 
>> +
>> +		pm8550b_typec: typec@2b00 {
>> +			compatible = "qcom,pm8550b-typec", "qcom,pm8150b-typec";
> 
> [Severity: Low]
> Should "qcom,pm8550b-typec" be added to
> Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml?  That schema
> currently only permits "qcom,pm6150-typec" and "qcom,pm7250b-typec" with
> the "qcom,pm8150b-typec" fallback, so dtbs_check will report a validation
> warning on boards that include pm8550b.dtsi.
> 

Bindings and driver for this was merged for next
