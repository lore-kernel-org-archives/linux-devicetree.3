Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106145;
	b=N7XKJ3bD1+nAEVkch3P/ajYcqUqgjL2Jcnbdb78mEueyN2bo24mkSHfoRmnJyc+3Mkk5
	 dSnmZcNfQ1zIfJZ0pFIK8r/d/iZv6oTn+RCEMcEHMImaezQ+nUsqRo5SyRO0TDJue8nuH
	 AeqBZH2aoQXkEd01q/7SLB/JdKzysvrBUK1MZz7Q6OU9RZu9OZv3ybeYttxAvd7ICbvm1
	 Mjq/gHM+hzmvxA8flnw3lMadLTMwxFtsPOELB4dDdpU88hpgppw+XRd7BbbwYY74Q6bRD
	 XegUDZHgZhV3VGUPY4u8TPx1WGj0IIjhpFMezX/8BXg4agDnLnxix9I2a1t3lYtP9zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106145;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=;
	b=1hl+4/sIDIWNPJajWuIYjArQ4mPB3BB4aJRaO8F+ia+s5useHJ5Jr3krCpfTigz4RYaF
	 mrgsFJic9nYecFdSUwHm8/WOZE4ZfV4eRaQWZpb+0z5tcKw8A7Zjya//lMU+w0piUoaSx
	 +3buL5g3rxJ8goaQuKZK0+0DWWcuFOQPX7na1ZjeJ051RczuM2V7tJp4QNKFTkFjZ5PaG
	 WhcoqVShA8b7s8/ms1a/hd3L9cxWRo46yM4UT+I5GqdcN7IoZVCJsIc6FHBMayUvudZhG
	 ftuJbFB6gccM6+WyCdvbhwWvHbB+URmvN30EOcR4qkSm90dpP1uDMFgLizSeCjt6w7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cgd9Z6o4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KzPBQGcS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D73606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cgd9Z6o4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KzPBQGcS
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93UcT1950900
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:55:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=; b=Cgd9Z6o4TipG2Q+u
	9/cvG9i83zsEdXjnTYiDsy138PfPtcBDO5w8aak5vQQzpmtLRzNVzfRSxFmjgCoD
	xP3TZ3BKhNOWAAQ07D0NdCFcAFKKNJDoynYmSF2/3pE74TfwEajant8GZxiw81wa
	PBydEmZM1Aenq7/COKyenMg7le8L04ccN/6U+AhoagWAB35mjqGkW7ZClbuz7XRH
	5fmBXDqAecfoXVzcvecujv1AIGVQU6pSKyGaHwcHTIkxf5+mHjpCTmrKPhN6hgFq
	FZ5QKWsXHJFWG+PtadlpJaghvg213o/0bMs4fRK5OpRPb/ojfdnlNbEynP4vYLOv
	2lB8TA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpd9mrt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:55:39 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9c4f48b8aso3409624a91.1
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 01:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798106139; x=1798710939; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=;
        b=KzPBQGcSALRH7PBBXTNDxq7W3tP3qNp9IxDvTDjobgS8bAkG9WZ6dzs2pEA1ksuOlm
         8CBBB8MUcVTgdDS92BjRBd2teDW2PUmyhtR29HXxI2Fq6Kd16jPH36sj+gFb+KLTYxbU
         AUTH/nmNYsglNEFrvvNqkRGhPOA1uUM2mh8S20UZ8eQjdaVI/0wDKUbASFF21Jkm1Bhw
         Sr3P8djQ4T6TVRXxA/VEqkAYhtAAao3tAWCdzAiV9lKvduYqf43BiPmUIPieW1QRYONk
         I0fvJQcfmTehli874KQMymeGQj+8s94MAtel30KYpNoURh8RJbS2Irx7X1m8FEq+Iuqk
         pEfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106139; x=1798710939;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=;
        b=RQc6sZ48IceNYeEyDkltaXnCy71AzmbZTpZg51NIeQG8iyL1F2dAH5ezoZ+i4FANph
         QB7bMJ4QAx/m2QB/51BULC9ewAvY7CjBhPUg+FmhmA3GaRzk/PtL7fgsPuOUetV4In0o
         rdVZ/NI4ZwZALSNXOGarttJ0gZrBXLScPbPBHQImg589suIAHqe1Ct0IFXVp1q6++HsD
         De+oa7TdxX8IsDOq2H/FEuoWTjDqXPlZoblIp7s0/XF68Km87Zpuon1AVsUyt8sw63MS
         fo0loN9R6/psWLkmvxV3jSx79bBMpJyy2EFkg0CH/BZ5418VXI6rtdj1WZMGwpXlMgkt
         YD9w==
X-Forwarded-Encrypted: i=1; AL+hErGQfa8/JjzJHIs0mvwdyb0HA5QHeY8pBEG/zzZV82VRaa9zL0TSkxbfCSUqXA9EvZ9gNsHG5PgHZNGp@vger.kernel.org
X-Gm-Message-State: AB4q+uHZU/pn8/Jo5ysc1XP/ihXITCK+/HIvH1h8TLlfN2tOUzNiKseV
	mPXcpO1wrDjkaOFvZAVXxRutErTUO9tRX9bKOmR7/aUcFbfDJCabiNFLUw7SenH+7odf7Hsrerq
	5bh3So07c5W0euLKlQnaOhqRrufHpjFAD6z/EoE/jvGPVKcJ1PMoXG4YhhRI2hn5Z
