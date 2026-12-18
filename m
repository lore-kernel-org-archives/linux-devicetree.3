Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574187;
	b=Vo0fXqBHlh3w+QTU4EdFgmJ7R7aO3zfTK4wEsOK8Tq8jqoc5AbwPvIyiDDg5zXW8wyc5
	 tw56lZLMaM+4bpDL0A83Z/Nj/wki+/BPzTLDGRd927COdT9bg2CcehLsLVe7UOtcGmdW/
	 aqd2b1r7cnVn1PCj4puhlC1jWPxFJPwqIXrp5nN5isbAKxDpKtznfqOg0h2u+DX1bthnE
	 6j8/oN+nEQP4JW8JL0gLn46SKJIFOc1IPTmG40RE804V0rC/4gRoFBHnkVTodSRCFTi0Z
	 WIn3kDuUR+4wFe8rxVEZrfuFYX9H3iIIV2fvGk+fNvInnCS8zElj6/UofFCeYAYh6nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574187;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=M8BY41HYiooUgUrNJehCCyk/LFaGjI1TC84zeMgD+UY=;
	b=ZfkZmIi7vY0w3TmculKacunbhdEQM3/EJYWgckadktj6/r8A/K2Q3oG5MjrVm64Ft1/b
	 bSsQLeMHJdQtXs470xMmu/IsGTGMXKyl1lq/lNP9/hOYBt/zc34F8zC6r/fNi6SlSSlCI
	 e8y0Yi/kuhdX2A50t34dCF9sfNRlI7V2t8xadMRQPMqaSarUNZ2wBTGuEnIA0qc9kUNxK
	 3ui8amAryzJCGYdYdcbp9DL8+aVFtT3h66ZdlIPAIqa6FZ5xM/xXpGR818qqm+saE39fs
	 PxRoLfrD9C2bXqRvAMKeN3nA9/5o4GoxNQPARTFJzlhuopjbGEdT1DEUqaC8FAtbXPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jos9MAR1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtqbB7Uy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A7B606A32C
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97A7B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jos9MAR1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtqbB7Uy
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bZ0b3234080
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=M8BY41HYiooUgUrNJehCCy
	k/LFaGjI1TC84zeMgD+UY=; b=Jos9MAR1NLTsU8mk7/5cVmul53Lyc/1rCKIIGx
	+ahYyMvkVkXbj8sQTsm1Nmb6QT7kqMoSihz/fwnawUxI8+0qOItOyWPVxDcxh6b2
	bXciim6JQDsvdtXCJgL1M6wLEHK4Rwv+VkFeOJVzof1K3EDUnb2MV/o43kmxo8i0
	/xmoRN3TdrXgc2MMP5yiX7KBQa/d+2dHRnXr2yun5CAiPtYx+aFD9rwPoZQWvFPy
	aHdtht90Pd8xkoYBY4nScbLh1dM8UvLeOK3QYyNQlxQvruDTMxRXfFJHL300AqD+
	vPOW6Oawqr8mh63G0sapdkSpxrKIBVmPsfsK0LkzjWufqBMA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90u93b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:45 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9243bd38af6so39676396d6.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574184; x=1798178984; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M8BY41HYiooUgUrNJehCCyk/LFaGjI1TC84zeMgD+UY=;
        b=RtqbB7UyANJYR9tjoaVqzYKfvpjgUsx1cphvXnZOBUCaJx34UEG2rpOEQmOkxy9sK+
         v0MGBdSNwZa2RZxeKch/ly9tkJCKGlCl+7a8ltOIrLitsHrKN8khDJIvc3YlhsRnNXtQ
         MBY7B5bnDLui8XVh5y+NtJFMtmfS3Jb1AM1EGulL6TJUSZfOmW8Lc9BY/8X3DFilHCeD
         UUyZz5RIncKNqG04Z+cIMt8Z0Y99jrUjkJEmEaPkyhIfBPM87D8PN4AUVs5+kLzhnSq3
         Bgi6snnwgNxQNndL5NIFrKpegelJX68MlYG/Pdxn0KOFPoYzVg1mbj2gte5TawDTOCwd
         9GRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574184; x=1798178984;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M8BY41HYiooUgUrNJehCCyk/LFaGjI1TC84zeMgD+UY=;
        b=ZHoMnVxsOhgWOqZ0svAj6mqT+gLKIXH8Ptl5Hzc5gE8Og10ZFRduZufzOU5JAs1Ur0
         TGrHpJ0LgGTja0DgU9s/Dx5Fx6yAYVLOlC9J24oKv1wyjuHRn8EGTn8qkvnvRGUqR103
         GCWaXA69iXr5Rpu7PbKP2CAb4Zr0zldKtpwcNdzlnVwXAQT4Vu3aWDBmC0aGMsm13F2r
         tWjevNZCoyOFV9DyD9y1SmhMBDDSj7xfSu80zCwjoQVdXYU6DsnH6WfVCpOA7+ZZRIq+
         gnfAKCWKDjfFmKLCptJtwvpUirXZi4nBesG0BijR3dFb/7FRkXJNFvH5M5cPJkz8xsb+
         sjpg==
