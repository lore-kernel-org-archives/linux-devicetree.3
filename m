Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222541;
	b=4sV1XB1zhcbPHbxB7VsNwsNizSLfvtt42+EonulYtTgKsEI8uBIsN5czZViP5sS7F730
	 IDrUaq1evzIdNUb9yxtGCebT6rTuOT0Bc3qWvsyLK4czNbpmw87hs5QNJiDbFmcahWjVg
	 hAEXRRVp0rOS8VTzSp/hWv+j/zS1wDkGfhtZWkIIemdtTVdrDhWLpC2OcP91kwgOK5tny
	 Ua4zHLsvyhJi5xs+B+MmsdK9TkNxIuodf1H3ITAENCtt4wZ1CAnOR+JwIKME06PKTPgxx
	 Q985L33dfV8Yco1NDuBmXZ+9ivASU2v6l+7h47WlQNuKmOu2JfdcdNmyG2OkAOLScTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222541;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CzUWTi10K65jC0pLxNJMI0HcYoUfZsHre1Gdkbdg1uQ=;
	b=ia2tFIyH9sok6K6x6q6me52z0uDY27PXtth9+N4uQ8+9iCZzBAntL6qaSJd7qGqAZgZi
	 BjOFt/5BphjLG0R+V+qVf7vsfDKMDOchWli4WWr7N7u0rpi8T33DYnjLJsbwCkJDYZTco
	 /XzFr6NI9Lywej9bBvCcPqqNfvV5Ko8Iu72A/BmeHc2ExDpPL6jFM12qCsjMdz70IEgxM
	 aphX6Ht/Jowu8twvQCmAW648Z+UzBsOzGrbfm2b5AUM8oZDFCgOe9qTArmOqkdotx34xO
	 8Ovvx2iFR7fnynJmiThBIA5RER9vURv/0bcpgoJAdeAa2YuAOjYACOKWqLxzPq1yw/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0JzXMHi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Knk2XAz3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABEC606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 14:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ABEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0JzXMHi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Knk2XAz3
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQIZL3414229
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 14:42:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CzUWTi10K65jC0pLxNJMI0HcYoUfZsHre1Gdkbdg1uQ=; b=f0JzXMHiXQpe/aHM
	BJ21bwiwT7AJjA3seCWlVEq+k7TMIS+VgcQm5PbPFpcYN1bIQ0swMA5vg9pXkqI2
	v+E0o1GCDBhK3bmPEDxoTD1CbmcM3QxjwBwJ7mfKCnGkmPXia+yY8RE3r9m0hhi+
	uSTme6sInSshP8ZS6+X4jO5sLje5wLDi7nl4Kli2n5LSYzeCCCeiZJwa2puSJsPt
	jgFw/mGvCK9kYOD2H1nZZQDNuvBIRpta822XCR07WnKbhtgUNjlFsWMNjOTyhIMQ
	96/NDZXrcw+asWqSy8d2JrwsJGPGRHMLaG9IIfXZc9XWvlYlcfqvFrDFlZq8ssGQ
	zxWIVA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jam9egash-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 14:42:19 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5ec78f43e7fso693217e0c.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 06:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222539; x=1796827339; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CzUWTi10K65jC0pLxNJMI0HcYoUfZsHre1Gdkbdg1uQ=;
        b=Knk2XAz3Kd0ZFoD+lF2RrLVAWOYgAIQ7ePlCVRLe22BEDBY67tKM1ff8Loio5vnOLv
         bW2Y+B6G9BlTHOF0BPHzKVL0ap376rMFPQkKN1y5//muKIyhvYk7qbGLefo1cAWUgu0s
         GpMrzIKijIkWxKX0Cra7CO4rEURytB/crmotaTMnINwXU6peca7RirivSvOx8VbUpVie
         ymkP0w1I9yrLywww5Ej44wCgyMOe2uzTtmUlmGwS52X1iLMI06nKU7EY7g/Vxie0YvdJ
         vizfGsRu/ySaUjuHzGxy4mN/Bno+Vg6fvpnkseiScARb03k6ueUyEhbtQiakzCZcutl0
         Xaag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222539; x=1796827339;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CzUWTi10K65jC0pLxNJMI0HcYoUfZsHre1Gdkbdg1uQ=;
        b=g8mekOG3NEd6IECeSgoQ3VnlTR7zeGSjVoj+wGaEGA20YKzrfBqufumHh8eMDqVpAg
         xBI3ry70EJmuie/4VDEEIo8pUU6Ck7uoyz15KseahNK23d/1E/odI8bkp5nx3OUoVNlv
         r7BDhxAq1P59e6sos3MnZ++uCanqV+WapxSG+JhbYgi/ld24/peXghrzztxeE5RvJD54
         hbl3dPLg88AWnqCOoT/mFUr/LYJ5YlUAEt4xR0mBDv9+ZGYgeWsjgS70a4yS5LWOS3bd
         9bRdrSkysOZkv08mBG+bCn9aQQd2Khz2WcRjCK56WNJGqXOnOLjsvtyegpD7IxeK4/7X
         BoRQ==
