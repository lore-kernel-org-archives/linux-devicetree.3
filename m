Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905167;
	b=om68sgQZ/JlnFBzq1srL6+iQrkRUe0M62gN7sa2jJoPl8y4P3TL83p/lCNqgL3GrPmEF
	 r3OrH9nAsx/s46+pu8o4vWXRqE1ibxnfxIm8EB2bGGQcTnzvcXnYpwHKXCAlm2hvbWNdT
	 o4hCe9+3HUNPo1PMePoyv+TlxSHI7ux9Ww4H1XhAEAg+p8AQI7Ltm+lQN5hgQGtTEwDnR
	 Dj9oo5vvAeBATb16H719qAhf4a3C3HL0HlpKmy/oUdC/Mok/xwN0fYevMl10EzB8A11Zt
	 w1gjI6wT86sfx2qaXVBL9oVoSwnlAve8wT7EVh7E0insbCCbW1RbxGFgqdKqtof3CzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905167;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BUpLxZ5GvQ1o5ZTilYCarBR7czQ6h6jDMSZO1bIQ0cg=;
	b=SunvpAQMKtfE1qpbTYqkRV9RsW0fsxQwBrnn/U9EbsCknhh8cGZ7l/5wP+TxhPBm5tUr
	 rVWlh1XccE5x85ou4AJEL6l85DjDJseXqszxh9PoPrChpb1gYk/KSOnCT1KXyu6rgW0ps
	 jMvndc+ZFjjjDqxUt6nzm4AUWGIu7fuh5VOonaC9qlINkv73cyiYIA6CSd2eont9vGuYX
	 ItANqRkvK9zXrFgUqaNYjgPJozsGHHoiUYD3EfWb6UcAxv95c8oRzgquWxJO8xT6QWtyy
	 43hjyRrgTA5Ii1AiwcudjerpblhjVBW+AiELjwlJQy2OuvY0o9clI6OVMlhu+wKruYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gPwamXfP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QKLCTYjY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B467A606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B467A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gPwamXfP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QKLCTYjY
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J9jK3178419
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:19:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=BUpLxZ5GvQ1o5ZTilYCarB
	R7czQ6h6jDMSZO1bIQ0cg=; b=gPwamXfPynWaQ+P4lhXDnnC5TB0UF4estgM0nl
	y1sONEK9ZzRrQJi2F8NqsIj3Me+0iKx2SdetFwqm+0X0lFpgkJxrmLN13M8Oyj4e
	l7masBoXY1qVPZxc+ywx0qGhzmUUH7BjO6o/pwWS1ifS31T7GP3sfM6h41Phu5ro
	AuMbR34nTvCxkRA6lr1e2C2NhCFAaSwuBKl5kppghfml67+BoxWf3fiZ+w6D1+QB
	m+zNNfBdtMIY5kQF8BUgFbwzaJ19B51Er5uyK/ceijqHyRcR/03ID+LxciElb9mF
	oupYwzvOHMDLI04d3JHcS6jNtm4UklFki7R1tfK2zCbIB/Qg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8h2rm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:19:25 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f20fbb4420so9151125ad.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796905165; x=1797509965; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BUpLxZ5GvQ1o5ZTilYCarBR7czQ6h6jDMSZO1bIQ0cg=;
        b=QKLCTYjY0RrNpwowq/9G6hoJcUcnWRVvIHJ9cofhbtXV9o2nsc13FQTM8ElIPxPfXg
         T+vma5mNwUy7MrXWzcxF6BBivWdiZ1srFZoKOVnjrgSvuKxPYrchCLtlmdUg57oNctmN
         JDyIJi1O2xSKd27/9PkJkk2rhlKVL1MVGURZFGB0HwCD+r3lDD2Am1WHtEHsYaFRz7qD
         szmbTDLimtYQhWAjXc0DblkDI178hFFU6cQMnSrvsafP+ycho5Wr5QQ7cgpR9pWZC/Gz
         F47uAyhd03INbJyxQLNFMXmHIdut6DS9dCJJnlYs8b4sZSbaH8RxayIPHuxR7H1Ak9Go
         YACQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905165; x=1797509965;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BUpLxZ5GvQ1o5ZTilYCarBR7czQ6h6jDMSZO1bIQ0cg=;
        b=Sv+otrdpw+HzPI820N9/Don13ulWsiyLV6YdZp69BFQ11Q57ouspVcroughXMblxVw
         MgxS8rgBgyDBpXEDSLdDEvR/hRYJnSEduOgW5RYKpEpdSrrugiotI+0itO6nn1kIGoZy
         a4cC+fd1IrinwXUcAKjmCfMODvMv20cciy+p0aTIo8GYF1GBrvuJ4HKwREXVJFZ3WWQI
         FhzF54R0QaV+1JTAc82/4BmXP16tpn1R6TEpjT8KRY87AfgrODDMRVFArPwlzamIsO9R
         y9f7FiwQZbgs2H2pSuERcjdhv3aiEcux12Xl30kYx6muB/5zKsMSKgkN5+t7r6MY7x4I
         CEJw==
