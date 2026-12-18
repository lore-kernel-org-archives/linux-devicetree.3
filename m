Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603286;
	b=J68tJDbjd0HInkvnTYurdLqLEqk0oHROeHWnDwEjNGFnW2JokGe/+uvF8f9gnlg2QuKh
	 wyNLuBdi/jnuvepeVwUM6XoxQl/rAKWZxYOKNRt0uHtVCYTMu1QyBVsRDVUB7P9Oz9wkz
	 qI4vIMu2tF3nZ2ugXho07sV7fnP7YBhB80PTZcxakM2FHGjAqfC6Gjne7Xep9P2ombkVa
	 UDPX3P/5MiRor+EShtDpybubKkyNncKwh//6wtEibaqS7RiXiYXi5yfoLkef4YEOMRS98
	 aE8TUbzkJQDa21sueKRgn6IWm9xTgkFk5Il5ZXU8Vxnlp0be2UGN4MiRMpl4JC4BD8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603286;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8iiMBihP2gU8msPHomMi0yxEpkeYsix0eLqVthj6DSg=;
	b=dSgwPZeypaUivUXODGkCGhZPSF5xwoi8IpFmDppV0tXmfESlYWPMtCNppdoo3m3s7an0
	 p/o22II2k3CKMdxbV/OLmg0PUph8H2Q5PvGDgn828pmo4XsqJmxiVknAqKBN8ChiXvOVD
	 vq49bse4nUt+CiP/X2fblbjBhoyGnmIRnIy0ZVWuaGrkq0yODIOjYSZyn+6l5p4TU+El0
	 kkFNw2ha+4r5A1fPUVr+UE/CcAxFLe0YDRqY4x8U9WYtnvAuckses9Zb0vG8PhJjM+3Ch
	 zlwcuyQTzhknwX6FxHSO4myS/z8RCV/fRyseQNbx2ZoyVei+c+7QQQAWWUsHUJ/gtUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NCIHwS4S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dRyk3h5g;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BFB606A32F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26BFB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NCIHwS4S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dRyk3h5g
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfqjD2454433
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:14:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8iiMBihP2gU8msPHomMi0yxEpkeYsix0eLqVthj6DSg=; b=NCIHwS4Scd1US/8U
	VjDuAUqK9bG82ZdZcjY/uTSNMqu0WcwUnFKr8qwWwH9HxvH5GpVO9W6xYK+7bpUr
	GehPpl/RYF/k6e7/12rhOBNSjY0MobBnqhFxDpJfUvfFT7dyFaMK+V7NSZLFCKy4
	/FsOvUWiZr6HVA6883dughnKUjlBuZmNcfamJE8NljMzLBz4AnhBahV/Z3/uoFbf
	As8SHj0CGbXdPwctjitivU/aX0Jp+HB7GgEpehyHTW5vi311nmVibCaXSdJIipBG
	sKTgy3Fxlz7AK1vYou+hyxih0Br4oQZo3uhXcmvnszKe00qNXpikrlRvBfqKjzwV
	yfGBCw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp1wm0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:14:45 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f1210f6638so127462e0c.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603284; x=1798208084; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8iiMBihP2gU8msPHomMi0yxEpkeYsix0eLqVthj6DSg=;
        b=dRyk3h5gEN5QC1ONspySQoT0VsDqwm8gfGe6BvxPHjSGz4C46gEHlR0AaaOCSA31di
         XiUNUEpyDfjKVf9DxxTXH5zgYxYeOgRlcChpYsVoo+n3X4BduvCLCWPbMPlxUIBn+XB7
         eNyxsCB+PQAIKkjdUBYVE17a4Yq3kxvKN2z843Vw7j0mEBcSXZIiq32gsoAgyLoxGGWK
         uPIJVenPZaXeC7wqWEVhj/ACSTMnBjXLESA1Gz+NmmfGOpRMNbrlwrLfTwpDuSNC3/qK
         n9Sy27ulskbjL5+a2avYM4U0gk1XhuyLDhmCUQP3bL9HL3vZ6kaVe9KFoABwxMu8I2wZ
         OB3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603284; x=1798208084;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8iiMBihP2gU8msPHomMi0yxEpkeYsix0eLqVthj6DSg=;
        b=PYkh3GNY7JzyQIA0dlupA/HdylaAHXkU9L8PH1xK3lUfLX4O/5aplioKSuvCzZftx+
         dC2BLKJZZJrFyxFnpM5/vhVtPAWw2csMhYiFkrNPd0039mdmI7o6rBEziWQwirCL4CRj
         FDV0Wn+CRL3R6swOBntG8eO5wNOd3GeYBQ59F4n/DmYIsf0nGz9zwXNfD3/lsE9dlrdI
         Wt//US1JOpoXDOA4WGFZupC1+/naglLrWP3mGzHCtSDaDyXpBMAEzZH3ddp1YZqSr97Q
         LxXpSUcmgnKcIAaYf+vfE2J/xhdAzbosOtgUqAfdykIIL4TGNFgOPvD4x1wZ24u/Tpqy
         jlYw==
