Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438230;
	b=wgM+wunGpJrSAkkv6YEBOGdGTSnY3F2GZZuThjotZbMaCB5XhgZIZot8TtRM/b8q69pH
	 QErxrWOpyzNVqLqN2429K0SJICP2ZxEW+zYCY8bpOnziM3gjQfHO5fQc/gLW0QJwEiGvY
	 JyLlcToS7GfHuogIyypWQATzaEuOSR3gH2ccV1jZWJ1qQVRVEtw8dVl9If/iygb/9lr8D
	 iQzNmCMkVUKejZ6VD0E+i7QuwkUgvVStgny+1d5KbFISQr1MLSCvAJ1B87AjuwIN7IshG
	 ummMWE2mPKVwGmUvCJY3EzjehBhu+3GK6NH2Bl7A/33OhYP8L8XmNWdYRNWobLZnTkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438230;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IdPSWf3F7bwHI0uoyOlzSrz0/cqxF9qUVEUSwrred1Y=;
	b=V5Mwsif+H7XJPBERjFToNRpnec3h5mfFc1RGL+bQR72I7iYTxgBmzOzQLYqAxnj9hb5H
	 Vl5VkTxxyNTMPYDqftZWNbDIIpGnGz38mx4CzNZUBYtwJ/ZeeLC4B19ekoZd6d5i+OwCY
	 X96d3jHJux9j+GdEQtJaOdB7Y7QIJ4pAU1mBGskSiv78RXWGohrs4hWOVHG/gkc6nQeww
	 JzYnmQcel/fbv/CJc3obqvmCopZcFrSp0KVMqVsfJl8RtfsdW4KcN5Ec1cRemoowEBURm
	 gGkgcvPPf0TTEWE14dq4JT94+W6/uxD8lG2YqJSKG9cCM25JdSj3b76oUNjtoJp24og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kezeKJEg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KSGCe5am;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9B6606A32D
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 02:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA9B6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kezeKJEg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KSGCe5am
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B51VR0o1317495
	for <devicetree@vger.kernel.org>; Sat, 5 Dec 2026 02:37:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=IdPSWf3F7bw
	HI0uoyOlzSrz0/cqxF9qUVEUSwrred1Y=; b=kezeKJEgkHALva5h+hODiOiiPSn
	8NZLQkou6/MxMSVQulv+PS/xGc5q3SlJQG2NtBz5IWXoipvoRh0vezrFXLvNIPi7
	B/Z55kPxqFhSeIf++D758f7nvO3yvBCqx2KL/DUv3bVwBiiHFqJeRiPdxRMKO7Hs
	dCWq0SZSLoBnxOjeM0PBz7nGcWw6WjpFgQJlNxogg9yFO0jlln3xKVig+UidVnCs
	7FfOSjREiLhMWAPzqxEmmBkvbjQh8bHIdgkZX8EUlQXDtihZT+sV/tlKfrvEWjpX
	kNh7rzbZ6/Lw20e1sXqTsePXXAxRWmaXsKWOMW3cFFHJs9GZKCdVE93ZF+w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jc8af073j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 02:37:09 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38355b03cb8so248794eec.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 18:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796438228; x=1797043028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IdPSWf3F7bwHI0uoyOlzSrz0/cqxF9qUVEUSwrred1Y=;
        b=KSGCe5amZ19bLDqv+i5Q++GFKfUfrTPeLyPG4566rqZy9hIUFowwIxCqu00ytwJvLx
         /9BTk8H5irunQLowynjDDn3ayknoK8H5sXW5iqza8UtMrPa460wlzv15B/fQiidWexzJ
         5+YHobEmQgHR53XfzQ6lUznj2A9s6Fx6ocXK+ZsPzOwgWqWxRo9JegSYRvXfOqOGwpuX
         bL0qtA3kzoUid9604pZl3XYDbEQYn95Ftf+MqN8F5Ynwy0/boT4uaokAY5sMlfDGA/bx
         Uq0O4meOE4AG48ydy6eyjfCA0PFGXBEsDhKGeQBQ79QM1Ban39sltsp8v6avajjr/DEZ
         HRwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796438228; x=1797043028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IdPSWf3F7bwHI0uoyOlzSrz0/cqxF9qUVEUSwrred1Y=;
        b=Bz7u4sPvcOs9Su469JINHDHY1xLE2wjfbYjnfpkT38y+jeca6vcqOPvxlF16CCmz07
         IKEvmz/+K+vUjlxmfMPFyHAbsGi4CQ8yGJR1XlFnFMq0ssybH6ABQFRvKNaOi75XFULN
         OVREp4YJTudoKf6mYpaegU0IuHQ2Ed4DKEKglDPWgs5kZbgMLXPE2MwqMial1ERg3CNV
         HnVRY8uY6izyaBBZL/Mx/nx7JiyAaWVp+XzcaDiDS6uago1+e17vJucU5G/d2BELqUfn
         l/bZRDd/n6WqBlIbC2D5Z++hYki8KpPPxmS4Ab8qXzp8lDjZnalb+IYiK9JNIewaKksI
         YOgg==
