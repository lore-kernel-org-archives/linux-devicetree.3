Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642633;
	b=um2YfyK31Keuy2UhW0Uax+uWRS4bm4IbpvaXBa66xENTWpfc/q5mLvqxW2yaOUxgeqUn
	 bnVU7L3wLqHs31K6TuL3TjPj4GK2Qk7bp+PDra600XJWitKJk+YJPI5lxmwgLNIXh04+1
	 8mtXf3KMn9b/yUDX4xL+1PxeN+A/NC01eXnzjsHs698VTZrBCxMFZZsItSSyIXlJYPSlh
	 BCBizutcskCBGEE7Lj/OjjMGU+nVJCUNAkeRd/Gb9u46W5qSOsmpbaum8Z215fkxZN5B7
	 tUylHWnv9Udaed19pKsAfCx8oLt+f66DKEJVTQsoP1i5Kq/h/SGSJURsE+0xmagpjKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642633;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=O8/vQtfHFK627nGiO10lwlAFFkdMVKFWQ9TCroTCCjI=;
	b=c/Zjyraty0UOwc+U8jIIMoMvAKCVk1pG9ssxOPZm6BjSEaH9nIRSuZnQtA6jXziB4fYT
	 PhAk2NYsL8+PGwxgEKhbYWMqNB1PnI2fXOb5rGwCUFOidHb0wN9I3efwJKXXATo6lci94
	 ABIkga2wYs0aDN7tHDXYj9iLrfEbw0EMOW/XKzTD5gMOjO+9XJFrvLjvqhVD967FhUW8n
	 FFUEujW/NfWQRaHVNW3VGxzDj/C3ZiLogIbJqTdvoILjVWVt1EzbHiFNLa64b62GjiDOQ
	 lkWDlsaKg9lCe+C08tbK/2N1vvwKNzJZuXwJfjil/F7ZgDoom0maIeIQ33Iel4NJgRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LdnpZlP8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BJWs/bi1";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6477B606A333
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 11:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6477B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LdnpZlP8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BJWs/bi1
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQB5W1408789
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 11:23:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O8/vQtfHFK627nGiO10lwlAFFkdMVKFWQ9TCroTCCjI=; b=LdnpZlP8Km/5kHtl
	wRjxlV6oAgs5Tq4O+vdKMMjwRUr/GFR98JI4XBG/QulBrOJdW1fe7mm4J5YHgo3K
	/F0673yD+lCLuVvy0t7SkQhOs59IHll68oaohNMt/R9AT9GsFhSdsID4DQIIMOIx
	3H21ymD8aAIpzC/HH546CHcAV/r1PqjYmOY6SrdMv9cgn2jXwWiMtpAPCezN6dKd
	liFNYuXn+nfWKyih3hf7n/Dz8mk1v8zyMqh2gM0xHB6zf4U4uUkWPju779/Y52AL
	Sh0az2Mcz4tKU83ijWG/H5+e28j0rPENwC2AfbRaIdQsr78VGyRIHIMUSyKSNfLG
	3muYEQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvy7cf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 11:23:52 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so28031695ad.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 03:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796642631; x=1797247431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8/vQtfHFK627nGiO10lwlAFFkdMVKFWQ9TCroTCCjI=;
        b=BJWs/bi1cqJsCsDY1726OFJycILdSL5YEMRrfQ5ZBHLKGzucQH0GuRUM4Db67Rw1rU
         oIc0OEVUfUa5BYkKub+ON3/xKr9gDjhGXIXXbuURx0kwftIqezx92AgumXy91m+I47mr
         NbaDG1glElzcgBvuXhyo1WKVquHDL5jgzmP/X0Uon1GiwoYvx7JFQs77PWRHVcWX6TbH
         WImSc3p+6+fe7QXKWkXgzKgALkjEeGr7pYGZqNL9oAXybrkT0z6YgcekVf0uVWztJEu1
         TcDLclnO+j4DE1I7AZCf6jxF1qzSzy4X9Wc5IftkUDoA2z2/a95tGiD61PaJqdufqIPQ
         /nbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796642631; x=1797247431;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8/vQtfHFK627nGiO10lwlAFFkdMVKFWQ9TCroTCCjI=;
        b=Z8N/9lfGfrWIGSTcQaROsDn+v/+qEOrh8dlgrIkRVAl9F5Z179J7j4/5Ui1K3i1vdY
         Ijl1+rMicWS7W6j1YI/808UIfCOhX0fWZwoelDe9lj6E7uQHj3YblVdAQ/IJ8Lj14AXj
         6suFuJwz88KlfxF9lri0+AB3icZbmgae41rkopSD95adVb9tGBA5dVAQuPdS7xn1/9yR
         N8rmmuG+lk8KkedDkDu7krM7He5rsM6oIv07Qwy6A9Pf96eCmFJ0MzQUbwZ6PlenzDTX
         6COL5+2+eBcz9okeBklMi74BI7AG1O+CBPXTXBlXANtu325hGx3K7nMyzMuXgugm4WPO
         Mn1g==
