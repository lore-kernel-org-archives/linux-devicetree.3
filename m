Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500346;
	b=jZ8ta86AbA5MTpDSVD0ssl0K88tR3e7WyExqVFKJ0KlqetQR8jfWo085m2UPjrQwttxa
	 2tPJ2hiIepUhj6xEdmAZme5bCfJp7mdiFTfhcxTCcZDUPP5rWWD3Zx4+l6KssqEtI8k76
	 MV/djjdC79lsZXoY9BHuK8Drn4h6E9j9fOBeH8n2zCdN3P1/alp3amGvxspEbSIMZZvRa
	 epF/xXBZ+3DGbNXdtM7hBoSPd70Zv44dRGaJH6KPq5VVXslSYU2NS9oH5npeo2x/1aIpW
	 4+S/LffPLMt7leKNEHY/TlCdCI3ZbKtFPavjDERxgfferQwgoVUDxyoRrGpZDhpPYxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iogJeu472x050IPOBCyTEjr+Z54Pd5UzjxPKvPb0+kE=;
	b=A0XB4Fr99Ze6I2TuB1SMaUDNvRpaUit16ndXdRz17pLXpUBafnXZSzQ2402GMAsc1uhU
	 h+NlKop0PkXs/Hxf32lpjicpHq562oG5/JcotJ6DpbTziH8931k77KZsfu9CcucwYhdDP
	 XAKNWnLKWbMFd++yF1R9Wvv20821B6kdiSoAyNdEB5U604maP+lzXd9rBdNJBF/2C25M0
	 tO9ZVGSkD184qBQ3JAe+zjJFruv8nw80V49dv8w52v6CWsBk6hSUUvX/ZosGkjY04huHz
	 d12xVQxfZveih2iPv3s2hlFR3ebS+ZwLlA0C2z3vljMp3Ufd+ns6p5o9VLA1wuxD6Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SRE++Qed;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CBMvGCNK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4385B606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4385B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SRE++Qed;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CBMvGCNK
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c3TS2772851
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:39:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iogJeu472x050IPOBCyTEjr+Z54Pd5UzjxPKvPb0+kE=; b=SRE++QedaMVkjfCb
	kzBFLxuvGOg7XSVKlgqaSURTDry/he5W1g2qc7GOSPITZI1OwJrmeYZ++6Z0/WkK
	qDihMwJ0S/OD4eDbHYQcCPks3U5HK9OzYJbfxKw8WbH5PWSrRaoxfgN2lfHRXgWg
	7XE48lWd2PJI7FQR078RzdXmDRW/4j6JIhxOSn5htueuULLzNCqI0Z4kr4JFI0ol
	QVPnBfiihD+14Ehx5sIsyMlS577eVPEmXO18MWKi1rpyNf38rtQQ/SOMsT6AmVH+
	rtdcMW3EVLp1w2M/dtIk1urZpxJxjyXgFIXdgKDNoGi329S92VoZoko43NNqOQlw
	PReoQA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e37x5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:39:05 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495e11a684so5953285a.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:39:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500345; x=1798105145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iogJeu472x050IPOBCyTEjr+Z54Pd5UzjxPKvPb0+kE=;
        b=CBMvGCNKGAojnrW5sEQwJHROjNoDbv+ZeUmlryyGt7hvsuLyHSsfNtNb1KDgzuzM6i
         Hys+ELgM8xm2L9fTSpw4TyGwrlB5IhrMAPHIrO56YviLg6rwmpergXPzstct/Z5xoqjr
         SEu2jdn3f6yBju1MGKJgigMIn2RzZrvKYJ33H5odiVw8wk0qMTgxxt6bGXKfb4E6Q9Kp
         I6m52rCiIotQArrRgGCByYmkpK9tU/zn5KIRFAUx1Y00dVw4V8ID7Y6BvWXvDNSyTfYR
         XxX9bGADGjthF6v5YuVQ8FxTDfCwel5lPfT8SiQDVSDQ5qJGjTO6hnL4hjmUbPQEf8Jb
         PFyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500345; x=1798105145;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iogJeu472x050IPOBCyTEjr+Z54Pd5UzjxPKvPb0+kE=;
        b=SrXerSxYhMQhV7eFIGlwGVzn7FA11N+k8FN7Kn4pYfP3WBXwo1sVBOwYFnPPYOwasZ
         KFT10VGlPRtB/9tSU4v0gipDzWDy6EIp3yOOgFXrqhsJNTkm9aPk/pnI9mobrrh8jWU+
         8Cqr+vlkA06FnZ0kGF5o7WXTMp3dpZmVG+jUIh2st6ObqPDHelt9bMAme2rAJRzd9Tq+
         m7COhKXw8u8aW8ckKlbh7Yj8KdIy9sfwjdnzvI3Zi/D12BpOhiHj9Gdi3tcDHo1PrAuj
         KriC7l0pHxZ/a30CcAQ7kDVFVbcCFvzaO5mpY8DvdVjvlmgfNBcQDy9dDAeFNq/O0SwG
         bsLQ==
