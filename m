Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273715;
	b=cDB24Mbzjb38U7bpcQknsvwtNwjxUkAvpKufwXzrU67Vbs1ERSdxW0GmrYDFk+WyBoXb
	 zAAqpgD1xV4n5IfotLNOXEn9zJmTIuJQ+pF0f3NSyJDJ0Hzvnl7/sGRMnAMwZ4ZzjFC86
	 Ss2dS94g78uW+3gMKSUbkXxMvMFaDKgQMJ144noMa3fOFN3CL8vO2HDWye5C5KKEk7YmJ
	 FFZtZw/PWUFpuL2yMcubuiFdloe2PsWFngatPhhBsBtBpU5zOyCKdc5b5xoC1PTdMJ/vG
	 9mt53jMLF4QB+v3FI4Tn+Hzliv+xo0un9vKQOEYmPXsp8D6ghV2ilJksYyW8u7RH2QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273715;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4zEy9C6Mx/0jBjYBhVjXTUuLEmUsEQwrObsXrhRBBpQ=;
	b=CiC9jBN87lTzxbK0JUHzuAaAe48ljmMbrEiMWRZKca2PNTn9r5RG5mAuK2DbVdtHODda
	 vhNAvwQ6e86Y7wa91h1FZ6aowWDxeIeCcG3TPmHAEa8zdrmTZs+S8HNLRZiVOHt/QXeIJ
	 fg4HrEfWDYV8eR3UxO3EQdya7G/tt4/ypr9EAQVo5XgyWtiMOPFkEO61i0gE8vyxgr3gs
	 rqN1Js/zRBpqd7QM1LASuaTPJrWwjkh+b2H7H/0nQtATLMdkpvER0l9hvTPrU0g6Zq6b7
	 1j7rs6JbX/lvmapuGYaq7WhneKJ17R+pUq5BEbPS+EX25rDY7zIRMhgkSoY498sXPnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ckM2noae;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ihdmq/M9";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 399EF606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 04:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 399EF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ckM2noae;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ihdmq/M9
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B335wrc1713164
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 04:55:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4zEy9C6Mx/0jBjYBhVjXTUuLEmUsEQwrObsXrhRBBpQ=; b=ckM2noaeMb8IO7kp
	RgpQTQfEijmHOapa2ssh1CzDx6IATvTvQ0bw89J9j9ppoCkqg/7d6qtva8iOYP4X
	dI5O6LUm3bJZ6j05XwY583Hnubms2hK9C/v4Oq/FibdSFIp1T7Z62ct3j/xFK6pT
	WbgC/O+aNXu1th13QlbohTO9Ni8FQExnazTl+K7JPiUaKHmRqBOf1qWElkTt42ra
	gKk24/brs6e7dAaPtIswL4i8kzZegO/OAb8uf8SSwxAj9VF6522JmN2YVR6uVosb
	VoqMPwa5euhkidGG9jX4fVnE3rbbrSY8BhR0DrUdDthnKr69PTKKDLF427DO3awQ
	wwRliA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx47tt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:55:14 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-384c78aa0dbso16906867eec.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 20:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796273714; x=1796878514; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4zEy9C6Mx/0jBjYBhVjXTUuLEmUsEQwrObsXrhRBBpQ=;
        b=Ihdmq/M9HwMZ+bF/OIx6hsEZGy61/bEfHyWMlnMG470W1S+PIOVkiNuL/Xxt21R9l9
         +uhzgE1pH1q5BSZAjykKPiHLj4rK3Q5CHrU46yfGYPkZ/lTIRexhhJCNMlP5gmjTOL7i
         m+DptDioM040uM1pxPH/csmv9OwnrZw5BQ2XiN6IfWw4JokBYBTjJSiiiu9PTAbTc1hi
         DcTCoH3+moT55JG31IxxuvBVXmSIQ8pIM++AvHRrW6X3wBkJxYEOUMp4tTERoSEBBgOG
         aSQPCRMk/vDIiK1OsrlXyd1Hq5/bWj3Pvp7zEdMuL5sHQ74wEhvrxIkIEv7VQ9xoaQf3
         +eXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796273714; x=1796878514;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4zEy9C6Mx/0jBjYBhVjXTUuLEmUsEQwrObsXrhRBBpQ=;
        b=oTK3Xvg3+Gp3slLcinvkjKstOcQ0NgGFz2I6DxJlVAJGrzoZqBJlVOKJsVzTesj62k
         fPRDVYBArGclPr1ndtVeSmhpJVmq5Nt+8UPTDjxa2sb9afOTwJsTMjuvJjLgR/iSSvT8
         qwjWrB776LhxTsJBSB/1H9cZsaYcRLR2xmz5ovW+cQP+igQDmAn8xD2y3W35iNoFcH+B
         UBq65WxFcJH4V7yJn2ufNzB+os3633W13RahHHWQNIYCdSZtE0m5yi10MvZcuZVEqtWJ
         ngZbzRYBk6JzdeegWPt7XjvhbL7kfeOuXLwC4l+7zvRCUPrVz7A1o9T5izFV39kq1XBX
         3y6w==
