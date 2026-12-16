Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380791;
	b=Mhgx/VigX/3UQ1aOUYUPmoEIgKP9sSDsvj2Da30Pp4S5UQg/jStq0NjmoN4aI1nHnzQE
	 10jdPiz0eg7etFTEpGeT1l3PMmSLdA2IoRf1KPoKJ/6tpBlxvYxBDPGoFsFcxOOJQXNCz
	 pPNvBNFNl/M75kw5BSfqPq27QeNkaxRA5mdzJoSA3pu/V89xAcIuvkE5Cv3r3bpI0/j2L
	 AjK1D/RA2xkfEniziMSn2IJmZ1sZjE0yHWDosizIN7HoA+EofJKMSmFpezlfOj2nh1NPr
	 Mn578o/jViwGCwask7cY8yp1ioYBGE7QDPWTpDthuaG+NvjOOHNzDrcqGLQZJ74Owgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=;
	b=uoENRggz6yh5Jzfo7S1N2qFLeuwvPxab4C/DbQqjQrHwosGjbQa82FNWy0uBdmnRTXTk
	 pDYl4eSgFo+LKRPzp3zfzxb95wiVM81SX2RPriGDEjRuPavuK3L8ylmSlQWLEIJBZ+C3l
	 BGiChx5ZB3WU2pQEXdXASnz51qwCp3FM83ZU+RjOX4cUCCmTqiIf3zoWEAEvRkneL4hQO
	 k9w8SI7DXOueQkxBElTKoOD42hvHo8k3solY0j6iOLatxcSFq412uQHynlDEa9kmMNdK0
	 GFamHPnQo3LtUHSw5uMQeQ+KixYdT1zzw+/NKElVHVO4aMOeW6w9MQFmgryqyFSTwhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cOwoeN+n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bnvk9xxO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75EF1606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75EF1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cOwoeN+n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bnvk9xxO
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGqfH2376129
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=; b=cOwoeN+n+lRWYN1M
	Rtt/RlOSmNmK5/EgOn0ql8+oQxQ77bVWZsosDf7+qbb3xYxyCjJPE6BVaIN4vTkn
	2dKVLW/TVDUkHh/5KLd4I1rwltCnakKyD/JK07bwXAcOC3YEvREEBOssYy4MVQQg
	YscdML7lBX6rETUY61XhAIKjeybRMSl7FJh7r1ZTpEs96CBlzhhoDwxtUsIffeay
	DIVgT3nFuB2sUe/zITW+y62FMtYDd4ySS4Ya+bQsTxZBEcV5BNKeK8lHbiSAnCt5
	ZiqSbb+8AB5wW8YAoPk/lGI3HLy/WhGUmmNd8YDkoHsKEtckWFEx7EcZEu4OkyTT
	HYrw2g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f12v4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:30 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-56025714867so19392821cf.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380790; x=1797985590; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=;
        b=bnvk9xxO7RBT/SkB5rhAwIyzdlA4Vg8vliS7i315b8zBkEhl2GL4hXZCmzLYHH1QP+
         phR0T4EdEqEdl46hv/ZIw/pU1r/dSYP794SgRgChMbq9xuuC3LOPUzrlfvZ4A4cb/A6P
         5W38d/cmOaItT3tqLA+uuZ0Uiwxuf552UjWopvZ3YpsLg/9hreYaooi2VyOIIHiOp8dU
         GQHp04FtAjNHHosYeeInm0tx5TGv3AuHsx7bXEHXo8wtLIJOMK9iPDGnXeQPROQAUyP7
         x746BQSK0oSz9BF9RLAjdPXr+N7MNhkxRh3TL8XPR2nBK2pQWGA7Sb91Ls7aKVeC3a7V
         QobA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380790; x=1797985590;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=;
        b=CrcvDg1TI6MCkxlv/UV9Fy8x775eEVdCLsYOBAYJfu2PF3P5UjYePAdTSG5GgDfH7G
         OgDjnzNj1GMcBGZFpNCRI6Hfvn+/Esp3ttx6hKCJ55am6sC/nn0dkEreXpB4f3XeRhRh
         oTdet14fdpkEtIYfRaBtUIpTnPEJDFfno0qCv+wDg6ebElSFd6tLtso2PsmZqwDr3vyS
         rmpD1qbQb4mRYIiZzhL4Cy/A7ffGChY+7FJ82NuUyLIjKInx+M54Lbtv4S+WphR3aXF1
         NpIyONEoujQj5SD4innGYfI1rQMcYTEKq7jEA7Y1p6mrVA6B/zPbPVSrBuo+YUc6sYSN
         Nywg==
X-Forwarded-Encrypted: i=1; AL+hErFFJSLi9cr8qRnCGgqzhGpDEua+3ThoWcFWL3PlD6fHuSXr/8OYc1NsCjlD5G+WDf429C9+z0hK/m7I@vger.kernel.org
X-Gm-Message-State: AB4q+uFzEeKNdb3/tWJUUSk5AJb7txi942uUn3+mSqYO4CXUASzrsaI7
	7Ad5ph1kQUzHYEVoc82FSF16o7gwGGFORUrSsIMXjRdU40wVMZVFC10GXl5sfa/EcQMfmWnzniL
	PBh5V9Opl864fFUC/C4h/TI3MPG8DXAOXh13xlYggNaMYUGEaFAF8xaBHEEJpTfgI
