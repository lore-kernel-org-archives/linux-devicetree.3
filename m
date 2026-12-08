Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725504;
	b=VbyMVF/jDQaVMn5GSqkycu8I/2NGOTiawVCIQQdDV2vXqwWVTCHiTe/SjdRxh9sHoqm5
	 Hg3EidbXb2fyepB37HrJqNj/x+AWNg06OUeI1NtwOpohG1sAx4auNae0hPEAs2OF5FGpY
	 8dKtzvhNI28Bfl9zO7FwGrB/rLXOqJysf9HhWenov9ccHJbccTuSyswgOy3ApeT6Gw7dZ
	 uvwHrpnpnozy18lFKD65J4VPObI/r+99n75BLX19yloeE4yUAqneSpPJ8eXrYxER21tkM
	 pjUxI/o8XGcQjXGo7JGaAEJOlKQNmbh+8IcCXhGhzvZxAOQ0+3EmN9o6gg2eMB/UnJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725504;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+/GEAbSduUY3odgY755evF3HlT/d+rSuAb5xC0z9IKQ=;
	b=nLmd/EGXAUyGaYZKcCYP5IjuaRzdfMD88EZBKq9FVPgUX2aSiwomq9/OncaEqr5iTaEP
	 CDIshWcM/fIWcQCTrYTdq5hBJZ2c0iEhyYIofj7gR60mTK5jk+Kcgv/UmV1idmC5Go3pd
	 hQpbTInzUhPoLFw72qh+h0FDhx63wLjNAWTORcCTiai4EcLAwC6XRadE1yCSHAVR/l6CA
	 bxeWZ/05xbiyo/SW9E32BgLTHZXrC/DMmYU2EwygON/xFZMEn/J/X/TkdjypGnGnvdQmi
	 YqKi8/+/XV6ErNrwDvYr+S8gxBqfapccLXaZfKnEJNs8TDk5hLZjjVM7pNrf826qMUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bVqZPpuN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fftO4rv+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7AED606A33A
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7AED606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bVqZPpuN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fftO4rv+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86KXTl2547746
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 10:25:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+/GEAbSduUY3odgY755evF3HlT/d+rSuAb5xC0z9IKQ=; b=bVqZPpuNOMBZbFDl
	YJeB/c8A6ON/CbD43aC2nztOn5WQ/ERJ4skrdtEGXILOBYygyP7LyUrBBcTe9QPp
	MaJRZNhXvQcRDPCk+UggBtcJmau6Dqp8EEReBlNMxRMnEFQQuSf0Onqi6aM8cLcm
	+m00wKQWU2fdxhUnkIPiDsK3xYgPSWFAA1T6ZnxnKeQ1rcOlH5Y78cJbiGIPTdTr
	OHlRVNt3lslqkr0adtbu9TWrTS2IhU0Pg+Wk32TXBscgfcjQFEfmSamWF6ZTO/Cb
	UKV5WPjQ6Zy2SGoC2zIEfD9gliDPp9FXsNljWJxnmc64j8mdH8jRENDQ1wDumLAJ
	C+YrEA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3b6vs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 10:25:02 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dd642509so109284586d6.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 02:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725501; x=1797330301; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/GEAbSduUY3odgY755evF3HlT/d+rSuAb5xC0z9IKQ=;
        b=fftO4rv+QApGBG2gtxPBW7muyyVd+WBlLX/ZCOMZ9PhJ411plx5tw0UIUmbjVY0mUr
         Rcie8BQ5ziqp5GONhSFJUUAhLJnXxIXvAU1xv+TFM3dvwxZTzuCAp/hk8nouYPdiwATW
         lK9Dr7LhVTDxizDUka1oPQJlQhL8z1x3HkX8vfs8yEEoXpWoCE0Vo3UkG+pbWEajcV2F
         wt1LfITDv56iem0/25ty0MHN+g65r8Ndcl1OEYYCsoL8Es4ut/5GUkDcoQFjVXTD++kl
         nqaGO9EFLrU0EsFaiKYl41e4hcffnycE0Ukvzla1gi1hj5vPx12oxPadV5pOTzeP6FlI
         Pm1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725501; x=1797330301;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+/GEAbSduUY3odgY755evF3HlT/d+rSuAb5xC0z9IKQ=;
        b=Gyrf0On38QeDYcPhjx+mD5ooBMsR3tz+GHWX6hGGQQ8Y7Srdft6vyAL8XOlbS1bjeX
         8dDFvhripR/JhEHrpvd9ZBdu9l8Dm0ULbySRqRiGjseKHSVqMgwlG3MkVry1IZxxxm57
         mM2/5+62bXAJiNXVxlwzS7uPkeurNVf2O4FBjGM4c6RMxpuHrzPdyYy2UBHI2JDEjBND
         Th5Lo56yX9BsNtKcaXUnPpZ/qCcothEB5FwUlHLApQ95ZA8R4fLppqGsLLiCH/1o7yDd
         Ty5Kzax+qA94Dt6gJxX2GpjhVE+wzEHAzm9Lak5Hkf9fDz8LruZxktDGvSTbDXRtpmkA
         y6xA==
