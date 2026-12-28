Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465897;
	b=PvYvqJkwb93M6lrDEv/aI34DHUD+pH9NQ/rA7KBqMsozTWaaRWZl5iAMYKIgLMitcmXW
	 jBYa7INb8+HIj5qhtmhiqhHCN81JS7DZrOlquAJfh8KTBKQeJGagiEV4Bl3O0LT6R12Gl
	 5iul09P/qzHpPuk1wy/cibQFzmsQ2EV3dQ0AP5uF2+9YC7JjzgdjdudVDOWM0KWGmRRA9
	 ALpY/MeWZe697ntnyC89mHZ4pWnSjHWASkVvFO6s3t4kQbyG5Qk4yH5+gkH3bq5P9hHKm
	 NUDcYWUfaaLl+TQs+C11Il5xeptj5K48bjuzLepF6B3Cim3uBcV3jIiBovGsJYIVYRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B3Q8bY6vFoC0N92uiPTF8E4HqyZq2Z3nBF+KxmjvUQg=;
	b=LK3V+YcnIfwqNpKpEcR23gnKUUEysyEJdXTJi9NZebyGDOtUNXkYZogPNNOVlyY7m6aB
	 3dgVjCOStLW7mchIz+Fx8qlFTsQNLzOjmTPO79/Y4dT34z0cPcwyN0OihOa1NeJRQdzhj
	 3b9OpodNB7bQMM8X1xRLyvWid+fR4nZtIswHbGmGdRJhkM/2VThvMEY/QVmeQ8q4f3Ocm
	 VMT3rn0M1yURH22VaKMyim6/exSK0gfmYmL2l+MwDvVg8lVrmm8Ycqyr21YXcr9TupWFj
	 sYXZ+roR2k8rg6xaJgQ2MmC5Vwrt0mT6fGrW+RT3DQL0jpF1qr4jBcxvA5FZG2o4ZQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7IjwHuP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LILgAt2I;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB554606A686
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB554606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7IjwHuP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LILgAt2I
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBqkSs4026049
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:51:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=B3Q8bY6vFoC
	0N92uiPTF8E4HqyZq2Z3nBF+KxmjvUQg=; b=F7IjwHuP58eDv1E9q6lZUTyIii8
	RoTDu+ulQxd50RVctWzXTd048EQCjCgE+eB6V186jfEhzL+JZSuA3RPaZ6w89N0a
	u65WZmmMTufZuHD1ZslYLmzY0C6Npwx1o5HKWNviCS/2lFBpYrBiK0zcXu1JyJ+L
	Y+g4/6UzsmQOoMEUpZl4KkMF7iyfvF/UfRImsdjiYbiD2N1+oHiLgKIx0LJmPMy7
	FZV+pkjIOpjYxibbqxcFjtBlbO32g/MdFuYDie9Jr0H2NzE5MQjSbhfsvc7tN60D
	EmIaMYIfMN+cvJw1XblQhCHXmVqe+3obyKU8P5vhQy/S+gpappYDWyuL8cg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4junverhue-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:51:35 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb9ad93808so5252774a91.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 05:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465895; x=1799070695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B3Q8bY6vFoC0N92uiPTF8E4HqyZq2Z3nBF+KxmjvUQg=;
        b=LILgAt2ItARCQD2z3hwWq2B7nGK2EsOP0BKDaeEfGlnkPAt2IcKl2XxwxuUFbjw9nz
         h+YbDmgt/UokEPzEkurY/ycCziR45rqdoJHkjkGLxQCXyg/ojbwPCju83niGlrHn6suT
         UK0KVN0jSQuk3TnAUHno8uBIFDhWGDyH/oSdWFRtkhyD0urt7wpJcB1hof6iHUfNL7Mp
         PCAKlM0Zl8IgSAiWaUUPgljy6dpLbbNcTwh+Hs70OglT2XUNmoGtOai2Uy3QvjUFVm1A
         BC6GgNg5bF539T6AgTRDyfdTWFrsWyYxzoOMs18jVjBpGi8grfMzTUwr7Sz/Uy5LizvT
         +oiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465895; x=1799070695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B3Q8bY6vFoC0N92uiPTF8E4HqyZq2Z3nBF+KxmjvUQg=;
        b=OrWVPtWp9zAT+U8h6ofDta6VyCn9zuW4sGTkeUyI5vS/BSQigCmsZMwgdkPKIKFY4N
         +vrVz8FK60OnLlMrKCzalLa3OmFFQ4d8zQqjxMnoToQ7CMiQANk25Cy2kLdggT6spnGW
         CP3BaggUWaP1DRBsFzSLnU2AlmWl27Rvfl8M8EUcEAuPviQosBPfrJusjh6jHR0ucJoE
         dP/0QbKfw3rpn397G5QO/PvA/MH+wLS1ZFMvcqKHHyB2bQFFtPPAvZt/vlicyegtQtal
         Njb/g/GwGe+O0QNE5scKcu5sce+z2QH7cyYzpMpLLsFl0WTs1fbP1WbsBLqqBvkTeccg
         mQfg==
