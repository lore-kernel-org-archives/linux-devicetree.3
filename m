Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778815;
	b=gwsTtycxeext6kMB74Nyylslyx94U1hin3tg+hN6uDlCXss7u8mZzwfwmFeHGBkGtaOs
	 4irqarMaJrvNDrTiWI1wtigyGsN/grnMvzyCZKJkosY/D3t6pQZ7PNNqSP0huyNCYQeZh
	 5wmLZCfxbfuBELFpiewSIQ4EfQviyO7P7qyeBay5jeskG4NlZh5he6SMapzVltr8Duixl
	 YnuoshVV/hOQuKQLTEtEqvgrH3Mo/1xhOygH9zwrEY2hbpz4ssI6VZO/vj9A+RarjGPdb
	 2PwZAwaMC6xBadBfsi3qGBCDOQTYmtrXuFq+e+3nbJY+oIV/rHVfzONAnnoEkKgxRFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778815;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MNVcYWiGFmL4b9Re4oFAa/tA9CE16dZxvi7CURmI2hM=;
	b=waNlwTp9Wqv7jYejk+YtEnBUFw00eK7xZbPtw29LxS1Kx2fypPlJOkTxAf2Hzc6d290X
	 2q363H78w8MSrbuiXjVDHePkpHDyPUcR+RawAwEboiKRPR9knEy3qWc7oSwZi5qFPohw5
	 gb8LTFHou90xAXWIUDjURssMAjWUEC4MzVN6vRUUCKu8Nl1e+QpxhW+/ofPuA1RtZ+/eI
	 UO8HdoS7eqJTdDG/y5u4zXBFAHESr2BMUPP3pQLXyb5kpPwtV/WHuc0R3TNm0YnXyhuJO
	 1bZ4NjO9lslx2o0D7ZRymYLTjMvj93R2WJ07tJvTg2f9BQMxulI2F/MELTIFyyR9QAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jxZTGWrn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aFRdCmj0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4399D606A688
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 01:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4399D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jxZTGWrn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aFRdCmj0
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Kjw593868109
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 01:13:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MNVcYWiGFmL4b9Re4oFAa/tA9CE16dZxvi7CURmI2hM=; b=jxZTGWrnCtTyIzW+
	sOdPyLTOG5bdVdIRu+GyVAE5wES75ZFQCgU+V+eC0mzWfU0MOYkNxpGUkiL8rv3K
	xgPBoBPI8UgtXXkEBpEL7hjh77LTOFKWxIVGuc+Gpb2Qazf5K95i7gy4zHD/J77R
	WU6QAPX08GBpjPvNIPbRG68zrCc1qDgMGbJ+56sRz6sBHgpzZFPjn8HqcF5YqXbm
	dpJmaCrGz2JruCtRE9Y1lqNy4Q9HA5KlSxQmzs0o8eid/AFuwF8Iet3SZ8mthQwu
	pzfYX0P21DLHH1GVDVfcrFUW3dNIAHvkxTyVf+GfvDmBkPikHn+mcuSbf3hGjlmo
	OVWCIA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh19804-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 01:13:33 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0651873abso4145235ad.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 17:13:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796778813; x=1797383613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MNVcYWiGFmL4b9Re4oFAa/tA9CE16dZxvi7CURmI2hM=;
        b=aFRdCmj07eCTzbZs6/J/gDhE6Y4x28M8TgGpN6Vh52EubBOCrpxFBxdJd6eOCBZNsd
         Gc+SPisF5NhzNX8co8I9TuuXZcppoJjr/AZxQmXrQg7kUwto6PSr/j3NrgJPSCQ/gXsX
         KOJPZm9NoY+gwPIFkIwuiiAyy4NlaKO8Cc8AKzHHmDXc7rwSR65mFgWIVhaNyS0PYAEY
         9IMOaLU10XkdMLC9Eu+4wAgTEo9Xd2Gi2tsEbIeQanKT0452Axgz84vq+0xHh7OpKSyC
         ftKfesFw4pkmoz3z5jdNDmknz2SoutNX8RTVPCzzUH6T0fUle2TvE5UJgO5I+Nn6E9Lj
         J8tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778813; x=1797383613;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNVcYWiGFmL4b9Re4oFAa/tA9CE16dZxvi7CURmI2hM=;
        b=NKV4qBjaScecs2DPaN0PDv/W9Opta+RqbiYcv+6/XKDb7AO1evqoHEiNvKZObeBqku
         /COFCE0mOMaAsJjcaAbnnu5AwB9UtDSMpLbiiEiafQqYzoD/tBG4IQ2zCtFNXvLdgw7A
         3TQJuaMxPrnRI5PLpZriw0PDbYdY/xuluuJvKhcn8nWuhj+TtwOSSD2GeHHXkna94+fH
         2xb21vEl4BrI+QNWhTxGjOC5bzaR2djyGP+j4VWJ1P+06jVD+qU8xjnsTj1QZOgRq1P1
         bqmKxIQlwE6++tcOQLqOzlHmjTWZiuGO//6CbvJpGsKB68KsvvCYHH7SwwnfB00Ei3oU
         RgSA==
