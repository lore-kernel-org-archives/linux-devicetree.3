Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517226;
	b=vyXNzWWXEfaGLc2eGAH5QOywKx1TUcel3UXc620BPY/FglAO/ciFuh8TjZbZci4JnfFX
	 LPYNXP0HWFN4onvG8akhkrj/f1xTLalIV917Q2X6qbpmLr0KhTx98+2doJtz4vAsxM6ZO
	 3HXLbNrGWipMAEbK95YDQaOkG47zpVKkJoQ9ZqAhOjP2LmQAT9k5ukJFRGDJYiFeTVw6Z
	 tdrOijMnYr7+wsg/7XkFFRFqLfwb/r4fzjD4LqUpvR3uKG0/DSovL76Hdnfc0e4nWNjJp
	 FmRUNb76towygnxFKGJ40SP1pDu8YIzNppm9xBpe/uKD22RljDzm49XF0/k4nTWCf3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517226;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gCM/5ntc/IkzKFyvFYqGr2+L2qFn4k2wQdAiYyueMyU=;
	b=Usq3vVDG6cVKSvL/EZ/Db2d2BCVuJLrzLRh2124/h4+CXnnk6XvNqblV5uoC+IfQrwnx
	 WxEHbms7n0gUp8snTNgFmf39N4W5HccjD4sNklN4cV2S1sLT5hEDzbA0nYugyavCS1jrd
	 DYwFVPlqLDW+TiJqK/bTbVDmv77eRTZxnTKC3w6cmbf9/TmzuoYHvEMV7nMHaHtZxZIw8
	 8AIWlxlu/V+OCsnsiHB04EWfU1mnZsXcC1ETgXn2dJpnXEGxrCSeLC7V3HTGj/rCUyoM0
	 jmKBCWB2gAcjSeVc65EmpZTEM8IeMwoWTXPfz2rMjZFngRYActeiws6heP4XOkU5giA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IpKpVFf7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V/QODKC2";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F58606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4F58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IpKpVFf7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V/QODKC2
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQP6H2912886
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:20:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=gCM/5ntc/IkzKFyvFYqGr2+L
	2qFn4k2wQdAiYyueMyU=; b=IpKpVFf7CgGg9rU9F/KG503tK9aYKmBVh5wS1Jez
	eqRKWJPNsG4jfG69RXKo/arjZE3sNLR6r1HQhZOaAAKgD3l7U5wv/XIptYWS7BUi
	vMr6uHcNRiQCeO0dMClNJFwc7pUPS3CCh1jRMpvA54Oox4fv3Q4ncSAvbvn4BC9U
	SNZRoTKMN5kj2P2NaN3K20YkvYkCY1s0SEl08CGY6Ci3S9NPraRiWa1QNYxYWQEH
	+xQISGIeMtV9gnZELVsVAQqr0WWTfY2Pjj6+IFUR3TZvqpSZnp3o6GNW+h/krm28
	7vlwFlCMgwpouWYXyEJUbk47R0/9BSLkglm9bvjBNxxF8Q==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxmnvu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:20:25 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a1879ade33so92149241.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797517224; x=1798122024; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gCM/5ntc/IkzKFyvFYqGr2+L2qFn4k2wQdAiYyueMyU=;
        b=V/QODKC21VqYtRPfXBF8+mBSbB2PxU1YgazCICMlkDYXwmxNl//Qz6l2mY5Pul89QS
         M/+KsEznw/cSLVvkE8X0jiSQGhV/hAhNqyiUVYdzjLA6a7ExWcLl9ClIb9b4ToF6LS0s
         MpScFWtgfaX+2v5bJ5kPJQa4xjl5gJPGRoyWp2IIFUm8BhR2Sl6PtnWreTA8/56GaLmP
         W7LyWkSMv76VA5hK+zNFYKrnb8p92L0TpYWIEpXwlg+ZZjsSta2p79p3bC7pZn/oQ+Te
         VByU38UO2pTIr4NAhqL8+/8Awaz5oq2rR+frmY946yAxCNpMtBAXqoP6T1vk9rUzlYtt
         ++iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517224; x=1798122024;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gCM/5ntc/IkzKFyvFYqGr2+L2qFn4k2wQdAiYyueMyU=;
        b=TEyNNARvFNM15ibWBIj09v49zlx/+XpGXpgZA4L07mpRPhBNL3mPqsITTIE2RmydPO
         wmbqrBLbo7rWqorZ+KjRyVw2AaanpH36XalKKIwmhjF1spHYQVk/88iz5JBFS3R7+/qf
         X2arLOBxaKaF88sVEgnQL5CUaHTWSDZKQmM69SW60UBy5jjF6jK4yJtPByaAFCm1XshH
         P86PaQdQ2I5ywNSSyk5+JW1fLgQHRztRaDRyvsapni+oNRP0UbyTbdJOjDUIWhKSI87n
         xfILi1uTvB1T50Nuh6iYHkXSQgRbEWG0asg7SQvh4jlpejm9UjBevILnUy2MtDQ4ASyy
         NjEQ==
