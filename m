Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643841;
	b=qqgKeQtXkL5bHUR1Ya/yeFWZjn748RVpIK02GdFpZBqC4d8fOSsWMr4Jn1kXt09iTYhr
	 j0V/orLuD9UhO98+Y+BmnA4BDPha5UftY21/tAXRjeSen8GHpGjA3DRZ2K1bDPUGK1gFr
	 +pUSvIAESOyiEtdgQwyJnaUcC90vwbfZP5tluTnGlSoLr7WT3PjaIrhdhsDIowxu+UCP3
	 s2kZlFh1uq72XFwTGlObmd5j2x9C0LmfxRKBNSTuV23z+DFaBnOLz+HRgbURL08ZjdAKI
	 lBtjPzdy98rdapclRDjGPx7ASZfbdazc+oo3elcKjSyAhQs9AjjiYVtScaeYxE4J6Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643841;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BVXk+x8LZjvky2a6s98GmDyf1hknk8RhRiw5bi5g6ls=;
	b=Jj1diGgVKSsI87sJpeur6e+iwm8pJMiy3tEHaPDHyvn/ReCViGXoMthKJPxV28sU8WNm
	 8nIDGa2ZLksgLFKU54M06kxzTYzpebfDAlXRg205Fktwl2GZkQQlr1duoHuMAxjDf5JeK
	 vKrNBDndpkwhh3wtmetO3mh1cNqrLJ5gagDKQopqAVf8Y8rduByrt0dpi5+8MQmJ+LrHr
	 zEQ+Phi9NU+A065Eg8YnDTWFe7qCWld5odhkAXm21DU8sNKO+1Yo4zIyPWDcTKRP2nZmF
	 NsMLAzslrl4F733W23PzsWrdf6nDKrW4uayusXmngdoJaXlh8MfR82RxcwLkYpEVcaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X328Go+5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gCZNZPmx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB2BB606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 11:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB2BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X328Go+5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gCZNZPmx
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APqQn1527274
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 11:44:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BVXk+x8LZjvky2a6s98GmDyf1hknk8RhRiw5bi5g6ls=; b=X328Go+5KpTxBDGO
	NKKL5ORY6SW907dJeQKCMFAt9LtmPOo9W0m1WR7pO8Ed9+j9T/3yDRTbwX/57uaP
	nx7ObPs2/TF9/kd5+KQSo215hGncxHUKKD554kd4b1QjVby1wwHj3dba9p+6Apbj
	5Th1eylXYFIrkDq1oeSygudvSni1oCdGhu4YSth94TUOUZQ/KTDPZLq8ZplSHq4W
	XbO8gGOllV5C7yAC9uzMcRrf5UIwfGfLXei7hsnJKSFCvhcCWRqsHKkny1K3vlUB
	gblrStU6hOwMovqykiVzGfCifE96QoOxFcAQxZbzJGNvhLiDvQFUh7wsvGxsUcQ4
	pAB2bA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsgaj8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 11:44:00 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921dd7f7065so4395146d6.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 03:43:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643839; x=1797248639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BVXk+x8LZjvky2a6s98GmDyf1hknk8RhRiw5bi5g6ls=;
        b=gCZNZPmxc/PCZIEJ7tN74ssUC7xBaZxD5YS521LjehZzJxopJl4FXu4rhh4IDwuSO8
         6+tNNMqxY6/z4Car1m+IXJVPsfSN0FBgahSeSuZNaFnTDHlul6Q8nXKmrnRAjHuVJDyV
         1YcO8nhR8y5+ypTsdJmrih+bpQktxiEt4wKZ04gyddcQC7WvKcp0JKZ15XiwKo7eCwHt
         BxxG34Y8/4ptgiFyLSq6955TgaG5ygD4/3W1CyQWAXlyMPZG1GlGkce8qy6/LQKBU44v
         AMGyj8PeIh+hWfc71+/tWFDk2FmjrdVO6VoVHX2bOAVCwfX3oRcS93gX7gBG8NNfHjHj
         WSUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643839; x=1797248639;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BVXk+x8LZjvky2a6s98GmDyf1hknk8RhRiw5bi5g6ls=;
        b=T9JUGI5A9gDbAbHhQGK4Bq+GkIrLDEHS1D6crbt+hHKgp34rxR17e/xJg2DFch9/sA
         V+4NbpjZr38d/77AR9HKe1wh10a5mNl/NXOAoh+bQIKzJ8sZmGFx3Qy6MzLgqGKiI6xV
         REJQk+XO/s6/E90thfWN5UASEs0RSvHC+10Eh6FvNBLQ6xqQgTk1oGg5wXz80jdIqIOG
         9tKySJ9eOiQ+CdgCIzQAtCGYDlaPKHMhHSFpcKAoEXjwQvGySUwOTt4nSW21MEViSuvk
         tdAA2BZj3vQ+sStKL6ThsRGIPvSDd4EXzalXCGoi6stxD14+0N4toT4IrgA9yvxpIK/h
         S9ew==
