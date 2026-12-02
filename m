Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205610;
	b=xQzshZ6YR4wlDSkGwzhRiZ1ZxLcDCS4WAypUzSllJfguJgI4NdgnjOjinoKogEUGyCrl
	 APfG/iFQDBScRN2MMxwr/MKHhef4IiUJ/SWlp+aeyM6+LgV7R9S/U4lbz7KVKdyvAVRUc
	 1tpFFV7dXcIa4FXn4fD1m9V+MUUjdVua+YCw3J+Bgl136sh2+yyV7Cc4ddCJm+dRpS2QS
	 icB1Mw5Evwm26wum4rze863BZdoU+6D8vWfCEtFFSNCIyIFybXdKQJiGOGxuDPeNvd7MT
	 UZXF/RcKmP7GiDmkBv/3dsIJniX2oNIvGxQgCDV5tb3Obu7UNSzQLoZQEjiRGYA5Y1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205610;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gKbOBGS8cDdD26ko9jXGEvEGhJMHeelCB45f/c8x4PM=;
	b=F+T588JJvMeRkSaR3hCMRz0HDhzVwbof7KZ8KFf8hA1zLBAdEaAU2+7oy4bQuZ6MkGM3
	 wr0JubJemHqvBwP8IaA8KMsG0hD3NPToFq4S8vC+6D7Z3L8YHObrUK3GPgKo5cNOsm4jm
	 qmWx321x+CbFqEGjNcHY9OwVZA5bfvi+F/xeRTGV5w8eMuhOQWUNd/12h2krdsgilgo/R
	 wqB+V/dgjn5w7OkzYPb/Ylaw1mEeWsR2y62hw0Jfq1i4gr2Jx/63TD+zjlMsAQQ3z6GeJ
	 z1UyK5sU1XKtUWnHb0yRndSKsiwVwgnN5zLXywuPept8wzR7BmQDM4RgBwChfyA8PGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SH6MccXw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=akpMZlGk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C7F606A336
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C7F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SH6MccXw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=akpMZlGk
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pANP2383079
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 10:00:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=gKbOBGS8cDdD26ko9jXGEv
	EGhJMHeelCB45f/c8x4PM=; b=SH6MccXwSdrn4h9va9d5wdIrsJf/dpNF62j+Qg
	iUzULXMmdBM2nOLM5zK7DEoK8X+9g4oFN9y5whwlveANmb4kctOfbK4zYqscjjnk
	QEQDHEoJfe5FDxW+D7M5syQ1CIWaZbdqJFDyymUaECEs7ocm3al384SFnr6UKHfp
	sfZH5J5x8bwhzNhCEOjHRyvM2QWjN686V9DtHQR6OpZC4mM0ak4n82rcNk7z902+
	aRoBKbhCkyVkvBiGX9YN8Fsiw3M5oudmzbA1DBhUtUbt1nwkrDOIz2TTvHsaAoqc
	nGJDXwjROR/RuW3viKZRYVok5Nmhf+lEy2141aNOQVTH15wA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jqte-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:00:09 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386177b0516so6696932eec.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205609; x=1796810409; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gKbOBGS8cDdD26ko9jXGEvEGhJMHeelCB45f/c8x4PM=;
        b=akpMZlGkr5DE5SKsV6Fym2/UxqTHFTwaWHWjZ/wiBEikkLp/H+1Z6Vz0fOIFVXhoV2
         P7Uo5ZdYc0FgRpncOLt/g4z8LA+idKU+C5yk5VQEWHchbN5ERKbLWk61xtgy/dAjHP5r
         r7dt9qnpjwge5B/OTL6D5xlq+smJUbaLVj4gNaUjUaGT+/L2LWCiKG2l6MC/Dg0b9i0F
         X732dak2Oa7LpqkBvyHWk+5e5R9BKB2HCqeRbL9axPt4a5Nb5BIkZfA4vMSGcHy217li
         +jksbDe17QyaTIdbA9YN4F1HPmw/Qx74c9PfVFSpxCKvh5ufZfsRZXYYawLVQEAuqj3B
         vQtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205609; x=1796810409;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gKbOBGS8cDdD26ko9jXGEvEGhJMHeelCB45f/c8x4PM=;
        b=JYgcRKHtrg1Z96zVpTYVpkMya8CVj/5nP4LX5r/i/cLoIeMXeG9R5avCVfNtdT66G1
         mTleAoiFhDc/hF7GwRwQy8wM/FqroLvPngSC+YXCdDAwyCLCFIkmDiiXz1eBoesOwS+C
         pn3P5VAm2HQQ0RxQlbdy5PFFBm+l1Ta0R9S4jQ49//n9OVksAM/FI6lgOqSrfW0bHi+A
         U2dvFCWanmQtnX906AzaY+Cy2ybQa8gk6PK2Ed1o0zjNlMPUyoVVI9zIX9A4tck8TmRn
         Q24Ms//Qp8WTTbFJpXHRH+cCbr4He/MfSG5A+1d4v/tmhzp6yryAYzeoVsiilvr21wh4
         eThQ==
