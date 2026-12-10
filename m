Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920384;
	b=S1qp9Z6b2uff3IjjRWT/OKNQx+JxBxcHZuXY16M+YUMJIQIuaJnIkkLxWt4ZkheHQiUY
	 6rNHvwzSPOuA+zkT9TxljltxFaFIJEY2aS1X5XvL769pQCW0cX6BW3P5rkqHmDdI6HhET
	 dj9eXtPjgvvhPkj2HafPq8U7RPngSLqBYax81/WKl+/McMWQOAD9aRdFry9t8vM57sN7l
	 QgC/C7zhQ52KMJikIO+xZRzbLurZ3TZdz4wo9PEoYn6ZoEKHegjU0T5ZY8zWcyhnNfjq/
	 7OdXMZkFUhgF+prV0vagvdfq1AqZzqZiX+6Kw7Ehm08O3ZuKxou1RkGh9r+ClGZcXgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=42Len/g4EPvy/AATwF5XKW/OuRQHby/+JeVysenXiJY=;
	b=ymzSITsl1Ct27zm2lPBm5QXi0eTL3X7y4iRNbh8OLJmS7TgOF+BN8lEV+s8O5LDX8d27
	 lXxpxoFkqetygiEb+6J41hIpljh2VuXp86XseA4CT5OW8An8oiUAFp9S9K5HGUqgf/EXd
	 SeEMddB6UK4+ovuRi+7g8FCRQAv+JGevD0SQz3g8H7Ja0I4zPoLM7yJWqYKiNZQP1YCC+
	 mfXO4ps1eE5auWqT/pe8BeAnGn897JznM28nEBqrSbmGKCXhaS0rbGI1GdRsYhuHmc4hw
	 /lkCQ06lzjwwFz2D7RYID6+hNZ8fJiOiipjzcsGkcjI7jz5WZNbcZLMndeoNNIbTyNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dxCHCpS5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I22rPNPy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4158606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4158606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dxCHCpS5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I22rPNPy
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD1qY23900677
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:33:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	42Len/g4EPvy/AATwF5XKW/OuRQHby/+JeVysenXiJY=; b=dxCHCpS5D1MjeV5y
	Y6hOS1xJ+jkiqSRYCNY+OA9b2ZhyxROygXpctW0JZ8F185i8ApANXjJE2oiVTZF+
	wAfa7lrAKGnr25/xe0/UnAH8QWxSrQcY0Tzy7gIOpyrfNQN5JW/FI9XqKasb2nA/
	091bvDYZqWsxHIlX9Am4uZhm5z0t7j1+FFNBP8411tgggWdaEOYqVQoFbJbR3pOf
	JeMa3vVY6fr/YEBVGqhA3gCGYGwb83hdJa2nwdCd4gT7S9NF7DL3AUl/lDmtjfF/
	chPUjqz9k8azqvlz2/JzUxG/KJ/xXofhY6tNabdFDmLfqsjcCjE4wxX7T81jG6Qx
	NSMJyg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjjb34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:33:02 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f04d6b4736so154671e0c.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:33:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796920382; x=1797525182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=42Len/g4EPvy/AATwF5XKW/OuRQHby/+JeVysenXiJY=;
        b=I22rPNPybQgamJh2mKXNXujGGnPXpThuSAo1WrGio4FT7dQcCGPQOix9NfxTAljYIa
         luqqPpkvbOf5JvGb8b+CuwrYripdkrvVJ6C7X3iJf0k1ZIr2c9tgKqffc6NvvH8+P6lV
         JleZsi17IPBJPMNhlUkc/fa3CCOP5aRhh9+qThgKOTvtpFnqRe29TpFAvNmL2HBTqg6R
         bRSdaXJeHwj3YvmWPkhT0kr0LGApVXg8sSe7KP5Kupqo5FnBJ5wePiBSp4dlHcUidT3s
         U7K+cyEzNLWCkwL14S6cowLBHgV16y2yaPGIqwIS6C7v9YqMIa3OdiQZegsqtn4OYNnE
         U13Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920382; x=1797525182;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=42Len/g4EPvy/AATwF5XKW/OuRQHby/+JeVysenXiJY=;
        b=c/DrhDVqZKHcX0ie/qnGs+z6gUW1E5+99kIr/vh/RaeHJ+CGGjq+58OFOQZPTGA2ls
         x8nS5I5snzNceRpVZXXPz/kiLmASkpb8KdFUSCzdbh6CWgFy9eCArBFkk9LcdSoqcsPz
         GBzuWGSw2IndxNn+m7Y1M9uEGD2gnOEmcEvy6xS+PUnjghdXypVsWUoddF2Ew/XDOPW/
         O3i/Fm4S2s5OmWJ0DkZLu0Shwr36ZVxXlpZvmCKNodtMjQY+k981LOo/Va0jQ48RwmpN
         tjAgEJj39096PHLoDGVGmHGVxqpGkFTB5OP7dhIJ6XXPSRZZuGpKaLfc0GGo/LYlWcH2
         9oEA==
