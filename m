Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455005;
	b=AU13dRkLNAQzKVY2nX7Fw6TcUYJ/8CdSwkJvbDyHIsRoE84JlzrQlfUTV5EQhxKjnalY
	 xvqDmam3BStR8RRQvhbQEZCRkeNyUSztWVSpLLxSS4OnNJ5SqCmi7+8IN4SupC2NfVRq+
	 ZVbSkmczk4Mx86b71xgp4Y9qd/rpOhakzLf+tHguEPY9tSYzI6tFXhVeOVaZw9E0si0k3
	 HEmQj7cl1kVbrnOUl6rYowSrkGCYbX43wA84Ks67JguRXN8B3W1O55k8fbelv5SfUMYVS
	 L49n8Wuyj9kvY18Qtd9XMApYUve2Cgsq/9wGmw0A8XHoTmq6abJdN9te/ykgXO9bUVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Or4jFxsJBmAYSbtkud+ZMYrucANn3NRxRvj+QkydKJg=;
	b=aWYwHxz4qWwwcVV5jkU5Jeigro97vT+Jx1pZZ+nk1w7I0rEqmc8TLP2Kkexy3Ew2mD2m
	 yyOsD/WYb1SQmJhTJYkuzyBb9qTEJ91B/nONNwK3ub/cCfHw3egOYw/V4cuGmxsHhq8ko
	 z/yHyhw/CdBo4z6jrkeSrGJ8O58Leaq/7b78FrOGuldRwdWWL97c29mkLA0pRCExxS/M0
	 XvS28pY1fYHNov66+Fpwa2z1Il0m1LOPpGuoOdgdVveo/2OABKVV55g/OcSTJTdalAExL
	 AUMwaBtCBmPX+zUpHNWTFyYZDmF2oJtDcsf3zHipcrPAnyfPSv1vgf0Ce1UoS9bB/Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K9TMOqkF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CoILMKze;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7701B606A682
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7701B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K9TMOqkF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CoILMKze
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSAGeuX3819799
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:50:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Or4jFxsJBmAYSbtkud+ZMYrucANn3NRxRvj+QkydKJg=; b=K9TMOqkFbKNRHNUg
	dX17pEkKo411rZf4sxBHsPc+x1dmPaWE3CK5AjYcyMl5GZwMaIHmyMq2OkBtIkrL
	68Z4ZjqRwaXeGPTpjqvMgpPXGyvU+5OzpoExSUuU4Fys52syOWrM7AC2yOXQthUd
	zbNFWPUrmUkN+d8jdmiKtro5b6Af5El/8ZgueTvf/ImHB2qGmaINEPEcYIvkSR5X
	L4oTnoe97/MHE6vHlGwjClmXyl+OtwNCqaKPaYyy0DdhCCyJo3b1LLc1OBb7eb90
	HAKKrSfkniaFMa4JBv3sdg+YngoHDhuv3yXFcIcfEtlmYvd1WXcFT6pj4nrcARYc
	iHqfAQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4junver2hk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:50:03 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7c862f4e7so20304915ad.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 02:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798455003; x=1799059803; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Or4jFxsJBmAYSbtkud+ZMYrucANn3NRxRvj+QkydKJg=;
        b=CoILMKzeLcw7HtkGZRVivMoJies1xzqSeNGDDYT8DRWyw+5amZsjFWo/eaYfo9Kyzv
         1MqKVlDcvZpIi79SzBxt6LPluyEiLhwq0j3t1ByUs0JhN/L65aCrIDj8qYIoTbidRicx
         BOTZ4cVrwxHPwVAMV30wKeq6R2LuzNZ7AjrMeE2kxIlbTB33Uw4dhRsKPLd4/Nzi/VdQ
         c9myRr9UGzKKwQm6cxF+7uJgZiRU2wMv4JLynkKg4/Ybu2UM/D5/zZuE4+6Jtk3jRxuz
         SY2MQp/iDabA0CgspXiDNxFJoIHzvzdBJGLlL1iukAGb3dV94qoh17UE6KllIEQcE+it
         NhSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455003; x=1799059803;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Or4jFxsJBmAYSbtkud+ZMYrucANn3NRxRvj+QkydKJg=;
        b=sY7gLUl48jzNqHD+VLg47IQdpBQR+WjgS/E/Tg58Nm3W14mZYGzwb23mzGsGpEQa+g
         wtNfZ6kCJTzCjdD2oUg+agkXaI+xWi41+HihOwgyjgAFcy/0LB7y37L8dKCX5tmHMkR9
         Vv0bUxTmuOc2F+s9RKQEJSGEG2Qx5lNBmHWVYKjBEjY4yXy54KMEbJLFFjYRwyz85lEm
         /6qxX2LQUjBLJ68a0mOpk3MpuWF6YZZQLrzrdcIb4NAn13kO/AmuDbzUL/8fDh8Qwr0F
         GWCUdU/0VE7l9EPDJ0d+rcP+BCG9otDf3EuxagnHj+3ENIJ/ofAp0WddMN4OpJr67mlh
         qS6w==
X-Forwarded-Encrypted: i=1; AL+hErGQbVHuDByDf5FR+Uygx3m+sFft2bfGNqZVQZwxYbmv+pGTgW5zOYEruMAEIE8N3M6nyIGCOo9mouJr@vger.kernel.org
X-Gm-Message-State: AB4q+uE2VBNeJeJrak6oUHx46iLjo5PNAr+/MGaiMhjQTOU69K09h7mc
	JDqrE5JyEvI1aNgk5HgjqNTiXKyfru7dB5NlbaG/h6qR3sOQZp53Wy3/aSiAZPjj7tkH4ZU2qrR
	BrOgjI0EntplNZm+gvGfZz9TFuw/+bwnTbF+na132kYhg0u6uanrcyl8oFOadHk8G
