Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998743;
	b=wc+SIeYXQgHFYdUL7RJ2a/YgIeGpMwQjahW2fXgANiNMku5OlvWxW0JMO7G0bT6DF1W4
	 eHr2a+6Z0msRJKinNC0pra/CYxESKpBX1nvOJnbKUa07ObXvoNmjgfbLtYjlND3+Z//Dd
	 CVktnK0MSEckptg9+1ECDTi6fUmKT6fWKuwA1he13fCX36+slZYQ3qfZGVyBhRSraqEmN
	 iPuaS2GAmI8CJNYl5L02CSJBW5GOvFuGsQFImBG/iyDshWyiSjKD4IuYksLCOgXqj1Hax
	 B211nViCtv8YkGmo6vhm7BA/5lHMQdrpjcTkMuWpCV66/v7B3/Nj4ntJbL4yt0MdDNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998743;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tGYDBtILi3861XTSyJJlCIIM2gn8gm+4fQFhgIz8TMA=;
	b=BfQlzONPFz9hT3MWVrjc9hhfAiQ+S1CjeMQVvPQH8nedfP7e6o5pTVKlAUw0nEFT/HKx
	 YkDdHPHALxbqeSTRTpqch9GIB+E5+s6QgqU49HeMlBTJgZvHmDmdq+gvY5rnRD8/OaPBn
	 GnNVjYU9f9wGUZsNSmj8eksrOzJ7N2tPqADTAULB66jmNmy/m9KuIiNHs+Gmpdn+6kTLQ
	 dDiM1YAZyJ9ucWD0Ps/Tjvsu/rSfaGBMW/CWcb6fnUKQHLG2jH45f5+BDdTKszNssDAhM
	 SsYjpnuvOFgVllfAYfku7r1Ar+0Q/seJ/TICd+JB/29ueChMigenLCVIF1EAZd65+dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+MFsKrY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MBMLlEID;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B08E606A339
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B08E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+MFsKrY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MBMLlEID
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8poJa904609
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:19:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tGYDBtILi3861XTSyJJlCIIM2gn8gm+4fQFhgIz8TMA=; b=D+MFsKrYZ/efU88O
	c995bPpZQyzNdtdzAln34GgslY5FZINfQs2VUi34QkE+tlWb8UJC4V5WrRRtDWXG
	AckMRrFEnkCEEsH/mvf2al6CZkmDsDd7WVX/baqun7jwZ/mchiE6ed2n6FfQ0Fom
	AJ/GdvjXjRGYCxweWynNve8bd3Lk3yPbf9zm4lBEcFymM+AESMpIVEPoiJdBj8JE
	pHjgMdKskxiPXMo1ChdErlM9tVafwnqb2Ablwurq0r5mJTrihiR2LdrFQeOO2idy
	pQ1G3rDHqixXAZzvxcnAlGhBg0F+FQxJFilZY6FNzkuS4M4HIALsAndIMYO9VBGj
	DEM7aw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpaqy7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:19:01 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so1450981a91.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998741; x=1797603541; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGYDBtILi3861XTSyJJlCIIM2gn8gm+4fQFhgIz8TMA=;
        b=MBMLlEID3vYcQedhJoi+PtBJUxk1ErCfn9WHzSq6GFTnU6ZVXtjxqPdb8cfKpmSQok
         1y//iOr64OuOpqaB03y6UTDTtb1at662K4LCn+r4OGlLqKoJSpHoaj3+hEBZrGCPzf2p
         MXezhjREKNo5NYihdjUqpVwvQUefg5KRa3uYylKKAGlp+AAk3y9ptfo6Ag7YIBm+JN1e
         cCuCrLzDrn2GGMgS/mF+XhGQn9k+yDrP1GXGO768gGfxxgBzfFVvlgGjz3ClPqHp4Jdr
         Rz0Yhv2xfllQ/VSe7mVPQQ9DlNB1QXmlcCNoUEJgtYoFsrpBd4rE7V15th6AR0tq+CvD
         /Zuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998741; x=1797603541;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGYDBtILi3861XTSyJJlCIIM2gn8gm+4fQFhgIz8TMA=;
        b=PJtrGNXtN/IDRETHOOcKKpKNCg2WgHuy6Qlxnxhx2s97F9zjwx69CJP5GlSZrEoLqb
         Lbth/RPT3SEtsU21k23rOL4yLNyqxzkouXLskcuPFAeRB+gnZkUxN/Wim7PYkLpKcpB3
         a49B9x86r5R5TatwRLbCIhRIJI1zehpaaPbEbFrf78uLCqtMyiGmuVmnDnbzC6xJfaOn
         Dlu2cDsAjcOu/OtrpwoAZsH0+nm9rGcv6RqqE4GIBwLrcySUkQEBdpbnDh+MZJyIFcri
         Cf6JZrqLe2wF3Nb+jNkWuTiTcF/uZHBvUf7Co2HrGRqU3CttIvlRB+MhDYDGsHx2XYAR
         mFyg==
