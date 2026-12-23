Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004612;
	b=oONKwVqRqKgLG2Vby95nJxWGP/pbZNhAXC19zdl1hzTvq3bzejreI+nxPCTvfcP005Pt
	 zRmvnzJ7ATLLpU8G8ZfhpL6ZKCS6LgGLzGPQsy46nqnxBvhqOy6Ta4IbwA6sbxZvWgVwd
	 cpptJjbhNPTYeoRcEYmWKY9WXzBBgXSKQ6DT6ZN/L6gCNP7tDMT4me8aXCcd8MyL05cpr
	 KTdNML/ajIPDGCsLaCQtMZ0tPIfyLjU5ypA+eXhEQD+NASIpVpYGVqvq9sm5Kfqs8KFAV
	 Ch+bKFvGTVi6MVOHXM18vU6+Kfa54Mzjc21HbahBZbTh8RwRRih/gsMDZOQ98c1KzPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004612;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LEhn5VspnqvfMxYYUZI7oCl50mugU49mB/8PEfjxYFU=;
	b=IHXHr2/J1Mji6RU0osYLfFze1H2DsqsW275p3XpAcdiToarvsEfmKWG3CkTEzMr615Vc
	 RQSen1SMPEY7+IpUOVd44CPNmgfkjMJGaicqIVn6wz4gc0JOLRMG8DnMSMXg5+vgLmD0K
	 /ama/Y45P02pfaUuXtAuvM/Hbx790kOJubmTFMVBTdZ9l3BbCelUbbIPvs7Pwe3z0OJzK
	 Us1LNQJT2aMKBhzaIX8tgYCPGB7ZkcT3OnkdZtSor/GK6m8ddYN2FD+5PKboI8NkzR9qY
	 QSQR1fqwM6WFqpnhacRfXpk7KjZ0pSf+EqbKp6jqDLaK4XXc0PL4VuyQdAgaLvIt6qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SBJLY7mw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BqW9ciHm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABC8606A336
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ABC8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SBJLY7mw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BqW9ciHm
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41lsI507563
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LEhn5VspnqvfMxYYUZI7oCl50mugU49mB/8PEfjxYFU=; b=SBJLY7mwwFXFn6v/
	xQpyxYbxv0aBR/SkvfRQMAWvsHXV4000+uz14lvQbbdEFjR1v0OPEVYi+OiGHjRD
	UlD8puENQCTcNkHLA0i2nT41Rbfd7T4r0Vj9te2VWV37pETf5+urzudf0e4fhWEk
	bzLQdJzak1aLYrKow72SLszgt5N+CaufxTnp8DWXKErRT2Gy9rLs00D7iVI0FtbW
	c1JMJCEdc5uRPsnG3w2Z59bckuhCoDDp82oHYWgavus7C96RmEILluGnzpuANrDm
	imV2ag53q63pnD1Wb/+SA3FQGFb2H9XtrKozrLLmb2EdYOi07THZaenTlKMUOG+x
	W13BZA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc43rmf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:30 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa8523538so1534891eec.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004610; x=1798609410; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LEhn5VspnqvfMxYYUZI7oCl50mugU49mB/8PEfjxYFU=;
        b=BqW9ciHmvGpj1+Z8LQe6vQuRqDQxBNO1tuTgDJ3KJU9ike6eR1WOBjBr3QakVxinQX
         ALb8yNotWQg52CJgk3iEYRCEdKTm8pqd9Ft8Yi3UHRJYz2SxmyVDC0IdLwo+z/t/qj4u
         TnIEBq8N6ejml/N5gOFuTK01UyuiVeIix+GjTdaJQKfjEDDBKIYaySzcspidMt1EkOZ1
         SE0lRX3CD64PrjynU1rjza/3JIjXjc1Oy3LIGWCx/SyeLXQxA2VHNNtb7RPwkaxpc81C
         9YmU4IAho3tY0gQoQcvd3uX/creWsTI5p4+zoXely3eoMuY5jvNB49ecJ+XKjkrkBv1O
         3/4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004610; x=1798609410;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LEhn5VspnqvfMxYYUZI7oCl50mugU49mB/8PEfjxYFU=;
        b=LIYzj5TMYpe1X8n9ac7ZU5xbm8Pz37DhOobQ6NkyfV097Abw+AcfF4tI6g2Anb9djF
         +p0ESJVH3+2ikZCwmxaTs7K+3AYcQyzVkPi+xKecFY35+VLdv8fpJ9N77EuPLpkt+Zo/
         AR02X9vMv3k1sgoqeVY9m2ABiGWSV6pcDdN6fXi/j9rXaU3AmzjZ3LsMpOZCyjGly9ml
         Yc/dQeaJ/bpfp9GxsVV1EsjfWfgIxQV4X3zm4ztV6hAZn+ssRceA6XmYyp5oPvg/XYjk
         2eH/rPARe13o83t2htB2EgzJ+l/DlZABT/qIgMBkC5w51WeOzs1mkrUwXKEJ9muRK5xA
         p/jA==
X-Forwarded-Encrypted: i=1; AL+hErFMvjh6V9cHnrZ4pjDvpT3dqtnwD0Kl5FagfZjCoaZNqN9x8z8O1gDDLv9wdzeZVnHmnFhdf0uJbh7m@vger.kernel.org
X-Gm-Message-State: AB4q+uHBrfJc9CI5YoP+AX0CbYnJqEe2elAjsIjNTesY21g268qSq8ht
	4BsooPp5KKJXQRx3xgJe6f1jyNSW4Gsd7jo0wbDtrrRYrAxTq3RHUBZm6+8irjAPYQZ19DAErsy
	3TFwK87NBYgJuDis8Os0V9joS0UIJAmM836HVF8cFVWStx7kULA5BcMumQEmxxYxu
