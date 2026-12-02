Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205739;
	b=00CTs+Wlxo9bGNvXC0B0WsyXbizgNUruescQ1EBkruMO8FAHc99VKWu+B/+TIc1/Btlt
	 lTtAjLxT/fl51OvWFBf/DeJbRbYLgzLTPy1JcedoOBcQUILis0KifYYo/JlLROoLzb8p6
	 TYq5c+AFNLXjA2dXmwKYdRs3ZUeoW1jZ5LW86cJVGRgn0hZwhBL/3VPZsyaBzjczsJlv8
	 lgTjiSoNcbMDxuugM6RBfkftJ9XWCdkrdtdYgKu32CGKoEA0/KorfwocGswEmaQuoIlJf
	 93uKH/ZxBVVZ602+DXWIRsSszJseDP6yJ8p6kPtqMsmDFHefWhFjUy/kWOgN+Kw9Qeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pcq/kMJROlh9gJT2mT/rWA+q5uT3WgcffAd4N8JnEOU=;
	b=L6/0AOOqGhYuXHc/DtCIpbgSE8MMkMaSXtHb1AwKgkYFce+J5m4Jv9f4ORk6ljrjmqaL
	 w1074FwVESu5+FdlURRikfUpF6+uqaiCcSk2gtppMYNyKLK1XjZ5KyXFEUdRIjK+C6G6/
	 dH3xApDFyUwlMFn46EY1NI3jfApfMOeWwy+DBRmJY81K3bzY2PgEUE30w4mKb39DLPZkx
	 L9eaE9TeRsIdVF4AzHdCsPFFJKYHbHkkaWfxLM8dJCoiQFO6hZN1b9Xdps/DZITbf/z9R
	 nrzKSa+wGdZE2U0pkF0qgmzYtgghWe5PkuVUkjL1zi7yCiQSK29iShjHdXIEFpjU0AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTxSPn79;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BUZtSVuh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 899C7606A6A7
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 899C7606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTxSPn79;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BUZtSVuh
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p3GH854650
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 10:02:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pcq/kMJROlh9gJT2mT/rWA+q5uT3WgcffAd4N8JnEOU=; b=YTxSPn79CArjX/9e
	RnGjB5qiMLVkkgsFfDxrww5GeLGczu7D/G8w7SZs39CZKcizizCmEhShrivB1Dae
	nYVGRu4ogXTxsvx8J2Sot5vg1cGagAeCDiDZVGqURGnRZycsZLOd12hoqXRyRvYk
	2FV1a9DTowGSkKHc9udLQiJoMpEVyoxP1pJrRRBijukZuFnxDeAaYYrGLheNWHk7
	7jfYTtQClyZ3eBqL2EsP1fCW7kIjhIAfnxzizGflXkJ+b+09k3SxR0/M3+3nZws6
	ccW1+yew+ZJNNSmZ8j9lD/n/iHVg7wfEWTL2aYTWnPxc8B2RaSCCxSTaZNFOR6vX
	9wQPKQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyb23n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:02:18 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92106c98714so241403136d6.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205738; x=1796810538; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pcq/kMJROlh9gJT2mT/rWA+q5uT3WgcffAd4N8JnEOU=;
        b=BUZtSVuh+V0Cy3F4sIn1c2XtQM3HZH0qxqNeD+NH1oKAgZ+oK9bhhZnvAC1V6/6ZeZ
         ppXf+krkWGSBmFAW6LdLIijQqYM5FHILQu6fha1jBOFoQazvIBoFrIWwaIztVCl5taH2
         SZmiZOu5SWqweqa/VYnlU1aV+A9kPGghISIphwrQrudWigMGmEzZj2Gw/HeYXdYDtp3N
         yC79Mh6nzZ8YsBvcYD0MlF34vJcgVyGRqHGDruIywJOYhnisn6gqJszQPhZrR1ZtyLdG
         ecp8nuGvr44Omy98DWzASjFUtMoBmXJiQFhMu1t/Rj8+5/Rphgs36oTJHphz8UAQ95cM
         Znzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205738; x=1796810538;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pcq/kMJROlh9gJT2mT/rWA+q5uT3WgcffAd4N8JnEOU=;
        b=ZPsALDOezQKwsAQSUkSPAWOF5m0cndevU9EpBfGTrbUCWfzCfQWJEDFcSlV3jlrWb/
         X2VBNfp//f44tw60671zWD2zPdd1MylNOgqmKPKFKZmtiMo5rx8v4uXVn5e2Ldwcp+tB
         uTOejT0n9B5W6GLHHFyeQOryR0BwHhfIVofHOVzS+k2MKIOcL/mMjB3VvBts9r9a9aVY
         JB3TD67+pwM7JD867XcQP+nGc3wkSBfrRzBJTeUSx/RjoMknIfbJq6dURZgiojn8BNKd
         4Lgro2yNxshf8+2J6f8MbOvoKTxiwhhyMsuz03cPTQksrwhqPDoXrsvuo/g9jUJhQzRn
         y2dA==
