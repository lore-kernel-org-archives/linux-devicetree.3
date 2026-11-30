Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028352;
	b=y2ZEmw5f0/AUwfTzeP+pZRYRDqV7St0ZsMRSbA+GCQ7Vxks6b+Z10F3ELzdl7l74FmG1
	 79a1G5SVlDSoPO0SZdi5yy6D7ZU4CC36Ss/SBgznhrJmtZPF5KTm/q6NhAo+bpt0DResf
	 aXEdWCqjDSOTOCUo9Hg1fUVAvOd5L+jbl7mwcksVQHd3/rcfCtP+SRkqs2X8/S020L6YP
	 DUEWFrKmD+YLB8RqTv0WKLMTMw13Qz0MpS+n04MaKnnjFMEF3w5hgJnj9hqWWKM3EsvIM
	 KYNThOkSrL5RcgOxU5aHl7eXMsOMItCSrvu63ruqG+/SSwBfSv9eTRBvasM10TqQ2Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028352;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=whX/D8Fl2I8hmj3AwmS+fbTecIFicF/cpwYbJuMtDvo=;
	b=eDNiYvJ6rMmgSmP8s2re2frH6iqTHCMYLEdksSW6rnALgWpuaBaP/858O8fGFfu7VxKC
	 gMX8rSwg2o9nFzJh6ZMo3xJRU86Bk6dJf/CTNhBB2UdEFKhelnMz9dxF+/iYeW9eRjcJj
	 JruWD0YOjDv1cb21eF0SPUPceos8EtPdZ3WPwWMBTnkN6PhPfWaL9kYa/h4k5O7uo0QAR
	 8xoQCQC5fVqyeGO7xFg6R0oPOWy2U9f2Lxd5cfSjooBOverFBWSZrKRY/qub4tYg0AVi4
	 gwUocBsna9HAM0eW7sE+3KjQ57Bq9WwHHBT3C5PiSSHIza4sZOFvVTbUWqxdWYlK+CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JogoTNMR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MVibf5Gp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B7F4606A339
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B7F4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JogoTNMR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MVibf5Gp
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GdwN1808772
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:45:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	whX/D8Fl2I8hmj3AwmS+fbTecIFicF/cpwYbJuMtDvo=; b=JogoTNMRjcBSSnue
	lYsZEmJ6z89sxUYklY3kVXc4nNoPyVOJpJ3s2C/I/yEeCPFCWD4EFgFA0jgC279H
	87xx6aGP/4teAGyVFmX4TiwB+bQ6WWHQdl+8Vj9kA/peGjwdoyXbH6HRn30dnfLE
	3RpSjvfCwR3jPRWIwgibS3STAtBF0eyY11NRQjb9wWRkanHXnPsgdJERlSqilMw5
	8A7VOk2LZS3eVS7O5J+xEMN22Ow6QfzZ+iaCix9fI55fzVBGkNOX9f7C7UJ4QSPV
	3uVfXVogXrR4bKLwQPccpFrEl037ZlUS1AxLdFXuwMeQUDaEF/zLt+T7Ec/pxa4W
	j4zVsw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u5fjn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:45:47 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b97460a133so7850176b3a.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 00:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028347; x=1796633147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=whX/D8Fl2I8hmj3AwmS+fbTecIFicF/cpwYbJuMtDvo=;
        b=MVibf5GpuWCU+lQMgVMmSPfU9h1TXiQH4eVK/eQReWTWFkyb9zJSRr0sPewsaeHYW6
         B1PNFQKOSHxdo4s7mmP+2bR4KU+36vcR+ndJca4MBB79QNWcgmTOhQfqmUyfTCL20ekF
         tBWmuDdOjLlV5OMaaAvrsj+MYpqgUiQoQ4xIYMCyZIVZ4PrRQrFO4hDvXqjVo/uEZdRa
         S10Qf1sDCCh1faOrG/z8BofJeixMAJ7MuAAH2TwfTflQ5OJIs6Ty64QmLy7b4nIHJI/U
         Qqcv2NClDQ+iYGHtDypfTUJ+5zT7P8/XhQ73os7kOlQY9qaX4TsFQxcXWeCzhgcez69r
         WMww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028347; x=1796633147;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=whX/D8Fl2I8hmj3AwmS+fbTecIFicF/cpwYbJuMtDvo=;
        b=egA2nKAX7tdnaNGDtMKWvoYhcu4wDUMFTMrAHATZfGY+hmW4Cg3GsXG/yw9WuD+DiX
         fUrGqs3TMUDn9hmxI0EgWgNyZdMvLbFMSCUKzy6mUDAppZRONe1NIDmIomQgEKBW76uO
         IjK01a7vugE/FTz9/rjiWUKtHq1kVReZkHG1cF1KVIUb76HxoaPKHD4rvxhSV9LXwxrQ
         rFFlzMFroWMCU6ch9+a2vKKpFga5SkfoXohqrhpULbs0LmXmYfN8RDeSXFt0YPKbXBP1
         rLR9C1wCZ7nRLzlnBFWyFbBCOlXQqwwFEzKeSsf9ofO7IXgG5T8zXWLWaT6WkwcczH2L
         5tiw==
