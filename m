Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961521;
	b=h4mCYgUhAbf3MEvCfu/LBEh4HBNv3XPjKzP/ulEOJ76aRimTYfBk2FRGtVnrV1yf3kpC
	 C2W7zKDdG8Q8q0gbfZmJkWq7aLgNMNARAlyLntsBJvUFoVXVJ1NYeIlwknH8Bt/LiNxT5
	 SK5XrFRyEJGGaFpiyp/ZlfzVVcdSMhl0tBHGvpddt+VUTq+8KVR2tvP5gIKePYWrZ0pEH
	 BRw/vaYhMv/1REiryz2Ry21me/qF51YQUlZ1HbQOZD+uq9I6ZGbC1DvrFWn/UbAjw82a4
	 2LttG5OcBbAFrSkeo3pNKT1Cx1QJsasT6JzZbKUUBlkN2SZNk54jjoB4nLH/n5WCA9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961521;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xS7+SApuUrr7a2SO4Egv7gAHfXtZv1fpza4TJbB34hU=;
	b=CRjXDO/0kEdlqYdI4Tn38NEgSHaAoOT1I5zg5pPGJrl6jyyQyjck40Wm2fV2pRSdXGG4
	 tD2G7YXoDAuPm2DZmIYkkhzKO7QjD8bZnFsoKG7xLTCfvTzu1Ecpm4AUTUHihn2KOl7Sw
	 J2QEKKq2iarMt96HeS7oNkwre20eSXGOAW8ivoeGL4z1kLNyLxHQSA+fnr/47f0awOtXw
	 BeAO1hqMhb9GFroMw3p/Xqcm+0lYdxO5KD8aaUZGB9D4coDrXLU/9g9bWnJ58Yu/aXrn7
	 lwGMGiqup4NzzQhZMGFZESnM173vkn7uquuP91KA1uDYeGx3zIPkmU/xWtaVLqk8IbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nmSIiukL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="A/Kog4/s";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0BC606A31C
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 14:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C0BC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nmSIiukL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A/Kog4/s
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALkLN3313564
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 14:11:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xS7+SApuUrr7a2SO4Egv7gAHfXtZv1fpza4TJbB34hU=; b=nmSIiukLD3dETJjE
	3z01MkmV0AKr8S1SFmVB6jVvuWYCxzTQgzILWxfiUnfhgrHM4BD6kFODiX/k/E53
	IRYtPDVKNa9zhUKfVMAor9/5kBfM0lgBiLQ/MNcmZdMjcd2wB9KmVJGFSMt5vad3
	ee+1OWGPir42RRR5c5wsOMikGu8UkIsUjbbzJMgi28ZlJV2VaQR8mMWl60dg3zUp
	jQJrNzC/f4uG04zOw5h8Eba4aOa4rSFe7y3wzSpFeA/pW7EDfdKphGTmi97PAOTb
	nZ/Pe88zG3O2mHTqdKjiNG8rpd7gBmFsPQvlO8cURqFFMRUUua9Om5XBXZIIj6Vh
	nD/dKA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7p9gk6gt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 14:11:59 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so6326464eec.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 06:11:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795961519; x=1796566319; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xS7+SApuUrr7a2SO4Egv7gAHfXtZv1fpza4TJbB34hU=;
        b=A/Kog4/sULKKHRHouaFSz3XNIEqWD9IhRpO0Dm2H2Ucyz+XWt3xeRkFkZ+55+6nGHj
         lpt2ry6PoNrJdWZMxq3K+voW+WNDVXyJCyiPfMd+Qwn+hqEQXnDq7TfyjEQpzhj4jJ2C
         +lo8kwQ9VJn1KtwlImSmWK++FkzgkkkDY1nFD5O/0bhYisozY2x8TukpKXTFo36kPGa4
         tX3Z6m2hpfKAThLD9y9X5RSGHOzBAJt215HaL5YrA9s2pgMSwQtAwlzZypFYeB9+4FX6
         3I1HIFTCj/5dfijirtClSTWcTRs6xzvk9dCIpuxHYnOfLuTvtw5AnIf662z6pr4ER12P
         XlTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795961519; x=1796566319;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xS7+SApuUrr7a2SO4Egv7gAHfXtZv1fpza4TJbB34hU=;
        b=XLRBBQm7bkoAart6vFNfE8Sf8EY4MWKiCd9NBbO0Vp0pmoRL1OJmky8V5/BlNWQbzB
         wxKEiKMGvrQE2Cel4bZQBxrblsI5MvtV8fztWnSNbdYH9mR6myyyMcKZcT0GN95CkwrO
         KRWWS3xsQH9+qYtd+fpVy+4nqGrwRq1c9xPPUVQQFr6afLGSZ8V9q6x3z1qsAvbjHit0
         yT0sXhsnkX/XNJEYbOHdc4nL71J7IQq44fgLJWZQ110tSMvjz1lYBdO3rffuj87aGY2W
         wLCIHvZtaoc8jWlA1HJjA6qeb1tEhQAyKJySXTz57i7jb/YOm0pjAeWGEcT0vwkR1mLl
         1YmQ==