X-Forwarded-Encrypted: i=1; AL+hErGxC1gndJFB4eIWMtVGtNFuOSgUafZHEAFvTUAfnDtqgzLd3jMUV4Y03xvoYsdHPXg7+GfRFnbvVO/i@vger.kernel.org
X-Gm-Message-State: AB4q+uFZjs18LL05Qzw+NQJnmJH50a0RNjOp7p4dnVTS8X/nQGvrj4hc
	B7iMg2daNlB5ajO95Mn+03UDLAWe5uBSR3xNx20Rcr05ijiDC61RcJbf085aTDsnDT0q2JQsA/l
	Tymt/Q14qx2IfS96Af1e5Nl1vab+pODqY+MlR/muvEvzATDEU4TgURmG/9FJtuIlWIe75FwLZ
X-Gm-Gg: AZFdTZdgx8BwVq8qZHR9mhvuOsYnLQOgvNUWhfux7gTIaodLAAgukVVIXDfvmAQBEJO
	N63BS/pGNPtBj64rW1S3b4WRjnwYFL045iA3AyyYqitihS59e8gpNM5+jEh3PsDOMzRuBGV6BhG
	F8ysngptSb+J2mjE/j7NQp0VSvWDWUj5TJOGC2H/H4TQ+wnLTPNzRZaKGdfsUdKlBjqgH/StQ7k
	hqHxHfB4sIE5DDO4q//1Evj18uS5I/XOyMjDV0ZDpJg423NkZhYGflwHOddz3TR/EBmi0c8Lxb6
	X3jVEp/Bstf41R/kw+nR8icBVlhvWFskfGbpdv4VDJY5ToeAP4dDHc0eWnhVCXvKIyGKyKla/c/
	4N4VPKKxDo7tsCGZBUscUvvXEGvGVngqUfxA1YL4byKSXNIonplrDc4QKXemcsRa7wDP08I2mPG
	ECq8t4Rjmhgcy8FpmpKLYlrkOzcJHD0HNbXtoyFhHN8v7RQSD6QaLtuFDo77mRGlBfOwz6Dz6S
X-Received: by 2002:a05:6214:1945:b0:91f:2208:b68d with SMTP id 6a1803df08f44-9245336fd80mr90524646d6.28.1797574184360;
        Thu, 17 Dec 2026 22:09:44 -0800 (PST)
X-Received: by 2002:a05:6214:1945:b0:91f:2208:b68d with SMTP id 6a1803df08f44-9245336fd80mr90524316d6.28.1797574183871;
        Thu, 17 Dec 2026 22:09:43 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:42 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v4 00/17] ARM: qcom: enable USB3 (DWC3) controller on
 MSM8974 platform
