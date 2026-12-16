Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428608;
	b=0uKAN5OppYyQEEhrGsigNK544EljtjcsWTo9WqBU8T/qarDcPQY2/1TNMdNgjq1glOCE
	 TZsk5tBn5poNXiwDwYxsqbBiyaNp9W3f5Y2guCTNZF7/AXWeGadLMLYl/ja+G0ywprTLC
	 IDvgEOGpIZQleYZjnLEoCCFzBZPIWvm/PPKU3BaJkDZoDJ1Hsz8sOBmwdwLvRSeIYcZFN
	 XuytdBofIG1sL6TLKp1xIS7sLFYsx2vdDeHMG2rb429fzxuWMl25yfR5RtYPB32ALDC+0
	 ms5F1FvSp739s9gMkVyJUhMKG3LgbSvKEpRRGFknaEdMwl1j6K6siLAlw7iMsk+w3vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428608;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JH8Sd2w69AF9QHBfIcIIkVz5QznVI45/teNa1l+OEtM=;
	b=jRjOWi8iLgXHfrnE5/dXs+CTTIcnOHWSB6GfeMBU3HAxuUY6SyNIdKmNiEBjJd4LBVZW
	 Z8IuMVb5lhfht8LF6TLujgDyhTkC2CyN8f3tkGbKCMOLD0W6BtuPYqf7ZAdenzAH9Hb7Z
	 71iqF9k5TlZiXgr439SeO9KZkWEsUYIoqicxXZv0stHGdT7pEUbqzei7Dsn9FhEkHS57Q
	 ZWvw/ZNxd1/CJCG+ejeAUmK9sA9Jz5/krJdX6UWS4Jb017CsbGqNjD1IZx9q+4ZQlRUkT
	 DxM8VRWaMVEZDFqhHKRJPJqmyyCW0qt0YklNIv/OOuEVm6OkIIXmupinRAZqJzBllYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cYCqZxTX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iy1g8PPO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8478F606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8478F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cYCqZxTX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iy1g8PPO
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbgnV900176
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:43:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JH8Sd2w69AF9QHBfIcIIkVz5QznVI45/teNa1l+OEtM=; b=cYCqZxTXG+VngDid
	kYMCZlup5o3quFqSldsqjWEzf93kTh5RmKtrRF2K+dnQ41qFAproEcgIUFO3eGgW
	Pyi3Iygx8RdDqAY8O/FCEnr8wCGBdDWefG+xufTHdq0cO059lccQb81MiwT8Q7A5
	S1aU3T7TEm/5+msSdsUWzgMnacEmax+G69ka4+sJFCju1GL+L8TJqSwhgqD7YzXG
	1ap5WqSXD0FTiWtcXoIxQUT8vnTuwr/0tZZY4FZvwGD89he0+VjuGFfsEpCn/RM5
	IjyWWYTqbujGGlU+kK5Jfo8Qf5ifk4HCPolYvyrCaF89qChq2rymu2a+TPf+1fpJ
	StO07w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1t2qs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:43:26 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9539f7f9fso97712a91.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428605; x=1798033405; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JH8Sd2w69AF9QHBfIcIIkVz5QznVI45/teNa1l+OEtM=;
        b=Iy1g8PPO4RYPHBIYlCu39NJoTZvWogPQIq7fNpQpt/GaWYgYeTf811NE7kJtbkia8j
         cfbeWkVvil4IzzZSxadiCy8uZBPqCLjUzHB5vZ/fd6I6y1WEDcCYrfyYruv0mr2SGOJb
         1btuXtWUD0lebLnvqg8l3wrZfExUEsCr1fCZzlPGEtnUmPFzm3oia9nytXcBDLHAsdJi
         M3veAcQWsNfBlcj/fqcVmYpuw65W/cra1TKpFd2ghZh9XwJZD15jKKH11QMZnShf//F4
         gAaKpeqZNh8JVGqd2eyUFmOEAjFSplMLYazAb9wbJhxg1byGsqkdqHk1cuQDRMMM+R3N
         2lmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428605; x=1798033405;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JH8Sd2w69AF9QHBfIcIIkVz5QznVI45/teNa1l+OEtM=;
        b=qZnjE7cE1iteWTUdMrJyy8jvjTO74GahUIajqSlTIylOcTtN24vGVI1EblS9JLcCeR
         e96T182cfHgoO9VOBKC4AjVU97NGXqvOfvdJwnBpNcdvc0s9KCqJhG+azljX+eNm/ttw
         Uy0dNwa7G7zEJ0Xu8dSA0BrOgLly+6U8XBdFvjyGlSWeDqCXZBuzVJYdJJT4jNpuq5p2
         GX5agt4Q0/BZzBhPiLSWiLzle3Ua9JguZ14xUfJYr2CbfVPJzNPNaNiHjw0P+8p7x+Mf
         5bZCNrUTV7IciKWvVYk1TLmVn0KWzlHpv+LFXkE5Q1P0CDvyx/9RqpR68GpcCceTF4wa
         4hPA==
