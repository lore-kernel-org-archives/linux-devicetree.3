Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318795;
	b=PWPCXFsldNNrdEVjBD3iwWYkjkG4xhIDuhC3XtIhlsM5qd34WzNuI4OgDraHExOILYNE
	 mXoZ1Jzs16aobC7yRkF8kaBpoU44KszkfJzYuutPIKKO4Wcdn1byFnq+qCC1aOL5MHNQu
	 eu5hEWM3aRCzKaPAwMjJSzqC/DqPGHGK1GKvx3u1GxJ2oB15VOpSMHi7nLxvWh1pAOPPz
	 pDfOv2CFzWstzIpu4lPcPTAiTVYHIh5X1sr5q9EnJ5FOS3vkMHKuLphdD2sAO8n3kM+f1
	 JFpO9YDSMOU45G9/qm7Q7TK+NEH4ygE8Q+udj4vpslSf0+DVsYx5YR/kqCMFJdCjAGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318795;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gYnwFKogrT46SvVhSCDl9Ipk1nEYm80fioowDbNR7ZE=;
	b=qIRwYTHcUcClahn8FqlU7Mv64DXOJHDj1rlSUzjroOzsOLrH4Hvb+yYlJATeE2VC1lCS
	 bAEw4YfFDqytP42v9UqPrQv/oW6oYev8Uv3xGlYXg/r9cAxPXfmvx2ylruaC6mvOzJ9YH
	 fR/53PApFJsUEF1E+9IyNFg/p3v2lfRqaClql33NMusFJQh2nLq/Hwax06IG0KdaOO1w6
	 /SetGpHtf2fVq0yAKH/NJoCtsYAUBD5iN5XYaaYmIxESplLxCLrS8Vja7iMismqnHx+9o
	 B404TjRpGjcu7nmcfoF1BgG3XaBdKODfle3OCsyANp7C9h6ZmMAXurNMV5bIwZBtuKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DmTMUePF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QxgkJBUF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B69606A331
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B69606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DmTMUePF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QxgkJBUF
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GIO42763110
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:13:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gYnwFKogrT46SvVhSCDl9Ipk1nEYm80fioowDbNR7ZE=; b=DmTMUePFDTZMxs94
	+mzEfoc0dA3Je8iBrpeoLfTxKrmUeOPTDjKoN1qDnkt3CNV4heFGAB+APUXn7mrZ
	JCCy85lxGmUrmK0lU+pkFHqLCKxRmbqEiLwZCVfpUSrLKv8YiqBtrQuyLIr9dBsp
	hcLEthO1ZGVYECwwAKzLoIMyxpMV+UwKMh0QFMzaMR2B6oL83DjZACayWKAGqrxZ
	C9VV13jdtinOtJnAZ+BywI3OXfRgWEbJWzXBiziww3V4phlche22RRaeykP+5+MU
	PHmhoBXhyU4xDVoNegDX3dZKQyL/l1Y2nVLXJQjIyKcxHS0JNgOyAJ8RBA2zovhx
	y/jzLw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5s9vn1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:13:13 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b8b92e8480so585572a91.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797318792; x=1797923592; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gYnwFKogrT46SvVhSCDl9Ipk1nEYm80fioowDbNR7ZE=;
        b=QxgkJBUF83p/B5aHsClzHEWXrCePXH9YbEpDWnIdNVfQZnb/pW72nYJI6cvSzyDc2G
         4AgRp/zxsywQDxlZnOhbWaLW+onmY+0aRqFs8/xv4hSg893h4Vi9JegX743on41A/MoP
         jTiPKRAYDGTe0zbANXlfpZnNmrW3LgvKMHPJGv/1dumjqTm3w262dIqD7+Bh35WdV1qR
         O/VTsM5BLP0FzUkjJwmA71a+kI6/XBJEl5ZlwgYhP8y7LZMmS4Gi64UxdPmz1j66RsR9
         aBxoPYtQ4pdzadL06cl7UPBicoxqmmsp6x99N+qEoyhsOjer04K/GR4tDxwtqCfCAwEX
         PjFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318792; x=1797923592;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gYnwFKogrT46SvVhSCDl9Ipk1nEYm80fioowDbNR7ZE=;
        b=2EL7S9cRHghpHSbPMkodcT1n7fU4Njs1SsUYAZJYDhYMHXB7MKgd/2pF2lbZAFi2Vn
         Z22OF9vfpcQnQXzTDfEE9mxMfQ3UwpZFfSkooHC/CRzMY6DA/sIM2t1ZOp0GGkVRQEP6
         btwgUVhwUhsPB9ZWlFyS/iULiA77/Wc616pY2FvzE4axfTmLkbNRhHmFjx7V/PfRA420
         VVnyWH7OqvddWGWMPUNV7+h8B7hWb94er1V7nK8hPSNFwTEzq1uaU+OUmE/RJo8r435+
         WygOHYVNlyO/xZYmU3mMU6tfgs1zsuhFNgvyvImy1Ho5ss+3S1ULcV4XriSbwpcqYQjo
         4Zwg==
