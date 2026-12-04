Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370828;
	b=Jfd1RWyTiVF39d2Ql65YgpmrcCBkRuocGIS76/Ifg72riADUFTvepz6Kx2R8pphGwIuO
	 qTqgTNJJbq8h+8m88hCsaXrx0rURGEE2Vkg+d6CG034wpgsYdUxzC+g4hAnB4t2CVpXJb
	 VnYl9Nv/jirJ5sBhMScT04rJ/I/zDF/PUK2VHLAYeBwS4ZOsq2UdJqOCSuwaysR39PLmu
	 ithaYrEFBQS6jmkTyDv0QSgwVdtbzRDZq03fNEdcLu97//Lx6OF10/x0qYVF3GMvRC+Ze
	 5lH++G3/0qR8bhrGDuhLJ9WZuL1QGyMGSpxn2pVOkiUXYnxiBfwW+V6VT57vhNs73GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Wi48TD7boje+L9ZlKGjnWL+nwfQQh4E0yywgZGaHHGM=;
	b=Uysl1Xj14tORVEbkSrUeeBscHpAg2DafCG2gacY6Y8PwgGKuyKUKXx+4sIyxN57s4EPA
	 2Y8/T+aJ3fEQ3k1LIk3aqldYdAgOW4/G1sZQTFzMBdj5aJahKR4PvQa1NMjw5k+W1D6EH
	 0QG5KYj+cx3Wa2tSLKzfflGxd5E3C2w5ETCfe5KZACfrTgcGQdPKMxLAUyibp2ybdMMGi
	 YrPoo0FEH/iIyVc65eoQM3w3s3liDMtLdGCBiw+fNu5kLCD2YpHXf+zYN0SbDr10ZmiOL
	 8qVjUblbfz8z0Wsvi8ctjGNF+jppBEO/3RkKS1TSDCJiIgDjfHuLo8lHRO3zJ/kU0PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xru30iCh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=djsds4oY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67846606A696
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 07:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67846606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xru30iCh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=djsds4oY
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GDAD1059592
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 07:53:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Wi48TD7boje
	+L9ZlKGjnWL+nwfQQh4E0yywgZGaHHGM=; b=Xru30iChkTQISPQheodAzxRp/iH
	RV8Jx1fke8b0jZLK4rp1CajbmgYEKNYlrk4c5W19IDaElG5lEYc1LsfwyIHv5Nxn
	1CU84vhmR9kbrcBAKqb9TsDlFhZs+JuPNBEWlpxsJNutd8aqNO1yMmALCJ2F55HY
	09nJ9GhANlec3urH5WQuhOUyZms3FfLi1jzidJ0fW9Qf/Y4I2d8sjOku/8Y4nUiD
	nnsXY4XZYlaCl9Inave6KrbRNBFsFXnHWW+H5aXb7PAxpZKS3HZ1kTikNuPR2bVW
	0fEPQ6Q8+7GMh7KrwnlpuPVGTLsrb7JbRgXQ8LsDn1uFcLg86QFlNc2ROsw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7q0exk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:53:47 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2c7428eb2so191925137.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 23:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370827; x=1796975627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wi48TD7boje+L9ZlKGjnWL+nwfQQh4E0yywgZGaHHGM=;
        b=djsds4oY26k+NpbeOk4ojDYjmekCS0Z1TtreGRIxUaJsqIOfyILjLrMSzsO8navcfy
         sjfWR2f2ePN2ooUaP1ST3ig3yLnwiwwAeMSVNdIDJWJbHb286E1YmyR/3kw46h2b/PKR
         3WAC8UaGctm4lhm7Ai1aPcTJuy008bG7G5Rdh2tcwQC2Fw2C3CLQ6KQOt1kU/1p35vrW
         iN+ACbbguWZxrqvYOdQjt5sWvgS697cLqTWNCm8MH2rNgAHJ5Qh5HQ2ZG2GLzXZ1aEg0
         DJjb6GxlIc/+pOMHO7o+fJJ5ihVAiI1swy9szn+2yFc6SPXUmO8DiJscn9Pi1FJq1seB
         +svQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370827; x=1796975627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wi48TD7boje+L9ZlKGjnWL+nwfQQh4E0yywgZGaHHGM=;
        b=TbjX2qtSmfEGA037zpL24ZCNAkaxXFr1FyFpub34njyl2l65nLHuzXXXPcQVCiECpu
         kkMYeZUiCmLIxKajvSM2+V2TU9n3ggFo122wjjwnX9ppQZXInsCjqmb5NwmkZkfwsmVd
         j2bII0hcFML1RDbUZYr/cz8QzpVgxsct6iEPfQawiKihXfCwJp9NUgMotkMIO8CdSn8m
         crZkW8rM6pCJz/EOLA0lebOT0YZc7sjGRXrCuMLQ40U6/4GAl4ZR4l+GC3wFXkD6vWpk
         KHbkagjJ+1gBB/VWSOBY0tvRTGGpoYhzT/Jxc0Dk+Z3wMswV7NSS/oqlsNUkOHXz37dE
         mHrg==
X-Forwarded-Encrypted: i=1; AL+hErHCNYBnu7PZRQ/1ygFJbqnFZNn5UFsmjv15bb9H+Xi75Hv4Qgv7F4sO5KhQMyPMAmB9cEV++t0B0wQG@vger.kernel.org
X-Gm-Message-State: APuU4Z9fqU03EsI9Dj+6rddhnIUp8S9b63QU8q5lUovh5I3Jksdx0/Pp
	SCAv31W9Gm+QiDcdAP3J8hJLhkLqSzNWOKoz98px3t4q1RvynGRW+8FskEHmA0jZtPLRzUuRpTf
	ZCRCHj85FH/iXxk69+nL43DsCux3Y0/HD8lXi+djmrBU3PQIkAVJauq8iw+bjsV8u