X-Forwarded-Encrypted: i=1; AL+hErHbqEUQ+Q571SIutvpL+SpnlH14lIGotBKXVoaRvlVLlOCjcEEjjHrz1ftGinBXGbBX2p6UPrknos2S@vger.kernel.org
X-Gm-Message-State: AB4q+uHGndhXqARB/rOCmgupjkdfX14vKYkr+yTGPrOuQp9p4DC/9zi8
	5yAW8YSb4OofeKosHlwCvUEhI0WU0nYc2vOtDYMdbkyJGu95azZGhuXK1jqI3uOEi79OZZHaKpc
	4MVhZaJjuJJH3djZRMEYeEtWx8lQUsfNpoJgmsOpy/dy9pIFgLsRw5AZ44sHwaMVW
X-Gm-Gg: AZFdTZeWN/RtTMJ27RP16bb2dRS7+CXcIwcZR9MhLFTaIZItclWo7YbPiXAyltrLZz2
	QpIDuOLucpZMMYcJBd4NFsT1C82b+gbm+d45aznb0Cw1S50aEOTgrrgBZO5R3L/fNM2WDhEQyZg
	HmwmbuvFK0/tHlzeADV/UBCWjnZ0phcJhWByrwSE93aZQunHSy9C9m1I7ZfkJboYt6k4ZbpHmQK
	EOn/jbZ9/z7ebU0rRNbHUIA/qF2r/dS+jNYeyCkHwj3vAxUUSFE2WTxSylziAMhPhM5FrvA69gV
	6DJo4qTNKiStiW94KtPJ6bPDZxIns+BU66P2UsXLE4YfErjt17NOHINAxAoWBQ7StNYhH40mnFL
	LwCQYbDmmunmQWqG3J38EpYP2HkG96H2XRSw/PSRrrUK8pRHHLzxY53F/mAvTEZ7LWVY8JyJ5/C
	l6ePf/Uw31D9YtNqecZbuQr+FBJPSD2koUGLIq04okpDQBGPVJ7jjwWM198vJl8p57ny1+7oBwF
	lg=
X-Received: by 2002:a17:90b:4acf:b0:3b8:adae:e1d2 with SMTP id 98e67ed59e1d1-3b9461949a2mr4534253a91.4.1797428605216;
        Wed, 16 Dec 2026 05:43:25 -0800 (PST)
X-Received: by 2002:a17:90b:4acf:b0:3b8:adae:e1d2 with SMTP id 98e67ed59e1d1-3b9461949a2mr4534214a91.4.1797428604614;
        Wed, 16 Dec 2026 05:43:24 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aefd74asm2603071a91.4.2026.12.16.05.43.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:43:24 -0800 (PST)
Message-ID: <36b47294-d54a-43c4-9ebe-7177370a1ed7@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:13:19 +0530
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
Subject: Re: [PATCH 3/7] arm64: dts: qcom: Introduce monaco-embedded.dtsi as a
 placeholder
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
 <20261216-monaco-gearvm-dts-v1-3-39a5230075c0@oss.qualcomm.com>
 <c757ac23-1714-4adf-a2b8-ca057308eefc@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <c757ac23-1714-4adf-a2b8-ca057308eefc@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX13Pdotokkp9i
 EBYK8XXdUkQJupcqf7vivGeLGKFhdm8AD/qkYCE4s4G0mUI6qLKl1iPxgp31ZNLsLKTyZecTYjM
 H9gZnAgnTLg0I+EmAtl/jvpNcijZZHQ3ZTqKMFQWExMHrC1NmJoLhA3ZWU0oWXKVsZkmLm8cVre
 GAzlkvqIqGPw2Pb71apk6mTKcxuuX78hUon58ssngGMS2A93EpOrdNJC1LSquLmA22HGpLQ4Vop
 91fnG1xvt5QLC0yRelTpHn2p1lPJC0TIj/a8QaQZeVV4mnLhH4KRf7ZAVtWYNA4wwBYepWOyloI
 UuJkfDr2sqojNYWazvfYx2xNJ9sciYoAaKh22EKyl3yPx0oXKOFDvLivwlaNUdrK3WUBqKGRYfS
 OvvFeKsPy8mNzs+AxDEzyfaWc33WfTj4CQR10XSkyIq5Wo7XdOWx+LZvz4g0TqEPpnpArv+z3Kk
 JkzAJzmvc7z6C62cchw==
