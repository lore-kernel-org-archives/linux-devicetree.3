Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247291;
	b=R0RuIbL6mPX9qISk7UHl9NNd6kA9YfG5x5QmGe1qZytrycqnelsopBkRqF/r1suXOXGV
	 drau7szOVn5eRw/8D0U7TTr6f2yHfVrjLts3yu+QuwgPw68RzizjHvpjKnPa9DKVsC62w
	 JboC+tpQXDAOG/H3+GGd/8hFmbGjlwHOys1tvOjngiog9DitCAKpcpYfaslvZtWIxZBUJ
	 jY/5ecFMBHaErM8t6uZ4qhF3v3101uux6R7XiYKGcQdkl695G4iUeGA0Zi0PBmQP80d6O
	 7T/Q9vddKDyAzpqcdfrFIcuGzpbKuZ0JEs/l29JT1u+oKvqgha4DrROSRmdn62pb5IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247291;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pMUwLoU1TS1NLkmVMGrc2KXf0TAjxMauDKi4OF9zPA0=;
	b=B2i0DjEOIILwDpceWQ/F89q7qe5SW5cla0OL9//o7VXqk5LKPtjtyeHI8F5EOg8yvzbJ
	 jbBgRmSNnern+qtCGzL7sM9WYYRxbkh2L8Z/nWrteGIW2wNeNfri650Zie8+36OO0re6d
	 +mm9uyR8MAPFCnrLsxGK+ryXgj+HTc/ixc9CNzyZbJ3BsM3Au3U1+ksqRHfnTnbswEZBu
	 BWZShlRRym0WHMMdxW2o977ojnFidvR9EmH04dvNdkQX/f4UinHWSkdhC+46hNPJHmTNm
	 5K1Gi2Y2ZX4RvLrnwoJctiEyD+CnoqjPupR6xrbY9kM9vOZZir2JZw+Y2p+FqyEz6AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y2V3NAfS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZCJklm7j;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A030606A693
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A030606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y2V3NAfS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZCJklm7j
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHG1B1587276
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:21:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pMUwLoU1TS1NLkmVMGrc2KXf0TAjxMauDKi4OF9zPA0=; b=Y2V3NAfStZOhRquP
	8jH8AisTvBXLxR+PUjkc9Ik10usM1tlV4KXLHP1USEAwgvZt/Dk8xFAkMnVp53jj
	z0Uk+VG3fiVmxic3fn68uz8WKXzCjpd/YUltZ3twbqOQQ2oFV5BHcHsqYNWvUEx7
	eveRaVl/JmyfUWxZYFPv3TgLJvmauUSPn+fjQVH/SbNKr94wKYIjXLLqqlCBcSli
	qjSZrcWdNmIOv7HIoNoyuCOa7GBPTUr1LpRtuWOZgksJiwZCKXP9w9YmfeQdHWNd
	rG+H3E5FrNYYzcDMZjiQi7jU3NLAeOnx8gkGW2y7/MKNzLyEmW19qx7/kNW0vLat
	dxiJ/Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988a7q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:21:29 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so1470859a91.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 03:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247289; x=1797852089; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pMUwLoU1TS1NLkmVMGrc2KXf0TAjxMauDKi4OF9zPA0=;
        b=ZCJklm7jlhTf7L/rQkpto6v1WEON/4IPKWFeQw69G1/VAWn1BiTP09j5HxxarEQB9i
         xGGHUkETERRhl5ZBjAkOb/l3WuQweYkG4HQbJnwrM5QLT2pSqdR9U67ECPb7saN9OnSR
         wo0zlOBpnwQSK9peSX7b4TgIZ3ZN33Klq/0tbTgcqHNjhKI/kKfKGNL6xphNQW6mSS2/
         qUftV313T810KJMvvSIH7YxBoBIwGop0wX+3kyJrI1QwSR6ZNyJHIzM6b1AE2AvPYy5Q
         1weVl5P78t9MAZblCrFqvMP/vhXrT/Top7MaDgaWgmW9cRcG/1NsvoGbOr+14X2qLPYs
         PvKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247289; x=1797852089;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pMUwLoU1TS1NLkmVMGrc2KXf0TAjxMauDKi4OF9zPA0=;
        b=LZc4QSw8SxQ+8JQY0Kgb0LuCTn4zcU7yVaKzzuy/VRGiQfT9wwrarXmNiuikl0fLAy
         TAe/nil5jyKwuZFw8eidObFTIm8ejUpswrkuEoqbKtrSvDxnwm2H0hxgUTvkDwQDsOFk
         UKVsi/723FLsDQ8nkfixQvIj96Zh8sDlZ89sfQm0ytPb65NdeQ48Ulxhjx9uE6ZpeITQ
         fgskvzPeh9yJtrXy6JCjt9zQ0nJ2qfaLo6/IGmvN3xZa+8b7qdIEKtv39YkeNtJOdVhY
         f+Zpk3L8zzZeTMBhaMgUopZkyWOLk1Tojqt1C3NXki0PfXkCP22WpZejnzSjHLGDvl3V
         IWqw==
