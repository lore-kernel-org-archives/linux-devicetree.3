Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414050;
	b=zFZixQZf52zWgK34GPUOGNHbe4pTYz97HgyWeQ/7fpFqmnvx6v4Vpvv+klcghf34bjuq
	 ZvfH1K/GjsgcpGI9CcT1c1OwtJowHJniE0PlTaHHw+T5KMH16Zv6CzgWyU055X6yfTP4W
	 72OZm4B8pk20DzBVEbkLEHqTH43zaxz6nVMi1o5fRDiGfB7KgGScwfssCEdMDPlxTx9q6
	 W0RxvnSxrG6OWTBumjmjXirngiY3FmLLn5Lqf4GgtoMzUrzrYD0IocFoGEDvxF5D3tGkB
	 zCLuPSNEQa4ORCVCTGhI2DMjHknc3IEm60QIv38wyplGJPxVIkIbHh0nvx8s6psdaAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414050;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ci7+M5aTpROlFwGQESKZa+Ktun4XFmJEwQaWBH1bYuQ=;
	b=n2slwpBY2OcTd+J1AazX7O9K4K9SFvNvzw1GOAUvsz9VShE13iIUU0M4XtOJt2+2E+fy
	 IghyVpqtM/xB7ohJqsxsEBs3cTzVsKe2rgqf6BbiAECOzY8/Dj9VC4mwFZR44e3cv/7pc
	 GTSJPr0UpZoAMP+nAaBTwiAPCnmeyeUlfK1s6Ag+Re3j2Erz2Vn6OTqNuIyOdCQBtVGN0
	 sMqq8cANvjC3oiTS2fXVJ0d3/RJaTqGcU2OJiAhmZ3NqAPEiikYkYNjzgUw3Sf7yrRIzd
	 JGYpp3dNPO4H2VqK3F6thWMUkq2RwwNt7JALV6Qv9toFfy1pTnXnPX/7efkM5ruwkOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nawngHvC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2ljT1Mj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F048606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F048606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nawngHvC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2ljT1Mj
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BBKR3805589
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:40:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ci7+M5aTpROlFwGQESKZa+Ktun4XFmJEwQaWBH1bYuQ=; b=nawngHvC/4aKxAe7
	gW7ZGwVrBLwLJwz1QzgNwyQK9iu+VbjCIYG91IF5yscqlWiyMiPp6GDp9alkLPDT
	H4tnwrv6b0WNJgE4SdHS0GIHM+7si5M6d4vbeNTDCJrrS0LRAWHFkuwWRRBizzdp
	jZe/WmBG/ptHLMICKxOWE/3m5qB5yKYMCx8UdplKT23uWzlvhd2JQXM8CPkq3qkv
	VV7ya/tCNTAtddxODl6tY1KWtFxHSWOi1wsRdqLdVc7pxs1sm5DarCMdDq3osoVj
	sULded6Ht5kjByPYPN0C859i8VSmRqMu3QO5n8SYaAZp5JKHuqo6RGTsojskiVrl
	Ch6O0g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1v87-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:40:49 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-530cd3dff25so2626741cf.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797414049; x=1798018849; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ci7+M5aTpROlFwGQESKZa+Ktun4XFmJEwQaWBH1bYuQ=;
        b=g2ljT1MjaUSeVwdHPrfBVfEPsSc0DtvbAzA3qcmUl8ePox+yvC2jp6QNOaizdAu9il
         3NOXp2kZmt4M9h8vRmIHL9St550KK0+lgGf4mEWQiwaqlx3djTXDlfRxpY085mw6oOzB
         66VWACLpa47b31MbsgTuCTzNquMAb4Pxgl5ByX5iyyoqibhaQLhpRhffbxnI0+5xziwj
         5cFarBiGsY5YHEciHKp/T/bS0+yjRXgWGBz5qVkJCYFZIPnux3txAqjskyTjCwLa61yb
         ua07nL/Tdu/QbLSGPFazlaD0WB4uFsjuVB/hym5KFF3xuX7zCrZEzhUxFXx+acyzeiKg
         vh7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414049; x=1798018849;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ci7+M5aTpROlFwGQESKZa+Ktun4XFmJEwQaWBH1bYuQ=;
        b=fPN679SaXs5oCIr4v6x/lzsVXOdEoV7584M20Gg+KmQ20lt8YrTiKcXNVhPAHlAyxo
         nHKRRjb9qmxjfE+EENtn3+GESXtrRhUmYxFsQDdB12V7tMxx7JHLAorv/oLE0v7eOGgI
         fWxsZQw8wiBSY4HFPwPc2sZno4TLt+Vivf9SyZsnA7ALB2wo2l5rvxy7tM5QnGx6Ab7c
         Bmq/ooV+JTf7FBtGO4xcjyVJrUuFIoMJbZGm9zKQaDvrxl8jBCd4z+DtH85zOTd//rTw
         orMFYUo+gRL3dV7VHRU3WnNH6nz+H/kjdTN7dBM8JxS0Jm2vFqgyFy5b0IXCCH+ZtWjl
         crcg==
