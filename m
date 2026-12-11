Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996562;
	b=YunK9Z47BBBQvC0nbpxRIiZ9AlvZBFdDfEILDjt1m2umDn1kTyn+RpZQ6eXGEL/XnZTF
	 ZYEYOrbX4WscIxB5sq3mPepSfomwGLc14vclyHaDpKQUybyVapJv7WrGEB3ESYqzU8jo4
	 ye8tUIfDrRTyaPpQtzftHZ4aCzRLsBj9KrN40ciidnsm59vq2FPR/Trkwjz7mMc4yuKBi
	 tKKMtH5r4VmkN0G9++w4sjBLRbMmEe/opXkvEzQfECtj3hoogiU4/aJTaSMhr1szl6uXf
	 4fWbVHFvSlniLLGZzUEPE8IfS7ZcRjjfMY8sojkPsG87cEtC8G+38b9OsCK7htANFWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=x9L5EdqZ5NGT4y+kUhBXbLYd3fhuATs7Vya3s/YT2b4=;
	b=kTb9T0jVroQERIjBFFytXz4tV12NrXRtun/mRy+BS8cGD2ml97Ete/0KSSloUYbiD25c
	 JH+933ViiglEhE4ozQtUAo3mlkMsVl0nQY+RsdWsCNlFXhsXt/UJefMpX2WQPnErBvGUi
	 jLPHTt7qBeOvUMjZVEqjKTLET7uImP6BSTUdVW/JLHy7nN3+FnnYeLepzpP8W+mP47S4B
	 +5JrfWQQcckTnCDlvRt6+3v0Y6/fHC5HEgR08sVrBoDOJLbb+1FprIpFOxdb+ZC4rlhuH
	 as9DxhVfeLxD3XwHNMSJJ38+q+NWE4xl6VdPLCnKyXd/31U8VImUHLBbnitZytaAfzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZRowQa6J;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B9C606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B9C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZRowQa6J
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2bef5e0bso3872225e9.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796996560; x=1797601360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x9L5EdqZ5NGT4y+kUhBXbLYd3fhuATs7Vya3s/YT2b4=;
        b=ZRowQa6JlvirvIVKbQdXvvQdYXGXG+KugvKGReFVHqvQhdpscADPafb4HLLqItqLQD
         0oQAw2409hNMy+SknPhtAWti50ezCNcpHtMjCA+n0MG3phNPazVFxLaGbvqejdbn1b2V
         4GZgN54QMPPEqPCa4uyEVnA1wZ5uWsnp9Lz5HnWhbFN586preFW1/vOJhEj/6xsjMEgz
         DEQJtx1fGchRTc2mVpAOtbMHY3eskI78Kin4segCbLu7dl3fFOpNgkG7qjf/to/GurOF
         njBZp0AvtHjhltqRcDqrdBoq55ut6TobIBXd53yE8KKkXqIYJZJAx4V5mHHY7ejAYIpj
         rLcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996560; x=1797601360;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x9L5EdqZ5NGT4y+kUhBXbLYd3fhuATs7Vya3s/YT2b4=;
        b=xOoSyVxVP7V/SIJylfeiC8uwI66m+WuOving1frIDTCkNgQUkXsBz3Ii/cWUHnZ08e
         diTiGropJ7RnHe7gLMUC5WYxPHIfVgBB/S7FNLW0QMvX89xII7h4TzTsmFNJO0xw1SF2
         zWhlH9qhJLI6sGeLwH3poev2DCctjMyVY7S6USjxWNuOM3R9cbUGfLB90ErHqVZusxoF
         LgnUt8EaGYretQ6duU5H3w6HHTOGnf6h2HtD18c6eQiKcQXt4EHQI5+3iAWOiBe4nYSb
         RrDtMGB2apbDW5NB+5p3Vj/vaYa6RQFETv0vW5zEDEleLMDc1Z+5yhQSyN9XUbIPVV8b
         BDIA==
X-Forwarded-Encrypted: i=1; AL+hErGSde5/T/2WMf+U84y5CgFikDbx6EDjQF17jGB+Qwz0jpJVYhWX3rn1z8YRfJo8Xd4C4j7In4KmVBVz@vger.kernel.org
X-Gm-Message-State: APuU4Z+7E3So5B/6WMaflOcJEquCy6R5pHnlS+x0JFoaLlxEdGbX7BAU
	lwtOEEmI/ou3LekqqtI+AAfRFmvNDxOxnRpm3XNCtgUeiLT8K7nJRC+Ar5YObf7d61c=
