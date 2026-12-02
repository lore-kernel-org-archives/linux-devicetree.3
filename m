Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225266;
	b=gjNL5uSQxIQu1Qm++FjvNz4vkcEvkAmpmtHR272r/BpjsWtvm6CcLWv295cq6Z/Ze7Gr
	 W7/ruCpfbWisY36dWIXj5pXaZL4YhthDtTPT9AFRUVPmgLDJhU49eZNppRuk+5rbEDVHV
	 hYMtjSRIH/3pyS3AJ+HJAwhmmV98FKA46FgDq0hD+CAdF072gurELHg+jQ23lCafO4I9l
	 C5ZlWNhwbYUkxx/piwE2SSd8j8RRAvetu4K/CYmCYtDPrcwHHOAuAxFF3zEAkRg/bHeVL
	 mRSLkftdIAdb1emOIGnoeG7W0xDqLJsuS4GLCGjqP4xVFLNcMlSFxityPy2gtZuzDfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225266;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NOIIRaoXJ88zpOpwZDG6yJSzV+XKuqIqajTf44fIUvg=;
	b=hA0i0CweWLZX9DVQQq2J6Sozyn2OmmiqfLwCsLHDGPXOyed27Yno3Dafp7Z/qzJfAVwc
	 5XusVefObayROLM+cyGHpWSCL11sYdhlHTs9NyWK1AB8lDrxCR1j0XOti0d1+zpRgpSO4
	 UV7Ld1XYPlbpjl1pxx8YRK9iJjCGgVDo495vrBYIaq/1a7m7rz/Qe5+K/3NNiZFd776XT
	 XJ2eb0Z90MVb/3zlnPnt5K5ByeuY2l2rUdhBRUDpVCQSM2iQLMg5kBM8bF4pEikrr5j6+
	 VYBw2v6vspgzq/gk1Sz83AkwcolNBI6gU158K8TqwbOP5jOABbgxzSGg34fD+sSCwAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MD2ffgRQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N9m1LlMM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDAEE606A339
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 15:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDAEE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MD2ffgRQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N9m1LlMM
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQgGo2604785
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 15:27:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NOIIRaoXJ88zpOpwZDG6yJSzV+XKuqIqajTf44fIUvg=; b=MD2ffgRQtl6Z1HEQ
	RIcLcvy/79N+A+Elt7rCZUwTZydDhOsG7THYsDoitoBq1z69eTS18rqjXbL7xqKi
	3PHx62/Zx6B1fFC4gmY4aljnh0TKi6wfF6q+drs3C32imm8T58N/H+sNUrBEr3uF
	tm10uTbicsvmYyX4lPCuU6r1COeqiMNCUinRvRsCJB4DIk9yqa88840WBmhblkus
	wNQlxUOIsNcvtcySDs80KsjTtj41gUoA5CJNPVmHHCvgJYKYgcVNt5OXZkv1cZ1l
	3RdGgSS7cA73buftC+23vsje35m1KWas6VqeGQlE/LWsWk9KD3QpfS+PtOrXp36w
	1EKTRA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56h1qx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 15:27:44 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99081ea787eso7686943241.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 07:27:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796225264; x=1796830064; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NOIIRaoXJ88zpOpwZDG6yJSzV+XKuqIqajTf44fIUvg=;
        b=N9m1LlMM4Iw3eEX1JKZzXL18QGB7Rp3NHdpb1p51yz6fqwYZ7ZAJI/u5V4iaz3HNK+
         0qAYDnAOGWkE7tZKEgNW4H5xoggcXOp3KhQIBfHdr1KszM1+sRiZG7a4bER9j1AQsNDg
         k9hSCfhcPcBgylhGYdd6bf77zGUM2xO8ZpXOSPfaIZEOF1yLfvz2R260ERYZcCtK3Hma
         Ab/3Pn5k4AiqiQMOsQOrelGPbFtuHi6J2NHLsX/Nd2m0s2xpMHzDhgkEIVIorvpYB51a
         BiV+wl+A0osk9BDld2appDvXj+TurNnZ091EDiI8v3wuKr4Y4GSkq5Xs3+KPtZ6y3c1s
         RLhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225264; x=1796830064;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NOIIRaoXJ88zpOpwZDG6yJSzV+XKuqIqajTf44fIUvg=;
        b=wcY/HxRBM6Drn6oYcOKSHEl4WGvG1J33c2TGhN890zzuxtMw2y7Fr6Z/aH7UzerA8I
         VIXNIGcn4giQyD3xueA7tmXAWYfx9JlAetYc3Hm7wwVDsSWHO8GBnsITCB4WtPs4A8oy
         0T+GGDYxACb8OB8qZDxKh993wsDrbNUQeBj+zAvRbOB1+yiZKGsnAvWljnH0gb31bh1g
         ryNPHHFDvhArrAzUjiPjUWG8W/dmtUAZ46NbYmcRa+Vm+is3hAGUQo46NqfLLpJT5May
         cVygF+q3npnXLGjqZQQLTtwquPU5GSa4GSbPh/N/g60p4nKfL1FAEu+TpN9UiKB3B/+m
         WT6A==