X-Forwarded-Encrypted: i=1; AL+hErERne5us1PWeyUqvDoK/zHfGbuq+yWqTuOLaCPTiiq0nSCpQsBp4/5iGs1Ex7ky3KFK0JYJ2Eno5S/2@vger.kernel.org
X-Gm-Message-State: AB4q+uHXfsbTnSHpI94hK9OYxjUP3vRoLm8cy4St4luv/xIEPEvTBKC0
	PkKb8N2d6UB2G+fOkQnma9WMVbm2Ymcv7JJtmfuKgvpQQ6eTrok4+bloGzQrOOvaQagdJYDjF3S
	t+CDPkZySF650ox9bU+G2nwspY+EOY8xTpoklh7u91yDBN2LBGP8NM5vtgR3+3595
X-Gm-Gg: AZFdTZcxgYMixnTySAyroDh7td0dHji7K25hFTSSarbBt7ilneNwa+jTByIJjwR+MeN
	EqQL2Dvj+m9yhPOLFm0PVa+caY//3T2N8b9Rr8Zt/OTzie/eqCf3urZvaE1g5Q5cM72jQECUv/F
	VHAEybM5A4VpwYsCU33oTDHma13bdetEMsMZPgiptSzK6FqBcLbZxIzEpcQNlesBtJyzQSQktnT
	tOxvW4kIScrd2EZjZl4utXW7ufeFW77FyOqtWGMGcmX3T/VUdQzET5OoFJEBn6ZrUajNlgpARWu
	ngpni5eh1jupTo90qjZRFQTg/64ZiVQjrInR5LBfPVOhoHkJuFrN2Gvak8Ipr+H9wNYxR21gYTD
	my6xjqnAeNYDBG3f7gOhF8ybXxpMVRG5dwqtN9Pkfgl4r1gKTtHT7DBNNcBiizVq6RO8ke8H2d/
	LhldrHmAJ+kenwOAU=
X-Received: by 2002:a17:90b:588d:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3bbbb441d0fmr10673574a91.14.1798465895147;
        Mon, 28 Dec 2026 05:51:35 -0800 (PST)
X-Received: by 2002:a17:90b:588d:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3bbbb441d0fmr10673546a91.14.1798465894507;
        Mon, 28 Dec 2026 05:51:34 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm5919130a91.2.2026.12.28.05.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:51:34 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com,
        Sriram Dash <sriram.dash@oss.qualcomm.com>
