Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023890;
	b=2AaxNIMx+fe8/OCDMvd11nymgjxa9f/5Y7ZU7crzx4Lrj5kprwt2auuj2zNzHVTLJdxE
	 3Xo9wfR84I1WWkHLblDFbhWQZ80aSvO6czaQfp4RyDPbTIBzEGWrXfsLtuxVM2N5vBqZh
	 kH6OF67YLAQaueFJQk94FGcaSQhRRVtNAZCi/7hAz6lvkX6g5eOTQVogI97RHpdEv385t
	 O/wsVuLk8R4uK0Q44BsAfkOuogoUhplVqzArrMLeR1Z448l5isNJsrm6NVpwaAxFXEBMz
	 zzXBbfifc8uaIqFi0w7ZBrPxkSboMf9/47cM3a1VBQth5aqrx3UpqC+SMt7CIUMQPOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Nnx/ijr26hi9Sqp0RUir9ESNMkVPpht23fQU7oJwdTk=;
	b=IZ9aifQ496APbXdTneeocqHhtJSERazTFBZTUzSVn8kWAENCDw6bs5LXJy4ZdXZwyuJ4
	 QRnrlQqahWHBhBFipzabOU1S1Nz/ndU9vXgyZ7BhpiIDb1aMQXG956tuSdoi3R/n9cf5W
	 wxOKmCvNzARUBLkqxoJ1G6+xslA2atq2KsdVya6VRzbKJ4fyiQl8Qny45R7VPSrMew1WD
	 hPozrX2D7jMAIoH8Ci0HmolmB9C02i0E4+xZwRJKdiMx1g46jiWmpurIXq2ZBKw1x0/Z2
	 7uH2PiCe2dmiNN7bR/qL+ZJDt9PbdNDT/d2VnAea6ht1Bk6YCBxwleCulQBZ7LH4Qcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AjRG07sd;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0701A606A339
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 11:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0701A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AjRG07sd
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so973489f8f.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 03:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798023888; x=1798628688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nnx/ijr26hi9Sqp0RUir9ESNMkVPpht23fQU7oJwdTk=;
        b=AjRG07sdN+RE4WUmI2VCuS3gnaLFxaCUIll/GqD8SFaPUm4jkz7KJMpb4gUXVZSMr8
         TimgecSKoteU9Q5PAYJEY+WdiDOz4b/IotlQzkkA+6cgZ1vcTLPtXBcTAJOdxj8f84fM
         lgON9gdyxlcnolMdTVMJxuVhMy8S9fl76RkDMjAdGqU6OmFkDvxxKwlXkG8G5CnIjms9
         61oANAi+dMAov9Cy7/NRfx+b3LTM1NGC6aC9tSumX6SKuQYKrY9FHmsX/vFFjiBuGWqt
         XJBUMw4XNyVGCO7RlQUOqkJ1mU1S51ZmP1DmzL7sIpCHQNoxAK96KBndgd5pwop0TF/o
         Yvig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023888; x=1798628688;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nnx/ijr26hi9Sqp0RUir9ESNMkVPpht23fQU7oJwdTk=;
        b=jfFbfJCYgxdskdIpmBE+N08vnb3MOEctqqpQRhuAQVXgkZxK2Ot1WEiHDKQDleUJo5
         Rj/KWQRMqZGwR6LLjVJqv9zQxDe7dxoa+3uonXXSe3zxsoBHmjOeDwN9ekMQXs5wt1Es
         K4Ag+R7pFt8rSmys8iJDC7n6Z41P64fu1hBh8O5m4SyX/wiPTUYK3x4P1ZX2/SeowzeG
         zPf6tkM8XAWrHBFrclkSVOA4i4tddvFKqoRQsXnvmi5REX8/ELWRO+L4/LHIn2MR3iOC
         tgyJ4oKytaYklG4mJFvLU9/mThDYjy2iCbLf2vb9JqRvEj0gKnD1yokmByd7/deKmH1q
         kaQQ==
X-Forwarded-Encrypted: i=1; AL+hErE6/uTHf2rE1qxOUBM4TlMxbGA9kgr9qHuhqC9uJlF0TUBRMuKT/Q9Z4j7TW+ACZPtVdJo4EdDnB2MT@vger.kernel.org
X-Gm-Message-State: AB4q+uGH36uQn5d2fvRFUELNz3pfi+Tg5NVfymuilyQd3rjUz9E0eVj7
	IVOyt6YvcxYknx4xPprOVbDPWPvUL4AOqdBa5/SkemIqq4issFVQRuXDjOFatP+UBm4=