X-Gm-Gg: AZFdTZfU4rh7PsDzJf3DhD69kgDt42/XvJnU14Vb42s1ocHIrnANsE3tUyjXsk0Yi7U
	lwfxYZrEzSFq2h5JokOoBya4x0bK98ghhE21Dfpg0++3ZEhJWdlnM7DQPQ8WQO3SxXJJCDuMMks
	CvW/HK4xO2NOF0j8b/CVpRQQiuqOMtj1EQD2Zl1ievRdxk/2QSipRXuQZBDDV1YXViOvpuPbBoU
	3ZP6apQ7zzIJJgYxqid8dOihORRlJJO7LSHVeqL0ATEo3Rhrxyq626ID+OFJzsDiNlggZT7UFXo
	HwCk4PVZJtyOe1jyY+sqt+Wk/XwL2npO0Xwf4KpM0UG7/UO1Q6e5KMc13XKqqbVGMHk1L/G3G73
	lO60WE8DcYoG6xMUUDyR1CiCpv3ki3ou/dm8f8KblGBNpW65jU7fI4+yW6WEWhT/p39fBHOal
X-Received: by 2002:a05:6102:604c:b0:7d2:7c63:59fd with SMTP id ada2fe7eead31-7daec8ee919mr756405137.34.1796370826652;
        Thu, 03 Dec 2026 23:53:46 -0800 (PST)
X-Received: by 2002:a05:6102:604c:b0:7d2:7c63:59fd with SMTP id ada2fe7eead31-7daec8ee919mr756389137.34.1796370826111;
        Thu, 03 Dec 2026 23:53:46 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:53:45 -0800 (PST)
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
Subject: [PATCH v2 02/10] dt-bindings: interconnect: add the Qualcomm SC7280 Titan camera NoC
Date: Fri,  4 Dec 2026 09:53:31 +0200
Message-Id: <20261204075339.4077387-3-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX1MeOiMlqqCIK
 WRwl3u0ntW/WIwGiBQb+Keem/qyV2jN9/c7pshDuArgv/9EHbDE1KZhoT/bb234Dp/raHmJxi4j
 uDJjvR576xfbE+uQCdrHr9YbuBkLYXl/qBY2i497H/v/KEH4Kl5t5s8Ulw7L9xO7kfYbLGrSeb6
 N2dvdWZxWuVgOiwh5Ox4SnNPt/5/SoSjNaDF/7usPIDa67EB71TRfyucR/JOlsj+ky8Ht6bA52k
 9MinnrM+NMU5TD/gRHFExUbPlSPe6YuFL3lsdFUhNPFsANMD+453mXSSmnYjZuneK7hpQ6XwR/q
 tSP6H+Q3iemC7T9D0uATG+NfLF6N7rJo+i8D4ysQ/FZ+5j554fUT+5XANgsOVHcgd90Up+hlh+w
 GX/nsWK465yKKdvEn5jM907a1vv3yrgiIQddA+Q6R405uaztKTNzBXGygznevBkF3KsnHwLiVfY
 xGwsFhPPbUpeJCDoaHA==
X-Proofpoint-ORIG-GUID: Qkg2sjnDFFutxLYjrIdQKNR6RqYqyAHc
X-Authority-Analysis: v=2.4 cv=HOtWhYtv c=1 sm=1 tr=0 ts=6b12718b cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=NPQDqd-LYjGnorX5ZkQA:9 a=ODZdjJIeia2B_SHc_B0f:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX/zWDbtVAGGsA
 t5RjryYUFjZIQPavCETUA6vMtC5FDzwz8YVJIIDAucuMcvHeXImeuLAjWqaHJvUcw96Cpk8Km2z
 XiHQbslexQ1NyuFGdtkPsFk4F6VdorU=
X-Proofpoint-GUID: Qkg2sjnDFFutxLYjrIdQKNR6RqYqyAHc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 phishscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040031

Add the Titan camera NoC of SC7280. It is an interconnect provider for
the camera clients, with one node per camera NoC port and one node for
the camera AHB path. Compared to SM8250, it has no GCC camera AHB clock
and no camera core AHB clock, and the camera NoC registers are at a
different address.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sc7280-cam-icc.yaml     | 156 ++++++++++++++++++
 .../interconnect/qcom,sc7280-cam-icc.h        |  21 +++
 2 files changed, 177 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
new file mode 100644
index 000000000000..2d8bc60dd3be
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
@@ -0,0 +1,156 @@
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
+      - description: CPAS AHB clock
+      - description: camera NoC AXI clock
+
+  clock-names:
+    items:
+      - const: gcc_axi_hf
+      - const: gcc_axi_sf
+      - const: cpas_ahb
+      - const: camnoc_axi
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
+    #include <dt-bindings/interconnect/qcom,icc.h>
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
+                 <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+        clock-names = "gcc_axi_hf",
+                      "gcc_axi_sf",
+                      "cpas_ahb",
+                      "camnoc_axi";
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
diff --git a/include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h b/include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h
new file mode 100644
index 000000000000..01645008582d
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
+#define SLAVE_CAMNOC_AHB		8
+
+#endif
-- 
2.34.1