X-Forwarded-Encrypted: i=1; AL+hErFbD4R4lZFN1ZMFyeqK69hRPbrGWt1l2Gdiim6k82IfibCSqAj/8fXxZHMgdI83Mgx3odwaSHsd31kt@vger.kernel.org
X-Gm-Message-State: APuU4Z/HX3yF2gm7sRi9UeoO2V1DVDgNBFkXhGBHM0LbWJ7ILsgsVrWO
	gvBjtT0HR/D9WQxlpm4VE5OXh3WvTzEKVlEYlGDIq7+N/MZ/w8XgTdjDNBpbZk1GS6+nU9xdKkD
	9jjVJWUkv4PgUlRGbIL6zCsTg66VOZcpW40cFhs6W9jOLAzegN02HT7eEXTaoy/6l
X-Gm-Gg: AZFdTZf/eEjdt1RPLhM68LwuyHUlAuWhnljXni4SzLZrrWGKWkbm9p8j/VFVYm3Tmrn
	rpkPS2heD8Q/5iCzkaj7ONGPnz1rjKTmqgzkRxCDo1XEuFKw79oebmw2SvBhaDuKSBlsh1cmFrz
	/Wq/cLZoDsXHCvvHzMNL4DlXIJcx57phu3VQCoYjX/dpJcXZX5QzjgLeIsjsdj8EWv4CVFHnEbN
	wX9hCVsO9FANJRk6xNhzBIFhfMUclsu/pHSiDBLJws0PK9kFBezXMWiK3qCNY6taCvDMDDrNzkh
	TK3MG3rDoYNuN61VkTVxpACsLjQNOAF/ipg+/HhR8k9fldKZKlpvuU5G3OWlb/F6w24rQxwbakR
	YG1g0/diQ7ULVrlytwI8OA/GWiuksY2pIKpTdFbFexA3M4D6GLnLpi4ucfrfSFaAz0k9onLGBCr
	1aubWeGx0=
X-Received: by 2002:a05:6a21:7786:b0:40a:55ea:7fe with SMTP id adf61e73a8af0-40a55ea0da1mr13039764637.35.1796028346614;
        Mon, 30 Nov 2026 00:45:46 -0800 (PST)
X-Received: by 2002:a05:6a21:7786:b0:40a:55ea:7fe with SMTP id adf61e73a8af0-40a55ea0da1mr13039736637.35.1796028346124;
        Mon, 30 Nov 2026 00:45:46 -0800 (PST)
Received: from [10.204.79.28] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea748csm16932017a12.4.2026.11.30.00.45.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:45:45 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <e5ea5e13-2737-4e30-9a95-bbfdf02e9410@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:15:39 +0530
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
Subject: Re: [PATCH v2 1/2] dt-bindings: display: panel: Add Novatek NT37802
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jayant Shekhar <jshekhar@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261109-jshekhar-nt37802-v2-0-a8e9efdcabd7@oss.qualcomm.com>
 <20261109-jshekhar-nt37802-v2-1-a8e9efdcabd7@oss.qualcomm.com>
 <9b05fd08-7bfc-462b-81b8-a560350f4235@kernel.org>
 <c19f662d-8d04-47c9-a458-838e46521f2d@oss.qualcomm.com>
 <6f256993-24e5-457e-bcba-7bad2defc9ee@kernel.org>
 <1e6971ec-41a1-4195-a46c-d267e1ced071@oss.qualcomm.com>
 <e288a359-8d00-49bd-99ac-eacea104f856@kernel.org>
