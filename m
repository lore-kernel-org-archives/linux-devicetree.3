Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296599;
	b=Em9kUr5l+xupvtMzDfYqKCYlZFSmovTYlzMSDqhB5w2/hineTMOA4ifMuWScZzPdmbGo
	 LsTg/Vix5QfrR+kHcb33v70pxLCNko4TvnaalW/XjjY+KBZxf/1KNdeKd/eRIBdF/BSal
	 EM1dnD5XSvPru23K1dkew7we530BaoQbfszpP+1dsihdr0IyGDPTreOjStyevdy6Rm7Jm
	 b/zuEF643P2MIXDsxbmmGVKxFkRf8xAkrtKdlw1HXoXt3TFgD1oGQaXwdwJzJDb9ho966
	 N1EAR+O5rifeT7GG518wqthLxU4vObOCAAEX7jS+iH/Eq0bLFeYmFj3fb8KL4IEiR7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296599;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l1sbHBhYB82T02X7ysH37liWW1QnrimW44zJhMT3qU4=;
	b=5s6JG/CyPGP7FoXJmwfyfYyI/v/LjLLTq4L1bb59yQ97yyL4c/Ta/EkTe/QDVQZ7czj7
	 tIeaNtuhFAG26veo5gnggK1La3UjZR6i8y4R5/nC1bB30L/h6OJ64vkH0xHs3XZuhEBuo
	 ARPucUeJIDjpK8ZehY2K72cRcQmftvJqpll0d61Tr3HafttvF7EkRG72gkdhmaDa24asr
	 NEy0jqh8xgNcUDBr4lqp1wm5dQm09EzyfVhd2uIlpomU9jKVLUGN3b9ChNFY8a/G4zfPm
	 XiRt2LXHL4GYoop64R/WBp+2G/RbpWOuJfrywiC0rOTQSkjrbg0fXkppBm5CjCeKm/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Aogky38V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZJKkPuHP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A00606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 11:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5A00606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Aogky38V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZJKkPuHP
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGoXa3324521
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 11:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=l1sbHBhYB82T02X7ysH37liWW1QnrimW44z
	JhMT3qU4=; b=Aogky38V9TS0PQd9R8SRUGtB2Rr8nzgqyKpJRjpktwwXTvJOAht
	ef2JTk7Lu20rz5bGU0hYVOwMtGoe7ByK1sM/GCPLInGL6qL1rm/ce26BLPv7CDOO
	2HDhN3BhezJ2jMSiu7fLmczYgStHVmM3JQ5l4DcjIGmDT0FIzFJoJfFf3FSC+Mz5
	AQxEQ/XnzN5qDkN4jsZimJcAqxqKPXAj9pe+Q8I0wzCMDathvPI2gbFaGlthDviq
	Tm0p4SXNQX+3oknQZl7Soq07LT/S46nkQ3wtW4h/yIjx8eEoITDfCfMI/QN8/glo
	T5qyELUXXZc14HA/gJUmiJ+10PpTF3PDtig==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y79jb2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 11:16:37 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so12736170a91.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 03:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796296597; x=1796901397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l1sbHBhYB82T02X7ysH37liWW1QnrimW44zJhMT3qU4=;
        b=ZJKkPuHPqNT0hjSv7wIJ52otAj2+58aAQ2etRIswx4YCQXZIaEgKf+bu62JLCnDsXE
         TxnxZNG4Glycpj8NisrOu5EFw5OK7YKM6RhaNx4PxVFOvBbo6Ff/urm0QeONW4owxdNg
         wF+rzCMqQW5xxIZkPcyBwz+OypNGT4b84kMvnpx/0UyisaEITrw9eB32BaPd0ysweSKw
         0uHWVXc4zFgCpRFeKe7rFLY0KenrS5crWLzwS81/2EbVPQIy4vH4+OHKetJsziuKhpl0
         d9qZMqrtNuDGVHvnaboyqB2A8K+u7zpgnaYkgpkHEHpn/HR0IQ47VqXYA80JOx2kIaz1
         +evA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296597; x=1796901397;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l1sbHBhYB82T02X7ysH37liWW1QnrimW44zJhMT3qU4=;
        b=BQjQmouPFdVfGrLJDQOeE6N7hGlCKnkQrQHIO3KdouEevjK5JCmLfLvNdrlEYQ/oIq
         hNe4jey+we1belpf2rlnBVON/01/z6gUDmJ6y0SA0vvjL/SrN5nPBxBrnecc887TZcZD
         o60iQVyEOUWNPx5wpK/TEUVwuADAb9jnG5Xlt7FO4wCWnIT36vlTXIy28es1/AIQgRD1
         ciAJk3IJk4bcyUQxTh2csjV0Q9Yd4kWGlWCVA8zPWKHr9UapVXgsYa0VIWe//aB14iAi
         OGC7YAwEt8dlzQqIpjOYkrZzmVy7LbNpd+n5bXl7DdrbE1SgpoaPVZOWOhcJ43/hXRR4
         C9lw==