X-Gm-Gg: AZFdTZcdaILWrS+bdl8bFLuk99Bf1SC/h6zOr2iWhntNlrz293jWipGv3ogg58luK1n
	WZXNHEqlaqKOUcWVcSZIpINaAwS65JznKQEiDhmqG6ASwnj1caZNjDOvzvSGvIRhWZMCzNmhs0Z
	zRRVtuDUbkcrKEjKEF6eCeYhzwbpDuW3fuNR0ya6M3BTgTBaz7h8svcMr9R3QvApOaKjal6jLKr
	1YzXKziKcdahz/PvdJOzPxQbbGKYjS89A9IoLg+o8BvqbLLvyz83A8mIhzGvKxv/9VgEzonuKU8
	/LzmZv7hQ60Da9ClkvxXt/AReTCa1jnMaeMHMt7N0biMC3V6eUbJPYesF8pHlY/2wBOMICxbojs
	Y4KL3coGrZ0POU/uog5eyKDNHeANH7HYMdwGDijOtL3IYFb2VwB/U5Y0c7orUMq4mbAtuWOu2fC
	M5RopKSds=
X-Received: by 2002:a17:902:cec1:b0:2f7:15f9:39ea with SMTP id d9443c01a7336-2f7722fcd6emr176646365ad.24.1798455002943;
        Mon, 28 Dec 2026 02:50:02 -0800 (PST)
X-Received: by 2002:a17:902:cec1:b0:2f7:15f9:39ea with SMTP id d9443c01a7336-2f7722fcd6emr176646175ad.24.1798455002469;
        Mon, 28 Dec 2026 02:50:02 -0800 (PST)
Received: from [10.219.2.72] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f720de1eb5sm168412895ad.40.2026.12.28.02.49.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 02:50:02 -0800 (PST)
Message-ID: <50ee76f8-76a2-4a5f-898f-438cea2aada1@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:19:57 +0530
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
Subject: Re: [PATCH v2 2/3] pinctrl: qcom: Add qcs615 lpass lpi pinctrl driver
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261117075100.272535-1-karthik.s@oss.qualcomm.com>
 <20261117075100.272535-3-karthik.s@oss.qualcomm.com>
 <46e7b998-ffad-4401-b90b-862b05dd668d@kernel.org>
Content-Language: en-US
From: Karthik S <karthik.s@oss.qualcomm.com>
In-Reply-To: <46e7b998-ffad-4401-b90b-862b05dd668d@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=P42vFSAu c=1 sm=1 tr=0 ts=6b323edb cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=b6kyUEhZgIY0Ic9KEfIA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: jMz-D5DC8bqMCpZhpISiLNwhp3mFEqol
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MSBTYWx0ZWRfX9HIO8/lWhjro
 1c0uqQPk8sbnfcTUXSZzeRbpAcj0XVYMOk+e2TiHdjkWmqYIRBFX3mEJjokCu91XOaeFfFcDloD
 h3FbmP0vkFEtwYTTsnpUbALmHRZI3U1RGr2Jmaota9QA3HKw8LVSwub6s0AgH7GfetyWREViOMz
 SgdC9SgkRSp4t8RV5evprjbte84rVxtlEbOEjGOdSkGKn67+rD/D05cqUUtzR4d1GGyRbl52f/e
 wkVK4zGKsLajTIixREw72fZ25k7maci7jhKPVsdyx4oIYfpLW8nqUayRn04akMB+yAVeUuRZ/d2
 WaKhYNeuU4kgUGYgJE90LCKDt3JIeXQVj992530IcgTFgQ2BXMkhl/q/3uRVow64jDhLSVuYMgH
 jIf2BM9nnH7NZlLDepdXMRiL1O0wnVhQpIBiaSMTjEkAKVqWwU5jL06eWF7m65kOIRqweIo4tA+
 9ztahSrZLk5RFH1kWZA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MSBTYWx0ZWRfX3Kv2lY6I06rn
 TkFcDM7jqJOArfSbcy2SHducXUIY+fv19NvbYo7OHTeNl/hd+67XmLI3wj9poKoNa5GO59gmfko
 fG6Jlu0RVHkpocT33jeP8PIzSbLIgig=
X-Proofpoint-ORIG-GUID: jMz-D5DC8bqMCpZhpISiLNwhp3mFEqol
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 priorityscore=1501
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280041



On 11/17/2026 3:44 PM, Krzysztof Kozlowski wrote:
>> diff --git a/drivers/pinctrl/qcom/Kconfig b/drivers/pinctrl/qcom/Kconfig
>> index 707067b9251f..abe7155f209f 100644
>> --- a/drivers/pinctrl/qcom/Kconfig
>> +++ b/drivers/pinctrl/qcom/Kconfig
>> @@ -72,6 +72,16 @@ config PINCTRL_HAWI_LPASS_LPI
>>   	  (Low Power Island) found on the Qualcomm Technologies Inc Hawi
>>   	  platform.
>>   
>> +config PINCTRL_QCS615_LPASS_LPI
> Why breaking the alphabetical order? It's not really difficult to spot
> the next entry after this one.

Sure, will fix order.

Thanks and regards,
Karthik S