X-Forwarded-Encrypted: i=1; AL+hErF8i+Q/1EIPuNTPDc21YQKK6p7Ew9V8eFizd2SVxMZfBhytudmJ9oLVicwh5YA4EKjxfhh/pfys1fGL@vger.kernel.org
X-Gm-Message-State: APuU4Z+5RbwXOrfMfmgMaBVZClMPSXfXmiNwSGbRNDTd1aEKfyuSDaJX
	PXIcZ1SHQLzn19bUEGMC5TmU/LEZ24zgamScPFOs41f/XJhUUj6dB/DeeEM+3dHamb5MUQKq12x
	+TtCTTXy639r0uifNAF5mDQU48yzS5L0/k2EZxqGlHOXyyrTXDIF+Rg0fdRJM78yd
X-Gm-Gg: AZFdTZcWEdVCJ4M8/fIojqWwTFT1hFmMyv53Ms+En73z35tDBs5C1CexLk0F1qa1EBl
	Os2rsTcym//7C5G4rYVPsCEKFG4g1kv0SCaVg6UEiGvnoE/DmCe7EOcPkzRqF1EUuGY3yMshM7A
	i7QuV6PwW14Mv/jkgQRpZLeTdvsCFxIH+T0LM/q1jOnaZ8Z/g9e2M+7ZdGvfEaF+6k2nVOM0GRN
	M9AHX1OmMwkLRMNPNVjIiHfN1kf7YejFaTH46GACpvM8IagXLaJzqRApMh5J7VHi0MWAj1ajxvI
	4SSg20k47VuMOnFLUDaM9nVn9mM7i056Va998e5JEnaKaM8UPNiPzkUIOS+/TOeUwtI7ZQF1AEl
	ShUL+2gXDTnfahcdbojKwaDpSRTZRthyczTfL+eTXoSIg/4voSuxrgA7kO3YJe2ENTmoRDKXau9
	40JE7kdKTz3NWvDcVPa5JJPsyuvMScEb6C4BXU1oz3ig==
X-Received: by 2002:a05:6214:1c0c:b0:921:21c4:1d53 with SMTP id 6a1803df08f44-92134b9cd13mr768868256d6.50.1796205737429;
        Wed, 02 Dec 2026 02:02:17 -0800 (PST)
X-Received: by 2002:a05:6214:1c0c:b0:921:21c4:1d53 with SMTP id 6a1803df08f44-92134b9cd13mr768867566d6.50.1796205736878;
        Wed, 02 Dec 2026 02:02:16 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:16 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:49 +0800
