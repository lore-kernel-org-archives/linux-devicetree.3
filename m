Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596684;
	b=VIkn0gr6YYslOyhaAVlSFOwpspGPPo8P+O8xqZ5GC1/GzLSugNe2I1LcLYarSPWLxtCu
	 6vCRJvAUA0ZdSUdLqt+Iv82BVGMm8qnjk7/FoXQJarJAqxdwn48Ki6nfuAZ3kgVkAsMs3
	 pA/uofi3KYUGCxONQI9vgMo3K5tk2mEiWdL+nUuhb5OiG5pCy/j0tybbwp34GU/fyoB1f
	 YjsQOhZyp9Yd9fz/wsoZ6nimPrWRh5lb5tFeKdjQ4jnNIz941Vr7qaT+InRNkg2bBAiGS
	 gPv6qR+6569loo4at1DZ8JdDphTeY9g/Iq+/BOpW6v0lERPBeERshn+v9FHJXHXa5dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596684;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=trUV/UoPBRLogPeWoIED7fuinJeodv9CMIwT1Sjb7Os=;
	b=AabWh/UvjvRmX76ITH2zAKvrxfEMlAD7QrH32OZI9qw6GXVDslJ/kKI7qV0lPwepmwoU
	 Vn+8WHHMcBod9E4+jU/M0xiB5R1q8TVTtOc4/uTOEFce4Xr+X753YIhWYwAPenm6ZLB+G
	 u1k1BM9wvIuAE10ZIoNbPVOYq3hg4iPvyQ81z0hGMquNsTFXrcr5xxdaOQzeVoXFhuWJh
	 6NBhuhP0PF/2qYeb8VP/YELpR+XcuzcTGDqv0SV/wSfP094XuE2RqsUwDGxptHobLjDW7
	 JIcqLTr6d862kO+oGsECxyz+j3eFh8Tnn6MHxnuExtCZwxxPu4YYzlgEWWU4TlmcTvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SvGPVVO1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XPWUjv38;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBFC9606A331
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBFC9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SvGPVVO1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XPWUjv38
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfr0a2075045
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:24:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	trUV/UoPBRLogPeWoIED7fuinJeodv9CMIwT1Sjb7Os=; b=SvGPVVO1F5d9+zrT
	HZBQJntyv/Pp+AA+8qpuXWsi0jR2D/TgoFsDmRGiTC33i6lUOxPSazGykP+d6X5f
	Fi37p1CDoQhsGL88Z3bJXDeK+lwC2cBonyDsjv1svbWdd/tMCDDUQWtWjEfMuctu
	/wMLpo6MDPXZ/ZVUHEWh9WNjTqCPguMvXa86mabmP4yGPqHxAMbAX+xcfu7llZIv
	mkHZeGy5tcofeYkk9kgE8NG5eDxNT10kYyRm0b5c8Boiu86L2vCWWh0yKEn4s4MA
	YUYMzC8Tdt1qGHsWJ9t7y33NZzc9H25om4vlREHFvQFnkSvFU+A3eCKz7i36+vrI
	bhMNqQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5aa8n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:24:43 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94d50bd21f9so420907185a.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797596682; x=1798201482; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=trUV/UoPBRLogPeWoIED7fuinJeodv9CMIwT1Sjb7Os=;
        b=XPWUjv38iELgzJgjwFEFkA1YjQwX1FrVOR4shBsRnYB4yFagS6ZbTKd4nK0eFVBi11
         ZCIRT9P0JqtFdZjLdJamgX5sxPLczmKiEcllte1fKjnS+z6NzwmdmI2M54Ibl8LyVHnR
         N2/0H97rsY2JK0bP0KhykFFBhGM7yiWiXEgJS+MKNVb4tyAeVzeJkcwUyuXCVBKKl2KN
         0iIX5SR66C58DpOZHM/H5/CWNQeLMXip5NvX2Zp/JinvNTbmkv8HvQR7WB5nUc6ZhzDf
         DbJZcwYsUVyzjS41SRDspq1ZssU7DHs6UkxHNeZ/P82VTf/sntP3tzxNcXTfRFQDuWze
         R8Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596682; x=1798201482;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=trUV/UoPBRLogPeWoIED7fuinJeodv9CMIwT1Sjb7Os=;
        b=ApIGOsE4EWnyUTCxEi1w4YWY3WoLGuhIhVs3DWYOyNG+X59135iIdSB/WzU+iXZHBa
         fd43cvFu8vbQ0SSafFQv86dMK3yzScxDr8w349GjcUMTLd3gyWTkBtpq5TBUx5U2H9be
         b9s9ScoBGNUI6AE/HB77MeW44+XosRWj+vLkYFalU0EWcUbt0kfowNhZqTjKQDWAKaAy
         Hsv5gEhWm+ck9NHTdEr5g9EfTh1DsIptxp/OvPmfsLvsBcyRRtlmkrFOhKZBfD1FfviB
         hwHQFw/SD+qe9eDYlR+RhnEDK1JQka+OP1CKzp34Yxy0iLwSb7sCThvoZy0czFg9WYI/
         OA+Q==
