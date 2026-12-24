Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100652;
	b=qDg6dHseeU3Ynj8LPexfN4SAfsvPnOGc7b/IyyAl2ZnlTimzv9J/zrUkUNP7+4iZJ9Vj
	 cL/jl9pHPFHJnbY5VDP2zFjfy/A0+xk2rpL/8kWjVKnOw9vbUEY1yhZTMAsfVdrVq6KCk
	 ks7t1voACjPqndENZA8Sp4Swob16FbzNUE6czMU3Ax1JhUlWZAOcyKLPrU4/lqF+UWvK7
	 514SSG2Ky70WXV8IP4N13QTiyXt6bagJ3/Xfyyv0v85rr4C7fxRtBJizW+azZJuzXDoXZ
	 XS8OfezL+M6ECaURm+1vNB07lfppdmB1rsjoPEjqCVepolMIEvyBf3eKeAf/sAt2EGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100652;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SHKXRytdu2a0X9KnsX9Saq/YZBriTapVvCjxgU7+8jw=;
	b=HqaxfD1apIDQIWd7xZfKN/hgTc5+Pcd1fQu8mrwtwElyq5Gx3WBJx6Nm8voPJVADtigH
	 Dg7dgFiCNXurX8Yr5Fv9dGdI6VjmGcbT6y6EOMY98XcNINQWtKSCYxLvTqEjW9/oJCD2O
	 +bKfHHBLKcZGrfZBgzidiKHREDDXpbvlGBI1TUE1xyF5TrZEETOErab1t6IS+KEGk2Z4C
	 t4HL4QUYc5iKQwJPLHfF24Ji2ylS1JhTRpRxk+LXE9IkYzwFzRC47+QcTRO4gO2CiMLUs
	 2En3E0bdRaBXMhubU7mdC0t6CNCoVfu5Ru+WMogqwsnt6CWKK2TJV+Jvcf5pwa7HQug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DpiSqQot;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eOAvFDqy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95601606A31F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95601606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DpiSqQot;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eOAvFDqy
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SGFK1695795
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:24:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SHKXRytdu2a0X9KnsX9Saq/YZBriTapVvCjxgU7+8jw=; b=DpiSqQot0kjTt4B6
	Chqai/H3vr8bLnT18OfUrBadNHm9ErFv7mZSwsw/x8DqhV6cERDGkqFxrsxSJrHY
	aPb5gJciuG1l07IoFx+oZbEBqIPLuYENOlMR6NSqoSWkAEAylVfIrD/xUpXa1qvs
	AfFrCykNC/x1uVxIj50bl4KW28OEqH/HAV6huFNDRlYLi5rzT2xuSEMkc3QINP8M
	Gggav29HSw/tHEgjmHIiR1tjXfL4qILrPI7Mqd22G6pctqReJChpthVGcTr8R1Kh
	lK50wFHUqTD7GxUV6xXOsXPxlP9VHSyPEoqdy5FlfkslPJpHiyKN6D2Hdt07maSz
	Lm7Vzw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yuwqt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:24:10 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so1974197a12.3
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 00:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798100650; x=1798705450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SHKXRytdu2a0X9KnsX9Saq/YZBriTapVvCjxgU7+8jw=;
        b=eOAvFDqyxHN88hXVHSdZqtn4nWnfSM/qErjt4dcmrnrd2S9Dg+ZP45sgOOVut9XmC1
         W61cWeSmvRn5z2ERxdA4NXQNkhseUDbpMCbkQDmkddc5e1nit4vfuuNIi2eAYkpOELhw
         99rNI+8LkN0MX/ArlevjnLGSwJCVq9GZD0cUhbvtBJng2hjNppVkerR+MU8+7oOsQkOd
         pQ6jJxf97jv+CbrzUtwNL6Aj8fXL+EFwOX+cXXQaBhqCg5DrTAP8JH9cwNN5G+QEGAGC
         puLBlhSlUksBNnlN86uTYEPsbGTEQ915v0WRA7QxQfBbNR9PeJEnw6y7mlm6Iyaw+lMp
         WZGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100650; x=1798705450;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SHKXRytdu2a0X9KnsX9Saq/YZBriTapVvCjxgU7+8jw=;
        b=UPyOxcqVenSSy26ZUjs6RQfVDRaz+j//as0ao7GmFhl5V6zpXgXlR/Xyna04ddAgPX
         vBUfRA2W+7H8M6JgHDp5fGlcB+uK6HYogpQkAEtDkZQZHpCpdxhhbXbjkFYrlU/iR49E
         BUfI0iDrRYutw1zy9taIowc1d6g14OsV/dKwc7RO+4WQ8xcoXQ+JaGfopwQRm0y0jUFo
         WeEyfNuU5TiedsM+2XW+G2ffXwz/4NDeGLPUHC2r7IQdOy34F6Xj7RFtJCWvGxlVghPA
         7pOXcBcCJJKOaWdklYxRYieSI1+u8zcpPRF/0howOTdloPMBSc1d4BVCwsIMjaN1LQMZ
         4p/g==