X-Forwarded-Encrypted: i=1; AL+hErFM82tmwt++36ectUOMUjXQTOskH+tezcAm7mQDsS+NTPkBIHvUw6VJHrAMYYpyxNqFwOb/XyA1Lowh@vger.kernel.org
X-Gm-Message-State: AB4q+uGWtQEH9Il+k+lokpRuISoijR6dsquDd/PNsYBm0yrOES3xqYB6
	ihdoVmATgEqvoVPOU7WlTwaz3SBZaXoq7ROBIKTfwp5YLYmY/06w6IIQvYMuK1wrpP/lJRoaIQh
	uGIeiEocfVv+Hwsv1lqF2kcRZ+FKDu014ijFY56uE3M4BUeYtQY3fHU6uR7zkE4Wm
X-Gm-Gg: AZFdTZfeZHxKlxLWrz6b9biLmPxbZ0/C/D0NUwnXR3RuOWrq/zCV/PUKGxK+omeANSp
	ZrLG6xM6n60h9TiBRjS54QP28T2SYtzPfKqSX5J8M1CqD+MBA1zNziVaR3EIcw0V9/JwLDTQ4oK
	BmB1u0lUA9jHswGj7Et48Oe33/83QI5TYdC3XWKgLMehMHmR6ygXFd/FME4j0DqDJBEpSlNQeTo
	cI7Zh4yvIwj8mD0m9YZ16uan67fnklP/sdqHXiiIS07u38fT84bUbcvZcRrYBwLAxAtWkfjIeQO
	CcVTn/a0KDtNE57H7njcYCyYdvhX/ldTbHNSAqx9qUgJjMicFwbQ491DbAXy1mWqdHj/tggwj8B
	luuUobWbuo/Nde7k/ChlUaKK7K/XFP87Id1EP4t5fKgV9LTCUVBnTgGIKkst5qHl11OVeIw==
X-Received: by 2002:a05:6214:5682:b0:921:e1b1:77cb with SMTP id 6a1803df08f44-921efb9b07fmr157118426d6.0.1796643838915;
        Mon, 07 Dec 2026 03:43:58 -0800 (PST)
X-Received: by 2002:a05:6214:5682:b0:921:e1b1:77cb with SMTP id 6a1803df08f44-921efb9b07fmr157117876d6.0.1796643838252;
        Mon, 07 Dec 2026 03:43:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm426669766b.3.2026.12.07.03.43.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:43:57 -0800 (PST)
Message-ID: <eb5768c6-592e-4876-b938-782d0a38d518@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:43:55 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sc8180x: add SLIMbus controller and
 BAM DMA nodes