X-Gm-Gg: AZFdTZeifLgGBJTjYC05xytFyQlXsSVatHWOe7Kny8O+OKN6cNo+Z046dF/7Csx9zMM
	m4as5E59oLHxaTrEx5n9wd3KgmG24ZSQf65XEoKknOFMdnb8gTUPx/QvaPEwSPIv7BlbU0i3PlL
	NRbbybZ3lu//7MRtJlFQJw80PJJUyyl9mthYRFT06H3bLgc3grOGpXqUuCpaZ1/MqjJuubTgED+
	5XieJbxNcZDpNZ3u6ShOO9znmCuD8KYCK92x5asyWygP1yIro3/VnlcSlMOyfy/ggYScS82dh2R
	OBS6gAPV5zWp07uiHMiy2PJxb6UtlXsDiqWVm0y1EknRhbAlCbKQ1ZiCP5KUwub+Lr39XZCSbKx
	wkEN6SVb5gUet7LIuEc3eiM0LBR27lYYzK8awPCkblWg8q8o7A+TLolgN5C/S2XacqtirszVvvY
	zCfiJO4Ur37BWHnMaSYhN/tfWLgFl2VS5zDAfOqsggAgBuswc9tqHEILYZFL71K5LLo6sWeKul+
	E9AhaAjM2JwWuBI+F1fb+TzizuhHKh31vAJ+btxzBILuKqDp4zJDXVUJOzaTVB2nc/If/oZ7NXp
	+Yfo/ZkEvgJsIIYW5chUKE/R+8DTNLp4f7b9dSxqqlaE3LR6ojo8PtFL0/kJz7WoGWt+jNq+REy
	Xa2n+rOV/TrgKyLcUN9Cmt4VUR2s0gco=
X-Received: by 2002:a05:6000:4905:b0:4aa:2bf2:4d98 with SMTP id ffacd0b85a97d-4effbcc85a6mr10249260f8f.29.1798023888274;
        Wed, 23 Dec 2026 03:04:48 -0800 (PST)
Received: from ?IPV6:2a01:e0e:1000:b929:ab37:222c:64cb:a139? ([2a01:e0e:1000:b929:ab37:222c:64cb:a139])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd150dasm24193407f8f.2.2026.12.23.03.04.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 03:04:47 -0800 (PST)
Message-ID: <7fdcb5ca-521f-4247-a458-28f0b54a0099@linaro.org>
Date: Wed, 23 Dec 2026 12:04:43 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8550: extend the AOP merged region
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
References: <20261223-topic-sm8550-upstream-aop-merged-region-16k-v1-1-fbedf360fa36@linaro.org>
 <sashiko-outbox-285868@kernel.org>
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
In-Reply-To: <sashiko-outbox-285868@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/23/26 10:32, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: qcom: sm8550 aop region 0x78000 mismatches sm8650
>    0x75000
> --
> 
> commit 9be3b9226437978a672ff386a5573c9bc7cbffb4
> Author: Neil Armstrong <neil.armstrong@linaro.org>
> 
> arm64: dts: qcom: sm8550: extend the AOP merged region
> 
> This commit extends the aop-config-merged-region reserved memory node in
> sm8550.dtsi from 0x74000 to 0x78000 bytes so that the protected memory
> starting at 0x81cf4000 is not handed out to the kernel.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/qcom/sm8550.dtsi
>> index 03f6d40edea71..309fb161d8446 100644
>> --- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi
>> @@ -876,7 +876,7 @@ aop_cmd_db_mem: aop-cmd-db-region@81c60000 {
>>   
>>   		/* merged aop_config, tme_crash_dump, tme_log, uefi_log */
>>   		aop_config_merged_mem: aop-config-merged-region@81c80000 {
>> -			reg = <0 0x81c80000 0 0x74000>;
>> +			reg = <0 0x81c80000 0 0x78000>;
>>   			no-map;
>>   		};
> 
> [Severity: Low]
> Should aop_config_merged_mem be extended to 0x75000 instead of 0x78000?
> 
> The commit message says sm8650 covers this gap with the same size, but
> sm8650.dtsi sets aop_tme_uefi_merged_mem at 0x81c80000 to 0x75000 to cover
> the 4 KiB chipinfo region, and sibling QCS8550 device trees such as
> qcs8550-ayaneo-pocket-ds.dts likewise reserve 4 KiB at 0x81cf4000.
> 
> On CONFIG_ARM64_16K_PAGES kernels, a 0x75000 no-map region ending at
> 0x81cf5000 already excludes the full 16 KiB page at 0x81cf4000..0x81cf7fff
> because map_mem() rounds the next start up with PAGE_ALIGN() and
> __free_memory_core() rounds start_pfn up with PFN_UP().
> 
> If only the 4 KiB chipinfo region is protected on SM8550, 0x75000 aligns
> with sm8650.dtsi without withholding 12 KiB of RAM on 4 KiB page kernels.
> If firmware actually protects all 16 KiB, the commit message should drop
> the claims about matching sm8650 and needing 0x78000 for 16 KiB pages.
> 
> Also, the comment above aop_config_merged_mem still lists only the four
> original regions that sum to 0x74000 without mentioning chipinfo or the
> extended range.
> 

Good catch about the chipinfo region, will update and align with other platforms.

Neil
