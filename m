Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304906;
	b=rb98CxOSCDvZp2e11dbX9LCj44hObv5+E6eC5wsy2UUFEmWdgKLDfL31JzQdzeHFh14i
	 V03xY8N0wXipoUyi7MV2M5eIztN+iK6mL3XXT1IRwG4AeKpbw5dx7kQvVy12DoF7ixky8
	 MzsP4SWYT5eFev6Er16jLtC5VT8AWv2Q+BMVDnDekN7iXsrsEjhBeZZjrODSHtQIkA6vL
	 HfhJIfyn9RDx1s1QertSJHf1+diDVJ/tDCEhxuHlpvahoM2qAJY/dLAogSmhi419GH+WD
	 a4t8S0pLO7KWVMAOzqa6Tx6WNaTu1maREIsek5tnuxYnkg+1FUvtxJiNDpTFGhElpYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=;
	b=vfnE3NNVU0LeANhw1Rp3wvnV6YquTG/zukCvN9AqS0p5HbsTIR7qOiGCeya0l80Qz0On
	 k5c6kDk8Y/Fimxfet9rbffcFvi81awUhQ6zYS4mMWn4dNbQnsmA4dC8k2JCSVkDJ+YH5y
	 dR2HNXhITtfP6florkmWs+ykHaEyps1IsF5WlaK9oXEEH27CJmw8TP2xIMfk4eBNSvEmx
	 RggmaC+mViBC6dYZNBxB5PxXX7HF8kLBJNVyO69rzTc+3U79rGN91MzK9go01FgU3oFto
	 bX/E2W1NuA/hgzovBQ3MwQcCMkhnU3uAhoq0PnvIAVgMtyEF0qiSesJZhT/sk0cFjvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QPBnA98f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWi+TkZu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89E2606A332
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 13:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B89E2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QPBnA98f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWi+TkZu
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DG2fT185998
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 13:35:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=; b=QPBnA98fgryErJSt
	+5aeBVYSuZCrfCjp+fCX+L/Ts5KoTfYrVhCvH5sbQTNE2uUkt2v170u+q9holzDT
	Lu+HaWfXJUHJmOouqsjeDxJie/H/2u2bmtcb9PkBIBjWHb6mwc3M8wVXH3VyDzga
	nHPSaQL0pTzImfsyJbjYVq6wa0TZIlAzNMV2OlMXBvWzxCcBT1p/Vau5iffhYi8H
	9rgQD86+cItY2gcZQkUuzDZ3SKOxHw4TtucF1TZBPQsRVe4gmQ8OBqU6XCyATIl1
	uRFb9HpCvRI3F9s7ROEVIqTQQxpAcs0EHFbVazvQqHsyk5uwqkJsnDkGkGimlPjG
	g+oEqA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395hra9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 13:35:04 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f20addba1so2207246185a.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 05:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304904; x=1796909704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=;
        b=hWi+TkZuer3Kdam4IWlSICYURis0jnogg1VUQ1VKMaxVr9kfZi9ciUPo47srON5uoO
         7QoVUU2Il7uxh8NeZsX/MYNHCOuGej8+QJlua4RoA9qfATPLxYia4Lw4CzoYkJ9rlSRZ
         i2GQwugs61g/u2WWK6jl8QqgrmhQ7DXSWzjd2Rt+uXy6F9pKGThCuG4SEVsOBGjSOKkY
         n/nhXiJyn6EsGN/uJmNUY7lLXh6+maVnY4LunRv15x8qbHMxrcj1AcPlSrSAkLPx8QaJ
         cJQa4xU1QS/e44IG2YhgbsJWfZShN6GtsQYF+4k48jaI6apKEJRXUOkV2TZK0JOKi9hG
         N5nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304904; x=1796909704;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=;
        b=yGiBifxPyvRLX7/jtcapsAK8qMKeriM7OZapC8y1QzuEw6NBeKDu5aPK5hqnf2sIum
         HVQAuePVj6rP0qivvHpPcEVyxaZWYYX1tV63m68MiaJvjjJqXUhZMfh7RtTw2TUTd7L4
         brpMcIcFjKP40OnmTQq1m6ruG1aj0K9MqMCig076qCQaF+AN75pgMYnjmX/MjNofT+y3
         yQsxCxGbJQf5iZlthBTKOw1YBMrPns65BWkiIxxZTH4mPv99yMfUeE8pOzvbgHyUhKDj
         VGXYoFkh9wXbtZgA7x09rOcHC9bz0GT3WULrhBngX07/ClER5mRsyt2c10/3eCV6H43v
         gJVg==
X-Forwarded-Encrypted: i=1; AL+hErEiFMPhDnjV3X3JsakrGrjLz46TX48qoquNM07SPcjH9bcLAGVONSTaxIOVWfwc7d7PIcBtFSHDW199@vger.kernel.org
X-Gm-Message-State: APuU4Z+8GUNW+uVJH/TcKeds422ErHOw6Ib0r80siK+ylIZTM2adk3Oc
	YTgQQ3KjU3qEpLUDpqlENEU71mDGtGvu1bI0eCEa+g2Sxi5mShhaaS9C/Ai+oOQBAjpZGuDXgzA
	pw9Wl5WMZHFi6V2lk+rTHO+VVYtJXs/jhZo6Lb//CoKD6FmSVXTnfdI4BRt92Hxd2