X-Forwarded-Encrypted: i=1; AL+hErG0ykD6CcmrRQb26gmMWQYLj/GhABgmsuLpGce2hVSt59zh1ZVzSuWuTc+wmQt+xuXwRuqUhECKnWrg@vger.kernel.org
X-Gm-Message-State: AB4q+uEAhLfGGVtocWg206H2LPwRAQmsX+zcNQ/+BqzS12xlCHfGIX3m
	Egy1WRSZPJM+qdbr3GntKmitauahxHOHkQWLCbEUANjtzASwYbR+S8Gr+oIgiloRJm11MyVEIPF
	kNOYskuOlZ7uORdJUL99unbuxwaabMIcDajy3T82qjM0OeQMYHBxcg8tu302wEJtlKF4dfYGT
X-Gm-Gg: AZFdTZdmt1O7AsO7FV0CdoMhIPO1fHMgX6G5YQBs2lxZAKzw10/+czEQoG+fSzhP01K
	bSAllms15VoxUazvdKrn5mHhp389ZIk0VzX3vPAF5F2sE6kZiiZT+++dQEBWTc71ichLlmD+FnL
	Q/7JTKSsamvaUEJjBQY4A9z5LTCEWbavY39NCC/rqEfLfDsgMaSyAtqs2SHUNMNZRMti2ufnwmn
	eqzY17KwTOgo3+L2RPtaB4LNx/Z8EuWPv7+oHKd+oBd4HeqQ5U5N+deIawnGlym8f3UeQqSBrfI
	GTK4tcT0NP+QoOi4lyxbWUHVsb4BHe7EfFlwq6KzZD3CsmAmB7glrIIH14qEHIl3+CPJUlkJV9H
	Ytv3THFQY8TOonwniWaLOqE2ZsIb1qAcGumutiO26HMGrLdrOaRpqLdPRPo31hrdJc3MEIfmvu4
	Z6sVo7IA==
X-Received: by 2002:a05:6123:551:10b0:5f1:be08:f35c with SMTP id 71dfb90a1353d-5f1bfab4521mr3116321e0c.1.1797603284455;
        Fri, 18 Dec 2026 06:14:44 -0800 (PST)
X-Received: by 2002:a05:6123:551:10b0:5f1:be08:f35c with SMTP id 71dfb90a1353d-5f1bfab4521mr3116290e0c.1.1797603283922;
        Fri, 18 Dec 2026 06:14:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56be0a56b4sm62748866b.31.2026.12.18.06.14.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:14:43 -0800 (PST)
Message-ID: <a0848da5-56cd-43fc-b1c8-76a31b2472ec@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:14:40 +0100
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
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: eliza: Add CoreSight debug nodes
To: Jie Gan <jie.gan@oss.qualcomm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261209-add-coresight-nodes-for-eliza-v3-0-27c6c426b49f@oss.qualcomm.com>
 <20261209-add-coresight-nodes-for-eliza-v3-2-27c6c426b49f@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-add-coresight-nodes-for-eliza-v3-2-27c6c426b49f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Gz1OfjZtEBSW_0F42Sgl83oPV9q71Lwr
X-Proofpoint-ORIG-GUID: Gz1OfjZtEBSW_0F42Sgl83oPV9q71Lwr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX1cgrvGHvmCCc
 /lqX0Ri0DUWZ1WOa2RDq0qX05dvf6x3QkAhf1X1hTfpNDoy0RwhOQLqGqnRfS3d8CQDypVZvClP
 hPLSWk8bB1h3FABSfIoamPN0zxEON1baGt6RHp8R5Mq9Iq9Fv6igM3qOz8qNJT4X8GVanlsaa1e
 TyuwA2a+erTGPrGJipyHBSHWJ+EdKI3O3cRcZHI5ifAcUQ2M+Kz4yiBUfKJLK/zrTXj3IzXVKHA
 6IIi2WP0rWNZ/q0YqO35qUDPPbB/zhAH5XGfbBFtPo5UGasdbphegbVQsJZ7fs1lfr6Q5szorf8
 p0qo5KMgJNkRD/NxM1wL99gYE8onJFhO/D/V1+wnVsP63wecfvCi8BqsvPfh3redLumM9mecWz9
 ATn1cHYXemGKwSSZzptubFJkTHTmBYcLVYagNI4v9xENrZ8u7eFQJT76sGszmmaW0Qvw6pFvG6n
 A3h9zB5vGlfwF6n/UKQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX4OlQx1Q+6HKO
 2KxtHQyuQfCmH8js+g3gSbGyWCs5dEA3XASvBdlgvivAqqbpiA+e8wmI6itjB6bGnslcf+1yCJK
 ufwst4ZAU1CCwezeHWl2MZzH7GjtUWA=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b253fd5 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=wkgjK99CwNVckLCYi8oA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

On 12/9/26 2:44 AM, Jie Gan wrote:
> Add DT nodes for the CoreSight debug and trace subsystem on the
> Qualcomm Eliza SoC.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