X-Forwarded-Encrypted: i=1; AL+hErEx3MprnGb6MPEN8+Z8sXW7Hxj20gRh5/R6Aakam1VVdQbfOhtsb/Y5Ddx/V9+B6zGzWiBzpuubWO9U@vger.kernel.org
X-Gm-Message-State: APuU4Z/n/GiNY9IAh2RzcTusS8nNgAbfS6o7LPdUCaTFtnhRSyPRDGUM
	OTcQ/kyT7997OhEMHVnmX7saJKRJFnSgNA9JYG8UzFLXuYPvfGbQX5VxlF99jkaGxGMrsqppFNq
	X4qaN+DbgMPesQhvyxVpI2IREhooDPrr5MMBTG4+cchPhxCwTBwxD67RVU6fS4goq
X-Gm-Gg: AZFdTZdABNC6VdfKO8v4/8vub5BHEcG0gXEWYvkL5CbXmsz6IV9rtaXBZcxvUsEKTwX
	zsZUq6Krvw27iEGaK7wL0d2W+X+PLcka1Ukjqx48JIgfzdfiUMVUPZGlsQaP372i339+foRhfm6
	JdWXw2zRx3u8C69PwK/8i0ewGz6+H3zp1YvnNbWGXrj+Ni0vXqYbQXt3HyxbPDLo6UwUBatzFT4
	N2BvT9PUE8i5xMPpmrfvssH4X/c2Myoiu//xtDdWlrxbN+oWJQvVL5iYyg7Jguwk1Dlz/dFxKuG
	ksl36I5Zr2KU0RjQofZdffAmVv7buoUQWBawD8JQe7F75+1Ch60DmGM3v5yB7nFAHFyT/QO84YW
	Uv6gtCQvpSr9V4bmj5MmDD/m3XSE3YwWM7lFvm5WQosepizzAtEvPzqKkOHIuVuMlOYVu0Lir5C
	hzj81n5Wdi81R+OKm3yrw=
X-Received: by 2002:a05:693c:4146:10b0:387:1be3:2c1b with SMTP id 5a478bee46e88-3871be47e6emr6619607eec.15.1796205608786;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
X-Received: by 2002:a05:693c:4146:10b0:387:1be3:2c1b with SMTP id 5a478bee46e88-3871be47e6emr6619549eec.15.1796205608116;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm30896170eec.22.2026.12.02.02.00.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:07 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Subject: [PATCH v5 0/3] phy: qcom: qmp-pcie: Add vdda-refgen supply support
 for Glymur
Date: Wed, 02 Dec 2026 02:00:02 -0800
Message-Id: <20261202-phyrefgen_1202-v5-0-0b2b82abf684@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACLsD2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyTHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKFbkFFZlJqWnpoXD+Yap1gaJaeaGBgnmloqATUVACUzK8AGRsdC+MW
 lSVmpySUgU5RqawFX9EnzcgAAAA==
