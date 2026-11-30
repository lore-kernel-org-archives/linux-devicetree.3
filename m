Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041082;
	b=qfmZ+fvKRmveOm1TnomyWMCkUsDe3JCXDLcpm13ByjPI5XDq0kd+FESFFRhs+2yyrCEe
	 weXM0BtskYPAiulo7GN6KjiyMjNALqeub6D4JwH79+DopC3JvCc2rbWGOuEIAsz10IO7H
	 Ru+0lEtSreeXP0IlkXSmeQ5Hj1fnMfdUFyMBFb3BA+JflWC8k2+7piJVZqRN8+I2eacvH
	 DJTNtEGlWQ/hnzVUxubN+GY3DCthZ3P1gkhbtTCEV5TpLwdAI8Qa8fiohTb/tIiYpJCl+
	 NablRuJ8rlz1E5D+Um2FHRFZ//Vqz2PfTVHALHJV3IiM9k1lKay6fYVD6Q1uN+Lx8Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041082;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4UX6pQeGdr+BHaTjXjIg3C861NPMRAin9GKHo+eQ4Z4=;
	b=bx12CK4PE0JcPMnKo0d/F9NROe+hlaIHYisCvJFQdsFYOv+keGzw3e63saC8zm6GT2du
	 GkJ927+piVFzswfzhShYO2Sw7eJJWBdS/3hyQuopr9gWk3gdxdIWSZ6XuseOZPjWcIufr
	 pob8om+eepPdafEREHUz1o8o4XFLYxgoPQgoWU47XUDaHMRJIgoIbtCwcim/9MPncP7ww
	 jdRzSbMf22hmRhER+evWMeHWkSPYo6B0AT3ofV0hhEW+n+9qMBu9Jo+Tf5A3IQX8mI0WA
	 +2Mr40FUMf7JRNlWl3fwvxjkHOqZlvDUnFFCAZb06zLN66YCTI8ViAVEGiVUHyAG+kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eM2s4u7t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hgHulHZS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D38F7606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D38F7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eM2s4u7t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hgHulHZS
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V10Z1721565
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:18:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4UX6pQeGdr+BHaTjXjIg3C861NPMRAin9GKHo+eQ4Z4=; b=eM2s4u7tj5BIH5/B
	jfXA+WE2LHsv6ANlmQC2pPqQBM69C2YG0XCwS9q8BPZ8DuhskvJ8uABUucF44yUa
	d+rr+qDf8Ysrq1gMNOsWa08SuT2SQ7+KjT3J4Uuxk601op79VI7tXvpsFDraLWtf
	/gsZqBHdYVXt/NZJq/1/kfIGyVvDi3/M16DIrpJTz1BHn0N4LDZp9/P0mdvnODSt
	kSblnLs4f+UJzX5T5ejQ4oTohgboez+e0mCqowj5yM3muIomxBlG6wgFIj+lV9ze
	kvs7IV6VC2/xwfgXECm8ZdgxVRd76biOjxIWnY52Ync6Mio6zq1bKRB5a7Z/5N8R
	2oZFLQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfs4p1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:18:01 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99edaa71f8fso31938241.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 04:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796041080; x=1796645880; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4UX6pQeGdr+BHaTjXjIg3C861NPMRAin9GKHo+eQ4Z4=;
        b=hgHulHZSdQ/dCJ41bAMKZ+9P4iyC9g+Aw1WP9diZZV/P6P9GwUZhIazAisCcC7zr/f
         hlnmN0jjka7xhJg+dSxIQK5DPW/sUus7oIhnFozbJjBbrlg1/s6PgknSWWToSsUFtnsX
         hcLVoSeSol6EjWIWY0NX9qs6AP2i3z4Jf62hSy6vT8ocJ/zHkmCSN7XFXdEVKf+f7MCW
         QrDnHE9+DFDqngnwWloDOfRvBQWAPISeoLfyrQ+JkIGothBVAzoz47vBQuzPSL9+5+Ez
         K7YQCAo89IqT8eZesDCO0swIFXueN3yLTU2YEyzvgC33JsUuY7aeF0edU0EP5sos1Ctu
         8SBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041080; x=1796645880;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UX6pQeGdr+BHaTjXjIg3C861NPMRAin9GKHo+eQ4Z4=;
        b=OG/UGhrZB4JUhk8/5bTOEYwQJPAI6JttdyFiGVDXm/H/pQewgnUXPCa0FN8WaXHxDQ
         h6NAHvfSm0w9Wo4qDoyUEeqoKj+5CDIh1gHVXorpET+GzxQcyMDDGa+bWYkDeP/TwLR+
         p2Ljor09E9xT7cT26iRhuiXhpOdoVs8zmTAaYSI7VylgBC3kJG+FqANNQAJm2QhgQoKG
         Pw4WQsIJiL4BpyEJcdunNckgaahJSG/zIs9MZ7EaZxpCt/GvIbhlZBBdzPAlBmvASOoW
         NYG0U9EwNlJEfyfd8GCGLR/cGLOUVdHgF89C3PauqfbSfFbStke2aEn8xDrDbV3xFLlH
         9Dgw==
X-Forwarded-Encrypted: i=1; AL+hErGblUHWKyXOvs+GVklRPYfERufh6PQbAvyCGc8m1SJi5J2yEZaONhr4ZMhW6ZYRv9MLIHPvXTaYW6ns@vger.kernel.org
X-Gm-Message-State: APuU4Z87tz+pH9WinahIyiM8hpbgvfldGsGG3ajamS80fWEOKOpEto+1
	q5UQasqNbbHqwGFojEJcjLpSjGiuR5vOVCN+W+bljZ5cOVMQfe9JRmCkkaxWQnMlCjhMyStbXIy
	Ro0wID+0qcQfDh8pFyPGcUteNY4fmzQ1hBYGrORnUfpyMqyH05wAz+3iU2DcM9O/z
