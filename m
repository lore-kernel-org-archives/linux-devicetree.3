Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603431;
	b=oCzAIH4kzwHVRkRIC9na5fZW+xC6mJt57yPfDNP16/0wp80ML4y2LRcyu3NJkevR2XLq
	 F3WhR6ovWw6sZaz/P7kFS0bOoP9edOCUv0y71zx7nUFGg/51qHtg8H/a3/V6Oo2T8PM0H
	 RhJIPiKAPqES7YiKBQVK7rWDonhZERAa5AkWDRxqw6agz3rX9rc9+MVjQaIHNbVcR1HmR
	 /nPbrJxBN+WNlLZ4dtVvtjttV/wI7/YVpm39SygFRrtycWyAjeMQaxRAV8/vVSv/v84fy
	 EXlvtH1PwtD5TOY4KA2dDTvJlIJevQvzgLYWXg08UI4TeeQSsFj52AfItnw3vm9tJAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603431;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=udiMIiX2WxAYK9z5L1TNhHye8k6ejw+W0Mk6nX63fL8=;
	b=r2W1l06hSdyfmy3VAV8tvmXKLcrNg2qxhCgt/C/V/pziSxHrTnmoWiAhly6L9lSo9Rvb
	 1MJQPCKMnmu56WF7Qv0FYRnF3VQrP4hwVOSqtjU2qWYq0aBLOW29srwPx7zkungDA0luN
	 ID5UIq6Giyu/OvLWTpjxk9FZW1Tz6BCT4fXk8M24eM3THtzwhS5ryjiG7AN0EsBZKICcl
	 IzXgHek7iVvwBeJkcXQitEthxxDgXPv+DeWc/z6jGHSc1Nkj8Clo9QbsFvXlnJoZW43Ib
	 sqSRZeUYGqry7yCwzmc3BQcbUfYE385YgCVRm4G8Z2jJ2erAU/sWp+J7IhndfyK7Bmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PC+YzDCu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PoKexgiL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BA3606A689
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27BA3606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PC+YzDCu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PoKexgiL
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfdpE471318
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:17:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=udiMIiX2WxA
	YK9z5L1TNhHye8k6ejw+W0Mk6nX63fL8=; b=PC+YzDCuIqU38xEd2BxIvxSAPYy
	EoTiiWiUwMZBserxHDTDrcH427y8QPg92/V+jRw/OePgmCZhXS8sZkiVnEoTE8kx
	Bo+ORHR/4I52Ezc8ZEp+aUv4vFlE9UDxe89vwb0lsjv2+3ceeNcojBIkkRLKUvxx
	UrsRkClev0dUz2uwdw5NSevmKuuYqruRlHp96ypEjXdL9b5CiEztzLIbuKiGF7z+
	fA0UNVvQbNvYKaorcIDTgG7HOJwbx1kIvkCVy6XeQgrtwfFUVUCRVV86/4EhiYEr
	G9D73QyikZrwTcLzZDVxsVjxEaxdv5GKgPTqD0cL/ZOEX3WO8/83Me8/IdQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpab4r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:17:10 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a189df53acso1343770241.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603429; x=1798208229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udiMIiX2WxAYK9z5L1TNhHye8k6ejw+W0Mk6nX63fL8=;
        b=PoKexgiLOzWnxtVJMEMLV9qWQQd3fZGh8nuSMSqcFL2CyzjT58tAYS2Fd4P8hZUHw3
         lGOR3MSlcgf6SkoNqN4foUY9IKS0KtQE5S/ohURk5Pc/Ug1w0RzkeOttMiuU+UqJ8OEv
         PjVr2OLCpjgFzd7X0ni6Lr0uK1gZMsjKI3H4IWUZ70eqRoVrFXYaycfrc5eS7S8MsXbi
         C6EaTsOs8Mta4+k1qxyl9uxwEVoewwXgPZNJsspR6258ojBSZrJvnpLbl68fh8UiKBs2
         l0YBdLPpJBmfIzuZ+LsC7hD64sc6txbkyhbHx2CnzsZdVT8YbL3fu+mObm1iOzQJkOO7
         qG+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603429; x=1798208229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=udiMIiX2WxAYK9z5L1TNhHye8k6ejw+W0Mk6nX63fL8=;
        b=oK3x6OPXWdy0jLWcHOwE6rhNofuLIiBwExK3d2PV9JuSuS8aKcowOsnFeoyMs3pQRk
         NEB53J3f2V7ewpPJb8suGEeZfF8X8APcnKK0D4cThgH2yM97s3dWnDcQWIYLNpoagWyA
         7V6KgFanBvoye+4JNLwo7SgojHySC8vErsl18+bvb6pohM2ycDNLpjE7vwDZKwXX9U8S
         nYcxuh3I6kdBnRDM5FmsPPtMGrptcHWtouflfU2yq0d1koMfCC/LO61Mr0ljFJ7nshk7
         d2eLs2IRRfXM2qI/yqE8YGF+zBWCGGXXSNlX8oyyuyklWwTGLEdWLC2lUkFkviCWHP7l
         D/bw==
