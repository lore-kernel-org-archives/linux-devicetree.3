Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592933;
	b=O5LNolM62JRwBjFqyCOE/v0GDzFpDvPDk9Roxj+sXweMsEwVceH5vTouwkFrVcLd+nee
	 DKuZTiw+tgA4e7J46xxqT0kBP2vcpxu3JOroAj1jgwAAHUpHkzIO2R+VKipvpX9dZU4+2
	 lCd+thHVerdz+zNclWW3UIPRBmAti887FNIGU/mQCZvF0zQIDUEqUlNooL4TwdjBITviW
	 qcIXKkPQH25NlDjRcuzlWHcrKxKHzoguep5uWs9Q3lmlSKSpO2lqAuoGLTjmZlbeAiIVb
	 ieGavzuJ1/+CR7vV7zvqFSNXKWPVvt9QUEfRaaS/RSY8V0z76EEVMab/0Fq4vM+yv7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592933;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f6hz6kB5wCgEgCXhJnfDN4t+2Ouz3bE5JL1zLYwM7Bw=;
	b=LyZPzq4xzhWzB6welq7EzskoLsq0naWnP/0bXGGWIBNivj21LB67J7VSxbQZwCQWYeIA
	 UOhJVNz7OQdygDE+IvnTR32Oq0/uffwUhU66/vZMnA6JldlS3ogNpsL09wghLCNG4c7v+
	 m6s8tprpZE9MIz1a+hzUMmUYh9KuklDKLGPAAu4yMizPgb1BfM+MT7FWMn416wFpWLLMW
	 TM5i4CEPj2mq+HoRFyP1vNn6nnGLV0A+ATWaNe1eLOQxAloDjKXCJ4MOc9PTfA+OopEiA
	 +A7qHVldBI3rP5au3lV1L9H73dcKZSEb2I7CRz/gXe+JL6kdvUAGfIvItxgUhPkleWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0qiVyMd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YrT5Tf6H;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674B7606A331
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 674B7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0qiVyMd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YrT5Tf6H
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q0ei923042
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:22:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=f6hz6kB5wCgEgCXhJnfDN4
	t+2Ouz3bE5JL1zLYwM7Bw=; b=f0qiVyMdirIYWWVu3m+Itt/0GEjexXU/odp0oI
	ZsbcbGKU+pFa4SQ5sC/SCvKi3aEhBQP+pKW7KC59ssPx9rL1a/7w2XO9V1QeIv1k
	/vHDQmX8uzRsZk3uxzuOswwfiVBf+xOa/1QDo39kLAZDLysNLNZ9T0QXxKQFJKV4
	o1kPBqXZ+pXanFNydrQTzBFg/bV5nqL+oF3WEtX3E+t2xeDXM18geOQxMIYF9laq
	vl68sxXqWTbX2lYLhDPySHkeZavt9zk7gvnecbVPtjGRfvG681v/9nZa4n4wocrk
	vFKATiQEwUAh2Izmx8bA7GPUx1D8+sKGTPJDmnLPjo4zc1sQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hub0u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:22:11 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1787470a91.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797592931; x=1798197731; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=f6hz6kB5wCgEgCXhJnfDN4t+2Ouz3bE5JL1zLYwM7Bw=;
        b=YrT5Tf6H/ro2X7CbDCtoj3c9fPjsv3Ha/zQolPQKD+fpUFa5kuxa4gKuNqFmFRV/fd
         bJf8cPChf/WYqKTO2oTgNPeqtAo+pe7rvm0Hk7WShW5tQs2Tvgew3VXEhioKJ9Cnx4sY
         0B0W9jEZv0+QplwKB1eQJUuRtaal5csBxCA5aMy6FP49XySObIys6yS1apQ8F16YkvTS
         SyBTmuw1UX+Eobdx7kaEqdxLgm5x1v04ayeTSG0r29aWH72Za2YKd1uw3PH7hCzEhakR
         npYHheyHnXWVLrsAW69m6pksqQtVo3VrEOra7ymJvimsWCAOKYd0Me/ecAFOpAUIACKn
         B7KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592931; x=1798197731;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=f6hz6kB5wCgEgCXhJnfDN4t+2Ouz3bE5JL1zLYwM7Bw=;
        b=WctRPBacNiswliERMi3r30nc/G1h9+L1skk1u8Yf239OE0mi6F51Dl9571bopYWDCy
         5kGkl5JAoqgpUNgWRXw9YQGsjyNfaMkqcJvTwfjIlcBo/DoCpPumoXX1Cu3TNdC/tHLK
         SrJPFY1AlP5kL59y23F/JPONLDbbgbUtcG9HK/inmDCxSyF0sogHt4Jj3TlVLNaVtjbc
         /f8yVC28LqIV4GkU+oBioVLMzi46abaBhfZwN4yDPDtw8Y69u49r7agK1gj+enIv1658
         ZpF1EuIqhiBLnYmNhjfZKy9a7PdIlbsyIPNcA3lxjcV+Efa6eHbmXAdfc7PMqPg/5HMT
         kOpg==
