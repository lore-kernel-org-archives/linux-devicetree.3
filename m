Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035804;
	b=Uy4+zALp2flE53omy1agwhMUrlEyBx3QQ9odBJGfbCpbPm6ErjMZCK82cYd7F7TWgz9f
	 VNf4AIQ+1nh3seWa5qycftkWF6WRKIavlYgShcDVqYIwyD7eeH7eizLt4H5jceK/1EzA5
	 eIl8eH17xYr4hx48TGiKyLswRV+mwhQBk2J8ZQCWIJzYzy0NpKjxIYqqDMg8SQoFr/IBw
	 X+GuJBafcfXpglnlB0K8QwjXNSil3FcCr6qDtEOBjAcleLMS/iWuGRMF9y6xsH+MxaaAQ
	 AO3p3OyTK1iAYZqOJfThbcBZiKFT6XSRluGkzcPnX6zwFc2czCFc8fN99kzviaY8UAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FvB7ezT+TnvUgf5LBdCzbQGt7UPQq73zm7TpXe7YgR0=;
	b=yG/zb+DGPHJd7pv88oPhvTUa8wMikRcZ3q21DAb34OdlEnQSs15p8eHtDMnL0uAaLsdv
	 Ot6WBi3J/mNKxYBvDjj4CPcvJZfUjorpUh3V64fWWXm19yZUo2RTjJafTn8afVo8fk5l8
	 L+8YClQovYEEMYCHpPp31jb5qJCYkMeGCu5kG9g9N899fiCACGowF61INIHky8hL+nDHy
	 P6xaxAnAh7lsydfNZnas1BhVYAgc50c4joIwgsci7eWao+oL78oCFnohpRFz9SGWNkZyd
	 WgdgxvxtWXnvZZLHgs62xCcBIX1mC/pFSP4/B7GV3x1hWaSfYb4c8MDkZk3htvHuM0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ylk3ckFP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="RHZzg8Y/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53ACC606A68F
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53ACC606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ylk3ckFP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RHZzg8Y/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VAOF367301
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:50:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=FvB7ezT+Tnv
	Ugf5LBdCzbQGt7UPQq73zm7TpXe7YgR0=; b=Ylk3ckFP7+EhvEO6yGmIEAeFkyL
	nxeY5R81B0dDPPpn0JppknHX6pU0uKP7/o/xxHX4CDvVg05Za05CbBrAbTFUTGy8
	srnKKxLYAiRjRvZqSD4T3ns+6WFH4i0JAMoB/xVgmtiww4ZfSE3B9Q6Ih4aazK11
	rz7Ytb5pXJm76ZlNtn1rrLsPOBugYjdK7UJoc4zpGm+19jJMtHz1JSjPIYn2E715
	3619OkefkKh7RdMLTPOvWjKgB7ECia+IsI4ODSn91b7/jelDCgxf3lbApYvBau6y
	trapD1h/ruY4+lgI0x0LWgNB194ZAw6oLA3OoVqgYATCA8ly+25XTuiTVTQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1sqaa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:50:03 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5364f562140so190751401cf.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 02:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035803; x=1796640603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FvB7ezT+TnvUgf5LBdCzbQGt7UPQq73zm7TpXe7YgR0=;
        b=RHZzg8Y/+/9vcOPqH9MYBEaHccYVU6pKzbCNI92umB+swHSSWT6WCI7Ac5YceQdJhk
         t2UgvDsop8VTcF+gY2id5meIBk3TTcrIc/W4/5wklaF5TdvwZ/UTibhE9X0aY7p0mqQc
         3ANDAg/CKNYnRxSUBXahyYxOKPhDeBDV81/X2Xkz4oCxInZltdeQR+VpR+12s9vbg4jm
         F6+DmRwgvruzjZkq1ZyT5MSgw52UpLfD+nGY8h0dc9iRXJYfGwWeaguVrfsqsF3McMRk
         W68AHyIdjwxrR80NF/5k6f9XWRu02Eb/NEnwMEyKEptkLliRD5pIJkeE+zd3rzrPmCtY
         ajNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035803; x=1796640603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FvB7ezT+TnvUgf5LBdCzbQGt7UPQq73zm7TpXe7YgR0=;
        b=EknkqcS4Ju09bMdhM4n4yNNBqt0UXRZgQRfEOEQVrNnFVZ9BHzdOqdTuifkbiRFKk4
         Mx7Djm8HxbJ2zeZWy1fBmGa5rmOd7MK1ybqwMQjYKiOGtcUlcyvR/+r7kVXgY2lTw1ER
         WPAEGRTJLUhAG5wzpgtNSH6Krv19SyjfgVX3aN5WV0JYq6LDuP61KtBipFh0VJcYdCZT
         nzOCXDonTEWjSlOiImH4KweDerrs1OUTm3cCMOs59f46ebzd0kYyBgjRKHSas1AsZEX1
         hTmmGH2I5jCv7nKFAoXARS72fBQ9+K5N2JkKL3pw2eEJW4I3jGhe3a3L970cWclfexMf
         3veQ==