X-Forwarded-Encrypted: i=1; AL+hErFR5UkXHEO7dCQG2slUhscksYjdckAbsS5XwpGxN9mz2HZvPA1krnXt9pG5muI5LACD5YFzMSNJBEdW@vger.kernel.org
X-Gm-Message-State: AB4q+uELrm9s0u2tys6MO6mBELHBZWiXZdd4I3dTFPrkgDcqUhcQGPDx
	DJeXeO2xDlf/eITkJVDrsWwsw6FolJpeV0iGe7lbU9/NO/5Dh8c26ntRe1tNK3AXUW5E1TTmT21
	EyPEhGkhRd4yPFpRGpCLx2Zt0niezsNw5Nd6voQlrOrP/ai9o0iITFwhUQyfXM8ED
X-Gm-Gg: AZFdTZdtJzR5WcchaDAKQ1tmkJqcYiphjWz1hIxs15LbngOm6eoMakenWB6Xa6ZfnRl
	0Y9Ph5x6HcP4gjR7rn01sC+3RYDDKRSngXDwd223xxwqFOflDHUclQgyJKhtJKWacHPdk6ySZc2
	E53gWTtlUuKH7gP1XvCscv5A0YCmNKIPCPeRCRSDUrpdOSRGVnNnN9O4n7Fqs1PnINynNzjLYNe
	AH5AhK3WlfxkkbQbcpb19oZjR/LrHBMdr6Dkrcvj14V4mCrYtCXcDEz+tQ4cpFDpelaBSAEJRMM
	gcsXD4AGUhK28M+g8gYhXSl2FB0HKVX5p6e4Nz4a443chDlqac26UGABfYPz8VxUhZM0aIAkOVu
	PJiLk0SlfnGV7NYcV1JYt1Kt0zwMLwPZDlSfARgA1r4+O7PAMWAtCLV39WiiUAeUcWlgmFglplg
	CdLp+4nTbJ
X-Received: by 2002:a05:6102:dd0:b0:7db:1e51:2732 with SMTP id ada2fe7eead31-7dd6c35eb6amr2509776137.27.1797603429355;
        Fri, 18 Dec 2026 06:17:09 -0800 (PST)
X-Received: by 2002:a05:6102:dd0:b0:7db:1e51:2732 with SMTP id ada2fe7eead31-7dd6c35eb6amr2509733137.27.1797603428850;
        Fri, 18 Dec 2026 06:17:08 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:07 -0800 (PST)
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
Subject: [PATCH v3 01/10] dt-bindings: interconnect: add the Qualcomm SM8250 Titan camera NoC
Date: Fri, 18 Dec 2026 16:16:55 +0200
Message-Id: <20261218141704.3506896-2-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXy5Ryk72cgXwf
 HmrL4htfRSmNKwOUZ963zrmHNF5iR43Uo4X5hgNWhB3L06B1UZ/oLD+FNoIvKH6pCW8VQwU6pcR
 m97zlPwOWslBfZ9T+ww7MFIwk3HFnpE=
