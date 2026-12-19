Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655130;
	b=ntL/A4b9BPSNFOlUoT72R9HSmYYq0VAWjg19iAOJWeHPb4DMQx93+W6TQ0uUiv6sB18D
	 Ytx+b1ihb7a0LmtNHzOCL+AMkg6+QCEAidAiXQzpXQpeSK82ALBtXCB5RZt7bfb1eV8+E
	 WZ01/rQ+/fgWshS85hCYpWaN7xjKwm4m1atfFdJyUGbQKWdVTMstxZ5MH1Wo1VEHr9isG
	 P5Ua7/ILmTr5bdpOpuWHYMMIq9qtJtG8jhXfXMVc7HukhwpfYCt+vfA7tbrswm8Kjemw7
	 7zWymUZgbDE+ZiKvR+lhzKJIcGXblRZgojwUDgXLNO/R75kphM2I4NtVGg0aMrhhzsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655130;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rMFo64sM89dU4F266oeUciYOYeD+yQPaNaH86H0gLRE=;
	b=T4BtdwwU35jKwBCEHYPS9aNSSLmwvK/f+HSFm9yVazv72dmSoHbpuNjnQipyzzaToxdM
	 y9tY9JkkjqvkkwoxmUN+JM/o1EJBzSFyLB8jQAhgegwbF0Ic/Q3UcKXYog6ON+0ogDsMC
	 6EejKb5US6muVpfM5AFe0dDr31AO+HY58h9Na2rclPYMCslDbzocxYeHt8KEAv1qDb5nn
	 O66shE1MZ6QCZ2HIJw7bOxUUCycCCRG3mWTEV1yLDjJUKxPiWSXi96EEPhlkkLjjbg0ud
	 SkcQxqL+cmZHB6QydUJXzXjE8SdPHibXSneF7RzY8WsaKMk1Et+HWimgl6sXohcOWhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k6KAiAAa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ag+CKdu8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863E8606A337
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 863E8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k6KAiAAa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ag+CKdu8
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2pllP1076748
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:38:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rMFo64sM89dU4F266oeUciYOYeD+yQPaNaH86H0gLRE=; b=k6KAiAAavwxRSXdg
	p33XkBMPVHHQvD0vZPA53O7LTwNQevSzKpp0mRjK238lMH+bw09/8WEsxWJ/JQjd
	Gza1NmzTgMCjvqq7CIKoG39MbwrHHlJl2rKDseKFxUqhk0CZlMk4wQqobvziYuKi
	hutmw1bG12Pi80YZVjEWlAU4cqG3MTlLpXHqNJJ4ywhENB8x2VmBXvcvK7pYEGWL
	ylVoBYikOTcShYRMlbwiwn1WY47EhRpXXnP43KJ4mLORG6ycKZX1I619Sz4UImrG
	UB1qKf5XEwA7Jz4ec27UxZpnfom10HP6P6knBROSsuTXclhcff5F3XoxdlbqAYIw
	89Hv6A==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgyg6xh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:38:48 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so3502838eec.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655127; x=1798259927; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rMFo64sM89dU4F266oeUciYOYeD+yQPaNaH86H0gLRE=;
        b=ag+CKdu8SjeOn9ZUSZzC8iTpuC/WOqWSc97z5fl0kJlt84CcWdct6wyg9Wv1FPrTEj
         J2K4v63aLVFN4mV4GWvH1sbeN7fcC0/+OaEy+yBzPDOp7FKhWIXkS+OoDU6uZachsyQi
         E2WUfudfyz9MwQNah7c9NSH9h54gNlX40UbVnuxLoFQLfyve6QKG/lIor4PmapxeHwWG
         baE4hkin20gnxnp71p9rQ845sgb5/vgs2YSy/VliXil9E0RUYOTgBaxcpkuTctfkcoRl
         ndF3bs3HZam/V2AEfS3+TWoKMQu0JZxN5j1IxF5c2DapcIEtJTCGerXWgwExdS3BhhYa
         tCVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655127; x=1798259927;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rMFo64sM89dU4F266oeUciYOYeD+yQPaNaH86H0gLRE=;
        b=OYZH3+xO8sZB7fTDJrteahRGToysUuoZpLQ3BoMjm3pRdHmqucjSxIcKXnNBp1ds7s
         jr34ZMJoig/Ill1jwzTS+8tH5xfQS8sSSz9G+tO7HfbFUt2O/X+pPVT5ZR/wrjrq/OVp
         9OaoiAzI1Fvl9/m3KeZzMLqL4W2mta24sqBeB8zkRUIGCqhBW15P9oIOpibkleRZ2eBa
         j/vSTxz8SaC1I7DOiNrVXzl3HUbuI+6BTv7QBMx85qQu+dch8FYN807K3d+PxpWdpoWY
         vZG31ON5AruEtwHVxeQHsqSEnYMhVZ/o0uZtIC393wVnDkwOyDkz6DRAHGW2o9oR5Qjp
         IWOg==
X-Forwarded-Encrypted: i=1; AL+hErGI4zXClNuH9G6DMGv4aANbqezUgCki+12ybkDJWHj2Fea4Ee1okWr9C9+sl6vf0LYd/XJsJm4dpsyk@vger.kernel.org
X-Gm-Message-State: AB4q+uFZRMVaGISRm67SqJmFoLZWsT7x5HBeRSCjXxOpgRPu/1uvyFAN
	1GtW12qXVoYs+FLRDdhIkIs3LzOoAzFwffG0iZ+62vMTpZh1N2lvsoR/8DBfYWNl+eLQi8Ahts7
	J1UZcUhIchVNFLoM5LRj/0Mcc0yiRRQkijv9/IbF+P/94YDxi7kPtVYqxGK0YvWxP