X-Forwarded-Encrypted: i=1; AL+hErGa/aV6c9F+zML2A3K0alVh6W3GOOzRyX4o6XgiQxQBvnzoLfzDD7iF0ZWFZJZde+Z7gPYesjt/qCHU@vger.kernel.org
X-Gm-Message-State: APuU4Z+uLP8t4h2As3Fzv+4meck6s5jhrBMLjCqlKD0qpQI7MudhpzeP
	tfzFoRL+SfLoKgkLygW495ETinjjSbIuyjzuywWUUvKw9N00DA42XL2H/90PAevgpOjKeVs9I6b
	yeNCONF5SFlJqHczQ3zSDyFYOX6uW2K7y6FgOnz+EASaXoEZ2it6Z/xvQn+LNz6cW
X-Gm-Gg: AZFdTZcB1cRTGy5/3aqcM1famq4EcOA3kL22D78jO3eX3+ZAR60uq6i81tG5U4oIsiW
	jwdaSVE/rOmcbt9Mv4nnEA51VK1WFUIk9S4lWYq2YzWXYdjn5OKStVIrSiT3blhgaA8eIOJ6MjR
	r05jMU2VV7/uVRMOChU1SLGlwG924dTSN2Z+M6DTe+9WGZE8S3lm6nR/2IKXE9/io3jgPapdzT1
	6zgen8HSR1aWM49Fhwmmmasom0XHwj9bg1wq5KpH/rARLD8Q9/oVJ69hzvC18VEIH5pnAFfbW2S
	nAq6ODRWl5CEOwq5Uv+baQev2735jB69K2Hq99j/FM+ILAwmjWAP6bFJsOXy/UEGgyAFDhMIUGC
	HP1zGuZRYWburz3iNN6EIpXHWGherZhyTZTkiYpOrTeVcqSjnJh9NbhrvaTD/r+VLhhI+RZuaEw
	==
X-Received: by 2002:ac8:5a0f:0:b0:531:2eb:be76 with SMTP id d75a77b69052e-55d6fcf94aamr607671861cf.22.1796035802722;
        Mon, 30 Nov 2026 02:50:02 -0800 (PST)
X-Received: by 2002:ac8:5a0f:0:b0:531:2eb:be76 with SMTP id d75a77b69052e-55d6fcf94aamr607671421cf.22.1796035802201;
        Mon, 30 Nov 2026 02:50:02 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.49.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:01 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH 02/10] dt-bindings: interconnect: add the Qualcomm SC7280 Titan camera NoC
Date: Mon, 30 Nov 2026 12:49:47 +0200
Message-Id: <20261130104955.1288089-3-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d54db cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=NPQDqd-LYjGnorX5ZkQA:9 a=uxP6HrT_eTzRwkO_Te1X:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: jdWb2m7o4nlTBHjXdGt9KRNOFLjTPHhK
X-Proofpoint-GUID: jdWb2m7o4nlTBHjXdGt9KRNOFLjTPHhK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX599B2xonbH/X
 W9FWRR8atUn/2WoJX5Zfj+9ww8wSpA6pnvQTqUHeWQsIdgzpc1rSfZv6PIAHnzzhsFIWzi6NzKW
 I7yWR7EUPkadiYPnwaQqTKd4ENprTA7AH19fPlKL2N71WvezCRyWEkV+vvqaIOU8pFNE8AblXJ3
 I1Mr8Mf0rQfptxa/2S1+f5D74mVjjyLrJxsvB2sY2fgCGHRu6UdZdpRSR3j84aQglXiBjWBqUX0
 GgzL6zadKFzGnh45apmFrdx+PwrirnzRQICzlFsczrWDdSg/2qJ3xaFlszgA76GLM0iWt1kjox3
 oW5MX1P/vL9gou+oXJHGFcWFSvAUA39A7NOtT7XH9T+PGVQNzCND7hBvHTHJNdOb9JtVdrkfLLZ
 XSjnExXB+aFKIqvMeAJ2+i3WUD3BjpuooeK4p6xyH5rw/1yNQx4fKiB670lWMwfGY2J0FfXWb7F
 WtaF4gjvibOxZL5wNtA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX/ypc2FxfWzec
 nHQHauo+DVOfkXDxXnLVUVIpJqVIqzUN7RFRHdGBM/CBgsvbzwvk3lfRMy7cNCeSIwxZjxKzzTR
 BeM3FQ+6GGcktJMhnh992lPVZ9IzWiE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the Titan camera NoC of SC7280. It is an interconnect provider for
the camera clients, with one node per camera NoC port and one node for
the camera AHB path. Compared to SM8250, it has no GCC camera AHB clock
and no camera core AHB clock, and the camera NoC registers are at a
different address.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sc7280-cam-icc.yaml     | 160 ++++++++++++++++++
 .../interconnect/qcom,sc7280-cam-icc.h        |  21 +++
 2 files changed, 181 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
