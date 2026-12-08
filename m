Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720617;
	b=lFhhRZMv1ydsbC8xSyDMpzMdByS8hEu2t0WYnimkRNH3A4ZjC2iDFz3N7lkQb7fhb4rK
	 nMFfIf0+lRSR9XoSyKduUPfewQ3TqQwr+Me8A+YtIvx+xjAOzckP3rAPJc9itlsTJ9BnG
	 3hohpUKp0vmDIXBvYAoq9PkpZCHd2UFNI/h8vYbgiAvyIqirJacDg5LiAZvq2T94yeGFc
	 XSSdQ7EjawQ7+InW57EdujwWt+4mtvj5u9/ncFRRfPtq/x6Bf8g+cNPi0dpn0K2WX+Uph
	 E3qmHR0ats1TKMaoOuyo8QqPDg6z8AwrSqKTwbEDm2ytV0mnCc27C7X1ac+cfpqt3Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720617;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=82USR6AUH0Py/tHHjvwYYtmdjLV/d938qUkr19+CfA0=;
	b=KAhb30xG98cGiH2dgWdR64w7t4vL79bg1iw2m//y1eN0Kgy4f93YzIGpMJJjM5DpDqDu
	 q9XbesVPRyyIbyCNetWoeUI2SPFOUA4JlJ7OY7XdFdb9tkB5su7zxokHCXSycW+osdB1B
	 Nw++8tbKbRSmQLrhuxWDCxznouWAb8Uww4+XbZ36Nymrtz4CfkUOygkkCy0S0D4HmTydw
	 nqz3TvbbghG90EQuMEGJRP3A40WRBXSPM9R8cBMbZffmySi3oSglyn5ayRfDlV/3Yj3lf
	 yxUG0pVeh+krj9fQy+g8U2QOjR2WpIELb7iKGxGJa7qSh9V7j/KavWV9mB79tyOzpQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E9O6Crye;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HKdBKp8W;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D70B2606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 09:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D70B2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E9O6Crye;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HKdBKp8W
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B85rmI92547709
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 09:03:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	82USR6AUH0Py/tHHjvwYYtmdjLV/d938qUkr19+CfA0=; b=E9O6CryegNW+LrHS
	xTM83BZMh8XJufrXTOR5gqyZEb2Pz8VHpLMnzQPYoEHmFq+5KKg3xeU1hYCbQdYp
	2FYbhDbqzRjpAZ7aX663QCl72/sh1GvhUiIwjr99orqT/nYf7itQ9e2NYmBJ4brm
	X4USiFUqKSa4GeADGGn5ZnM0qgkWhaNza6z/87mC5d7uRqfG4qqtmIUo84J0RuWT
	jI4TReKmKVJWnvOM2b3asw5R9MVNegDeZX9CnHAwp94FHC8KAaFKo6xL4tUwhJWU
	JGz45ndvSoswawCRLh3XWh+8nVTrh/XU9ZRpQuycVFZddnNsvytLpOild0hu8KPg
	xsE+Tw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3awfv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 09:03:34 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b69d1f2a18so1121011b3a.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 01:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720614; x=1797325414; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=82USR6AUH0Py/tHHjvwYYtmdjLV/d938qUkr19+CfA0=;
        b=HKdBKp8WtT9fLi57sf/XV/zKpWRklyrCgmwOFJbIc1tQPGXuVNmf1D7BQwXD7wdyGP
         2ZnUOzF+2jvHINqzaX5XBU0lNZShu/fQbgaFB26nVaEjHbTDWtfa9rpS+9jLeatHHdRC
         G9OAsYMzou3yjDLs16C3hcH4oYnme2xoxADp1AjIgceSMGbuGntgP7nO267x177z9Leg
         cJ/Bz1FS7AACeHb/W7OejKkwLrf+ixYOFHmnubRHldCkm7SRGzW2dfjCkFpTyrIA/kiU
         YEB4+Aq95RdH1XxBC2m4l2+mjolxn969QXkv1qR0MqABFbHls6J+nAjvE7Ymoc/kz1cD
         OFrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720614; x=1797325414;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=82USR6AUH0Py/tHHjvwYYtmdjLV/d938qUkr19+CfA0=;
        b=pKcDDnENvo5MabH5yHDXVEcbdRJW5vbjevfHc/KyJDp2mZrW4Nh+88Cxra4YgeZ0b2
         s+yI+5OG1tLcWbyPc9TNZ2mXe0emoE5Blpb8L8a3KHl/EczOeR6a29nus+a9vLPSfvqK
         GkdWXjzxI6Mb+YN1QAY1aEkl3oRjQg1f4uJCX3hdTCn3ywzSlnpGz5M+QDSybmbMrzi7
         TflM+voNwIQPBuepMypAY/M14ZGNjetIku+K1cv9c5AFwZctvVMJDKz7Ot4FfXNOzxWF
         L4V3WQUC1K7X0HSUfh8Q/fx3PuKDQh9/qiK1EEhgtIe4hNDWUpgrQvKAVVScKYAWtmcB
         lC3A==