X-Forwarded-Encrypted: i=1; AL+hErEwYPPGbNSU9PoMkRXXQ/q6CD6si5+aoG8wDdIu2oJGW5S/eyH6TVxhGC5Ijag1Ecwh3ru3JgoeX08t@vger.kernel.org
X-Gm-Message-State: APuU4Z8Y5KSOMWx789maKs5XI6kLM3txMdl2ETtsI6D7gmRtOQw5VtoS
	g+8IIA9U4xvbnIFmrIm/LnJko+nA6QYF49pm5yr/70ggRX93mlSbYhuqtLZxWZal3ZOfoZpWVNe
	CHpI38QQJ+FYUNrHgw6pDRkgaisJ4n4G5wooxuuN9WkF01pJle/sZwrP4rXJh6gsL
X-Gm-Gg: AZFdTZc/1YEmT1rkNwXXMnbzzUXIAVu81vGvKFCfIBbjrrdkuEPCXN24VXa0i4f7KLq
	zQ6OEW4GGXItyUOnXPomMjZA1dcQM5ZPzqLdIdiRMnU5VBhePmhR/ZZw2ARd1Tuz7+qNSiC3NHU
	DSjXkHMoQtknnb5o877EC6/HIq5f6RUJzZlM/PVv8NwbFRBoaG6msapQI8NbSm0bWudzkiKAhcn
	wczZgLw3PYoLA4Iy/bpo5kErDPXG7U0KGlMBMUJgnuRca0nQe9rr5ObLfMVMAc6nahndoGZofX4
	dnA760ZMSMKioSY/FzpQQ6aV5ZWZKvQNoiEsmXXqPBjDPqRA1s/BXyY5DutqU3+IfP3se/BmLcr
	r2MDQzN1WKxs9205Nq6euOGMtPHxbog3czLR3hcpQqd3qNZajsCrKlCDqbgI6i4bBBrfZSsCnkO
	sAK8R+
X-Received: by 2002:a05:7300:f68e:b0:386:240c:19d6 with SMTP id 5a478bee46e88-386241b6d72mr37780944eec.6.1796273713550;
        Wed, 02 Dec 2026 20:55:13 -0800 (PST)
X-Received: by 2002:a05:7300:f68e:b0:386:240c:19d6 with SMTP id 5a478bee46e88-386241b6d72mr37780924eec.6.1796273712956;
        Wed, 02 Dec 2026 20:55:12 -0800 (PST)