X-Forwarded-Encrypted: i=1; AL+hErF0dwMOYzHGPLo13btMhDoGW64PyUhSmu07K/1wq9OFFk/SzAhTX6yIts27F12rTuiuP9z/DhHT3Ycg@vger.kernel.org
X-Gm-Message-State: APuU4Z9E9tc8jFlYHJOLlyPx8jTD7WErHIKuULnyNaD1xeNvSSp7jvYb
	mBKFEvjLGDmn1rZuDYB+E+455vrdtUzylkvI4Sgx8eG6GV9tih15o6IKOpdTOrhlEGLPp4IHRIw
	Yg3o716ooLhT5X86hgo5+JQD9ktRwEpQ6hnr2UeBSgL4dKIlY461+nrZSb85/5MOM
X-Gm-Gg: AZFdTZfGrPsIo9IY+S7QRB6gC/VYJiCmUu29OgRKdkB7dHq1iDT5dNdM3L/RPvFx5Ob
	Kq28N6aDv0pnp+uP6wGQPU9XIqUCmqgoC93T2ICeESN5wF5IyjB5qNg3dd1joa6XsEFHWyO3EHt
	Wlw+lrynXw2bTnRMfTpR/pXG8mfpv1mFWatcczsxF1ldEl8KdzTctBq8QA+fXmMaS63ypKeRkbw
	i/HVBhfeKlMKRhBSCFwZZchhHTjwk3nJE5VBOHie8wtjzHt9poNnc0O/Egspz0CcF5OYRivbg5m
	ZYGScRmv9EKn5yPbmp4AeCeEYtus0ICKqPgx2QPCrvTAAtG/bFF0N6I3c5Ubt9xaD9bYJUOM5U8
	akxjBEVHFfDwKZSa9iPmngNFmjkdXNMQ1xr6CAnO0UCxgGbyqMivQPLL5cujYZJy0CbrVsQ==
X-Received: by 2002:ac5:c00a:0:20b0:5ec:afc2:c0f6 with SMTP id 71dfb90a1353d-5ee8ae00500mr33419111e0c.2.1796222538724;
        Wed, 02 Dec 2026 06:42:18 -0800 (PST)
X-Received: by 2002:ac5:c00a:0:20b0:5ec:afc2:c0f6 with SMTP id 71dfb90a1353d-5ee8ae00500mr33419067e0c.2.1796222538169;
        Wed, 02 Dec 2026 06:42:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdf022sm1337596366b.67.2026.12.02.06.42.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:42:17 -0800 (PST)
