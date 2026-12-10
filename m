Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900089;
	b=5lxfFm/N4XxTfxpuyOFnaOh0T708w4OEPLalNInWesPwFuRrGu8Ndv7mwh7y3r9LVOt9
	 7CodUDfAYt6GI4/S/knTNZhNFYy5MF5T2qbqy8S/P25NKqqYINJROBH+yyD8fWwmc6DYb
	 Du1YEuagUo8AXui8vXBgpaBmTtaTRiZcLtLA+iPEc0q6ukifwIDyEBFLcYsK5AVAtuVpQ
	 JYIyPvmtq/AQT5dEQtQoRmHtZXoQMcqJbuKJNQXoCB2vgd/rA37Fhjsk/hhU9OLuKpUfc
	 94XX1/0v8fL6yfE+iXsTYCIV8F8xXhVK+mAxXYuNg+3HN9+Nr7Z8csDVmQQyEkJVqqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900089;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mt0pQONXVukFGBTlFvNbU5R0qkogxrCVOTB+kc2gCaw=;
	b=Ooo8CAhZnCgX95Esiguhic6HSuXakHPoTQ4Lb/OrHqhGRUeoD41edif+r3nfj3KriSS+
	 RTprm+ru5EnwGRxT8c6USmk6KxOUY/GloXpq2K+VfAog6zb1TWgC5j0Gp8RiNqrznETRJ
	 nwe4XEI+vQzfU7xGMl+PzeBNlehBgJKxKsy+ItZg6bDcdAxvHJHTrdPY2lqgdTyqPyq45
	 PM/SYNXpVps+tbxBiN2KZzJOvWgg2VXBhK8+uh/E7SOJj8GF6ZFAx6H71Gu5FeakW+GuT
	 BmNcupOezfGFFh51/PyI4AknrDjzHG6+3AbeIFm5hUaAcrPZS8iHWaZck3e3CeUkUbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXiGCaKR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VYoFnrtZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D1E606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D1E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXiGCaKR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VYoFnrtZ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAR3fr2396738
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:54:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=mt0pQONXVuk
	FGBTlFvNbU5R0qkogxrCVOTB+kc2gCaw=; b=TXiGCaKRFpHbdkY36WaWefybxtH
	+D2RXiYiBRXEF6ERF+hZY0vJrcfSWNTWTHlTq084IOtdHm0VQKiNHuIQUOJcXvUB
	hn0pHFnkSN/tfT/2gff1j9Z9cQcMtT/FqcqwKIP3iJ5UgjLYv4jTI2HZ/rQdhCRv
	/X0q3oUpD+0PY0xAJ5QrVuM6CET4S+FiyaoqCeBs44nv7y19HD4P/AIO2Ez6M3du
	9XWa1lLsxITe9y24WLmZVawA0ti+sYeCkGWDrncFDdP0tABMLKcdvzWvxX/1ZB//
	JMbu9TLX7W+T2fKCrvi/ltZ4ir74oFuE5U+6y7HOn88EQOt0/rrMSdMdOVA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n9bcc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:54:47 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce17e0975abso1033462a12.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 02:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900087; x=1797504887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mt0pQONXVukFGBTlFvNbU5R0qkogxrCVOTB+kc2gCaw=;
        b=VYoFnrtZT09iGHpwfG+aagezzWiUEW+k1ZBcYqQQbmvyP24Wq2aOj3+1hl8CZqlUpZ
         yy0lMSjlXiLOE3h0pI2eET34unE+oK751ch6b+XY51tiq9FCTcrzhUWcbz6OZJ7XpMOi
         viF1uTnQjAFe+L5DHFMEFb7N2RUa+ieNMQh8Mu6SKbHoNp64Q4xeZo19rhvKKcYGWar6
         RHxgVnaSvCLt6sIayR9CylatxOW19BIKdJ4oEh6fOPa79a1uRXygfWmubh45sRcVBZgp
         M4k1amh5WTsL3d+4VmfDx6gQ63LdmXBq/sTojH8yh0wJxKGOJff8HvrCcau3LborlEnK
         BMQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900087; x=1797504887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mt0pQONXVukFGBTlFvNbU5R0qkogxrCVOTB+kc2gCaw=;
        b=GSQdLLOdQkmGycDrLbJMD3De/CHwWMJtav56RobHpkGrMYEMlc4Z8TdbUH2K9L71H2
         mQJBAZsr+QHeXHedNe/a8eFSmD44Tss9ixcQCW9WDMji/R/ULWk22hY+Aao+BsFbS5XI
         8/8yo0KbDLU571ZZQfaY1OJ9XGYrH2LQWnWyrxlawhDaBHxbrkyTYZzgGWhsT8XDnv1w
         0jxF/0Zx7Pc6rwikfi7uGUXbySGfGdFrpb9KZA9xFWEwjiaYtQVZWzjbGTNZ1vZFwtEI
         rGG8YefkwNc6rXY0ugfxDDFJAJ5X/zAUv07/Vme9Pq4FTMIOR5zI53chSPhlx3Bi1VM2
         8zQQ==
