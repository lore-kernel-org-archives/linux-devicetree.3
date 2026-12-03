Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300620;
	b=X/NphkoOlneAo9HW1mu46LvEueXdv03TbHrlNaIOxvPQ8BmZ4a29/S6G6njUOFdU8VZo
	 4W6mkWXqiGPToEf7Gb6Mj5y/IOwbiWUst2hPISsGPpDcD3eKHRxA/VSmzifU6fZFJUa8C
	 bbgOp5VYfpY0ZDs0R8hD2EJFGhfeKiC9R74iLi12+EbHaFZ+YkDQ584983wri0B1yvYag
	 n78Luthr58GNoh/Z9Kqvmrc1vFWNW9xDcoixYs6Aj1k30OuIVufREYKAS5dcFvfEylJcO
	 6xBaCNaDkOlz3K0ISuLmZfj5naPrFxB8kGJXjNrtjTLAB+Z5kAvBhGg7fseMuRvcePA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300620;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3bOAASAM8dpBIe2oear/AD58v/Z09FyIOBrFjR1hp0Y=;
	b=oowCQWq4b8KyUn+3iEtT1Gh1rifJooDvU0n5w6B5In7DYrXxt5cU/290dB3u8Sl9vOo/
	 +/Uh8NacmxkhvpG5zNsv6GD4Mes7Lg4veaw9kt8ecS72Jn4Ky92rebXWp1Mh3YGWD5VYx
	 IOKZnZtvICZXO0yWtYxwC+pDpCacj0LOPIXKlASTZ/KjqGERz9vPC17S822Dwuu0MLr8i
	 43LF4tmOP+jtV6r+Qxk3C8P4fwoIKhubDELeSB1R1zaCkugcOi44TYvVXssvHRGja5Exr
	 ZHc/E7XnZvqkz1BqQRQaypIhAyOCH5SCJq50mdBU2rKzb63ERUWsVcCwUU9Tq3pyHbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IjlunB6C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bmYSPUiw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83EF606A33D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A83EF606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IjlunB6C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bmYSPUiw
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG8GK3965854
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 12:23:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3bOAASAM8dpBIe2oear/AD58v/Z09FyIOBrFjR1hp0Y=; b=IjlunB6CgYL88ds4
	qGnEICXuN01l7X05gua5vMAB/48H882qz9HlBAseczjInyYs5ITgAtw/IhLUy2iS
	JkytkiJ/3X1Hn+7aUXTOzK2sB72lEH9Txdytv4ROef/3VxBrgG3qChVX/jn8PI5y
	n0tbd1dWcANjBI1DT+yX9yvfbQBgkoe5VXRnLUVmpTJtvGhkvBmUEYggi8BEMF5C
	EPYeieYHIkKOsDdeCsWckryd8HfUqjoRx+aCs53iEKZJYu4tGKbz1ilRbSRKTh+B
	IswKLo5R5rN4mVNav4NZL6sQVra6vfvqNw+sXnQFquGRU/FASqzEZt5x9R46gWwC
	3e0/qQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395hg4v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 12:23:38 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55cbd8c22b1so23614661cf.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300618; x=1796905418; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3bOAASAM8dpBIe2oear/AD58v/Z09FyIOBrFjR1hp0Y=;
        b=bmYSPUiwKakF5qC4MUy2E92klhvMm5JZfHN39SRoIo6ZWZIHh8ctGYaJms1fWAbSqO
         2gjoQwa3vYFrAcE793sC1CZijntb7XjleBAHaKzxOPlCSf2rBAXyyCBDiPuUSdh+XY8W
         G5kGFBCNK7k+Huupum8lBplkv5v5EPDJJ71dyj2ONlQisk9/UGsDhszviu/dnpRRlgQG
         jhYjOnN6ZERgIJMMlV4K+AbLGJKSirv4V4b2caTK1PyRJpllT/qEdkeRUeC8pQeL9/Oi
         ly3rkzN+LHt9HwbmFs2VhnBGK9Vwxryp16fTZMtSQA9c9eNKkjp/07yC/ECdk+vpCgFW
         KbZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300618; x=1796905418;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bOAASAM8dpBIe2oear/AD58v/Z09FyIOBrFjR1hp0Y=;
        b=hkgnzCWwmej77Subfww6dTLaD0NRTXg7p4kJ+m1QjO+dQeA5MfDZwSg/jaQ7LXLMLq
         kX5TfpaTlzvUBnnVxrWBmMHHKowqzuZTBg50NHNvB/kon/CeaTAwXu1vxH25oy/xv39t
         Xj/kutp5p0JlcPoer0ouKhnFYgp+AoUU7BRy8gtlIFIEeg5oXclxVylPDeLnhSFwuotP
         hVMSANQvNw82l/XhEg1YNjopLfMgFWvOB+8aNY8670DD2yFu6VjgO1CU11ANbC4eZGWk
         JECsCcRP3V0sVzSITDciF7agQSNS2oURPI1wvm1/NZaNv0PTfkKH5xV4CA06oTxnbVCO
         t1cw==
X-Forwarded-Encrypted: i=1; AL+hErE1Pdt0SWXELI8UURVE16gYTNudumdPDh28ylG5zL6dTHA9lub28d1ctEmucg8114TPGyZ8x4XyCrEy@vger.kernel.org
X-Gm-Message-State: APuU4Z/TAzqUUgYd6a0H5S2C9c3f08hTif7k/VNee2Ql0w1j51IPqYW1
	NQHhH1np5Iueo+RSASDmjXRelIUPF4Z0xyRFhk80koT/KGz7LDoK5VOKMd7e9EsFIX3/Er3tJhp
	zTwQpyrKqe3d1K2GlvYHI/BB/eHmY5DXlnQU6MqTlgYmNGzEOUvJgLBWv02BxfZal
