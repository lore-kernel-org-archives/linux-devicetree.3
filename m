Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305425;
	b=JzWI0UcqJm4zkNk+8hB3m2ebl4aKeHSJzdpNvhDWu9R51Z/i1dqCUApGO5tNyd+pPQBO
	 PLtMViuxkg9LSYtZbGZM7qxNyeWGtmbg5rsxNSmQl7dUyime4xNaQVG3eeMQPNgePBP5Q
	 SZpzWlnoDT3jansTqAAsMzhjdkAzoEYvV7w55AIpPNRexw6w/OCdwuxWjpuL8KCoTsQ1a
	 38X1S0uymYHwGKzv2S3Xacp1hdvUnABLbRXmSM4d1WS5V3e/VIu4nbxMC7AmxeJ9jp1mF
	 0i5UKtCPBdP3XrRPeEjAv8ijQg4nNiHtnERjFQSG8u7b188kGQzaDHBcPQpjht3VsEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305425;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MnI02aefa3iCzvh4OBQ8uhs0YyP9GbnzVCg74epGLtA=;
	b=QAN4a+2QU6ukK5PtEEzv8EhGYBBa/0LqQUd88VgLb3H3OiuOhWxhwWfLIpL/0GNtNrXh
	 AaZ9579wzTfm88G957XiTxrq3CrZ/onnmpzSKrxMsa4VaH43T7Jpz7PIW/RSbyYJkSHOH
	 j6gDxZmiZMZBMTpKAZGjGf+8/WOW105Qdnambla+0pLWp6N/GUkd1X7MwURyqqSEDYL6q
	 9/DlJzIIOfPW9cuvuVVGYauues1ghCc9UlYK8ZZtVejOcrjksnqpYbgdeBHrPWJ8lfaBk
	 rklg+NhmoP0LvEXo7RPG9e0KKGypvKk9qovZjKrrjcMLjww65s2XFms72j3kJMrCJLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BHSBaHJE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JBoKHAuL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A74E606A334
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 13:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A74E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BHSBaHJE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JBoKHAuL
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGeH41494712
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 13:43:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MnI02aefa3iCzvh4OBQ8uhs0YyP9GbnzVCg74epGLtA=; b=BHSBaHJEl4be3SDs
	tBabHjxC1RUCjB4e6JcskIWSlsX1gdusxQU4An4uD3lZzabuCTB9rbFBzJTkwiO6
	QRgRm1SYhLnwAHxYDn2coAkZ+ksjad31PoIxUJu2onhva4b5CyNo6xnG2ECyZNJT
	oPLNLP4sTV16tF0chl2xLrLsB7rROi8Wr3q8g+HvPJ11lDuXBt6le+6ZKVmjGz5Z
	i4M/i7bp8e3OIiV8PSHlXlAPAUj1oeVIkfQ9AHDtpE5kSLH681dAGbORA71gQKJD
	MdhfT5XcbNhHWOHg+i7NZTKrU+r29Aczn61Aj7pgUQJMlne/NEqTWUjqymLXRlwp
	bBYRnA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdts61-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 13:43:43 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2deae0bbcso2392461137.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 05:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305422; x=1796910222; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MnI02aefa3iCzvh4OBQ8uhs0YyP9GbnzVCg74epGLtA=;
        b=JBoKHAuL/nXbkC7k9jOOemri36AzKIKpG1HVNZW8iSieXJQJKEmCF207g6nqxzfSA1
         sbG071aKjqWseQ0VyrpQtVWUpTXYuVYbWA7rRiEM8gaeoZO8jhLk7mHidT8m95VJLxrB
         mSl7IpTlWobEAnP/18lwdnKhDJAmoRHYofWyQ84QsPMzva1RlVaH91f7PH8HcYjMZucE
         gjlq9qNn2D0usR1a/81975xQk6+ZGcCcPqJdj+4yRhoyZLO8fOmynDRQqGSG14/bJmBD
         Up67p6EQ07yGhggA04JTlTr3rQQgsVWroA7R9G/0OxxoN2z5ntxCmOqXPQjD61GqFFBB
         W/2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305422; x=1796910222;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MnI02aefa3iCzvh4OBQ8uhs0YyP9GbnzVCg74epGLtA=;
        b=KisPRGjnHQSsmAJWW1VBCW8ynpZhfQAzNKZ2t8aCf3ty0yoSYwbALnKhHBdqQHV93X
         gIgV3BlBvjOghFEXoef5IMBHT0gWXdSQ+3WL4xQNg6zR+q/GYgmqiqUksHHOUbJaZrPR
         mHVElKmEeR1G6JVRlQZ8nESFYk5SaBFKTcACv4JapYkohidZi1rfbVlENFVey+PtbLCs
         0kiaSOi9Bfv/xVWwApHDxFjjcxYXkt5EZc22jU4me8HYGnDni+0eqpkScKia3ZHv5T0/
         38VllEtvKaxRJ4HzkEGWkOWS+IvKglGXlRFIYbkyo+OIITsO+6+bsQQ1LzMUYROAoL6/
         5Wjw==
X-Forwarded-Encrypted: i=1; AL+hErHEEl+ejp4utsElUUz1UH8TGTbWxom4FV5i/rgMYF0UO3nJbLOTb68l7btMKlw2eNK88f/2vF2I4jzv@vger.kernel.org
X-Gm-Message-State: APuU4Z/IUnK57UqtUtRpgq/Yzmg041Gkxsbs/UEKAs3gT+Q4TM6PV8/y
	q0i74HulxNsH/jHj/R+qN4yLC1mfUpopVe7P5puLN1CYzuWJJQwTr3PcEEBi11N9XI0AvcMDJFQ
	s1gN2CtHAHSuaesYEs5oxXc2rso+HbHUzyjxrBx7eLaM+kOa0rgwic8aPIDbDqqgM