X-Forwarded-Encrypted: i=1; AL+hErGCzOYgPbJ8tUZIsYmE0Z6nRsdXcFUHDWEHGg00FHuP3soJQNyK7YUFg7gZrV2Ot/IEurzRUsTcOitS@vger.kernel.org
X-Gm-Message-State: APuU4Z/He3g0NCQMmX2qGcB4aSq+18DzQ+JNz5/scuCOd/FnK9njaJdR
	3KWvyhn5wReh4Ll4cT38mTEGbrlbMpVxRsy5meu+KZsRMiWadLAHf2l6z5hwYn6dOfjTsOaSH1h
	PRyMFzgE65abmU2c3h9zEAQSrzlOotcBrodg97saVCcBBW2Hnr65/2JR853ePE6Nt
X-Gm-Gg: AZFdTZcT5NwD0qBN+p8fnFhkjGCxbPPuVeRvGC52ZzW+aCvRSL5t27/0HWAQ0IvzL9A
	oRQuEEDkZ6uqIyKXtZerlr+Iu9eUkAak6wRY2hU2imcNB2DKGn/g3cBU6m84/V1YfdiFlJBRrOu
	SwI3XWHMROe41yIke+0x9lFWjFczklmOo409zbdZ5oSV5hnVc1wqVyjRTQzgwFseyzqBHVPjChp
	9j+7q3abwyhQN3I9mIIs1/tSF0RxfYmFra0JjOzpdLkQcaNU1ySBWcbn7yGTp7O9T/Gi8beADG/
	Q17Y7Q/ACqt0QHKvnIdmhlRzY6B4MhnPVS0Guu8PCPdDoH1Wpl/aqMzcbpSRHEuq8EpyxPjBq4C
	d5ru4KvsdRJlpwD6RS+ckBS29nkaj9gtqCJFnSUhiW1iRFbZHp4JPzgcRSmPNWTiKUIQS/jO+H+
	NBqO/LPLkJTProqsZYtQ7UOTFMczPymojApLd805ArWhqRfh+HxCr+daGOTx4hl4g=
X-Received: by 2002:a05:6122:8b1c:b0:5ee:4235:8a74 with SMTP id 71dfb90a1353d-5ee8afd906emr28652480e0c.22.1796225263872;
        Wed, 02 Dec 2026 07:27:43 -0800 (PST)
X-Received: by 2002:a05:6122:8b1c:b0:5ee:4235:8a74 with SMTP id 71dfb90a1353d-5ee8afd906emr28652439e0c.22.1796225263389;
        Wed, 02 Dec 2026 07:27:43 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1127158705e9.8.2026.12.02.07.27.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:27:42 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 16:27:27 +0100