X-Gm-Gg: AZFdTZcWtrMSyEoxVpbhH9SbOIy3ArstWU/8jUvU5ntGvcnfO7MKEyHU/UOG6GEIo67
	mAAkvEvUUT8RtukSxoQC2PB8LvAYYiwIleytZBZ1kA4Pq33p39JdYj8AWOf/2bFCjVfM9ijCu7H
	GYAd3e8vvRZBDKbBZD046CVxVf8HAnqpt7EIW2EDEx8SVeWqZ0kbED92lo9hUzMkWmUf92DiPp8
	Uck4swdk0H8Yo8kRQg8mce42og16+zgeLOAetgyjeprVPHyYNvAgwMShCz6NHtX/ixBrXtqIbPk
	ziUoCWMVMkF6SL1tV9Nlihw0LCLgtY12aX1azxFZgy12jX38GIDglg4pj1mrXE6mKjlxJN9SG+m
	ZWynuyykdh6GAgv6mmqmY9/Atvg09L2/UBftL38dgwB5PmQ+hOmt42EDH0A0SaNopblKL6Jz3vi
	IL
X-Received: by 2002:a05:620a:4692:b0:93e:4e1e:aafc with SMTP id af79cd13be357-949ba9a05c6mr8077629085a.36.1796304903451;
        Thu, 03 Dec 2026 05:35:03 -0800 (PST)
X-Received: by 2002:a05:620a:4692:b0:93e:4e1e:aafc with SMTP id af79cd13be357-949ba9a05c6mr8077625185a.36.1796304903024;
        Thu, 03 Dec 2026 05:35:03 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbe005f3e6sm76189465e9.7.2026.12.03.05.35.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:35:02 -0800 (PST)
Message-ID: <67b8c4bb-82f4-4085-ad47-08e40212cf0c@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:35:01 +0000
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
Subject: Re: [PATCH v4 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker
 protection VI feedback
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan
 <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-25-srinivas.kandagatla@oss.qualcomm.com>
 <4d876f7c-7e66-48e6-ad72-8ad858070560@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <4d876f7c-7e66-48e6-ad72-8ad858070560@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b117008 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=qbwID_QRwwrUub8pYvkA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX/Fvkxl4GRjNZ
 t7tjKkJYFiwXMRAm/orVdfDgxcB2M81g4LMJptUC95ASTyH/5clpvmtBa8S+GLineAFaeGzpL5G
 LaaZyDhkfnvbYgNEcgZUOQWMOioJ3tIGcHVxf7E/Op3PQ3uIabSXOiGvyX894IeLsjRzXLyJ/jt
 qJ1qZoqg2e7dntYCRH+RuQXhpGH62j9wUM6dGAAa3F0C4HrjGzIf9x1OgoOz9G41cZ/gbPcFKMN
 7m57mEVwI0W0Cc6ZlUDZYva6peh4SykSyfj4SiJr3CikAYglA4gJz/K6+/G8YC/hwhXV1DYhviU
 DtOr+XK0wBN1Mpmg5LFI3l+9JgOj73Minpz2JeQW2PBHapnNt3DRUi8terlNCWcFWJGz7ZqLXnL
 lDMOy8DmnsB77zf8SrPErltFo/so7tphR+4AfS3eADf3nQlz4WdI3pPrHSyabXFW7AioQKx9i2l
 u/r9455TLVUllkIGPSw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXwxbJ7YagS5Ow
 ZjUQl5UokXwuNhC6zofpDyxvz975whgr16es2R/AmdZTAdcZ41GUvPXGnF4TiVOGxLGMXRtBSAI
 9St7zuPgJf+dPbQcXkPt1Q84pOOCl/Y=
X-Proofpoint-ORIG-GUID: NZMFnirLN8cWvQH5YC2ZsKvXNN_fr7_5
X-Proofpoint-GUID: NZMFnirLN8cWvQH5YC2ZsKvXNN_fr7_5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030053

On 12/2/26 9:31 AM, Konrad Dybcio wrote:
> On 12/1/26 1:47 PM, Srinivas Kandagatla wrote:
>> Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
>> ports and the WSA macro VI capture DAI to the WSA Playback link, for
>> speaker protection. The speakers now expose two DAIs, so give them a
>> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
>>
>> The VI sense master ports (10 and 11) are picked up from the VISENSE
>> slot of the per-speaker qcom,port-mapping, which differs from the
>> mahua-t14s Gen 7 layout (12/13).
>>
>> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> ---
>>  .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 18 +++++++++++++++---
>>  1 file changed, 15 insertions(+), 3 deletions(-)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
>> index 93c7e3a02041..c5fb20ef9f1c 100644
>> --- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
>> @@ -477,8 +477,20 @@ cpu {
>>  				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
>>  			};
>>  
>> +			/*
>> +			 * WSA SPKR playback-side codec DAIs plus the WSA
>> +			 * speaker-protection VI capture-side DAIs. One MM1
>> +			 * playback open brings up both chains via the
>> +			 * machine driver's multi_direction_codecs flag;
>> +			 * the SP<->SP_VI control link in the tplg handles
>> +			 * the DSP-side pairing.
>> +			 */
> 
> Other DTs didn't get this comment, so I think we could shed
> it from here as well

Will do that.

--srini
> 
> Konrad