Content-Language: en-US
In-Reply-To: <e288a359-8d00-49bd-99ac-eacea104f856@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfXxOqslsYmE3l5
 K9K6k1l91ZqZbh65qPKdtYXQFJR7ZvaNDfaIDTbzZQUEA427bTZwJgU7zoPHh6uRrOlMrZUccXQ
 V165PwvOqrmv70W5iluvntyQcothf1b0+iddW5H7VDNYXogpYH9PZK8tuoNxEJC07ZrIMNeM8Gf
 2r69kJ5iE/G11yDwfMW7rxvoHoZOsh/ODH3i+S96pvjkULYWspTwofffz7fT/4JcMgkxvrJ2dtn
 Aml1gCcg8QenwsX0Tf0oal+miEUjR8VyDkOJyyEgj9WHPB6b1hJ5eauKk5V7AwdtsLYf6syr8td
 gWeF+facHSxLUiq0AAFQa4j7YmfEQf8XCyXWsze+gLJpYHLPjr+H/CO1qTw9JfPxefGWA76OnIm
 gdouPqxvKRNi1LdkECpkE3ZxOhldL4XWlToAMc6YxKI+8GSh4GbyKa6wyFhXBSB4wePUSERTojM
 nTdI+6MxEInqrpI/fVg==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0d37bb cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=5p1MMOlcA_6k3GXvl18A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX6js0crETgqV4
 mxnUXRX6dpHuJJdCORfsKGQPc9AS+BZdXT7vh0pkD8K6hwNO4hPVrkvBlo8XCcMAY3eES9AMwvl
 HezIeEVqFqTY3viPvKx5A4kdhioH3a4=
X-Proofpoint-GUID: obivzZGYiygqgFQ8JZhDZJQxSUekcSfI
X-Proofpoint-ORIG-GUID: obivzZGYiygqgFQ8JZhDZJQxSUekcSfI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300034


On 29-11-2026 13:53, Krzysztof Kozlowski wrote:
> On 27/11/2026 05:58, Jayant Shekhar wrote:
>> On 13-11-2026 13:19, Krzysztof Kozlowski wrote:
>>> On 12/11/2026 10:37, Jayant Shekhar wrote:
>>>> On 09-11-2026 18:48, Krzysztof Kozlowski wrote:
>>>>> On 09/11/2026 07:27, Jayant Shekhar wrote:
>>>>>> Document the Novatek NT37802 AMOLED DSI command-mode panel.
>>>>>>
>>>>>> Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>>>>>> ---
>>>>>>     .../bindings/display/panel/novatek,nt37801.yaml    | 49 ++++++++++++++++++++--
>>>>>>     1 file changed, 45 insertions(+), 4 deletions(-)
>>>>>>
>>>>>> diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml
>>>>>> index 1b38c1d0af68..be318cc84d52 100644
>>>>>> --- a/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml
>>>>>> +++ b/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml
>>>>>> @@ -4,26 +4,30 @@
>>>>>>     $id: http://devicetree.org/schemas/display/panel/novatek,nt37801.yaml#
>>>>>>     $schema: http://devicetree.org/meta-schemas/core.yaml#
>>>>>>     
>>>>>> -title: Novatek NT37801 AMOLED DSI Panel
>>>>>> +title: Novatek NT37801 and NT37802 AMOLED DSI Panels
>>>>>>     
>>>>>>     maintainers:
>>>>>>       - Krzysztof Kozlowski <krzk@kernel.org>
>>>>>>     
>>>>>>     description:
>>>>>> -  Naming is inconclusive and different sources claim this is either Novatek
>>>>>> -  NT37801 or NT37810 AMOLED DSI Panel.
>>>>>> +  Naming is inconclusive and different sources claim the NT37801 panel is
>>>>>> +  either Novatek NT37801 or NT37810. The NT37802 panel uses the same common
>>>>>> +  DSI interface and regulator supplies, and additionally requires EXVDD.
>>>>> What is EXVDD supply? The example DTS suggests it is something fake.
>>>> Its not fake, it would be something like below:
>>> OK, how is the pin named on NT37802 side?
>>>
>>>>        display_panel_vdd: regulator-display-panel-vdd {
>>>>            compatible = "regulator-fixed";
>>>>            regulator-name = "display-panel-vdd";
>>>>            regulator-min-microvolt = <1100000>;
>>>>            regulator-max-microvolt = <1100000>;
>>>>            startup-delay-us = <233>;
>>>>            gpio = <&pmd8028_e1_gpios 2 GPIO_ACTIVE_HIGH>;
>>>>            enable-active-high;
>>>>            regulator-boot-on;
>>>>            pinctrl-0 = <&sde_disp0_vdd_active>;
>>>>            pinctrl-names = "default";
>>> Looks like something for backlight honestly.
>>
>>    This is a panel power connection, not a backlight supply.
>>
>>    Its purpose is to let the panel use a system-provided DVDD rail.
> VDD is already in the binding, so that's why this looks suspicious.


|EXT_DVDD| selects the source for DVDD. Setting the pin low (|0|) 
enables the internal DVDD regulator (LDO), while setting the pin high 
(|1|) selects an external DVDD supply.

>
> Best regards,
> Krzysztof
