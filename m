Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796430135;
	b=O4dPrl/hgVkHC+ifmU2b5LOdz4nMyA29Vrbv+t8jqt0KqXuu0jBEQwvoRwhgLXFCuGq+
	 +LVxMa+HaSxPXE1CYtcJbDwpfzuvsad4sh41pmd6aHG/b+PNVeCdJZCyeB4TG8JoJRr2K
	 gnnRYYkbfIiap1ddZl5adD85ck7MBpgxWq8WueNrYqqZzUom0+IEOIJxmrSpXTeUKDZaS
	 Nnl31/dv9AbCFObky+Cji8vVIKIB3hW6dpuRTWABHoU0pYIxMfvcn1Fjce+cwp0+wWts6
	 xVqvLDzx9fwAKIMcT4lp5HnV82mzpG6GvnniWa3XWlPlN66nu0pgIbi0T4ZIFu6lfMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796430135;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=h4AC99SLdPiDQMppdoQqhfmn5if1Ps0mceW2NFmb4B4=;
	b=Gflw1Ic6dHl9oD/xQCi7yDUkC9GdQ7l3Opc0naITRojsmgMgB2xqZjxzZ5kZt4ngVsGD
	 uENb89r6FnBSd1StQ4Yr8K1lzGzrzXq83snrlX4+jJpZt1o7fwslZhqEyI8rpNzwtpxVG
	 IFAjPVWujgg5AGmbmeXkK3iNE/HM/Iub5EH4b7o7NePJY+a9uMDNxKCQQJ7o50nTjHM3i
	 1XPPmjN34zQCtbokvnmR6KaBbLHF7umTgBRng+XUGd2+2hGNLm/SAiGipJC8aMiipI8jU
	 bPhcnpKY/QgTwdrLbfnujJE7uIqWrMLo27HLA1dWpGPaoL01WE1roYu66/O5m11y/dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nnFl6E9u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WU0isupp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E9B606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 00:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16E9B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nnFl6E9u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WU0isupp
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4LbrB1267434
	for <devicetree@vger.kernel.org>; Sat, 5 Dec 2026 00:22:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=h4AC99SLdPi
	DQMppdoQqhfmn5if1Ps0mceW2NFmb4B4=; b=nnFl6E9uUwXytbK0cmLZcRApxxB
	USfOYOcPRoyHxgh7zEtEAHlnqCMA+YZ2gPJfUAC80mAnN3XJ1QEM2UgDvcygsm9s
	K9D6/Xvzaf65oLg61CzSRwFrLdTPsGhZHoZZbigaVuWJ08DitP42AXnrNs0Q+qKf
	iRfjPbDVA+BrGUXXAk+KwksZmocfDtQfXNRPJrvStrvjCVVk9huznELJsyQUMtAe
	dSuVNOY1GO+vExwgdz96SMQ5qBba+SeTK3zDQ7PKMXOAYDKbGgJjvSI0oEHj6/Dm
	IhfKsc/SVwFf4FSq8DlkV+niYaG8Zu0IlQ2GF9ldNJoSSUTQ43htIDWqhag==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jc3ttgpf5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 00:22:14 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-387568f8f14so1471466eec.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 16:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796430134; x=1797034934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h4AC99SLdPiDQMppdoQqhfmn5if1Ps0mceW2NFmb4B4=;
        b=WU0isuppVGrGoEKSNc+dm2CXWUjBATKx6TkKIBCs9Xwb/G/eGhlcwLlBUDW732mZWi
         Pk4MwhFLRqUntpb02W+mbMxPZkGY1VDxGuRbRj/WwMEIwOp6qfLN8NzDYMEAdNH28wip
         hAUYpcTZ1hY8+UDe4tsyVCCt0Pk2VrtXF0epJ30osyTyCrS/9Zie1UVs36sig1E5sliu
         4PLgNkvuLZBiyIDctM052LnV0n/eB1pa6diLfmD6u/q5L+OLYBHFUzU5DoPO/HWEb2k/
         FS8rs+cQ+nM62cUacQPEIj796sdC5iyxL1EpQV/Bi2Kfj5UbWy0JjkUYlQ4q6FoNje1H
         NZrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796430134; x=1797034934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h4AC99SLdPiDQMppdoQqhfmn5if1Ps0mceW2NFmb4B4=;
        b=z5LcUZDYDFHdH1SWcruH67tSyXVJdeiQilL2lKtZzhogcx1YcsNlXnhf9m5g4t6F+t
         4yJ7ut1Yr2428ndY8pD16oR6IgyUr9kZ3Ti6OBfbm4md3MKwbXStJCe9q5Nc03Kg8KnL
         2WFBO89g4lh4WdQcG/g/aRdHBx/Dxpo6WPubO+thBaxGENzaX+eXu3tmmpTqN+GYCcON
         qIu24QdCSK4es30mfIP2BAQLYc9/NKRdAnEUckZJ/4xXGz+m+ksTh3UZPCa4Y2GKZiox
         mUVtKYWptE4XltbPUepDYpZ68gaoMCSY1E+GGmXT17bB+11b/5jIpnzv+ZqHyNGs8C0U
         3smw==
