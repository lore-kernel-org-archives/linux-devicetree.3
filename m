Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574216;
	b=YXXYFwHPDKfHVhZWNPneBPkxeg+GGY831ytawIhahmMKE48/Ef8uzvQQdIbuVozOkU0v
	 tFKTv2aNx9maKU52/0772LE18VdpJcQx1Vdvs9u6YftZAh6fVf/9U30mWCYw4MgAs0edk
	 ALgTXU/aGq9J0url+smR6kFbzY3kXsGsQdTrhhrB51Tjj3LMTa2jEkcZOLq7Mx6cj74lB
	 79kxCpzMJjfgG7Cdarr6EIMQcSuMgA6SRk+nhXwepNNJvLdJfs7cbWeqkkQbasDeiucnx
	 Bu73VIIVyAP1/qc+DLQNKfCPGo+fxFUIXeLIzVHVQegYI+X7DzaKgDZjRaKsAo8ab4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574216;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kWkU57URaFPh05nWqQ+LSAOnNtaHdZThq1Ckd/Kh5Gs=;
	b=U9D18kVREWJn1m+lCaUISOsfha+PRjB1M4PFWfiOBXve9Jpa8JSFR7aR1zuc8kEWSAh1
	 QrZPgm67KZ/XwOUXe7/p1HMDu3jpXKECkWCYeLh52l6iSlskSaWhMS1KKs9ASG2wNz/NS
	 s9gVPe/aVsuyORwXwxqfhOrm66gKT0S/Nf3esj5w5g01AGWyGmsCJYOr2OBVMksCedvYP
	 hDCFm3EGkzGsV7AcC+9iUukj9a08Ls1PkU2ma/8MfXb3HBZ01ITvp2h87mYxmAs/9f+3e
	 vwE44JB8d8/kJroL52nlZp7Y8XLq7Wjc4NK+hRBWBLpwZu4I2fHqrwl9nWIFMonS41w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lwBCsrsr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DZ4Wjhnv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB2E606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB2E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lwBCsrsr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DZ4Wjhnv
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3b6KV1305238
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kWkU57URaFPh05nWqQ+LSAOnNtaHdZThq1Ckd/Kh5Gs=; b=lwBCsrsrnNOz8qim
	KkQ8LW/NWr4S3/tR27Ru47ukGcC6RbgPd25Jlhv/R6sK+82cRzwiqowznp+P1uC4
	b5/m8KuGuZizh11QZKdiWaTD7IVqSS/tCdXSkfrJteIuNp5ut9HbQQxRSpAmEcpe
	gi4gC8BMfBrC8/Ko+9bFa7gDsis2DmKuz1PR/nu+z1r6fpjMUvYzQAkeADgDUPvD
	v2qr8r3hgPpksVPHY2wseoi4TAZQMKSa/+VeCIOFyA8S/RJ9n3i1u2xz8Gp5OE5O
	FO6KVKilBr5smb+BOJ54AkrJ1W+57+BeR2anxIOKEPvZ3/vpXkItTToYXayqCPX/
	8TVKZw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a1487-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:15 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921286add9fso33396386d6.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574215; x=1798179015; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kWkU57URaFPh05nWqQ+LSAOnNtaHdZThq1Ckd/Kh5Gs=;
        b=DZ4WjhnviA5fEA0erf64D4qC+lQJfi/yHfJ+S+y6uKAEtSpJtqO0groVl/d433pmyP
         tlviDuN4KfGt+nc6Lc8IBKnm/8owUbF+Yw+58fkwOE9rjy0nPq3c8OI9bYtgLD1ftYW4
         JrA4hPx3GlXlJLXU/aXesqbZgJr4xY8aXsCna7OjEQxLsARwU6ik3SXwqyAtykaaz7wV
         VBDEhAngR3Q1XIXtvOwSIxpX0fDENA6/snt2HxfaVGMT2N9YL+RmMzE73uX+yPw6FpqF
         Jpz1asDV4haO029CIFTDnl4kkq2sWy8KvfJ9GxWQJuo9iyvo8uSxod6bG2OONR2AA65z
         z1vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574215; x=1798179015;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kWkU57URaFPh05nWqQ+LSAOnNtaHdZThq1Ckd/Kh5Gs=;
        b=K3jj6xp6fuCim5jJOje/bbmDtRlSyV5Lxakc630O63e+NpiG87AeloOy9HQNfgmyaf
         +jhQOTaoMp2wo4XmoTJ6Aux8k/8OfaHu9WQqU4oe8jjDgZ96xgTxqtTF/L+k58B+ugIk
         IdmIbzuXEAILalvbTRMssFPqSk/kiOlm7g92q7ploe9YT5R0AIKG/CoKbWWEdIOFKTWS
         V7NfH3VeFgxph3pF8RHi3KhUbIPNrI7NVXbq3EGsaNFk3Khl3IR0mstNgZ52S0UkPR+T
         vAleVKKIgT2QcPDbnrL+Df3UOYJhAd3Um2jJ1dTIy/JmAEW8t1tbYGswV4nbayA+iTGs
         09kA==