Subject: [PATCH v7 2/6] dt-bindings: usb: Add qcom,sa8255p-dwc3 for firmware-managed resources
Date: Mon, 28 Dec 2026 19:21:11 +0530
Message-Id: <20261228135115.2721732-3-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=P42vFSAu c=1 sm=1 tr=0 ts=6b326967 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=pS_07ZxXQ9ucwXbB5CwA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: AlOyAHO9PyqWyxKMRThY_6CXq1HrHR5j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX7iNybkdNwCk8
 eThrFpupKtrMKG/gegamwBpjyFhfOGCn6lYrxmOoBOUp4jz4KwcsYWELWW4LcKpGO+VxcC69usj
 3D7MKZy4zbHRz9DyZVGiwVqC8lb8/aGoZJP4tSfL9vMjQIRy/TDG5amGErU5aJvs65VvDMwpmgG
 KzstTeHA0NPUg2xmgiff5yVpuBfIM/8zBLJiZBomidE8fZeQXDMsuEgnz3PXIo6M37nVX8psur8
 nCfU8of30VpBTh4sI/jctsntMuGF8XldWVjNriE3uaDHiKZGo+I9zMNQyb5pq7HbPeFb9j4PHvf
 1+Cni/s/BytVnRrwoDfFPKr1aLu2bP/vXSITE54Piv0/cvtEUJVorvKfJ6hNgucvelrkPlreyVd
 y9BruwniimRVneSE1Bt9oeceCkR5wJCHZpeRymFXqaArH1cRW6mQxO48MfBy45QTkIxtbicCxxL
 lSXrCXwwLXPNvYVCXww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX1PPmWLpTg/59
 uWPRCO+s6MSM4XcdJgcEBTiWgKcIA94stQ82RVrn7Kg+tvd2nOtz7DEbNMprT0cr4N7X9I6f/iO
 78GYz1kvAjuLCj6tJM7r72iiAhN8fGg=
X-Proofpoint-ORIG-GUID: AlOyAHO9PyqWyxKMRThY_6CXq1HrHR5j
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 priorityscore=1501
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280054

On Qualcomm automotive SoC sa8255p, platform resources like clocks,
interconnects, resets, regulators and GDSC are abstracted and managed
collectively by firmware.

Add a new binding file for firmware-managed USB controllers where
access to these resources is exposed as two power domains:
- Power domain: Controls power supply (GDSC) to the USB controller
- Bus domain: Controls clocks and interconnects for data transfer

Controllers with a SuperSpeed PHY have a USB3 PHY and the ss_phy_irq
interrupt, and high-speed only controllers have neither, so both shapes
are described. High-speed only controllers also select the UTMI clock
as the PIPE clock. The resets are optional, as firmware resets the
controller when its power domain is cycled.

The binding makes power-domains and power-domain-names properties mandatory
for firmware-managed platforms. Clocks and interconnects are managed by
firmware through these power domains and are therefore not described.

Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
---
 .../bindings/usb/qcom,sa8255p-dwc3.yaml       | 187 ++++++++++++++++++
 1 file changed, 187 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml

