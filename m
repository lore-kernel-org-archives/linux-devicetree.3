Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022777;
	b=wFVNWZkOSmjuut75qwuNlAnS1h/IH+yDgbGSPBn0AWKkKqIlaYdujGuKvgPE+D4qnRtZ
	 BKOwEHLBxsWOF33QgEowE5pkD6qAq1NfKPB5jNkjbpU71kvWVtXUS52f7Zt/vzM2NMX+k
	 5Xg27LfzIqRQXtKLBsnMrIW4E2dF8cDAgOVHVVYC2UM7f54XiF9NfZ72qX/lRJQUiuUjz
	 +Hvr2BmiPJKOW1calbZMLHu7/kdg99PnBgAvBIEu1Hyqc+zl6BcJG2PfOmopEZDkZNhst
	 Pn+mMNWMYRqFJR2kIYiWWytnwkr55+K+wrAKCcnUSLN6JZwUuAoSYaRrAHW2hBGyqwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022777;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ck1jCIJm5CMwZVepbzmRIj5ELaHI8Prz9Bq+ie/aEaE=;
	b=UtaHeg3gYtwGTy0g3hrjRQJTeAGUwolWl2c7G8aFHBbjCsm+7lNpyQUch2Ax5YolQbOA
	 XIJm98P21TfmH8sTkaIkzQgoYNqYilSRydwzLCxm8/GCkYETl3OFJJ2ejeh7CqjT8W8Vt
	 9tyaP46S7F+qZI40wvYIBKDKMO7m0aQd14lqHONvS9hkGGClodH3Eb/4T4zOjSjxmoGZD
	 u1/CGDjK7xdRH4biDlVv0u2yaVNzcqzlciuKygfcosnLZH9O7CrHi3hkW4x24haCp3nnR
	 MoV5yIChhIvoDiCeL1/OLh6UspiWDLqovgjcZwTZqIbtOEBcIBx/Rqwg7SXTWpfV4cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e8eu6keT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9M5Rgx1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC5B2606A688
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC5B2606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e8eu6keT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9M5Rgx1
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GhvO787207
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:12:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ck1jCIJm5CMwZVepbzmRIj5ELaHI8Prz9Bq+ie/aEaE=; b=e8eu6keTaf2Piz0A
	bGcZo3z0Y8ZQHaa9X+Owr6rtBCwyB5I3X5xrD8gv5F6TJlcbNL2lZqnWRQ24WN55
	vKjd8M1IMb0p0ijQK7V4ahvA09wTYos7elTczF1aPz7N30h/fIeJRUvbyaPEjXtA
	a9qXK3u5DfcFLrsaNVfV0C0J0mCRsLN8djMdPKoFZEMxtzvPQNxOKp+Sxrc341Rk
	uhfpKT8HL8t/M9YJL/la90hlyN8Qo7NoZ9PbewTpa08hwqyv6zkK/0Fq1cgJli1L
	ggQ+RPsOr+SuBvgIp3uHFCsq9O62JVuL42b8o9rAt/Z5SJ2FRN6VZnJqooO/FYY3
	IGoLGg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89cxs5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:12:55 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b60129a46eso1774517b3a.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 23:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022774; x=1796627574; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ck1jCIJm5CMwZVepbzmRIj5ELaHI8Prz9Bq+ie/aEaE=;
        b=O9M5Rgx11zgCdX9hlCZobyLXsFyOUH2//m8SL6ICLpB3UlUfBrRr4GEfyKN0KLdNYg
         +lImIylLPgCCvt+emIWoGnfY4BPcy7U1ZLhTik9PjU5RApgPGNs6y8KafwnGpBu17MiT
         q63H+50hcqyQ3INyFezhS70LUgJWsuLHK1tloArAOwzG/vquOdv7GlB4Tn7VwuDImuQL
         1+a98tOg9ZlmYUMd8VTZ3mBbsM2cOxkZHedwT1gTfCP8UP4qllSE0RyyXoeM6V4iVy9B
         oQnWRaJ+S86jVxGkhFFE8IBX4hcnRK/q88gLxe841wn7vUDX1QM5qLhc6hwIrQiXLPTB
         3uUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022774; x=1796627574;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ck1jCIJm5CMwZVepbzmRIj5ELaHI8Prz9Bq+ie/aEaE=;
        b=Y3fQWLLnXpgwa8hYsV+s9G9DENbDrgnH5DZ72ODYwrSkCBmNbna8u+SpNLUkvySc1P
         PKUz+JprooA13uU2f4TZyVlu8xQaLFEAC8eHSLg1h22WiV6BxEjYGKU+BiariekByHpB
         AobtApeV9rpy3Ku983HRI8cD5/eyAxR+CktpajS2D638FYQnAGQZYmE+r7vqgbVqlxdJ
         GkY/ue6tgAWJwKpluuwEkcJZmyMrz7hyn2u+ow4ELPYJPxw4gu6T+SqKM0qUVUjxUuZO
         IHJ9zTC1DIfHbzztNvzgMJcWc3s5YMEPbNVYJQCubZ0oBNz0z+doSKgGCySLvQiydWnM
         tR7Q==
