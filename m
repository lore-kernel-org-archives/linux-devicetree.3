Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023639;
	b=vWDo04Ob7us6wzQI/5ghf6GFfOaGoUV+FHwagR3GnR0T359dWmsoNz2rpDkimY6mhnMF
	 +X8Ht3g97inqnbsU0jqLvDTPZVYHEzwI4EjfxPj/NFJHuN56igiFSYhfKQ3N5MkPpggjc
	 WJl8FI4MRB85VHXgmdn6251dNOGnvJhWBFYxv/lSO0pO9JmzAQJtXWx3P5uGCfo2YaKOA
	 qE6RahjKOrn2a5dKxfeuLfUZyVHbYUyXj/NHNsCUKY7biy4UrS0aFK+8eLjdbVgQ/7KiW
	 3tNkACA1cm1sBTZim8GdgbTKuXJHDLCHoyztxvRCHFHvumimWZUpStk+8ZD5CEKKHvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023639;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KVDVerEsRMCShyb9iRjH6GbDDatMHcjDJV0ECJdglUA=;
	b=ld9QOwsXUKIpbf/+SR+krlOtSB+T58eTjzZDox4I2Yx8qcSec1y/C7/TRu+M6d83vxzo
	 76+fy56VBjwZdYqN3llY1ppxOpa/6uWe8070eAYbtvBzicHZxvKDsREIUfw3zm2Jl1fhg
	 E+7acNTlc2WWFzOfVgEy1hTORDwrclXlKBy1eAvWtHC+LsQhZz7LisvOuuI+Kgamza5Xm
	 mMpAGUEID8+rAtSiw3g3dwdYDsiGRC9G0UuRjmxeREq42gkp80H0+GL+Uw6L76znNyDqW
	 Fkxp6hKtJKQjlYpDF1ehBXU70DJkEqIcAi2NwM0nfiuICCraIHEmNo/WgSclGQw13Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Obg2KT6N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FC916avK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33346606A68A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 11:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33346606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Obg2KT6N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FC916avK
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pHNP1864209
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 11:00:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KVDVerEsRMCShyb9iRjH6GbDDatMHcjDJV0ECJdglUA=; b=Obg2KT6Nn1Yma4go
	raBMOdag8Kxb5EF50LJwd2Im6g/ii5CaDIRL50eNbiRL/Z8TUckBWMoFiOPyw1hb
	IbET8U49Mv/IKYAoUT8d+MkY8RW90D1fBuzfjpZHtRid70tzictuXR5T7XMHNrpV
	z/HOs5gXDGINpir+gakRB4XETDmUXYYQ3Zs5L5hyNerGBxHHCbp2VB2tWHD7t0Km
	lwShbNUo8ClVCS5s3IIUPCp/z5D6SZRrisVbNaP780U4ricIsbmUjTqFwdkXiI+V
	EXhkQ/erkrU5tJh1nqQTh1043lYN2dkRS6dh/2NIdFh4hD0+IsmGwTkraeXsMy6o
	QlsSig==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bgans6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 11:00:38 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbcb19c339so1572176a91.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 03:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798023637; x=1798628437; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KVDVerEsRMCShyb9iRjH6GbDDatMHcjDJV0ECJdglUA=;
        b=FC916avK3c8wknVP16pOrXvVEueyqNoNt8GQZyGSOtiYPCVFtRhZQvw8qHRzYBScZu
         O95X4fmzVkoTMsbuAxMm3NhXi/0I3Pb2to1DGyBVgFB7JnGNI+vCYIODhduiEEUYUznJ
         d8JHt7djreI8nFx1oTP8OkBW9PGfwaKDbxAyo6qFZ2pJUFLvD58IC6UA3N+f6uxgvlh6
         nipmxOQSYeZOYgnMSZZC8S8cfG8LCCDSDEmObzYp9m0gwOVFR5Tlk8psnZyRLqkVy6mr
         V3rHI7H1rl0KwdKA5IAPrzcBgBMoTsku0JrEZwEU1HpvOUjJs/Swhulz+AsE0t+h0pRp
         30NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023637; x=1798628437;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KVDVerEsRMCShyb9iRjH6GbDDatMHcjDJV0ECJdglUA=;
        b=ONHUsvin46nYtIQiTLcUsoa+ovIBSp59Xz3UlewFqUitReSyXEn5ajdZEo9RVv7LFd
         FDsM56OJW4wsZbOopuInSOMcaKIErD78QO/f2QUtV/LE0Tl4TIxx6bZlXS/+fn3TQ2gU
         hVLETp73skzPmwfnYRtxryhp8XTQvtUiJrFdFbC7/14oGzOPciJz6UDWc+SEZE0ZG6cl
         bHLoSzWOxgXd69iA3hzY2KzmBjBH1AV6iHfphDLX8ddYammeK+sqtZ7Gq7nr/32ZloNZ
         h0Wz4J56hMCO7i4PdgOgFAu6GKHezVZXfFFBMrRosKzS5siaMSq3E1uhdq9YSu5eJYvF
         KMwA==