X-Forwarded-Encrypted: i=1; AL+hErHwH8vLzupkVKDFls+tk/Zwv66jfoNZ5xOqnX7Ihwu4GW8J37Mgtj7ZbHrMUbSEtBsDLQEg8eM8Jn6A@vger.kernel.org
X-Gm-Message-State: AB4q+uFnRYRYEhOSSR0Y9JJwpSVOjpIEC25BTjZUgGa/2ekkvkjwky5D
	ZM+PQFnl9gckIwzZGxkAgBhItZHDsy+Cf48iK1/3XQlE45AC94JPxFfGRG9aWwYjfXklRLcPFAE
	TArE61aJ+yncwZ5xzJO/qdnLKVaB4Pgzwk3BAuMoE6rS+xolbr2oitoOs6Si/u7HZ
X-Gm-Gg: AZFdTZdTTNu5N+s6PnpB24Fo7R5GyvtGhQ3WtrZqHfFZenGvMICSbNkeJUWYtV446q9
	3YjsoMf76lKS9iEgHPXg7G5C9ky0SlCaT7czRllm1RuUC4Ic2N1AEi12DVD8rBPEcczJFHj/Oqj
	UBpKmvT5bNC+zYQtKLk4tWJWREP1D95fbruRrH872wbba7tWK+KHZHMoHihGvP2S4hfNiUEyQYK
	SDFGaMb5cL4S9hyx2MSpjqbYfCuAB3KonSdUlmIwsn3CT87owTEUPinqc7fMGgUtsEqgUXLzEtK
	GjCzxLj5CCBOjiR5jBaOWUHRBMq7jwSlo4snG57+vCPRCK1ddY44/Or02s04UDR0YUEYe6XVlcn
	XrnkY/P+ztVBdEYJoXU1IsFg5utUqA6YDeBjCVNTsN7r3oVEYHNLxPtnMJNoG0R6C4Be3x0E/49
	EA70rC38Qs
X-Received: by 2002:a17:90b:3f8f:b0:3b1:64d3:f308 with SMTP id 98e67ed59e1d1-3b8ea02d948mr5122882a91.43.1797247289119;
        Mon, 14 Dec 2026 03:21:29 -0800 (PST)
X-Received: by 2002:a17:90b:3f8f:b0:3b1:64d3:f308 with SMTP id 98e67ed59e1d1-3b8ea02d948mr5122862a91.43.1797247288684;
        Mon, 14 Dec 2026 03:21:28 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d7b7dsm18164202a91.11.2026.12.14.03.21.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:21:28 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:51:12 +0530
Subject: [PATCH v7 2/3] arm64: dts: qcom: monaco-evk: Enable SDHCI for SD
 Card via overlay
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
Message-Id: <20261214-monaco_v7-v7-2-75d69e816c73@oss.qualcomm.com>
References: <20261214-monaco_v7-v7-0-75d69e816c73@oss.qualcomm.com>
In-Reply-To: <20261214-monaco_v7-v7-0-75d69e816c73@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <quic_tingwei@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, ppareek@qti.qualcomm.com,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797247275; l=4395;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=MILCD2ox93aBg0dGX4TM3CvSJPPcV8rJ0VpwCer+Zj4=;
 b=RNuAefqqhQU8UcFCF0I8unzytnZL62xLqdEtuTMNpq+JwKeKdeQRHPqQX7prjEaRJVpmXQZOW
 5xrxJ0UiopqD1ZGLfk1EwjiMMbtANl8WebuDVIrg33c/jKU5B7IAdvw
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fd139 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DCfxGn0WIiFEFhgtyoMA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: d45MwdHS230s0xBauTKEGewtyTuCUsPt
X-Proofpoint-ORIG-GUID: d45MwdHS230s0xBauTKEGewtyTuCUsPt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX5QDOCbgGV2Ho
 iAwyuy8tJaAk95nG8tPjTTWuaj0dGddidF6Y84StsyKC9SAilaRoLBKsEGe9VgD/9TjwQZ3kihm
 wQNd8BXLk+DcegUtyoLMxOjhn/CmF8mHGbA2J55dInJknI2NK+x0Qtb2zcVOVKBjFOyH6Eki4RS
 vCJXUcRXx/f3d+Otaml3kXMzJgC8MshWhdS4GvVAkfWNZj429IOPfk+aKG93TW76IqpzIXAEYOf
 hFauqqUMz0dHRHF6J0gadqVG3gbKjfTVOnw/k2oDyljCgPHl8i1ii7rBji6urTcjjAFxJ5j/zY4
 Djtr0Aj+cSi8+iqab5bVLbMBZnSBwW6fHYi7y6Gm+F4B28+HTcFZQB0SCAexfwnKOpbxJQWYt6q
 FPXnGTocr5MgMmd3eFeM1gJBZnblvlZssn9xMNCQmKhcjB7Xt7CdQQHJuSHLlp7vDY3A0naQ+5A
 NUvivRXMRXEmS1p4Aew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX3L7am9SJhbzl
 h7Dj/2ydOwK2TjiB+P5GdRuukK503C8dyPvCuWgxQ6xn5IlAdt+2ngufs+HxAL4LyeZLfyzVgtz
 scD6BOyAOx9WEuhWLdqOABPU5AnsRw4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140045