X-Proofpoint-GUID: EJpt-Yxgbo4ad6l5Cfl9PbnXT78WBFrL
X-Proofpoint-ORIG-GUID: EJpt-Yxgbo4ad6l5Cfl9PbnXT78WBFrL
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b254066 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=MThuA9UshF2adT2djDMA:9 a=TD8TdBvy0hsOASGTdmB-:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX6xCzVSLP/H6C
 c2iartC5ZlvaBRGbw3zqwxxKtkMSD3VPYYkB1U6KLeGrc4eqzbkkbwXV5q3Q/5MeZ0aMUKbbZfP
 mWpZStD+HsN1Fvkq98QbAWBTeiQjOcYhcleSHzS11OAiojBmkKuKUbLVqtsgcxnXh07xikYTthU
 07xESDmfA0lsuIQHHys+AtrZ1P08xqeWRg5jXJpYJe1wV2aNRkybRHrOxMsqhJnDr2LUAf2hlPL
 27GlpaZcdZk+keuRRDIGwDOH4Wk07vxmy2ZQfxoiS0WcOsJvJZZgvIVj7kH9LwPrdd7G9mv+9Mp
 ZStkHFGizT7S3HXK7NL9C8jIxgQe7QgvKKMLrgJ5XTYNg5lssQcD50rJLCAWRjWEzt41WtjqvOj
 O+Iq5h9SZWBn/N2ADl0Pq7xjc2JV+0YHnidM8Kne4/5yzUfSKIEQScHlrLUEygjvKoJDylwDbgz
 /dGHrUi/bXk4gYn0WOw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180056

Add the binding of the SM8250 Titan camera NoC. The camera NoC connects
the camera blocks to the multimedia NoC and DDR.

It is an interconnect and not only a clock: each camera block has its
own ports on the camera NoC, and the votes on these ports set the
camera NoC clock rates and the rail level.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sm8250-camicc.yaml      | 132 ++++++++++++++++++
 .../interconnect/qcom,sm8250-camicc.h         |  21 +++
 2 files changed, 153 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sm8250-camicc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sm8250-camicc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sm8250-camicc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sm8250-camicc.yaml
new file mode 100644
index 000000000000..cfbf80b66620
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sm8250-camicc.yaml
@@ -0,0 +1,132 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,sm8250-camicc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SM8250 Titan camera NoC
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
+      - qcom,sm8250-camicc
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
+      - description: MMCX power domain, for the camera NoC clock rate
+
+  power-domain-names:
+    items:
+      - const: top
+      - const: mmcx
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
+    #include <dt-bindings/clock/qcom,camcc-sm8250.h>
+    #include <dt-bindings/interconnect/qcom,icc.h>
+    #include <dt-bindings/interconnect/qcom,sm8250.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    interconnect@ac42000 {
+        compatible = "qcom,sm8250-camicc";
+        reg = <0x0ac42000 0x8000>;
+
+        clocks = <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+        clock-names = "ahb",
+                      "axi";
+
+        interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+        power-domains = <&camcc TITAN_TOP_GDSC>,
+                        <&rpmhpd RPMHPD_MMCX>;
+        power-domain-names = "top", "mmcx";
+
+        operating-points-v2 = <&camnoc_opp_table>;
+
+        interconnects = <&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
+                         &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+                        <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+                         &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
+                        <&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+                         &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
+        interconnect-names = "cfg", "hf", "sf";
+
+        #interconnect-cells = <2>;
+
+        camnoc_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-300000000 {
+                opp-hz = /bits/ 64 <300000000>;
+                required-opps = <&rpmhpd_opp_low_svs>;
+            };
+
+            opp-400000000 {
+                opp-hz = /bits/ 64 <400000000>;
+                required-opps = <&rpmhpd_opp_svs>;
+            };
+        };
+    };
diff --git a/include/dt-bindings/interconnect/qcom,sm8250-camicc.h b/include/dt-bindings/interconnect/qcom,sm8250-camicc.h
new file mode 100644
index 000000000000..e14c1536119a
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,sm8250-camicc.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Qualcomm SM8250 camera NoC interconnect IDs
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_SM8250_CAMICC_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_SM8250_CAMICC_H
+
+#define MASTER_CAMNOC_IFE_LINEAR_WR	0
+#define MASTER_CAMNOC_IFE_RDI_WR	1
+#define MASTER_CAMNOC_IFE_RDI_RD	2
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