X-Forwarded-Encrypted: i=1; AL+hErETxFoNnbmgdigKN3gt9Z6OaVjFbzcYsX+mhyFS8jQOHLrcmS+0dDfJOkEpZ9rH/I7MHv/47ddZsKr4@vger.kernel.org
X-Gm-Message-State: AB4q+uFoHkPYECPhJ5mmQcxACqI7SDjhTv0GqG/SFD+ZbHYBAyRysLWP
	VARyEykZ1bp5+lpl3OVW5qKMHoZur35txliDwqu2j2nQkbDYUHBUiz6yH8i15E47DMwumnXSxQP
	l/k8s3uLb9H6JnjDRKjEtiFTFahI5nZKJ7GNAWIrMGEJyM7nCxWWF3F8BIH3kZBcIz2NNswbc
X-Gm-Gg: AZFdTZdZI/Dv3Y2DwWQTNhGN/dXDLE8hKic4stzoe+44hBf1Qe3dhmB+XnMy1wBPknn
	CdD0tjVLluC1RIkjYlFh1SrdJP/tadO6UiopcPQ6OFxj7lXl7jVbmVPEqq5wlxxOXBgGqCoM6WZ
	vbR7eCVGtZWwTAeBdKXSesc4Axav/UAhZvSBcjB50lqUYupzmu1HjPEhOQdcDkbEV4jmG4i8MSG
	mmaLZrsM6TWSArdhEZUoSTpYwyUPnK96UuNnSH7YOiT0dz59ub+auUbkd1uOmm48GqDWvic3dPv
	aAMrnA0Ncfs+nXERsebRdaOaCV2hRkQRBinNGq0ZuJDk0/AtkUYlFld+SvR8mogI7HXGSRoKwbz
	Pg1C9A+yqpDtznB2p6xwXONLf4Va6szWpga9NDMpzN2dj/A8JhX/dxvgpsnysvHrQMw6HzzoLgD
	KQcHuEMqro
X-Received: by 2002:a17:90b:2e04:b0:3a0:9c9d:eb18 with SMTP id 98e67ed59e1d1-3b8ba85a7fbmr2455749a91.54.1796998740886;
        Fri, 11 Dec 2026 06:19:00 -0800 (PST)
X-Received: by 2002:a17:90b:2e04:b0:3a0:9c9d:eb18 with SMTP id 98e67ed59e1d1-3b8ba85a7fbmr2455675a91.54.1796998739386;
        Fri, 11 Dec 2026 06:18:59 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a1e24sm1897141b3a.10.2026.12.11.06.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:18:59 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:48:47 +0530
Subject: [PATCH v5 1/3] dt-bindings: soc: qcom: Describe Qualcomm SPEL
 hardware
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
Message-Id: <20261211-qcom_spel_driver_upstream-v5-1-0224cd457550@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
In-Reply-To: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998730; l=4178;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=IoK+Jlp/yu3orHwGvnv6QwUwQyH+KSned7SIyIrGdzQ=;
 b=WBarw/CIAZoCwhVDQ8rtn4LYX5dOZcqqMHhmD2OpUfApicjlOVZOyy9rL78V/pPNOBeK6rWFg
 fZCQrZ3T2nwBYllcTsm5IxcJpKZRhRAN59mSKec9aWRzL59LaEzByH/
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXx7U3i56LKxQO
 KRCKhkDIJKY0KNvMCSy/tIthlECmHNcir850cilfDyy43gPRUGPMIzpVyTx31F9hthOBx7/x6Oz
 tovWLyXI3zFGDsA4nRnvrKZi+4RSeXo=