X-Forwarded-Encrypted: i=1; AL+hErFCAJ1BbgjjXttEDBtYxd5KgfdiU8wThXf16j6VeSkWaAEw4LKhhVn1mClUKrUhLX9TDVgVJBTNeLK0@vger.kernel.org
X-Gm-Message-State: AB4q+uGV+VhcZTqaI5F1ExpX9ClF6/2kiIq7R7kyBcm9w8ZHm3cXN5D6
	r9i3GAAl4yw+dz2uISD4arjbSHRdpYHB0C5OFWdvytFugPEn2rLO1F32S5mdSReSSY0isJLSLc7
	FZY97a7VIRKEht4SHoiLjM09pWA8caKYcll3q9/j7/R+UxIx8OhccO/IPmew9fUlp
X-Gm-Gg: AZFdTZckoxPHSAfzSOzU2c8ibVzOdOnmWMCOde90qKDaXt0XnRTSgvxsnD4vtY+/9gT
	77IChEjQH5MEcDaUgWpgssR3nTlJMj+hsZWpWSR8/5ytIIZ+3o5DO3BA7pJg0oIfn2G3Ai1eeAG
	XNKKO62PMazr4bj62tVKRvK7tzBRLE50545U19EBBnyMyW+BkeLfYEcGrrFlU604VuBVJuS0rIZ
	omlRu6QbrZn7jPkhMLpg7e6EKn7Fp678d+D5J2Rgbcdu8TJt3qRRdCTsONHzDhZDcamq1LNWrSe
	nrTG3pn7SMelS4FfVkKArKKIroB3HKyWd2azJ+ZNusSOHASZOzI2qh06aw2vELsZYgYaCCIYheh
	ojOIbNR65P3cUTAqPa2A+maiWmVt2IcVf6yKFxIEZ0S76QHQPmScKTourQherhHn+9AxCyaJyaM
	6Z05EYndlA7Q==
X-Received: by 2002:a17:903:8cc:b0:2f0:e841:2e62 with SMTP id d9443c01a7336-2f1ba219ce2mr107714065ad.56.1796642630740;
        Mon, 07 Dec 2026 03:23:50 -0800 (PST)
X-Received: by 2002:a17:903:8cc:b0:2f0:e841:2e62 with SMTP id d9443c01a7336-2f1ba219ce2mr107713865ad.56.1796642630262;
        Mon, 07 Dec 2026 03:23:50 -0800 (PST)
Received: from [10.218.21.154] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fa381sm48351645ad.14.2026.12.07.03.23.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:23:49 -0800 (PST)
Message-ID: <388c086f-4d92-4300-95ef-a2db4b65f284@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:53:43 +0530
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
Subject: Re: [PATCH v8 5/9] ASoC: qcom: lpass-va-macro: Add SoundWire
 microphone support
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
References: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
 <20261201-add_shikra_support-v8-5-5e56d0ad3810@oss.qualcomm.com>
 <179640753686.164407.6765071033595737899.b4-review@b4>
