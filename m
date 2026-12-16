Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415348;
	b=sH6/6usxmAGiSdQM4sHvVNfBCwxAny8WCmoZv2G2pK9kozH9OXEMMtg/sfBZF3gdubx5
	 GI521jyX0L6MpN1atw64WGVaq1w2ADhXTVtqbrXmB/eal7ok/AiwcRrDV8YEhUO7E3Q6n
	 6lFH/8ZZy1FmMoIarXe4pBRwLNqFkkpzVj1iEyTgekXZbh41rDjlBEkjz8n2cnIvOKEa3
	 lcKM8fATwNMXTHWQTq1mTVss+GchUh2ia+iC8j6d948S6HMvDLNR01DqoiPFVtm9/KD7O
	 YQxxbZ3fnrVTrqE/ITxkqr7q4QuiRia0E0bEZtEfB3mztQXkoJVueC5a9aeAtsAGkKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=;
	b=t4DuzcWg4rIW31Za+6P66I0sCmhrlFny0Bgoyk/eUCGAdadKPsiHCgZRRVk9zTlgxukS
	 6XXV7klEXc/L9rEwmGy0n4zqfQb2iqonEFJttzR8kBXDl40xCL+etBqb1Lhum8Z49hrhB
	 6FpOI5hICvRvvfuUcBH4x15hcF0UcYk0yyBmK/trk23JK0fqfqPcIYtXiYIrTFS1KXVmO
	 xDgXVSidAfCqb4VDP+jEEtooONcDcWvn1GtCMux6AJuFIOuJyxG1kQQpjlMegIEMzuE/k
	 n+T/quMB/0yx/CC00Px2sfDFDeGg11k+mybZYt9j3hZ7N8avcezwLIPn6fmf6EQGX6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAbEcECD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQeWxnyf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF27606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DF27606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAbEcECD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQeWxnyf
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BD813806033
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:02:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=; b=KAbEcECDGhhgWbnD
	+wSbRAKgXARX1UdNdNa8JR0iJ82V5Lx+pSd1HUKXPGJTp/Kh4J4YtJfZY4UOs0y7
	Tqb+Fd5P4XaoJIB6UPljToGPLwBaEBMVPgN1jXKB+5XqW94g574YarVbP5CAoxJS
	gpc0Cd1awahJCzlRqgmmSVMKtN8KryVP9aHSLFfnjzsC5Tkvo1wl4078k/GRqIbS
	kJpJGNYX3ZpoOoX9mBnEwSeZ7gMtREGEJPpTmmwbt/tfCIcVM5AmupoyTMjyKM2f
	WhgWX80KPuWBtDH4QSw+1IpcmLaZZKNrkWo824Wby7qDij032pFVi+QQ4uq6lZQI
	pqESWQ==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1yjc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:02:26 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f04ab90a90so31469e0c.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 02:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415346; x=1798020146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=;
        b=AQeWxnyf1N9YtAyzaHcds1KoYetRGsQ+AA8MR7EHcqRCNeKbt0NJeuhAdOS3qSmc0K
         wgLFn5LwVCKxRGyA1eFWohJ7H5yAof1/CRhnQiWT9HCHRu/v4Sxtj7jVIu6dd1SrDpmn
         YPdwmfOioqWKq0JcdVBQ/OzlasNbaePJGyhvJOGAaLBcmC6OADLjBxh785GXvCzJoLh0
         uTz7dRpUS1MFyE+16pxpnnzDUvhBwRpdZncsSemtSxtAr65G0imBzQaA8xFAsnQgjMfA
         pSByvqFUoOp539EN/GxXjQ3/eXfgNXUjQ1HS55FLndgAkg8BBdaVPJoGVlEspTgIFC8j
         FFvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415346; x=1798020146;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=;
        b=IFOhy9FVIQrv4BKD/xrWTQiQqkOlH9CDuj/qtCF6OphRTURdXn68WKUcWpS07QgIkG
         qyUUUFr1fIN1qEoQc+cQoVEqVUxQFIp3pHkWf9erbvfekNSCyImCPuEbA/USf7KRWrS2
         uZ8NveHYixwPfIV5aEn34DaFJvBSFe8Gq8B4rTqP0oQBczOTMHJWn8c5H2NzXoLW8O8p
         QQuPYkprzFzwHSgyGogS9fnuqLdKX6T9LL+baxrA5e5IF/lfeZrv5Pox551j7+0Pj3JH
         e1Z+XStIdgtO3AN/xcSeGqqLfaLqdVIWqGRotJWoF1jVojxf4pNG2Cwp1abJ/97om6io
         9+8A==