X-Forwarded-Encrypted: i=1; AL+hErEiJPkCtevsjkgZrT5Q25S0/ZQCyrTmkislq7K43cKDj+bhNGS/QRerVGqSDbrbG6DW9Ki9+RlOZ8Jx@vger.kernel.org
X-Gm-Message-State: AB4q+uG/pj7vic7B/ocojiOH1D4ftCgphZTV0s2Ff7BZxoN2sx1xhBul
	yJvItDjlBc4HaDWZQaQ/nYXg/BO/Xh46zZNLj5+vD7aHg27ZvVOpgrUmvJqRrhYQrpsxedvqwxI
	eGq4XwUnB2A/b+VXBmCo0ZKAjkEgwtewgZ+U2uTY38h/cJHF6Qq0fRhc/5IYLKd3k
X-Gm-Gg: AZFdTZfXtJ+nGsmoBONgoYeysUgSgM+CmZrB8ypNN6lz5fh/64NTiOO0SARJU7srS8h
	2uLQAdZ4a8PUIifxJ2GY2uhbyqzFLd7uVuBQshngCJqZq7UCp3Uz6uWJ4fJ+8RiGN4Y6nnfDsoQ
	cobAq2XhhwsrEdBXMuHdld7rpWSQ1YsA5RJWMVBc9e9/v/W86Cz7BPn2nZf35XQRpUxoJfAHpVJ
	6PlzIviCKvgDS3ahjqTlYKbJEfwR7P6FLn3yNINu3DoA/k49EwzsJm/vRsDq5Ul4h9AfOJKSi7e
	VlevU0xIjNNqFIYKoiDAivCJzHEMdxe2Jce5424o6iWXw7yzmao6F4CHDwClMGMla8G5JrnJisw
	WlWBh9gng2Qn7RUWL46+fC09jVBbv+5pmtIBWwbEqzz7Dd9/ZuDD8HrzlSL98Q9aCl8/vgZSYyL
	vF
X-Received: by 2002:a17:90b:3845:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b9312e7a60mr1523522a91.10.1797318792407;
        Mon, 14 Dec 2026 23:13:12 -0800 (PST)
X-Received: by 2002:a17:90b:3845:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b9312e7a60mr1523485a91.10.1797318791843;
        Mon, 14 Dec 2026 23:13:11 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm1995588a91.16.2026.12.14.23.13.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:13:11 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:42:43 +0530
Subject: [PATCH v3 1/4] dt-bindings: display: bridge: Add Parade PS195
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
Message-Id: <20261215-mahua-hdmi-v3-1-be6111fdcc8e@oss.qualcomm.com>
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
In-Reply-To: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797318777; l=4356;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=eI0KnUMrg/Mk9bROtDsdoAxmbOl8ExLlhlZ9sOHMXmM=;
 b=3NdCOvWHj1Vtp6oS/TKTn3/pbw83FXJ77COHgnYfIq9PaN+9i+48SKvcyc6JYGxNjH4v+d+WL
 dO5YfK0z+ExBLizKV9QCU7khlp1OaukKGEXYIvkpAdad/u+oXZb9aFI
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfXz905QsJpDAjG
 rGht9O4EPt4rvJW0tjyJ+BP7t14I2EgE+yBN5j2urcOmz2wHpfs0TXqLPTFjPOK9WNlBwwjIU8z
 hfrD6e74my5m8pCrQkKlbyf0dLPRoP8=