X-Forwarded-Encrypted: i=1; AL+hErERsfTx+ZGbKxoxwAeFQRldVdCunbwQ72arfj7W3SKY6k/qJ1IjKgZISxhxQH+GrkwJ2ByM3qaS2tHF@vger.kernel.org
X-Gm-Message-State: AB4q+uGjJMDH2BrXn/qQo5OLtPoX5ORPmgi1VeTheEPd2+YgoRfL44JQ
	wS2eunaBBJ1XhD9jNVvZpjBSLtBL+d54GM5XwGX0ERjSCZhbjHvmlFlSL+ioZn/3YqqM3Ycm+NO
	4FDY9UenYQ/2y0Ct7zVAWuO9KNVO8jBPL8TpGFBlB0lz402WG0I07FWGhno6a5cXM
X-Gm-Gg: AZFdTZdWtpZvAOhUGNtjCE4hhocjK49V+49zCEbNQqwwSEc1xDw1yaA7+GVAw0dGO35
	9WkeNS+tTa1gbzwkglSKpJh5557ePXYsP4wpQb4rgSGXCRwzZ7Qn0Ia5qrwsRtWrMzPoi7ZxyTR
	qXv2/nEh2M+qN85bAJsmGTXinzUa/XAdXeHcdU8p8qntQiIgug6H7E62tgbI34ztJNr9DqJsq94
	2KMovqYmIGUXDUKycydsEK/xtvZ78PePfP64C4N+wjJqoM5ybVDcNZxveNek9DipH9zS+Sv1JKk
	TSWWIIxF037BKaEGggA8vudDFNUsK8w3r9QJ4OHoiwiP/q2ge9b2NaMptkefpzKkD7ekNF9r3jp
	fDQ1g5ZW+ZunpW66g5pGPWZI+FPpUQXPiGMOJVHr5ULrljPWCbhpMc1hj4Se1Rqn6lgY5+7QGg1
	YldBJD/JjG9GiP6Q==
X-Received: by 2002:a05:6a21:6116:b0:41c:1f8a:f228 with SMTP id adf61e73a8af0-430dda1dd12mr8327589637.62.1798100649895;
        Thu, 24 Dec 2026 00:24:09 -0800 (PST)
X-Received: by 2002:a05:6a21:6116:b0:41c:1f8a:f228 with SMTP id adf61e73a8af0-430dda1dd12mr8327561637.62.1798100649341;
        Thu, 24 Dec 2026 00:24:09 -0800 (PST)
Received: from [192.168.88.8] ([183.82.128.157])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c12aed8sm7809212a12.27.2026.12.24.00.24.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 00:24:09 -0800 (PST)
Message-ID: <b541ddb9-a8c2-484a-bbc9-48b39c572e84@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 13:54:01 +0530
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
Subject: Re: [PATCH 01/36] dt-bindings: media: Add Qualcomm Glymur AV1E video
 encoder
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-2-dipayaan.roy@oss.qualcomm.com>
 <20261222-melodic-transparent-lynx-d9db8c@quoll>
Content-Language: en-US
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
In-Reply-To: <20261222-melodic-transparent-lynx-d9db8c@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Lk5fGWct4z3XS6VtX28wv0cRS3dg9T_F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMyBTYWx0ZWRfX6k1q0nndItGW
 SZ4TjsD80xLNF1bA87ZuU/NzzrhIsqLQotNyf5ctuWSd3QK6RIUy1zi19E/Z9F59cErIRL3luWA
 NaWqUkSNmASzkgeqAfBBqN2xQ/W3KdcnACmy9PaSlaTD7IYcspiaxyvcizELh3734B8BNk+pEDk
 yHQb2efqfxCGbJdULC2XBYRALA70wfiwLO49ONAT6EwnaeDMy2FKOLcWn13zd2z43O9lJQJDYwt
 fQCoz/FXnm0R063FGB32k+XmhH/HiqJ73gkW3pY1hXEEDs0MYYxeaU1IUiWcBGo9rNW2OKVa2Ea
 GgeffokPKrKJqAYj3JSm8RawITOkCB+z7eVrWut0yb2esm4FhEmpwwYoUuZzmXaq0jpiufcudGf
 MgOsDMEsCgGWya5VPa3EvKRlKFOdeRoKdagjHrxQRzk4Lra09QLwTlSTdtE0Twy5bdUJCrOYib9
 VecYyOKlV2DvRl8w44Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMyBTYWx0ZWRfXwobI+7L93wnq
 6ad/Dm1CDEiFIjBjUgFECgGC39Rftz6JF9793HObQRdx2trZDwyu+ntYhfCFLfi1k+RoqhXhzlv
 6Y/FRHYeboLlA80wAy/gqANK22K2t2E=