X-Forwarded-Encrypted: i=1; AL+hErHHgsaywoRxV0I+m0Z4jkzU1IXD1XRpa2em/q5AozaFgoVtF7eJuYqCeBWprOQ/YbI1n4/N2PjWMPI/@vger.kernel.org
X-Gm-Message-State: APuU4Z9bfHlmO/MPKC6e4O8nAgnhCYmavp95MOd6HR4Lf0OtxSgKZBWu
	li6d1fQxpKk9P4abjMTjOLNbOsJmRt6spnrzzMu6/y354UXaN6JYZAVLy+o24wfa1v8gA6BlrQj
	SJpBPBR4ZJzbN4nJyTC4WdRUAhtRC4P03sseTM5seab4cJl/pJejA8nCmZMdiVMYZ
X-Gm-Gg: AZFdTZdNk0+LeK8E4S1JmK66Oehlfxt0IWBBx51CSRnA45cmhoeDLXbY8mpEhZMR4C5
	FJpEUnL436COOg1TdA958/crp+MVkmZ3XA9zWoyBBRXk2w9uGLCzrnxKjHytFTHr/kXymq41HH0
	6xKqChPelwifPTQxdEz1Qo8k2Ie5Rv60UdWbEZV8xNRbK4cz/JC68RcNrfbFEAGDZTbXexlp6uE
	E9fy33bggNB0AXU/pXYxfcw4l+e+LnRYtZD06KRZ3yZA/rAVZtyXDj9neuo2CRcdCTuKAC+8Yxq
	RfO7+2FPY/aJypG156a7uZK1SNvUj9mEUHXitzMhc9Y9d40yQ1Ox0oFlsSZUhL/Uc61Zywyh7RF
	DCN3WlZBRBlIyrEGknWaYWKWgRCaPZ3al60bS9mxXFQ8MHG1UVop9bjDGYCMbYQJ4WU9i5FhlZY
	kUgO/Lzy+rJV1vxfn+NFuPBnbtTWxeSXNLm8c=
X-Received: by 2002:a05:6a00:4605:b0:878:3783:8a88 with SMTP id d2e1a72fcca58-8c87d22886dmr35427172b3a.52.1796022774318;
        Sun, 29 Nov 2026 23:12:54 -0800 (PST)
X-Received: by 2002:a05:6a00:4605:b0:878:3783:8a88 with SMTP id d2e1a72fcca58-8c87d22886dmr35427140b3a.52.1796022773870;
        Sun, 29 Nov 2026 23:12:53 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm17842394b3a.36.2026.11.29.23.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:12:53 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:11:35 +0800