X-Gm-Gg: AZFdTZcrXt39+LSei/1r5MEJv5vKS2ay0T94LzATbl1bkL+WTFbwj8VP72jxFADwOyY
	lJLPnzsIUHAuMBP3C2IEbx10wAnwV0jPUwfW9CzwhyY0URESJKFOOMik66a0VECgXAxt+E8My8h
	sywASk+b75wl7IQ9aRuDH0lHOC6LgxddXDi1uyzSX+XB3Qr7WykQrkC4eHM1oH8Juj1+DT9p9zL
	Q75Mqh3+oWfIZzNT0lvYybFPPrHeL0c0Mhe4ANlHr14HySbeE0bYSx7yfIn2sBGUybvD0WgqGw8
	SBgBpZp46QAghKhhiQaZ2+34CtLXluQmZcOqxbdwrMxfVB1WMVn6C5z3NxW2bNgDXKmZhRIN68n
	EnhBXxxGF2YUOP3qPsBiMueuMLQz2D6BdgY5NXBLwJvGbpNM72E+ncdA26i2x+qkGVRPrDFZnNU
	D8NnUHCMqp/4skU2E885kpngHeLf1ZvsPQOQQAfG/IRs83gIp/JrPps5sTlN7Q4vCPpS+GDfhtO
	SYBwRUkaiGwuHGu
X-Received: by 2002:a05:7300:80ce:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38a9cd890c6mr608367eec.4.1797655127206;
        Fri, 18 Dec 2026 20:38:47 -0800 (PST)
X-Received: by 2002:a05:7300:80ce:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38a9cd890c6mr608340eec.4.1797655126720;
        Fri, 18 Dec 2026 20:38:46 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.38.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:38:46 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:14 +0530
Subject: [PATCH v10 04/12] arm64: dts: qcom: ipq5210: Introduce RDP504 NAND
 variant DT file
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
Message-Id: <20261219-08-dts-v10-4-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX4IDif6Y6p5eD
 f+NjxYxGcIRF3bhPvHNibUnFE+AdaEYPTsbZB5ZTsDH+7ghrnw69vPt0guvkRuHHxcrvx/Ip2RC
 IhoSodKI0sJCkZGfFz/pue7XpkHYY9s=
X-Proofpoint-GUID: XRtvqNSfPFLZnK4HjkKbY6j1UE3QvE6g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX/GfKxpah4zfp
 1vwT1kxAkdSJRiY1q2G5nWgQJZjqtvbbelztsqy1PoRp4khCfKcVUnfRmusVbCCNIlkHfU5x5SG
 utrMYoDkWcngGlJ03/P3+shqLIq9JVDOhHSB5T9DQvWEJa/tfmVG0itx2iINYvCb1BOr6v3cZo3
 cg6SvhfqGujqwiWP7xOF366OBTSLVj1NgxcU/ZTMyckD+1Am9eYIE8K8rb194nCTcMbKMgOTRUM
 kregFoJdArYTT7u7nTbMRJCOxFMohYCmus5bO5R8DNSAgHf8ZlkImyQmpsnz2HVatSreOd1lVkZ
 OyMtAun4IvT9tnofCRPp/Mv+z1ctRJrh4VpxnN3njUCPTcplQmGUMFG3zkEJ19xmXpZsqhp58DI
 a27M5OGc5xZFYZq22p4qCi8Xkp2ctO6OwvB3tiLKSxBzwTMZvEPiwvdPqHcrOwkCOfN2wU1y9wT
 Gf+8/5n3varCqFUpHeA==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b260a58 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=vH_i_heqKRWij10IjioA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: XRtvqNSfPFLZnK4HjkKbY6j1UE3QvE6g
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190018

Add a DT file for the RDP504 NAND variant and include it in the Makefile.
Enable QPIC NAND for the variant, and enable quad mode for it.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                   |  2 +-
 arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi |  2 ++
 arch/arm64/boot/dts/qcom/ipq5210-rdp504-nand.dts    | 17 +++++++++++++++++
 3 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615e..f8c968532bb9 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -46,7 +46,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= hawi-mtp.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq5018-rdp432-c2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq5018-tplink-archer-ax55-v1.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq5018-ubnt-u6-enterprise.dtb
-dtb-$(CONFIG_ARCH_QCOM)	+= ipq5210-rdp504.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= ipq5210-rdp504.dtb ipq5210-rdp504-nand.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq5332-rdp441.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq5332-rdp442.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq5332-rdp468.dtb
diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
index d8b6a8e412d7..c7db3ad5016e 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
@@ -93,6 +93,8 @@ flash@0 {
 		nand-ecc-engine = <&qpic_nand>;
 		nand-ecc-strength = <4>;
 		nand-ecc-step-size = <512>;
+		spi-rx-bus-width = <4>;
+		spi-tx-bus-width = <4>;
 	};
 };
 
diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-nand.dts b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-nand.dts
new file mode 100644
index 000000000000..e27a2c3795bf
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-nand.dts
@@ -0,0 +1,17 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+
+#include "ipq5210-rdp504-common.dtsi"
+
+/ {
+	model = "Qualcomm Technologies, Inc. IPQ5210 RDP504 (NAND)";
+	compatible = "qcom,ipq5210-rdp504-nand", "qcom,ipq5210";
+};
+
+&qpic_nand {
+	status = "okay";
+};

-- 
2.34.1