X-Forwarded-Encrypted: i=1; AL+hErFPoquX/oTXxq8vjw83SsoXSxx/1KV9tiGDsk1uhEhIeHreF7/wD81670+66fRcKFQA1VufXBB7gORW@vger.kernel.org
X-Gm-Message-State: AB4q+uFiZH2T8CnTVHE1MVj5KvtExyzREk9C/jjgZyQisSYEUh7ifTVO
	1wKlmnVsGrRIjctPHtgUKWYMOYaa79PeWZuV7hsTI5KMsSXr52Pb1It5M9TEWAv6EVoSYMBDUKX
	I+OAoRpnGSlANa3HU8gTPXZD+ljqy4sCexrBZs+J/welxaabLbatRvBwY+c2nfCWu
X-Gm-Gg: AZFdTZeBui7LnsBYMVlvRuG22+rn1Dwubwa3pHxdUkgN6lI9+89BwjyDpPJ4740508v
	oN6ncZjwBt5Nc7BibT3UMefVTjVNIXGFfLxdI2KPXcETFdCfbFmUJZB+XPSI9BwBZfmSOG6znmI
	dv58/v0IU4h7yQZYx4D9QavyIQ2ODKj4X96vt36/jdRF9+/sP9NMm3aAUhCJufL0TFu7oJKIsU1
	kqlnCjfWsMYS3EEZ9ZHVL9AlDWTjekNGNUHtXuqGYFuxlOrRGBuY9raQyD+NKiaG+Ng2bXf+kYa
	+DsNeZGpLkLTqF5Qyai3suKlhFmDibjXK//tPwnArUsRZ68yfdHJwTtqDMFKrhOdGIZQQ+Swvwg
	f+BIwVJgBPurZnieXLQyjD+atT9W/IOQZQilqyfeb6r8ydjLO1sWfSKwiWvgOqM9pALDzFq3Lgn
	nyGq/MgC0cS1p0M5mrs90=
X-Received: by 2002:a17:90b:2542:b0:3b3:ba43:54bf with SMTP id 98e67ed59e1d1-3b97023e3camr3736175a91.27.1797592930979;
        Fri, 18 Dec 2026 03:22:10 -0800 (PST)
X-Received: by 2002:a17:90b:2542:b0:3b3:ba43:54bf with SMTP id 98e67ed59e1d1-3b97023e3camr3736136a91.27.1797592930230;
        Fri, 18 Dec 2026 03:22:10 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b950d5bc7csm15513604a91.10.2026.12.18.03.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:22:09 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:52:03 +0530
Subject: [PATCH] arm64: dts: qcom: monaco-draco-evk: Add SDHCI support for
 SD card via overlay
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
Message-Id: <20261218-monaco_draco_sd-v1-1-64dc55764fea@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAFoXJWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3dz8vMTk/PiUIhBZnKJrapiYaGxgaJGalmqoBNRVUJSallkBNjE
 6FsIvLk3KSk0uARmjVFsLAJx16MhzAAAA
X-Change-ID: 20261218-monaco_draco_sd-51aa3018efe1
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, dmitry.baryshkov@oss.qualcomm.com,
        mani@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797592925; l=4397;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=MDUhHzNHrEordTyIjOIUGkztto8+LCs/HXT6I2Q2TSQ=;
 b=E09Yjv0auwLb1gYO02tqN+d9JY7b7KfrhKwYBXuPDFGKXJouw59FOLvSVLfChy6EWhCUMC50o
 A+TT6RE1497A8TjQELCuZrIb211xalrMd2NuUkTMIFr57pTxXKoLIAt
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251763 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=eQkAM9Q00kZnyJFyBkMA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: 2W4u_35blKyn8wU3_80kuNQ2skj3E1n4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX6V96ZDEXAqWU
 iq9AvUlKjfs+nBv3rnWsNAwTIt+mqAdhzqu4GlMJSl/c+dUQXgXdssgZs986jwcXrdIhqu48rGN
 fNwWhvvtakaKkh756TD6GEb8hqlwCbvDV+cPlmyyl2cNOnd+/RMTU6gwTkAy0bJCZ88PX85PwI5
 ji3klCH4LZ6mZjQxGGE/5yvy0thmvddMamj4iIaOLZuL3X14LcPqELg6DFgYu4mZNwtmEHAYa/G
 fRGZ2138alzmXmjFRqtzBZXlZGaemAXEhGwKrdCIbmqkPVvVgaUd2sLmFki5938Q3LDmTVSLTBo
 UVInNup3jC6PFfQhKbLoY7GZkWlD9FqUjxBnxlv735GYZ617dSH0C+wyR5X0kbars+HB7QjqtX4
 XYgU3xwurKvxlsp5L0aYpexw3C/VwWnuAl1yocIfLTYbNLX2/HofV/KpLb4vZhy93OxewGXlLaV
 5IXbMZmf0tXA7EefDZw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX8Qv5aET8v2WM
 T7WEg94/JmmB/+HG/0iJAy5dzARJxwUNd0kfgD87XeEdAyTrogGwi6gTjd1HRg7K58TOcYVYFTo
 sq/jf+bPOswnKsQo0ueuA0UsFP0q1S4=