X-Gm-Gg: AZFdTZdkwXxatKDeDRgngH4zZD/9mZHrZi92yjJ+PxDOvwlGCk1N4MsiXEtg/ZMa9it
	uEbyylRfau5yvFDOa/hLgc72tRny6O+sf8OaBc2YP5Of18lkBU/2C1ZoT3iedi3kxFHgfk9lYH8
	0yP5o8n7RjSggJHkDpcmE7VVu/6yNXx319gUl91FCKSrK2uJGA3tgf7qi0PUWH30VcwZfoGUvpT
	NjHP6d+fumlnBLRlD4O83KB+3XVxYNXynK1wnbNB2KwuxseniYt6YSrGeXLEQhirf9SMj9GqjIc
	/6SxseCWL6/OA5a+NnZLfvodHfdt1MUZKlpLAjob/xQq1yy+7hRpo46hssNVSenCLoworwq5Beu
	j+dPBc5+1DgVEk8/Xzpf8k02V7qDR78texl01sC55v94Ag0JjwHDN0v3ch+4GOMlH0xlEmv0jQv
	WG3tRcAAFBFBPEzX+cS2g=
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr8283407a91.49.1798106138711;
        Thu, 24 Dec 2026 01:55:38 -0800 (PST)
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr8283376a91.49.1798106138235;
        Thu, 24 Dec 2026 01:55:38 -0800 (PST)
Received: from [10.91.115.204] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm14026658a91.8.2026.12.24.01.55.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 01:55:37 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <81899516-cf68-4afb-a813-1521a767ba8e@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 15:25:24 +0530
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
Subject: Re: [PATCH v4 03/25] dt-bindings: display: msm: Add Qualcomm DCP
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-3-cc623f1deaa0@oss.qualcomm.com>
 <20261224-tidy-meteoric-perch-7bfecd@quoll>
Content-Language: en-US
In-Reply-To: <20261224-tidy-meteoric-perch-7bfecd@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 3R2uFFGrslpRem-TeaxgTB16hFVWk56d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX+DsYoFQgAOYC
 emdCmV+HHGRLEyNOq+dwZBejr9eiadtJKJ5iRzBfPG3b+5D2wRze3Z75hBfN8ZtzHHnsLZ/oIhK
 COU7WqkXwPhksMppYo+NcOweXUalljMbCU8t6fsM37Nq7woH0tNvlXFlTvD5kz9Up7w+LvvZjCc
 Bc8/m+27NDejUiXspLc0xoayUuQ9MvBm3+a73iIjop7EFX9v6m4jQV/AVb+uta6yJ82H8HloEhJ
 x5kBIiRNeYvk4KbkcrNaCoIfjlQ9Axuqz8le6S6ee1qS+8ySKzUJJIW4Ml8Dzl675NpbrDKsRGC
 /qvp41Px7uVxG5oi+lX/MV0t2vfhqHtfJ036V9cVHOM/3enEpJznwfCxSBRYCiapdmfh1RBjiWv
 oRPr/TFa/N3zrEmmQhilR+0IEcv8O7/3fdKz92IN9vU4MEASA0hAM1pj3pW5pCq3B+1Oamd00dn
 oEr5ysDjV/sNOY88qAg==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2cec1b cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=ifDcVXwDOcBMfMFkqWMA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfXz4z3XW34iQOp
 Y8P4T28HOiXd6T67Wm0IIHVh30Aixt9RWTFoA1VuhhXAaKvDn9mKakEZrDwJ3ixJyjnyAQfpQO6
 bmaozDyQyPV8i/A99P2Oaum3NG3PWhM=
X-Proofpoint-GUID: 3R2uFFGrslpRem-TeaxgTB16hFVWk56d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240039


On 24-12-2026 14:39, Krzysztof Kozlowski wrote:
> On Thu, Dec 24, 2026 at 11:27:03AM +0530, Jayant Shekhar wrote:
>> +maintainers:
>> +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>> +
>> +description: |
>> +  The Qualcomm Display Co-Processor (DCP) is a firmware-controlled display
>> +  subsystem. Its host interface consists of a VirtIO-MMIO device and an IPCC
>> +  channel used for power notifications. The VirtIO-MMIO device is described
>> +  as a child in the DCP address space and references the DCP power domain.
>> +
>> +properties:
>> +  compatible:
>> +    const: qcom,dcp-power
>> +
>> +  '#power-domain-cells':
>> +    const: 0
> Drop, not a power domain provider.
>

I may not have explained the purpose of this node clearly.

|qcom,dcp-power| is intentionally registered as a generic PM domain 
provider. The driver initializes a |generic_pm_domain| and registers it 
using |of_genpd_add_provider_simple()|. Its |power_on| callback sends an 
IPCC notification and waits for firmware acknowledgement.

The VirtIO-MMIO child references this power domain to ensure the 
notification is completed before accessing its registers. Since 
|#power-domain-cells = <0>| defines the provider's zero-cell specifier, 
I believe it should remain in both the binding and DT.

I'll update the binding description to make this clearer.


>> +
>> +  '#address-cells':
>> +    const: 2
>> +
>> +  '#size-cells':
>> +    const: 2
>> +
>> +  ranges: true
>> +
>> +  mboxes:
>> +    maxItems: 1
>> +
>> +  mbox-names:
>> +    const: dcp-power-tx
> Drop
>
>> +
>> +  interrupts-extended:
>  From where did you take such code?
>
>> +    maxItems: 1
>> +    description: IPCC interrupt used for power-notification acknowledgements.
>> +
>> +  interrupt-names:
>> +    const: dcp-power-rx
> Drop
>
>> +
>> +patternProperties:
>> +  '^virtio@[0-9a-f]+$':
> Best regards,
> Krzysztof