X-Forwarded-Encrypted: i=1; AL+hErHdCBf4+ZoorgA9vX+djE+7e0CezFOHe/MtpYL0/73QD4GfarYva1ZYIAjo8gbQR6UEpWMqMVwZBoOC@vger.kernel.org
X-Gm-Message-State: AB4q+uF1P4Md0Ufglfz1QtlDAxC81Bznkb22na+L7ZgNK3T4e9Y5FsoM
	g6ZHsyRtnMLiE5LZekifem/ozu/V1a4HD6x2BcE+m2Dwoo61LNry8IzRYrZB4oVbyZvtqOddQ2X
	ao3QSlbOih7plW9sMJlFozaw3JzpEjZPWK6wmUiP5KNL8bwDgLvNAvYM46I/oAI9E
X-Gm-Gg: AZFdTZdQzIIaKXae9qRV7/7V07hrj0EW/g/Kwue3K7XJbiLgOpob/XtxGYKC2PI+Jt2
	+X0PBdY3553KBYhwFqR9p73cvhbiGha+zm9wlrq6hh+oEsySVlrHAqiBCj0T9ezMlN1U+pPDt3J
	T/0jNOcdCs55w1z6CTVd30d1cgTqgffl6IyVk3GlOzPeXr9Ov5iqmIbtbseZ+Vvl/+InA79wIXK
	RooL3vfbdpynJ5MH2IQQJ7aMnGDu3lvpyAFqL3IUA1ugK/Qa7Q/jpUI77uEKorrXQU4Yup8kjpK
	TP6jLMTcX2qhh4vNDtcH/kH8RgfVQoaigDNfZuFOk4WhxwCH16yFREgG2hrrLHTQIa8aFmAsT/F
	BEM7g8P7UKoguT5y9fUPWgIp5gpFp5SXUfGVmmmzb4c2piiwtacGyPZ6D0aEhRDccDO9ZVd2xeT
	L4o9c4w1sy7406J5suQeNclsAQYRxpx3TmbeAo1TyUtqNOsb6bNtRiaO9j0CCkhFH6PLl+9ymd
X-Received: by 2002:a05:6214:328c:b0:921:3541:ed1a with SMTP id 6a1803df08f44-9245336feadmr88605576d6.32.1797574214376;
        Thu, 17 Dec 2026 22:10:14 -0800 (PST)
X-Received: by 2002:a05:6214:328c:b0:921:3541:ed1a with SMTP id 6a1803df08f44-9245336feadmr88605296d6.32.1797574213946;
        Thu, 17 Dec 2026 22:10:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:37 +0200
