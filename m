Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795582;
	b=c94XIObLTXb0MKj6MsmYgd691cqWmnPh4GsqbMbAyJ6k7T5dnliCshFi2g0WjhBm3+jf
	 5788/x/Pr8G59Xl07UZH6lnA3eHw4ciBZ4zhaG8dLz0ZoPDKx8PvjECYxnkx88kZ8Va+U
	 8BXZdaUrfwVHpIwLz0NMrDJ1kU/dyJ8kKkhKDBQ15cPqRnqJD3cf0EgOl19mpn33HFQwc
	 0/F148HrB9oYUWx+gCdWMDipnJq10bVPG/ukWFSxv4/YjQSRem0JgJLE5vyVWIazVfqb9
	 0wmsYrpGJT1m4PvbzuuCoRTLEyr0Mt3KE3kbW9V6xR66ynv2aG47e+KC8eZFGEBruGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795582;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4zn+4SBBksHHc8DBLw/XyDOpEIF5lN+kK4BZw/1Ct1c=;
	b=P1ta5j/2eqmyhu9AK5mU2R486xR9ajT/CWIXCWUCW1hXc65NjW0VnbBKEq3hIOP+cQ02
	 erPvDg3dcrk3ciAQR88Di/zjpdm4A4qDXHpwOqSETIHFsIBivKtmduknWrvF1iIHW1Tg3
	 I4yIv/ZSddL+4YA5n/rzwoy7cbBakKBlCwonxFT1QwdH0LEZ/nK4NfI9G+3d8CR1vR6rx
	 CQ4sknxTNKAg19Xjm2V02pAVwBWm8nc0lXU4rGfPMaFJK/gatQabeeougGphMKiAMuuv1
	 /oclvjf3yaK4CrMaj8gGkTTu7wnHyvOkDCpVpoXR95p9nztYj7462HAsIqPwRGOgmZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q1QB2mU5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F06KxTMp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B86E606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 05:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B86E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q1QB2mU5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F06KxTMp
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94hkD03769931
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 05:53:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4zn+4SBBksHHc8DBLw/XyD
	OpEIF5lN+kK4BZw/1Ct1c=; b=Q1QB2mU5EsecGv5W6k3KxqPq1ADWXEtAU/h3Cp
	IdFzYEgkDrH9pmrAKe2MvnK5z3JNiY/PSDYdsyqLccv78EhBi2y9nLirO98+Ywu4
	0UPZx3s8uj0d2mpW5Q1lEnDCc3JdMT9kJT+JnftBJ4Qpl7vYZ5HjcscgLQ6q61uW
	0OXjjEKdAUMct7S0wtLMk1p04KIgKVm/HinY53zIJy6k6CaE7LzVTtBlc4BHCVeP
	bjs2wEnTgV/fWE//i02OXkn5+syqmOiVnJPSRALdOWDs/2Z9Dzc7DiojJIDDVPdv
	GhFFt06wkSiS9L2uNpTtykoMk5Aj+nozHHZTaDiC6MvhIk6g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeres9v9e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 05:53:01 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e2a69fd42so6629701cf.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 21:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796795580; x=1797400380; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4zn+4SBBksHHc8DBLw/XyDOpEIF5lN+kK4BZw/1Ct1c=;
        b=F06KxTMpbmv0ZWKEgBvNOsGxUdtQi558spy+opdjfs7OrM+u0o4EayvbiG2iV7u1Td
         0aPhfDf/otFpYVHIxw3A+2YLtW6ej7N1tXypp/nOXyTea9llW341geBLa1w7m6/hlg3Q
         qO9FV8FwrneLmynRGMVkxQcTCBrk09P8w/9QLwZQHTrZ3z8wM2Q8ZJTvhD8rU5rpE5v1
         jeX2rL8/TlL3ahG7z/f25qERSA8iucGDMNwWxK3nSly3Jjk1FWwFDojtMv8/EF8VqQNA
         Kiy+HtsLhE66QdiG9wEwmVw/0d5r56oOD4/0zkXG2HIiwyJvTaFIb/iq+MaJ6Ufo9STU
         qxTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795580; x=1797400380;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4zn+4SBBksHHc8DBLw/XyDOpEIF5lN+kK4BZw/1Ct1c=;
        b=pmKT8oi/E4rPeSEfMa19CaKKRurkaXVf6cBGxrASQH8vBLf3Bomk/AbFnDf6JG+4n7
         VLTVeQyl54zbOHLmcaX7Xte5YRHeXOuIil29AyUGAQ3XyZ2H3OJiKRuSpy6bzdPf11VV
         ULfhXWqlzbVNu3fmhtphRwyEyO8ZW/rSXr8x/hIZGm33A67zlxUnCWlj3JPi1syNGbdx
         btanbCWcpswSoLwFDFt73FFUrqUL68DViRzn56TNyafkrVdpnTHoNHinS0sk9Yd0gki7
         F4PlFnaTqXmdJQVXrA4AVKMz8epWI4J9omZ13Ho51/rWmtsN78HG/YAMBVLmILKLG8UE
         pKRw==