X-Proofpoint-ORIG-GUID: Lk5fGWct4z3XS6VtX28wv0cRS3dg9T_F
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2cd6aa cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=1VSHnFdfnKU9UjGYDkvCTQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=cw6sbYFnbh4AYX04eMMA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240033

On 22-12-2026 16:22, Krzysztof Kozlowski wrote:
> On Fri, Dec 18, 2026 at 12:15:49AM +0530, Dipayaan Roy wrote:
>> Glymur has an AV1 encode accelerator, AV1E. It has a clock controller
>> of its own (qcom,glymur-av1ecc), its own GDSC and its own firmware,
>> loaded and authenticated through the secure world, and is driven over
>> a host interface of its own, so it gets a binding of its own.
>>
>> The registers are three regions: the wrapper, top level and NoC
>> registers, the UBWC read client and the encoder core. They cannot be
>> merged into one, the AV1ECC block sits between them.
>>
>> The firmware runs on a stream ID of its own. It is described by a
>> video-firmware child node, which gets its own IOMMU domain; a second
>> iommus entry in the parent would share the domain used for the
>> encoder's DMA buffers.
>>
>> Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
> 
> Cover letter speaks about dependencies, so not sure what to do here
> because maybe this could not be tested by automation.
> 
> Best regards,
> Krzysztof

Hi Krzysztof,
 
The AV1ECC clock controller dependency mentioned in cover letter is already available in linux-next,
and all 36 patches from the submitted series apply cleanly on top of linux-next(tag:next-20261221).
 
I have validated the AV1E binding and Glymur CRD device tree on this base using dtschema 2026.12 and
the following checks completed without errors or warnings(logs shared below):
 
- dt_binding_check for qcom,glymur-av1e.yaml
- Glymur CRD DTB validation against the AV1E schema
- Glymur CRD DTB validation with CHECK_DTBS=y, without restricting the schema
 
Please let me know if this addresses your concern regarding automated validation.


diproy@hu-diproy-hyd:/local/mnt/workspace/diproy/dx/linux-next-dtcheck> git describe --tags --match 'next-*' --abbrev=0
next-20261221

diproy@hu-diproy-hyd:/local/mnt/workspace/diproy/dx/linux-next-dtcheck> which dt-validate
/local/mnt/workspace/diproy/dx/tools/dtschema-2026.12-venv/bin/dt-validate
diproy@hu-diproy-hyd:/local/mnt/workspace/diproy/dx/linux-next-dtcheck> dt-validate --version
2026.12

diproy@hu-diproy-hyd:/local/mnt/workspace/diproy/dx/linux-next-dtcheck> make O=/local/mnt/workspace/diproy/dx/linux-next-dtcheck-build ARCH=arm64 dt_binding_check DT_SCHEMA_FILES=media/qcom,glymur-av1e.yaml |& tee /local/mnt/workspace/diproy/dx/linux-next-dtcheck-binding.log
  make[1]: Entering directory '/local/mnt/workspace/diproy/dx/linux-next-dtcheck-build'
    SCHEMA  Documentation/devicetree/bindings/processed-schema.json
    HOSTCC  scripts/basic/fixdep
    HOSTCC  scripts/dtc/dtc.o
    HOSTCC  scripts/dtc/flattree.o
    HOSTCC  scripts/dtc/fstree.o
    HOSTCC  scripts/dtc/data.o
    HOSTCC  scripts/dtc/livetree.o
    HOSTCC  scripts/dtc/treesource.o
    HOSTCC  scripts/dtc/srcpos.o
    HOSTCC  scripts/dtc/checks.o
    HOSTCC  scripts/dtc/util.o
    LEX     scripts/dtc/dtc-lexer.lex.c
    YACC    scripts/dtc/dtc-parser.tab.[ch]
    HOSTCC  scripts/dtc/dtc-lexer.lex.o
    HOSTCC  scripts/dtc/dtc-parser.tab.o
    HOSTLD  scripts/dtc/dtc
    CHKDT   /local/mnt/workspace/diproy/dx/linux-next-dtcheck/Documentation/devicetree/bindings
    LINT    /local/mnt/workspace/diproy/dx/linux-next-dtcheck/Documentation/devicetree/bindings
    STYLE   /local/mnt/workspace/diproy/dx/linux-next-dtcheck/Documentation/devicetree/bindings
    DTEX    Documentation/devicetree/bindings/media/qcom,glymur-av1e.example.dts
    DTC [C] Documentation/devicetree/bindings/media/qcom,glymur-av1e.example.dtb
  make[1]: Leaving directory '/local/mnt/workspace/diproy/dx/linux-next-dtcheck-build'