X-Gm-Gg: AZFdTZf500rltBCt4vgz42sLp3g1Il/TDsUxlZuD5dVqkIRuTe0Kr+LDeZA0xKPzxtv
	uVeFrpS9EuS3rUEpYQUy2PuOJWn0HOlQxQuGHQCBiwgGhI40BELha6kLbD5SsfLhDtVR+/Yu4TP
	tBB9WRL4AvMNLLvJcKYV325F/It9AhQC/R63JPP943KyQJjkROEikTiFcrm9pc/SYcM05kTVvMJ
	bZ3271r8jAaLmN7UjMUGmb3ep4SqQC5dKyuN7IsBMSDVD48rI++S03uVPPN1phmu5fVLWQ2AAX6
	fq3XIR4ihSWw6ujru78DVfpNk9yMBNabeeVv7jTrMkKsAGWs8b+VnvDQFb4vqKmZF3f+Sv8afTo
	BmMg5R7QfPikzDBAlGiyCjBPh9dzwvuZxBqg4yVgl7a6rTILGXBd6E0B3iuVuREh3Qk+VOZSPUq
	Hm58yqKs46CDCcZfUBVso=
X-Received: by 2002:a05:7300:8c2c:b0:383:f646:9feb with SMTP id 5a478bee46e88-38b181e6c60mr5659888eec.2.1798004609846;
        Tue, 22 Dec 2026 21:43:29 -0800 (PST)
X-Received: by 2002:a05:7300:8c2c:b0:383:f646:9feb with SMTP id 5a478bee46e88-38b181e6c60mr5659843eec.2.1798004609110;
        Tue, 22 Dec 2026 21:43:29 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:28 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:54 +0530
Subject: [PATCH 09/22] arm64: dts: qcom: sar2130p: Add OPP tables for PCIe
 controllers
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
Message-Id: <20261223-qcom_pcie_opp-v1-9-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
In-Reply-To: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, mani@kernel.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=4367;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=W9pTKJmecsjAWu5j9ug/hYS2V1xPcHr7p32tu9WX2Bk=;
 b=/vp+aAuCI0OjN0lfAdCR3aYs7BBcWgKNGE3IwQiun573EKuzau73TV3S/MZee5xI9AzT9G+iq
 v3nPRiUkVokCuqDHxY6STiG5J29CYxAdVXL0sWTmZa+PPidzxiiLcFo
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: TM4d_6Ps2GhBrtdmdFBahmH-IXduloXK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX3eMsLriqLYnh
 TeVGSbH0J8FItuUvwDmmKrgezCqhTKJ4lAEiLIlaox0w4Nwfc301MkCyEvRCNAe3qDgHIuy3dYR
 MK4oBiFhoRIZbEHeLp+IucjXkGSaSNYbYz6egVJ2sxfqzo0ssT72MywguR3CKbh37dV4r2y7/D0
 vYtCeRrLhDuN3u17jUOU+N63dJL7LxhenvkITOAICtM9qJRdVuajIBgiOq0HaDy2EDRI+WAIaOm
 hfln90Wkh+T8KUqhyfgvK1xYUFNXZBaCYXsaHZ3nYsBT/9tTUfCGsOAXS3ExBVDu63XccX9WcG/
 DNujkPzpyH/KBCtjo553zaKUFEWo6CbJabJRxJcC8u6gtt5FGLQvKC8Z1r1jDBMKsXAKfGNEtUV
 MJ7rQcS5TbxZUMixRyrWyWVbD5/KdZoM5mNJrd7RZjkMIK+KpDly2aoHd+HeSTILksYNcKRzKPK
 WxFOOzXuJGavhOEaeiA==
X-Proofpoint-ORIG-GUID: TM4d_6Ps2GhBrtdmdFBahmH-IXduloXK
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2b5f83 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=xTuWgevKKEmUOcCBws0A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfXw4hKrZJ9TB9n
 /DONC3n/mE9c6DdjpN/J/3ARC0Yrha3xExJZQaTH9Y/igaZIDtUq0WbgPfeD7WmqwXOkiGF83Nh
 a3jbLHwTL/xNAaPcvbbr2SdQa0OLPpA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Add Operating Performance Points (OPP) tables for the PCIe controllers
on SAR2130P to describe the supported link speeds and widths along with
their corresponding power domain performance states and interconnect
bandwidth requirements.

These tables allow the PCIe controllers to scale their power and
interconnect bandwidth requirements based on the negotiated link speed
and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sar2130p.dtsi | 108 +++++++++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sar2130p.dtsi b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
index cc4077005e66..f30bfb7ddafc 100644
--- a/arch/arm64/boot/dts/qcom/sar2130p.dtsi
+++ b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
@@ -1283,6 +1283,8 @@ pcie0: pcie@1c00000 {
 			linux,pci-domain = <0>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie0_opp_table>;
+
 			interrupts = <GIC_SPI 141 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 142 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 143 IRQ_TYPE_LEVEL_HIGH>,
@@ -1339,6 +1341,58 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 
 			status = "disabled";
 
+			pcie0_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
+					opp-hz = /bits/ 64 <2500000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcieport0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -1401,6 +1455,8 @@ pcie1: pcie@1c08000 {
 			linux,pci-domain = <1>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie1_opp_table>;
+
 			interrupts = <GIC_SPI 307 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 308 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 309 IRQ_TYPE_LEVEL_HIGH>,
@@ -1465,6 +1521,58 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 
 			status = "disabled";
 
+			pcie1_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
+					opp-hz = /bits/ 64 <2500000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie1_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;

-- 
2.34.1

