Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892835;
	b=B63nPbXpEXGCaLdjX+z+vOS8Ud4dzGvfSgyLY/VGsjbaMpE3pyuhLD2ETQCUMiTM52zO
	 8rz6pzHlBwJuK9ALzU7MpnMhDErp2V2ECge4z8xZwlRHRf22UYOUCpTIoUjqN/bE1IMZY
	 eVhgl2BW+4+1oTP2iM09NkbCtbp7riBMQYQqd6uDhFNx+2GYrpYSHnsAAl4mIx+UVGt6t
	 94DHXeWzsxy62ubgL/7rctS7cLcpx/ja4GFwyCLU/7tA3utD/4XLlhs1FfXcBnPF7VsnK
	 SgwnTu3vWIWU5RgTlEErOcr+gasd2nXAtgJHMwhd4y5GExJnfmGdrPITyZ2yDciWn8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892835;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2YXw3ZWrSjrBPBwwaJEFaTkvV5JQwVuQA1YLM9CRVNY=;
	b=BbEuWjaUx03AD/HrpvhzHzka9cfcpsMAqBP/z4VE6ul2I7CoY52QmFLO/P63m95L4exI
	 MZuDCOtFP1ZERe2T888VJqbJAAC82+i+YCEmElGQDoCKn3bcey5HSe9mcjOX5BWYCPaw2
	 m55muZKNGs6WJUXZaGY/N9RaR6blGleta713MP7cWxCx3GzH24zrl5B4hm71hTcEul9+q
	 8jT3BqrhRpJBHKAE1g1OBIefzD3JRCm6Qk8RHCUhnWCKXFmoVKTDIPpihMqiX07/ceGuA
	 qA6dx4Ei3lkFLYb0THAHGshJrtMLz73bcBacuJQhAtTiuDCeMplgM3Swy2ZwAIVHMqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="XB37P0//";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GhKPcbzk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C198606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C198606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XB37P0//;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GhKPcbzk
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6wpVH3135973
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:53:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2YXw3ZWrSjrBPBwwaJEFaTkvV5JQwVuQA1YLM9CRVNY=; b=XB37P0//Jaw/KG0c
	CVHRMlImvO3T4BTI50vL4rpYier2bmv+evMlu5vtQr7CvGcUewVkXDfQ+I+U2yv8
	bgtZj80BCsorojx6KYgxRXVsRtSlgiJkMFpgqQXIwdOueUdVsudXF5JVGTpJzz2a
	UiUk15fe+nloz+KlhERXPIFP561C4804NH2RHPxmYF7PwzVghL/ONfhW17nHbs3K
	JBDBm2jiNEdCKl3xLTKm8LK+uaLqILGVonZUSRGR2Ho3PvGdzCQbfaMdfxbQdMQR
	P2NmVmo2/Us7r/3wW90VZ5eCc1INNXipkNYBfUrjRRlisxEVSX0uCGALRbrf6/16
	YO7iGg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb523atu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:53:53 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f400b34631so7239155ad.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 00:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796892833; x=1797497633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2YXw3ZWrSjrBPBwwaJEFaTkvV5JQwVuQA1YLM9CRVNY=;
        b=GhKPcbzktbosQRuTg6uG+wQsE4pq/6OJbP7GE7iQBID+L9fiD+srJmnHaBy2pXv8hE
         ZYAdCu8tI2WRkmMCpfdJEzZl+o7CIn+GWr4jIZQ1cGkk17jSf0/IeleJw7UwCBeFOKGq
         rzZ51+RJnSZ8ZqTSjiZWFuM3foQpW5U+Se8GlQo3/nUzL2JOC2zbYiVM1mgMVu3Hl+ly
         UcaCW06SPTVAcfennkscU3mA1WUdEUQba1khRZUpeXbjkzp+GqdeJ4HrFJFePE7nHrV6
         C1K7V+76FVLkooqWGv2kvTwpy7jQa7UAcJFDZm9OFsvpTfEDQMLmtLPeYqyLJ6UYXgJQ
         PJDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892833; x=1797497633;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2YXw3ZWrSjrBPBwwaJEFaTkvV5JQwVuQA1YLM9CRVNY=;
        b=hA/frYzpGgtRWWuVh+Nvxxzd1uuz5xdjuOk9nIasXtCrOf4NuedhlNPibVjE7er2UJ
         gAiE7Umw+E4D2qf303gwJHpbKhLbDiZquUBV9U8vUXRqv9fAYh3Hnq6lrX58ycVXvk29
         /+gImeGGT6cS3cisWQvm1hoxv2jz4Pd0fg1MOIocE1ZL4fds+WiE/RYQB0cSj+jeSd2W
         PT9ACj8FHkPNdFhzjLh2ARAfshPsFbNojjLi4Gs/ZxMfuCFa59vYDUXRwt7jfTzxQI9z
         JNrmvYhY/vkrHxDfZhoY8k+eoSYxrWspzNodG0/GvMOuixMX6cqCNPgTuB91Lv2WvFRU
         n2cA==
X-Forwarded-Encrypted: i=1; AL+hErFUotIBguu8vNWOIIdSbVaRN12Dyy1EZYigtRE6QsXCBApW94g2UbBrhSuDgq0V7J+CNjRctOpBTZBL@vger.kernel.org
X-Gm-Message-State: AB4q+uFqj55Ufdm2fo//372JOvMWDZ5xRQFpB4X3UXymPnC5bfKDEGoD
	3s+Y3pQuZwFDUhPHflTYET4NKmNZmgR0RkKy/vul9IBYFKFTDhl9MWajPLGRhdqWUFhmTs4ecI6
	wQD+sIsYPc4XpJmMWOPxwcnYymmXdEKmAgBVvym267W5HeYjP0EVkDx9P0dhBiSrw