Subject: [PATCH v2 6/6] arm64: dts: qcom: add devicetree for the Seca Ride
 Embedded board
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
Message-Id: <20261202-seca-base-dts-v2-6-43d1951f68e7@oss.qualcomm.com>
References: <20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com>
In-Reply-To: <20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4908;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=5sEoE/BBc2i55IHzcuI8b6s7AGoEMIRn04HgRdCDpRI=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrEDjgTzPeQ1W7c/N/OCKD6b9WhtQWUdkGmGpQC
 RPJU+nRSc2JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxA44AAKCRAFnS7L/zaE
 w79QD/9GeqgbUTjcD7my0roTdvAvo6PDOwi+tBp9FC0EXiTJ7W0UB92rhVwzDmjroavz39eTukq
 Y1zcBtnxuKeikRLDbxroieR2qL9KABZvgDqMposYU3Si/FL6Fgc3MbwXz6AaDAZougheSogE9ff
 UOXrsMKbrERMTRorJ1PAQ8xoHk0zDZxdZuj35DHzZYvRlZkcLSv/SZPO+ZwZ8UspFE5Cdpit0v+
 uxw3bmxJX92s11NNDPPh4rtJrHCJ5lRpETrRaxqqOEyuMVDotLHz2QQfv0T5DMPtSTWEwg3bUWo
 rvfueTdlmRs3xf0BpwdgzLNAx3/42Us6Xplbq+jIhqV2lnwzFGSRJtkudrXUIYqK4Nr8vOka5T+
 jqtAClty+xLtoVq0FxE/lBMcGrqK/+xha9oNc6elYEu1pl3gCBphv4RZY/DmJzzYmCZHv0+xIjq
 la2wpGRLK3wOsTh3ER4yBbjj9OuAQDi4L2fhiZOPfFrmeWfww6Tgl+wp9Yx1jlKt+IXM2ctD8bJ
 1SLXzJePgxjdkE5q1mPX1kJ8cFlpo3oMFxbWeW/789DL0da75sKcFWWSdoQ+3ttENqnQJ+v9afF
 azsQ+TLogXBI/RyYPxkgaAmGBQjZX8n+3aYgheyKaewQ5sI0bRwL8xliHBn0KyQruAZThQM1G9g
 atW17z0sjPR67wg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX9yh0FfgHkmZD
 R1R98jWLr0ANV38VitiIbnZoPYWak2WOmLYi2nmHq1+6CpL2cTl+ug91r+UqBdvhPW4PDr2zqR4
 TN/wShCQcNNxNpBsDMMMSZcgQHO48froHKppNf5Ezkck0Px2DTS/+lQjPV6OKBjYj41jNOQF5vq
 PYYKIUuTiDyVVq80ctYax8vY296G18gUS++okF0ODEHDBzgXbjnsXI3Mq4pZQ6+qGOp9MWwCgxQ
 smgFT3121o224QUb2/TNYrF7hY8SFpm/wq7XtF8J8vs2QaQ5uQy0aeOPTbPoehr0nQVXomnx3lK
 OMRwu6UBk5l7Sgg0bCe684/72kopKL0a2GCCqSelOrK9lMd2ZC0rNDj0wdyKKKg0IUiiPxuCYff
 9lvk7BJ6scqdkCdQnzN7nw31az8RNElkhE1C32kEev5j9nFYNviZxTfnHQbt9AbhSm1B0yYes27
 T3U3CltHW8L8V+aWyNw==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b1038f0 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=rAmRqnMczVX1GEZB1ScA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: uXIYBrKFZoDzkUFgHPOKlFwwF74n6Pvu
X-Proofpoint-ORIG-GUID: uXIYBrKFZoDzkUFgHPOKlFwwF74n6Pvu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX60x6ssLSISCY
 cOzV+oAH/PZeGb8Vcr3nqSn/g93uhgTItno9JjpkQA4HcRhTRuLPPTmVwmbRA7VPG/CGOT+4MhF
 75cB4dPo5oOFthBiZhzPshhp3n+QXAA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020061

Add the initial device tree for the Seca Ride Embedded board, the
non-SCMI variant of the Seca Automotive Ride board.

Enable the debug UART, UFS storage and describe the board regulators
supplied by the on-board PMICs.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile               |   1 +
 arch/arm64/boot/dts/qcom/seca-ride-embedded.dts | 150 ++++++++++++++++++++++++
 2 files changed, 151 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index d8b990daf73a8ac32682c03ba7c7777fab57d86c..d0e1dbea4298ff6c13b8c74a9fe0de6e22a8e2a0 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -416,6 +416,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-lenovo-yoga-c630.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-samsung-w737.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdx75-idp.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= seca-ride.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= seca-ride-embedded.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqm-evk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqs-evk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-iqs-evk.dtb