X-Forwarded-Encrypted: i=1; AL+hErF9d3Rr23XQi+hN1ZdLDGlF8j6Hy+fvtW6YD/4pHdTWtw0WG3xaiFybZfJ6ehuyR+zf7MnMuiOV4+B7@vger.kernel.org
X-Gm-Message-State: AB4q+uHerjj1AshIZ+DRpXsHZkx8TlSF6+Vhrq9mkSn/m+7Vf+KQg3Vo
	QF1C7Idqflq4lY16ketiOL4zdgnVRlGM6IShQwdFkXUtidS9VQj5Kdpv04q3oTmAo5WOqVW4RqE
	wA89ORUN2IQxgxiV/zxTifuficzuHZH0CuxAZC+4ofObkYe6k9w/1JxufJzvOC89B
X-Gm-Gg: AZFdTZcFT9jfwgtkmI115DgZ0DkhBWGOCTfq686wafJ1XNXdWLggcDhbpJcsO35v0LQ
	JfA0sa6oIslHSUXsQ+H3KYFOK7nND/ucR7tzCE01gpzyQZsKfGcSoIQX5eJwiQVb8uB4DzSU6Ss
	7ch5D50kDI9mB0TaYSiXWH+nu54Ekg33vxrR6TxamTJ/+t2u4dhMHAFLSC5DnZTObi056MpvRPM
	YstbW+JUESGHGRggAo6BKaePAOkPqmI1kXdwCZ608Kvb8NLUvJL/N2i9tnUORNYC0W1QzIMO4VB
	f7Gtkj6u+EnsbDj3Hcgn/VbNNZGtEXRlV+RJQjRJWCSvnSmPWmUxqRgdeSzJwpwD7dOBGhilk95
	JUahaFSjG8lwH1PssrBtT4I8An4z10G+ZFEfvacjsQgOABrghlBAAK/mTQCf+THODBN6G+z3FBf
	6Z0sqMqTihsA==
X-Received: by 2002:a17:903:2acb:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f457390430mr18310495ad.42.1796905165022;
        Thu, 10 Dec 2026 04:19:25 -0800 (PST)
X-Received: by 2002:a17:903:2acb:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f457390430mr18310175ad.42.1796905164558;
        Thu, 10 Dec 2026 04:19:24 -0800 (PST)
Received: from hu-apateriy-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5f2bsm38908365ad.39.2026.12.10.04.19.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:19:24 -0800 (PST)
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:49:13 +0530
Subject: [PATCH v3] arm64: dts: qcom: nord: Add EL2 overlay for remoteproc
 SMMU mappings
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
Message-Id: <20261210-nord_soccp_el2_dt_change-v3-1-bb20e0b5dc62@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMCYGmsC/43NQQrCMBAF0KtI1qYkE2utK+8hEtJkagNtU5Mal
 NK7mxbBjYibgT/8eTORgN5iIMfNRDxGG6zrUxDbDdGN6q9IrUmZAIM951zQ3nkjg9N6kNiCNKN
 89yrAAwhuUFU7ks4Hj7V9rPT5knJjw+j8c/0U+bL9A42ccgqqUCrPTVkYc3IhZLe7arXruiwNs
 tgRPh6wXx5QRkuhClNrhQLZF2+e5xcHhIWNFwEAAA==
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        linux-remoteproc@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a98cd cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=8mfx-WLFWPK1q8g5jDQA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: lO_7X8JFsTjvM2pw5JnbPv-HIYcQpg6c
X-Proofpoint-ORIG-GUID: lO_7X8JFsTjvM2pw5JnbPv-HIYcQpg6c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfX7JzHC320a2xj
 ktP45HAIEVaH2n23tnUehIjhuEBJr59ufIF/qOKiuhETroBO3VvN+AHX70YfHPKuSDJnY/bTSO+
 40Fim+XC1lPgq6LVkMYJ+hb+oUbAWsk4UMm7hlkwj0uBAYGhIf4lEY5bMvx4G77pivEXQxzHQbC
 Dew8zfoo7z6eaNtAm+Vw8K1XAnTcZ2LkgQiFGPS1zYOCAScQw68aIdrDP625faWKhhGs+8aQSMp
 O96Z3xbADXtM/AZ+8sealLt9MJj3gGktEUxtIg+ULGvNB7k+hQrFEsyoOwo3mTlwpUzoFqaUDpR
 FvTl+oBNA7w17KiE49nVa11pUFla/8eZgBVhiMXuFvz5geSR8gk7jkHIHCRzzmR8YVgmnLpmLOl
 bHip/NftWxccZQ/SoKHl6pdFw0V8DvGq9wREXMBGl2fcbp6S8iD69HrgddxPArse7jFK1Op/fvZ
 G/vMbv48HcQLgHRER7Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfXyd9D64n8Gbf4
 Bd95b/+4Y46uAzl58UlP3YRf/1ZlyFVB/jUJrx4lhn9hCLAredj8ptqDtYwd56Z18KTdFyH9r+E
 RRXPWn2qB6NWI2Y7wWM2WSwyttxBr0Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100048