X-Forwarded-Encrypted: i=1; AL+hErFRO1GB4kjL5k9wUakiINJ33xS7q/4XbN+H66rXo8ldUUG6y1i+Tp8r1GhB82RGd9l/jheOjc51r4ju@vger.kernel.org
X-Gm-Message-State: APuU4Z9R7I+dNgzHd9WPG0/mhrjwmZKwEZaM7/Hb2hFfo0qeUfyDaFjy
	IO6q/0Us//QNgQXOGxbPkJzgNkNLTQmQM2pVpVUcwQkLuiwec5WzBLRhugu9YXgiKjrlHe0nkoQ
	1VYRyQJ0dj1s7t8zuZlzZm356UusaXoCdA8sTh1MvByxg4yPxjz29AkDFHY8kt5L6
X-Gm-Gg: AZFdTZcYT/KCq9wVR7z2PRTBhG2yZPothzVE0df2oNcN71nnu6DGtIuWpohNm/Rn3Ir
	9Ytoy/NiLe3VkjUUEgwyfGOzuth1m5+OXL5Vr07zbjySdIT+DsYNbXbUW0GzRFZKt4iYMpZkWMA
	FPrKFoQntQuiZkOv74ttNN6AIt6NuNWPygFdK/FQhnNUeyXpNki/hw04XAtlL3XgGEp/DyDYcId
	GiXQkT6tjHKv3nu9KOv0bLDuVVyC8KhlnO0ivunDmrX/p8Ru++QNsZmCptuEx6+fy6xgcBxDPaI
	JtZnQwlYB9utzhEizh68bqelOr4FHzN21yq6Dk9hmQjgXNsiX+82VgQW8o5KpEn/XKrgyomZvsY
	+ITq8Nez1w5DyBl6NnO4V+LhMfjsZHlv3SKbGDWbtMXTa1Qbi5JzFyFVipZ0Aai0OyqsTmYuEYf
	Bl
X-Received: by 2002:a05:693c:39c1:b0:36e:aa5c:7851 with SMTP id 5a478bee46e88-387521be87dmr3735929eec.27.1796438228412;
        Fri, 04 Dec 2026 18:37:08 -0800 (PST)
X-Received: by 2002:a05:693c:39c1:b0:36e:aa5c:7851 with SMTP id 5a478bee46e88-387521be87dmr3735896eec.27.1796438227779;
        Fri, 04 Dec 2026 18:37:07 -0800 (PST)
Received: from hu-ahari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm17733792eec.7.2026.12.04.18.37.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:37:07 -0800 (PST)
From: Anjana Hari <anjana.hari@oss.qualcomm.com>
To: ulfh@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        adrian.hunter@intel.com, anjana.hari@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        shazad.hussain@oss.qualcomm.com,
        manivannan.sadhasivam@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        ram.gupta@oss.qualcomm.com
Subject: [PATCH v3 1/2] dt-bindings: mmc: sdhci-msm: Document Nord SDCC
Date: Sat,  5 Dec 2026 08:06:47 +0530
Message-Id: <20261205023648.2984145-2-anjana.hari@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205023648.2984145-1-anjana.hari@oss.qualcomm.com>
References: <20261205023648.2984145-1-anjana.hari@oss.qualcomm.com>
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
X-Proofpoint-GUID: ZJvO0mqObkxd-lwUztdnq5hYqjAIlSUy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAxMCBTYWx0ZWRfX8wrdAKPjwfnJ
 mmI4czK7u36i/e7c/3T5Wwj4dxZdQSPWBCHPQjpUhPHU0rejH+yU9v+8NfFeVSNGaWsJHNn7x/b
 kcTQT38PsVX1lduS1nLHHE03KlzPxJI=
