Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057900;
	b=5QrcXQcBwNgWZM+GHwgyUlQesmWXdeHaquOzKuFryhiVFzBWvnjA9PUjKiVS7Mltwxl4
	 OGALGQBQVaVJ5VoYZxX6ocn6jxGHvEHMm2Zv5Rly8Pr+cqnudaTNPJB53CZqO24MplNR+
	 ViD/+kH33O9EbLKiGzA8MCt00z5rd6kRfzEVNzCK2KoDNDxl8syvWQtm0AYs2OCRinZe8
	 lsaGUDPhiD0OsjDnETys7iu4UhGzlnx10+ph2a2UsESSTAFHp8DEE3KF2LRpr+qKQUB+o
	 eJSGVfBMbnvPZtr6Y0gHxGqFMfokrRK333D4jsC2ABjXMdgFBhaYv0O24lnnyX+THZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eja44YwgIOaWPf0dlhg2dy2rnCwQZo38vmxlOuqUITE=;
	b=G1jewz/e4kv2gImgJbKmsyqfy+1ujE2KNv28PgOcBS2Xwmm6ZL/PP4PdSuI2Ud5LuK78
	 Wyv1LlIkCx6YFo5zrzUn2LElVtCyLKex10N1MfnAZcfujsIvvzv+M+/StU+bh8eAuiqVB
	 OGHiuWE3bt6aMm5+06TqMhoWsus5o6UclfgeuVK/WN6I4dSIK7XQS8TFMS8PnFNRnjqkc
	 EBQCOjbfvWtpCClnETfUOfO+qHXdzA/MunrtEdRjLSZMZLD0U/n6qy+frAyvEA/m83L34
	 nxOZsnOAKFiYYgxEwRP99f/WynXmLQw3b2VyFuJ2+/07lJeN0KnXNUWZvDJ2ElMRSTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmvZCmxB;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD7E606A337
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 20:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD7E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmvZCmxB
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f14dee8137so179419f8f.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 12:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057899; x=1798662699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eja44YwgIOaWPf0dlhg2dy2rnCwQZo38vmxlOuqUITE=;
        b=qmvZCmxB4z8OyiuemddORZhUoPbPNw7o7V7cq7xLEwwilT/cW0xj5ilTv5R2jCRnbV
         Fi7SIXp1BkMkz6rpXtz+mO3yTb7bSTVUDjx29p0wXJLKKqqrMBgXOHd0I6lGkMz0Ln+8
         EnK7VbAz8mdFOvSdW8/jvVr7XVn72eByCaC/6CzW81ZMMLfD1IsKBAgDDVCq426/TNHt
         xatDkfIMBJ1LV6xYoRY/xYoTS4QEwkJga3hMqGbllaE36sxqrAIEAnvE3z96JH7VAcoy
         3ksU8s7ohIO+UBkbTo94+VGe6MrYtVWhNEkUSNKthOJbn7IKq9JeBOkQ6fbZGlTgtxvl
         mZnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057899; x=1798662699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eja44YwgIOaWPf0dlhg2dy2rnCwQZo38vmxlOuqUITE=;
        b=at2x2cWTZ018nCSwo8hpDW3Ce6sASWKCCmmS9TUucwX0S36LW4YkOADMu6ToCBA05Z
         EGIamcBJyFfjW0aSusw5LrSUIWhGAAz/AkU58JEQZHM3qyg/uyfuwt1uyR+gMSTddZ0I
         aJOG5Pu6JWLDuxvat21gmC7oAz1hXGKP0XWAky7+dtM2xk8wXrXbx99UrHjPKJZ5sONQ
         AI6qfMNyKLhaAnfGN2SGpwkQ7SKTZ+ZlIE75ymFQV+2QS1aWGrP0Di/N+F2z9zJcAb0H
         Ko58j7qLbw/yGE2/z+3oKhSxZGi9hkJtI6zBjn+/vTSUEWNEaPEBKxIXIBPUHykm0S6J
         WfBQ==
X-Forwarded-Encrypted: i=1; AL+hErGzooFFyGd5ZV6p1hffCzXO7R2+yf5H4GgvTeMB9X4iXE3s3Wp45Gr7g/uSkKM/6Badw1wZdtFFyg3F@vger.kernel.org
X-Gm-Message-State: AB4q+uHRIf87dRtHtRYBAsi8iqxun23CObvo4cT7tSd8tkdI21uGfo2i
	DEMha6NReBqHJZDNXaZUKwHMt8FidtQopVCFiYb4+YZ8BargV+CabRZl
