Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140418;
	b=wVi3gp0FgtPfc5rfwZx7Ll8J4E3Fq447giN2S/Yii1hfeTh+bK3viOKPD7tzxw1qhAr1
	 s5E5p/gw2V0J1L+NVysHnDumAzp29JszQ5nJnW4NbqpkHHRHpI4JQ+YSmIR0cVi2nuu9p
	 /syOc1ilW6/21Vc3FY+GWqNEgJBFvT3fLbvfLEwdHxTG9lH99y6TQj+Bf6dDPv9Mu/8eG
	 6e6FM+g4RctgnXuJu8jdOnHGAd2VwXfi/G3oyhFFC68ohpKnU/amC+IJe4PfAKZcS0FjR
	 4Qf8vWiBgKd5UHHg+NM/kMK34vKuWBS2bGs9QcHpv23evDkhWIKXVE8R/hkoqtzuZcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140418;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w7uoP+qnsj+jybFlBYgsIh9kBvoTtqrGayYeYo6xD9s=;
	b=VqSb+Zrif/fegveeQ3xpEyRDPUMVx02JrslD1ZADVTXMne+ZW/+3xLyIynQZkk8xI4eU
	 DYjTwiGEoSrIEpDdEywugRoXW6NgU2ONcJmYZrl4wvRl1Xux/mZYbpsOkHTCqJEz0Mo1g
	 hR7uLWyqlTRYqtsROcLU/arc162TgT9M5VBLH9mrpYO0aBhTOr1//bI+9AFuE4dq9Pk+s
	 og0bfJIuqgiw5pFTlcKlDnSkz3degGAtOmD6ilGzk7tkz4cZe5SO2HsSEdqL96wDFdIFJ
	 w3DwfMcNGszpo/0XL8AUR6Uz/18D+XW3BP251Yeq9K8oZeTjsnSSrgHnKvCUS/Y/ofA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XmjIDqAS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2+GwEYP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77771606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77771606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XmjIDqAS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2+GwEYP
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6orv1575286
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:53:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w7uoP+qnsj+jybFlBYgsIh9kBvoTtqrGayYeYo6xD9s=; b=XmjIDqAS6bsBnZad
	i1mRYweeWviAitEXrM11V85Npt8JXJDaOZeBHAiMqj/racxjRcK557avu/QKkA1C
	7FOttUfFUuKr9JTGUdcKdelDXNI0Bjb/2Z5HYmRh2qzMvjZotHvkf/faMAJ2XO/r
	PwL48QDdcaM9mrH4bk1RbNV0xewzeWbUuuHHk8n0NIixdD3lR7883S1Vi9DPhvFB
	4X27mXVhhI2Y7Ldi0oYRjjz12RGWAtchOihEByaCOYCoQADShVsVZaRrMU48vh07
	NY4FmU77E1XUDMJE757mbW00KOYEAWhBFsCVgURS7F+Ey9Jeb4/ziaELU0QkUELC
	zn46iQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa22739-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:53:36 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5eaab6f56c7so710103e0c.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140416; x=1796745216; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w7uoP+qnsj+jybFlBYgsIh9kBvoTtqrGayYeYo6xD9s=;
        b=b2+GwEYPQD8pJXHgohmC3EgTxTsNRirjzf9aNMnBlVZpRJ9j8TLGl1dv/2CZrxNdJG
         8JfIHjhL7xgMkaP80s6VlBRio7e3JMfY+HSehuQ2rCF7WuVL0IOZVyTaO/HA4LeGLMcD
         5/GecLO0AeF+MfVPR4kffv4DQMWAq9bmjnJnRN0wcU+dS7u/tegwOu9A4mGD6unB23c3
         mTrRMVBvZeAe/XraWsFYDCyx1NcL53XoyMTNKAH3Kj7tMkI3SKY3UEllVAqd33h4L00+
         HmtJgEKY1VpGGgeB7zpjRyZG14lYL0TpPM0VcJs9q1qQOWN8HoPk8JUXSXyY4VTHBMQ2
         ASKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140416; x=1796745216;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w7uoP+qnsj+jybFlBYgsIh9kBvoTtqrGayYeYo6xD9s=;
        b=jxwWW7cwSLxpG6zngeUzxPMOudEx4RREdBrIztyVJMgQAbIjSvbocWaCavbPmDUnGg
         ZX6IkISQ4ktZCES5Xiwdi3vkIcOYzpYXQQTpr27bZFPgaqkYLMA1JWKeoSDGsvMob5Sj
         3ImuSfu5T9uInVwvj/PyAPdMQliFMI8b22t4GUcDSW91e/ce0U1pcbLP47NNOLYEb8Bx
         dBxCHkDXaK35BN9rTCPqnwObMIQ5tf8c1AVHSdivUbceCYlRAxrezVmABQhGpxTT2J8i
         opVyUBwl+QWNxZ+tPGOHB6PwQ1RBElK5pR2AU8rnCn++lP32/DtlXf2jPVSZcXQLFUHF
         f9pg==