X-Gm-Gg: AZFdTZdFv/w4ajm5Mx/fWAJluRpNqD1OUa09FHKwmFHBPLpSprQB6mgo73F94X40Mf0
	14FlKUFySbEc+DTpxApQlwzcJT/4e4jwNVgtBqGs27wOOeEpQbjz/Nr9R6vTjchgttDdHP3Gir2
	SOAGOcz/oa88r9bedSfp6kWr1ruj2iPDgFbm8XuIah8FZ6r0pb9KofvyemSXca7JqUhaBF/o2MS
	jfjAZFGkdhSDIAMlV+K70u8RUZjth4BTxQYS4kivSGFjSeAkdtAuIlfQa3I4dRjhZz/RMjAFt6y
	zvkkAuXtnlr72gNqrVKVn9ofpsNwSLhTkSXNlVTGSKSQLxURRAgTRnIT7IOysv7hyYwWn3g3b1b
	zjTMl4VPsVGrpD6TY9SV7WoXaLqKQNVHnh/eNiZCWU8JXfxbjQI7Bd6/UNM/Q4b2AoCT28g==
X-Received: by 2002:a05:622a:e31a:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e2ab58127mr17873511cf.5.1796300617742;
        Thu, 03 Dec 2026 04:23:37 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e2ab58127mr17873141cf.5.1796300617196;
        Thu, 03 Dec 2026 04:23:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37109c58sm16885631a12.33.2026.12.03.04.23.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:23:36 -0800 (PST)
Message-ID: <99e8624f-db2f-4782-b1cd-f5ffc2db5aab@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:23:32 +0100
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
Subject: Re: [PATCH v5 1/2] arm64: dts: qcom: shikra: Add CYPD6129/CYPD6229
 Type-C controller support
To: Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261126104201.1613183-1-akash.kumar@oss.qualcomm.com>
 <20261126104201.1613183-2-akash.kumar@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126104201.1613183-2-akash.kumar@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b115f4a cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=6e8MmgHl7bhPx4PqbOAA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX/gSkvk6IsonB
 ZkusY+NYUxEKG6Sj8ZTAexfD05jnUt8UZBfu27JCe14sbwWitf2MWwmvSn73iGaUSANP0AUrX4k
 GM3FvZx57OHYlXJ75dZo9wyRexfMPgmYmy7ngU0iYBX0W6Vch1/xrgSzefDY/q1Md+o3MuUJ210
 ez/Ier+ai9THt15A/PWBwj30D0mSkUlazZcU0siHLeOouK+q+KdkBFOqHJ6YbDQWdUXSAkEyubQ
 8/wn2/0QoTFtcqevkRsVhiQCa8XN84wQSZpHA2YyhlIklI5OiAytgXKdt/pTTvRr5Q8nzKgHWyG
 xcKK4pkALHMyYTO10DfjrErVxnURPj+6/+WE6Zc4Y4y3moTQ01kjfxtghb7CBtNplUdzSAku+Yy
 QNmwykPSeh2j9XkeHgUWq48oeHWRFpnRKDWhfG2j8Npil/tI2KHKK5mWJkyAvkGrur6dT/N2alK
 1Lz87G0LYbRxcDwlhxQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfXzyAo0kzxHF1b
 pPRlDLx/ctbOf3S5hFCZ6NdIHIVjjMYgaqF2KcYipGGEPpKIUXkI/VwupFcleOaGvTUSbOin0Iu
 oyDYgjwzxRNNuYDIXmZmt8wkL+A7ZhY=
X-Proofpoint-ORIG-GUID: n5-JsKYr5JC5mD9Z1MTKtO1LsnCmQidw
X-Proofpoint-GUID: n5-JsKYr5JC5mD9Z1MTKtO1LsnCmQidw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030049

On 11/26/26 11:42 AM, Akash Kumar wrote:
> Add the Cypress CYPD6129/CYPD6229 Type-C PD controllers used on the
> Shikra CQM, CQS and IQS platforms, and wire up their connectors to
> the corresponding USB controllers.
> 
> CQM and CQS each expose a single USB-C port driven by a CYPD6129 on
> I2C3, connected to the HS-only usb_2 controller. IQS exposes two
> USB-C ports driven by a CYPD6229 (CYPD6129-compatible) on I2C3: the
> first port is HS-only and connects to usb_2, while the second port
> carries both the HS and SuperSpeed lanes and connects to usb_1 and
> its QMP SS PHY.
> 
> Both affected USB controllers are switched from the board-default
> peripheral-only mode to OTG, so that the role-switch framework can
> move them between host and device roles based on the data role the
> PD controller negotiates.
> 
> The PD controller's interrupt line is routed through a TLMM pin and
> marked as a wakeup source, since Type-C attach/detach and role
> events need to wake the SoC. On IQS, the 5V VBUS boost supply is
> driven by a GPIO rather than a PMIC rail, so it is modeled as an
> always-on regulator-fixed node, matching the existing boost-supply
> pattern used elsewhere on Shikra/Purwa. It is left unconnected to
                                   ^^^^^ ???

[...]

> +&usb_2 {
> +	dr_mode = "otg";
> +};

OTG is the default value for this property

Konrad
