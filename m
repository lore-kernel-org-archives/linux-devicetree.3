Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436897;
	b=T71/az9733VgFJ5eYw5Q7TgGdrkHa95B/jnawzw8GtmpEqV51L1C9XnJdGqWIgFB34TE
	 dTjZlhXUzpV2oGLQKOkiGJPaE1BrXVNTgWGZl2hemOrV9VuiAI8d7mHAOhw94SjRpiXH9
	 DtYDeAH8DctPpTG6s6tYaTacVyd3XY4WSDEpJtVeUZhXuG8JE6u1bpIqWdz6/CMf7zYQo
	 JCPuf1k1hgyivT6tziDOO6WNgKO35o7c9GtRb9w2nD8qKVCwlZBef2kD3MuY/kx/aQk9R
	 gtIIStCCnMwUM3MgU7VwafeiaNcsHh5cBqhhwR/qkJOdruQ26hVqR4bW7qG6f7Bd/PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YAORRSiknMglsPiwLjf4ww2bLAAoMWGalX5W3ytsZWs=;
	b=mcNWFB7C7QoWIR3dx7q83veh23E5+8vLz55GlQDt2UKROd/BKBGE5sxWH9x59dEmvWVH
	 FlNnm3kwF9Lq7pnMzP+7va1xTbngaJPt+t698DXYhT6KLqQ6F/b4MYfOc9sFEVqmODnjN
	 xW8qA0fTTMyWLejctcfCuxK/9l/Mq83s1rn1EEn45taGdrmVww96nrerSqhDw652N1/jz
	 TAYZiaHHRyBsXnaixCWlDOf7PFY3rdck6pr6CJtPXoV7TAc0vP2+4EUi7UkRlPE7fMlms
	 hlyMcSxp3uPvAlwcMTJmcplxyE7ZdsfWpdsmh3LDlXaAE+/0uj4otoCjLiIa0vJ05sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VYG+hwN1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ykayg0dy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E8A3606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E8A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VYG+hwN1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ykayg0dy
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFopm12893204
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:01:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YAORRSiknMglsPiwLjf4ww2bLAAoMWGalX5W3ytsZWs=; b=VYG+hwN1HiRwMjwr
	QSRjOghP/BJA0XpggeOacS/Ic9cLv+77ne1Vq8y4SH5OkZOMzXn976xPWWu5cIM/
	HmgUspIbE21ihcJmrICIiso2zHt80n/fiY92199kPrNktnvvh5I5CUSiMMznC8Bs
	JkW4KdwFUk0+vMFfqYnRNIdeW+naq66IiuygN9CUUnJuHANXSo/O0S3oUStCl2vy
	iqBXsIBO8S48Csa8mF84L1lxf3gBevQarIvIzxllftWvplhtSP+pTSsvVI7bp46J
	C2cHgrlu1BJYXaPWiD/qyXs5Sph5O2gvq3uio83ahquhtfc0G3vSeTtSXsw3l+iV
	+8laUg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9crd8a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:01:35 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f02c63901aso14540045ad.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797436895; x=1798041695; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YAORRSiknMglsPiwLjf4ww2bLAAoMWGalX5W3ytsZWs=;
        b=Ykayg0dyI2QpgMDo9QIHJiI13Qzxw6PAh4Yj3oFltBESdoXWG9wDmosdHHlAAJo/3W
         jaezf0ACQTmPAPmxzhj1+xzFOiMzL2ZRhnTUuh78U9DySvcDBXVuOjZBSMQQG1VE4/VI
         UpHTE1TOQhUJOdWct2tWsmIoVCindBPTbP7esafODyy/ZhPhJvPcBIclQ78Vsubj8I6P
         XqatPbHTB580jwOUtytMWBSN6PWbAkz7jnYvxhBtkqgjhYeChQZAzCjJl0dHTY1Vfzed
         UlFyNiGHjIQVCIUpfVJ4KK75z8shrPbNpohFGgNaCzlx9bMNv8DSI3PcMaFFLtQHpBIq
         Olpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436895; x=1798041695;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YAORRSiknMglsPiwLjf4ww2bLAAoMWGalX5W3ytsZWs=;
        b=l3a0ijUeeTWFa0TrfhdlKTWGEr3f0rLcqCLZPcenPxyz5eBRICCBCCLy+Y54rSaeE3
         CF48WZIbJeXzXrfkBoqKw0+1WglI4LH8OUN9Mu6FgpxYjVFcO2kapLJudJlcTEz2Rhjy
         tzuHq9LueZcTMjvOszYRqCqfF9REpOYqtqZVlIL7T9k8jI4PWBzY4uVAtEU5TRIYltc+
         v3q0TiJRhO2ygl/tD4PEvljlxJ/kr66PKuk5qV/8UhMpgZZXuvH3WWhb9liEGpNF0ZVG
         Ou/VvC7iA0201hkCUoC5g/JBHQjyC9IS7r3kfygjrCLxCdwbZcXD8d8gvHUIFvwMRkZO
         dn2A==