X-Proofpoint-GUID: Jypw_ba1hU_w2sbQCr7SfB8wHq1YuPpE
X-Proofpoint-ORIG-GUID: Jypw_ba1hU_w2sbQCr7SfB8wHq1YuPpE
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c0655 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=fCl0h3FBMmny1odEQuoA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX/UYM+O0DrG/j
 h7z+QncawMUtLu4Pf2Ge9x7cWXF+TWIl6McqUiQvd9zORmOQafV03+dZhsLk1EDu1e68R6Rjgax
 FVvjiVPaLKD6JIWlCDGYj7fcXlM+k1gRYntb3M/Wza9VC9A774JTaLEn0xwu0M8haUX2xv0yR0y
 cX6QIT/FBk2jeXU8BxVD8fBsaWN+yPWyg1n9GXDLLPAU4Iddh1WyZiumDDlQGcAprKtcM4kmAaA
 bmm+JX/+TxCEtZ6ItjcEtWLmXYxQKPeb/IAtbo/G9yABAbInJsygvsEqBCmc0jHIP2Q+FU6TgPU
 KIAUpfXTsTHM1j9Xwhx+4dMzO4w4x5nU7qTD4n4gfrDLsrlC6erWKthC3qVPDfSNnD/LXv/9cHx
 aRRYwebMw7P+jY3+dBmT8G53B6LWAwc/zQBV6J9B5XM0ECSz4j1tACyjUIpTIMn6hVstevUuXiW
 ATkIQI9Y9giYdfocxFQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block
that provides power monitoring and limiting capabilities for various
power domains in Qualcomm SoCs.

SPEL enforces power consumption limits to prevent thermal overload,
maintain system stability, and comply with platform power budgets.
It provides:
- Hardware-enforced power capping with configurable power limits
- Time window controls for power averaging
- Energy counter monitoring for each power domain
- Automatic throttling when power limits are exceeded

The hardware supports multiple power domains including system (SYS), SoC,
CPU clusters, GPU, memory, and peripheral subsystems, each with independent
energy monitoring. Configurable power limits are currently supported on the
SYS and SoC domains.

Add a DeviceTree binding to describe the SPEL block on Qualcomm's SoC.

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/soc/qcom/qcom,glymur-spel.yaml        | 64 ++++++++++++++++++++++
 MAINTAINERS                                        |  6 ++
 2 files changed, 70 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
new file mode 100644
index 000000000000..0a2233908cff
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
@@ -0,0 +1,64 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/qcom/qcom,glymur-spel.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Glymur SoC Power and Electrical Limits (SPEL)
+
+maintainers:
+  - Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
+
+description: |
+  The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block that
+  provides power monitoring and limiting capabilities for various power domains
+  in Qualcomm SoCs.
+
+  SPEL enforces power consumption limits to prevent thermal overload, maintain
+  system stability, and comply with platform power budgets. It provides
+    - Hardware-enforced power capping with configurable power limits
+    - Time window controls for power averaging
+    - Energy counter monitoring for each power domain
+    - Automatic throttling when power limits are exceeded
+
+  The hardware supports multiple power domains including system (SYS), SoC,
+  CPU clusters, GPU, memory, and peripheral subsystems, each with independent
+  energy monitoring. Configurable power limits are currently supported on the
+  SYS and SoC domains.
+
+properties:
+  compatible:
+    const: qcom,glymur-spel
+
+  reg:
+    maxItems: 3
+
+  reg-names:
+    items:
+      - const: config
+      - const: constraints
+      - const: nodes
+
+required:
+  - compatible
+  - reg
+  - reg-names
+
+additionalProperties: false
+
+examples:
+  - |
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        power-limits@ef3b000 {
+            compatible = "qcom,glymur-spel";
+            reg = <0x0 0x0ef3b000 0x0 0x1000>,
+                  <0x0 0x0ef3d000 0x0 0x1000>,
+                  <0x0 0x0ef3e000 0x0 0x1000>;
+            reg-names = "config",
+                        "constraints",
+                        "nodes";
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index bb36b126e531..d256df53948d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23534,6 +23534,12 @@ F:	Documentation/networking/device_drivers/cellular/qualcomm/rmnet.rst
 F:	drivers/net/ethernet/qualcomm/rmnet/
 F:	include/linux/if_rmnet.h
 
+QUALCOMM SPEL POWERCAP DRIVER
+M:	Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
+L:	linux-arm-msm@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
+
 QUALCOMM SPMI CONTROLLER (PMIC ARBITER) DRIVER
 M:	Abel Vesa <abelvesa@kernel.org>
 M:	David Collins <david.collins@oss.qualcomm.com>

-- 
2.43.0