X-Forwarded-Encrypted: i=1; AL+hErG/afO8k9skcuD/t2i9oacBeyt/muxrbr6Nr/pNvGkWQjg/WCFVgliFAk17qF4GJnQRSbAxLFFWYYgM@vger.kernel.org
X-Gm-Message-State: AB4q+uHT9vKtVV8QcgdeZDjtyOlAkeTRkqK5CFYrb/m5BFkH39eQyUcN
	mmVwOvNTcP11mQUEcyaz1rCBg9vhqqgEKbMuv45+BH5q0p9EECCfmT7yFaw/bV/aUUSDT5/bYmD
	3urACgVTWKe+swsGifYG+9P4PN9Wu2WSUf6DOzBV60veisZDG98UoP71CQJp4IaFD
X-Gm-Gg: AZFdTZfvxo/DfRGuANH8+1CIRgT4Iy87o2UVh/UPek10ZgvB9+tf+LPzjA+nHZYqr0u
	UFAZvuYYAeLpClD7GGV1DLRAG2lmWhFD5x5UXY3brnITHlS0Evsl3VUOyoDDG3QU2qTuROrQKry
	cqhdhYfuObip5eiJW9j8WO/Vro4bTy7wtHVwuV/7wRtLxr4cq28i01iLNoOhyLJJRImpojLDxUr
	5WQVlxfsa4HaFZXNwoAV3uQxWY5Nobr7djx20IxPtBz16EK4PqhKweRVDROgMway5HyVLxKnxvE
	YrwAp4y7fDEDDshdTj84HfItQF/1zPi7K2Dm+kkIIjqnQpx+6AWlxr9S9Klxtnf3Dq0vYONUsok
	HJAhbbXZ7cYqb+Qk6+6gzQD8sp57J9ij+IKEvMLuqv9NRCqRZGHBv2LNCXUdyCUUSUWKxFESPuJ
	z4rA4Lv42sR9gpQgE=
X-Received: by 2002:a17:90b:1847:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3bbbb8e08bdmr4420615a91.55.1798023634490;
        Wed, 23 Dec 2026 03:00:34 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3bbbb8e08bdmr4420544a91.55.1798023633736;
        Wed, 23 Dec 2026 03:00:33 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm3296897a91.1.2026.12.23.03.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:00:33 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:30:05 +0530
