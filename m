Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070440;
	b=WJfMU1nQVZrDw+fFVRikI+XP6IQBaAjhkEWTIZyHMEysmXNknebWNt4/rWvcM1oEr9EG
	 W3CjkYaaz5BxkmRaT0cPtnD1wYPqgwj2NdQVjmzPpXeqToB8/QW2AVzpzjlMcj+PxfOAB
	 ddgnqTnXAYENWXMQ7TtadqKoTD+wM9Adv1HyH3HUukiL0cKg/EtlwZhgOBKOzNM119lDq
	 wFTgtVtsaH1EinZRYd0bqNVoDQOJp+kTl7JDZTjzbD0UKVPPkkQehdkUJUR4Y7Me1iWai
	 i7RoDR1OrUbFIegvVOOeoQobBZozlgsTyQeD/Bj9CwrTnueD2aZEaTPgpC6xrbgV8bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f7MYyp2qfTJBPf5gycbDFrTZJrrGFH5DX2o12CIKHM4=;
	b=aEagtB3WO4bqYGd/+BNZKHxEki55T8j2mY2fAE8jCQ7efUwa74NqnIUiHk/zxm1RxvNK
	 OwnYoCrUDtWplHRjFok/iclB0tBU/UueUgY1KW76mdemaZc4itgQILG6SXJvKHp/z5h9e
	 1Dgm4zG/9r0gduT65zQZDSJ2J3Gu/vqhvZKors/oqFCZE/DWki5cf9O1+Hg3EoBosN6Rx
	 I3naRahyZLvfV3OlarMUlzUKJjV8i1C+Ma9fZk6wXf+HBdcui3Lz+TLGXkCyJdkal/xAE
	 Nydn4zXvTG+nhgQKyIganoqr3yoMZ8r3ac5fChD09ZRNhMx/AgYkFmddiL44j7g+2vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="e9Mw/o2+";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Wr/ZWUKm";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFD1606A325
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 10:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CFD1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e9Mw/o2+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wr/ZWUKm
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58ZvR1828419
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 10:13:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f7MYyp2qfTJBPf5gycbDFrTZJrrGFH5DX2o12CIKHM4=; b=e9Mw/o2+Tfro2JxC
	/aUKbzRJbKqrvMNGTilkK+70SqQe2wyQX8/9JUbLD26ukT3DLc7KjLYgWq0pOlql
	I6HQ5/F9UX1dxxhfbPmOexFbL7xHKWG4IiP9kKX479n/q9d6OliJ+5uTTt/jl98+
	Ad8XxrHSWq6hef3/LW0bIGZkNxd0rYTZs/rPpNvmtrj6APIaySt6olwdnufPOOO1
	n8rT4gbfCTiUC7+lJjkbYLWdrfeRHXBhM2xIqW42QfG/Zn6LkJDog+zB1dPLVh6/
	IZeuH1bSbwV7VxmL5hq7NNAz5h6EefjeJGU8qEWzH0G4LH2ZRFCVK0x9TiNXFoTj
	xl1hpw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd8ftd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 10:13:58 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso706730a91.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:13:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797070437; x=1797675237; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f7MYyp2qfTJBPf5gycbDFrTZJrrGFH5DX2o12CIKHM4=;
        b=Wr/ZWUKmlJJYdf+0v4P1e+CM16gXUoNfSogLFu/So5UOwuXG2TVaF+nOFUhw5lDvmC
         WsxN9kK1MV2joiQz5ducQCKKr4PGaT/np8fdmBDW/Lvt8NUAxkPNzi5ePXQHT9VNJ8yV
         RDMQvnI4wHYQniS3boygCKUx//mYJ/+nuI8+L1Z63dY5V2Wn5q4gBzCvcpqbxCv0oejU
         f+nRvQYrKH4RRByNNwQyMZe6BIcaWSOJyI/gc0gyVmumtUw5i+wU18LVLcpm1flqOpHb
         sDux3fsN4EXXD4UGqpJn5Z9XlhfZvhi+2Q2N7nsLbL1tlIGZLehrADWN18nwG2K/UtHy
         nWBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070437; x=1797675237;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f7MYyp2qfTJBPf5gycbDFrTZJrrGFH5DX2o12CIKHM4=;
        b=kWwtxA/jb0S9ymcz7GXVkK5Af0M+h/sMMtPl72dxPRZk+3jT/fKXwYR59sOccStAxB
         04di1jLKgCSYPOYxR1iI1YM/n1GV0O/rua9jB6RRlEZQYu1U3PlwYtJsUi3dp0LXxPBA
         i2qR8X/gfOQzb9Wq38QcsUA6VkzxDNsn6YnHlb+nD5rCamLbQ5fBfdZTQr2krRw2n8K1
         JGuu7NwH2hGltTpENNFIREECOEUJ2WxzZWeqOb4ZEFcn+7Tn7ym+F3uX5sW1KW3rBVO2
         FwXJsZ5Cq5YZvdDYfUq5Z1N6pBxGprquiqFV9u0u37bmKJ2CGZOQxPtEmbQIk5JA2sCb
         HACw==
