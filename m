Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413464;
	b=todfuAGPMdqP/wTomA5MXwO+xYzmcKF80Zq/vtQThwRS5HzKZQjsoJzUBw4qFGvQlZxW
	 CG2V4lttC9Vwq3vprLj5OY53m7HtoeSZNByld2PnpYtiBqMut0FMlWpmPND5yOpC4dggR
	 Nn2VbqkO4u7f9sOS3JFcxXkRNuAA+9m9rfEW83CLoIXo0OBVrPLfiKXwlBnwQMBTx2S5x
	 kuqS+wS4pqUhu9hGgyEROy5R0nGbGmrZl729eQsclJ2nky+CS98GAXPSWGaVuxgacNb0q
	 J5+H2K/vwNxOqZQlIQzaRkVwa6HGIKlWwZtyO+kQC7sxDIK9VdGvGFDlkDCkWrpdnHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413464;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kBYVr7sUeqKiWKaRUmPYRFpL0jSk5VPlhI+tDUqBXwA=;
	b=1lFBQA6e0U8N9ZBawXCYl0E0G5FM290WtQWWQBbyh8VANr6kmCklQwJFzcMb5d5Mz0xl
	 OfxaTCI8GSiq4wxO1F43KES3cJt58P2YjT0XGIH6igI+SgGRdjxRYeEyTg4Oc35l2Jaqh
	 4MpSieeyUzAomdSXOxMuHlmGIEM77W9Jnd+Y8VjsEZhs/vJK0b2Ij6JvCsa3C0aO7j6xc
	 7i/yT2xLEgQTJ6gIT+BRdYczPcPKorKDCQDMeLsiYfY6tf/U0XruazJDQaluX/h/9J/11
	 fRGhRNg6ySCMlYlzw3kqRyc8VT73keZUs6HYePXQvo8iIO9toSe1i85AsdHX8vYspqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="mTfqVdl/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="g/eRkVVU";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BD0606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52BD0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mTfqVdl/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g/eRkVVU
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BB2M423343
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:30:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kBYVr7sUeqKiWKaRUmPYRFpL0jSk5VPlhI+tDUqBXwA=; b=mTfqVdl/qn587lQq
	RPUnfLTvyQ1KpmDVKxu6L7USPwa/ybKGMT55IMmIqspTNqZl5mJrndPuQFxUkWvF
	fyHQbgf2qE3Mo+wDDogDsn+ZZjZ2NtADR707WxohRKtcqD/ekEuUQ6NvYjGqIiUr
	nF9Rm9DFaW2u5g2ppqORycAkZ1+mnrsQmw2CwEmDzcxZ8HHi6EXGpXwXqZrHRMGC
	E60OCVUhPwwl0wlTlEJThI82P/lgtqyQmaxJkchzvFNVS2Ll/upouObBamOrboSG
	FMnmBTZygj+lIjsXrUFoEOe/2LO3sc5iYya6K5IAStlBeEmZQQ6NU+7vFgFj2P+m
	O5uVag==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1ry3s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:30:37 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5602cdecf95so2676261cf.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413437; x=1798018237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kBYVr7sUeqKiWKaRUmPYRFpL0jSk5VPlhI+tDUqBXwA=;
        b=g/eRkVVU8xrml2U2JNHUdmdrb46kz7haiR285yzP1U+KlKRbhhhPE1G/zUOk4dIkDX
         0ISjunp0bs11JHE6MnuBpocDz+Hs2lE9wqeTXcf00yXRZ/61HQg4rLmnF1RutMFzx2y7
         RoPJjcoyRyPh3xI3Q8CpFJjgcCJT76DGFOyOjbNrOhkk1vxfrIBIJ5r+MMNjhlNKnLMD
         s6e74rCH4rbOej/Ru6l9jkpdmJ7oYvQBeoEZPFpxSTpkKlaXtArnQjJJagNftvpVsPKi
         qzzvkzIv5C8lyzJ7YXrSeeDIscuP+w1QIOEO5Gxm+WD+o53sex7x46Q87106+SRNf4GF
         AsEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413437; x=1798018237;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kBYVr7sUeqKiWKaRUmPYRFpL0jSk5VPlhI+tDUqBXwA=;
        b=vic7anFmFFV4cwJWDqlS/wVVwErmzIXNV61uLUAc/z1LBdwTUiuoKsPOKKn/ndfg9t
         Sv0mvLv/5qdSGp9hvygCm7YbVlJlAQMYp6HulFTMJtfjlWySw6smc4758StJm2Eg2RKv
         BUHRNJ44EYbOmMWHx2fLLt//MQl766lDEGYAUOvaymvCPza7w4yypLPOkPUTWYyirwQt
         6rBQyycT5+LuKSwZUoKyIMxsnIRtXSnpt8of5lqW8qajmu0aK0503NV4MqPtQh69mEaY
         AQziT3bJOLjtS/qhZtbDSJGjjZZ18M0L/5Rd96RaVegYvau0D87DFGM8JidTGxI1Btpc
         y76g==