X-Gm-Gg: AZFdTZf1Qp7OB6EU8AljglgSGvRGez8LgZBXuUAH1vTeypB75Q+m5p2PTKOzdLsp5eP
	U5x+NbLORlUu9ukGaxEjccBLHLK+Yp9uR8fR7Ro2A2UkbYci2aqE20XRx+v/IHNGNJONgFHU20/
	yY7fjStiE3zXX3VL1W0ywcSMG2NBsAUfLPApBSJSbV2XmuIlHPb89RtEQ2cuHuykFdqm5b1/23q
	pzYCXiLQGbD6jkbbJqrCESL2c7wl63CuYbc9gOcaw+uSn5nejuQ0xzEaijKLZkFNkMYz7W6MSKQ
	iOAtyz6rFyAcBpkWkQ8T0MV/ipinYkTJ7MKWbo2OW99QQeH9RleIk6PrVhu2/E6TFP4C4NyM1xW
	286C33RQD90xi+FRQAsonw5W80QtZbEJRtp6WwzZ7sH6yu+5MY3xLjckvA66ZQqhglgtjMF4rtG
	wHu9OENKgoJk9H/Mbl1iB0pVHmVYO6BAF+cqE6VqTuTw==
X-Received: by 2002:a17:90b:2d4f:b0:3ad:ce24:acfa with SMTP id 98e67ed59e1d1-3b86f361d9dmr5765318a91.20.1796892832524;
        Thu, 10 Dec 2026 00:53:52 -0800 (PST)
X-Received: by 2002:a17:90b:2d4f:b0:3ad:ce24:acfa with SMTP id 98e67ed59e1d1-3b86f361d9dmr5765294a91.20.1796892831872;
        Thu, 10 Dec 2026 00:53:51 -0800 (PST)
Received: from [10.133.33.133] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d357d62sm3031210a91.5.2026.12.10.00.53.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:53:51 -0800 (PST)
Message-ID: <a549d812-9a44-47ad-9a8f-f414a3a4d1b3@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:53:47 +0800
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
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom: Add Maili SoC compatible
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261208184155.3615314-1-prasad.kumpatla@oss.qualcomm.com>
 <20261208184155.3615314-2-prasad.kumpatla@oss.qualcomm.com>
 <fe275dc1-0d01-4432-b7a4-1c11a39fa689@oss.qualcomm.com>
 <556023cc-c0d5-44e2-a5c5-bfa1003b3a99@oss.qualcomm.com>
 <f00d6dd4-051b-4845-ade4-af32a3adf1bb@oss.qualcomm.com>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <f00d6dd4-051b-4845-ade4-af32a3adf1bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 684ahVIIiEbnt5TTC0OdSFDBxKec3kGD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNSBTYWx0ZWRfX6+JrQdzViBJZ
 mNJXFQtkA2f3bYzPjGn5K2TnViJJGNXhhB6U3oH1HCbVhPLS5k7yoxLLNE6iUkhpJShOjd4jITv
 KtCe/PdG+RmQ+QWBzmTJzeLnYLgtxHryPaW6+ER3I9xuL0F1p7pyePUD9Ml7VZNk4htYQCcIwze
 Z9GFpeHHOJHE//BbhXshhTQ4fHH2na+X6919aijiPYZORqFzijalJCOnkDHABYnSTSvbythb6yk
 R3OEHLWBI22FY6TXcIg8z/1MzE1KAuYNHwSa9a0FzvVCAgLJsBDZLBGqe1WUVjCQqWbci0L8Kbl
 WxZT/MykKBRLoFgnN1hOCFj4JFYy2F9/NmeCjnpf0jTzZDJ/oSnhaywjdosdJELiqhJBx6yLFjz
 TUv/CxIoLdzFJI5gmtNIVzvVDtZTuOyzOxFgJiU9O4rJCoZiXxlc1jyoa3UzueRkDBTOvV2CI5h
 c5RyB46kgfcSjsa4RwA==
X-Proofpoint-ORIG-GUID: 684ahVIIiEbnt5TTC0OdSFDBxKec3kGD
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a68a1 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=GPnCJ0zwndCE_zAZ45IA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNSBTYWx0ZWRfXzcv5yMc/sHxa
 7nv6kaj1bSVyioVmJiJRIz1wDjlR8iiVSfpYfyUL/TJVCfKiQDlt8kAyPzxKynHA8v75hsOZtlx
 CkQTeKfOkTimF8XzBKzSlmkKfH0zyNQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100035



On 12/10/2026 4:42 PM, Konrad Dybcio wrote:
> On 12/10/26 3:57 AM, Yijie Yang wrote:
>>
>>
>> On 12/9/2026 4:03 PM, Konrad Dybcio wrote:
>>> On 12/8/26 7:41 PM, Prasad Kumpatla wrote:
>>>> From: Yijie Yang <yijie.yang@oss.qualcomm.com>
>>>>
>>>> Add the qcom,maili SoC compatible string to the QCOM SoC bindings.
>>>>
>>>> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
>>>> ---
>>>
>>> But why if this commit has been in -next for a while:
>>>
>>> e36a49b011bf ("dt-bindings: arm: qcom: Document Maili SoC and its reference board")
>>
>> It has been merged together with the board DTS.
> 
> Correct, so what is the reason for sending this very patch that
> adds a "bare" maili compatible?

It was sent upstream before the DT for pd-mapper to have its binding.

> 
> Konrad

-- 
Best Regards,
Yijie