diff --git a/arch/arm64/boot/dts/qcom/seca-ride-embedded.dts b/arch/arm64/boot/dts/qcom/seca-ride-embedded.dts
new file mode 100644
index 0000000000000000000000000000000000000000..1033036599ae5d4dbfc69759d6e63544c70d71f2
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/seca-ride-embedded.dts
@@ -0,0 +1,150 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+
+#include <dt-bindings/gpio/gpio.h>
+
+#include "seca-embedded.dtsi"
+
+/ {
+	model = "Qualcomm Technologies, Inc. SECA RIDE";
+	compatible = "qcom,seca-ride-embedded", "qcom,seca";
+
+	aliases {
+		i2c18 = &i2c18;
+		serial0 = &uart15;
+		spi16 = &spi16;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	clocks {
+		xo_board: xo-board-clk {
+			compatible = "fixed-clock";
+			clock-frequency = <38400000>;
+			#clock-cells = <0>;
+		};
+
+		sleep_clk: sleep-clk {
+			compatible = "fixed-clock";
+			clock-frequency = <32000>;
+			#clock-cells = <0>;
+		};
+
+		bi_tcxo_div2: bi-tcxo-div2-clk {
+			compatible = "fixed-factor-clock";
+			#clock-cells = <0>;
+			clocks = <&rpmhcc RPMH_CXO_CLK>;
+			clock-mult = <1>;
+			clock-div = <2>;
+		};
+
+		bi_tcxo_ao_div2: bi-tcxo-ao-div2-clk {
+			compatible = "fixed-factor-clock";
+			#clock-cells = <0>;
+			clocks = <&rpmhcc RPMH_CXO_CLK_A>;
+			clock-mult = <1>;
+			clock-div = <2>;
+		};
+	};
+
+	/*
+	 * The boot firmware owns these PMIC rails: cmd-db offers no PMIC LDO
+	 * resources to the application processor on this platform.
+	 */
+	vreg_l1h_0p9: regulator-l1h-0p9 {
+		compatible = "regulator-fixed";
+		regulator-name = "vreg_l1h_0p9";
+		regulator-min-microvolt = <900000>;
+		regulator-max-microvolt = <900000>;
+		regulator-always-on;
+	};
+
+	vreg_l1i_0p9: regulator-l1i-0p9 {
+		compatible = "regulator-fixed";
+		regulator-name = "vreg_l1i_0p9";
+		regulator-min-microvolt = <912000>;
+		regulator-max-microvolt = <912000>;
+		regulator-always-on;
+	};
+
+	vreg_l2h_1p2: regulator-l2h-1p2 {
+		compatible = "regulator-fixed";
+		regulator-name = "vreg_l2h_1p2";
+		regulator-min-microvolt = <1200000>;
+		regulator-max-microvolt = <1200000>;
+		regulator-always-on;
+	};
+
+	vreg_l2i_1p2: regulator-l2i-1p2 {
+		compatible = "regulator-fixed";
+		regulator-name = "vreg_l2i_1p2";
+		regulator-min-microvolt = <1200000>;
+		regulator-max-microvolt = <1200000>;
+		regulator-always-on;
+	};
+
+	vreg_l3i_2p5: regulator-l3i-2p5 {
+		compatible = "regulator-fixed";
+		regulator-name = "vreg_l3i_2p5";
+		regulator-min-microvolt = <2504000>;
+		regulator-max-microvolt = <2504000>;
+		regulator-always-on;
+	};
+
+	vreg_px11_1p25: regulator-px11-1p25 {
+		compatible = "regulator-fixed";
+		regulator-name = "vreg_px11_1p25";
+		regulator-min-microvolt = <1250000>;
+		regulator-max-microvolt = <1250000>;
+		regulator-always-on;
+	};
+};
+
+&i2c18 {
+	status = "okay";
+};
+
+&qupv3_2 {
+	firmware-name = "qcom/seca/qupv3fw.elf";
+
+	status = "okay";
+};
+
+&spi16 {
+	status = "okay";
+};
+
+&tcsrcc {
+	vdda-qref-1p2-supply = <&vreg_px11_1p25>;
+	vdda-qref0-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-qref1-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-qref2-0p9-supply = <&vreg_l1h_0p9>;
+};
+
+&uart15 {
+	status = "okay";
+};
+
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 181 GPIO_ACTIVE_LOW>;
+
+	vcc-supply = <&vreg_l3i_2p5>;
+	vcc-max-microamp = <1300000>;
+	vccq-supply = <&vreg_l2i_1p2>;
+	vccq-max-microamp = <1200000>;
+
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	vdda-phy-supply = <&vreg_l1i_0p9>;
+	vdda-pll-supply = <&vreg_l2h_1p2>;
+
+	status = "okay";
+};

-- 
2.47.3