To: robertijtsma@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-sound@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>
References: <20261207-sc8180x-audio-dts-v1-0-cfdf058c6e54@gmail.com>
 <20261207-sc8180x-audio-dts-v1-1-cfdf058c6e54@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sc8180x-audio-dts-v1-1-cfdf058c6e54@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX4EsV+9jRLExJ
 yzyDM+XXL12gSLJzq+EIXZxkkwpSMx8PWOxSZPNaJmJaVP+Jx8UsyUGclhiESgPLowZac7qnx1/
 9LVmUqEKLN3j+6QjoJctUkX8C4DqZrw=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b169c00 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=MCS1H97H-hn3gISNR_sA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: 0dRanzdy-GZ64AfVTYnF4udVk2JJkd76
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX90URZpyYwCiy
 7sL6uDJtlnN7B5akdR6SP+OPHRVYTZF/RMNBe27LBAcc8kxW7fzzX8Ll2XAK2hAuToRmU+J6y5U
 4f4eQUrvmBiBcKeE5yO09Fk/p/Bu+TViPXaxjMMqLu3U87XBa6ovsOo6f44mwn+5KQ3kt26QgoK
 I4Ed+48W+MUBt23mNZQyFzhX0CnXKF3qNqK03CK3lJdqAGoi4J+mkM0m5L4N13AhROa2YRZsTNN
 ls8JEKeg29YZSA/MACAZLw9y/ar+K4tx1L/KhC+hgiRbilO6IYDMZ9NVgPUothc/d62EHeJe3n4
 BxAVBr8/2fH2vc6+OXGDGeuqWbPY1cDeFe68GYnx/kE0+8BLohA5cE3SGX2/2nZe2SHAzLFmiFJ
 FrDi5CKVwypf3Y8L/24DIrAUDfjkWGF4+fH/gFdL2NGBp6JmUVx+4yV/tyyUvb3DRPG/PTxDpqj
 n6rs3aNuJJYf2OmaBPQ==
X-Proofpoint-GUID: 0dRanzdy-GZ64AfVTYnF4udVk2JJkd76
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070036

On 12/7/26 9:27 AM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the LPASS SLIMbus NGD v2.1.0 controller (slim at 0x171c0000) and its
> companion remotely controlled BAM DMA controller (slimbam at 0x17184000)
> to sc8180x.dtsi, disabled by default for board-level opt-in.
> 
> On SC8180X boards such as the Microsoft Surface Pro X, SLIMbus connects
> the WCD934x audio codec (and downstream SoundWire WSA881x speaker
> amplifiers) to the ADSP.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sc8180x.dtsi | 25 +++++++++++++++++++++++++
>  1 file changed, 25 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> index a85e3211958d..aa991b026f08 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -3730,6 +3730,31 @@ apps_smmu: iommu@15000000 {
>  			dma-coherent;
>  		};
>  
> +		slimbam: dma-controller@17184000 {
> +			compatible = "qcom,bam-v1.7.4", "qcom,bam-v1.7.0";
> +			reg = <0x0 0x17184000 0x0 0x2c000>;
> +			interrupts = <GIC_SPI 164 IRQ_TYPE_LEVEL_HIGH>;
> +			#dma-cells = <1>;
> +			qcom,controlled-remotely;
> +			num-channels = <31>;
> +			qcom,ee = <1>;
> +			qcom,num-ees = <2>;
> +			iommus = <&apps_smmu 0x1b46 0x0>;
> +			status = "disabled";
> +		};
> +
> +		slim: slim-ngd@171c0000 {
> +			compatible = "qcom,slim-ngd-v2.1.0";
> +			reg = <0x0 0x171c0000 0x0 0x2c000>;
> +			interrupts = <GIC_SPI 163 IRQ_TYPE_LEVEL_HIGH>;
> +			dmas = <&slimbam 3>, <&slimbam 4>;
> +			dma-names = "rx", "tx";
> +			iommus = <&apps_smmu 0x1b46 0x0>;

The sid mask / 2nd cell should be 0x8 (for both)

Konrad
