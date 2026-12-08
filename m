Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724071;
	b=dt+ThIRjXZV05sZSlnx/TFuYyr3geootb2ZNMKM6RLtyKgeFoICSG6TUVH5wMYQSUGPJ
	 0TxizjNJCaGdXwXquKdpq/g8IdFIMZqvv1/NfxC0NHB+AWOCvffcV5gWwtsUh9Q1sQBeZ
	 v3fq56cpkil+nFkrO44Y/VUyBpxmc313wRyFL2k+EgknNdvjehiF6G/N3iw3LYGsr01Yo
	 2xDinsTAWfuHqlcpiMmw1L9L5Eyhlhc/tTZ2V81iyIO7Kn16flcbx0Z8g8YB9mDs/7B/1
	 Txz0IHf5B6RnFgYGjjZIr/y//MKq8Xr4R1VyLNHeXe7n32v9mSvqWXGPYJ2gl9+o6VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724071;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UBEfNrGx7pEwuMe6b0GVDdYIL0GVd0vPKawI4pFbT6A=;
	b=kPG1efQoUjSEy5katQxY+PjDk/grptQUFd7iEKpRpq7HWTwxbwkZbhjd5oMHEaGdEXJ0
	 u/3P0CzG57OJcmN6OtmVqkxMacR6heQuodJ1KkFGsvKkwgQf5xe2dRhECeTdggl2zm1TC
	 S1DUNK+JFtOh4/Qd83SrqqStR9CMUt5eWnE+zQY6asEjpgnqCj2wAC0wIqZZ9ztaH2lGL
	 3Cuv+z8ACejz/S0OLWAFBBWWX4Di/4i7MEeuenUrjeFvqIi1ODIIn+6vBsxmxhIYk6Lp4
	 6ZdIylYmJW8H0XAl/hyRcwfKaYcYAUDnfiPcRI4UCiCjEHlfeRJ3OrNKC/tXkic1T8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4awZaCb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i2EGevDt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E43B5606A339
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E43B5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4awZaCb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i2EGevDt
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88Gb4f135826
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 10:01:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=UBEfNrGx7pEwuMe6b0GVDd
	YIL0GVd0vPKawI4pFbT6A=; b=I4awZaCbmSYma3dgLZF+52DZDhlBXQdIDT73w6
	DDg9DYoMx0Vkyb7kOsD/yctTvla1kK6z5Gg/RJDaHPYowrxhGZ4cSXI3dZh4eQl+
	aGN1xcYysYtakoakQpZW/oJEb0/34O9IoJP0D62fGnO9Vl8c/9ND3cYFy3Dl4rkU
	WRsMdiJCxkhS2UvTZcaMmVtjwcu2NhAyIcZgR3VJ9KHbcId1FKDmxDMcSTSN42jp
	+YmBzdPxgd+IXwveFSDZtcgChwaMtRd+JiPjeWfPm1pOPag43X1UkCt8Xmkm1XJe
	Mdl2tOlvOHHC3KppEjRzEu6YDbLAXBa2fULUsEQq2Q/M9kKA==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee890cey-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 10:01:09 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-540e2737afaso1407126b6e.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 02:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796724068; x=1797328868; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UBEfNrGx7pEwuMe6b0GVDdYIL0GVd0vPKawI4pFbT6A=;
        b=i2EGevDtWegfYWAGxofB7aa7jDVIjq8l9u1xmZfv5NPSkJVNSKt6eQZOktToQaRWU8
         9U7H5KBgX4mtOO20LIFhWCXPhUCK8OnA4hGA6O/E+QgGmzL6fnMlPZYBKSxtNJzEeczI
         iKOFlxQ8oMRPLWK9JaKyUJjULFCjaIhYMISkIC5TnlWpr2GjAnqTqeBXkssT/BIMRxQd
         k3c0JCZSGqcvEM0O4vg7V8/1P5gfqLrnXsTCOW8qs20rYdvQQsdx8ix9iHJPkZnJUlUm
         KmQvq+E9SGfYqGf/LpP3oEoAi5buOlImgsIslx1JOLersrzSiX4YOxfC+cdZso2N1AqH
         PVAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724068; x=1797328868;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UBEfNrGx7pEwuMe6b0GVDdYIL0GVd0vPKawI4pFbT6A=;
        b=JnGEXXKpWPw8nZIZiGarkg4Xk0oxR54Y/UoJbkX+EDO8VJk2J1g+ZrHJklKTmwbZg8
         ew7MRxoEaMv/FhLnDxHhCM2QEywMs6UpJ/P4UKc48PWjpbvuOpPge/NXvpDOFnpmhMI2
         dMI3TzuQPMlTJY0q5wLdkhe9GmYbMkcjSmrtOQSdrr4VwOhrdVICUEzKLbTeS51/xqFj
         I/xFV3E6YyjnSyDlPM2yWOVYaawP8b5Gqd1tlPL6mI4kqk5EyG+GytxOeh1Y2vUmpzsE
         qgjj2PK+N2G5nPR8GeR3iBc5P3hYzTdIVr1pkyWrPxiMJJq3Fn+VO8QjqvoBybFpm1jJ
         JWBg==