X-Gm-Message-State: APuU4Z/ixC8ldJvjFJMOb8c+SYrKMa1v/t7KVZq9jAX7RtVteXnLif/C
	bcrT8Zp6z3NS+iVN6SE9W1QNIY7pPLEuWSFXFvF/Wd7te4GLFSbDZyKdIaCaTjk0gq+jGCQ05AE
	w8VYw36FH+cOnR7FQh/OQ2onYNYYAF1MjX1xtp48h12fU6TOOGBHvplD+OJuhJbUdG/U9ZdWY
X-Gm-Gg: AZFdTZfg11ktsbMqr+7a39CnSuzmFfK+k9EOBrLOHHvmWfBgc9hk1FZKJQn0NvO+cRJ
	zKkJK79VoNg4jvFyZLpCzRFZyyKLMgLyKdtgICsjIpDrTKCZIx1A/Yer3Vqoi8GVS+elCghE/hy
	d0CFi9CQWY/8BHF7K/EBxwcp2jQBGI94J1vATvvcMkm3KuwqM1Bn4YvMLbY7y0MpbsEGMb0nXrL
	iaW8Lc9QbuMAsP+ooG9A3VK2mJWgygdOfKQG6KeoayDF0n6dqvFOfa4QVANOH5COgYmdfi47MOc
	KgrP2Iuei4buzCoXip4z9S7iIWrg4sqGpv6lUkn1cMUsiRHRNGE8glxAL+y9BndoLJBN5MNwgan
	ztIg/+1QN8R8nMJn8DBKgfwNQOGh32j1TK9ILz/tBpemircBkyYgL/UbRm8xQVHgHxLVNMICFli
	dmSvYEGCyj
X-Received: by 2002:a05:7301:4b10:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-386ab5ad528mr21387772eec.19.1795961518635;
        Sun, 29 Nov 2026 06:11:58 -0800 (PST)
X-Received: by 2002:a05:7301:4b10:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-386ab5ad528mr21387736eec.19.1795961517788;
        Sun, 29 Nov 2026 06:11:57 -0800 (PST)
Received: from [192.168.1.102] ([157.48.135.242])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm51016911eec.17.2026.11.29.06.11.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 06:11:57 -0800 (PST)
Message-ID: <999ee50a-92f4-4eab-8cbf-977a74204dcc@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 19:41:53 +0530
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
Subject: Re: [PATCH v2 3/7] iio: adc: qcom-spmi-adc5-gen3: Add support for
 QCOM PMIC5 Gen4 ADC
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261120-pmic5_gen4_adc-v2-0-94d0e1fd6847@oss.qualcomm.com>
 <20261120-pmic5_gen4_adc-v2-3-94d0e1fd6847@oss.qualcomm.com>
 <sashiko-outbox-224862@kernel.org>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-224862@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BuYIUoX5 c=1 sm=1 tr=0 ts=6b0c32af cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=nc1psVOndk8T/X+6wm4l9g==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=oHb4s7jRWmXhKYAJVeoA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfX4t5CiGwzltGM
 JIM83paT++zngBzDMcH9rHlzFET+Vg9YofXOH+5ihhNBRCtqfKejiuKDw4Hm9/oZBvLiPXZ3i1w
 Zoi89QwTiPvOVww+1/js135FCkPkcyo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfX24TPrN/FdBtv
 JWimVj3qk3a8J7ScslPa1iAWGo7TloDX1sD0DZHIXgj6Pkm8yQKcmqGih4/NNvhYxOIR8y/BC8X
 juwig6Opo+UQ8V1gfvdwQy+gP3LZM+NEOF8KauUMb/N7OEID8awmiLwSkRtG2bJbcfpC+aWHT4B
 Ce2NebEnGa9zpIhrglzwcFcWdNmJs8HYHG8ai+Epqy3XDU/kanT5+7JiNB5NEWMYlcM6sEaQnF8
 SDX2efqGTcnE5bv4QqH59DVjFak8nGvAFqHbOAwurXHo2bdzrPwXt3N7ERtCE77XThtnoI+Cfx0
 RLbs7xOXsqqudZmCG/k78FddH1VY5ctDCEd4DHJSpBRIEQasK+yq55HFmkMsyZTYXn4Rg7Yz3Na
 iIhh/3E8kKrFEyg9ckgO+UdmfsigYBd4AqB9DF3nJwZCIr6P3j+JQNQXWciquOoP8Qd+Al5lNQR
 MUUU1M6cechqm4iqn7Q==
X-Proofpoint-ORIG-GUID: zPBblgh5jUuqipXciYGLCIQucuaiNu6i
X-Proofpoint-GUID: zPBblgh5jUuqipXciYGLCIQucuaiNu6i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290056

On 11/20/2026 3:05 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] iio: adc: 32-bit overflow in
>   qcom_adc5_gen4_scale_hw_calib_therm()
> - [Medium] iio: adc: missing DIV20 channel entries in
>   adc5_gen4_chans_pmic
> --
> 

