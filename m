Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464120;
	b=sQlFnFQPQu2zXCgJzePi8TZOh4XP9/bqA/lxCwY02eVwobI/Izf3PzXoxIHux5GV8e9B
	 xdOkf2XaLGLJ1BwBGnlfYNLyDToxeDcFKVyHALs1MZpriAepvP/BcN47cyA0zhrc+f/4F
	 ZTIW+hUodJofGx86FW4W075aIkCCiqWIHR+HbbLSHFhquGqLcfBSAGOtaXjUZveYgM7rI
	 6/qikKEd7DzItiuNNAxxW8rptP4S3S14RkBypddDk/7Q+A6CINdGi/zSIO0G9sX6GKWyM
	 2Oj67KsulQrH7jHi5iGD7WlliDoqhoLffjwy/Kv+yLzc9JQLsGi3gISpNFrjTP0GOWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+H2Str+yKTuq98hrTd3IFaCxA9w2AEqcYB+giId1wHA=;
	b=NQNTbnh8a5Cr8gekw7mKSPcViY5qr7EYKkth4pmwZqRpWdGrv2y4dqnuaUAuWhD9lsc/
	 PvQbHMlugZD7pu0gqF6C5m4Lvuei/4INOHF9nRln6ke9AZ+RFwnDfHfa/V27Es7rYpvET
	 s+ktX2ZMh1uJzd0QpBxDhXrWePseW0Rxci+HJobzZvLCogs41yQyhdHFxbKhR4GkyUBtK
	 RYfr3UorkKEEh2IPGd92RdHi8DLWLgd51cJg1IIjzYqC8Zq4SNrQM5Zff4qN+ACerNLQg
	 eBFxtmkkorYAan18y/jev6pW8EOgGrDKqodnMOFfE03UAgmOcVOZlKACmyzzAKhHV9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="daR/vNRt";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAEC2606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 09:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAEC2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=daR/vNRt
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1101122f8f.0
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 01:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796464118; x=1797068918; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+H2Str+yKTuq98hrTd3IFaCxA9w2AEqcYB+giId1wHA=;
        b=daR/vNRtSyBqSsF6esJab+qQBo6LnsJjrf9XKUiNUahGKhxayhY83VoyhLdSVg7jKk
         Upv9maFX4L55Knu9R3vHu88LepAbDk3rE2q6q7RlCbn4Usmcsn/IK4JEWkA+W/zBQA2H
         1MWVXWq1pHFiH8C2zfVFBjQs9rYzCrvK01QtexNuNsuPt6om0pVVzk9eVWu/4+RuFzJE
         6MHa+HYm1FmqamT4nvg+9PdbALWstjz6g/Sq6iJd67Mbg+RFGwxGshEvfyC+4+FgzYM2
         Dz4y6zeDiNS4viZYqLiBLXy19rqZ6cN0nYrAqC3ESL6f7FPzgdZhLM3InbHBDLCzCJ2V
         V77g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464118; x=1797068918;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+H2Str+yKTuq98hrTd3IFaCxA9w2AEqcYB+giId1wHA=;
        b=ErE9h1sSIk0UowA6fz9eTDPMNuW6llo/ud9scpAyNLr1hsgXv1LYsM+5mPdj/fZNNe
         v+Jt4THxeEkmVRf/S3hggR8raYUfTWAamSjYDnm0Zb+Ebg9BWeY+aQkuWIen17VUYboD
         swtV+Zf9FBa3OEv70p7x5QPIf9qsOKNBSEAy/XzunV2AjY7cBoC2bDfsYJCqcbu+9rYl
         nkdx03PMz+3c+VuD4etptOMdnD2u5E74jRS33JJ0MWcDlCaOG2SWkXXG7R+sjS9EsFtR
         zdv32Bi8BQhMK+2+gouCjHJAI53k8MpIzL/+xNz4+lEyfHI8OcERvMequO8wi+3s3zQN
         16ag==
X-Gm-Message-State: AB4q+uH5m2Z12Q03cgT/fTlSzWdssFmdc1XnLLeTShOKq3VWxb29EGtb
	Kzwb0bSxgAj2yzN9pOZTYvg2pqc7JlmOflnq/lMNcgPakp4MvvdRtHgN+eFGd7Nw+68=
