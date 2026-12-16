Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414451;
	b=NK8zYtQ7pRwG/c80WpHewrti+NoljQwxjMtRGboMVW37KJiZ2YEzHCIZjtf/oyYT1u4h
	 hHoRWs5wSoau/k9pShD9ZiY01mDpz7XKpK0G2vG1p8p5DSoJXFC/f6+vdulDC7IGM6sIK
	 wBbtcyoytSiGxyNYR/hf+i5wKPSEGaPpH2KZx6Y9nISJYdep5XVdiQQsElNwkuZiD1yEd
	 3d5mbiztO+ONu+GTxS4g3FqxrnW/CVHN0hC/XyKbrwkgvR4cNDOvXvljUjKblCwYvAHt/
	 yPpfA8rQN2Yt/dg+kzoRNssc7NeDgQPNR/1t+jlf3PTdykgVr8t+0lXkzcy7+4Qx94w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414451;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=u5lcyOo2PjqpW0exyO6njypUjo2vT+8cwCWL+IVb/yc=;
	b=YzY+iNizyO37j9J+n9ufsSOgyOrd8iFY18RnMdWqRMdqpxlTaNN1Kg+DQ709r8oMta5L
	 0zIyMpekceRoPHLT73PJAPBR/p60OZRuaZPP24mqEfJ2shsFDYfdatWLud9qbK5HfDb7X
	 JvtG/zu10be6pp4YpPxQhTxqcBErqezpkUOxHhzG43k936hY21JnvF/Pf0nZylC5p4Fxr
	 DMGs6o16polW1KFiKv4SvsWpzGfipypo30GwYCtMW2YMr2B8jnoW3oQj9R9CkjWckKMVM
	 srgnTZZABQo509RXsiB4zch/J0v7UJHNHQibuPIgzxGltLmnF36Hi6ms3P3dlBol1FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="b/q/CoVK";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ce/wwRCh";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC3D606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EC3D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b/q/CoVK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ce/wwRCh
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BF1G3806555
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:47:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u5lcyOo2PjqpW0exyO6njypUjo2vT+8cwCWL+IVb/yc=; b=b/q/CoVKUTGWFAxT
	jBJrAk6Ia/lLpfPH8/ahWVToehvvQ+xGSpi8x3hnlf7AXTr+ArRJeLjThKx5so3N
	hhJkJNdWXp0EXssJFmE7VWE4infUMJlwrG0g72QhKLPWUzLYy7Ot/9/eRaIhSwDB
	Zh/Qd/mWxZR/pNjoQflsfc61iMO6MTqcPlmOAaaDbCFTy+NEyxgm7Snd4b/WxXVa
	5Wu9SGuD4b3i5Bj/lYbgdD6jiKSRHBcr+z9t9Qd5xy766zBNJy0eA+jAZxFfG7Dr
	f1fznr31qs2TbYqBtrM6BKBepHflwXXku2y648dY9LLnrd8K48WmGEknErH9x1c4
	KpAMXw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1w7t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:47:30 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53635fe2335so3247851cf.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797414450; x=1798019250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u5lcyOo2PjqpW0exyO6njypUjo2vT+8cwCWL+IVb/yc=;
        b=ce/wwRChwLP5W04bkr5uNjBaeXM1v9wK8wRPCLXfHz+UGcnTuSnu9pDh89lzXNtdOE
         TDtCRwWrxO3Tap+/THth4nKluB8bSYTdq+qSgWX7Ied9EXTz/pi4YM3njovpTffQD9ZQ
         Yh6SQHwCdRXvNnqggq4f1U5GwosLXn352ubdA9V9+q0iM3W/6j7TqCaNLJpNIr6EiCeu
         1JLsfj68BK/wxmO0D6AE+wpEh7xWRbZynHdjZT6irotTGc4Hq1m6Tgm8ygESTdVNJtsk
         q09dPXKLLqkGGmaRKEGm3DrQSKds3FoMO50tdFFhV0ulvCe04n3NchaLzT5fevQVqUja
         v2jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414450; x=1798019250;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u5lcyOo2PjqpW0exyO6njypUjo2vT+8cwCWL+IVb/yc=;
        b=TRO7JvKRWneSvbrVSwJVve5HHZtHwg2XdTejz530EaX3l0b/EoMcuECYNN+0YjtOjE
         vZ92j1TzCK17x4k7uzTkUikJR/HC51TBeTsNFMQDkzpr97EhP/QUo3h/MnMT29um2B2l
         uEjkJ6Pvkwl+X4cg4NJ+wcuSbgx7isqSvMiLBR3Pz0q6fDRYc1XZhNmwL6eMKpUw7/r0
         pceJxYVkHc9icjrm7i3lEl3Q5I6cjbbS4GpcITViccCny06tcPzJd64F42HEP0AfuQHN
         nown0iV8byiVFBq5CkVu8EvWU962dQWq9UoiGR49Utk6RkQ1/LuogHg+55vILXoQXl/b
         GNbA==