X-Forwarded-Encrypted: i=1; AL+hErEvTr1ZcHCXtOpZ73+btwpzGjW110yBj2895T3RBCPo1mjPtAXm9bMc9Vi2cnwiZlfP38lrM3sNZWrZ@vger.kernel.org
X-Gm-Message-State: AB4q+uHgYqcQpoT9ay9OMvO/Rc/9s0yiSIfM4Wz1XLkSYQrcu3H2zyRc
	hgPUJNLG8QJHfYi99ylbQglJd3noxB7XL8GcwtLCZX2WMGlZEfPgpwr6D1puDbhxP3Qoyl7aWTn
	QnbbvWHIM1nzoE48+ugOmFqGSe7S/ebmzjqsRCakNA61DTQg6xLy6g9AtTBYwbr6X
X-Gm-Gg: AZFdTZfOJfbfj9LK25/yZ5U81RbHAs3epuVAiWThCNOgmEN+EhCKX6lYzJjH243Jy9m
	c7/N4y2FwZXg4Hx4++G/8Xt7DB2eqlZZt3KYTKrmDgUSgPyTGqUmb0OWhsjclNJYglC0QoNdC7L
	OA1h+4aHk7rvzVyr7QC0Ux1vbNbeBqT4+j63h9qFd28ozQBql1BNEHzO3OVBDRrcTC3Ln9poUwx
	w3kpwv3qUqOwf4CKgjAxF0V1Q88DHb+s/sZI0z3MTLx/+5T6wBqqaDpj5eg9n1KM4QQMo0r1wwJ
	msbXrzbOSbwjyeGHgLVcPBWImjoAeBdSVZSI9OW71YOTkMXo2wbvbGTZyu4HsMFtQUD1sACZVr0
	1F9mFva80m9b0kHCHmovezQXPoEQMtTT2nESQzRqVUc3mEt0VvXL8Nl/+J1ZvyySvTJkB
X-Received: by 2002:a17:903:3708:b0:2f0:3647:6224 with SMTP id d9443c01a7336-2f42c56cf15mr10921625ad.61.1796778812587;
        Tue, 08 Dec 2026 17:13:32 -0800 (PST)
X-Received: by 2002:a17:903:3708:b0:2f0:3647:6224 with SMTP id d9443c01a7336-2f42c56cf15mr10921225ad.61.1796778812133;
        Tue, 08 Dec 2026 17:13:32 -0800 (PST)