X-Gm-Gg: AZFdTZcNWy7pl9lvVugNlHkwaLHB5+cFPnTzgNYmVqNrrehRm39FRdAbEas77rVxuSp
	1/nJnzyS+iic554N8Zv6PdW4sLauiwNk985jKeTvnsG8YrdUDp8P0uOnURPV5vvP1ARS1C7haRr
	Lo3z5zpHclxPSptrMIicRI1nc38Osz9nhscidC32vGdBdxoklAyUKNkzH54aVxOPnJu59wmbC8q
	lw1zs1NSE/o+Oj9sYdTZMCD5fiB4GE9Lo9PLfaCp7RUst6QGwxxryrCh/OEJN8Z1WUu/6fi4rBw
	dJPLZEYHqlqTLUKRH88xUuUFfOPYUk1J9LFMdaTNwRpzxCCmJ+H1DWaoSKTf69Wq+NINItbhpuC
	N5wqzUl7cciZpR/KufnH3uEbW2yURC/VSBdss63hCrWUU5tNIOKX8MH6R2SvQY0tXzugyGNH313
	02zGGqS1QVqaTeFVMPLVTCvOF+2S/BCuUGYNf8SWoPPY/T0pjSvO50qeY1YWRN/wQxkFo7DNxHe
	MwueefMQDL8/dRaq+QrvF/GfOYp2c49v4XBHTcDJQl2+ZfG70exKd5gTvWxDbDKo3DYEJWNfI0v
	gqdAAbsLDECmOOBHzw+5BJuNqaHetdwcmaFbuInk8TLwY2rrM01eJ/moWZ6voEsUOuBYLZqhiSO
	xhzOOI/eHujY84evRFVAsurmJ+lHA7xv1jqV7vd61XkBBno75JsijQ9gytdgXsQzU5TqcHrGCaT
	Pb99JQcjXPwz2IwyQll+/anNivlN45N/pAHW4sCoiN502vBY9VI1uZU2M=
X-Received: by 2002:a05:6000:240b:b0:4ef:f31c:9a21 with SMTP id ffacd0b85a97d-4f00dbfcec9mr12290020f8f.17.1798057898818;
        Wed, 23 Dec 2026 12:31:38 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:38 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v3 7/7] arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
Date: Wed, 23 Dec 2026 21:29:58 +0100
Message-ID: <20261223203117.1652562-8-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223203117.1652562-1-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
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

Describe the IPQ8074 APSS CPRv4 controller, its calibration fuses and
voltage corner OPPs. Supply the controller from PMP8074 S3 and connect
it to the APCS array power mux.

Add a CPU OPP table and connect all four Cortex-A53 CPUs to the APSS
clock and CPR power domain. This enables CPU frequency scaling, with
each CPU OPP requiring the corresponding CPR voltage corner. Use a
standard OPP table to describe the CPR performance levels.

The cpufreq driver uses the SoC ID to select AC or HK frequencies. AC
supports up to 1.3824 GHz and HK up to 2.208 GHz.

Pass the speed bin and fusing revision to the controller and reference the
TCSR register that supplies the firmware CPR mode.

Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 136 ++++++++++++++++++++++++++
 1 file changed, 136 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index 1771130f9d5e..f7f6d4557d10 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -4,6 +4,7 @@
  */
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/clock/qcom,apss-ipq.h>
 #include <dt-bindings/clock/qcom,gcc-ipq8074.h>
 #include <dt-bindings/clock/qcom,ipq8074-cmn-pll.h>
 