X-Forwarded-Encrypted: i=1; AL+hErF8AvgZ9P0eP9dZuDh/8kw9hSkvw9xy4X8XNblFHUjR5JuFtEp+FgvplNCG9WZVvNWlxvvvNP13EwSE@vger.kernel.org
X-Gm-Message-State: AB4q+uHCjVxVWJjKo9o9VCxLrPAhvzN8wM7EYr9mupakPDWMXnJ815Gm
	guZwJ9JRlD539cYXFVRdXW18/TMTmumVrH1s4Y7nmD2UOtxCEA55DzIMdvyG2AeTxxIQXy2wGiL
	YK4DlJV2t2ZnLUjFRhHq+wyBL53RAGylbOpDgC0lnzUDZ4Juken+R25dISlE6ExPK4Pifk7+8ib
	s=
X-Gm-Gg: AZFdTZdehip/a0+mz78OtEpmYT599Qrcer/7oXcT/CUdZ5ebCbXt1sQgjOW7uYJTgow
	Ec2svDgeByUF1IjMmK58DKwhXjvRQSZnHkd4T13jogHOraEgxpuPxCIdm6/p7OvOS5Rt/c7Pz/L
	iaiPaZFCePWuQHxhzWMwLeVd/PpRCq7/nz7jQX10IgVQsATqWFuhgCodR84rZYydwLhq6NpDhKh
	y7ZHQ3kOSjfi4EYmbJ+f6vrT6ea1WKHB7kGdwqqtS79l7/pjY603QZoVOkjiCYQ6wSxErlB5qCN
	3b9E7pcKT0BO2eHvboclLUorvRGnf+jlE8BbHaaibCb/0hqSZ9zEhSSMuqMNNOd68a4UanluVQA
	g2oMb9pMH/n8vw0WyOk1uF4bT0ASXMIp5BhvQXE3QrCgDeZQWy/BXBgRdQuNbWxTIO3Cbz64hOU
	VY+Ab7wAoptuUsUp4WQbSWf60a3qALJMDvkw/K8jrFgg==
X-Received: by 2002:a05:6214:2586:b0:921:3766:8315 with SMTP id 6a1803df08f44-921e26b71e3mr201054826d6.35.1796725501240;
        Tue, 08 Dec 2026 02:25:01 -0800 (PST)
X-Received: by 2002:a05:6214:2586:b0:921:3766:8315 with SMTP id 6a1803df08f44-921e26b71e3mr201054646d6.35.1796725500665;
        Tue, 08 Dec 2026 02:25:00 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:25:00 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:24:00 +0800
Subject: [PATCH v4 10/10] arm64: defconfig: Enable OmniVision OG0VE1B
 camera sensor driver
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hamoa_evk-v4-10-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=743;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=TFm0eZmYUrb6P6UAvIUds3c8J3ELHcV+5EudZSZIvdQ=;
 b=TR6HM36SfEPawIj7oDQk1OOXumRT334lWY7/5DJe2zPzqd9gBA5zx4OnI/cC5+Bu/3MBWAqGh
 ibPbGNTNbaGAK7tzGdtXujg7APLPhbXun3Boa6EH/w7+SUFAySNJPcV
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX0rvgSzyHcguS
 OOwtKVD/gxUyWHArZIpHs+6R1rcG1+BizfmpyqYDDeYeJ0nnOc0KqfvHu2iLd+6kPlzH+jrzNYu
 vpZcg4Ut9M82aQgdpaSAZSSEhUu0/OhNWwUN6Q/eo8/HHjHbiIlH4vT9EkWuHveAPyNcnP/EYbT
 llPIME2/Ytzwx1bkmElqmMrznz9C2XB3+NRPivLkapdzvvbxwIlVrY42yDNHj/8EZDT6k2q5WtA
 Qbnw3KU1LMj2y6PJJ0aLrpXjGgWF8g3kl8lmfnLeTn60Yity0L/r+gaS4OiE+3RLwHddhxrB+t+
 PNuJFEjtDT/3QKKpxg4Y3UyyChXkqtq+eTkw8BC2KuMxnBeIUy3ysSKAYRmJ6/7m/XTEQAd4LHT
 f8EXGxIEtkci/1Qvk5oj1A44LPZNiqIcO0otpccEJSJAqnpTIpgRKgQ773BkCmBn6UnHWL4E8tY
 r9F59cv8mW0vSR4XVow==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b17dafe cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=OzB86G_ISBgOLOuMWUoA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: XoxshOw9MSsqRe30gVx1mU4zlRH74iEN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXz4GOD5QMr7L9
 y6Lpiw7VlhhIHUWcG8wrVIBQw1TcOcq73LNyywmvAXIFPACoiiOfkXU5V6L9BQlObrwk8ePjKvE
 a0qCOL+aKJeUHXt7x35jis5mRV8RlR8=
X-Proofpoint-GUID: XoxshOw9MSsqRe30gVx1mU4zlRH74iEN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

Enable the OmniVision OG0VE1B driver, which also supports the OG0VA1B
monochrome sensor used on the Qualcomm Purwa IoT EVK.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 815d609dcab7fe4d9ebb380ba4273deb13519f61..75e22e0a9836b42e1ebc5b3753ec12f9e489a65b 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -970,6 +970,7 @@ CONFIG_VIDEO_TI_J721E_CSI2RX=m
 CONFIG_VIDEO_HANTRO=m
 CONFIG_VIDEO_IMX219=m
 CONFIG_VIDEO_IMX412=m
+CONFIG_VIDEO_OG0VE1B=m
 CONFIG_VIDEO_OV5640=m
 CONFIG_VIDEO_OV5645=m
 CONFIG_VIDEO_S5KJN1=m

-- 
2.34.1