X-Forwarded-Encrypted: i=1; AL+hErHm8hoILW20YpSGkB7VLKH/5lTdQfQG5f4Jfnei7vjRVQ8r5u3w6hZBC0ZFV+pOXRE8E/iOHiVdYRxy@vger.kernel.org
X-Gm-Message-State: APuU4Z+J71OJEN1eTAMwKEqUZsuJ9RdO7nKbSThEwjH71nKedTurD45b
	aZXdv/6X+ri6fTkH7Iv9O/a9tBGKmYjGLT5xy3240irT0qu4vzpIwlq1c7J2QnPDYBOO4KqTA0O
	RPDcB63UGnwoSITFbdVuwneEYCghvI/qIkzUSdD1tdzRlza5plMqpOcIfa3QTol42
X-Gm-Gg: AZFdTZdxKCaVtT3H2o46pSoV3lpXqKheD+GhDmQXCO0H+DtVQ1W624nAW7OtOTSrFla
	FXEciuEm3RdtZuSdeX7H8nAaLFgVZ8mjXyZsRm5aQFpmLZUjOpLWoKNJ7Fy1ra2Es/Czag8SeVH
	zKssCkYA+91PywVVj06WWrlpzn8ENUPKhk9lRStO/5ARHKBCWtgi3Ug+33VKLHFanvkobFoFhlz
	SUnlBQdw6IFx4ZFVpP+ptlh/E7bT3gFOZLWLaIf5jo3VL+hN2Qy3hKNx9oYsqfE4JCpv4sp7ZAl
	bSesyAiThr3DVrA9CDISUi2e+IlrXeb6CLbRUa9TgRjqW63oL0Fcz7hcfO45x9gesB2ZOZJ18Yu
	ih4ZjzLQ/wz4sfjRY2lHITeIfLgTwFvmhuBmYH4IC69r0mblsZugrE5BG4Kq/1wtA7uv9kxZ1Nt
	zBJ0pt7wGXvkk6VYlwVXq/fEx9OEmyDM3JgkbnPcmd
X-Received: by 2002:ac8:5d8c:0:b0:536:5938:bf98 with SMTP id d75a77b69052e-55e7da0cacbmr21932381cf.20.1796795580344;
        Tue, 08 Dec 2026 21:53:00 -0800 (PST)
X-Received: by 2002:ac8:5d8c:0:b0:536:5938:bf98 with SMTP id d75a77b69052e-55e7da0cacbmr21932141cf.20.1796795579830;
        Tue, 08 Dec 2026 21:52:59 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c43c4c1sm13640901cf.13.2026.12.08.21.52.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:52:58 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 13:52:45 +0800
Subject: [PATCH] arm64: dts: qcom: kaanapali-mtp: Add S5KJN5 camera
 enablement to base dts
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
Message-Id: <20261209-knp-camss-v1-1-7b7eef66e77f@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAKzsGGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3ey8At3kxNziYl2TFLPUNAsjc0MLIwsloPqCotS0zAqwWdGxtbU
 AvOrsSlsAAAA=
X-Change-ID: 20261209-knp-camss-4d6ef8271828
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796795575; l=3834;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=ezmdZdEz10YX86OpUSlNGNmpHs5QoDtIIejwYcSVhiA=;
 b=N5LooLBXKXYJHtyvPaMsTx4Ty+8VeiDhlRedqarVrcgCX3ucmjnDPEkUU0CAuNgz+ovsJH286
 Ve9W1U90jHrBF6P0reAy22nnYDcAKkf1n4AZSbAgI7Bw1CwX8R2Fnzt
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfX/K2QyY3qw6i4
 LhwukaPhCPL1GOJKMSYOwX1wc116jJdVLIV6AXWMQRh25MVxNW1myWdhPvGkJYgshBYVQecBR/A
 woxM3Tq6ECis+rFs2rcLOs+Q+PBb5Qw=