Content-Language: en-US
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
In-Reply-To: <179640753686.164407.6765071033595737899.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: QlorLh-ZYmBCiRV6guy0XB8yKtfFkmZr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfXyQxTTzwL1+0P
 ar60vqP1+DamfpmXKPbB9DcNpf2Gij5NFNhqgYh7M1ckCHzDmNQEHuFaBGDAiM2nrswZSdPgwUl
 lioAdtwQDCsRsWxJFbBLNU69vGPldE2J6bxSN2adlXpQWfP34db6UGRt0tKt7jy11SOzwnJvoy/
 21mh5v7fY4pR9z1GABtERzIUKjh0slvrf7eEoPE6HYn+uNFwsHjWQZHa8/0uqfAgotgHM2E+Cf1
 +0LSDVL1LW2SJ5mRF1C6uAQl/4DTrT/MG8oEkd30K4DHjNMxnO2RMKwkEwilnv1rXPBCDr1XWsg
 zK8QF3YMfXgLgBnYWemB3Ecy3Q0p8Fn32h3bgcsLZnEp7hGRgPFtmoGSQ8Op0STk/+fI4v+001+
 IX9RGKsB2ZaYsrFj3EFX3JYMmxXl5wSe1qvcbd5hvEL09bbwVn+gSlEFsiATQBfdvQ79oSK3QwV
 j5H/0Z2MccShTtK+6+Q==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b169748 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=DXxPkaFuUzSoxxUtQIkA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: QlorLh-ZYmBCiRV6guy0XB8yKtfFkmZr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfXx3tmqfvkR4/f
 8WUyFCUiJLuZm6amSCAz0+farcFKzaKvh9BjTD6oVtR62Ui/cM7gPr6C2kbmYP+MfQoHHvoSmPM
 JpffYkTih5+z1UI39rPM54nPwpTbdwY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070035



On 12/4/2026 11:35 PM, Mark Brown wrote:
>> The VA decimators can currently capture audio only from DMIC inputs.
>> Add support for routing audio from SoundWire microphone (SMIC) inputs
>> as well.
> 
>> +static int va_macro_put_dec_mux(struct snd_kcontrol *kcontrol,
>> +				struct snd_ctl_elem_value *ucontrol)
>> +{
>> +	struct snd_soc_dapm_widget *widget = snd_soc_dapm_kcontrol_to_widget(kcontrol);
>> +	struct snd_soc_component *component =
>> +		snd_soc_dapm_to_component(widget->dapm);
>> +	struct soc_enum *e = (struct soc_enum *)kcontrol->private_value;
>> +	unsigned int val;
>> +	u16 mic_sel_reg;
>> +
>> +	val = ucontrol->value.enumerated.item[0];
> 
> ...
> 
>> +	/*
>> +	 * This mux selects the input domain of the decimator, so ADC_DMIC_SEL
>> +	 * has to follow it. When both sub muxes have an input selected the
>> +	 * decimator stays powered across the switch, so va_macro_enable_dec()
>> +	 * does not run and would leave ADC_DMIC_SEL on the previous domain.
>> +	 */
>> +	snd_soc_component_update_bits(component, mic_sel_reg,
>> +				      CDC_VA_TX_PATH_ADC_DMIC_SEL_MASK,
>> +				      val ? CDC_VA_TX_PATH_ADC_DMIC_SEL_ADC :
>> +					    CDC_VA_TX_PATH_ADC_DMIC_SEL_DMIC);
> 
> The value ends up being constrained by this ternery but we should really
> validate the enum passed in from userspace.  Should we also have some
> sync with DAPM here - I think these get read during power up?


Agreed on both, will fix in v9.

will add the "if (val >= e->items) return -EINVAL;" check that
tx_macro_put_dec_enum() does, and yes, these are read during power up 
va_macro_enable_dec() resolves ADC_DMIC_SEL at PRE_PMU from 
is_amic_enabled().

So in v9 the put callback calls snd_soc_dapm_put_enum_double() first and 
only programs ADC_DMIC_SELonce it succeeds, using the same 
is_amic_enabled() read instead of the raw ucontrol value.

Thanks,
Rafi

> 