Subject: [PATCH v8 17/23] arm64: dts: qcom: sm8750-mtp: Enable S5KJN1
 camera sensor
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-17-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=2630;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=ydDbbVc2OcV3d79MHnzt/4TrRY/6XS54que98UReiFM=;
 b=4uPs46QF9+8W4LsmOIrRmQoCYM9uy1JifIBh+o2/I3lkGVaA+xPh2ItRNHB/xjgtwy9PEiDyS
 rSrUcl1UXANBMzlB62LsMhZC62RuxVsd0r7MqmG/858FXUnvAXNr3TQ
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fecaa cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=2P3Xd4wR9g5NvcxdGpwA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXxzopSzXrI1Ch
 q+I8TQPYeKxA9ILvzh9DnGkA7xj0Q4dEC8jW5IicpSVFiDS2aT6qGQiCq5N7IoN1qx+MgHWzqpg
 hcI2yg0qJohAfuXtU2b4k6LT30UlKNA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX0Ch+fL75Jk53
 gjZddk6BL/gAXpdM6Ck1V5dZCQT2x4xE+YMm45l2Yh/Qmc0Cyn97V0aRgip/UYdv684+kIB3sFX
 TdwEWaEw+/4Wvi8dsAT1XDbD5ASWLdo9RxbLRVi3zcG5pLDtdgtvKPFbLajQ/O09VIaEZVwJuN3
 OVzFpkDeJlxv8xScPculYoyDc1nxBu7Ze/fToN/uSbz7HmVB2ua3uGb55jKhfzan9UpNutKG6q9
 rX9fOtFQ7hHbk4cQ3KjoKlnx5y/LXSXkMSoFeI4+1HKqN298vH3UJN2B6Ifb5GyGAYzk0DqFw/a
 as/j4pinRANrmbqDPLJoa0eOk+bNvj4DQCdtmG3fWIhzb+PzHiCp8oYKDJK+6/qTfJzUGzsJpdX
 xMMj6eyE/DWhcZGiRcP0IYv4cderDtKqr3l5ILLiEIMxXCXeby7dw4HEUl7jyqsHw6W64oR5QJD
 6humB0vrlQ+WxiAFXVQ==
X-Proofpoint-ORIG-GUID: Uk2Z5d-cV6LXJa8KHOoXKYLe-EO0Ne2p
X-Proofpoint-GUID: Uk2Z5d-cV6LXJa8KHOoXKYLe-EO0Ne2p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

Enable CAMSS, CCI1 and CSIPHY3 on the SM8750 MTP board. The S5KJN1
camera sensor is connected to CCI1 I2C bus 0, uses MCLK3 at 24 MHz and
connects to CSIPHY3 over a 4-lane D-PHY link.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750-mtp.dts | 71 +++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750-mtp.dts b/arch/arm64/boot/dts/qcom/sm8750-mtp.dts
index 64bc1cec612efaef39ae1f567cc92fae12217233..9934c6510eb217417663600fe1862ba755b0800a 100644
--- a/arch/arm64/boot/dts/qcom/sm8750-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/sm8750-mtp.dts
@@ -7,6 +7,7 @@
 
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/leds/common.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8750.dtsi"
 #include "pm8010.dtsi"
@@ -935,6 +936,69 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy3_in_port {
+	camss_csiphy3_in_ep: endpoint {
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&csiphy3_out_ep>;
+	};
+};
+
+&cci1 {
+	status = "okay";
+};
+
+&cci1_i2c0 {
+	camera@56 {
+		compatible = "samsung,s5kjn1";
+		reg = <0x56>;
+
+		reset-gpios = <&tlmm 109 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam_mclk3_default &cam3_reset_default>;
+		pinctrl-names = "default";
+
+		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
+		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
+		assigned-clock-rates = <24000000>;
+
+		vdda-supply = <&vreg_l4m_2p8>;
+		vddd-supply = <&vreg_l2m_1p056>;
+		vddio-supply = <&vreg_l5m_1p8>;
+
+		port {
+			s5kjn1_out_ep: endpoint {
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <700000000>;
+				remote-endpoint = <&csiphy3_in_ep>;
+			};
+		};
+	};
+};
+
+&csiphy3 {
+	vdda-0p9-supply = <&vreg_l1f_0p88>;
+	vdda-1p2-supply = <&vreg_l3g_1p2>;
+
+	status = "okay";
+};
+
+&csiphy3_in_port {
+	csiphy3_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&s5kjn1_out_ep>;
+	};
+};
+
+&csiphy3_out_port {
+	csiphy3_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy3_in_ep>;
+	};
+};
+
 &gpu {
 	status = "okay";
 };
@@ -1327,6 +1391,13 @@ sw-ctrl-pins {
 		};
 	};
 
+	cam3_reset_default: cam3-reset-default-state {
+		pins = "gpio109";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	sdc2_card_det_n: sd-card-det-n-state {
 		pins = "gpio55";
 		function = "gpio";

-- 
2.34.1

