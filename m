Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961509;
	b=1RG1rMjowyUX9h01fhNRMqCoXHQrMaX+YM61E8Kgjn6HLW9ce3PLjgdtEiuWuYFxSDko
	 Sq8mtOPDURXv4v8dHVu7jB8DFjx1Zkk2r3UQDWqNmi6JUcznhEjP3TuNTArF85u+P1Jll
	 IVcI5g+ptuZ3sixkEMKXEhOqmNQpqloEdSToLydKus9g6+aKq4cqDRLjl19z1uhoYypy4
	 gJploqNMxf57CeqGkj0Tgg6jX7GhE4rqBZLTVew3XmWGlEOBQJ7k/CpNImkdmXIbZJhSZ
	 aE98/tJIxKgA9U/IPiY8vHKESSOCEyuzysE52vaFH5xO4t10a0MhA0x1h/K/nu8uMrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OhHe5COgIyAY7nowvSI9FVkd35CjMVHfjoIOCuY/MGI=;
	b=NGrfplGXN/r8vW44vBbpDHU62ICvFWc0dEFk3AE0hlYc9zgatizEA2aHlW1SftAEHLE/
	 g+sB6wDcG/a0NqzEBQgUyMPmBfjjppSoPXof2OTuxne0yY7E4PYxx3TPL55kXsi8VmmyM
	 OoWdgw9esbF3JRuduzuwTJBR8izQSyMpDRtyYjD3wVECXPoWxVH5hADakQcHn33ofnKFc
	 Jy47L6JTQhlh8Ggk4XRlo7GgGrTaDMVShF9wEELAeQgHcfEE9vxR/mlkA46SaCKkK6mBZ
	 t0eZgPyvjBGvXw3gi/gQURYDCBrckf4VrM877mH3PGGg2zKWZy5lx8YlQilT/WyGeAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ipuJaTnf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HZKOPz4c;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18146606A325
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 14:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18146606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ipuJaTnf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HZKOPz4c
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATAMNf33314769
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 14:11:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OhHe5COgIyAY7nowvSI9FVkd35CjMVHfjoIOCuY/MGI=; b=ipuJaTnficII7u1i
	bE8S6SvKQxwlnHprH0SG/ogIblvl905n3X4OV5SvguBv1pVGu5mfhUWDGS5YqePZ
	CeV7Vvd2wGOWvsl8MEVllLIXpkcPyIR7GllZzQ0f4Rnx41FSshl+vmkhGiq4zPRa
	ChYzCWUGttK19tayMvUQcuRNOL+ssG523jm+HgvB+NiytHuUwKZQSpKiPTLUp2Mv
	XIW371ZXqH0Di0YRFNAy/uudV3kwN8X7GLADkQZQkoIk815ydU5mdD3M7c0S19QX
	hmJsDfJYQ5t1h/Ny1WlNwsDG5KKALRiMVjRs36k84QQdp36kyn7nuLuYItde95jd
	KSPUnw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7p9gk6g7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 14:11:46 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso14881416eec.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 06:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795961506; x=1796566306; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OhHe5COgIyAY7nowvSI9FVkd35CjMVHfjoIOCuY/MGI=;
        b=HZKOPz4cP2Z8jY0KAhsvzm93P6rj1VOJ33O2b8rhfOTa9QZXP7xyPhBFxfi9P1y8sA
         rYgQ27ywKW07p3lmdCCuCkfVai3NKFVlQ9LITDOyg3FyV+afDJt6QT/h1Kfgi3DWuM4s
         UofkTYf1PAa3nwHuDKQ6MkGO8a9IkztlgUW3a3m/BzYl4PUnSr9cHO6uWs9x7Ue/4jCq
         yD8DfGu6mFHfvR6p36qgn56h/5k86HuyaVAwb07wZ5eZUs9f4+c/2vftzn1jv5OfwxYu
         eBQ7bOnrIvo4EV2JS60+Y6tweyOJHLBY6PPcKby/1X/V8St8uzZhmf/YtT9pI9e2qAPw
         zW3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795961506; x=1796566306;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OhHe5COgIyAY7nowvSI9FVkd35CjMVHfjoIOCuY/MGI=;
        b=LQs8IfXvpZcNMqU2bigdAXMCajbpBKuUDVpVDKpV+vZw2fB0EaK8lQc4kGAApGqk8a
         pfhWqp+8YEabETs2CSFUc8Sg7BFkZP+LnxqVyz/h1ipmSeCD8weo4OOnnSFQf5Ev+BpK
         I6Gj5Wy49LPzd27gO5cseVO+xJoXk0CRhaw5h6PbXQ5N4AGyXF/IfTgUkYhnKkMyrMTk
         P9z2tGosNXxSB46kJVrXw6YyNHMHVUeQxyOx4ZH6eA5hE2JGKZ5mO9NnLPyVzgWiZovM
         Wd6nNbVWiF+idgNFHZy071ZJFvpXJF/In4adDTOjLYSg6JXh7rD3I6R7lTwOKSwJOJcr
         7VeA==