Subject: [PATCH v4 16/17] ARM: dts: qcom: msm8974: add the USB3 controller
 and its PHYs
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
Message-Id: <20261218-msm8974-usb3-v4-16-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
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
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4091;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AUyLEdVOhB0QHDbCkgO3yQ/Oc3BnUB5F4dT8DCZXdVI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4kk62Xx07hrRmC7c3w8Umr7YM31NKzwDj1C
 jIEoSXDyVWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOJAAKCRCLPIo+Aiko
 1SwDB/0QFh4HW99860wZoRYYAr1csv/GqH1SupzTcOzatuI1gFqzWa68BpBJJk210TRQqU70mCg
 r50gkIcORCfrxWIMV6gsItaHaFgfO0o8Zd0Cy76CYTxjvut6j/wYi++ZnwVV/qzoVRUI19F68Hs
 B+39wMKiAV7I7en51+11rDqn32/IPcrhRDumhdExrAc3eAs7E/cpm+KpqNudFUxtpNsVcHv5965
 keKcvdWlFJyh6N67NY13ThQ1nSey2arrjRFIEaSeirKo5XiCWhhRMClyEtaGe+aAetUauA/88+l
 dxTqCm47OaLJKZjsyPAAxFGLHnbRO6Pj1M47p3nRll2a3SyL
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24ce47 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=QnswvV2fMJ7hIk_PukEA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX6z5nXArwepgj
 MS8uhh2W0huoVGpewIzpNdhILA+USsnHkbOm3gVgXyl670mq9wYS/kCVHho5mznOKwy2i4RBiB3
 rA9zNTugXUdaRaKQxJkyOpJ4Xa3Ylvb7xUkJZkL/9dqzVRO72Xng6QW7YfvATHWu91OB8mkEKOD
 MQCiqukyjysccqDzuSsMsFIeUx7r07wJXryKaN4oLw5gZ7LTgVIF/l6WqHg/+Gw8gCMaw0Fve79
 HYr6wW6UpEKhiqYaXfq1SD9antJrIrnl3fke5UGtqThwWlz5iasMkeIy7cS3yB6noMIuS5YMvSc
 J9jc4jtCrVqXBsLGRAf13+Q4F8/8dI9sg6YJl7bL+gohxgEdUsmnJ/DQl7up44vcXQfn9MPnH42
 ZevE6fxk1BViSYrp9S0IcCVcwllDCwSBQNoB3WPOAXU+GTbyRISg35SWv3dOsA5WuN86+f9NlpM
 Dw0CBCM29cVAVVziJAA==
X-Proofpoint-ORIG-GUID: PCDust9o5tBaB4ZfxTemhA_3ebbjs-EF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX3SP333MMGaOU
 Pty7vFv8+2Yh5sLUQ3HY+MFKY0CJ3mRZdgdfdnGrBA7x3awzd7Y5l3dFX3bmy9gChuIqFnZZTAF
 XV+aZqiXVCYCwhAXwjNIxxMIVOl3RIk=
X-Proofpoint-GUID: PCDust9o5tBaB4ZfxTemhA_3ebbjs-EF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

The primary USB port of MSM8974 - a Synopsys DWC3 behind the standard
Qualcomm wrapper - is not described, so boards can only use the two
ChipIdea controllers.

Describe the wrapper and the DWC3 core together with both of its
QSCRATCH-controlled PHYs: the HS PHY at qscratch + 0x00 and the
SuperSpeed PHY at qscratch + 0x30.

Both PHYs get the USB30 master clock, which clocks their QSCRATCH
registers, and their reference clock: the HS PHY runs from the CXO,
kept alive by an RPM vote, the SS PHY takes its reference from the
pads, driven by the PMIC differential XO buffer (diff_clk), matching
the xo and ref_clk clocks the vendor kernel hands to the DWC3 wrapper.

There is no USB30 GDSC on this SoC; the controller and PHYs run from
VDD_CX, which the vendor kernel keeps at the nominal corner while USB
is active. Let the PHYs vote for it too, as they can stay powered
after the controller drops its vote on runtime suspend.