...

>>  
>> +static const struct adc5_channels adc5_gen4_chans_pmic[ADC5_MAX_CHANNEL] = {
>> +	[ADC5_GEN4_OFFSET_REF]		= ADC5_CHAN_VOLT(0, SCALE_HW_CALIB_DEFAULT)
>> +	[ADC5_GEN4_1P25VREF]		= ADC5_CHAN_VOLT(0, SCALE_HW_CALIB_DEFAULT)
>> +	[ADC5_GEN4_VPH_PWR]		= ADC5_CHAN_VOLT(1, SCALE_HW_CALIB_DEFAULT)
>> +	[ADC5_GEN4_VBAT_SNS_QBG]	= ADC5_CHAN_VOLT(1, SCALE_HW_CALIB_DEFAULT)
>> +	[ADC5_GEN4_DIE_TEMP]		= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_PMIC_THERM_PM7)
>> +	[ADC5_GEN4_AMUX1_THM_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +	[ADC5_GEN4_AMUX2_THM_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +	[ADC5_GEN4_AMUX3_THM_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +	[ADC5_GEN4_AMUX4_THM_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +	[ADC5_GEN4_AMUX5_THM_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +	[ADC5_GEN4_AMUX6_THM_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +	[ADC5_GEN4_AMUX1_GPIO_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +	[ADC5_GEN4_AMUX2_GPIO_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +	[ADC5_GEN4_AMUX3_GPIO_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +	[ADC5_GEN4_AMUX4_GPIO_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +	[ADC5_GEN4_AMUX5_GPIO_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_GEN4)
>> +};
> 
> [Severity: Medium]
> Should adc5_gen4_chans_pmic[] include entries for ADC5_GEN4_USB_SNS_DIV20
> (0x11) and ADC5_GEN4_VIN_DIV20_MUX (0x12)?
> 
> Both macros are added in include/linux/iio/adc/qcom-adc5-gen3-common.h
> (matching ADC5_GEN3_USB_SNS_V_16 and ADC5_GEN3_VIN_DIV16_MUX in
> adc5_gen3_chans_pmic[]), but without entries here their info_mask remains
> 0 and adc5_gen3_get_fw_channel_data() rejects those channels with -EINVAL,
> failing probe.

I'll add them in this list in the next patch version.

> 
> [ ... ]
> 
>> diff --git a/drivers/iio/adc/qcom-vadc-common.c b/drivers/iio/adc/qcom-vadc-common.c
>> index b03cf584b1657..5c4052f6f24fd 100644
>> --- a/drivers/iio/adc/qcom-vadc-common.c
>> +++ b/drivers/iio/adc/qcom-vadc-common.c
> [ ... ]
>> @@ -556,6 +561,31 @@ static int qcom_vadc7_scale_hw_calib_therm(
>>  	return 0;
>>  }
>>  
>> +static int qcom_adc5_gen4_scale_hw_calib_therm(
>> +				const struct u32_fract *prescale,
>> +				const struct adc5_data *data,
>> +				u16 adc_code, int *result_mdec)
>> +{
>> +	s64 resistance = adc_code;
>> +	int ret, result;
>> +
>> +	if (adc_code >= RATIO_MAX_ADC5_GEN4)
>> +		return -EINVAL;
>> +
>> +	/* (ADC code * R_PULLUP (100Kohm)) / (full_scale_code - ADC code)*/
>> +	resistance *= R_PU_100K;
>> +	resistance = div64_s64(resistance, RATIO_MAX_ADC5_GEN4 - adc_code);
>> +
>> +	ret = qcom_vadc_map_voltage_temp(adcmap7_100k, ARRAY_SIZE(adcmap7_100k),
>> +					 resistance, &result);
> 
> [Severity: Medium]
> Can resistance overflow the s32 input parameter of
> qcom_vadc_map_voltage_temp() when adc_code is between 0xfffc and 0xfffe?
> 

I have a fix for this in hand and I'll add it in the series when I push
the next version.

Thanks,
Jishnu

> With 16-bit RATIO_MAX_ADC5_GEN4 (0xffff), adc_code values in 65532..65534
> yield a 64-bit resistance between 2,184,400,000 and 6,553,400,000, which
> exceeds S32_MAX and wraps negative when passed to
> qcom_vadc_map_voltage_temp():
> 
> drivers/iio/adc/qcom-vadc-common.c:qcom_vadc_map_voltage_temp() {
> 	...
> 	while (i < tablesize && pts[i].x > input)
> 		i++;
> 
> 	if (i == 0) {
> 		*output = pts[0].y;
> 	} else if (i == tablesize) {
> 		*output = pts[tablesize - 1].y;
> 	...
> }
> 
> Because every table entry's x is positive, a wrapped negative input
> advances i to tablesize and reports the hottest temperature in the table
> (+130.048 degC) instead of the coldest (-40.960 degC) on a very cold or
> open-circuit thermistor reading, which can trigger false critical thermal
> trips.
> 