X-Forwarded-Encrypted: i=1; AL+hErH1XPnhp5jz70wYCzx/eX13F3E3MrQ4eaDs0NPYYGJJ1b2qBeWdmO8zBwfxFI0GQ207rYUzCjsCKy1A@vger.kernel.org
X-Gm-Message-State: APuU4Z/N739KY3XEqeRDiSsm9I2iIBicxLVbhL5SHkyPUTnl+cvz6U5k
	0IFmqZ4ldNnuiOk1rs7ZFmVNG0lEWuBgPKTi6JPFoheyP4Q59AMoOyB9iuDq5RwnSiWB4+1wOkX
	jf+0pz/IKkNG/dO+n4tzofAyPZY8AY14sg9tz1ppcjjkOzaneS6SQ3TzeV2MeikcF
X-Gm-Gg: AZFdTZfxper6tqxdQnmrmr+ap0aHxzOk3zBj6aoFhu0hTLasgAjdnXgApsHCgs9LORN
	zg+iOstPATeTWdTR8NnqMz5WrhzUat81q7r/cYoSyF0REen8lFlirlH1nIkqIeq3ZEootANcjkR
	B7tcVN+XPl6Fuoan9dNFvt20xwnOWiGZQt1z24ui6QGhzNptxLnOfDrCeIqhvdEONDV1YYnAPCv
	L7pN9BjZQL5RIKpMLQJl2fJZdRxMeY8ykg1YgYbD8Fhjc+HlgS1QDrXnt+L/ITO/rxQwosuK/iK
	GmuOaI9BjDJUlpyqAeIMfFeOHsnrXj2r2yu4S1ta6rXek51j7bQ/0eWsWLkdhMpZ9FFmmNiE4wt
	zQmIsfhbakyZ5il+/uP5FzZQZC44+SFPOZkrd8rhf1pREcDiqfDa29oUru3e2GSJ/cZ0DOMrZvd
	sJeBzJ
X-Received: by 2002:a05:6a00:2e18:b0:8e0:647e:110d with SMTP id d2e1a72fcca58-8e39ee68cdfmr1318447b3a.17.1796720613708;
        Tue, 08 Dec 2026 01:03:33 -0800 (PST)
X-Received: by 2002:a05:6a00:2e18:b0:8e0:647e:110d with SMTP id d2e1a72fcca58-8e39ee68cdfmr1318431b3a.17.1796720613246;
        Tue, 08 Dec 2026 01:03:33 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e430b06b43sm622260b3a.41.2026.12.08.01.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:03:33 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 14:33:03 +0530