X-Forwarded-Encrypted: i=1; AL+hErFJWkyK7XFBAZSqTJlutsqEnaMnnYlZZtFXEo0hJQ9+8qldqQL8BMb+8Oqem8MUuaxt4Y9OQyXHEl8m@vger.kernel.org
X-Gm-Message-State: AB4q+uGIm0TvJciWLo22RwUdbutqO0NG46SqtBqwmhsQttocjO++lLPI
	rAsEMojg3iNDd5ms85FHWxKSEIGO2vJtRG82NJ+fes3JcCpxS5W4cjO8BKpcpSsmz5oxU9hnu5Q
	SbYP96cNhJlYm9EmSGMM+dwz/b4UJYXzpI7EEzvuDVAKAQqWl9J0LL0HQ5AKVp3PBbY8ahsab
X-Gm-Gg: AZFdTZfgt+hecjM75O215DUSzglD3ufmzBvxi/gOBufF3f6WbmWN7vKY6Ee18+vKgYo
	4bS6+yvvwlGceMzSbV1W8hpMewpnFHbC7Eb+Ebx08UKKKuXRTQpPTOaXXD1qVfeW/vjELnhHCLz
	fWl3YpWarLgs7cnyHtTTbvV18StGBlB6gFvH9BSipwuvmGmngT23f9Sb9ZNwpYr/xdVdj72amxZ
	vpEMC+6ktiBpTh9WKcbstIf9JDFTqBZHD1KdZThCOxAhnlw1CY/+hSJlWEkpx3MfWQqo8+aZLjo
	dHu+nwEiD7MiHJbTbjduAt89x2T/g3ARtLJplOlw5wMTeaAc8POAMBXQZNryCtpV/mTvSk8NkhN
	hCB17Vk/GXTURF9dl6dzJj/F3OlaXib15gTPjOJO4qaoozAchpuThHGmS/UavWJLXt9+klQKgL8
	sO
X-Received: by 2002:a05:693c:65d5:b0:387:44b0:947c with SMTP id 5a478bee46e88-387521d138amr3587339eec.42.1796430133631;
        Fri, 04 Dec 2026 16:22:13 -0800 (PST)
X-Received: by 2002:a05:693c:65d5:b0:387:44b0:947c with SMTP id 5a478bee46e88-387521d138amr3587309eec.42.1796430133002;
        Fri, 04 Dec 2026 16:22:13 -0800 (PST)
Received: from hu-ahari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm16370025eec.10.2026.12.04.16.22.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:22:12 -0800 (PST)
From: Anjana Hari <anjana.hari@oss.qualcomm.com>
To: ulfh@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        adrian.hunter@intel.com, anjana.hari@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        shazad.hussain@oss.qualcomm.com,
        manivannan.sadhasivam@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        ram.gupta@oss.qualcomm.com
Subject: [PATCH v2 v2 1/2] dt-bindings: mmc: sdhci-msm: Document Nord SDCC
Date: Sat,  5 Dec 2026 05:51:49 +0530
Message-Id: <20261205002150.2655647-2-anjana.hari@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205002150.2655647-1-anjana.hari@oss.qualcomm.com>
References: <20261205002150.2655647-1-anjana.hari@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=DvbDa2/+ c=1 sm=1 tr=0 ts=6b135936 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=o3jdfBYt8dMtDUvNEAUA:9 a=PxkB5W3o20Ba91AHUih5:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAwMSBTYWx0ZWRfX54o/6GIqhDwC
 V4pdtKtduLIERQMJMfBFtVVyPxb64eifq/TGn0pjhtYPjG0cnZFiBeVRQzKYFR6cLLfqLoZU6ou
 dZ34Uk63mKi6gKa1UefpK8sLwjQt9a4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAwMSBTYWx0ZWRfX3omcq48G0Nru
 4bumetixHKMzNWZZpJevv4DAV0f0mSCxiwcStWWWNM3gnN7qdSFUzrWYgFBNKHyZ/BdIsUeF69r
 RFVLRZzqYoPC5HoyFTQzta6RGPRSr/artfiXagnQsRzW5ONz/EQ9woeImgX70kbND/BVjXlBMzI
 Z+HObgYka6RMQNqThOxA0hrMWyAKCqLobj8H4ZAJwBXFxxcdxmU+G8dZzz1ZUtRk2WSZOv1ch6O
 Lsj8zUkaOLrfoCMg/6oPuyodsJaCbfAVqOLESZc39VzmnWIWoUoFwLToHgrJSsMUOL/QSdEvbxP
 kZyoR0GkppefW5aP8dJCexVM4fwbqOhFq9oD8dutOsYld5UoPieXBXMulzddwAi5RgXVciszNat
 kTsbYB7XRh3SDWqoa/RzVqleJ6EmZJ23fw+pUMgjA71nGK87Gh4PyaMEtRkEV5WQGWLseq4U1b2
 Mvk0LHaIhVBYIfnmzaQ==
X-Proofpoint-GUID: pph9cVRde3W44EtQh4tMvniQwGtgUslX
X-Proofpoint-ORIG-GUID: pph9cVRde3W44EtQh4tMvniQwGtgUslX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 impostorscore=0 bulkscore=0
 malwarescore=0 adultscore=0 spamscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050001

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
 .../bindings/mmc/qcom,nord-sdhci.yaml         | 89 +++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml

diff --git a/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml b/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml
new file mode 100644
index 000000000000..883a607accb6
--- /dev/null
+++ b/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml
@@ -0,0 +1,89 @@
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
+  - reg-names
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
+        reg = <0x000b84000 0x1000>;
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