X-Forwarded-Encrypted: i=1; AL+hErEIiw0wp2gdPHdKQKOSO5cdbobmZeeHGsSmxQYxoTlxO+O9Wso4IG6u3hRQYK4RT5xp3pmpiF1ba4+1@vger.kernel.org
X-Gm-Message-State: APuU4Z84yNu8AbfrdN/+qV4MtPCroDylYZX5obYaLj9XDeIb2NrUB5Mr
	kVB/dG9oP/vPGrc/hkAd2uQ09OitvvdVdbtzz6aOxjpzKoKMmb6GQPPzBZBcNVoBQd4mrWaFLGv
	jsOhslqgdCl+tBgEhoQMpcozK96Bpz9U0KqnBADf056Y+JbSkf60cDjmbuGnfRVcw
X-Gm-Gg: AZFdTZeaUvDTk4izVlWxMwSepV0hAKZYPfIYbMsI86B4EXzkejQfw48mNBlOX0bED6+
	2kvHIH0CnANBr4zv2LtGLOWZOH5/8hw+/t2o83GJaIRp/FYHwu6/bL1YWjRW/yMQgnofcMLHmKA
	Z6FzAU2lT5tbPPqMs2pgWgPJTDt2GcoB2tutozD9vE1fyVV+OkgOxl3O/TF9PFU7EZd4jn7NvBS
	enJxfJX2R/UhGp+KxO+8UJeMEE2q6uhyvtsprD+ZLhC6yhi3XZf8Df+5VqlxWP9QvLLNelPkMyI
	tU9tRITjcMVTmulPTfWaAS1TlGWChbl/uPBmCFDkYMNoRix9Ig9850t7+z5Fvd3xTtKaeWnoUHT
	vTSx/wW+b8GC8Dpy/Xw1Bu3OdyRo++b6kySnkvp/VbH+YWf+sAaLTq7W/m8++7JLesTSeKgDbC/
	/T3VyWcecJ
X-Received: by 2002:a05:6a20:d48c:b0:41b:ac60:59a0 with SMTP id adf61e73a8af0-41c5c7a319bmr6063412637.70.1796900087186;
        Thu, 10 Dec 2026 02:54:47 -0800 (PST)
X-Received: by 2002:a05:6a20:d48c:b0:41b:ac60:59a0 with SMTP id adf61e73a8af0-41c5c7a319bmr6063375637.70.1796900086548;
        Thu, 10 Dec 2026 02:54:46 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm3334365a12.24.2026.12.10.02.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:54:46 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
To: andersson@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, mani@kernel.org, tingwei@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com, monish.chunara@oss.qualcomm.com,
        ppareek@qti.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH V3 1/3] arm64: dts: qcom: lemans-evk: Move SD card support to overlay
Date: Thu, 10 Dec 2026 16:24:26 +0530
Message-Id: <20261210105428.1539374-2-monish.chunara@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210105428.1539374-1-monish.chunara@oss.qualcomm.com>
References: <20261210105428.1539374-1-monish.chunara@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX56NQrrd0cqFl
 A9K1Ipm+d3EX1EKN8ndqLEf7SzBUHcrFrXU+f4IdV2e36z/TO0R7uqo5eB857Z8a56v4WYO/bJo
 pVXuaXlplXvc4mKZbWZvIKCWrC6hc5j3b0QD9/VS4cSxCNFlQivf1keDcxPwhB7Um+M3eYsSqF/
 OhNSmY4Est3IoVitz3O6aC8I4OkbqZS0qaC9p6+LHXW71CPhUOmzY6tDslPn9Ko3MjF7kjMajUT
 dt9NJGGdr3dluI+Cqes3VSR9EGK7duVuYf5n6wQJ2d1JtMGvsVGYppRYHPgcTTegISqCtSMkPdC
 fwq5ryUU9f2FSgwgYJB2cyAJmd11rRalmjMc77D/GYiGxVcz3bnF4G98E6/maJNdWUOzninV5ig
 jPm+YIeaKya3T1yM3UR1vQ9EhUVDLTLfbVCwwquqhvllo+93m81WCZrhzsXua+H3YyX5uuyIzSb
 QHYJUxPXIkQD/VLTlkg==