X-Change-ID: 20261202-phyrefgen_1202-3d92ce403a59
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, Qiang Yu <qiang.yu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205607; l=1937;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=fOxPw+h+lE/V/cGUMgzvafzSaVJcaOcSeLLRlhAxlkc=;
 b=s6ODKSadGCSTOkqAoj+uysMn75DV6uojdw/vxGWx5xkAah7mIVbq92MAwJ633eQnKTMv8zpe9
 WWAG2+WNIjjDtPoQXR9+9r2nvQ3iCzdpwmF44uEwkRuCHwAZ8uME0YA
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fec29 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=IXTrTkLk_8iMRye1LOkA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXyQZhIr7w7qcp
 YkOTNNz+B9WwR9QquMbWWoBTp8xrwGcuPPVaJ7IjzJkvDqb/XJiF98ZsdT4eV0oIAI5cTaIrbMu
 Xr6j/4eaVV2eivq782zhBzKaMdgZn1o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXwvdxazwF7XbX
 rOYOacisnD75UeL7umB+zSrA8er6OGCgrA4ye4JapdmQSxdSkjerXecZFJoUaRhbZ4Bn/m2bvhB
 Nd0tzYi3ngch5YSN/L9suoMRU0JMRPA4BFF92jRtbqjQZgH7ejBGLmS/AgdZuJeSVTu9fxCnZ78
 SZqvy7o9MlslSoYSnNWO1ZW2sI4GUW0qbvBg4Lpb8a+I0A4AC6ZoZhs8zib/hZ2PEzt1yCm5Gcj
 kd7fuQU8+UDtCrTF4j8UN3LWueW74b6wx3/pdeIiAoJB4SgW4CNQ5vW+/Vfezdi5R5zMkv7gycT
 x4QUAjA67UWIniHYXy1xKKb1x9PFOzxMTBewFyxD2Nw4UXK1NWXybXlE7cfpnqJ2TsdO7kUD1Aq
 XFOUJU+vthCY6TpFTHp6GoQrJEnO695jeLP5C396dkU8HO2sl7MxFqmgS08653azGuQJYVt18Ca
 YtOfeRZnS1fWVZijmtg==
X-Proofpoint-ORIG-GUID: ocBZQPN3w88MG-oilCIblJ6CX8DQ6L3A
X-Proofpoint-GUID: ocBZQPN3w88MG-oilCIblJ6CX8DQ6L3A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

The PCIe QMP PHYs on Glymur require both refgen for stable reference
voltage and qref for stable reference clock. The refgen requires two power
supplies: vdda-refgen0p9 and vdda-refgen1p2.

This series creates a Glymur-specific supply list including the refgen
supplies and updates both Gen5x4 and Gen4x2 configurations to use it.

Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>

Changes in v5:
- Rebase on latest linux-next master branch.
- Link to v4: https://lore.kernel.org/all/20261104-phyrefgen_1104-v4-0-ba508fc6ab40@oss.qualcomm.com/

Changes in v4:
- Add reviewed-by tags.
- Link to v3: https://lore.kernel.org/all/20261013-phy_refgen_1012-v3-0-f28305289499@oss.qualcomm.com/

Changes in v3:
- Add vdda-refgen-* porperty in all glymur and mahua board.dts.
- Reword commit msg.
- Link to v2: https://lore.kernel.org/all/20260623-phy_refgen-v2-0-4d15983bf91d@oss.qualcomm.com/

Changes in v2:
- Add dts patch in this series.
- Reword commit msg of dtbinding patch.
- Link to v1: https://lore.kernel.org/all/20260208-refgen-v1-0-87ca84fd78b3@oss.qualcomm.com/

---
Qiang Yu (3):
      dt-bindings: phy: sc8280xp-qmp-pcie: Add vdda-refgen supply for Glymur
      phy: qcom: qmp-pcie: Add vdda-refgen supplies for Glymur
      arm64: dts: qcom: Add refgen supplies for PCIe PHY on Glymur and Mahua boards

 .../bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml         | 16 ++++++++++++++++
 arch/arm64/boot/dts/qcom/glymur-cob.dtsi                 |  6 ++++++
 arch/arm64/boot/dts/qcom/glymur-sip.dtsi                 |  6 ++++++
 arch/arm64/boot/dts/qcom/mahua-crd.dts                   |  2 ++
 drivers/phy/qualcomm/phy-qcom-qmp-pcie.c                 | 12 ++++++++----
 5 files changed, 38 insertions(+), 4 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261202-phyrefgen_1202-3d92ce403a59

Best regards,
--  
Qiang Yu <qiang.yu@oss.qualcomm.com>