X-Forwarded-Encrypted: i=1; AL+hErGOyFIWsFEycOaDA7YRi/xih7/lUWX18IqhbeiNZl9iFN+dJypaGVQ/IKRsADOPcY8Go1vg31BwnbJA@vger.kernel.org
X-Gm-Message-State: AB4q+uHhouyLxqwXsD9DUEIoRX81Kji+J2KYutn6lhFMVezc9Skktu+E
	cw9BXZdXbCMFH0xkuEhLZ9YKIUHFRQXjgWTEAoFtX+yQYnm2Pt61zr0IbmnaoEMdG+/Z1Tp47o+
	4zOYR4++eko27EDsr4+WF63dslvzueECBq+1l/Tnez5amWWb2R8wlXhqGGm1UCHQn
X-Gm-Gg: AZFdTZf/cRmzeNg66L5zQhiippesL4kaYPbwCaOg7QytKaZnHFu9/wgzlqFsAXG6iWp
	devITDp2GSniss1j68XSwrEm9N1U5sUMAzEEUqt9jsVLmAofDEupffoeXsi23mO6wHFqA0btm0J
	BNtIN7sTWhteFAfHnS/tDGVOrvhGh+A4mt3SOQVO52OMYQSBLwx3rxGccI1/OKbLHHOGxvxpc3W
	gdc1BpvHLOaJAzoIJ+HEFdYf1GYz6ug8HVmdEDsDbgtFBX9/aGOmijkjmO58Zvee7A6BSjTsw1x
	2aa1aAz2bak/XxCUIGYXMQdIAfMdZeICXdjyefIGQGSoENa7B9JFgZgMd1c0QczpqSF58O0AAwz
	bVWpeM6GclOSBY9t5Hm4pUN8YGjblaGY5lEhP5vvsduaE134woEx4N02+LRiaXXsKmb7ZmQI=
X-Received: by 2002:a67:f5c5:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7db4fd14f8emr3770101137.0.1796920381764;
        Thu, 10 Dec 2026 08:33:01 -0800 (PST)
X-Received: by 2002:a67:f5c5:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7db4fd14f8emr3770041137.0.1796920381038;
        Thu, 10 Dec 2026 08:33:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046a9d3sm5674a12.15.2026.12.10.08.32.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 08:32:59 -0800 (PST)
Message-ID: <5c997b78-d50a-4452-856c-ec232f2a9d92@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:32:56 +0100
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
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom: Add Xiaomi Mi 8 family
 compatibles
To: David Heidelberg <david@ixit.cz>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20260915-dipper-v2-0-cbade54919ee@ixit.cz>
 <20260915-dipper-v2-1-cbade54919ee@ixit.cz>
 <20260917-heavenly-weasel-of-criticism-1add6b@quoll>
 <b324f0b8-0875-457f-936c-89b858d082fa@ixit.cz>
 <0fd3e0a5-33f7-4bc6-9146-dcaf035c3ef5@kernel.org>
 <222ff97d-2c06-4c84-8234-8495602abbcf@ixit.cz>
 <59ee0ea9-64ce-4cd5-8fc6-83557aaeaba2@oss.qualcomm.com>
 <e5349413-8d9e-4675-8932-d874937c1e53@ixit.cz>
 <cddfdf41-0590-48d6-b424-6e978b03e6da@oss.qualcomm.com>
 <f6207128-6cfe-464d-a2d5-5af42ad24e3f@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <f6207128-6cfe-464d-a2d5-5af42ad24e3f@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: C5lRZH_Qc9TmNWhJLR5BMHcFXYk9K097