new file mode 100644
index 000000000000..719b8e1ef577
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
@@ -0,0 +1,160 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,sc7280-cam-icc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SC7280 Titan camera NoC
+
+maintainers:
+  - Atanas Filipov <atanas.filipov@oss.qualcomm.com>
+
+description:
+  The camera NoC connects the camera blocks to the multimedia NoC and
+  DDR. It has one node for each camera NoC port and one node for the
+  camera AHB (config) path. Clients request bandwidth on paths that
+  start at these nodes.
+
+properties:
+  compatible:
+    enum:
+      - qcom,sc7280-cam-icc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: GCC camera HF AXI clock
+      - description: GCC camera SF AXI clock
+      - description: camera slow AHB clock source
+      - description: CPAS AHB clock
+      - description: camera NoC AXI clock
+      - description: camera NoC AXI clock source
+
+  clock-names:
+    items:
+      - const: gcc_axi_hf
+      - const: gcc_axi_sf
+      - const: slow_ahb_src
+      - const: cpas_ahb
+      - const: camnoc_axi
+      - const: camnoc_axi_src
+
+  power-domains:
+    items:
+      - description: Titan top GDSC
+      - description: CX power domain, for the camera NoC clock rate
+
+  power-domain-names:
+    items:
+      - const: top
+      - const: cx
+
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  interconnects:
+    items:
+      - description: config path from the CPU to the camera config space
+      - description: camera NoC HF port to DDR
+      - description: camera NoC SF port to DDR
+
+  interconnect-names:
+    items:
+      - const: cfg
+      - const: hf
+      - const: sf
+
+  '#interconnect-cells':
+    const: 2
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+  - power-domains
+  - power-domain-names
+  - operating-points-v2
+  - interconnects
+  - interconnect-names
+  - '#interconnect-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,camcc-sc7280.h>
+    #include <dt-bindings/clock/qcom,gcc-sc7280.h>
+    #include <dt-bindings/interconnect/qcom,sc7280.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    interconnect@ac9f000 {
+        compatible = "qcom,sc7280-cam-icc";
+        reg = <0x0ac9f000 0x10000>;
+
+        interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+        clocks = <&gcc GCC_CAMERA_HF_AXI_CLK>,
+                 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+                 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+                 <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK_SRC>;
+        clock-names = "gcc_axi_hf",
+                      "gcc_axi_sf",
+                      "slow_ahb_src",
+                      "cpas_ahb",
+                      "camnoc_axi",
+                      "camnoc_axi_src";
+
+        power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+                        <&rpmhpd SC7280_CX>;
+        power-domain-names = "top", "cx";
+
+        operating-points-v2 = <&camnoc_opp_table>;
+
+        interconnects = <&gem_noc MASTER_APPSS_PROC 0 &cnoc2 SLAVE_CAMERA_CFG 0>,
+                        <&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI1 0>,
+                        <&mmss_noc MASTER_CAMNOC_SF 0 &mc_virt SLAVE_EBI1 0>;
+        interconnect-names = "cfg", "hf", "sf";
+
+        #interconnect-cells = <2>;
+
+        camnoc_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-150000000 {
+                opp-hz = /bits/ 64 <150000000>;
+                required-opps = <&rpmhpd_opp_low_svs>;
+            };
+
+            opp-240000000 {
+                opp-hz = /bits/ 64 <240000000>;
+                required-opps = <&rpmhpd_opp_svs>;
+            };
+
+            opp-320000000 {
+                opp-hz = /bits/ 64 <320000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>;
+            };
+
+            opp-400000000 {
+                opp-hz = /bits/ 64 <400000000>;
+                required-opps = <&rpmhpd_opp_nom>;
+            };
+
+            opp-480000000 {
+                opp-hz = /bits/ 64 <480000000>;
+                required-opps = <&rpmhpd_opp_turbo>;
+            };
+        };
+    };
diff --git a/include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h b/include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h
new file mode 100644
index 000000000000..4c7721fa503e
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Qualcomm SC7280 camera NoC interconnect IDs
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_SC7280_CAM_ICC_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_SC7280_CAM_ICC_H
+
+#define MASTER_CAMNOC_IFE_RDI_WR	0
+#define MASTER_CAMNOC_IFE_PIXEL_WR	1
+#define MASTER_CAMNOC_IFE2_PIXEL_WR	2
+#define MASTER_CAMNOC_JPEG_WR		3
+#define MASTER_CAMNOC_JPEG_RD		4
+#define MASTER_CAMNOC_AHB		5
+#define SLAVE_CAMNOC_HF			6
+#define SLAVE_CAMNOC_SF			7
+#define SLAVE_CAMNOC_AHB		9
+
+#endif
-- 
2.25.1