X-Forwarded-Encrypted: i=1; AL+hErHeafi8jFgKDuunaFjstW/4Fg37Ia0nP8OrUduiTfk9ddO63KovualLqEjaImBFHz18e8y2aU42SsWL@vger.kernel.org
X-Gm-Message-State: AB4q+uF5xvoBuR2HVzK4O0puuSH/8hSr+9Xq4HjnBRAfAg0ceMjY/59M
	UZbo/Pp8DMLEY0XgSRsYvM/P8dSGmQRHyY6N7OrV5B/iobdsp8kar4Dq1QFRlSwlVFjv9aG/IW/
	OUpIrIpENKGqPwVfFmfZfJzYegFVfAF+FO+pOmuZhmH6iSSAJPHPeeIirjNO+v41z
X-Gm-Gg: AZFdTZdA2FbEO/Ys6XxJ0E7MNqOs/epcKnABMlby3FfSiN0zWWs4AJX1ZVhieWvG3qD
	vuoixf7ZchvWzYE/UYEzQf/gk2u9EfYC/OMAbcRPiIrSfTAsig5WDXQXPjk8SdHdZAsKAjUL7sv
	gLLGwRPwizRO40BfQMf3H5avZvlCfSRzxZeYs46kHVYacL1nRqZjxSZNo4MeTjevuGUbEwJ6PRu
	kgd1OqTLfJGfBWCnof4qxJ4sUDi5q8Kt7qKYE4A+471yCO328G54PhccLRWqhgARUVlwGOwQkw8
	DmXJOdhUhXD/N8ni3OMDl9D4uJS85GkdFsYJFe4ps7WcrTke7X7SGbqdhQaoIxY0YcvwXF6Wy6D
	+sjn56eMm+117/EJBiUeCScEs+Lnsd4Lr61xTie8lVGF86k4mNmgqnYCkBaBquBWsADMp5lnHWe
	EZWF32sQ==
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr53206071cf.3.1797414048746;
        Wed, 16 Dec 2026 01:40:48 -0800 (PST)
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr53205711cf.3.1797414048297;
        Wed, 16 Dec 2026 01:40:48 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf3ccsm61949066b.56.2026.12.16.01.40.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:40:47 -0800 (PST)
Message-ID: <6a18012b-2c5e-40cc-925e-8c1a4033f0b2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:40:45 +0100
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
Subject: Re: [PATCH v3 14/18] phy: qcom-ipq806x-usb: support the MSM8974 SS
 PHY parameters
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-14-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-14-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b225ca1 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=WzxZcAFpmhQLZZog9dIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: XVmtlGcJQHx-1wWa704XlNgwD7RZ6Oky
X-Proofpoint-GUID: XVmtlGcJQHx-1wWa704XlNgwD7RZ6Oky
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfXyLK1so+GFa6k
 Vd0olinLxNf2L5r5EI4skiFV1umRTyFxyKwznN59HX1trxLOyz8WfjxnVyypz7m9HrqibDhURa5
 x+GoICJ84SnOhsjNSJbwe7LMdS7v75c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfXz+NUIrTxkj5w
 EIXb7tVs+ov1na2U1KziMtmDJKSj/VcExEsCytTT7mUdlK2td3MXbZfADqgXP5KJ/P4uwNrQUND
 lWJx/JPfdxKj/wYzwwzDvnhMIiHFwhbLOwmy85X/DQhcX9Ecc80fXEcyTdIgKxIY4U8Bn2xA8yO
 VD2FBMaPDXkchUMQrraJtKIPSrrZ0fV4BrXUmsXs9awVWWGfY3aAHNqD5lvjNDHIyK57oiaxSfK
 4IM3mlQN8vpCF4hL0ApTBnipf21AEm37QExJ39J3U8ZKJtorbO5zUf5EBOEXwR+GPiQ+RP8Jaim
 aaG+x0BfxxIxEbJKUccJX3ci1SkBRGgjul24P1tdS86Tywu8102CmKEUITmZ2ZM7kQaXzOKUbWW
 POf4j2gHKy/kB8c8UvWBe36FcFtOZDq+pA6uReu5Ln0ulLvE9GsVJcyi7cFqidFrM1ESPc1FHQM
 FO8R1KpEeGCiBaGBQwg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> For the MSM8974 SS PHY the vendor kernel programs analog parameters
> different from those used for IPQ806x: a TX amplitude and full swing of
> 127 instead of 110, LOS_BIAS set to 5, while TX_DEEMPH_6DB and
> LOS_LEVEL are kept at their power-on values.
> 
> Move the SoC-specific values to the platform data and add the MSM8974
> compatible.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