X-Forwarded-Encrypted: i=1; AL+hErGJdtIL+5ASwZFxeH0z5ez8OyqsHUOxF75ONtVIbPxBH2TK/jVQymoN52dhiWVatZ/yYYpRcXEd7BMf@vger.kernel.org
X-Gm-Message-State: AB4q+uF7YWPP/ehbXlXslZ7W2VQpBmF8QwHDl2wvLDyoWS/Ol54vPog1
	UyfWwYkltHhF3jqVVVU/t4B5uE/SYS+y/LFjDkYjwlKETIOWo87iBtXi+MYKx/b/CuIme40Q7yl
	11kroHBWoY7xmBv9SGA0GMsiUPgQ8//t1NEk+mJrOjpwGB2m+Z8DP4BiFv4shw8fA
X-Gm-Gg: AZFdTZd2E1m8KrI/2fKqXxb8A/gEQC+yZwFUH2vb3J/TvIP766Jll913EK4okcMBsbo
	tABnHqrzt/fZJPMFdCvzVAeLLTqFtvYUFsdYQXWMEL6uBtgFWcAvOWSeSTUpF8YsRMV9tABv9ve
	mWmsUHQj3szthqJKIdnJ1H0hJsipltvPwvJyWyUDVvfP4nXXE8CSo5V8evo08/Dj4AmG/317Jar
	O5tdn2vWQkg8d6vYU5aKuATDQjiScntA/S+HSNm2F8/S6g6x+jb3udE81sYGPreVG6HM+AG/ipC
	LEp61LzfWT77H1f6dp77obXHCyQ2W+8BDRPPIGDWomj+EPX9TaaeqgZyzUiM7SwR3fJFJ222qIn
	dZ6+u5Yq43ui0vTEFmRrQ9QcH4XyyiBV20UnbI1aVdYh3mktB9U6v6qOBrgnnEzyHDHQANG9E2T
	+tot8zG9FWMUDOGqc=
X-Received: by 2002:a05:620a:2416:20b0:94e:49e3:9fdb with SMTP id af79cd13be357-94f12d9690emr722109485a.64.1797596682109;
        Fri, 18 Dec 2026 04:24:42 -0800 (PST)
X-Received: by 2002:a05:620a:2416:20b0:94e:49e3:9fdb with SMTP id af79cd13be357-94f12d9690emr722105685a.64.1797596681642;
        Fri, 18 Dec 2026 04:24:41 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2642938a12.23.2026.12.18.04.24.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:24:39 -0800 (PST)