Message-ID: <4036a4cb-1c03-4b90-bdf2-c6b10a99054f@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:42:15 +0100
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
Subject: Re: [PATCH 2/3] arm64: dts: qcom: Introduce Seca SoC
To: Yadu M G <yadu.mg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
 <d92391a0b2ec19bd4d8ec0c4eb988cb0c8176b28.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <d92391a0b2ec19bd4d8ec0c4eb988cb0c8176b28.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfXzVp+pmQ+zGup
 +BrbkzZ9IKwRHI93WaA7JxaF21lKKkZDJH3abIfvHXyDTXGRSgrwCJddQzEHedK8Fi4JJ42ob+U
 rcjTu1L6id0xDphOJWCFUYsT8icCspA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX3b4+qyObIso6
 xCa4l6gp4JsATk+qcqberyIqwO5NG9WGzQpUv/H1kJSlCqIapiJjjXfS2l9lOLRsvRj0yviRC17
 LzmE9USJWq681LwERuLq6rSNIhdrkqev2l1sp7SbR9D9H2qxI4lgxsFzuPKm/boAwBtUGGA6RGY
 rlBwHpSO6N6kRqQ39WEiigG5snme9ryqbJuEXx/930ZFzTXNR8MBu0FlXKAO4A8DYCAVkChELOC
 UHFIsNOKOBhOHOBWIN5Jp5QImSEKJui+lAa3rl+rkV37JVQSgz8zgqB84QmHj4JzXH5mRpQ94fb
 lCeKvyWvw6NvyfLX+x3ZIDs9TYMosE+Z+8HOTSVunuqDd0LwIR3a9G/B3CbS/lhOHbkqCGV34MJ
 vquMMYw4DFtx/NsvJLZwwcBZ7CJFkCrq9+O/8SwAyLqtjyDkIsArufvOj6fQ5Pw92w10QA9Olcn
 UDghQet6poUs6XNJlVQ==
X-Proofpoint-GUID: HXSNkdmtWYolm6uPPWCQocuMweGq7MHs
X-Proofpoint-ORIG-GUID: HXSNkdmtWYolm6uPPWCQocuMweGq7MHs
X-Authority-Analysis: v=2.4 cv=NZdzRGD4 c=1 sm=1 tr=0 ts=6b102e4b cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=5Dy6X8DhN6NDOYiQWHkA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020058

On 11/24/26 11:55 AM, Yadu M G wrote:
> Add base device tree include (seca.dtsi) for the Qualcomm Seca
> automotive SoC describing the core hardware components:
> 
>  - 12 Oryon (qcom,oryon-1-5) cores in two clusters, with PSCI-based
>    power management and CPU/cluster idle states
>  - ARM GICv3 interrupt controller with ITS, and PDC
>  - TLMM GPIO/pinctrl controller
>  - 6 TSENS thermal sensors with thermal zones
>  - 3 APPS SMMU-500 instances and a PCIe SMMUv3
>  - 4 QUPv3 GENI SE QUP blocks
>  - IPCC and CPUCP mailboxes
>  - PDP SCMI channel and mailbox for CPU performance scaling
>  - UFS host controller
>  - Watchdog, TRNG and TCSR mutex
>  - Reserved memory, SMEM, CMD-DB and firmware SCM
>  - PSCI, PMU and architected timers
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---

[...]

> +			uart14: serial@880000 {
> +				compatible = "qcom,geni-debug-uart";
> +				reg = <0x0 0x00880000 0x0 0x4000>;
> +				interrupts = <GIC_SPI 373 IRQ_TYPE_LEVEL_HIGH>;
> +				status = "disabled";
> +			};
> +
> +			uart15: serial@884000 {
> +				compatible = "qcom,geni-debug-uart";
> +				reg = <0x0 0x00884000 0x0 0x4000>;
> +				interrupts = <GIC_SPI 583 IRQ_TYPE_LEVEL_HIGH>;
> +				status = "disabled";
> +			};

Are both debug UARTs?

I2C and SPI nodes should carry #address-cells = <1> and #size-cells = <0>

[...]

> +		pdc: interrupt-controller@b220000 {
> +			compatible = "qcom,seca-pdc",
> +				     "qcom,pdc";
> +			reg = <0x0 0x0b220000 0x0 0x30000>;

sz = 0x10000, see e.g.

ce4014c27071 ("arm64: dts: qcom: sm8650: Reduce OS PDC DRV span to 0x10000")

[...]

> +		watchdog@17826000 {
> +			compatible = "qcom,kpss-wdt";

This compatible alone is deprecated, we need a SoC-specific one

Konrad