X-Forwarded-Encrypted: i=1; AL+hErHj82q1Q0tFmbQZwBAp/zUdTV9HXCgGnCARuAkJdlDgK8re38uwSXu6N7VxOD94Aj9lMDt+m6xXhn0T@vger.kernel.org
X-Gm-Message-State: AB4q+uFekiKVJ/eRrgW5Efm25cMeMVmz3IXYtqnWhUvfE1PVMfgdL+h9
	Y0LyEq5f4tKFfJeOrZLrphsRxK4jTLFBt478cuSL4h2H6XDpgH2vcXsAFX54TOsMdIROZ4AB60L
	PY1w3WzazfBroBGHX2lkY2FnL/RkwXBFYKruC+2ryD/r40YPOzTIneDmlUkGzNYcH
X-Gm-Gg: AZFdTZdoZtJ1WA4l3Lr7WKDBytADMXzqi8BSmC43Cf4n7KSCiUKkigzTSO/63434NDf
	xnJ+9T+4HcJEiDKelzlPukeSf0gFB18X7V87UW6f5ij2T47CX1CX0rw9HdBncOWPX3JHJkerMT+
	0jYPlMX5XBRYFUQa2PVNFEqaM7HmFm9P4lov658rc45Crd+RQtR+TO5yDci4qjJWW3Wsv139qiu
	0yif671HJmLsEdXRtmVwfs+PhIovUHD+Dx60lES54QgJelQbcv7qwpgh1RVlFPvaoxunjys4Xna
	C2eLEvcwXYUqyehjnfBi//v/+cALcnd8LsSmX0sbItQrxmkg6t3Rw5Tk+K4SJLaQSukcz9vdaXr
	QoVJdcPvkLzzAgAPMsDxLChhkUL/mVtiR1Cz60cZuvBv+F6lHEVGBk4SvPnzl2gyjRA5dl78=
X-Received: by 2002:a17:902:fc50:b0:2f5:331f:fe2e with SMTP id d9443c01a7336-2f533200064mr15306615ad.3.1797436894917;
        Wed, 16 Dec 2026 08:01:34 -0800 (PST)
X-Received: by 2002:a17:902:fc50:b0:2f5:331f:fe2e with SMTP id d9443c01a7336-2f533200064mr15306045ad.3.1797436894227;
        Wed, 16 Dec 2026 08:01:34 -0800 (PST)
Received: from [192.168.1.8] ([122.164.83.234])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf900esm51276835ad.69.2026.12.16.08.01.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:01:33 -0800 (PST)
Message-ID: <3621fe42-802d-4d16-bd4c-24432074f1c3@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 21:31:28 +0530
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
Subject: Re: [PATCH 3/4] arm64: dts: qcom: ipq9650: add and enable various
 device nodes
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
References: <20261120-ipq9650_various_devices-v1-0-14f53b84c42c@oss.qualcomm.com>
 <20261120-ipq9650_various_devices-v1-3-14f53b84c42c@oss.qualcomm.com>
 <ef03ea1c-bec3-4a82-a602-79c701333052@oss.qualcomm.com>
Content-Language: en-US
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
In-Reply-To: <ef03ea1c-bec3-4a82-a602-79c701333052@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b22b5df cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Pi1rOjSFH/wz6AFyaWONbw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=sfFhf8Pi9_k-2TziXycA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX538yphsVo0wp
 nmaq+ZWUu8yKD275e8A6S/AhXSXbIlF90thSRvSVqWxH0EsDpcASBviHeJpvJUmPbQWLzR18AbJ
 MPOB0/s4Otyf6q5xMUyETBaVX8K12xs=