Date: Fri, 18 Dec 2026 08:09:21 +0200
Message-Id: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABHOJGsC/3XOwQrCMAwG4FeRnq00aaOtJ99DPGyz04pz2mxDk
 b27nYqK6CXwh+RLroJ9DJ7FfHQV0XeBQ31IwYxHothmh42XYZ2yQIVTZUHJiivrZka2nGtpyYF
 2ZB3kTqSVY/RlON+55eqRuc13vmgG4zkR/alNd5r32DZwU8fL/YkOhu6fex1IJSEzMw9gidAsa
 ubJqc32RV1Vk1TE4HX4MgCBvgxMhibSypVrm5X4x9CfxvTL0MlALA0aICrI/jD6vr8BIMrw414
 BAAA=
X-Change-ID: 20260810-msm8974-usb3-8591395891b9
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4596;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=c8ad0yyqO544jheXTJFrvkdD6D3nuLSc33b2wj2DCZA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4Yl6W1DJrF4oVPNse5cGeo88PGIaLuMebKV
 29GADvLhmWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOGAAKCRCLPIo+Aiko
 1ZpqB/wMi9GgM0ccu9OTi3L00tqv4EOhO1S6IFZDQLW5mN/rWG/7vs5ZMG5G/pOTandt1b1qXzU
 lD7ECf4CiwAtYLfaNdE7fzj85alDk8ZzHOaHaZmj/cbvDSTB3iz4pIazbXBx4V2u9R7jNMVURyg
 iKxiY8SzDucj8ubZdH1DPKkeJOVxzSFDVwsZ8r3COLAByeBATtFXhNn4Z/Gyrb1ewHZLn3Piv9y
 7H/CuIKwhLQ3KIRfGGP+RRtE0IHwUGDRsAKUR9Y47aWYbgWWRodjY15S5sP3nPM492vrerC3vB6
 g50+dBN3pseR2NroyvQXMpyhJuzhWv6+ee3HnVgUlisW2Ju+
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 11nhiXOIIMErwt8RLDSpKBgP9aL0LO7Q
X-Proofpoint-GUID: 11nhiXOIIMErwt8RLDSpKBgP9aL0LO7Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX/d7geZFMQcXW
 PAys3C6SwFM6tmNf4/mUlonmvNN3i4Czner0/2ZryA5grmn5ytHsgrzWuXPeI4i/0CteinqDiVa
 JdqVnfozz8lqW/Xh3X+Ep/qkCdtXijw1CNLQ87HYqhJqrALsVV3aajbdsVd9Y2S3X9T90N7pN6m
 GZZyMhZrt6A2JMXNpJAv6qz7Xt2O4IKfohoRIUiSPzktRX2SGhwZ3G2XGm3QkE3bY6OiEQBq8RM
 i828M3OaF4jaeTot93Sx+Kagj4yZs0T9UDdtNu+m2zMAaMTG5BxGDJe8JWDY6r4ZAPQbAYbhv59
 ig/WAkoJmJ30hPdls30Y3PWzCgpMsmKBKyHGsHRvswUyWcrRwnVbJSBxvHe4HGA5PVyKazo+jqV
 Hux61x3yc5jel04FpuOqNDWHO/LxUx2SauTksnUeFyfWRTQrwDtws1jwUkner9T0XzxK8vwuDmU
 th4k45qChhLfU2wNvqg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX6P7hIWOE6+yH
 mObLp5fMUyZ8c62wmRWnX1nW91I3tHXw38Av9KX2Y23wXjcNC9ZhrlTzRuC3AHg2x/EORlgBatz
 x8ogFT1IzqoCxktBb+HL3H28AvUsItI=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24ce29 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=N0B8I9yPEnN452NmqRYA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180024

MSM8974 platform uses three different USB hosts: SS DWC3 and two HS
ChipIdea (normal and HSIC). Enhance qcom-ipq806x-usb driver to support
HS and SS PHYs used for the DWC3 controller and enable USB 3.0 host on
the MSM8974 platform.

Several fixes in the series change the values programmed into the PHYs
on IPQ806x as well. They were tested on the APQ8074 DragonBoard only,
testing on IPQ806x devices would be appreciated.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v4:
- Squashed the supplies and reset into the binding patches adding the
  compatibles, dropped Krzysztof's tags as they changed (Krzysztof)