@@ -45,6 +46,11 @@ cpu0: cpu@0 {
 			reg = <0x0>;
 			next-level-cache = <&l2_0>;
 			enable-method = "psci";
+			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
+			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
+			power-domains = <&apc_cpr>;
+			power-domain-names = "cpr";
 		};
 
 		cpu1: cpu@1 {
@@ -53,6 +59,11 @@ cpu1: cpu@1 {
 			enable-method = "psci";
 			reg = <0x1>;
 			next-level-cache = <&l2_0>;
+			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
+			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
+			power-domains = <&apc_cpr>;
+			power-domain-names = "cpr";
 		};
 
 		cpu2: cpu@2 {
@@ -61,6 +72,11 @@ cpu2: cpu@2 {
 			enable-method = "psci";
 			reg = <0x2>;
 			next-level-cache = <&l2_0>;
+			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
+			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
+			power-domains = <&apc_cpr>;
+			power-domain-names = "cpr";
 		};
 
 		cpu3: cpu@3 {
@@ -69,6 +85,11 @@ cpu3: cpu@3 {
 			enable-method = "psci";
 			reg = <0x3>;
 			next-level-cache = <&l2_0>;
+			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
+			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
+			power-domains = <&apc_cpr>;
+			power-domain-names = "cpr";
 		};
 
 		l2_0: l2-cache {
@@ -78,6 +99,83 @@ l2_0: l2-cache {
 		};
 	};
 
+	cpr_opp_table: opp-table-cpr {
+		compatible = "operating-points-v2";
+
+		cpr_opp1: opp-1 {
+			opp-level = <1>;
+		};
+
+		cpr_opp2: opp-2 {
+			opp-level = <2>;
+		};
+
+		cpr_opp3: opp-3 {
+			opp-level = <3>;
+		};
+
+		cpr_opp4: opp-4 {
+			opp-level = <4>;
+		};
+
+		cpr_opp5: opp-5 {
+			opp-level = <5>;
+		};
+
+		cpr_opp6: opp-6 {
+			opp-level = <6>;
+		};
+	};
+
+	/* HK and AC speed grades share corners; the SoC ID selects OPPs. */
+	cpu_opp_table: opp-table-cpu {
+		compatible = "operating-points-v2-kryo-cpu";
+		nvmem-cells = <&cpr_efuse_speedbin>;
+		opp-shared;
+
+		opp-1017600000 {
+			opp-hz = /bits/ 64 <1017600000>;
+			required-opps = <&cpr_opp1>;
+			opp-supported-hw = <0xf>;
+			clock-latency-ns = <200000>;
+		};
+
+		opp-1382400000 {
+			opp-hz = /bits/ 64 <1382400000>;
+			required-opps = <&cpr_opp2>;
+			opp-supported-hw = <0xf>;
+			clock-latency-ns = <200000>;
+		};
+
+		opp-1651200000 {
+			opp-hz = /bits/ 64 <1651200000>;
+			required-opps = <&cpr_opp3>;
+			opp-supported-hw = <0x1>;
+			clock-latency-ns = <200000>;
+		};
+
+		opp-1843200000 {
+			opp-hz = /bits/ 64 <1843200000>;
+			required-opps = <&cpr_opp4>;
+			opp-supported-hw = <0x1>;
+			clock-latency-ns = <200000>;
+		};
+
+		opp-1920000000 {
+			opp-hz = /bits/ 64 <1920000000>;
+			required-opps = <&cpr_opp5>;
+			opp-supported-hw = <0x1>;
+			clock-latency-ns = <200000>;
+		};
+
+		opp-2208000000 {
+			opp-hz = /bits/ 64 <2208000000>;
+			required-opps = <&cpr_opp6>;
+			opp-supported-hw = <0x1>;
+			clock-latency-ns = <200000>;
+		};
+	};
+
 	pmu {
 		compatible = "arm,cortex-a53-pmu";
 		interrupts = <GIC_PPI 7 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
@@ -848,6 +946,44 @@ watchdog: watchdog@b017000 {
 			timeout-sec = <30>;
 		};
 
+		apc_cpr: power-controller@b018000 {
+			compatible = "qcom,ipq8074-cpr4";
+			reg = <0x0b018000 0x4000>;
+			interrupts = <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&xo>;
+			vdd-supply = <&s3>;
+			#power-domain-cells = <0>;
+			operating-points-v2 = <&cpr_opp_table>;
+			nvmem-cells = <&cpr_efuse_ro_sel0>,
+				      <&cpr_efuse_init_voltage0>,
+				      <&cpr_efuse_quot0>,
+				      <&cpr_efuse_ro_sel1>,
+				      <&cpr_efuse_init_voltage1>,
+				      <&cpr_efuse_quot1>,
+				      <&cpr_efuse_quot1_offset>,
+				      <&cpr_efuse_ro_sel2>,
+				      <&cpr_efuse_init_voltage2>,
+				      <&cpr_efuse_quot2>,
+				      <&cpr_efuse_quot2_offset>,
+				      <&cpr_efuse_ro_sel3>,
+				      <&cpr_efuse_init_voltage3>,
+				      <&cpr_efuse_quot3>,
+				      <&cpr_efuse_quot3_offset>,
+				      <&cpr_efuse_speedbin>,
+				      <&cpr_efuse_revision>;
+			nvmem-cell-names = "cpr0_ring_osc1", "cpr0_init_voltage1",
+					   "cpr0_quotient1", "cpr0_ring_osc2",
+					   "cpr0_init_voltage2", "cpr0_quotient2",
+					   "cpr0_quotient_offset2", "cpr0_ring_osc3",
+					   "cpr0_init_voltage3", "cpr0_quotient3",
+					   "cpr0_quotient_offset3", "cpr0_ring_osc4",
+					   "cpr0_init_voltage4", "cpr0_quotient4",
+					   "cpr0_quotient_offset4", "speedbin",
+					   "fusing-revision";
+			qcom,apm-ctrl = <&apcs_glb>;
+			qcom,cpr-mode = <&tcsr 0x6008>;
+		};
+
 		apcs_glb: mailbox@b111000 {
 			compatible = "qcom,ipq8074-apcs-apps-global",
 				     "qcom,ipq6018-apcs-apps-global";
-- 
2.56.1