X-Forwarded-Encrypted: i=1; AL+hErHhD2jYspHv4fmDI5HPlye/vDOrMCCVyGItt2dnvsICAVT9mbYYN4+iIvl6gjh4IrOdfLMiTzh12khV@vger.kernel.org
X-Gm-Message-State: AB4q+uFEvcDN8Zcq4r/bJLGPaVK5KbCL3MnfJBMzFiao66THRIQwSyZh
	nwY5Xw9lI8saIN6MSSuKV3iUQQ8Jws2Lpv13IT0sFby4F5hqrlPFj+1uMCAln87JSpSTWL7USnA
	IDczjG/ikU2KnbQCxyw7b9xCm66Un4PqS20KUkdO7kCmrZFDgxaZF1yFH4sZ1FxJ7
X-Gm-Gg: AZFdTZcpPTuheP2QEyyMi6JndLYWlLS/nCPhfer3HyrNg8Y1ydOGHcSwduv0JL8RgCy
	7pkccQkZrUxhYFyFlJrK5NrDlPUuf1Q4Nkae1HRinr5UiTU8fNSuS5CRN+i3QXBuJBxPjDe6ON8
	2/zIq3mjgQIId6pR0BTgTItnWo6BfoSx9aXKJFSDpajNGT4ZnZ6YG2yLELxLBqcKR1rdPN2PpFe
	5hN4QaOBtPCIhunITDIAQkdtEqgJJ/w13a3GCQuXmTHMFv73PVv/PAGlfDtEdlXMOHxvVOL+Sub
	CE6nTh3J6vG6HpXk/C7hYreZ/plNd7obWXhzWC9F8yXD1t7HH1OaS8CB1ujIIAJ/0v/jgbhGw5z
	cIOuktVch8p5l6JjKp7vtnI29IUlQNWthUFBGc+KKkF5wVuphsGYqIuFGIhpJFKwGek/i6/NqSI
	G3wmpkTg==
X-Received: by 2002:a05:622a:6f03:20b0:560:369c:1a62 with SMTP id d75a77b69052e-5603dcd7f59mr35466091cf.1.1797413436988;
        Wed, 16 Dec 2026 01:30:36 -0800 (PST)
X-Received: by 2002:a05:622a:6f03:20b0:560:369c:1a62 with SMTP id d75a77b69052e-5603dcd7f59mr35465001cf.1.1797413435810;
        Wed, 16 Dec 2026 01:30:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f17920sm60826566b.84.2026.12.16.01.30.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:30:34 -0800 (PST)
Message-ID: <6cf497ea-11ad-4c9e-93cc-c8971033545a@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:30:32 +0100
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
Subject: Re: [PATCH v3 07/18] phy: qcom-ipq806x-usb: fix the PHY_PARAM_CTRL1
 field masks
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
        devicetree@vger.kernel.org,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-7-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-7-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX70t/2zJPF4DN
 fUM2rJ9x17e+rbxaoJniQ4i6s4L+bnzZLAKcbvzc+V0//9QocSVEdnqnGF3QSrk1YaZ+u7PfvSK
 3D8iqFcJLnKUxjPL4ymTtWlgkuDxi2lE+EiUZdSplZos9eQ05Xna+b4dJTFxzzoACFwOv+7y/hv
 I4Eq1HHBP3rcLMrNrUh6nJU3GeULKXiAMpv5H9skv+7NlXzkxmnJc3w7+vPuPDO5cK6uxcCoeuC
 h53p7FWtlgwdyB3hw+/nY10zy0wxr3zlfJD+nfJRAPQ08YuNYATF7c/D0AkQJZU2WrhIFpdn5zZ
 LvDXyhY2wQ/6cM3qlD+sFpG98rIo/FecRQKYJyB+tAb3mxv7WVcjpwgjuDlWi6ZC2OWLtlzUPv/
 ccqasFfXMh/87V4pjqo+YMbgxgK+46aDxG13rbBIwkp4RnQCC70H/L9n63/Lecp/X4W7CX6RfmV
 3/ENJZYQ6Qie9WRYOnQ==
X-Proofpoint-ORIG-GUID: J2IKnFv7P3T3eZ8VivemiUsegCug3QPs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX06Kuhlx/A/WZ
 ZxGHaryXTtw4DFFR4ac88zQen+ToMW6crzjqv1ch2wRiT6wAbyn30mUEUs0zduPrxiF54zSy76i
 tENnKORACPIvyoesgu+HjP9EtuPr/zE=
X-Proofpoint-GUID: J2IKnFv7P3T3eZ8VivemiUsegCug3QPs
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b225a3d cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=p8nYo3Dtr568GL8E-tQA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> Each of the PHY_PARAM_CTRL1 field masks extends one bit below its
> documented field: TX_FULL_SWING [26:20] is coded as GENMASK(26, 19),
> TX_DEEMPH_6DB [19:14] as GENMASK(19, 13), TX_DEEMPH_3_5DB [13:8] as
> GENMASK(13, 7) and the [7:3] field as GENMASK(7, 2). Since the switch
> to FIELD_PREP() every value lands one bit below its field and corrupts
> its neighbour, so the masked write-readback in the SS PHY init reports
> 'write: ... to QSCRATCH: 4 FAILED'. The readback check is also handed
> the whole register value instead of the masked fields, so any bit set
> outside the mask fails it too.
> 
> The field at [7:3] is LOS_LEVEL rather than LOS_BIAS, which sits at
> [2:0]. Align the masks with the documented field positions, rename the
> LOS field, and pass only the field values to the write-readback.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
> Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