X-Forwarded-Encrypted: i=1; AL+hErGnVl7oJOVMLAAip9dgeFCcijrK8u4PJFFnSMN9lni8nxoSsjdfDpukFJNkMEQ5h9aL2Xtnpshm5KXs@vger.kernel.org
X-Gm-Message-State: AB4q+uG4AT3kzijYTB8RHY9aVJgrMt2rkt6sKKQnkQi9fvE00EQgSckc
	nSm1KCivFvrnU5amJNW15A7X3xQsCHtiR+tkVbRcHelN1Cmqk2ns+UFjqGg1CuZ3ZNbgDbE3Emv
	KDy1QfDiBKl1/h0Z04Y569YLO056/zRqvg6lMVLzmyQ3I0fF/VXTP2wW2LTkF3GDv
X-Gm-Gg: AZFdTZd01V7OMbXogF2kO1KG/mjjpHqf0T++b9/ubywqwomD4VOxD/5XFn8XvztuXpg
	jjw5nz76SAQ0oPHe7zoQqfHdf1ZUR9lbsa85ukVuuhE/41J/iTQqPdoCr5sRN5ktV5lkKcsixkp
	pcy1uZ1WzdMk/522n7V7T/42AbmCktpkitJkX1x1QP5U7gBNBVq4S549FPs58sLTyGAKc0HDZmZ
	XQRbrh8rnmn+lZkGZBB4+JEPFg0OKzuwXkBWQ3SkK9MyhALwXuofy3kBtdEDyEEDq2yDpGZBGP2
	CqGYz6DaJbNYYV7mNB68KR2uOkHqM8MrQJkF9Q03wrH+FkJNTCkP2DEnCb8oKRgO5MMcypJsMzB
	ztkfxaUyxNCEh3CPgA2C/XV7qd/LrjUwkHyD55fm8uO1FVqz1+OyRT9NgA8Sn0E4lJp4YZr4T3P
	CyUCUHgw==
X-Received: by 2002:a05:622a:ea10:20b0:55f:df53:2577 with SMTP id d75a77b69052e-5603dd19ab0mr37227581cf.5.1797414449673;
        Wed, 16 Dec 2026 01:47:29 -0800 (PST)
X-Received: by 2002:a05:622a:ea10:20b0:55f:df53:2577 with SMTP id d75a77b69052e-5603dd19ab0mr37227301cf.5.1797414449045;
        Wed, 16 Dec 2026 01:47:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567078191fsm64757566b.0.2026.12.16.01.47.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:47:28 -0800 (PST)
Message-ID: <9e8a5229-3270-4bfc-ae89-9ed5eb71ce64@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:47:26 +0100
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
Subject: Re: [PATCH v3 17/18] ARM: dts: qcom: msm8974: add the USB3 controller
 and its PHYs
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
 <20261216-msm8974-usb3-v3-17-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-17-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b225e32 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=TW9wGqM_VwtU34YUd0gA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: zGwgVuKfovrra4qH6ekQTezh8buorOlY