X-Forwarded-Encrypted: i=1; AL+hErGG6Nyl7MZZHyPWcL4ijlKJEPs4CP9jKebR5ZWk4/P3dI9h/NyxZ/h1jmjSPmM0FGHlLAKVW39LaVH9@vger.kernel.org
X-Gm-Message-State: APuU4Z8X6FUvNLIrKUVoJi09IzdHbW6jnurXundf0dyymyYMiHkPivEV
	97cMyO1KCNJ1s2OUz3cnRns2h412Y6cIeUD/xogIiPZ4ahdv+vr3XC2j5YEzI1ubRXRomWyyaEP
	ap53bYK5iGckmFc+zrPIsp6AIhz7pv9B59es/cJNkLT21LDJpJ9KAbqGe1mO8Z2GJ
X-Gm-Gg: AZFdTZc54nS2cMnfWy48YgFxNugQ+r4EwwZK7fZr5Mg+M4HMhb+VouDlSuLA6YA7WwD
	AqyYpvNLkuqD2lAMxcKBK6b23gVHg9GF21mFSpO1DASe7kyqCSf0sUE23zern7m85g5JGL6le01
	sJhRrRrIjmU8OKCQKglifAXTJkKVx2vXmjA5rAillGYe/3pk0ypexlTDbMBUg7QJmXHtFKZiYV9
	tmmeh3bnzNYRTwtea8usvHGeWKlAF68PqKXYxejcj/lTL0+iTmiBCFFydhRqxL+kGaRCPNcGFFa
	Wt5LE0WzBuspJWHOV617grwZwDBokxmpnHz5FvCtTwB6WtihEIa4j/cDBoz8Z3Fueg1uyFO5APo
	MP+TEIFfr3YAHxXMvxmaZ7EQcg8dATJP4XJo6nM/S8Kn3CA/34J6U4EjCTr5UZJ9MFX8ghJO7NJ
	/OVMgqh6kn
X-Received: by 2002:a05:7022:1708:b0:1b2:3742:828e with SMTP id a92af1059eb24-1b5567b21c1mr27335926c88.3.1795961505851;
        Sun, 29 Nov 2026 06:11:45 -0800 (PST)
X-Received: by 2002:a05:7022:1708:b0:1b2:3742:828e with SMTP id a92af1059eb24-1b5567b21c1mr27335893c88.3.1795961505286;
        Sun, 29 Nov 2026 06:11:45 -0800 (PST)