X-Forwarded-Encrypted: i=1; AL+hErFgx86nDYKIBVw2+BHzl2LeLgPAe315R7cFrLWdVdZIx+eYh4Egk5D5XW56FPWaNvW85u7Jf12DRLWI@vger.kernel.org
X-Gm-Message-State: APuU4Z9x4+8IG5ZZiHDf9OP6fJNZGzbP8XNqdPAuKCrBpCYC74f7ErGN
	eMUS/v7vyYz2q243Fb2Zta6GGsGjIoFrEOOnyvAM4uDsa41GFExKMITE6Ac5AHfteaYrBfqWJYU
	Z1XPjr522pi3LX6WEo2Pe9y1GcZAtm0nEvp5/cEcIhqaV8VVuptBRejeszFdx49NS
X-Gm-Gg: AZFdTZfyCL+nobO8jXR5iPJTTVrbkMNQxIDr2cTq7DZ1H5BVcXzdfRVpEE/3GgPKhCi
	TBW411wYPv2RbL5pK+m7toySCgsWnlfXm4D77rQTndftT5KSU8zlRo+9G4sWGY1cNPFWO8kHZuQ
	zAWGChvUpAqvBs3mTTmmn+sHLSaDhL/y93vcf+uKuxfk1LftwZtzTbND1xSFRshqZusJMeJQYVC
	Q76ts+bqGW8k7P7EAL1LSxen1u7u+APNdRKqZLaxTIoRRS0BNP9BcptoMC90bGyU6CRD9eTNpAE
	lMVfSQsCQPQ/yVjlrY9rn5szcSeFEqWb3erDrRiuUXVwS0zSMLiZb3pxzg3JokE3U2RQg56MJO3
	JjArMak5h2tETHXZ9QskFMAc313+r3b0S5UogBN9AOsU5+O3rKAWtjeLuEZpEKP0qCSx0gv8EuM
	F6H9pd5VH07nbS8qVuqH4=
X-Received: by 2002:a05:6870:522:10b0:4aa:f47b:66c8 with SMTP id 586e51a60fabf-4e5f2e6e5c9mr8141369fac.1.1796724068214;
        Tue, 08 Dec 2026 02:01:08 -0800 (PST)
X-Received: by 2002:a05:6870:522:10b0:4aa:f47b:66c8 with SMTP id 586e51a60fabf-4e5f2e6e5c9mr8141343fac.1.1796724067716;
        Tue, 08 Dec 2026 02:01:07 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bff9c977sm10093873fac.9.2026.12.08.02.01.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:01:06 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 02:01:01 -0800