Message-ID: <4d4bae3f-11f6-467a-b79a-17422a24cb7a@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:24:37 +0200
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
Subject: Re: [PATCH v2 06/10] media: qcom: cam-icc: add the SC7280 data
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, djakov@kernel.org,
        bod@kernel.org, linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-7-atanas.filipov@oss.qualcomm.com>
 <78cc439d-f264-4c12-842a-ee415e246e53@oss.qualcomm.com>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <78cc439d-f264-4c12-842a-ee415e246e53@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX8VTtwuU48tzR
 Br5AVPH1DeJURti9dg5SCGvRBZLEtBuB9jzUY8Uz+oM1SryVsTFtLeS/5RveVHwp7ZZ1Wtogb0h
 YMiIMq0u47Q+9/jR29YVlKYUs9jmNmoscvNo8QqhPYtcd3ad1qD3c4SyWSZDpsB63pDTRstsIm/
 +S+Ua7MrA8JKJWCEgbDggJUim8L3U06+3aeF4J1c60BgabmLuHpX/tXGVpsBVRPbzNSQgRmVUG9
 qmCabzDCIsPig9Uj7ZNQvjf0IY2t1j5a+3Mui6TJNNPdlOC/UNJ98117lz1rF5/hspRXZoyJouP
 oJ5ciwLibkCZszCb1VY4bQBp+ChfjVGRIrxPZP2Wy2NU4XF8z3k5Cdl/r0b0RghsAeuiJ/z9UcH
 F32ql/MfRFk7RQN3Sr/nT9FYNb72TiLLnJ9++ZsuLCwc36s3/W2K6KapBuoqTHlbNG3exmWcQIR
 jdjUczKsfJwfOF5PR8Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfXxlMovh3/BOkF
 iVu8Jbir+wBEb/c8YwPWoo5t1uc8kg/AV8KBwYqCYaFNnUJxOR39fGowvFYA6yjJUUV7qLjrXT+
 CVs7SNVyoCWtdXUC+4zeLrK2kuzwIN8=
X-Proofpoint-ORIG-GUID: AejrvVLiqD92HjSB739_HtWVXAo8wqIS
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b25260b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=wwLmev_nf4uLRGVrK8cA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: AejrvVLiqD92HjSB739_HtWVXAo8wqIS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180049

On 12/16/2026 1:45 PM, Konrad Dybcio wrote:
> On 12/4/26 8:53 AM, Atanas Filipov wrote:
>> Add the SC7280 camera NoC nodes, CX rail, static QoS settings and
>> error interrupt sources. The port list, the rail levels and the QoS
>> values are taken from the downstream camera driver of this SoC.
>>
>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> ---
> 
> [...]
> 
>> +++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
>> @@ -0,0 +1,134 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +/*
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +
>> +#include <linux/array_size.h>
>> +#include <linux/bits.h>
>> +#include <linux/pm_domain.h>
>> +
>> +#include <dt-bindings/interconnect/qcom,sc7280-cam-icc.h>
>> +
>> +#include "qcom-cam-icc-core.h"
>> +
>> +#define SC7280_NRT_NIU_2		0x2600
>> +#define SC7280_NRT_NIU_1		0x2a00
>> +#define SC7280_NRT_NIU_0		0x2e00
>> +#define SC7280_IFE_NIU_2		0x3600
>> +#define SC7280_IFE_NIU_0		0x3a00
>> +#define SC7280_CDM_NIU			0x4200
>> +#define SC7280_IFE_NIU_0_QOSGEN		0x4700
>> +#define SC7280_IFE_NIU_2_QOSGEN		0x4800
>> +#define SC7280_ERL			0x4f00
>> +#define SC7280_IFE_NIU_1_QOSGEN		0x5180
>> +#define SC7280_IFE_NIU_1		0x5400
> 
> These are file-private, so perhaps REG_xx instead of SC7280_xx
> 
> [...]
>> +static const struct qcom_cam_icc_sbm sc7280_sbm = {
>> +	.enable_reg = 0x2240,
> 
> Downstream documents them: SBM_FAULTINEN0_LOW
> 
>> +	.status_reg = 0x2248,
> 
> SBM_FAULTINSTATUS0_LOW
> 
>> +	.clear_reg = 0x2280,
> 
> SBM_FLAGOUTCLR0_LOW
> 
> 
>> +	.clear_val = 0x2,
> 
> = BIT(1), please
> 
> Konrad

Thanks, all good points. v3 will use REG_xx, the SBM register names
from downstream and BIT(1).

Thanks,
Atanas