X-Proofpoint-ORIG-GUID: FudxLY2s4Ru5_8MzyjO85zR2SXFQEf-o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX5C+9OCJ+7P08
 4DUfgP9+rxu0RiyvXdA5Mcxh6hdNF9Yu4kb955FUkRCkSzPuXFm1xM9v99tNdYuPQZrRxICxQCZ
 tA7SL+a6jlHPN6ftk2J6LLga3twUxrsJyK+Dn7yqpTAoBWmXe6V6M1J8gFY3DYgXeIoE6qgPut9
 CUTA/5qKJAgnFWvtWdGbh6xpc7zVyrjpQp+QxOCOZEaIJEhheP0T9GLa5M5GYofOXA2PLO5Pqss
 +4qH0boeCACjzjHy1A39kxSo8qNNpOmwBVU86zzfQMoFIT0LuvnDx0eexkzSox6980m9jQJvtxg
 EvBamke+q02bgbXeDNR0OvgDEJ6vOGmHkzsBWW8FIv2rbEYJRq9XCegcC8Ndc2Mwspr1iBKqlAX
 lh8qGFW3t6DHFr/TaCWGthi52ujlTbkGCs8KP/JtgbXHnykTLzcdztvU9L1z5J8gMjr3oeQeZD6
 GdkDpFn/KyxRudT8nnw==
X-Proofpoint-GUID: FudxLY2s4Ru5_8MzyjO85zR2SXFQEf-o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160063


On 12/16/2026 5:47 PM, Konrad Dybcio wrote:
> On 11/20/26 9:59 AM, Kathiravan Thirumoorthy wrote:
>>   Add the device tree nodes required to support:
>>    - QUPv3 nodes for SPI and I2C
>>    - Download mode support
>>    - QSPI NAND and BAM
>>    - CPU Idle States
>>    - USB2 and USB3
>>    - DSU PMU
>>    - LLCC
>>    - SMMU
>>    - eMMC ICE
> Please break this up a bit, it's too much to digest at once

Ack.

>
> [...]
>
>
>
>> +&qusb_phy_1 {
>> +	vdda-pll-supply = <&vreg_misc_0p875>;
>> +	vdda18-supply = <&vreg_misc_1p8>;
>> +	vdda33-supply = <&vreg_misc_3p3>;
>> +
>> +	status = "okay";
>> +};
>> +
>> +&i2c2 {
>> +	pinctrl-0 = <&qup_i2c2_default_state>;
>> +	pinctrl-names = "default";
>> +
>> +	status = "okay";
>>   };
> Let's keep the node references sorted by label, alphabetically

My bad! Let me sort it.

>
> [...]
>
>
>> +&usb2 {
>> +	dr_mode = "otg";
> This is the default value, you can skip it

Okay.

>
>
>> +		usb3: usb@8a00000 {
>> +			compatible = "qcom,ipq9650-dwc3", "qcom,snps-dwc3";
>> +			reg = <0x0 0x08a00000 0x0 0x200000>;
>> +
>> +			clocks = <&gcc GCC_SNOC_USB_CLK>,
>> +				 <&gcc GCC_USB0_MASTER_CLK>,
>> +				 <&gcc GCC_USB0_PHY_CFG_AHB_CLK>,
>> +				 <&gcc GCC_USB0_SLEEP_CLK>,
>> +				 <&gcc GCC_USB0_MOCK_UTMI_CLK>;
>> +
>> +			clock-names = "cfg_noc",
> Stray \n above

Ack.

>
> [...]
>
>> +		iommu@15000000 {
>> +			compatible = "qcom,ipq9650-smmu-500",
>> +				     "qcom,smmu-500",
>> +				     "arm,mmu-500";
>> +			reg = <0x0 0x15000000 0x0 0x40000>;
>> +
>> +			interrupts = <GIC_SPI 527 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 530 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 531 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 532 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 533 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 534 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 535 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 536 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 537 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 538 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 539 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 540 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 541 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 542 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 543 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 544 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 545 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 546 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 547 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 548 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 549 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 550 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 551 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 552 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 553 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 554 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 556 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 557 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 558 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 559 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 560 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 561 IRQ_TYPE_LEVEL_HIGH 0>;
>> +
>> +			#iommu-cells = <2>;
>> +			#global-interrupts = <1>;
>> +		};
> No dma-coherent?

No, it is not. Let me recheck once again to double confirm.

>
> Konrad