X-Forwarded-Encrypted: i=1; AL+hErHka5M7m/vWmp5iABm3DPKQmfUvoVvSH7umtesrpQ6rbAR4QY4YjMQ3dAgyQMsDIegjiSC3ourRpPCX@vger.kernel.org
X-Gm-Message-State: APuU4Z8DO6z1JdLJV9Vhcq34vUFakDULHYsOE43onduF0UkJtRDgQeB7
	VAZcn2V92IPAhKYW319Cb2lyxAv6eLLqsNFXJaLzi4qw4C3OZHlWmtXuAFVlYg0SIT8jiYRbMie
	yJeVjGYBeOPDugBJN7+Zk65Scbm1T5K3asLmWIht/yI0KZNkk1IoMn3DadTdVWUZv9iBRcQtc
X-Gm-Gg: AZFdTZdOPanG64zyd7nsek17xVXouG6SQnKXDZfj9WjEgxzFG1E72pMGQc40mLrzxHt
	f18qAqFds7OXS0kAdeh8RqaMm7LyVfIXI9Gr7b8U+K0XYQTQFeY0oF2eVs4tKulAq8Ggyk6oAAC
	F0DaewB4yjJ6tvESpvrktADb4MBKt256IUIU/XE2nHpQ6dW4iwqWy5MM0Ii4Yu75P6RrjMTR1rb
	ex1z9aM0OZ351ePB/vTNmpPMOxo0esYuJS34ULOueBgV466tXUM+fVL1Sto8w7sOtIEsypnM9hq
	t8BlwxoJCGsOIZQQPOQRkSC652fDx/Uu5gDQ3ZIKKwfvAEKV8Uz31Mbtxr5pcMKVV+UH9nAkNCI
	0eTlp0F0RkZg+YyhjNG8gvFUwdANuONAG+cnMv5R/sz7ZXG1uzFW3kZ6FKJ897ZDD7Q7AyA==
X-Received: by 2002:ac5:cc70:0:b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5ee8af22cf6mr26969145e0c.4.1796140415758;
        Tue, 01 Dec 2026 07:53:35 -0800 (PST)
X-Received: by 2002:ac5:cc70:0:b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5ee8af22cf6mr26969104e0c.4.1796140415338;
        Tue, 01 Dec 2026 07:53:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm292047966b.26.2026.12.01.07.53.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:53:34 -0800 (PST)
Message-ID: <1d3e8ef8-a778-43a7-a830-ba8f7c56da30@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:53:32 +0100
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
Subject: Re: [PATCH 4/7] dt-bindings: pinctrl: qcom,mdm9607-tlmm: fix the pins
 pattern range
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
 <20261201-pinctrl-qcom-pins-pattern-fixes-v1-4-4cc1a5c7ef72@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-4-4cc1a5c7ef72@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0eed80 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=8fLUPrMjOBglEAzZzx0A:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-GUID: jWeQxCLdedGpgSvwO4OqKGLda-XnRo8n
X-Proofpoint-ORIG-GUID: jWeQxCLdedGpgSvwO4OqKGLda-XnRo8n
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfXzZOHYuGFmcHe
 4hqdX/doOxazkERcjo6lYAyseiq94gn2Ju8TYkO6ewAgMVcbrW9O9H3X/XFju//+kZYOCktk4us
 Kt7KP0Wit/aANr0SEtbiPUgh3PH8dRI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX7Ue6zygmttCg
 YEetMuIdiNnbP2ymO7j6gBDRtu0hnuPrq2INQeLRBdcFJb2WASy7YMvDGCskzS0ie4zgqmd/fqC
 15pX2/HBa/1hDNUB8RpH3NtXGpeOehvxIFcDENIoQwj6qraywn6MNr+vcqI8PBybRGF3NaPfrbC
 +GPlZ6Ps+ha93rUaUnKlnFweA7RNRsFe+G8+T7pkoKs6WPHhNmFRGfHGKlI8uBbjZY4b7RTXKbW
 NZkIbySF3+VEJb+KT59NLV8RnSQDXy5Sm4vgTCYR4KiFTEAZ4d53qQIfdtvWN5bLzujc0Z3aqxt
 j3e1Xoyq/qfESg7Wuq4+YfDRnunjuEZ6Ts1sefPMrkCXY/OxyCN/XXRdIkMIeqPeHOc84vavOwy
 36jAVXS5gWrscHwqJVu2fCfg4rQZDQMjYPvL+hHbeh1wQYY49wBv3bPrELH/q+ajkSYolGZNQt1
 Fh2+w++BAG0lhJrMCFQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010063

On 12/1/26 4:47 PM, Bartosz Golaszewski wrote:
> The MDM9607 TLMM has 80 GPIOs (0 to 79) but the pins pattern accepts gpio1
> to gpio80, rejecting gpio0 and allowing a nonexistent gpio80.
> 
> Make the pattern match gpio0 to gpio79.
> 
> Fixes: 832e6e3e9d49 ("dt-bindings: pinctrl: qcom: Add bindings for MDM9607")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