X-Forwarded-Encrypted: i=1; AL+hErHUESwjv6PN31Qw1XNqcdNyQ7XWMT1+LFQ//GRknnXVagYdGiOdfyhB9mpqbo978HyQMyAotPly7AO6@vger.kernel.org
X-Gm-Message-State: AB4q+uH0nYINiigTDTbP1nHV0JutFMHqx5hyYgubxX26gxweGhIXRSRR
	Cm2/p2u2SoRS7Vcwopo+pjGq7HMKILvNvoBrJb35HdV3/4EAWt7tfn66eUyEvVkUezDY2ECr7MM
	tlvzGspjAGkc4/+5bLMt/LFKA6pk2CfS0grKwGR5WlYlY/zjAguAqmhp7lNcySUKc
X-Gm-Gg: AZFdTZeU6cYqG0R3p1TPrOASVUzhMtU/xNWtxZMvwQ/n/3a5jYAxQ8I2SoFTmvVRxPu
	lxVc60AZFt/0PclVnpKOO/VhueYEhr7Qb7D+evJmLpIj1+41bqcwzWkAGuPANgkQ4ozp/Vaboq3
	+gha9FFOD+39BiAuf8qQTNrg9I+yU8s/+tUIUhbAd3y1jv0+VyWORKQAY9LK2bJwhu3WaglOJ/G
	xDLBEZ53FkRIDyD9JE6mXjRQj2RZQmh4ntTwBdEkuKXGqIdrK7lE9NtsuyS+fe9mNn1vZ52vqR9
	4rMaVxIGaNYNCczelsA14nmTqWKVwoQnhpl8XaQk5cmUZijjYfdJYpfCkV9wdMVyd0ReDQbS3cx
	96sw6XCiOIQMRNdNnd1KVaSRFLPCeuTLb52Ens/JKYSRwfXc885XTKHtpZFWGgU4XTXaYcAAFEb
	hA
X-Received: by 2002:a05:6102:5127:b0:7db:d7c:d5e2 with SMTP id ada2fe7eead31-7dd6bed4cb3mr578349137.3.1797517223929;
        Thu, 17 Dec 2026 06:20:23 -0800 (PST)
X-Received: by 2002:a05:6102:5127:b0:7db:d7c:d5e2 with SMTP id ada2fe7eead31-7dd6bed4cb3mr578289137.3.1797517223086;
        Thu, 17 Dec 2026 06:20:23 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm207403125e9.1.2026.12.17.06.20.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:20:22 -0800 (PST)
Date: Thu, 17 Dec 2026 16:20:21 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 13/14] ARM: dts: qcom: msm8974: add the USB3
 controller and its PHYs
Message-ID: <otbesnuhsamifls6ljtwvojpvfodycvgm5em76lheslxd4j2ms@bq5gv3todtfe>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-13-355309fd8af2@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-msm8974-usb3-v2-13-355309fd8af2@oss.qualcomm.com>
X-Proofpoint-GUID: SEbOjDqn6zXvzMJKUf8CEuFOrcZsVoU4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX5JkxFziuJq4B
 kr/bJ6NmRRI9SdlAxWnwFC88vWEO3z6L9HlgjNXDijIBt5huXlzCepZBRMCrFR20ON8Crw2F0Ft
 t1+d8Mk9+PuX/njbDSnJfef2FhisHoo=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23efa9 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=TW9wGqM_VwtU34YUd0gA:9 a=CjuIK1q_8ugA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX/NG9vdsrnCv1
 fFPCAb/dcclHZEXOrkexZkWRe6DFHJ3vbUe+2IRITG1gH9P9stgWrpT9aFKD1ugTT4uNX2P2xKR
 4UZloU7lDscO5NOoJ37h7ViAOGafD/4Cl6a6Vpcda6ZF4CKMnpHi5hfiX+qTKRP5C5SsPGkd0wz
 t6cl1i/uy+S6L8UV5fYMQOkuomcckXT8t6iWGWQopmeuuqlEa6z/b8b5ItNaB2b/va8ElI2T0Fi
 zL3dpSoYauYW84971S283/PQ9SaZ1bZvHgkuH+tgeeKonOVJOKK0VQyaF7ix8ZNALKRKE7NOP5R
 jEPwqNOpF80EAUWHeEcPAOIKnWioncicXx32tP/y8WgSIpG/tzyOJgnxbPs1ATElf0FnFx1IuM3
 PJaQbTA9rPY5o3HBF3IJOkQa7BmxcoSC9Oei6TjgYbPEqaBnFf1a3ZIbTSLE4e10WijDkTUDADK
 x+hhPedLkuUMJWdZyIw==
X-Proofpoint-ORIG-GUID: SEbOjDqn6zXvzMJKUf8CEuFOrcZsVoU4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170056

On 26-12-15 19:14:51, Dmitry Baryshkov wrote:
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

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