diproy@hu-diproy-hyd:/local/mnt/workspace/diproy/dx/linux-next-dtcheck> make O=/local/mnt/workspace/diproy/dx/linux-next-dtcheck-build ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- defconfig
make[1]: Entering directory '/local/mnt/workspace/diproy/dx/linux-next-dtcheck-build'
  UPD     /local/mnt/workspace/diproy/dx/linux-next-dtcheck-build/Makefile
  HOSTCC  scripts/kconfig/conf.o
  HOSTCC  scripts/kconfig/confdata.o
  HOSTCC  scripts/kconfig/expr.o
  LEX     scripts/kconfig/lexer.lex.c
  YACC    scripts/kconfig/parser.tab.[ch]
  HOSTCC  scripts/kconfig/lexer.lex.o
  HOSTCC  scripts/kconfig/menu.o
  HOSTCC  scripts/kconfig/parser.tab.o
  HOSTCC  scripts/kconfig/preprocess.o
  HOSTCC  scripts/kconfig/symbol.o
  HOSTCC  scripts/kconfig/util.o
  HOSTLD  scripts/kconfig/conf
*** Default configuration is based on 'defconfig'
#
# configuration written to .config
#
make[1]: Leaving directory '/local/mnt/workspace/diproy/dx/linux-next-dtcheck-build'
diproy@hu-diproy-hyd:/local/mnt/workspace/diproy/dx/linux-next-dtcheck> rm -f /local/mnt/workspace/diproy/dx/linux-next-dtcheck-build/arch/arm64/boot/dts/qcom/glymur-crd.dtb
diproy@hu-diproy-hyd:/local/mnt/workspace/diproy/dx/linux-next-dtcheck> make O=/local/mnt/workspace/diproy/dx/linux-next-dtcheck-build ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- CHECK_DTBS=y DT_SCHEMA_FILES=media/qcom,glymur-av1e.yaml qcom/glymur-crd.dtb |& tee /local/mnt/workspace/diproy/dx/linux-next-dtcheck-dtbs.log
make[1]: Entering directory '/local/mnt/workspace/diproy/dx/linux-next-dtcheck-build'
  HOSTCC  scripts/dtc/libfdt/fdt.o
  HOSTCC  scripts/dtc/libfdt/fdt_ro.o
  HOSTCC  scripts/dtc/libfdt/fdt_wip.o
  HOSTCC  scripts/dtc/libfdt/fdt_sw.o
  HOSTCC  scripts/dtc/libfdt/fdt_rw.o
  HOSTCC  scripts/dtc/libfdt/fdt_strerror.o
  HOSTCC  scripts/dtc/libfdt/fdt_empty_tree.o
  HOSTCC  scripts/dtc/libfdt/fdt_addresses.o
  HOSTCC  scripts/dtc/libfdt/fdt_overlay.o
  HOSTCC  scripts/dtc/fdtoverlay.o
  HOSTLD  scripts/dtc/fdtoverlay
  UPD     include/config/kernel.release
  DTC [C] arch/arm64/boot/dts/qcom/glymur-crd.dtb
make[1]: Leaving directory '/local/mnt/workspace/diproy/dx/linux-next-dtcheck-build'
diproy@hu-diproy-hyd:/local/mnt/workspace/diproy/dx/linux-next-dtcheck> rm -f /local/mnt/workspace/diproy/dx/linux-next-dtcheck-build/arch/arm64/boot/dts/qcom/glymur-crd.dtb
diproy@hu-diproy-hyd:/local/mnt/workspace/diproy/dx/linux-next-dtcheck> make O=/local/mnt/workspace/diproy/dx/linux-next-dtcheck-build ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- CHECK_DTBS=y qcom/glymur-crd.dtb |& tee /local/mnt/workspace/diproy/dx/linux-next-dtcheck-dtbs-all.log
make[1]: Entering directory '/local/mnt/workspace/diproy/dx/linux-next-dtcheck-build'
  DTC [C] arch/arm64/boot/dts/qcom/glymur-crd.dtb
make[1]: Leaving directory '/local/mnt/workspace/diproy/dx/linux-next-dtcheck-build'



Regards
Dipayaan Roy