X-Gm-Gg: AZFdTZfgzUeCJqJeIE4uBQtaq/bRu/n3dCHFVgTh8NPprno8nEwJHXRMOWmtcm45W2Z
	Nje+ut/+Lw1w/ZfROkrKMeJ4Je0p0E55WAse3ZltEVmMxDaIdYCYH//ZN98hlsTuLxvcij0u4Go
	H2NrUvKGjYj3Chqi93lWpFFtMidb9kSbqRxeMVLcjna2fpKMFSKKGyJMclmEo+4jSpiPZ74PnEX
	Di7WJWQEuxkCBWQmwngm906rYFz38eAssitQ87/mxWyXoH1e60OPnOfqXWivPQ5Puzw+v0Q5oj0
	SjjiVL48/VFlXrm0zL8ZtZZDRtXttpsYb3Dn0GJsbxVsjsfeYSMZEIsCEvntiY/WhvxfdDom83y
	SD/W5T71eCgwt+DH4sGpJ1w0oMH2zmUuhRKwOYnMk4TxWO+HwWjk8DYik6mgCGgR3hxPXkH9A6m
	emY+TbmOxRJbkgdP9nC4Xn3iTSajU/iGbm+tTRuus+hnmhKToMX6xI2tl7KdcFxWRdv1DgLLrZq
	ta7a9JFxZhwWmvH2D/YDDicMRwuFXaA0pztBuu4/wtAgw3mnYx1kuypkIfGg0UtqC0AGgVLu347
	memvwNXPxYfB0zRrykIxJxWsPsI++lOiB0kbT54imBxZ+ANq1UR3ZgmrVdVwj1nzQR2Eog/dm1C
	I6VsUD3whbCYQtmTa1k8mpOpvbds=
X-Received: by 2002:a05:600c:6814:b0:4bc:1d27:6912 with SMTP id 5b1f17b1804b1-4bc27bbd387mr59843005e9.34.1796996560173;
        Fri, 11 Dec 2026 05:42:40 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:1642:30f4:8fc:e2d2? ([2a01:e0a:106d:1080:1642:30f4:8fc:e2d2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a3ca90sm44359945e9.0.2026.12.11.05.42.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:42:39 -0800 (PST)
Message-ID: <9252e769-a549-446b-b204-97ca32b4494d@linaro.org>
Date: Fri, 11 Dec 2026 14:42:39 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sm8650-valve-deckard: add Type-C
 connector
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
 <20261125-topic-sm8650-deckard-tcpm-v1-3-4af33e89ea9e@linaro.org>
 <2465c88e-cbc2-4979-877b-fefb3a6d644a@oss.qualcomm.com>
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
In-Reply-To: <2465c88e-cbc2-4979-877b-fefb3a6d644a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 11:29, Konrad Dybcio wrote:
> On 11/25/26 12:54 PM, Neil Armstrong wrote:
>> Enable the Type-C controller and PHY on the PM8550b and add a
>> connector tied to the USB3 controller to support dual data-role
>> and power-mode.
>>
>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
>> ---
>>   arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts | 48 ++++++++++++++++++++++-
>>   1 file changed, 47 insertions(+), 1 deletion(-)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
>> index 74bc0728ae7d..0e68c5a6414c 100644
>> --- a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
>> +++ b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
>> @@ -8,6 +8,7 @@
>>   #include <dt-bindings/leds/common.h>
>>   #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>>   #include <dt-bindings/phy/phy.h>
>> +#include <dt-bindings/usb/pd.h>
>>   #include "sm8650.dtsi"
>>   #include "pm8010.dtsi"
>>   #include "pm8550.dtsi"
>> @@ -1122,6 +1123,46 @@ &pm8550b_temp_alarm {
>>   	io-channel-names = "thermal";
>>   };
>>   
>> +&pm8550b_typec {
>> +	vdd-pdphy-supply = <&vreg_l5b_3p1>;
>> +
>> +	status = "okay";
>> +
>> +	connector {
>> +		compatible = "usb-c-connector";
>> +
>> +		power-role = "dual";
>> +		data-role = "dual";
>> +		try-power-role = "sink";
>> +		self-powered;
>> +
>> +		vbus-supply = <&pm8550b_vbus>;
>> +
>> +		source-pdos = <PDO_FIXED(5000, 3000, PDO_FIXED_DUAL_ROLE |
>> +					 PDO_FIXED_DATA_SWAP | PDO_FIXED_USB_COMM)>;
>> +		sink-pdos = <PDO_FIXED(5000, 3000, PDO_FIXED_DUAL_ROLE |
>> +				       PDO_FIXED_DATA_SWAP | PDO_FIXED_USB_COMM)>;
> 
> Since I bothered you to resend again, maybe:
> 
> sink-pdos = <PDO_FIXED(5000, 3000,
> 		       PDO_FIXED_DUAL_ROLE |
> 		       PDO_FIXED_DATA_SWAP |
> 		       PDO_FIXED_USB_COMM)>;
> 
> etc.

Ack

> 
> [...]
> 
>>   &usb_1 {
>> -	dr_mode = "peripheral";
>> +	dr_mode = "otg";
> 
> That's the default
> 
>> +	usb-role-switch;
> 
> And this belongs in the SoC DT

Ack

Thanks,
Neil

> 
> Konrad