Received: from [10.64.68.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f66a0sm4353065ad.65.2026.12.08.17.13.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 17:13:31 -0800 (PST)
Message-ID: <fa5b83d6-0d9d-4bcc-b0b1-c4d18b5cda21@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:13:24 +0800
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
Subject: Re: [PATCH v2 5/8] dt-bindings: arm: qcom: add QECP owned CoreSight
 STM
To: Rob Herring <robh@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
 <20261130-introduce-qcom-qecp-feature-v2-5-dff9ae87327b@oss.qualcomm.com>
 <20261208141734.GA3785387-robh@kernel.org>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <20261208141734.GA3785387-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: aejtEWYtLacW7xaBBAoz80sMzOrScwh9
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b18ab3d cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=c3QgR8uPNum78HvK2d8A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNCBTYWx0ZWRfX2Kwk0ZXJCPRc
 WCPciqPXQ2a30h6AI3EJbj6G7mM3MHHusZelzEGZ9/mZZdkVqkHQh7KjXFC5yEsbvCDbRmlWp0P
 fdn2uetGeUTV8rUmUgTyNr6W98MxAT5IVWs3Tsy0Zg9/Dp8KmdEoeuCnvErIUb0VpJBFYFHY5HM
 YyoFbOb8LOL8eY4GyKBQPKuSRPDgct53f1kC9bLI59v7AP+5m7rIsqTAmWK+e2YVt7CH7EOR14h
 ZSiLb3Z3S4P+NRicgj0bOm5yQfOdabJ0IEx1o3h6IMFLqzpRiU8tG2Q15N7bUljJ94Rc30vzofx
 YHLgjApR/JUOUP5SCTRlhYAq3rTjd01543J2Y7Wp6uoIhgv9YdJPJotM238OrQUowNsrNeUAcvj
 p3o2XGhbxItzGjGWEvFZGSqwfYNXis86rTWSH+1Lo2jb/dGy4pFRASeFLvz3Y3i/CjvmFad37k4
 L8/o47OJyyo9iF6Pzlw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNCBTYWx0ZWRfX719P/1oI1E1X
 HvisQFsRDjoOrC4IrIva+VU/7SJcAcqeATzqANyvJXeBsjetOlIsvvRnTABhkWw4BrHY+/bwMcj
 UrmLwrEkD5P/pa0mSMYE7QCgxAnq5uc=
X-Proofpoint-GUID: aejtEWYtLacW7xaBBAoz80sMzOrScwh9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090004



On 12/8/2026 10:17 PM, Rob Herring wrote:
> On Mon, Nov 30, 2026 at 03:11:33PM +0800, Jie Gan wrote:
>> On the Qualcomm Hawi and Maili SoCs, a CoreSight System Trace Macrocell
>> (STM) is owned by the Qualcomm Embedded Co-Processor (QECP). Its control
>> registers are only accessible from the QECP, which configures, enables
>> and disables the STM on request of the operating system. The stimulus
>> ports remain accessible to the operating system for writing trace data.
>>
>> Add a binding for this STM. Both the control register region and the
>> stimulus port region are described, as for the generic CoreSight STM.
>> The control registers are only accessible from the QECP, whose firmware
>> identifies the STM by their base address. The firmware service used to
>> control the STM is fixed for each SoC, so it is implied by the SoC
>> specific compatible rather than described in the devicetree.
>>
>> The Maili STM is compatible with the Hawi one and uses the Hawi
>> compatible as fallback.
>>
>> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> ---
>>   .../bindings/arm/qcom,coresight-qecp-stm.yaml      | 76 ++++++++++++++++++++++
>>   1 file changed, 76 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml
>> new file mode 100644
>> index 000000000000..1461ee294739
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml
>> @@ -0,0 +1,76 @@
>> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/arm/qcom,coresight-qecp-stm.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Qualcomm QECP owned CoreSight STM
>> +
>> +maintainers:
>> +  - Jie Gan <jie.gan@oss.qualcomm.com>
>> +
>> +description: |
>> +  The System Trace Macrocell (STM) is a CoreSight trace source for software
>> +  instrumentation, made up of memory mapped writes to its stimulus ports.
>> +
>> +  On some Qualcomm SoCs the STM is owned by the Qualcomm Embedded
>> +  Co-Processor (QECP). Its control registers are only accessible from the
>> +  QECP, which configures, enables and disables the STM on request of the
>> +  operating system. The stimulus ports remain accessible to the operating
>> +  system for writing trace data.
>> +
>> +properties:
>> +  compatible:
>> +    oneOf:
>> +      - const: qcom,hawi-qecp-stm
>> +      - items:
>> +          - enum:
>> +              - qcom,maili-qecp-stm
>> +          - const: qcom,hawi-qecp-stm
>> +
>> +  reg:
>> +    items:
>> +      - description:
>> +          STM control register region. The registers are only accessible
>> +          from the QECP.
>> +      - description: STM stimulus port region.
>> +
>> +  reg-names:
>> +    items:
>> +      - const: stm-base
>> +      - const: stm-stimulus-base
> 
> 'stm' and 'base' are redundant. Perhaps 'ctrl' and 'stimulus'.

Thanks for the comment, Will update it in next version.

Jie