X-Proofpoint-GUID: zGwgVuKfovrra4qH6ekQTezh8buorOlY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX9NpjqSbXS4yy
 FwHHeg3KwbTbi/XJPuEXQ47nD0to7DdwXQfnxlMaLxkvg4pEPm9n0FFYVsSzU0k/xwJS/NyNhO8
 qthxo9ztcJjy5M8QTegSD3cFyaH11AY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX37ojhA77Y5QT
 kQPE2kXTNBie5/Er8MTuAsTYhVW58CILiBHwNB4VmQq9+S7FXO2mevh15uLWZ1MztEiE3xpXT4W
 RfQwj5Yz3V6nenwvdauovVsjFcLBzB04h5pu9WJf//siT2c/yCuhPfMiLPPNbH13ypmHUoB4vRn
 pENhqCyDdht0f510rq9FVCV2stnUxWK1psrK9O+7pggJ/CjBWLQC0fvs9ow3hfHcbW3QAhcd9o2
 6PTXuNgNe4SNFmJdFJ+943tDdA6ff4xpkzJi14NhphwyxjD8CG77uobvraVKG+kUhq3MOI/8K7c
 kYdOnHiG35vFtKgvR5+0nsb0bVazYpZ3chWa4n9PHgZvvQLWKFf8GsuamGvoqFWsS1JHJ4KCf6x
 uFwuJnkUxCsvMgR0wdrygi1wLrP3rT8kIU2RjDaAWDiV3G2MqZxcFyiIJitr2aZTQhkFt/gyuFO
 yDxzjFuTdug/tyFFXRQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> The primary USB port of MSM8974 - a Synopsys DWC3 behind the standard
> Qualcomm wrapper - is not described, so boards can only use the two
> ChipIdea controllers.
> 
> Describe the wrapper and the DWC3 core together with both of its
> QSCRATCH-controlled PHYs: the HS PHY at qscratch + 0x00 and the
> SuperSpeed PHY at qscratch + 0x30.
> The HS PHY reference is the 60 MHz mock UTMI clock plus an RPM vote
> keeping the XO alive; the SS PHY takes its reference from the pads,
> driven by the PMIC differential XO buffer (diff_clk), matching the
> ref_clk the vendor kernel hands to the DWC3 wrapper. There is no USB30
> GDSC on this SoC; the controller and PHYs run from VDD_CX, which the
> vendor kernel keeps at the nominal corner while USB is active.
> 
> Like on IPQ806x, the PHY nodes overlap the QSCRATCH region of the
> wrapper. They cannot be children of the flattened DWC3 node, whose
> child nodes describe the USB devices behind it.
> 
> Both PHYs must be described and initialized even for high-speed-only
> use: leaving the SS PHY dead does not just cap the speed, it confuses
> the upstream-facing state machine of at least the TUSB8040A hub on the
> APQ8074 dragonboard, which then connects but never answers enumeration
> in any speed configuration.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

[...]


> +		usb3_hs_phy: phy@f92f8800 {
> +			compatible = "qcom,msm8974-usb-phy-hs";
> +			reg = <0xf92f8800 0x30>;
> +			clocks = <&gcc GCC_USB30_MOCK_UTMI_CLK>,
> +				 <&rpmcc RPM_SMD_XO_CLK_SRC>;
> +			clock-names = "ref",
> +				      "xo";
> +
> +			#phy-cells = <0>;
> +
> +			status = "disabled";
> +		};
> +
> +		usb3_ss_phy: phy@f92f8830 {
> +			compatible = "qcom,msm8974-usb-phy-ss";
> +			reg = <0xf92f8830 0x30>;
> +			clocks = <&gcc GCC_USB30_MASTER_CLK>,
> +				 <&rpmcc RPM_SMD_DIFF_CLK>;

These clocks smell a bit..

+ both PHYs need a VDDCX handle

Konrad