X-Gm-Gg: AZFdTZfzoUMtiG8GF6b0rz1J4q7ijhTNcKo6YK8+WWs9nadRBNFbzEvunEX1/J0wqmt
	zDKh7ResGrIc/BDwFCRxvQ1yBunV2rfKkBiE2BpwpgQ3ppdo3m28RjJBfpYo/BiY2xr/herOzOW
	uj4Se4e+GVE9eVS5Mns8AxlOyI9uVverKvWZvLSQjBD4E7dDhDjVc/jvq6GT5Phv2YPwGwxTHuC
	wZYudvaeGmqc4/lEN/rR/yB24NamMXIxIQXzG9P5CaoaLrz46EfuWcZj5CBm0aOUU2TcSDlkSzr
	stHyx8PvgPV/BuaKB56Br8V2hE8HbpM3WwY7Yfgx+y99HtB8KE32U8rrKpDvbTVDZmqenOKOovU
	9Kf0vmbvco0meuhYvMxKZX0UJWnZQywQXZKdtKNMKSgt/e0v0kQi5WazfV0bmCJir11s3VzY=
X-Received: by 2002:a05:6122:6846:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5ee8aeb50e2mr23568287e0c.3.1796041080070;
        Mon, 30 Nov 2026 04:18:00 -0800 (PST)
X-Received: by 2002:a05:6122:6846:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5ee8aeb50e2mr23568184e0c.3.1796041079071;
        Mon, 30 Nov 2026 04:17:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc02a36522sm800220a12.12.2026.11.30.04.17.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:17:57 -0800 (PST)
Message-ID: <31e7cf32-3710-41f3-86a8-f3a002dff677@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:17:54 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2: Disable PCIe ASPM L1ss
To: Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-rb3gen2_disable_l1ss-v1-1-aeefbf366595@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-rb3gen2_disable_l1ss-v1-1-aeefbf366595@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX2clBF7DuVPVS
 dlYXOfAiNcV7OoFJQ6avHZ2Q3wJ0uSuye16GUp7lPZrpX7Z3KDPMV9L9J8lDlr+lqpilUPUSVZi
 nk40bjoBWpe9bkyXW45ZoJTdqMn8yGw=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d6979 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=rI7MzuvFdzHe_VVINmYA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: ZLIpz74idYnzPg81RkeIa73cs0EhGwaF
X-Proofpoint-GUID: ZLIpz74idYnzPg81RkeIa73cs0EhGwaF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX0Z2C+h2Wr4hN
 Nl4cq7P0bVlBMOZkUCRD9oVmKLrRWf30oJ3osxL3V5wqkmNvZp9xTxRV5nZL2BMxnj23rniqNI0
 nWES4Sn1+EvTRw0qeT6Qq9mZlY/gL+RaqQc3h6Dk8nWTt7BdcZ/vW4jfOMbW9zwOx7zEmM2MId1
 VyJpRKBPB1Dr48R978TpuJVvldIzw3J0SFAqFqLELBGC6U2iRhFZ7uOiaRyZIlzGIRScF7rBPTj
 7OZKAZtQWP6iChNH1RmpgryK6S6bYbEkTKB3EKaHLgCzzTMxdUxM9zUai5I8W8a8Vvi4kpWEq2k
 1PnL4xUMrkIEA5qYVs73t3HiLOUnwnrtXO1F9qS0yTSB9E9+q78sVBfSkvT8fLZzuI6cQGSN+9l
 AQ7XOuiBh35jDzT+1pBx0fiw/HXPtZgju/c2ILZ5XBLNhkno+BUdgMeGXoyJqUiyhOP0m9wqN3m
 ggXcgTUZTusnf4nCtFQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

On 11/12/26 5:40 PM, Sushrut Shree Trivedi wrote:
> On the QCS6490 RB3gen2 platform, there is no mechanism for the
> PCIe endpoints connected to TC9563 switch to assert #CLKREQ and
> initiate a L1ss exit on the upstream link between the PCIe1 RC and
> TC9563 upstream port.

Is that an issue with the switch, or is that a very flowery way
to say "the CLKREQ# pin is not connected"?

Konrad

> Hence, once the upstream link enters L1ss
> and the Renesas uPD720201 endpoint connected to the switch downstream
> port tries to initiate an L1 exit, a link down is seen. This is
> expected because the upstream link is still in L1ss and PCIe refclk
> is cut-off.
> 
> To avoid this issue, disable ASPM L1ss on the upstream link of TC9563
> switch to keep the PCIe refclk always on.
> 
> Signed-off-by: Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
> index 909039816a21..df26c78e8a8a 100644
> --- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
> +++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
> @@ -891,6 +891,8 @@ pcie@0,0 {
>  		pinctrl-0 = <&tc9563_resx_n>;
>  		pinctrl-names = "default";
>  
> +		aspm-no-l1ss;
> +
>  		pcie1_switch0_dsp1: pcie@1,0 {
>  			reg = <0x20800 0x0 0x0 0x0 0x0>;
>  			#address-cells = <3>;
> 
> ---
> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
> change-id: 20261112-rb3gen2_disable_l1ss-dee3d53fa53a
> 
> Best regards,
