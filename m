Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603433;
	b=zVSpnOrj9W78Fn/CWsnaCpjhKc16yO/xbAJHjIpyCFdvjUFWciKfj9xVTKDHUOa612Iu
	 ifcmonK/nIrOtXLoLJ9cjxG8oruKKbHEcC9PJJomuzmaK6sCsAg2jfJOfIT9A50Y8Uc01
	 u2gXVIYPWD8rEcWn7djRRP5rb6o8+DvxraBbJLt3zi8/lVzy0MEfkNpTHMUntMWMyOq6c
	 c5ENTAMn9FVBDm5hIe4Wb+ZyreaWkduaX/vK0j6+oHDYnV2NW7K0iDk+wUkl5lU8g1yA7
	 JGm/0C62HAXSGqtwNdcUPe5fN6cubedJcUzDFvrwr1l3DYi+ZMg7DHc7aGmgb3GE/Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603433;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Zl7atQMVpkxcl16W/81BkUgXWYkezc1lngvp0hTmjbw=;
	b=14cxO5mqaHMNsKHW4N8ZFaMXv3Jkao/0ZL/ziv6OIf9g66DAgM7mrcyYUXkooUWwI4k6
	 Au9XbmxHG8xgc25UMUhA4xjMbGVcLryEd69l34urfReqoZYt4vlnehOHUO7E+dCsCB+oZ
	 43Q1uYZ3w4RdToXa8Ziz7oSQS+8bP0BDwoYUWy7ye3wXvH16A+9PJZ1sAt/uf80NfzdpO
	 +8yVstCRJRsH/RRf41i++2NB4YCE74n/yuhFmFU2TrWkaPTDo7zpl0rkG4JLDDo0xVRN9
	 g59vvJ6qnmKKYAzGsjVMda3idAWKfXdgRV/wWBLjV5KPXmN62CYRDPdSBTM0hRV+o/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SYOrBoSU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cki6ggpt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7091D606A334
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7091D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SYOrBoSU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cki6ggpt
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfs8e2454446
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:17:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Zl7atQMVpkx
	cl16W/81BkUgXWYkezc1lngvp0hTmjbw=; b=SYOrBoSUmFlhYwES2eUUI3MAXVO
	pndUq9jJ8C9sJKsX6U40hXAd842yL2PN+ksZ0p9/drFIDl+QWERrFsmusTuSKLfX
	5Kk5PTtmnzyfP0Decs44dSUzBzDdD/f0zhzPn/QyWUazKzC20EIXRFQ3E/XbgLhG
	FAnRxA1P2DG5YOyMEwjgdBxuLnTXBpeus2EF/wSZNhQiiXLZeqbRTvoX3Pe4J7qC
	XSkkIyl1MQOUMSgWWJ42A7czkVAYYFKs+Ii6ZQll/iZb9FK5adqy3ROmA331m5rc
	cZOUVMs68l8xNJV+iTNpjgV+J7a6w51oIcM+HrYf+DWIUs17RynQEs3vn4A==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp1wya-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:17:12 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2deae0bbcso246469137.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603432; x=1798208232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zl7atQMVpkxcl16W/81BkUgXWYkezc1lngvp0hTmjbw=;
        b=Cki6ggptsrDdED/vRI5m+QUHuGhaWOoe5EXwzTrriFKWDYa2BESDhtIQFylcSW49PI
         VXK9wbuBZJhrBYtd3OSxR6fXEfgRe1otpYan4nPnLPLXwXuYOzcjp+oTr9faJPTrkJUY
         X6m1mu1dFf5j7vfeQEGMNYoB6Mr4T2ZK2cynmPVZnol3vskR5iRzoHVG4MSTYxVc39jK
         TCq8SFCLWwWmSBM48qPUnvnBTf+qCqoBm56aUTvl3oNbJB0aHr2r/ifXlRfUEGiGGT2R
         O64siib4o2Z+gBwIE0tHOKE43l1h+MieG6AorkGhjoSUFQqCATHze1EhMQNxC+CQWlJr
         tNAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603432; x=1798208232;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zl7atQMVpkxcl16W/81BkUgXWYkezc1lngvp0hTmjbw=;
        b=gUGlcX2e/L/tMEmtyASokw4NgNBW9N4WxOt95uf/yzJnfRlf4fTuhvmexWDAjeZbh0
         GSJqFmrGDcVxoMTGQJqkRD1QDzCBmnDVLSF1WTjATJBSeJx3zBLFt0Y5BMFcG+Ehphj3
         b+hagewldoKGp1SvDzPBILlG97UUWOIPvOxQfnOTpXouXrzFNcqw0dlL+JOkMWswCbun
         ep+iOPtvB2HDD4h1y4ffI4r5X4E16MzOiTzufQrsOxYGoK0DhRp5EYZDALesjf2+Dpj9
         GDGnYXWQMR6yFEONS59EiED2vD6gyLX9/aVZnxAGdk5M4k3qHDlIuePxVVu/eNrv/453
         98Og==