Like on IPQ806x, the PHY nodes overlap the QSCRATCH region of the
wrapper. They cannot be children of the flattened DWC3 node, whose
child nodes describe the USB devices behind it.

Both PHYs must be described and initialized even for high-speed-only
use: leaving the SS PHY dead does not just cap the speed, it confuses
the upstream-facing state machine of at least the TUSB8040A hub on the
APQ8074 dragonboard, which then connects but never answers enumeration
in any speed configuration.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 73 ++++++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index e405cf754c57..75ef02f2a675 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -497,6 +497,79 @@ saw3: power-manager@f90b9000 {
 			reg = <0xf90b9000 0x1000>, <0xf9009000 0x1000>;
 		};
 
+		usb3: usb@f9200000 {
+			compatible = "qcom,msm8974-dwc3", "qcom,snps-dwc3";
+			reg = <0xf9200000 0xfc000>;
+			interrupts = <GIC_SPI 131 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 180 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 133 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "dwc_usb3",
+					  "pwr_event",
+					  "hs_phy_irq";
+			clocks = <&gcc GCC_SYS_NOC_USB3_AXI_CLK>,
+				 <&gcc GCC_USB30_MASTER_CLK>,
+				 <&gcc GCC_USB30_SLEEP_CLK>,
+				 <&gcc GCC_USB30_MOCK_UTMI_CLK>;
+			clock-names = "cfg_noc",
+				      "core",
+				      "sleep",
+				      "mock_utmi";
+			assigned-clocks = <&gcc GCC_USB30_MOCK_UTMI_CLK>,
+					  <&gcc GCC_USB30_MASTER_CLK>;
+			assigned-clock-rates = <60000000>, <125000000>;
+			resets = <&gcc GCC_USB_30_BCR>;
+
+			power-domains = <&rpmpd MSM8974_VDDCX>;
+			required-opps = <&rpmpd_opp_nom>;
+
+			phys = <&usb3_hs_phy>,
+			       <&usb3_ss_phy>;
+			phy-names = "usb2-phy",
+				    "usb3-phy";
+
+			snps,dis_u2_susphy_quirk;
+			snps,dis_enblslpm_quirk;
+
+			status = "disabled";
+		};
+
+		usb3_hs_phy: phy@f92f8800 {
+			compatible = "qcom,msm8974-usb-phy-hs";
+			reg = <0xf92f8800 0x30>;
+			clocks = <&gcc GCC_USB30_MASTER_CLK>,
+				 <&rpmcc RPM_SMD_XO_CLK_SRC>;
+			clock-names = "core",
+				      "ref";
+
+			power-domains = <&rpmpd MSM8974_VDDCX>;
+			required-opps = <&rpmpd_opp_nom>;
+
+			#phy-cells = <0>;
+
+			status = "disabled";
+		};
+
+		usb3_ss_phy: phy@f92f8830 {
+			compatible = "qcom,msm8974-usb-phy-ss";
+			reg = <0xf92f8830 0x30>;
+			clocks = <&gcc GCC_USB30_MASTER_CLK>,
+				 <&rpmcc RPM_SMD_DIFF_CLK>;
+			clock-names = "core",
+				      "ref";
+
+			resets = <&gcc GCC_USB3_PHY_BCR>;
+
+			power-domains = <&rpmpd MSM8974_VDDCX>;
+			required-opps = <&rpmpd_opp_nom>;
+
+			#phy-cells = <0>;
+
+			qcom,rx-eq = <3>;
+			qcom,tx-deamp-3_5db = <22>;
+
+			status = "disabled";
+		};
+
 		sdhc_1: mmc@f9824900 {
 			compatible = "qcom,msm8974-sdhci", "qcom,sdhci-msm-v4";
 			reg = <0xf9824900 0x11c>, <0xf9824000 0x800>;

-- 
2.47.3