Received: from [192.168.0.167] ([24.165.82.17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm213596725eec.3.2026.12.02.20.55.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 20:55:12 -0800 (PST)
Message-ID: <5901d2a7-38e2-4259-9bad-3627ff8cd233@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 20:55:10 -0800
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
Subject: Re: [PATCH v4 1/5] dt-bindings: phy: qcom: Add common qcom,csi2-phy
To: Bryan O'Donoghue <bod@kernel.org>,
        Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        gjorgji.rosikopulos@oss.qualcomm.com,
        hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
        linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
 <reD4z74DxiR_o1xMByCWdneFnBFr-N29k9ZG84ngbmFWrh7ZrfWEARjQm2iEDkiKkQ60l52LHATMvO1EU0D1rw==@protonmail.internalid>
 <20261201210207.1049452-2-anusha.nandi@oss.qualcomm.com>
 <ae08e8df-29dd-44e7-8add-ce8684c7cd55@kernel.org>
Content-Language: en-US
From: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
In-Reply-To: <ae08e8df-29dd-44e7-8add-ce8684c7cd55@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b10f632 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=DEjEkZBjyNSUHtkqXcrZmg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=8D0eaBQaRSSyeZIwN9MA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: 4D0FxdoedamZJmQTrW5IH_3xUyy1JR27
X-Proofpoint-ORIG-GUID: 4D0FxdoedamZJmQTrW5IH_3xUyy1JR27
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOSBTYWx0ZWRfXzqNewVzWsfxj
 FmhgVpbhqGsIHVA/6L8mV7eLN6i4Cu+zL2IatcYQp5z/2MBFAdtbcnW0ceROmfTOrNmg9sz+fpd
 HjGp9yTg8Nk7YBdXyonVgzxy7VJpN4U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOSBTYWx0ZWRfX0y17h8vPLQ93
 a2rFQIlWNJWIcPIex04t7NsxAXPZ2NT+xEfSVy24dq1eIpeKC9teAa58C4rW8EpnGUTv8ywys5T
 6XeLkzP0Fu9ydDnZhH4FOT8jFuuCocJFxwa/djy8YvDaJwG3/FOV6zwVaJIXsa4xIzr+gSAAQ+Z
 Nm6K7qAlHLjZHPtLxehfJatkQdwBwm6Vb82Pl9N03gQal1XQmPc2gpZzVICq2YlejhDPoTQ8Gy/
 G+ioZChlj/3igGwalqVCO31ke23jmqKo0XZZQc+rtL9/Ym2yWWXCDO1xmARW+yNazwC1kQ7R9HV
 7yavlBjDXRHgeDSijJf6sif5OaIeQRPbOQHPeeOnRG2RdZaixUHn9Fp2igRxyHZZol5duiZqrMe
 yHPCrLpnUQ66QC8nGIRkgH/Vf04YvZkpsv0vGys38sPxaK/a3pB9JhFdo99sGsA1GxlvfoHZ7aX
 mo5B72MgiWFuYkEfIOg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1011 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030019

Hi Bryan,

On 12/1/2026 8:49 PM, Bryan O'Donoghue wrote:
> On 01/12/2026 21:02, Anusha Arun Nandi wrote:
>> SA8775P, QCS8300 and SC7280 CSI2 PHYs are bit-for-bit identical in
>> devicetree shape (ports, bus-type, data-lanes, operating-points-v2,
>> clocks, single "top" power-domain, vdda-hs/vdda-lp supplies).
>>
>> Describe all three with a single qcom,csi2-phy.yaml and a compatible
>> oneOf, rather than one standalone schema per SoC. QCS8300 is further
>> required to be paired with a qcom,sa8775p-csi2-phy fallback
>> compatible. This lets the driver bind QCS8300 nodes via its
>> qcom,sa8775p-csi2-phy match entry rather than carrying a duplicate.
>>
>> qcom,x1e80100-csi2-phy.yaml is a separate PHY with a different shape
>> (3 clocks, 3 power-domains, different supply names, DPHY split-mode
>> support) and is left untouched, but port@0's DPHY split-mode
>> definition (two endpoints, lane-count constraint) is cloned into this
>> schema rather than dropped, since this PHY supports the same split
>> mode.
>
> Which is alot of cloning.
>
>> The supply names are vdda-hs/vdda-lp rather than the hardware's own
>> power-rail names, since those names aren't guaranteed to stay
>> consistent across future platforms using this binding.
>
> Shape appears twice here, I suspect a bit of LLMese needs tidying up.
>
> Leaving that aside you _could_ represent all of the different changes 
> you want in the existing PHY description.
>> Co-developed-by: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
>> Signed-off-by: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
>> Signed-off-by: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
>> ---
>>   .../bindings/phy/qcom,csi2-phy.yaml           | 201 ++++++++++++++++++
>>   1 file changed, 201 insertions(+)
>>   create mode 100644 
>> Documentation/devicetree/bindings/phy/qcom,csi2-phy.yaml
>
> Leading me to my second point why is this file now the core file with 
> the x1e/x2e file being the odd one out. You end up with _alot_ of 
> copy/paste
>
> By my count you're one clock, two power-domains and two different rail 
> names.
>
>> diff --git a/Documentation/devicetree/bindings/phy/qcom,csi2-phy.yaml 
>> b/Documentation/devicetree/bindings/phy/qcom,csi2-phy.yaml
>> new file mode 100644
>> index 000000000000..44791802a3ed
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/phy/qcom,csi2-phy.yaml
>> @@ -0,0 +1,201 @@
>> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
>> +# Copyright (c) 2026 Qualcomm Innovation Center, Inc. All rights 
>> reserved.
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/phy/qcom,csi2-phy.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Qualcomm CSI2 PHY
>> +
>> +maintainers:
>> +  - Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
>> +
>> +description:
>> +  Qualcomm MIPI CSI2 D-PHY. Connects MIPI CSI2 sensors to Qualcomm's 
>> Camera
>> +  CSI Decoder.
>> +
>> +properties:
>> +  compatible:
>> +    oneOf:
>> +      - enum:
>> +          - qcom,sa8775p-csi2-phy
>> +          - qcom,sc7280-csi2-phy
>> +      - items:
>> +          - enum:
>> +              - qcom,qcs8300-csi2-phy
>> +          - const: qcom,sa8775p-csi2-phy
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  clocks:
>> +    maxItems: 2
>> +
>> +  clock-names:
>> +    items:
>> +      - const: core
>> +      - const: timer
>> +
>> +  interrupts:
>> +    maxItems: 1
>> +
>> +  operating-points-v2: true
>> +
>> +  opp-table:
>> +    type: object
>> +
>> +  power-domains:
>> +    items:
>> +      - description: Titan Top GDSC - Titan ISP Block, Global 
>> Distributed Switch Controller.
>> +
>> +  power-domain-names:
>> +    items:
>> +      - const: top
>
> I'm finding this a bit suspect. Up to v3 my submission was one power 
> domain, then we added MX/MMCX because the camcc lists those rails, 
> you're saying here your PHYs don't have those rails ?
>
> Odd, to be honest, doesn't sound right.
We will update in the next patch set.
>
>> +
>> +  vdda-hs-supply:
>> +    description: Phandle to PHY supply.
we will change the description to hs supply.
>> +
>> +  vdda-lp-supply:
>> +    description: Phandle to PLL supply.
Need to update PLL with lp supply.
>>
>
> But what is the justification for giving these names instead of 
> voltages ? If you name them by voltage what are those voltages.
>
> Ok, checked the inline CAMSS for this - sa8755p and qcs8300 are 
> vreg_l4a_0p88 and vreg_l1c_1p2, sc7280 is vreg_l10c_0p88 and 
> vreg_l6b_1p2 so these are two new names.
>
> Documentation/devicetree/bindings/media/qcom,qcs8300-camss.yaml:    
> vdda-phy-supply = <&vreg_l4a_0p88>;
> Documentation/devicetree/bindings/media/qcom,sa8775p-camss.yaml:    
> vdda-phy-supply = <&vreg_l4a_0p88>;
>
> Documentation/devicetree/bindings/media/qcom,sc7280-camss.yaml: 
> vdda-pll-supply = <&vreg_l6b_1p2>;
>
> So these are two new names, why ? We've established the PHY binding 
> names by voltage.

We need to bind the name with operational prospective of CSIPHY hw. 
"vdda-phy-supply" is actually powring up "hs domain" and 
"vdda-pll-supply" is powering up "lp domain".

Hence, we are changing the name with what they are actually powering 
up.  We are not enabling PHY or PLL with respective regulator, but 
rather we are enabling the

domains that is required for CSIPHY hardware to be functional and these 
names suggests that.

>> +
>> +  ports:
>> +    $ref: /schemas/graph.yaml#/properties/ports
>> +
>> +    properties:
>> +      port@0:
>> +        $ref: /schemas/graph.yaml#/$defs/port-base
>> +        description:
>> +          Sensor input. Always present. A single sensor is described 
>> by a
>> +          single endpoint with one to four data lanes, numbered 1-4. 
>> The
>> +          clock lane is position 0.
>> +
>> +          DPHY split mode, where two independent sensors share the 
>> PHY, is
>> +          described by two endpoints. endpoint@0 uses data lanes 1 
>> or 1-2,
>> +          clock lane position 0; endpoint@1 uses data lane 3, clock 
>> lane
>> +          position 4.
>> +
>> +        unevaluatedProperties: false
>> +
>> +        patternProperties:
>> +          "^endpoint(@[01])?$":
>> +            $ref: /schemas/media/video-interfaces.yaml#
>> +            unevaluatedProperties: false
>> +            properties:
>> +              bus-type:
>> +                enum:
>> +                  - 1 # MEDIA_BUS_TYPE_CSI2_CPHY
>> +                  - 4 # MEDIA_BUS_TYPE_CSI2_DPHY
>> +                default: 4
>> +
>> +              data-lanes:
>> +                minItems: 1
>> +                maxItems: 4
>> +                items:
>> +                  minimum: 1
>> +                  maximum: 4
>> +                description:
>> +                  Data lane positions following this endpoint's clock
>> +                  lane. Positions are a per-port logical numbering, not
>> +                  package pad or ball positions.
>> +
>> +            required:
>> +              - data-lanes
>> +              - remote-endpoint
>> +
>> +        allOf:
>> +          - if:
>> +              required:
>> +                - endpoint@1
>> +            then:
>> +              properties:
>> +                endpoint@0:
>> +                  properties:
>> +                    data-lanes:
>> +                      maxItems: 2
>> +                      items:
>> +                        maximum: 2
>> +                endpoint@1:
>> +                  properties:
>> +                    data-lanes:
>> +                      items:
>> +                        - const: 3
>> +              required:
>> +                - endpoint@0
>> +
>> +      port@1:
>> +        $ref: /schemas/graph.yaml#/properties/port
>> +        description: Output to the CAMSS CSID controller.
>> +
>> +    required:
>> +      - port@0
>> +      - port@1
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - clocks
>> +  - clock-names
>> +  - interrupts
>> +  - operating-points-v2
>> +  - power-domains
>> +  - power-domain-names
>> +  - vdda-hs-supply
>> +  - vdda-lp-supply
>> +  - ports
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +  - |
>> +    #include <dt-bindings/clock/qcom,sa8775p-camcc.h>
>> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
>> +    #include <dt-bindings/media/video-interfaces.h>
>> +
>> +    phy@ac9c000 {
>> +        compatible = "qcom,sa8775p-csi2-phy";
>> +        reg = <0x0ac9c000 0x2000>;
>> +
>> +        clocks = <&camcc CAM_CC_CSIPHY0_CLK>,
>> +                 <&camcc CAM_CC_CSI0PHYTIMER_CLK>;
>> +        clock-names = "core",
>> +                      "timer";
>> +
>> +        interrupts = <GIC_SPI 477 IRQ_TYPE_EDGE_RISING>;
>> +
>> +        operating-points-v2 = <&csiphy_opp_table>;
>> +
>> +        power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
>> +        power-domain-names = "top";
>> +
>> +        vdda-hs-supply = <&vreg_l4a>;
>> +        vdda-lp-supply = <&vreg_l1c>;
>> +
>> +        ports {
>> +            #address-cells = <1>;
>> +            #size-cells = <0>;
>> +
>> +            port@0 {
>> +                reg = <0>;
>> +                csiphy0_in: endpoint {
>> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
>> +                    data-lanes = <1 2 3 4>;
>> +                    remote-endpoint = <&sensor_out>;
>> +                };
>> +            };
>> +
>> +            port@1 {
>> +                reg = <1>;
>> +                csiphy0_out: endpoint {
>> +                    remote-endpoint = <&csid_in>;
>> +                };
>> +            };
>> +        };
>> +
>> +        csiphy_opp_table: opp-table {
>> +            compatible = "operating-points-v2";
>> +
>> +            opp-300000000 {
>> +                opp-hz = /bits/ 64 <300000000>;
>> +            };
>> +        };
>> +    };
>> -- 
>> 2.34.1
>
Best Regards,
Jigar