X-Forwarded-Encrypted: i=1; AL+hErHOToDtQqKD8ZSR2hmovO7kezkZ9PL5EBlM1fhCbo2pvFXos1SaLWwdEBN25yYsYfSWkgfPWPWlyukG@vger.kernel.org
X-Gm-Message-State: AB4q+uGbzTfoVETqv35ZIFEwmiF9VoGIlMUiUS5+qnlwScNytXHykTh3
	E2FXzNQud1AXNk5N9OgyLHy1ZLmgs0kLP97DtFRJksIDKQ1lQirqlayrjtxR+wsmloC2/tfabBj
	xRbNSfGmVyxWDhMjK0p8pvRN4+oEeo8Y9C6Z4AaddROHWorhXRpX3njyUWpqNqtAd
X-Gm-Gg: AZFdTZeXeVK3X7YO52bkd9Mf5P9nZD2ExFqt8CxrhLGoOd/dGNvP3xdC7oSyTVD6BIY
	Tt1y+Yxfo3/+3th3uQtVuXp2cAEdLe3Vy46aC8a5AxI5MYXduWXBhLsvVvuG+SguCucqntjeY+B
	t+KaxdBCvOfGQHqpA06lP5W8pmeTTrnwKAcj3gxPEkbK7sEITewBd7QblSyZ2+/0lFLfLpatf03
	VJrOpnEGpZPxXGlEoMsrZx3b7/ZEQJEtUjO+/JaODGEibPr169ap6RZeL+G7mQzsGznVVrEguky
	FJyOi7NTJJqsMoAU5ZdnVvweI2cyIwPrcS/AiFiryvdMot4jubP67oCePE9pkdQh4hNRVG0Xuel
	E4pX2OMVSs/qAffeBlye4hkKDOT/lJ0w+vLhAgXRXKevlHfXJ9sxkhP0i6s4w4TeT+xuA5GdE0I
	/fGEGZ0Q==
X-Received: by 2002:a05:620a:a811:b0:94e:49e3:9e0d with SMTP id af79cd13be357-94f13655570mr221147685a.5.1797500344520;
        Thu, 17 Dec 2026 01:39:04 -0800 (PST)
X-Received: by 2002:a05:620a:a811:b0:94e:49e3:9e0d with SMTP id af79cd13be357-94f13655570mr221144485a.5.1797500343896;
        Thu, 17 Dec 2026 01:39:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecefe1sm158089466b.54.2026.12.17.01.39.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:39:03 -0800 (PST)
Message-ID: <fd8da1af-3c40-434a-a4aa-97afba453d6e@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:39:01 +0100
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
Subject: Re: [PATCH RESEND v3 3/6] arm64: dts: qcom: sm8250-hdk: Add FSA4480
 USB-C protocol chip
To: ShiTou Hong <redstone.dcity@gmail.com>, andersson@kernel.org,
        konradybcio@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ShiTou Hong <dc_redstone@outlook.com>,
        KancyJoe <kancy2333@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-4-dc_redstone@outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214100225.2115624-4-dc_redstone@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23adb9 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=UqCG9HQmAAAA:8 a=jkC9vsnVIRBjd78cnkUA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: jO8rVdeb_gv4SZFpDXZ0PGpqyd7mRl_U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX/C0RI8HrbXdm
 aMKiou5sVqFQZpfd4qublnco4d0JfbWHntW65XeqxwY3QC9ifb5uFTqsSjj0NE9+Yc7VzepbQs8
 MsKnlk7b71Ea75cmQu6EvLQVlK6lVkE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX32/SovAQejQQ
 jNYjmDEYK0tENl/OKmw5W+ObZpOIaLUjfRFVB5KWYte95c2qHaiWupTM8dyziqF/DjeXn23mBg1
 rnU+T/4Vlew5z4ePFYwH67o+ATCMCVqvgt+HvLSaZU9t36zg5D5p2kFS/ixbzW16EmBiGgBN7uf
 EryAj9yo/U7caQbtmKAerCpFhLRGajAbRv8Gj42RWGUT9wRRIs7M56E++6jFwClLUcJBefjFCKz
 EJ/kTWv+8vkGViz7J48jOQLKhD4A64+hqbCgGdzmdrEAV7dy01+tdsnwUKJ5kyKHI669ff7KUfH
 YYmZw59KZuy6t9DtPykdypeyGzmLmoi4+cmVwDEClOdLZ10JN+r8nixvl8AegsAX6eGFk7V8HJv
 ubby2JrSNO44YSazHJ3ZAoorEiuoWVj8s1msTTJjEFUsCi9Zbde+VINh7n77H0qt2ny2en+86/P
 9kdKGhNDmXCYPkNxqgw==
X-Proofpoint-ORIG-GUID: jO8rVdeb_gv4SZFpDXZ0PGpqyd7mRl_U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170038

On 12/14/26 11:02 AM, ShiTou Hong wrote:
> The sm8250-hdk has a USB-C port supporting OTG and DP altmode.
> This is implemented with the FSA4480 chip,
> which hasn't been added in the dts file.
> 
> Change the USB controller mode to OTG.
> Enable the i2c controller for the chip and the dp controller.
> Configure the PM8150b type-c module and vbus regulator.
> 
> Co-developed-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
> ---

[...]

> +&pm8150b_typec {
> +	status = "okay";
> +
> +	vdd-pdphy-supply = <&vreg_l2a_3p1>;

Please keep 'status' as the last property, with a \n
preceding it across the file

[...]


> -&usb_2_hsphy {
> +&usb_1_dwc3 {
> +	dr_mode = "otg";

This is the default value, so you can drop it

> +	usb-role-switch;

This property should be set in the SoC DTSI

Konrad