X-Forwarded-Encrypted: i=1; AL+hErGTzaSQrBgkBFShirn0mlvmDSfGRNsLqaZa+QP5+0n7hh6oSXTb5KXHQEzazRhwWs/kORYSz3W+ObbB@vger.kernel.org
X-Gm-Message-State: AB4q+uGA2tAfYaJxGAiLGGz6q8LfPY9+AsPsRt0x8YvzFcqfz14qJzu4
	NOH6ZXrcpLH1u76iY9911hvujjza1wxtC9ZsWpqoBQNBzb4KlIJW2Ofa3ugRfQo2Oc8v8sFOWDP
	NSOAZYKQSBvIydNPL/iO3XgJiWEuvLb67qWsdhmQYqnrD0dvM+Td2QR/gyaSQHfYx
X-Gm-Gg: AZFdTZeyqY+OgYwOfGoYhhHlzSYFJBCegBpLFRADNWHkyFFQ9NOEnHj7YrK1tMKB382
	mPT8VL4jVnsrymktzno8rYXdp+6HKj7tNnPjKAW+wss9MUGkuVoGdSm4NdDOxXIw7JnNkK4jjem
	bFePP6TSN5vmxBndlnjxJ+IhylKF9+gvQlMCwN2In7dhUINek+bmLWF9ZUbgE3g4fpgmKL+7Tif
	npWCdLqTZdhSZbYUIIr/AO149IZ1G3949I5QVDkhVZKdlAYvrJBI64AxcR0LsMvlh70sXb4ABvC
	+X1XLCIoXhIVRpTFAs4Yu6T8fjLKjHMGxpBy6hlockEclmmhhA9Pr4guaH/lzVAjMR+1HWB0JgA
	AnrOmRi/HlG1mlopU9PS8K0piAErqmcn3/Mwe2mSxlLJDsRHDHDZuxzwpU70XC2O8N6IEKW1E5A
	kcvqDUK0L4
X-Received: by 2002:a05:6102:3913:b0:7d2:cc5a:f0bd with SMTP id ada2fe7eead31-7dd7cf93939mr653242137.19.1797603431592;
        Fri, 18 Dec 2026 06:17:11 -0800 (PST)