X-Forwarded-Encrypted: i=1; AL+hErGQ1oQMXELoYvOO8EbttwI8Cxazpe5WHcWTTlyuYdmwXPtiquS3P7mFIjLOhd5a/yffQIzn/WMLlFZd@vger.kernel.org
X-Gm-Message-State: AB4q+uEsKDb/DM/cVULS4poPRh5JYfwiIhNCiXudyhxhNNB1qm2/9ZjC
	NH285XSj816/4Vm4x2KK63b/FTYLIBfCx7KjBKjDbVv6miaoSq8PxNd5AFLoQ7wkS31PtcnRUK1
	/lNkOKGTZAImqquUNl2oXjhD5cvMxRvdCh6A+D8YIx/jxz6v18fWWwOM9IwJXikHw
X-Gm-Gg: AZFdTZfcrISepAQHllhYP5wjjIayTq3ri2xVq9ffAq/9HAhyZ/6UeYBrCJ/vmGp27Us
	U9hU7MneKuryupz6swBNOT08RniGt7GRYeWNglwlV3JgaZY+iPyJd81IDuWVUAWAeixsKgeHaAf
	DHS1rh21xcUTtFFL7IGiCYwbg66QHSdAZ8TqGBdObS3Jfzx7MjZk/X36os4ACKERK2e1bI6Xn9T
	0tziGTA8WwyLCidxGJ1rgH7WDKslC4ZgXiWStW/Z9GvyvXcyDJDKJl2j8eR05V38lLzWO+htn0i
	X1VCtfUUevmAirLt9aoLwIpIbwHwP4evrCABLYG84EDQo/2b0n7pgM10b48KBMdp0YRs9f8E5WK
	nTfPSD15jSKM1pAqH+TGaei2WltaYEjsvSbhJKAPC0K5K+XzCl3QKqWisuuShsrdJ9Ay3mD8dGA
	SzRZ4RSA==
X-Received: by 2002:ac5:c80d:0:b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1ab57a67amr1234736e0c.3.1797415345716;
        Wed, 16 Dec 2026 02:02:25 -0800 (PST)
X-Received: by 2002:ac5:c80d:0:b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1ab57a67amr1234722e0c.3.1797415345264;
        Wed, 16 Dec 2026 02:02:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0da1sm65203166b.61.2026.12.16.02.02.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:02:24 -0800 (PST)
Message-ID: <7b957238-05da-42ba-831f-85abbf09cdf3@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:02:19 +0100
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
Subject: Re: [PATCH v2 7/8] ARM: dts: qcom: msm8974: add the HSIC USB
 controller
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-7-f0ecf46d43bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-7-f0ecf46d43bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2261b2 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=q-W_fpxK4JZfnsOTfVgA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: G3z4HYyhYIU7zEkwnz0HTTZBKtd346Ve
X-Proofpoint-GUID: G3z4HYyhYIU7zEkwnz0HTTZBKtd346Ve
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfXxg/GQCgAm/Vq
 0tfgXcvNyz9srRnDxr/yVWi46sy2ojC0g9ZAhP/pOoAAH1JOyXQ4+CWNIreUkdXPwsWaR2L/YoH
 z0PmD0qZPwdIgjK98MwruaDzDPBqREc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX36u2E2ghr38B
 6ykgXg4PzwNEuKee7opuWBvzyDyTlfi2hmdDDMRTUwi3dMjrR6dkrQDqA7ntvt2V4cFg5hVlgOD
 /rFBH9XtvEImFZqS6LWqwckNiYqSenIV/pM7FCzMw3Pw4Qr1U3n72SgSywziNz87fg9JNePooLk
 uXJeAWTo4PKoSW+RyyVCCrghjCif1V7n0aA/25XzPvFc6Xpnt5ylNwTaqFVeen4IsaNbuwtMrJz
 f1Mb8gFHGvJ9WnpU/ZuUuT2VFhyn24prurhYTPJel4CFpdbh/RKnNdkyAONIeexUWB07DXFEKm+
 qpF1By14tsJDK2MCD5YClM1kStGRxD6BCOWVg6LQUZwfBYzAetK1vdM09/HvwJeB3dkkhxLOqb2
 rIFnA2sDR2x4w0lE2NSpNuSvV999YAX5/82YoarLl+Mc6S4CK94Y4D80Bm/pj9CjsBJ1AKrEfva
 8lFGHTNTT7j+vDe8Pew==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160039

On 12/15/26 7:51 PM, Dmitry Baryshkov wrote:
> The MSM8974 HSIC USB host - a third Chipidea controller with a
> dedicated HSIC PHY on the special hsic_strobe/hsic_data pads - is not
> described, leaving boards with HSIC-attached hubs or modems without
> upstream support.
> 
> Add the controller and PHY nodes. The PHY is a ULPI bus driver present
> inside the ulpi subnode. The controller requires the VDDCX corner at
> nominal or above while operating, as voted by the vendor HSIC host
> driver; the vote propagates through the USB_HS_HSIC GDSC and the GCC
> up to the CX rail.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