Subject: [PATCH v2 3/3] arm64: dts: qcom:
 monaco-arduino-monza-camera-imx577: Add DT overlay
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
Message-Id: <20261223-monza_sensor-v2-3-b1abc59269db@oss.qualcomm.com>
References: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
In-Reply-To: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023605; l=3758;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=27ouODUoPKgnCna07k6yZjmWSyMJ74QBwIbppQFhNVE=;
 b=46QJEgduSy1sNx5RfMdHza02wuKdYiSzvzzaSVprAbYpSLrDQmCWHMPAzrquWTYOCvhgXVecc
 CUAQSShbz1iBBp1BK4U1XKLNEStizGWYnTwv6+4N0m7r3YpBqKFjSOp
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-ORIG-GUID: d2WXNA5_bqoRJC0zpqqUX9Z8lHy1MnZf
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2ba9d6 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=nFBmfCUKH4FirDOTGbYA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: d2WXNA5_bqoRJC0zpqqUX9Z8lHy1MnZf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX9vPDOOaCxgKO
 zFhk37ia8l19HbW8N0SyMOyn0iPAbwtb5UqV3/hByQsIb1vxu5AhbPx9XbVtBq1UcPoToM65ZLA
 LIoc5y6JUOXYEdccA7AmKDtKcRvI3y4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX1PD4Xh+6zX4V
 Xgm+85XybbcYWgM3ccyEbaOTV1eUMzWSEQoTTehTQbORIPRmShJmq/al2aFVsW7yGzsXnCTLMVs
 tcmQjXcWsltsDB1EhmJFmHVVL+jvJyYKQEBmaNyZYu+wQ5LLcXjdZY9XwufRv6LyF7AiuM4UFy6
 kx1gK7sJA1hEx7W4LoGME5ZhfS5n2hW29OPHyYJc4TiY4dcoBbyunO8kEnIaVx2NKzK+3goDFr9
 QQge1DXwOc9e/oQ+OVNFlK8SWqDvkGUrPiKk4SUbEATcehqGn7iz244jLjvPK8nCsPqca2FOvmU
 UdmZLhi9/ZiaPW+EzRE/uOs5cwWwENFEMRaHwbrNxmvxKqyqzEXAn+ygdcYvkHHO1n776NzjBKb
 HErR8BFv5QLJgDf6iXD4aZYLahyUT6HCMqAlWdIJFPqw3YtLhwCAcGmmGja17B7mWcbiMlGLmOc
 IfJ8TRDn8rdAYjdp2RQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230041

Monaco Arduino Monza board does not include a camera sensor in its
default hardware configuration. Introducing a device tree overlay
to support optional integration of the IMX577 sensor via CSIPHY0.

The IMX577 module provides the sensor clock from its on-board oscillator.

Co-developed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../qcom/monaco-arduino-monza-camera-imx577.dtso   | 71 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +-
 3 files changed, 75 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615ea764d10ce2682d58c810a9cda087..0ddf349fbdaf8f2edef9455d84cdec597084baa9 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -94,6 +94,9 @@ dtb-$(CONFIG_ARCH_QCOM)	+= milos-fairphone-fp6.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= milos-nothing-asteroids.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza.dtb
 
+monaco-arduino-monza-camera-imx577-dtbs	:= monaco-arduino-monza.dtb monaco-arduino-monza-camera-imx577.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza-camera-imx577.dtb
+
 monaco-arduino-monza-el2-dtbs	:= monaco-arduino-monza.dtb monaco-el2.dtbo
 
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza-el2.dtb
diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso
new file mode 100644
index 0000000000000000000000000000000000000000..dee2f4d8cb5876b677fac0ca641704ba90d2ee9e
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso
@@ -0,0 +1,71 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/gpio/gpio.h>
+
+&camss {
+	vdda-phy-supply = <&vreg_l4a>;
+	vdda-pll-supply = <&vreg_l5a>;
+
+	status = "okay";
+
+	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		port@0 {
+			reg = <0>;
+
+			csiphy0_ep: endpoint {
+				data-lanes = <0 1 2 3>;
+				remote-endpoint = <&imx577_ep0>;
+			};
+		};
+	};
+};
+
+&cci0 {
+	status = "okay";
+};
+
+&cci0_i2c0 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	camera@1a {
+		compatible = "sony,imx577";
+		reg = <0x1a>;
+
+		reset-gpios = <&tlmm 64 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam0_reset_default>;
+		pinctrl-names = "default";
+
+		clocks = <&cam_clk>;
+
+		/*
+		 * The IMX577 module derives its supply rails from the connector's
+		 * 3.3 V input using on-board regulators, so the sensor supplies
+		 * are not controlled by the SoC.
+		 */
+		port {
+			imx577_ep0: endpoint {
+				link-frequencies = /bits/ 64 <600000000>;
+				data-lanes = <1 2 3 4>;
+				remote-endpoint = <&csiphy0_ep>;
+			};
+		};
+	};
+};
+
+&clocks {
+	cam_clk: cam-clk {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <24000000>;
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c72e46af1e0ba4a249a77e6490311..95f467a333b793c2903bd641cfd57efb5e24bb0f 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -29,7 +29,7 @@ / {
 	#address-cells = <2>;
 	#size-cells = <2>;
 
-	clocks {
+	clocks: clocks {
 		xo_board_clk: xo-board-clk {
 			compatible = "fixed-clock";
 			#clock-cells = <0>;

-- 
2.34.1