X-Proofpoint-ORIG-GUID: ZJvO0mqObkxd-lwUztdnq5hYqjAIlSUy
X-Authority-Analysis: v=2.4 cv=d7NgWhjE c=1 sm=1 tr=0 ts=6b1378d5 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=o3jdfBYt8dMtDUvNEAUA:9 a=scEy_gLbYbu1JhEsrz4S:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAxMCBTYWx0ZWRfX0RwgrvMec23o
 A5jGVoGfzzpPfiZb+KGB8MLBPvltTPNbWhKeapw1vzOezpilGPOHI1sbB2AD1iu4qob/hGxXHm1
 Yw6ntQ2pQU3fvrRj8MkIE4JA7XfgyYvOvbUeYCLYDBMZLFFUY0xi0vlimJr8+11x8Nj8lrpt5XS
 jyZVvBjPLZtXCSaaRfc909rt+odwK/Xa5KOsl5ttRjWKc8IfwldOxseTzo5Lj1KPrzadYN3CX0M
 NIuOdvyUaDsUaaVnZmBBIn7UoncTu9etwvlywRnXafHDbySAr5K49s9tqLTNNwTwPGYJENI7Nbg
 j6cHmmGzS8sMjyn/qaWq5rnFyEN2qmTZTExpuYIE+8qXMrrOIXoXOtMTJZYO9O/dR4JvoXFEKjP
 dMsAGALCwEYH3xAcenZml7z6zTF1IUhR3Jkr0XLLQwQb6qa9bSdwuOweOyzX+gYgevudoIAJqqw
 TXGbBHta7Rb4HO7+LeA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 impostorscore=0 bulkscore=0 suspectscore=0
 phishscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050010

Add Device Tree binding for the Nord SDHCI variant of the Qualcomm
sdhci-msm controller, where platform resources are managed by firmware
through the SCMI power protocol rather than being directly accessible
to Linux.

Unlike existing sdhci-msm variants, this binding does not require
clock, interconnect, reset, or regulator properties. Instead, platform
resource control is abstracted behind two logical power domains:

  - "power": controls the SDCC rail power state.

  - "perf": exposes the supported clock frequencies as OPPs populated
    dynamically by the SCMI perf domain driver at probe time via the
    SCMI performance protocol.

Both domains must be listed under power-domains with their names
declared in power-domain-names.

Signed-off-by: Anjana Hari <anjana.hari@oss.qualcomm.com>
---
 .../bindings/mmc/qcom,nord-sdhci.yaml         | 88 +++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml

diff --git a/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml b/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml
new file mode 100644
index 000000000000..59f794ac47ec
--- /dev/null
+++ b/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml
@@ -0,0 +1,88 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mmc/qcom,nord-sdhci.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Nord SDHCI Controller
+
+maintainers:
+  - Anjana Hari <anjana.hari@oss.qualcomm.com>
+
+description:
+  SDHCI (SD Host Controller Interface) present on Qualcomm Nord SoC.
+  Clock and power resources are managed by firmware through an SCMI
+  server, so no clock entries are required in the device tree node.
+  This interface does not support command queuing (CQE/CQHCI).
+
+properties:
+  compatible:
+    const: qcom,nord-sdhci
+
+  reg:
+    maxItems: 1
+
+  reg-names:
+    items:
+      - const: hc
+
+  interrupts:
+    maxItems: 2
+
+  interrupt-names:
+    items:
+      - const: hc_irq
+      - const: pwr_irq
+
+  iommus:
+    maxItems: 1
+
+  dma-coherent: true
+
+  power-domains:
+    maxItems: 2
+
+  power-domain-names:
+    items:
+      - const: power
+      - const: perf
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - iommus
+  - dma-coherent
+  - power-domains
+  - power-domain-names
+
+allOf:
+  - $ref: sdhci-common.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    mmc@b84000 {
+        compatible = "qcom,nord-sdhci";
+        reg = <0x00b84000 0x1000>;
+        reg-names = "hc";
+
+        interrupts = <GIC_SPI 261 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 227 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "hc_irq", "pwr_irq";
+
+        bus-width = <4>;
+        no-sd;
+        no-mmc;
+        non-removable;
+
+        iommus = <&apps_smmu 0x1580 0x0>;
+        dma-coherent;
+
+        power-domains = <&scmi34_pd 0>, <&scmi34_dvfs 0>;
+        power-domain-names = "power", "perf";
+    };
-- 
2.34.1