diff --git a/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml
new file mode 100644
index 000000000000..7a622a97ae6f
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml
@@ -0,0 +1,187 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/qcom,sa8255p-dwc3.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SA8255P USB3 Controller with Firmware-Managed Resources
+
+maintainers:
+  - Wesley Cheng <wesley.cheng@oss.qualcomm.com>
+  - Faisal Hassan <faisal.hassan@oss.qualcomm.com>
+
+description:
+  USB controller on Qualcomm SA8255P automotive SoC where platform resources
+  such as clocks, interconnects, resets, regulators and the GDSC are
+  abstracted and managed collectively by firmware through SCMI (System
+  Control and Management Interface).
+
+  Access to these firmware-managed resources is exposed as two power
+  domains, one gating the power supply (GDSC) to the controller, and one
+  gating the clocks and interconnects used for data transfer.
+  Both are SCMI power domains that are only switched on and off, and
+  neither carries performance levels.
+
+  Controllers with a SuperSpeed PHY have a USB3 PHY and the ss_phy_irq
+  interrupt. High-speed only controllers have neither.
+
+properties:
+  compatible:
+    const: qcom,sa8255p-dwc3
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    minItems: 5
+    maxItems: 6
+
+  interrupt-names:
+    minItems: 5
+    items:
+      - const: dwc_usb3
+      - const: pwr_event
+      - const: hs_phy_irq
+      - const: dp_hs_phy_irq
+      - const: dm_hs_phy_irq
+      - const: ss_phy_irq
+
+  power-domains:
+    items:
+      - description: Power supply (GDSC) of the controller
+      - description: Clocks and interconnects used for data transfer
+
+  power-domain-names:
+    items:
+      - const: power
+      - const: bus
+
+  resets:
+    description:
+      Controller reset. Optional, as firmware resets the controller when
+      its power domain is cycled and may not expose the reset to Linux.
+    maxItems: 1
+
+  iommus:
+    maxItems: 1
+
+  phys:
+    minItems: 1
+    maxItems: 2
+
+  phy-names:
+    minItems: 1
+    items:
+      - const: usb2-phy
+      - const: usb3-phy
+
+  dma-coherent: true
+
+  qcom,select-utmi-as-pipe-clk:
+    description:
+      If present, disable USB3 pipe_clk requirement.
+      Used when dwc3 operates without SSPHY and only
+      HS/FS/LS modes are supported.
+    type: boolean
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - power-domains
+  - power-domain-names
+  - phys
+  - phy-names
+
+allOf:
+  - $ref: snps,dwc3-common.yaml#
+  - if:
+      properties:
+        phy-names:
+          contains:
+            const: usb3-phy
+      required:
+        - phy-names
+    then:
+      properties:
+        interrupts:
+          minItems: 6
+        interrupt-names:
+          minItems: 6
+        phys:
+          minItems: 2
+        qcom,select-utmi-as-pipe-clk: false
+    else:
+      required:
+        - qcom,select-utmi-as-pipe-clk
+      properties:
+        interrupts:
+          maxItems: 5
+        interrupt-names:
+          maxItems: 5
+        phys:
+          maxItems: 1
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    usb@a800000 {
+        compatible = "qcom,sa8255p-dwc3";
+        reg = <0x0a800000 0xfc100>;
+
+        interrupts-extended = <&intc GIC_SPI 349 IRQ_TYPE_LEVEL_HIGH>,
+                              <&intc GIC_SPI 352 IRQ_TYPE_LEVEL_HIGH>,
+                              <&intc GIC_SPI 351 IRQ_TYPE_LEVEL_HIGH>,
+                              <&pdc 8 IRQ_TYPE_EDGE_BOTH>,
+                              <&pdc 7 IRQ_TYPE_EDGE_BOTH>,
+                              <&pdc 13 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "dwc_usb3",
+                          "pwr_event",
+                          "hs_phy_irq",
+                          "dp_hs_phy_irq",
+                          "dm_hs_phy_irq",
+                          "ss_phy_irq";
+
+        power-domains = <&scmi_pd 1>, <&scmi_pd 2>;
+        power-domain-names = "power", "bus";
+        resets = <&scmi_rst 0>;
+
+        iommus = <&apps_smmu 0x0a0 0x0>;
+        phys = <&usb_1_hsphy>, <&usb_1_qmpphy>;
+        phy-names = "usb2-phy", "usb3-phy";
+    };
+
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    usb@a400000 {
+        compatible = "qcom,sa8255p-dwc3";
+        reg = <0x0a400000 0xfc100>;
+
+        interrupts-extended = <&intc GIC_SPI 442 IRQ_TYPE_LEVEL_HIGH>,
+                              <&intc GIC_SPI 444 IRQ_TYPE_LEVEL_HIGH>,
+                              <&intc GIC_SPI 443 IRQ_TYPE_LEVEL_HIGH>,
+                              <&pdc 10 IRQ_TYPE_EDGE_BOTH>,
+                              <&pdc 9 IRQ_TYPE_EDGE_BOTH>;
+        interrupt-names = "dwc_usb3",
+                          "pwr_event",
+                          "hs_phy_irq",
+                          "dp_hs_phy_irq",
+                          "dm_hs_phy_irq";
+
+        power-domains = <&scmi2_pd 1>, <&scmi2_pd 0>;
+        power-domain-names = "power", "bus";
+
+        iommus = <&apps_smmu 0x020 0x0>;
+        phys = <&usb_2_hsphy>;
+        phy-names = "usb2-phy";
+
+        qcom,select-utmi-as-pipe-clk;
+    };
+...
-- 
2.34.1

