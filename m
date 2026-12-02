Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199310;
	b=cZxr3OGBagjBKnyMneDPuVXwgaac9kub/0nl5f3TdfMNBEzE01YEg/4MIbY2/AMbZfJ+
	 u4hjlQr0OQhCqoWqRI3gKzBv0+auxWOmToYiOm8qIOStKkmFbd8k+Powob8iXirvQbhFU
	 1yWhG7X6KGLakNvnjjmVOXW1kY/Z02BSwAdANhtiFmPg9ZYH2NSVKJzBSK6eTYuO7ec3n
	 qDg3stZPunyO1CJFFib+XOBD2h9NiM/XmFo24gI1tfWLwHAysVczy/epQ4uz6MIh/gLZQ
	 SisCg6WOj4Q+Pe4fGmLJd0fFxWq0p3+cDKIaiVgnoHXDcVnTcc5WI0dzl1a6ESJZ/XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199310;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=73VLbFrFB4O6RDgAH5B6wMazlrn+OcvjNvoR+iKCSWw=;
	b=xAf0MHi1MVR4diLimk+VHmileyrjZad8d5ZxAQwhrxm6cFDavasC4trrxRFLhc2jtPHg
	 goXr3Zy4PLkJdoZGag3d8j3Pk74XBuaZyVeHpJT2pW9b+3rhiPhmlVRyIupIqo4ouE+b5
	 ZVM93ayw0lcq70H772S73u6ngmocr2szIpgD0nAWlHeWy9bQlPbFqu0YAowCwWknB3Yf/
	 +CgIXja2PmXHmaobknsGuOBar4E494pZcB/8kCt1WYYoGfXapO75kWK9jSb2FvKoTmCOS
	 M12QAHs+mp49qmkTltTopkQAR364oEQagm+cfshnVMmvUGTLtKBPyYZW0O2hMtCNnYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6Dyu7ZU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RU+uvuEq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C473606A6A8
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 08:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C473606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6Dyu7ZU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RU+uvuEq
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pJdv672453
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 08:15:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=73VLbFrFB4O6RDgAH5B6wM
	azlrn+OcvjNvoR+iKCSWw=; b=d6Dyu7ZUR+m/nYgEmDkcK8PtT1SVvK/9MxOUsY
	VHJqzZCizCpzhEaVMLuInLR5ccUnAhiSOZ2cbRQ841Gxo0LSfWLMZjmvzffoiYmn
	LKauu77s1Mji55LZcl2dIs04tLb0HgF+MtteCNbj2lLkcfq+44G5BJ/pCeJ2x4gn
	vCHfR9VUlS5keZ07nQQCpdz7L1LiIP13IC+nDynzx8jmlnE3aWDZEtG4SX0WYhwQ
	BvqQB3LLdRKGTK9ygM8T83xLNs64Gg6H12DY6WkegNcmYvpRNEPxyRChlpMo6U37
	4J77XDeRabtViWzYSHN9VAMEOiGoEnvHpaTxIIOtvDz0ZRgQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm2gq1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:15:08 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so12212486eec.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 00:15:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796199308; x=1796804108; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=73VLbFrFB4O6RDgAH5B6wMazlrn+OcvjNvoR+iKCSWw=;
        b=RU+uvuEqAF0YcmoeKVi3TBQOhxGs2zkuQR5n4Nh8DbtlFN2TIgqmNpicPXgJmf5NgM
         311mQupDq4K4lcoo3DXm3gRQNcNS2f+N6JcKYh5Oku+v8Bq1bADPXr6Pzo60TNni0V8z
         lff6/SXTCQkJx00k4OEsxF6Wux7O4QHPY2GmgwK2dmuasfI0ESC0uuPIlN3Fzlr8YimG
         36gCNerDAgQ1e2hP/+fUUGDmn3zbC/JOMqraIGJ47jB6iuDAzZlE3srSjgvJBP4edjkC
         OROfBryyHdISRlnkZ3wZLLW3jm3sU33WwJacazDSaAqbdOZGIxZ1OXnStr19BSLk6T7v
         FefA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199308; x=1796804108;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=73VLbFrFB4O6RDgAH5B6wMazlrn+OcvjNvoR+iKCSWw=;
        b=m/9bo4tlwdjkmzWS1iQ7cxcPSukDJjwaRgElk7nr/hWlKdVfuLMtLfirl9c3ChsVC2
         kFfa/BeH7ShcdCflzYQ+c6wAX+lQ8slLJAdL1potJycNTqXD1uclnBkZw/5kRvirp+qB
         4LO+XyQXSoiIuQZw+ssl2NT0A4DUqDstY3MSdfXuGlmpbRR1QeUBNtI3gqD+KJ5z/MPa
         rt02EHw75zgVuLVwtAjSc9ZT+kb1Xhk41FzQC8E3u8XIUjiurnnycoCDbrTaHCFyd7iY
         AV9vb7XfdoJWAq6K5c8mzEIPC+UjUIyC2h0wayV9IqSwxP/SAxxkOJntwMaXc1YTfD9e
         KAAA==