Subject: [PATCH v3 5/6] arm64: dts: qcom: glymur-crd: Add ov08x40 RGB
 sensor on CSIPHY4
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
Message-Id: <20261208-glymur_camss_dts-v3-5-29cfeb218683@oss.qualcomm.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
In-Reply-To: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Christian Cortner <ccortner@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796720581; l=2509;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=NupVAZkxU0VYmi7gKMs08WAY/5iFkxLSJKrIF9N/VgA=;
 b=ij72f2M296TETafSR01lc1pFGoQbq0cIZUXJ210g0pXGUd34mW2wjPI0KnhAJrAT2zjxWKZbZ
 /UGG6p/9l9lAiCAH/HWO+zp/brhRX5mmKKrCwzTZpBXBJQp38ROwyh7
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX8bwJ8Ng73iLt
 Sr2lSbmFdV3/Rmp1CdVS9xM8ce/1OX7dNaONLqW/DBEOp2xXmiCqHz5OxH+Tt9AC1C5H0BV6HcW
 zTjBtKCCfJHYZ9+EQWr1exUfOZBLW7lKjJf7q50SEsSbAZUNH4lSBpZBaLHgeu9BRkJSmRpA7O1
 NIOsuJQWGL4MTqCovD+BW59E67xAB5eOl5bqYNeKS6MoXY6OAzKSS3I5aJI9TQUJBUXZFOjf/6x
 m1JejYKVgX7nqYpg3WIq38OAkxKu6PW4etQOkm7hkFKbGwEQjwKIjPcnIg5ac6h2tInDfbNG2A2
 X2xZS3PYC1bq2PdxgGNFZbLLG4Weu6y5KMvDZrsqF9MHNVNznnzDMXyTGBX4ABPm2ACVEckI6DV
 kwGSweqW+aP8OoSfupnuFjYFlmRO/WTak5f50Hb9mwRZvSJm+jpv+nQtuAhmm5EKUY59AtrGcz4
 zT1GimEnqdiOcNX1AoQ==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b17c7e6 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=2OLIcDlHICjy9cVqpt0A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: UaQ0d4WaZbz_x1_tMj3BV1UDkCbA9SEP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX3GU6rfXGomCh
 2to1mb3qlgb0kJRG2Bmrtn4nujBQxx7igJrAvqfvesi5szGHLclERX5AJswUDl56VnQWK5cEZD8
 4gD1WvYycxefV5aIQtzy6GLDQ9rU+j8=
X-Proofpoint-GUID: UaQ0d4WaZbz_x1_tMj3BV1UDkCbA9SEP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

Define ov08x40 on cci1_i2c1. The RGB sensor is connected to
CSIPHY4 in four-lane mode.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 63 ++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 9df4fba130e75740e1a7ab003b4c61f29d13ee07..3a582691082f33f133372053d62a5c913a5787e4 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -4,6 +4,7 @@
  */
 
 #include <dt-bindings/input/gpio-keys.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 
 / {
@@ -407,6 +408,61 @@ vreg_pmu_pcie_1p8: ldo9 {
 	};
 };
 
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy4_inep {
+	data-lanes = <1 2 3 4>;
+};
+
+&cci1 {
+	pinctrl-0 = <&cci1_1_default>;
+	pinctrl-1 = <&cci1_1_sleep>;
+
+	status = "okay";
+};
+
+&cci1_i2c1 {
+	camera@36 {
+		compatible = "ovti,ov08x40";
+		reg = <0x36>;
+
+		reset-gpios = <&tlmm 239 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam_mclk4_default &cam_reset4_default>;
+		pinctrl-names = "default";
+
+		clocks = <&camcc CAM_CC_MCLK4_CLK>;
+		assigned-clocks = <&camcc CAM_CC_MCLK4_CLK>;
+		assigned-clock-rates = <19200000>;
+
+		avdd-supply = <&vreg_l7p>;
+		dovdd-supply = <&vreg_l4p>;
+		dvdd-supply = <&vreg_l4p>;
+
+		port {
+			ov08x40_out_ep: endpoint {
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <400000000>;
+				remote-endpoint = <&csiphy4_in_ep>;
+			};
+		};
+	};
+};
+
+&csiphy4 {
+	vdda-0p9-supply = <&vreg_l1f1>;
+	vdda-1p2-supply = <&vreg_l4f1>;
+
+	status = "okay";
+};
+
+&csiphy4_in_ep {
+	bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+	data-lanes = <1 2 3 4>;
+	remote-endpoint = <&ov08x40_out_ep>;
+};
+
 &rpmh_vregs_b_e0 {
 	vreg_bob1_e0: bob1 {
 		regulator-name = "vreg_bob1_e0";
@@ -1157,6 +1213,13 @@ wcn_sw_en: wcn-sw-en-state {
 		bias-disable;
 	};
 
+	cam_reset4_default: cam-reset4-default-state {
+		pins = "gpio239";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	wwan_reg_en: wwan-reg-en-state {
 		pins = "gpio246";
 		function = "gpio";

-- 
2.34.1