X-Forwarded-Encrypted: i=1; AL+hErExQkzWZ+EeR6jWfbOz3l8M+6czELkuUrIQrBhyVmBc0EVWzg4aICK4cCy0SFS/VZcIF72SmWst0HuF@vger.kernel.org
X-Gm-Message-State: APuU4Z9l5mcXjB/xwwGRiy4HmYsL7UAPtj1LecwnCWmD07JGtMGlyBhQ
	+Y91+gl+1PoUAu3cvwu0DzbYn1pVzf/6I5SQyiw6qW54c/SV4kjrLlu1mRT6e3ZofL8UGm4Q7F1
	NV0PpfNSdnbRTI2Ow5a2dzyBUChTi2EgWNXFTaIV91rgI/ZTUHtYS0Bm1nO3ysiHx
X-Gm-Gg: AZFdTZeo3k3gC23j2bf+ObPmJybUTLzZj1weVqCQZTjEyOg02U/r9aHTQDFdVhgVNNA
	/SDnBvqIbPU9eiceEJCtScfoGsTkBKK8Jx3Nd8g+aO92MZRNO0Hp4mY+kbdhGMjKzYCrbNyVfRS
	PLazk2z0ECjtPZxkEzYVXfLzLWm4vPKt2skfjC0CHSfNainz1lUV+Su5pAUJyHBMp/fQ5jNDU6E
	u3tiGjbbOv6uF08wxhrS6n9SY47FIN6yL/1oVTww/qCy9T/GWD+9KLCWfxKiyo3kq7yUQ3mJRY5
	Aa3+ZUsLlFOSu+LuJNHivUt+ZAigytLaq+iso+dY152rS++t49tOuYJJDgRxxMRr4xwlIZju1q9
	1zj9k8qzRl6ii9VFftNur9PI2lQLeqtnr1q6MxyWLhz63RxDxDQ34aK7LRPUK5Atsd3gQlIWO6r
	G4/NdE7oe9
X-Received: by 2002:a17:90b:4c12:b0:3b0:a831:5acc with SMTP id 98e67ed59e1d1-3b41c95408emr41894734a91.42.1796296596819;
        Thu, 03 Dec 2026 03:16:36 -0800 (PST)
X-Received: by 2002:a17:90b:4c12:b0:3b0:a831:5acc with SMTP id 98e67ed59e1d1-3b41c95408emr41894690a91.42.1796296596070;
        Thu, 03 Dec 2026 03:16:36 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c784e6d1sm3922223a91.5.2026.12.03.03.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:16:35 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
To: andersson@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, mani@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com, monish.chunara@oss.qualcomm.com
Subject: [PATCH] arm64: dts: qcom: lemans: Add SDHCI support for SD card via overlay
Date: Thu,  3 Dec 2026 16:46:25 +0530
Message-Id: <20261203111625.1526521-1-monish.chunara@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NCBTYWx0ZWRfX2zXuIzkSL8yw
 cUA6LKGMeR7yVZYuf9Se1IVQm9c8gXJmqwJpkRoorWKyTE3x7VhNGH/bhdcLisjY+TddCJvoAN3
 EBt28V4SoFDNuCrnyDtJSc3BU+Dls9QCoEDjMfxTyK/ErzCf7YsdIlfQp5kfZBNl0I2Jadfa6nN
 dI74z9TmderpCzV3xQwH1dQJl9VS+GLRQzUNr9my0l32w7mN0Zgw6XTUhnVSwH0Uzhn+uYsWm3y
 6YrVBanPTrvd1KXxEznDHT5nk34VOJ3F1U6z2UcoODiC/vIm6USZZyt2ClhiD4tI+2jGrwhtCrN
 6sav+SlQCZUBjGATvcf7dZTU1HNt8d9QdA2z8BpRLUZ8BUe7YpZf77dT8mIrI1zc3T5cJ4XbE9l
 iQV6HjwmuUH1xcJ6OIu582jcW8ag6cK7Sak2WHqxzkfYHtcprANY6MPjz+lUQMzsnwTXDOHcBOz
 Nq/BYeiRESmCMMg8flA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NCBTYWx0ZWRfX/2j4bi64iTJx
 UIOQUsV1FJ3kjS7r4al+INc4L3gRhwk1LOi0lBouD75bNTZ7pFoZlwOEjrkYlv/D/+VZvwByZ/M
 i0M4ttTsR8PzGBjfDRyqu7nLs70mtKQ=