X-Received: by 2002:a05:6102:3913:b0:7d2:cc5a:f0bd with SMTP id ada2fe7eead31-7dd7cf93939mr653184137.19.1797603431067;
        Fri, 18 Dec 2026 06:17:11 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:10 -0800 (PST)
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
Subject: [PATCH v3 02/10] dt-bindings: interconnect: add the Qualcomm SC7280 Titan camera NoC
Date: Fri, 18 Dec 2026 16:16:56 +0200
Message-Id: <20261218141704.3506896-3-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-GUID: VWzSyXD_8ZjRKc5mtEuORScr-45k_KoS
X-Proofpoint-ORIG-GUID: VWzSyXD_8ZjRKc5mtEuORScr-45k_KoS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXymL2nemkrB6W
 MsJfI1lnBFnjIHqurd5B3a548pgVKpPpx7xqiwd1RQnAvJnE5PJjmZTKQhtKFagpXMgJZQ/Wyx9
 4ZsUjJDN6AAubtICFaVqM7Mpa75Zk2txdNZU3unKMn8EKzwYsiwp0Y1u84NaTc0kiMFMAyjqKye
 AaEquf9YpTkjL2iszph+P+SxrgTgm+6DJrEyoyAa0wAoJ3oJL4v4iWajebAyM1eKx9wQgZREcf0
 v7xrAGXiOVOpI8bSbWUYI8WzoiAN41rp3WoqJ5cg3AixFyep/zrF3BKfou5ifQcB3McZLpabbKh
 zVBXy2sEeTrfodANYArYnSgchRkfJbvE08C37GUI7riKTOJzZcFunQEYWBQwJhxUYOjK4iCPRZQ
 gNuT/8lt5WGEORfIc2Z1Dah9OsU+r9Ij2aHbnAzM8XkWWO88G8gzK0PvsrSOVMRiEZXQG7buohk
 cf1yp+mA+FwQPEj5E1A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX5KepX4eS4F40
 ickYb/BSTfeqDnTCJOSof7iRy/Fqgz5WQQGRLQAIzE+rsRm98ToAANGQtkt7p9UlmyaoHPvPqWz
 s9YJQdPgj4DN3aHnhOEzug3b0uu6FQI=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b254068 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=NgPdl7v4M63TEMipKm8A:9 a=crWF4MFLhNY0qMRaF8an:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

Add the Titan camera NoC of SC7280. It is an interconnect provider for
the camera clients, with one node per camera NoC port and one node for
the camera AHB path. Compared to SM8250, the camera NoC registers are at
a different address.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sc7280-camicc.yaml      | 147 ++++++++++++++++++
 .../interconnect/qcom,sc7280-camicc.h         |  21 +++
 2 files changed, 168 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sc7280-camicc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sc7280-camicc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sc7280-camicc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-camicc.yaml
new file mode 100644
index 000000000000..f8b3d5b2e886
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-camicc.yaml
@@ -0,0 +1,147 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,sc7280-camicc.yaml#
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
+      - qcom,sc7280-camicc
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: CPAS AHB clock
+      - description: camera NoC AXI clock
+
+  clock-names:
+    items:
+      - const: ahb
+      - const: axi
+
+  interrupts:
+    maxItems: 1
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
+  - clocks
+  - clock-names
+  - interrupts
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
+    #include <dt-bindings/interconnect/qcom,icc.h>
+    #include <dt-bindings/interconnect/qcom,sc7280.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    interconnect@ac9f000 {
+        compatible = "qcom,sc7280-camicc";
+        reg = <0x0ac9f000 0x10000>;
+
+        clocks = <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+        clock-names = "ahb",
+                      "axi";
+
+        interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+        power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+                        <&rpmhpd SC7280_CX>;
+        power-domain-names = "top", "cx";
+
+        operating-points-v2 = <&camnoc_opp_table>;
+
+        interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+                         &cnoc2 SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+                        <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+                         &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+                        <&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+                         &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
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
diff --git a/include/dt-bindings/interconnect/qcom,sc7280-camicc.h b/include/dt-bindings/interconnect/qcom,sc7280-camicc.h
new file mode 100644
index 000000000000..44aa3b00693c
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,sc7280-camicc.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Qualcomm SC7280 camera NoC interconnect IDs
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_SC7280_CAMICC_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_SC7280_CAMICC_H
+
+#define MASTER_CAMNOC_IFE_RDI_WR	0
+#define MASTER_CAMNOC_IFE_PIXEL_WR	1
+#define MASTER_CAMNOC_IFE2_PIXEL_WR	2
+#define MASTER_CAMNOC_JPEG_WR		3
+#define MASTER_CAMNOC_JPEG_RD		4
+#define MASTER_CAMNOC_AHB		5
+#define SLAVE_CAMNOC_HF			6
+#define SLAVE_CAMNOC_SF			7
+#define SLAVE_CAMNOC_AHB		8
+
+#endif
-- 
2.34.1