X-Proofpoint-ORIG-GUID: ho2lGJpHwp2E_C4AYQ2ajolDzdt3Lkze
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXwhW3XyyQ/QFm
 VsZMF70FANrj8hx9XN13fhP5Qlbi2FIUmcfd/DpTC1ez2sfkk/8uxoDUkG5C5PZDnVuyPp2qSSa
 kau67weygQNQQa4VkkgirQRolQwg6Dg=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1a84f7 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=nblfyQX-hUCxYkD8Lz0A:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: ho2lGJpHwp2E_C4AYQ2ajolDzdt3Lkze
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

The lemans EVK board supports either eMMC or SD-card, but only one can
be active at a time.

Move the SDHC node for SD card into a dedicated device tree overlay.
This decoupling allows the storage medium to be selected dynamically by
applying the appropriate overlay for either SD card or eMMC support.

Also add the overlay to dtb-y so that the standalone .dtbo is installed
via dtbs_install, allowing the bootloader to select and apply it at
runtime, in line with [1].

Link: https://lore.kernel.org/all/20260428123725.3457865-1-vudupa@qti.qualcomm.com/ [1]
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile             |  4 +++
 .../boot/dts/qcom/lemans-evk-sd-card.dtso     | 25 +++++++++++++++++++
 arch/arm64/boot/dts/qcom/lemans-evk.dts       | 16 ------------
 3 files changed, 29 insertions(+), 16 deletions(-)
 create mode 100644 arch/arm64/boot/dts/qcom/lemans-evk-sd-card.dtso

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 5b99987ec2bb..5db3e55129bc 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -73,6 +73,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-xiaomi-nezha-cn.dtb kaanapali-xiaomi-nezha-
 dtb-$(CONFIG_ARCH_QCOM)	+= kalambo-crd.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk.dtb
 
+lemans-evk-sd-card-dtbs := lemans-evk.dtb lemans-evk-sd-card.dtbo
+dtb-$(CONFIG_ARCH_QCOM) += lemans-evk-sd-card.dtb
+dtb-$(CONFIG_ARCH_QCOM) += lemans-evk-sd-card.dtbo
+
 lemans-evk-camera-csi1-imx577-dtbs	:= lemans-evk.dtb lemans-evk-camera-csi1-imx577.dtbo
 lemans-evk-camera-dtbs	:= lemans-evk.dtb lemans-evk-camera.dtbo
 
diff --git a/arch/arm64/boot/dts/qcom/lemans-evk-sd-card.dtso b/arch/arm64/boot/dts/qcom/lemans-evk-sd-card.dtso
new file mode 100644
index 000000000000..007ab6347349
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/lemans-evk-sd-card.dtso
@@ -0,0 +1,25 @@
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
+&sdhc {
+	vmmc-supply = <&vmmc_sdc>;
+	vqmmc-supply = <&vreg_sdc>;
+
+	pinctrl-0 = <&sdc_default>, <&sd_cd>;
+	pinctrl-1 = <&sdc_sleep>, <&sd_cd>;
+	pinctrl-names = "default", "sleep";
+
+	bus-width = <4>;
+	cd-gpios = <&tlmm 36 GPIO_ACTIVE_LOW>;
+	no-mmc;
+	no-sdio;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/qcom/lemans-evk.dts b/arch/arm64/boot/dts/qcom/lemans-evk.dts
index 603a3fa18994..05a6e0c27538 100644
--- a/arch/arm64/boot/dts/qcom/lemans-evk.dts
+++ b/arch/arm64/boot/dts/qcom/lemans-evk.dts
@@ -962,22 +962,6 @@ &remoteproc_gpdsp1 {
 	status = "okay";
 };
 
-&sdhc {
-	vmmc-supply = <&vmmc_sdc>;
-	vqmmc-supply = <&vreg_sdc>;
-
-	pinctrl-0 = <&sdc_default>, <&sd_cd>;
-	pinctrl-1 = <&sdc_sleep>, <&sd_cd>;
-	pinctrl-names = "default", "sleep";
-
-	bus-width = <4>;
-	cd-gpios = <&tlmm 36 GPIO_ACTIVE_LOW>;
-	no-mmc;
-	no-sdio;
-
-	status = "okay";
-};
-
 &serdes0 {
 	vdda-0p9-supply = <&vreg_l4a>;
 	vdda-1p2-supply = <&vreg_l1c>;
-- 
2.34.1