X-Gm-Gg: AZFdTZe2bXQ8d4lskpj+zdppSBm/+kkczBlK3XIvzgQqml+IHPWl//m6jTSMJBKicMe
	8yRiWo+Z/laM6iqtbLeGeUWHgV3Nr7J94HvYE6kkHtg998Gw2QmYkNd1V+wK+mLxo2uU/6FPP9K
	Z6f8botrZPrExcNFVLxLvD7iP4TgWcLIfO7KRKsXiwRn8wurnIF/idQsiJBCVWpQLNN6FYfdlxg
	0r/2dVUmVwWimzqlg2tem9zFMUpf9p992QwjThg69U+UCPu5mw+/kUyNtskTuumqCFpO94hPkBz
	ZGQTMpVntld7V8eBmfSnRCcVr27ZP+LCNOwlqnZdwOppmoCQ4T6XstrlNPtGBhVqV5j/4ydNVbo
	nHRWiqjrBsTq2p2dooMi89mfGSc78DsixWZ6pnYcyR/TCa7g2Ny23u6XJt6nybdrAtybspYO8LG
	L2
X-Received: by 2002:a05:6102:509f:b0:7cc:b162:ea33 with SMTP id ada2fe7eead31-7d73959f3cbmr27521276137.27.1796305422505;
        Thu, 03 Dec 2026 05:43:42 -0800 (PST)
X-Received: by 2002:a05:6102:509f:b0:7cc:b162:ea33 with SMTP id ada2fe7eead31-7d73959f3cbmr27521252137.27.1796305421991;
        Thu, 03 Dec 2026 05:43:41 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm86583371f8f.16.2026.12.03.05.43.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:43:41 -0800 (PST)
Message-ID: <cf855506-bd89-4ef1-9a71-fabc515e61e9@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:43:40 +0000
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
Subject: Re: [PATCH v4 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker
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
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-23-srinivas.kandagatla@oss.qualcomm.com>
 <6771c9ca-a0fa-4a90-94a2-5ddf7983f382@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <6771c9ca-a0fa-4a90-94a2-5ddf7983f382@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 2x-4b6hoSSmBF9fy951tWXjLxCPisoRx
X-Proofpoint-GUID: 2x-4b6hoSSmBF9fy951tWXjLxCPisoRx
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b11720f cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=1_QmtBK7PyBu8Y27UPoA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfXxuVs1Qs7n/9D
 fQGqY4o4eFOFrUS8rqVhp0ziyErpYYt+eGIubLU5aON6nMjpw1/jnu5zLRsyZUrTJhlg1SCBc6h
 K87Edyr2B5nm4cB1RdsgsWaPOCG+Nrg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX74k6oDBDDwHa
 dyOWaHGypHuRO9GDu2Fd/t2BFa6ZhGhU2XXPdDx6WRuHDgwe2Ss2jmh5tKIi6R3YEvQIYZkQCtK
 WTrvmHIgcbf9+wAZ+toyiiggn0nFl+6cVBSvv6Pwr7Oi6XM639dlEg9xp+wimn3t5CgFain8v3M
 /5UxCqI0HFvtCNoiYcomZI2APbnjLhlPFLdNJJK/OrS++MF2DXU49oYw//6H6AJdvbIIkKGtjJT
 2dpGZcuN6SxRayrPP0wkivO/c/GB/CTbQIURa9KpS7oSM27j/0f0LBSMEdWqYFpcff0RQoC1ybN
 7plI7v5sRDDjtllaMAy8diCCBAvH4F6gUQ34qqV20rbi9eevEmvi8vAxuYx/aq0wD7d8OmvX5Bt
 PBaDHBHInxCKBdRe9LP5pub7rKtU/9j2nnNBI8sJn9eGqxC/S4MAvkiloF3BcTswn5eqhuoUoU/
 dsPaU2khURHbpYrPP0g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 12/2/26 9:30 AM, Konrad Dybcio wrote:
> On 12/1/26 1:47 PM, Srinivas Kandagatla wrote:
>> From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
>>
>> Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
>> ports and the WSA macro VI capture DAIs to the WSA Playback link, for
>> speaker protection. The speakers now expose two DAIs, so give them a
>> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
>>
>> The playback-side WSA SPKR codec DAIs sit next to the speaker-
>> protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
>> buses on the same WSA Playback link. One MM1 playback open brings up
>> both chains via the machine driver's multi_direction_codecs flag; the
>> SP<->SP_VI control link in the topology handles the DSP-side pairing.
>>
>> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
>> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> ---
>>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
>>  1 file changed, 13 insertions(+), 7 deletions(-)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> index 58158b51fe29..93bee2a97e54 100644
>> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> @@ -257,10 +257,16 @@ cpu {
>>  			};
>>  
>>  			codec {
>> -				sound-dai = <&left_woofer>, <&left_tweeter>,
>> +				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,
> 
> I think we could use some bindings for this, perhaps 0=AUDIO_DATA
> and 1=VI_FEEDBACK? (the names are very tentative)

Good idea. But I dont want to put the series at risk for delay. I will
keep it as it for now. We could always get back to this enhancement.

--srini
> 
> Konrad