X-Gm-Gg: AZFdTZcMM6FC49gvG/4FKb+ox2UJHnDt1lX2V84HkwjFBXX3YnGH4ou1fEhUznk8XB+
	nyZxJuL5RzxKRxUXPJsVnJTjeLFFDOJxHmfEFubcqBCHMzawISQv/jxYbS4ESSoESgbB4xHnzw7
	C8mlxh09wlygVZY8qGK/CAwqD14fDkv4QQOkm0y+h3t/2vEYolvZKu8VHO8brz7aC6gQ77+CkKH
	P6Rf7L3+gXRTPWterxP6GAqBfZaWFB6fK1p3ati0hOQT3Ij/12zrUCYLb73XpKRYrwLBfr+6gMq
	bR9UrhhKkK/FECfdgHEE2ZxKawGSU4rNhHwf2Yj17EMCPKbWEooy6QA/VQ5TWACzQZ/RRp0+3qM
	QGaBd1HkbCoyqGSk/o+pFzhSjhTtQAnf0m6TlhZbCx+F7lK8dmSpPsYvIwThdgBMvHF5LH/x+MQ
	dAf3+8JBqmQTk3VPxmRtUD6R+1YQK51do1ufyq9D6bSftkaogM9EX2Y/4wXLs95MMn0kAtnjiyt
	+gBiPsii1sMJFCpisayuDDeU0x/SbbhPJ4Z3/DqOqM2Kav16O6IumasxzO/uAy1xtGeY68uBAUa
	B3SzJDONx4DLmxe9lok+lrSCrmV61abBoKlaz8zRImXIvu9y9jXq8FP/U6blyEp4hnp3D6QxbYA
	GdjVjsm5YrYCjJQIxyP/2qx8Logl1
X-Received: by 2002:adf:e010:0:10b0:4a8:a1fe:ea94 with SMTP id ffacd0b85a97d-4d1e291e10amr6563328f8f.3.1796464118223;
        Sat, 05 Dec 2026 01:48:38 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:3b8b:1116:906e:ab5a? ([2a01:e0a:106d:1080:3b8b:1116:906e:ab5a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d22sm10269638f8f.39.2026.12.05.01.48.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 01:48:37 -0800 (PST)
Message-ID: <1da6a3c0-a2d8-4303-9f0d-9010e6ec5c72@linaro.org>
Date: Sat, 5 Dec 2026 10:48:36 +0100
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
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
 <20261125-topic-sm8650-deckard-tcpm-v1-3-4af33e89ea9e@linaro.org>
 <sashiko-outbox-233334@kernel.org>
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
In-Reply-To: <sashiko-outbox-233334@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/26 13:06, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: qcom: pm8550b_vbus has no matching driver causing
>    -EPROBE_DEFER
> --
> 
> commit cad759f37d6629d6eaf0802cb58c4ae38ebac1a3
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> arm64: dts: qcom: sm8650-valve-deckard: add Type-C connector
> 
> This commit enables the PM8550B Type-C controller, VBUS regulator, and
> USB-C connector node tied to the usb_1 controller on the Valve Deckard
> board.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
>> index 74bc0728ae7d7..0e68c5a6414c5 100644
>> --- a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
>> +++ b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
> [ ... ]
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
>> +		op-sink-microwatt = <15000000>;
>> +
>> +		ports {
>> +			#address-cells = <1>;
>> +			#size-cells = <0>;
>> +
>> +			port@0 {
>> +				reg = <0>;
>> +
>> +				pmic_typec_hs_in: endpoint {
>> +					remote-endpoint = <&usb_1_dwc3_hs>;
>> +				};
>> +			};
>> +		};
>> +	};
>> +};
>> +
>> +&pm8550b_vbus {
>> +	status = "okay";
>> +};
> 
> [Severity: High]
> Will pm8550b_typec defer probe indefinitely when resolving vbus-supply =
> <&pm8550b_vbus>?
> 
> In arch/arm64/boot/dts/qcom/pm8550b.dtsi, pm8550b_vbus is defined with
> compatible = "qcom,pm8550b-vbus-reg" and no fallback compatible, while
> qcom_usb_vbus_regulator_match[] in
> drivers/regulator/qcom_usb_vbus-regulator.c only matches
> "qcom,pm8150b-vbus-reg" and "qcom,pm4125-vbus-reg".  Because no driver
> registers a regulator for pm8550b_vbus, devm_of_regulator_get_optional()
> in qcom_pmic_typec_port_probe() returns ERR_PTR(-EPROBE_DEFER),
> preventing the Type-C port controller and USB role switch from probing.
> 
> In addition, "qcom,pm8550b-vbus-reg" and "qcom,pm8550b-typec" are not
> documented in
> Documentation/devicetree/bindings/regulator/qcom,usb-vbus-regulator.yaml
> or Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml.
> 

Bindings and driver for this was merged for next