X-Gm-Gg: AZFdTZfXmhMYvANiYhm8/WD9PzW6Ro4zJQ3h80u039GRgBV/z48DX8Q6jPPv0Wd673o
	1gwwRrJXjxLgtB57MrzogmuEBtvUHKEVAWLpUvzS9js+BpJH3OhOWtsEoQ0spm6HPg8oiop7YrJ
	f31VFLqiR9I57X+YDgaYPQTnoWDUP0MEjrlyTnIs7t9TPyl3v193BWXLrjUZCzlW1YxcGxc57+P
	+rd4kykGtXWkzki6x/5QLcQRWKRh4fArydPyw4K4f6Xbu73idn+U1SFdWgmgiyuJrYsf2O9Sxy4
	xk72h/12zC9Rt2xnBfJR47SeFLfFMAOZR+XVdIL53g5IYNskW0fO1vEOhScUtWc0oOGNfxBnSyw
	FALC8hJVpNcj1wwQiNK1Gb3tyZ+5E2vKkq/hFqCC21De3tfzzM7+lhU2qnHUVl+bi77CmDr90FT
	tlqU6aEol22+4iWGByoJY19Tzel3dnN5OfnuQ/B2TCLyhSq9w9hPADPJ8vVs+i7DPnHP2AD6V8
X-Received: by 2002:ac8:574b:0:b0:537:5488:dee4 with SMTP id d75a77b69052e-5603dc7a7eamr24014881cf.25.1797380789684;
        Tue, 15 Dec 2026 16:26:29 -0800 (PST)
X-Received: by 2002:ac8:574b:0:b0:537:5488:dee4 with SMTP id d75a77b69052e-5603dc7a7eamr24014381cf.25.1797380789155;
        Tue, 15 Dec 2026 16:26:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:27 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:10 +0200
Subject: [PATCH v3 03/18] dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add
 MSM8974 SS PHY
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
Message-Id: <20261216-msm8974-usb3-v3-3-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1140;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+KuXjLmD3YEaAKbZt2yVjOhYNPWF8c4XqR8W6lCt9kY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdql+LNFVHTgOwE80x3wrXw0u+mhvl7qH5H6F
 PRMSeoGqvGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHapQAKCRCLPIo+Aiko
 1XFcCACxyL4LRshfddBRGyg2K6wKl4okubCek+0mcf6384KBFGclPh3G75sP9GEO2C4q5ua3kFQ
 8S1B+o2G4zcclyqyRBDbgv7FXXYamg5vgPYi4hWJdBvGEhw0Dab3KkboMnnSaa/H/sUBPW5PtP6
 5xILu5TiVB8BWm78YPLxfHAlz5kgljPD1qvmg980LPohs9Xod/QAmFSSG3maNESrlw3AwsinoLb
 WAKdScJLn7g42/IRD72JpUZfT+9TCXdC4HJ/f1K/KJkiQ9HbS3LvCMrpayn60CSOBG9b8uA38+U
 Ccu4co9YdssEAPIROdGpTpcRfjFVkaENKCe3qXY4s26JLRFm
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: AVVd0V_JRlcICDa5O9AF9jNcsMyeXWXp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX2MA+ZGas3pQJ
 KljP3XOOzmI6TwyvECyAh5L4F+eWfBkNuaeLG0qTH206KHdeqaAaKMMiVbHvSdXqHYTirD7Vp4W
 qbD9pwCpaLWIxfh8DZAe0Woo+m1nvvdizIjf2G+f9BL7uCTUG73ka3mdJrEC7wV/N+0hh6PYrZ2
 Qy+dW8ZhqoUfKR75zTyHdP3c58C2nhnL/6zW1UfyDzOfAqITX/9olG/5riAxYz7F22LJtMYA7h4
 sq1QcKf1FjB9TMKNfmjpeCRb2g2ZHOZNom+HazFjfSP8EJRoB85txt4mUuVT7qeDj0HhKzmeUlR
 awMfHBM3LfgAfNJKdp99l2dAyBKibDmSVN+1vs4itmw6n2vzrPVsXVMboMWIAMVKDM2hAAJvkP9
 4pmKPUqVkkwv2PSgZQ4dNxMP5tK6c6wa383H4dyaZWMOhjD52ZeG5JESCzzURIRv2liugi47/L7
 g7jw3FCTzjFG285LzKQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX9lu+EEDeXA6/
 QdkcSaq8W9ua2qqSExW/C+3HINNvbaJ7j3ngkQC2OTU1HCUDdeyM/PolCd8N/AqX2L+72J6mcCY
 D/lZ9kKHQrwqp9bLE/T5q0f0SJxU3ig=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b21dab6 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=kaDxNF_GQ7L6msPqR2MA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: AVVd0V_JRlcICDa5O9AF9jNcsMyeXWXp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The MSM8974 DWC3 wrapper contains the same QSCRATCH-controlled
SuperSpeed PHY as IPQ806x (SS_PHY_CTRL at qscratch + 0x30 with an
identical bit layout, CR protocol port for the lane registers), but the
binding only covers IPQ806x.

The analog parameters programmed into the PHY differ between the SoCs,
so add a separate qcom,msm8974-usb-phy-ss compatible.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
index 6cf5c6c06072..67f86521c580 100644
--- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
@@ -16,7 +16,9 @@ description:
 
 properties:
   compatible:
-    const: qcom,ipq806x-usb-phy-ss
+    enum:
+      - qcom,ipq806x-usb-phy-ss
+      - qcom,msm8974-usb-phy-ss
 
   "#phy-cells":
     const: 0

-- 
2.47.3