X-Proofpoint-ORIG-GUID: 1oTJostoSTT5uR54D5v7f-9STYvlXlmH
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b18ecbd cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=YqSX0kqRsbLaSuyiVdMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfX3dh/vzAd8sLx
 fuSUoIypUS+RGru5ibspqLp6r7eaFgzDMYYqLkZFlblb3nwVurSD21n4Cq6yPx1/bX7fiHg5gXz
 8CA1oXLiMbQboPlQIna5MFu8PAMxDnnn7bhP+QmWeyjRAsxSPAbeoiQrf7v4+1TjOHmAapob81k
 c0AGYcdsM18bIB0sukvs/efg8G1OqmdjkE19/spGhJw3Aqcvh7wwNeSo9gctygJ8mMOBJQE6B2u
 UhtVmhjiz1GoHSND1fpgdJurSVv/BkxKPwmYlrXUvkoTlVToh6bjjSgMxc91466TI7yPpo21zbR
 zNWecQpBdH3suCPNGc63D/RIiMy5B+I9fVBeekJxlxS/KwITbOCZQAJvaj1oxuax4PnpeOparfq
 VLmO2pmpkaLDbv6izcUtforMZQKdFA+3rDOYgXFT8PvuKt4isgExskiP+hNODse5lkKxRc5fDFI
 /j1dmbUr/PTyPqEE3+w==
X-Proofpoint-GUID: 1oTJostoSTT5uR54D5v7f-9STYvlXlmH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090020

Add the S5KJN5 image sensor enablement nodes directly to
kaanapali-mtp.dts. The sensor is controlled over the QUP I2C bus
(i2c9, QUPv3 SE9) as wired by default on the Kaanapali MTP board,
and connected to CSIPHY2 in four lane mode.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
The existing kaanapali-mtp-camera-s5kjn5 overlay is kept for the CCI
configuration. It now disables i2c9, so the sensor is controlled only
over CCI when the overlay is applied.
---
 .../boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso |  4 ++
 arch/arm64/boot/dts/qcom/kaanapali-mtp.dts         | 70 ++++++++++++++++++++++
 2 files changed, 74 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso b/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
index d0e39855e0e62ac9a7863bef122d5a595504aed4..6daad8df5b5f3800eaaccc61f9e8319092a8d6a2 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
+++ b/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
@@ -79,3 +79,7 @@ csiphy2_out_ep: endpoint {
 		remote-endpoint = <&camss_csiphy2_inep>;
 	};
 };
+
+&i2c9 {
+	status = "disabled";
+};
diff --git a/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts b/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
index c70cd39bcb75dbb7a9aa652ee4abdebec2c1991f..b57ef0fce31d51f0a5cac8d0d2e8ac85b23545ef 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
@@ -5,9 +5,12 @@
 
 /dts-v1/;
 
+#include <dt-bindings/clock/qcom,kaanapali-cambistmclkcc.h>
+#include <dt-bindings/clock/qcom,kaanapali-camcc.h>
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/linux-event-codes.h>
 #include <dt-bindings/leds/common.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "kaanapali.dtsi"
 
@@ -908,6 +911,39 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy2_in_port {
+	camss_csiphy2_inep: endpoint {
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&csiphy2_out_ep>;
+	};
+};
+
+&csiphy2 {
+	vdda-0p9-supply = <&vreg_l3d_0p8>;
+	vdda-1p2-supply = <&vreg_l1d_1p2>;
+
+	status = "okay";
+};
+
+&csiphy2_in_port {
+	csiphy2_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		clock-lanes = <0>;
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&s5kjn5_out_ep>;
+	};
+};
+
+&csiphy2_out_port {
+	csiphy2_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy2_inep>;
+	};
+};
+
 &gpu {
 	status = "okay";
 };
@@ -916,6 +952,40 @@ &gpu_zap_shader {
 	firmware-name = "qcom/kaanapali/gen80200_zap.mbn";
 };
 
+&i2c9 {
+	clock-frequency = <100000>;
+	power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+	status = "okay";
+
+	camera@10 {
+		compatible = "samsung,s5kjn5";
+		reg = <0x10>;
+
+		reset-gpios = <&tlmm 3 GPIO_ACTIVE_LOW>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&cam_mclk2_default &cam_reset2_default>;
+
+		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clock-rates = <19200000>;
+
+		vddio-supply = <&vreg_l4n_1p8>;
+		vddd-supply = <&vreg_l1m_1p0>;
+		vdda-supply = <&vreg_l4m_2p2>;
+		vddio1p2-supply = <&vreg_l2n_1p2>;
+		afvdd-supply = <&vreg_l7m_2p8>;
+
+		port {
+			s5kjn5_out_ep: endpoint {
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <1248000000>;
+				remote-endpoint = <&csiphy2_in_ep>;
+			};
+		};
+	};
+};
+
 &lpass_vamacro {
 	pinctrl-0 = <&dmic01_default>, <&dmic23_default>;
 	pinctrl-names = "default";

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-knp-camss-4d6ef8271828

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