X-Proofpoint-GUID: 6sGwPIknZKrDS5qpPFVihfOaP_shPD4i
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20e889 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=e5mUnYsNAAAA:8 a=cm27Pg_UAAAA:8
 a=9e7qC0O8hlTshWeg44oA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=sptkURWiP4Gy88Gu7hUp:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: 6sGwPIknZKrDS5qpPFVihfOaP_shPD4i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfXzx9XArYPDFZ0
 OKsDMBlFN2T6HBftfvmirDOIVlF5SoRbr+/yd3hBtioNyRvlACA7laZvSU6q8jaGZf6pe5B8Ati
 ql8O/Y21FZR45Wgk3xCJEpYymb5rktcpFDYonHqch7UJ44c7y3TnGhKdXmrHA2kK98cMNkM/Y1R
 M1E5OmbVs+U48phjtLF97o92vOQDZg+koxisAvLLU412+HTQZ68neQPOj9SXnkG+MPNm8RZYOXW
 5aambf1BmdrDzF2CK+1kYI73/brrYNOyTbZ8RCm10sWN6qQG13/a/kH3KiY0+W36ScWGT5o8TCA
 Mob/e6oXHNcFbXahwR0PeMIAAC9dsJszudFipX6IUq3cRCyxO7Nl09WWyviwkpzNwh5x59qbcGg
 iNsmzsH72ETt+A7725FQtAfsd1dS6Cmdws+mS1vh9//NxOsDkW/vJbngYy5IwyqPHu8J+t6b+CU
 BF7r5fPSPWOKmoiGcvA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150028

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Add bindings for the Parade PS195 DisplayPort to HDMI bridge, describing
its power supplies, optional reset GPIO and display ports.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 .../bindings/display/bridge/parade,ps195.yaml      | 111 +++++++++++++++++++++
 MAINTAINERS                                        |   6 ++
 2 files changed, 117 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/parade,ps195.yaml b/Documentation/devicetree/bindings/display/bridge/parade,ps195.yaml
new file mode 100644
index 000000000000..b7484caf93b6
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/bridge/parade,ps195.yaml
@@ -0,0 +1,111 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/bridge/parade,ps195.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Parade PS195 DisplayPort to HDMI protocol converter
+
+maintainers:
+  - Mahadevan P <mahadevan.p@oss.qualcomm.com>
+
+description:
+  The PS195 converts DisplayPort input to HDMI output. Firmware loaded from
+  an external SPI flash handles link training, EDID access and hotplug
+  detection. An I2C control interface provides access to the device registers.
+  Reset may be controlled by a GPIO or released by a board resistor-capacitor
+  network.
+
+properties:
+  compatible:
+    const: parade,ps195
+
+  reg:
+    description:
+      I2C address, selected by GPIO11. The address is 0x08 when GPIO11 is low
+      and 0x48 when it is high.
+    items:
+      - enum: [0x08, 0x48]
+
+  vdd09-supply:
+    description: 0.95 V core and analog supply.
+
+  vdd12-supply:
+    description: 1.2 V I/O supply.
+
+  vdd33-supply:
+    description: 3.3 V supply.
+
+  reset-gpios:
+    maxItems: 1
+    description: GPIO connected to the active-low RESETB input.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+    unevaluatedProperties: false
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        unevaluatedProperties: false
+        description: DisplayPort input.
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        unevaluatedProperties: false
+        description: HDMI output.
+
+    required:
+      - port@0
+      - port@1
+
+required:
+  - compatible
+  - reg
+  - vdd09-supply
+  - vdd12-supply
+  - vdd33-supply
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        hdmi-bridge@8 {
+            compatible = "parade,ps195";
+            reg = <0x08>;
+
+            vdd09-supply = <&vreg_hdmi_0p95>;
+            vdd12-supply = <&vreg_hdmi_1p2>;
+            vdd33-supply = <&vreg_hdmi_3p3>;
+
+            reset-gpios = <&gpio 0 GPIO_ACTIVE_LOW>;
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+
+                    bridge_in: endpoint {
+                        remote-endpoint = <&dp_out>;
+                    };
+                };
+
+                port@1 {
+                    reg = <1>;
+
+                    bridge_out: endpoint {
+                        remote-endpoint = <&hdmi_connector_in>;
+                    };
+                };
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 20f89db25d5d..150ba2a70fe6 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8764,6 +8764,12 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/display/panel/olimex,lcd-olinuxino.yaml
 F:	drivers/gpu/drm/panel/panel-olimex-lcd-olinuxino.c
 
+DRM DRIVER FOR PARADE PS195 BRIDGE CHIP
+M:	Mahadevan P <mahadevan.p@oss.qualcomm.com>
+L:	dri-devel@lists.freedesktop.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/display/bridge/parade,ps195.yaml
+
 DRM DRIVER FOR PARADE PS8640 BRIDGE CHIP
 R:	Douglas Anderson <dianders@chromium.org>
 F:	Documentation/devicetree/bindings/display/bridge/ps8640.yaml

-- 
2.34.1