X-Forwarded-Encrypted: i=1; AL+hErFRLLyVYU35U0qeaxSYodokDP/qXIIhhSVYoOK0Hu2epQlaNaT6n4/kgQAtMo2LTVKAzyqmCJ+KR5zQ@vger.kernel.org
X-Gm-Message-State: APuU4Z8PUK+Yr8roJbF8kbXZx++I8/KYAUOb+wMqzl/tHe//dPjOLu0w
	c1rOJ1EskUvbuKw7icVe3V9ucoX34SEKN14vy72vv8SuK49/XXy56QDANJpy/0oCY++3laVAkCJ
	Av3Gkd0l2w10DOGTGph0HKfbHKQjpRqyFoR1PFtRR4DQ/FaP8tcyvFgW1BVS/2HBd
X-Gm-Gg: AZFdTZdG8xqkESQ9cYWz/hg2hIVQLr3aVrQXpmY71HuKwfUYaykmDYjR53EYFGVbluQ
	WdpOxSfYNjPJR0yFWHnG7u4gQDmiSSVJ0Wum2Mwx09WGjXq6flioo8OGjCeijAS4JA3TebkatBY
	mSFPtVmlz0s0oiWxsrtz+eFpV7QdZkpRP8olhOlCugmdqTIDQu6jqQr7ooZDP2DYK9yvx9FjAxU
	576fd5i2Cj0qPIThlxo+ViYCe0EwxDhSvoi51/s8qgdMq2Eo7jf7gtjA1R+eiiogUjEB8CA3y53
	UJfFqYx7RjHpV/vQpiaFeNOJAAppL4eGG/sUoUKZh9ZVHi6KhnEFvOdwUgBMqsKZTc7l4KAuszN
	H4sota62GzkJ6PkqnyFevckfUACHeGcnYf1lUDMpq+Lp+x7ZnDE3F+go2eaOh3Pr4/KbpkC+An1
	zqUwoSXEsOjQ==
X-Received: by 2002:a05:701b:4583:20b0:1ab:cbd0:1c96 with SMTP id a92af1059eb24-1b55247f0e4mr36036999c88.4.1796199307720;
        Wed, 02 Dec 2026 00:15:07 -0800 (PST)
X-Received: by 2002:a05:701b:4583:20b0:1ab:cbd0:1c96 with SMTP id a92af1059eb24-1b55247f0e4mr36036968c88.4.1796199307204;
        Wed, 02 Dec 2026 00:15:07 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm88145403c88.4.2026.12.02.00.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:15:06 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Subject: [PATCH v2 0/3] ufs-qcom: Add specified gear support for multi gear
 scaling
Date: Wed, 02 Dec 2026 13:44:57 +0530
Message-Id: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIHTD2sC/yXNwQrCMAyA4VcZORvIogzxVcRD22U1snXarEMYe
 3erHr/L/29gklUMLs0GWVY1nVMFHxoId5eioPbVwMRdy9SiP2EZDF9hnnAq46IYxWW04EZNEY8
 kdOaenPgOauSZZdD3b3C9/W3FPyQs3yrs+wff6qksggAAAA==