Subject: [PATCH v2 7/8] dt-bindings: arm: qcom: add QECP owned CoreSight
 TMC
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
Message-Id: <20261130-introduce-qcom-qecp-feature-v2-7-dff9ae87327b@oss.qualcomm.com>
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
In-Reply-To: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022726; l=3555;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=3Dbjt7EfI5JzYI4V7ByN0JNLLffpRkpr7zKmk31co7I=;
 b=mJMtZA+3gRYgnq89yr1w/W3fWOYaO8OYW6eewdmBgZ/sBaYzGoI1FreaW/BWwy88IJ1KD+VNM
 iPNN7g5iozQC+t2yv97Tcu1AINhmfijksaaeXvpKqvAOiQ4pgpxVMH5
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: ZP0aiAwDJM-HigIMi4n4TAQVjxdPMrEQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfXwsT0hWOQpSp8
 e0vrkU66NNxF+P7suk7mc8F5GjQcah6RSD9PBbSU0VTp/bjZTvtrVxNnfl73xFvGRDpEKC7EqEK
 tUZWX/wIA5Okcr6V8MiB31ezCCvPEDg=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d21f7 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=6XebOVJaorZo1CJDsBwA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfXydVWNlb+Jirs
 iTlnwUAzP/XGzZ1ftnZGLO+/JJakLuDfBL9HLfkv9tpwEbQ2SYQ8H/6mLFmQ+/EcEVPVMHEnzUk
 iOZwrhBUlrLYY3+YVVlgk5g/4jpjGSbwwyndsCsaE6vy2n+1DGC/BJAD2Q4WOVHvpj5cPYzbPnr
 cQpky+5YU/IRgqfSEc5XYARdaV/1GKKY9MZOLRflmxTRjmZoOF/TYOcuhhi/1hg6XhIm1ATC44O
 oy+FkqD4WUqTqGc+3IKnvxpLsz49mbOBeDwnBNbd0a4tYX4HwmgOFMXQwCbF9dyzcQP/l1E6XD3
 UFJWNYtbD9Bp5vMkum/rKAbEkTSvbXitO9mwOoqfZhHVka0vIVxYHuuvyNGK7q7K2b5DxzPdT2t
 XGdKDGYgRLAuGVEq9Mm/3J4RYmwdm+o8ghSW2N79PqZMF1TfXIOyIkAEBFUUQjJWbC4DnbfaPlj
 MxZHo084f0sSjqs/6og==
X-Proofpoint-GUID: ZP0aiAwDJM-HigIMi4n4TAQVjxdPMrEQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300028

On the Qualcomm Hawi and Maili SoCs, a CoreSight TMC is owned by the
Qualcomm Embedded Co-Processor (QECP). Its registers are only accessible
from the QECP, which configures, enables and disables the TMC on request
of the operating system. For a TMC configured as an ETR, the trace
buffer is provided by the operating system.

Add a binding for this TMC. The register region is described as for any
other TMC, even though it is only accessible from the QECP, whose
firmware identifies the TMC by its base address. The firmware service
used to control the TMC is fixed for each SoC, so it is implied by the
SoC specific compatible rather than described in the devicetree.

The Maili TMC is compatible with the Hawi one and uses the Hawi
compatible as fallback.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 .../bindings/arm/qcom,coresight-qecp-tmc.yaml      | 83 ++++++++++++++++++++++
 1 file changed, 83 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-tmc.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-tmc.yaml
new file mode 100644
index 000000000000..4d353c6cbaee
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-tmc.yaml
@@ -0,0 +1,83 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/qcom,coresight-qecp-tmc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm QECP owned CoreSight TMC
+
+maintainers:
+  - Jie Gan <jie.gan@oss.qualcomm.com>
+
+description: |
+  The CoreSight Trace Memory Controller (TMC) can be configured as an
+  Embedded Trace Router (ETR), writing trace data into a buffer in system
+  memory, or as an Embedded Trace FIFO (ETF) or Buffer (ETB).
+
+  On some Qualcomm SoCs a TMC is owned by the Qualcomm Embedded
+  Co-Processor (QECP). Its registers are only accessible from the QECP,
+  which configures, enables and disables the TMC on request of the
+  operating system. For an ETR, the trace buffer is provided by the
+  operating system.
+
+properties:
+  compatible:
+    oneOf:
+      - const: qcom,hawi-qecp-tmc
+      - items:
+          - enum:
+              - qcom,maili-qecp-tmc
+          - const: qcom,hawi-qecp-tmc
+
+  reg:
+    description:
+      TMC register region. The registers are only accessible from the QECP.
+    maxItems: 1
+
+  iommus:
+    maxItems: 1
+
+  arm,buffer-size:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description:
+      Size of the contiguous buffer space for a TMC configured as an ETR,
+      in bytes.
+
+  arm,scatter-gather:
+    type: boolean
+    description:
+      The TMC ETR can safely use its scatter-gather mode on this system.
+
+  in-ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+    additionalProperties: false
+
+    properties:
+      port:
+        description: Input connection from the CoreSight trace bus.
+        $ref: /schemas/graph.yaml#/properties/port
+
+required:
+  - compatible
+  - reg
+  - in-ports
+
+additionalProperties: false
+
+examples:
+  - |
+    etr@10048000 {
+        compatible = "qcom,hawi-qecp-tmc";
+        reg = <0x10048000 0x1000>;
+        iommus = <&apps_smmu 0x04c0 0x0>;
+        arm,scatter-gather;
+
+        in-ports {
+            port {
+                endpoint {
+                    remote-endpoint = <&stm_out_etr>;
+                };
+            };
+        };
+    };
+...

-- 
2.34.1