X-Proofpoint-ORIG-GUID: BJApzk0P7bwTBJhaez1dvcBJbOQta_Hk
X-Proofpoint-GUID: BJApzk0P7bwTBJhaez1dvcBJbOQta_Hk
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b114f95 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Hr3stWKlhALAsxpZSMsA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030044

Enable the SDHCI controller for SD card on the LeMans Draco EVK using a
device tree overlay. Add the fixed vmmc supply, the GPIO-controlled
vqmmc supply that switches between 1.8V and 2.95V, and the card-detect
and SD mode pin configuration.

As on the LeMans EVK, the SoC has a single SDHC instance that can be
routed to either the SD card slot or eMMC, so storage support is kept in
overlays rather than the base board DT. An eMMC overlay will be added
once hardware with eMMC populated is available.

Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
This patch depends on the LeMans Draco EVK base support series:
https://lore.kernel.org/all/20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883@oss.qualcomm.com/
---
 arch/arm64/boot/dts/qcom/Makefile             |  3 +
 .../dts/qcom/lemans-draco-evk-sd-card.dtso    | 57 +++++++++++++++++++
 arch/arm64/boot/dts/qcom/lemans-draco-evk.dts |  1 +
 3 files changed, 61 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/lemans-draco-evk-sd-card.dtso

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index e34b6cd8409e..45257b32989d 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -72,6 +72,9 @@ lemans-draco-evk-el2-dtbs := lemans-draco-evk.dtb lemans-el2.dtbo
 
 dtb-$(CONFIG_ARCH_QCOM)	+= lemans-draco-evk-el2.dtb
 
+lemans-draco-evk-sd-card-dtbs := lemans-draco-evk.dtb lemans-draco-evk-sd-card.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= lemans-draco-evk-sd-card.dtb
+
 lemans-evk-camera-csi1-imx577-dtbs	:= lemans-evk.dtb lemans-evk-camera-csi1-imx577.dtbo
 lemans-evk-camera-dtbs	:= lemans-evk.dtb lemans-evk-camera.dtbo
 
diff --git a/arch/arm64/boot/dts/qcom/lemans-draco-evk-sd-card.dtso b/arch/arm64/boot/dts/qcom/lemans-draco-evk-sd-card.dtso
new file mode 100644
index 000000000000..e81bc933df31
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/lemans-draco-evk-sd-card.dtso
@@ -0,0 +1,57 @@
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
+&{/} {
+	vmmc_sdc: regulator-vmmc-sdc {
+		compatible = "regulator-fixed";
+		regulator-name = "vmmc_sdc";
+
+		regulator-min-microvolt = <2950000>;
+		regulator-max-microvolt = <2950000>;
+	};
+
+	vreg_sdc: regulator-vreg-sdc {
+		compatible = "regulator-gpio";
+
+		regulator-name = "vreg_sdc";
+		regulator-type = "voltage";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <2950000>;
+
+		gpios = <&tlmm 12 GPIO_ACTIVE_HIGH>;
+		states = <1800000 1>, <2950000 0>;
+
+		startup-delay-us = <100>;
+	};
+};
+
+&tlmm {
+	sd_cd: sd-cd-state {
+		pins = "gpio59";
+		function = "gpio";
+		bias-pull-up;
+	};
+};
+
+&sdhc {
+	vmmc-supply = <&vmmc_sdc>;
+	vqmmc-supply = <&vreg_sdc>;
+
+	pinctrl-0 = <&sdc_default>, <&sd_cd>;
+	pinctrl-1 = <&sdc_sleep>, <&sd_cd>;
+	pinctrl-names = "default", "sleep";
+
+	bus-width = <4>;
+	cd-gpios = <&tlmm 59 GPIO_ACTIVE_LOW>;
+	no-mmc;
+	no-sdio;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/qcom/lemans-draco-evk.dts b/arch/arm64/boot/dts/qcom/lemans-draco-evk.dts
index 00a0a4315bf3..14b8fdefd443 100644
--- a/arch/arm64/boot/dts/qcom/lemans-draco-evk.dts
+++ b/arch/arm64/boot/dts/qcom/lemans-draco-evk.dts
@@ -16,6 +16,7 @@ / {
 	aliases {
 		ethernet0 = &ethernet0;
 		ethernet1 = &ethernet1;
+		mmc1 = &sdhc;
 		serial1 = &uart17;
 	};
 
-- 
2.34.1