The Monaco EVK has a DIP switch that routes the SDHC1 data lines either
to the on-board eMMC or to the SD card slot. Both storage media share
the same host controller, so only the one selected by the DIP switch
position can be used at a time.

Make the base monaco-evk.dts storage-agnostic by removing the
eMMC-specific sdhc_1 configuration from it. The host controller
properties common to both media remain in monaco.dtsi, and the
media-specific configuration is provided through device tree overlays,
so that the overlay matching the DIP switch position can be applied at
runtime.

Introduce an SD card overlay that enables the SD Host Controller
Interface (SDHCI) for SD-based storage on the Monaco EVK board.

Also add the overlay to dtb-y so that the standalone .dtbo is installed
via dtbs_install, allowing the bootloader to select and apply it at
runtime, in line with [1].

Link: https://lore.kernel.org/all/20260428123725.3457865-1-vudupa@qti.qualcomm.com/ [1]
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                |  5 ++
 arch/arm64/boot/dts/qcom/monaco-evk-sd-card.dtso | 72 ++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco-evk.dts          | 11 ----
 3 files changed, 77 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615e..64db6fd9f6e6 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -116,6 +116,11 @@ dtb-$(CONFIG_ARCH_QCOM)	+= monaco-ac-evk-ifp-mezzanine.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk-el2.dtb
 monaco-evk-ifp-mezzanine-dtbs	:= monaco-evk.dtb monaco-evk-ifp-mezzanine.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk-ifp-mezzanine.dtb
+
+monaco-evk-sd-card-dtbs := monaco-evk.dtb monaco-evk-sd-card.dtbo
+dtb-$(CONFIG_ARCH_QCOM) += monaco-evk-sd-card.dtb
+dtb-$(CONFIG_ARCH_QCOM) += monaco-evk-sd-card.dtbo
+
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8216-samsung-fortuna3g.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-acer-a1-724.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-alcatel-idol347.dtb
diff --git a/arch/arm64/boot/dts/qcom/monaco-evk-sd-card.dtso b/arch/arm64/boot/dts/qcom/monaco-evk-sd-card.dtso
new file mode 100644
index 000000000000..b534e2017ad1
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-evk-sd-card.dtso
@@ -0,0 +1,72 @@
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
+	vmmc_sdc: regulator-mmc-sdc {
+		compatible = "regulator-fixed";
+
+		regulator-name = "vmmc_sdc";
+		regulator-min-microvolt = <2950000>;
+		regulator-max-microvolt = <2950000>;
+	};
+
+	vreg_sdc: regulator-sdc {
+		compatible = "regulator-gpio";
+
+		regulator-name = "vreg_sdc";
+		regulator-type = "voltage";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <2950000>;
+
+		gpios = <&expander1 7 GPIO_ACTIVE_HIGH>;
+		states = <1800000 1>, <2950000 0>;
+
+		startup-delay-us = <100>;
+	};
+};
+
+&sdhc_1 {
+	vmmc-supply = <&vmmc_sdc>;
+	vqmmc-supply = <&vreg_sdc>;
+
+	pinctrl-0 = <&sdc1_state_on>, <&sd_cd>;
+	pinctrl-1 = <&sdc1_state_off>, <&sd_cd>;
+	pinctrl-names = "default", "sleep";
+
+	cap-sd-highspeed;
+	no-1-8-v;
+
+	bus-width = <4>;
+	cd-gpios = <&tlmm 11 GPIO_ACTIVE_LOW>;
+	no-mmc;
+	no-sdio;
+
+	status = "okay";
+};
+
+&sdhc1_opp_table {
+	opp-100000000 {
+		opp-hz = /bits/ 64 <100000000>;
+		required-opps = <&rpmhpd_opp_low_svs>;
+	};
+
+	opp-202000000 {
+		opp-hz = /bits/ 64 <202000000>;
+		required-opps = <&rpmhpd_opp_svs_l1>;
+	};
+};
+
+&tlmm {
+	sd_cd: sd-cd-state {
+		pins = "gpio11";
+		function = "gpio";
+		bias-pull-up;
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/monaco-evk.dts b/arch/arm64/boot/dts/qcom/monaco-evk.dts
index 539c9c80a808..4c30dd110832 100644
--- a/arch/arm64/boot/dts/qcom/monaco-evk.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-evk.dts
@@ -744,17 +744,6 @@ &remoteproc_gpdsp {
 	status = "okay";
 };
 
-&sdhc_1 {
-	vmmc-supply = <&vreg_l8a>;
-	vqmmc-supply = <&vreg_s2s>;
-
-	no-sd;
-	no-sdio;
-	non-removable;
-
-	status = "okay";
-};
-
 &serdes0 {
 	vdda-0p9-supply = <&vreg_l4a>;
 	vdda-1p2-supply = <&vreg_l5a>;

-- 
2.34.1