Nord boards currently boot Linux under a hypervisor that manages the
IOMMU streams of the remote processor firmware. When Linux boots
directly at EL2 without the hypervisor, it owns the SMMU and must
describe the remoteproc firmware streams itself.

Add nord-el2.dtso carrying the iommus of the ADSP, and CDSPs
and apply it to nord-ride-embedded and nord-rrd to build
the -el2.dtb variants.

The base DTBs are unchanged, so the existing hypervisor boot flow
is unaffected.

Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
---
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-remoteproc@vger.kernel.org
Cc: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>

Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

Changes in v3:
- Rename nord-embedded-el2.dtso to nord-el2.dtso, as the overlay only
  describes nord.dtsi nodes and is not specific to embedded boards;
  consistent with lemans-el2.dtso.
- Drop the SoCCP mapping; to be sent as a follow-up once the SoCCP
  driver changes are accepted.
- Drop the ADSP1/ADSP2 mappings (patch 2); to be sent as a follow-up
  once the ADSP cluster driver changes are accepted.
- Drop the dependencies on the unmerged SoCCP and ADSP1/2 series.
- Drop Konrad Dybcio's Reviewed-by since the patch changed (rename and
  content).
- Rebase on linux-next 20261209.
- Link to v2: https://lore.kernel.org/r/20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com

Changes in v2:
- Add ADSP1/ADSP2 SMMU mappings along with other remoteprocs.
- Document and apply the ADSP cluster, FastRPC and DTS prerequisites.
- Collect Konrad Dybcio's Reviewed-by tag for patch 1.
- Link to v1: https://lore.kernel.org/r/20261113-nord_soccp_el2_dt_change-v1-1-2a7aa55d97dd@oss.qualcomm.com
---
 arch/arm64/boot/dts/qcom/Makefile      |  8 ++++++++
 arch/arm64/boot/dts/qcom/nord-el2.dtso | 28 ++++++++++++++++++++++++++++
 2 files changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 5b99987ec2bb..f433f5966a1e 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -209,7 +209,15 @@ dtb-$(CONFIG_ARCH_QCOM)	+= msm8998-sony-xperia-yoshino-poplar.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8998-xiaomi-sagit.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride-embedded.dtb
+
+nord-ride-embedded-el2-dtbs	:= nord-ride-embedded.dtb nord-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride-embedded-el2.dtb
+
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-rrd.dtb
+
+nord-rrd-el2-dtbs	:= nord-rrd.dtb nord-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-rrd-el2.dtb
+
 dtb-$(CONFIG_ARCH_QCOM)	+= purwa-iot-evk.dtb
 
 purwa-iot-evk-edp-dtbs	:= purwa-iot-evk.dtb purwa-iot-evk-edp.dtbo
diff --git a/arch/arm64/boot/dts/qcom/nord-el2.dtso b/arch/arm64/boot/dts/qcom/nord-el2.dtso
new file mode 100644
index 000000000000..2bd816ef8703
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-el2.dtso
@@ -0,0 +1,28 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+&remoteproc_adsp {
+	iommus = <&apps_smmu_0 0x09e0 0x0>;
+};
+
+&remoteproc_cdsp0 {
+	iommus = <&apps_smmu_2 0x0360 0x0>;
+};
+
+&remoteproc_cdsp1 {
+	iommus = <&apps_smmu_2 0x0760 0x0>;
+};
+
+&remoteproc_cdsp2 {
+	iommus = <&apps_smmu_2 0x0b60 0x0>;
+};
+
+&remoteproc_cdsp3 {
+	iommus = <&apps_smmu_2 0x0f60 0x0>;
+};
+

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261113-nord_soccp_el2_dt_change-b2e8231deab4

Best regards,
-- 
Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