Subject: [PATCH] arm64: dts: qcom: glymur-crd: Use pcie-m2-e-connector for
 Wi-Fi/BT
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
Message-Id: <20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAFzVF2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwML3fScyvjkvOLi+JQSXeM0g+Qkk8Qkc3PDJCWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgBmBpsbbwAAAA==
X-Change-ID: 20261208-gly_cnss_dt-3f0cb4ab771b
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zijun Hu <zijun.hu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: QIn5-IUQyWxQTBM3uQgqlOiPUxDKcql6
X-Proofpoint-ORIG-GUID: QIn5-IUQyWxQTBM3uQgqlOiPUxDKcql6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX1J6uOEgUmny1
 Y20d1pZrolv8JabjwMJ0Z9mBjZa2Q97cXbEF8+Jf7igLnshqO6D0vt1U12sATriiP3mOXKP2mEo
 D0APehbnADp8dpNi8FePZiMNd444mvkcoPufvUOLpn10GVVsCN4uj6QNtPQsbRnU8I6kmUQeqvR
 P752ipRDu2G2G0td0qYd1ngzYS7IEnAz/+FBekmKLw/nHD5oL2ZrjDxm5gkTRL0PwWRDQPAP/Iy
 Sh5PpZ17Tz7vQ0cf/Qmw7LIlT6xC9ZheK96w+7MdcsWIIt6rsarkwiNUekIJTLZYxdIO2LSMSsl
 H/aHy2WjMjcnZc62N5yccPRUsKAfl71kuDaLUXsrDqHu1rhVPPR5KfEquqoDiTOpcYD0T4hzaKb
 Xne0eEtFjjSB7WDf/Vtpi5bFW0mw49iwFbhBvickqobg1MqLI/eeea+63eSkjXPoZ6olTfSsdQS
 I/Osb563qolXfV9AtQQ==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17d565 cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=NMMSokoxfB9Mjfr2vlYA:9 a=QEXdDO2ut3YA:10
 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX24TcIs1DUBF2
 PXkHzQa4wbMcb+tOSProRQOH427Wrwakgu08lAPrbLbiMR+XYt8sPba9odV92pBRBray+3PyarX
 /EgaK7NwnhMalVBq1P5CnxhKP4dbzn0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1011
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080032

Glymur CRD attaches Wi-Fi/BT via an M.2 Key E slot. Change the DT from
the fixed "qcom,wcn7850-pmu" to "pcie-m2-e-connector" to match the board
topology.

Assisted-by: Claude:claude-sonnet-5-5
Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dts         |  1 +
 arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi | 75 +++++++++++++++++++++++++
 2 files changed, 76 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dts b/arch/arm64/boot/dts/qcom/glymur-crd.dts
index 439838e8a27e..cb22a6c3e0a5 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dts
@@ -2,13 +2,14 @@
 /*
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
 /dts-v1/;
 
 #include "glymur-cob.dtsi"
 #include "glymur-crd.dtsi"
+#include "glymur-m2-wifi-bt.dtsi"
 
 / {
 	model = "Qualcomm Technologies, Inc. Glymur CRD";
 	compatible = "qcom,glymur-crd", "qcom,glymur";
 };
diff --git a/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi b/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi
new file mode 100644
index 000000000000..f1a689761993
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi
@@ -0,0 +1,75 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/*
+ * Glymur CRD and most of its derived boards attach Wi-Fi/BT through an M.2
+ * Key E slot. Switch the DT configuration from the fixed "qcom,wcn*-pmu" to
+ * the dedicated "pcie-m2-e-connector". Include this file if more types of
+ * M.2 cards may be attached.
+ */
+
+/ {
+	/delete-node/ wcn7850-pmu;
+	/delete-node/ regulator-wcn-0p95;
+
+	wifi-bt-connector {
+		compatible = "pcie-m2-e-connector";
+		vpcie3v3-supply = <&vreg_wcn_3p3>;
+		vpcie1v8-supply = <&vreg_l15b0>;
+
+		w-disable1-gpios = <&tlmm 117 GPIO_ACTIVE_LOW>;
+		w-disable2-gpios = <&tlmm 116 GPIO_ACTIVE_LOW>;
+
+		pinctrl-0 = <&wcn_wlan_bt_en>;
+		pinctrl-names = "default";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				m2_e_pcie_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&pcie4_port0_ep>;
+				};
+			};
+
+			port@3 {
+				reg = <3>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				m2_e_uart_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&uart14_ep>;
+				};
+			};
+		};
+	};
+};
+
+&pcie4_port0 {
+	/delete-node/ wifi@0;
+
+	port {
+		pcie4_port0_ep: endpoint {
+			remote-endpoint = <&m2_e_pcie_ep>;
+		};
+	};
+};
+
+&uart14 {
+	/delete-node/ bluetooth;
+
+	port {
+		uart14_ep: endpoint {
+			remote-endpoint = <&m2_e_uart_ep>;
+		};
+	};
+};

---
base-commit: 6c353dcfe604092f223c2b4f133925a1c4a9d07b
change-id: 20261208-gly_cnss_dt-3f0cb4ab771b

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