- Added VDD_CX power domain and performance state to both PHYs (Konrad)
- Allowed the PHY reset on IPQ806x (Sashiko)
- Described the MSM8974 PHY clocks as the QSCRATCH register clock and
  the real reference (CXO for HS, diff_clk for SS), dropped Konrad's R-b
  from the HS and SS PHY driver patches as they changed (Konrad)
- Added a patch enabling the QSCRATCH register clock around the PHY
  register accesses
- Allowed load setting on the L6 and L24 regulators (Sashiko)
- Configured the PMIC reset GPIOs of the USB3 devices (Sashiko)
- Did not pick up Abel's v2 tags on the SS PHY init error path and the
  SoC USB3 patches, both changed since
- Link to v3: https://patch.msgid.link/20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com

Changes in v3:
- Described and enabled the MSM8974 PHY supplies
- Added the GCC_USB3_PHY_BCR reset to the MSM8974 SS PHY
- Powered the SS PHY down on the init error path
- Sorted the USB3 nodes by the unit address
- Moved the PL2775 and AX88179 nodes under the SuperSpeed hub
- Described the Dragonboard Type-A connectors
- Dropped Konrad's R-b from the Dragonboard patch, it changed significantly
- Link to v2: https://patch.msgid.link/20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com

Changes in v2:
- Rebased on next, dropped the applied DWC3 binding patch
- Used enum for the SS PHY compatibles (Rob's bot)
- Added separate MSM8974 HS PHY init instead of changing the IPQ806x one (Konrad)
- Dropped duplicate define and forward declaration, used GENMASK (Konrad)
- Stopped writing LOS_BIAS on IPQ806x (Konrad)
- Programmed only the PARAM_CTRL1 fields set by the vendor kernel on MSM8974
- Kept parsing the old tx-deamp_3_5db spelling, updated ipq8064-v2.0.dtsi (Sashiko)
- Added fixes for TEST_POWERDOWN, lane override masks, clock leak and XO deferral (Sashiko)
- Added CX power domain and required-opps to the DWC3 node (Konrad)
- Listed one item per line, added blank lines before status (Konrad)
- Dropped review tags from reworked patches
- Link to v1: https://patch.msgid.link/20260810-msm8974-usb3-v1-0-1a47e1185524@oss.qualcomm.com

---
Dmitry Baryshkov (17):
      dt-bindings: phy: qcom,ipq806x-usb-phy-hs: document the MSM8974 HS PHY
      dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add MSM8974 SS PHY
      phy: qcom-ipq806x-usb: fix the SS PHY TEST_POWERDOWN bit
      phy: qcom-ipq806x-usb: power down the SS PHY on exit
      phy: qcom-ipq806x-usb: fix the PHY_PARAM_CTRL1 field masks
      phy: qcom-ipq806x-usb: fix the SS PHY lane override field masks
      phy: qcom-ipq806x-usb: power the SS PHY down if init fails
      phy: qcom-ipq806x-usb: don't ignore errors getting the XO clock
      phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db property as documented
      ARM: dts: qcom: ipq8064-v2.0: use the documented tx-deamp-3_5db name
      phy: qcom-ipq806x-usb: add MSM8974 HS PHY support
      phy: qcom-ipq806x-usb: support the MSM8974 SS PHY parameters
      phy: qcom-ipq806x-usb: enable the MSM8974 PHY supplies
      phy: qcom-ipq806x-usb: reset the MSM8974 SS PHY block
      phy: qcom-ipq806x-usb: enable the MSM8974 PHY register clock
      ARM: dts: qcom: msm8974: add the USB3 controller and its PHYs
      ARM: dts: qcom: apq8074-dragonboard: enable the USB3 host

 .../bindings/phy/qcom,ipq806x-usb-phy-hs.yaml      |  54 +++-
 .../bindings/phy/qcom,ipq806x-usb-phy-ss.yaml      |  51 +++-
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 172 +++++++++++
 arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi      |   4 +-
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi           |  73 +++++
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c        | 322 ++++++++++++++++-----
 6 files changed, 590 insertions(+), 86 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20260810-msm8974-usb3-8591395891b9

Best regards,
--  
With best wishes
Dmitry