X-Forwarded-Encrypted: i=1; AL+hErGDHaKuT70tEYpP5juUAcXWlTXOb5tIB03Nb76QkYEe0r/9cW7sTjpOBYA5mLhk0Hi6m7mH5pZlTDkT@vger.kernel.org
X-Gm-Message-State: AB4q+uEb3qjRM1d1UCfpQ/R9TPCVZpxbBofHOKEPbGp9RAYmS9KRUlF/
	Vcpn23BDaK5shlVqM6qRDz8MhrrlM4dIOtEyu3Q+ek86Hy1JjqnSX82712lNaMSu1Huq7GVAoqH
	SBie2s3DixrNdqUKSZURfUsh31ONbmm1xP4U3ZLNmeJd7bNiVKk1uDY+Z9b/R6UGp
X-Gm-Gg: AZFdTZc1Zj9T3zW5P9o2hIpQ2MU01MEr429zje3My7nseEKPd4qRst8+/ml8Y+wHM/m
	xlHHpe5/lOjhVuBUkcRm6MySRsS/sMj8gVK7ihNQrg7QAm2ktrT47604M3Gi5fQ/8h0JooMjTfk
	m+2RQJsM0EjmCLM7VVkK1EP4o1PpGo2h/iG16dLCPG3h7wRXED+yxUGumhki4AkBEOcLk7B+UIT
	QpRPI7b2QCSpgJxJzjHwA6Pb8SrnMg8wtJtFPioVZ/PwaVA4MDm4eS6F9D+kDEybH1+0K+4S54h
	9xg4rIY/qz0BSFVT+XhFz7mcgMCpdQOTiDOmX6jVT+oMAl39ByplFB1/ICMR1CEi5qz/kPJrp6I
	VbW/NFgW/OOqt8a7ydgM12mYfjBrSJf9CjC7cIsBZUjVuWhpR9gmtKqd6xqNNJ8fZea2/INr+dY
	8j9/JIYnzif4cV/j0SaEQx
X-Received: by 2002:a17:90b:4d0d:b0:3b7:e56c:f3fe with SMTP id 98e67ed59e1d1-3b8ea05ed05mr269071a91.67.1797070437131;
        Sat, 12 Dec 2026 02:13:57 -0800 (PST)
X-Received: by 2002:a17:90b:4d0d:b0:3b7:e56c:f3fe with SMTP id 98e67ed59e1d1-3b8ea05ed05mr269055a91.67.1797070436677;
        Sat, 12 Dec 2026 02:13:56 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm6415564a91.2.2026.12.12.02.13.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:13:56 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 15:43:22 +0530
Subject: [PATCH v5 5/5] arm64: defconfig: Enable Qualcomm QAIF driver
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
Message-Id: <20261212-shikra_audio_dts-v5-5-169069ec1cd7@oss.qualcomm.com>
References: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
In-Reply-To: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797070411; l=732;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=eQTD/pgX990viq2gPl/xVnUZArWCMYYI2vE4WLHyhAI=;
 b=62b90I3EkjKlQPhU8UR6VNK6IIWKwj/xtv3OMq62vsSm/zb0Nm7VRAKP+esa4Gci4+DUVe3al
 Epd7Y0wXHGPDnyR8G4cMkfLninIVfNpkzXGI7EDk/pILAfR9MprWO93
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfXxfj1YEY0fusK
 HsiaZ1ivPRepMJuAZJYn2EraVn/BctIz6bl6k/OkTXijShvWUB/W10TmGVnh1IlkRCX++I+UIlN
 /fgXsZmOwbDpa3o8/gv0tiG2QVkx6A0UMBYUp1deInv2SZEkWzr5NQ+XHMwRfTfzYi7WWAz4qtm
 4n994N52tRCLIiFng66PKMQUNt3/FtWv/Pjtmig6shnSlgFmdg9jDW3uUXKXgQI9QhwR/zQGpdD
 yALLs0I/9iasmMld9TGPrpo+vOuDN3grg2xPsCQVkWxKpYhiJbhsH7FZla5pnqR4vWyhuE35xg9
 mnsNDVFm/I7dmq1GTGkP/joezxtv2GV9RHObgNvsEYGS368X8WkI0xADAK7u/jpeWctnm/byEC0
 PZw0POXbRc2IhpndKMobQqZglHYij292Sw5Sre9Ge7evt1f3RbF06likhn1hOrSISDtWQ2rKXpN
 INhY3lQNr+mADegEUFQ==
X-Proofpoint-ORIG-GUID: w3LgAi2NeV-ylYjK4hv6_bjh8s1U-G9w
X-Proofpoint-GUID: w3LgAi2NeV-ylYjK4hv6_bjh8s1U-G9w
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1d1e66 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=i4l17eOepy-WKVuA_Y0A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfX4EwREv5293/9
 eZ/dRHBPFvWiO5pACLJDo2wBF883HbxF4QzovzUAlhKoKrLyDMRfgkjK0eGbJanDKSk56I2jecK
 C1Oq6qRdfP/kkBWbsCPooEVa/PeUVys=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120040

Qualcomm Shikra CQM EVK boards use the QAIF driver for Audio
usecase. Enable driver as modules in arm64_defconfig.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 2b815cdf0b63..c0669a2dc13e 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1127,6 +1127,7 @@ CONFIG_SND_SOC_PCM1681=m
 CONFIG_SND_MESON_AXG_SOUND_CARD=m
 CONFIG_SND_MESON_GX_SOUND_CARD=m
 CONFIG_SND_SOC_QCOM=m
+CONFIG_SND_SOC_QCOM_QAIF=m
 CONFIG_SND_SOC_APQ8016_SBC=m
 CONFIG_SND_SOC_QDSP6_USB=m
 CONFIG_SND_SOC_MSM8996=m

-- 
2.34.1