Received: from [192.168.1.102] ([157.48.135.242])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm86111070c88.5.2026.11.29.06.11.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 06:11:44 -0800 (PST)
Message-ID: <e55c49d8-3de9-459c-a774-3aefbcbdd4ee@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 19:41:35 +0530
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
Subject: Re: [PATCH v2 1/7] dt-bindings: iio: adc: Add "qcom,adc5-gen4"
 property for ADC channels
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Priyansh Jain <priyansh.jain@oss.qualcomm.com>
References: <20261120-pmic5_gen4_adc-v2-0-94d0e1fd6847@oss.qualcomm.com>
 <20261120-pmic5_gen4_adc-v2-1-94d0e1fd6847@oss.qualcomm.com>
 <20261121202713.15008e5c@jic23-hlaptop>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <20261121202713.15008e5c@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BuYIUoX5 c=1 sm=1 tr=0 ts=6b0c32a2 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=nc1psVOndk8T/X+6wm4l9g==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=SQlus4bTuwTGnp4YfWIA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfX9Tl2RQwWFP5+
 SLD7poc520O2Q+VN780UJNrIqMg3wiP3y1AHO1x01AhIXyM9ygYukgKJWBvohrH2MKNIXX0KW1L
 JvU/NqeAodNOEmvradAQzivzymdJbEY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfX+OkilU+CTD8R
 SHMJ+qPRLg1DlpK08RY1MUFGKHcAdOA9GRH4mdo+BdVWOWOu8fHlGz5lL9f5Va2VZ03PbdVhkib
 P3CaBjtKza+xN6eSApJZ9jRV70bhxoigX9hVnr3g0+toBoGAwLTdmIQIIoH+DChc82qHkuJms11
 zNE2VO89DSv1bJ9yEU9Mb2jaTIGTh18vCTnj4IIf5I1MvWpHWuui9aaR5p9HtGLM1ViI3FxzIpo
 FeSmhY2d+vriUg5lEIZU2B6vo4IngZyDqe9IYgZWI580XfSs5/FaI++dhuOd2sGaDbroLJNk+VG
 X8jkaKRafZCh3hhOqC4GSsHeTIgEqWlstzYWw1ETT9THa+wPeiC4cWTkSWQkXIdrAZtrc8Qcz4Q
 IJWP7UloS2m2/ZdJF9WVeobA7xR5scoy3F98hG0wc/rQIXuNO3d0DNXE925Lq+9w6VUFZpO1zaH
 taiCZ9yHF+OTj6YEqsQ==
X-Proofpoint-ORIG-GUID: 11VJ2G3sZFUzJhcNVi6LLoqSfy8BMYwG
X-Proofpoint-GUID: 11VJ2G3sZFUzJhcNVi6LLoqSfy8BMYwG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290056

Hi Jonathan,

On 11/22/2026 1:57 AM, Jonathan Cameron wrote:
> On Fri, 20 Nov 2026 14:49:41 +0530
> Jishnu Prakash <jishnu.prakash@oss.qualcomm.com> wrote:
> 
>> PMIC5 Gen4 ADC is similar to PMIC5 Gen3 ADC, with several changes made for
>> improved performance, mostly at the hardware level. The main differences
>> are increased ratiometric conversion resolution (from 14 bits to 16 bits)
>> and increased bit field width for PMIC SID (to allow communication with an
>> increased number of PMICs, supported on latest SoCs).
>>
>> In the Gen3 ADC topology, the ADC peripheral on the master PMIC
>> communicates with ADCs on other PMICs. It is possible that some of these
>> other PMICs have ADCs of a different generation and may need to be handled
>> differently (for example, on SM8750, PMK8550 is the master PMIC with Gen3
>> ADC peripheral and it communicates with PMIH0108, which has Gen4 ADC).
>> Add the "qcom,adc5-gen4" ADC channel property to indicate that a channel
>> is of type Gen4 ADC.
>>
>> Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> Hi Jishnu,
> 
> 
> Minor thing.  Other than one long line, this binding currently keeps to 80
> chars. Hence the new stuff here looks a little out of place.
> 

Yes, I'll fix the line lengths to 80 chars in the next version.

> One small additional comment below.
>> ---
>>  .../devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml          | 8 ++++++++
>>  1 file changed, 8 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
>> index 149f4af8f4b8..065b82c41e86 100644
>> --- a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
>> +++ b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
>> @@ -83,6 +83,14 @@ patternProperties:
>>            This property indicates ADC_TM monitoring is done on this channel.
>>          type: boolean
>>  
>> +      qcom,adc5-gen4:
>> +        description:
>> +          Indicates channel is of type ADC5 Gen4. This may be needed in cases where the
> 
> The 'may' seems confusing as implies there is an alternative.
> 
> "This is needed in cases where the..." or
> "This is needed when the..."
> 
>> +          master PMIC has an ADC peripheral of type Gen3, but some of the other PMICs it
> Is it too loose to refer to a "GEN3 ADC peripheral" ?
> I'm just thinking the text would read better that way.

I'll make both these changes in the next version, and similar changes for
the other documentation patch too as you said there.

Thanks,
Jishnu

> 
>> +          communicates with have ADC peripherals of type Gen4, so channels of those PMICs
>> +          need to be marked as Gen4 to ensure their conversions are handled correctly.
>> +        type: boolean
>> +
>>  required:
>>    - compatible
>>    - reg
>>
> 