X-Proofpoint-ORIG-GUID: C5lRZH_Qc9TmNWhJLR5BMHcFXYk9K097
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX4/XH7Og9Jr6V
 SJYLhEiclpI4xqpqRYTx6S64PrN+SSuFWFMpX3ZedfAtg96L3cIAqj4sF8MQA+nML9E3MqWrN4/
 DENpJ4Iq70LIUiLdG0fjkg+99rrBg1o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX9j6UaseezeGL
 Qvgw2YtPKslek+SzFwWS8M7HhUMCKIHL1EMEvbyypaeyLyQq7FFNurUEF6/4dsiUKahC4IAXD4w
 JKzCmvyPv6r5NfHPW1OK3cglRDTEYkoeCFHR/Ok5kRp+/h8u/F+QVDjXJr18e6D303Q+8HiCwAr
 UoNs3rmnDOfU+i0NQL48xnEgCzXaG7telg6gRFXwV8Sydkb+UDanuhR8WF2k9CxU+jcKQyUU73z
 R+KwhNYGFzA8GBdGx5/XsRHr82ba8h8ua/yqtOSNTWNBGD0XfmFOOyFrrCXJl13iLFynkhVLDhS
 jq/P69UUrk29IGgJrw6uM3Eakg8LOK0rEeHVWbQJW/Z7S6ZSEOd9ZaDqTnzgudSdo6cYbg5uhUy
 6SP4/hAgthz8Z90OEzgZ7aqvFt8AMq3tZvcjiNpoTWFQv3MPk/qsUlXzcZ4QQeYeZUtXUfaSyi4
 SQdPHtEiII+QKNneSXg==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1ad43e cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=A79u8XSGfmBFf3qZagAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

On 12/10/26 5:07 PM, David Heidelberg wrote:
> On 10/12/2026 16:37, Konrad Dybcio wrote:
>> On 12/9/26 10:53 PM, David Heidelberg wrote:
>>> On 09/12/2026 15:13, Konrad Dybcio wrote:
>>>> On 11/25/26 8:38 PM, David Heidelberg wrote:
>>>>> On 18/09/2026 10:40, Krzysztof Kozlowski wrote:
>>>>>> On 17/09/2026 12:25, David Heidelberg wrote:
>>>>
>>>> [...]
>>>>
>>>>> The change would be such as:
>>>>>
>>>>>          - description: Xiaomi Mi 8 family
>>>>>            items:
>>>>>              - enum:
>>>>>                  - xiaomi,dipper
>>>>>                  - xiaomi,equuleus
>>>>>                  - xiaomi,ursa
>>>>> -          - const: xiaomi,dipper-common
>>>>> +          - const: xiaomi,mi8-family
>>>>>              - const: qcom,sdm845
>>>>>
>>>>>
>>>>> The files like (because the dipper doesn't imply shared base):
>>>>>
>>>>> -#include "sdm845-xiaomi-dipper-common.dtsi"
>>>>> +#include "sdm845-xiaomi-mi8-common.dtsi"
>>>>>
>>>>> firmwares would be:
>>>>>
>>>>> -       firmware-name = "qcom/sdm845/Xiaomi/dipper/ipa_fws.mbn";
>>>>> +       firmware-name = "qcom/sdm845/Xiaomi/mi8/ipa_fws.mbn";
>>>>>
>>>>> but for specific devices inside dipper/equuleus/ursa.
>>>>>
>>>>> Would be that reasonable from your POV?
>>>>
>>>> Why do you need to show this lineage in the compatible string in
>>>> the first place?
>>>
>>> Heya,
>>>
>>> I would say for userspace, e.g. mostly the middle name (e.g. xiaomi,mi8-family) is here to relief userspace from listing 3 codenames for almost identical phones (maybe some fancy fine-tuning of haptics, firmwares interaction etc.)
>>
>> But one of them has a 3D IR camera, and others don't
>>
>> What if one of them has a different fancy-tune of haptics, firmware
>> interaction etc.?
> 
> Not saying impossible, it depends I guess. I'm fine with adding the middle compatible only when explicitly needed for something.
> 
>>
>> I think it's a pointless exercise to be frank
>>
>>> The facts:
>>> 1. all sdm845 using Android codenames (thus introduce one or two different doesn't make that much sense IMHO)
>>> 2. I would prefer product market names (thou maybe for new generations of devices? but only when it will be enforced for the majority of devices)
>>
>> I think codenames make more sense for the individual devices. As
>> stated above, I also think that the family codename is an
>> attractively-looking tech debt
>>
>> i.e. I would just expect:
>>
>> - enum:
>>      - xiaomi,dipper
>>      - xiaomi,equuleus
>>      - xiaomi,ursa
>> - const: qcom,sdm845
> 
> I'm fine with that.
> 
> So I would propose the main (shared) firmware folder would be Xiaomi/dipper in that case as usual? I guess people would expect it's going to be.

Might be. But do check if the MBNs are actually identical. If
some but not all match, you can create unique subdirs and add
symlinks to the binaries themselves

Konrad