X-Change-ID: 20261201-b4-ufs-qcom-multi-gear-scaling-30e082d0aeb6
To: Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>,
        Ziqi Chen <ziqi.chen@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX82YVLnAICkDq
 PPQokyyTDrqRmzeDCftwy0JjcMtM4PxBRFjRHO3UR9GjwyQ3QnWlQwv7YLQ4ACbh1lRssWC2xVr
 SoxmZzZZbDvntwKcaMkkILdDepXpkh8=
X-Proofpoint-ORIG-GUID: S_6_63KXlL1KCQG_fZU4FPtTkVQ7REVl
X-Proofpoint-GUID: S_6_63KXlL1KCQG_fZU4FPtTkVQ7REVl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX7b6q3yVI/dyA
 fvGIJ5TNwVW3mlwDsp1vrbq3vznB03wdOXrbR1WP7BVGa7uMy7UQRh1GSDI+sq3siNhbw0xdsJu
 D+9PNzvsWmDenGKGqNdQt8zciTtJB6kJx/mSqYZvmjUQ928dlW56TW7T0khTL81pJyVpOQqJY44
 m/ZVCP8GmgPeAea0FU0+gSILXcqyV84U5FL3AdaANwRbmru5cdeSSwlJwPZU5kG/Nvm6ZPAPgYS
 rn5eRrHJJEfSlMKMrDwiJKFnFdk2sHvAKWjrvar7Y70quGl2uhe+DydkNFyaHPr6SyKQXZHxBaF
 qgQRICWZB0t3WXzcwgmo5Spo2O2cuzeUyOQaf9NrvP0GRAKsBgegs2NYmmm8StQvtbT64Q836W8
 yNy5zSB5ieu+PjRZbCFH2rSVxLb/isIXFRFioBaRYQ2GjbDyVOf/SqGUfaY7oDA6y5VnDJCqDgM
 qFkMkphGwIboVvGAubA==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fd38c cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=WlcqR77dd5VvDQ4quV0A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1011 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020032

This patch series adds support for configuring UFS gear speeds on a
per-OPP frequency basis for Qualcomm UFS host controllers, enabling
more flexible multi-gear scaling.

On certain Qualcomm platforms, the UFS clock frequency and gear speed
do not have a strict one-to-one mapping. To handle this, the first patch
introduces a device tree based configuration mechanism using the
"opp-level" property within the OPP table. This allows each supported
operating frequency to be explicitly associated with a specific HS gear
speed. When this property is absent, the driver gracefully falls back to
the existing default frequency-to-gear lookup table.

The second patch applies this configuration to the Hamoa platform,
assigning the appropriate HS gear levels (G1, G3, G5) to the
corresponding OPP frequency entries in the device tree.

The third patch applies this configuration to the Talos platform,
assigning the appropriate HS gear levels (G1, G1, G3) to the
corresponding OPP frequency entries in the device tree.

Changes in V2:
- Retained Reviewed-by tag from Mani on hamoa.dtsi
- Drop __func__ from dev_err() [Mani]
- Fix variable declaration order to preserve Xmas order [Mani]
- Fix opp-level validation to check OPP_LEVEL_UNSET 
  explicitly [sashiko-bot]
- Add Talos DT opp-level entries

Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
Giri Prasad Goriparthi (3):
      scsi: ufs: ufs-qcom: Add specified gear support for multi gear scaling
      arm64: dts: qcom: hamoa: Add opp-level for UFS gear speed
      arm64: dts: qcom: talos: Add opp-level for UFS gear speed

 arch/arm64/boot/dts/qcom/hamoa.dtsi |  3 +++
 arch/arm64/boot/dts/qcom/talos.dtsi |  3 +++
 drivers/ufs/host/ufs-qcom.c         | 24 ++++++++++++++++++++++--
 3 files changed, 28 insertions(+), 2 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261201-b4-ufs-qcom-multi-gear-scaling-30e082d0aeb6

Best regards,
--  
Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>