X-Proofpoint-GUID: 2W4u_35blKyn8wU3_80kuNQ2skj3E1n4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180045

Enable the SDHCI controller for SD card on the Monaco Draco EVK using a
device tree overlay. Add the fixed vmmc supply, the GPIO-controlled
vqmmc supply that switches between 1.8V and 2.95V, and the card-detect
pin configuration.

As on the Monaco EVK, the SoC has a single SDHC instance that can be
routed to either the SD card slot or eMMC, so storage support is kept in
overlays rather than the base board DT. Drop the eMMC configuration of
sdhc_1 from the SoM DT accordingly; an eMMC overlay will be added once
hardware with eMMC populated is available.

Also add the overlay to dtb-y so that the standalone .dtbo is installed
via dtbs_install, allowing the bootloader to select and apply it at
runtime.

Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
This patch depends on:
- the Monaco Draco EVK base support series:
  https://lore.kernel.org/all/20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com/
- patch 1 of the Monaco SDHCI storage series, which moves 'supports-cqe'
  out of the SoC dtsi so that it is not inherited by the SD card config:
  https://lore.kernel.org/all/20261214-monaco_v7-v7-0-75d69e816c73@oss.qualcomm.com/
---
 arch/arm64/boot/dts/qcom/Makefile                  |  4 ++
 arch/arm64/boot/dts/qcom/monaco-draco-ac-som.dtsi  | 11 -----
 .../boot/dts/qcom/monaco-draco-evk-sd-card.dtso    | 57 ++++++++++++++++++++++
 3 files changed, 61 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 715d3b08ed6c..d6cb90610b28 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -108,6 +108,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= monaco-draco-evk.dtb
 monaco-draco-evk-el2-dtbs := monaco-draco-evk.dtb monaco-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-draco-evk-el2.dtb
 
+monaco-draco-evk-sd-card-dtbs := monaco-draco-evk.dtb monaco-draco-evk-sd-card.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= monaco-draco-evk-sd-card.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= monaco-draco-evk-sd-card.dtbo
+
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk.dtb
 
 monaco-evk-camera-imx577-dtbs	:= monaco-evk.dtb monaco-evk-camera-imx577.dtbo
diff --git a/arch/arm64/boot/dts/qcom/monaco-draco-ac-som.dtsi b/arch/arm64/boot/dts/qcom/monaco-draco-ac-som.dtsi
index 2016cdbb3ef0..5c0994286b9f 100644
--- a/arch/arm64/boot/dts/qcom/monaco-draco-ac-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco-draco-ac-som.dtsi
@@ -243,17 +243,6 @@ &remoteproc_gpdsp {
 	status = "okay";
 };
 
-&sdhc_1 {
-	vmmc-supply = <&vreg_l8a>;
-	vqmmc-supply = <&vreg_s2s>;
-
-	no-sd;
-	no-sdio;
-	non-removable;
-
-	status = "okay";
-};
-
 &serdes0 {
 	vdda-0p9-supply = <&vreg_l4a>;
 	vdda-1p2-supply = <&vreg_l5a>;
diff --git a/arch/arm64/boot/dts/qcom/monaco-draco-evk-sd-card.dtso b/arch/arm64/boot/dts/qcom/monaco-draco-evk-sd-card.dtso
new file mode 100644
index 000000000000..d00c9034b94e
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-draco-evk-sd-card.dtso
@@ -0,0 +1,57 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/gpio/gpio.h>
+
+&{/} {
+	vmmc_sdc: regulator-vmmc-sdc {
+		compatible = "regulator-fixed";
+		regulator-name = "vmmc_sdc";
+
+		regulator-min-microvolt = <2950000>;
+		regulator-max-microvolt = <2950000>;
+	};
+
+	vreg_sdc: regulator-vreg-sdc {
+		compatible = "regulator-gpio";
+
+		regulator-name = "vreg_sdc";
+		regulator-type = "voltage";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <2950000>;
+
+		gpios = <&tlmm 32 GPIO_ACTIVE_HIGH>;
+		states = <1800000 1>, <2950000 0>;
+
+		startup-delay-us = <100>;
+	};
+};
+
+&tlmm {
+	sd_cd: sd-cd-state {
+		pins = "gpio77";
+		function = "gpio";
+		bias-pull-up;
+	};
+};
+
+&sdhc_1 {
+	vmmc-supply = <&vmmc_sdc>;
+	vqmmc-supply = <&vreg_sdc>;
+
+	pinctrl-0 = <&sdc1_state_on>, <&sd_cd>;
+	pinctrl-1 = <&sdc1_state_off>, <&sd_cd>;
+	pinctrl-names = "default", "sleep";
+
+	bus-width = <4>;
+	cd-gpios = <&tlmm 77 GPIO_ACTIVE_LOW>;
+	no-mmc;
+	no-sdio;
+
+	status = "okay";
+};

---
base-commit: c29d41dd147094d6619f850ef7c11c71d1dc45d5
change-id: 20261218-monaco_draco_sd-51aa3018efe1

Best regards,
--  
Monish Chunara <monish.chunara@oss.qualcomm.com>