X-Proofpoint-ORIG-GUID: 3AMTN4UxzwkW1wFihdX_dYY1nuoPVCuR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX2Cup/ZRUV8wW
 jsV1TZVbFW5DerZX9ji9ha6bNAh4v76hzA2E5f3oHZhrVokxB10EqphK/AERTdUfV/BDifi12Ze
 ohMqMRgJL4s/Vbd2MR45TxBi60WW3Qw=
X-Proofpoint-GUID: 3AMTN4UxzwkW1wFihdX_dYY1nuoPVCuR
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22957e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=XEkVfR-ND3jqPmIZuskA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160054



On 12/16/2026 1:30 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:49, Ninad Naik wrote:
>> Monaco is a Qualcomm SoC family with two variants: the Embedded variant,
>> where platform resources such as clocks, regulators and interconnects are
>> managed by the operating system, and the GearVM variant, where they are
>> managed by a VM acting as SCMI server. The current monaco.dtsi covers the
>> Embedded variant only.
>>
>> Introduce monaco-embedded.dtsi as a placeholder and switch the existing
>> Monaco boards to it. Later changes will move the Embedded variant settings
>> into it, so that monaco.dtsi can be shared with the GearVM variant.
>>
>> No functional change.
>>
>> Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
>> ---
>>  arch/arm64/boot/dts/qcom/monaco-ac-evk.dts     | 2 +-
>>  arch/arm64/boot/dts/qcom/monaco-embedded.dtsi  | 6 ++++++
>>  arch/arm64/boot/dts/qcom/monaco-evk.dts        | 2 +-
>>  arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi | 2 +-
>>  arch/arm64/boot/dts/qcom/qcs8300-ride.dts      | 2 +-
>>  5 files changed, 10 insertions(+), 4 deletions(-)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
>> index 395489c65242..e138b592114f 100644
>> --- a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
>> +++ b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
>> @@ -10,7 +10,7 @@
>>  #include <dt-bindings/sound/qcom,q6afe.h>
>>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>>  
>> -#include "monaco.dtsi"
>> +#include "monaco-embedded.dtsi"
>>  #include "monaco-pmics.dtsi"
>>  
>>  / {
>> diff --git a/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi b/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi
>> new file mode 100644
>> index 000000000000..c2bb55cb9583
>> --- /dev/null
>> +++ b/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi
>> @@ -0,0 +1,6 @@
>> +// SPDX-License-Identifier: BSD-3-Clause
>> +/*
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +
>> +#include "monaco.dtsi"
> 
> This is a pointless include
> 
> 
>> diff --git a/arch/arm64/boot/dts/qcom/monaco-evk.dts b/arch/arm64/boot/dts/qcom/monaco-evk.dts
>> index 539c9c80a808..6906b13213af 100644
>> --- a/arch/arm64/boot/dts/qcom/monaco-evk.dts
>> +++ b/arch/arm64/boot/dts/qcom/monaco-evk.dts
>> @@ -10,7 +10,7 @@
>>  #include <dt-bindings/sound/qcom,q6afe.h>
>>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>>  
>> -#include "monaco.dtsi"
>> +#include "monaco-embedded.dtsi"
> 
> And this is a pointless rename.
> 
Agreed, on its own this commit changes nothing. In v2 I will fold it
into the first commit that moves content into monaco-embedded.dtsi.

The goal of the split is that monaco.dtsi keeps what QCS8300 and
SA7255P share, and monaco-embedded.dtsi takes what Linux manages only
on QCS8300, so that the SA7255P DT can include monaco.dtsi. The same
split was applied for SA8775P/SA8255P with lemans-embedded.dtsi which I
used as a reference.

If you prefer a different structure for QCS8300, please let me know.

Thanks,
Ninad
> 
> Best regards,
> Krzysztof

