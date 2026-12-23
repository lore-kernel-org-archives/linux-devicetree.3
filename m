Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004593;
	b=vMDqgAcTjbxp7erhd6t42Qg7mvOJofa9Fvimn6P+DQs0fik9Ah8sH0Xk7zcSYKZqt9di
	 iKnGZU1Tq0z859G4c9IKyrmaDnDgkIgS1RsM4BsPnvLeNiLLggGhfS/u1swm/AWP0JTee
	 ZHkQ2x8IU369EWbhvQYr3e1gIqECWvrhsvSC/EXFlpXpgQK/6b7PSxSVRr4XLud3r9nRw
	 6UOrRVkwul53dMOqMuSPowCK202bHBp4JzwZg/OfC4IJO6K6EL8a7+4WWzH3fiaGVawpo
	 /VR3+Ch/CFebu2G7PDVMp+T2j57hHH0ZVUFAMRJN2u4Ymgcfl3B4KUM+DRkjA9xi8FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004593;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=s46Qi9WUFWpFk2OudbedkRCDMtxkvlYFcfuCNbnI+8Y=;
	b=Y0lfNKBsf6YB+yYiyV5wAJvLk0yZVQNHRVegHntzmJLTxU3hoXV3e2Mxek33tfV7jM6C
	 Sxdtyrw4pBiJul0p4NPLAADi9Q8hN5iUCumlNf00nnG+pH9BxbdvS0ezAgnpN4TT4MMv6
	 RPBTs7NZ0Ql3Eo2FTecwLhma42eRUYb1Z0SqkCCSUPwHp52IO8ZWlv0h4FQwQijbhtySw
	 0Idlgb2RKRTDwBtKnw87WqaI5Z1UqP82f+Ff4jb8MGgzMP+CQflhqMK1cNZsH37D1O+uj
	 IAvpHpyG08lq8jdfTDVmm7ZhEyEleXrzuMJdG4CTO2gMVqPp96qhbxr8SinLcyTts0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YdcR7HvT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NbuI3Mpp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2AAA606A337
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2AAA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YdcR7HvT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NbuI3Mpp
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41Rh7355598
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	s46Qi9WUFWpFk2OudbedkRCDMtxkvlYFcfuCNbnI+8Y=; b=YdcR7HvT+BNT+ved
	t3VAh8m4Jli7bl3n4WPEmZbHU9nEKfCpO3e4h7bHMWCJTSO4+SQRXg0UUy6lABhs
	hG9CddzFhQtQINdxnYhGig2+TJuPCPIzxYYOf+le1uY7qGg8jDv4mEE9hgMVTINO
	nvF7rFgmGtyUH8q6I9eN4AcPSDacMDhIaRTplgkUNKlsCu7UYNUGgwLSK14zuGgb
	2oMEZMjJvRGi7bunCTSQSSiMj/izMU9nu9r6vMEMpyRT9tjDhjvG6MCvpVhu3SN8
	GkRPBddUjC+bblyi42wqo0dHRMoWcBNCJyvP0DICYvQQkWI3BDjLgiiiAo1s22o+
	iWb8Ew==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj2qrm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:11 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1c68ac7feddso1935018c88.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004591; x=1798609391; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s46Qi9WUFWpFk2OudbedkRCDMtxkvlYFcfuCNbnI+8Y=;
        b=NbuI3MppSPjV7B3H3Wg6A1F+pzRID5lSsknHmDL39ViNQHNNASJ3dZ10ybHyNzdLeU
         fsqgVMFWobtA03uFmB8BKBM0JP19+63ekSx1OXNUlMXdyaHKMYbDhlUtURgWyy51ni00
         HD0EDY+L/CSPHrtGmHATID+w5MiLvMzgsAcXZU3krWnipbu7NE3yamHV6/D0+fYeka4+
         0LbCvUNaC1GGBiiZRpsMm+zILeXPMzoeWhrJ89+z/LlJMeM0n8lTipv6JVbDVhgwDvUT
         kGVXp7fKML0J2GherfYIq0WjAjYgbfmlr/SiL9kXMVHgsUZmIBsQZOkfST4NAeIUcUpQ
         YaHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004591; x=1798609391;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s46Qi9WUFWpFk2OudbedkRCDMtxkvlYFcfuCNbnI+8Y=;
        b=tUbD4gkBnrRWyGzulQnB18lZDSKf+Eg4D7LMpQdtgCgsq9HTpvpKfm6A512rRG5Tvi
         wEGTXWVLPPTUYo7iEVPjrlmCBj/vT0fYSz4eTQhUtiu1nN2ZtHAAZ/d9cQQiAbB1Hi0J
         h+kl4t3682K85mfGzHPiRuid4VsAsUgkmxlMLg0XBWw52jPWyFnt7a88ofbShZQtDV21
         sUclAOZy2yrn0Tuj33SJoLQL2sVYJuOrY5IOy1nILDhhNzH3ODPtXwKMBx5+i2VF9aET
         Z4cBTOcWYlboJcb0PmQm2SYMB6HB48ukWeI8I+bnW1uZcB+PRSP6iRrvNDV759MB7tZt
         qGag==
X-Forwarded-Encrypted: i=1; AL+hErGYW4M/2zh0gwxfaN99Mp7UlOx/dB2bqgcjz7nTlwkXSTP620UpNdxSXIbU0zVRnEHQxXa4xTZxYnVG@vger.kernel.org
X-Gm-Message-State: AB4q+uHTuDbWrCfMRiceX2wzPt0L1Ckofvf1PVuWPpesAaTx5vvFVvFR
	Mw6k5lkCm6Vv9kIfrxjBrekdwObnpKSCncIRRTHfQFjWJmSca1FBDLaRkF+y7AWy3fjudCzTA2x
	cr+HU+aRfr9FlicJKvDRoGjbAOk8dKBH6oFxShYfA3zUpn7ZoUOs6BTGKvmkb0JeI
X-Gm-Gg: AZFdTZeaQTesxHZ+rjzsgLQ3UYZeAyCJiTZIvZfqtLkK0j31Efx3RXSkU6J5QrfZ3JH
	rGmiwgRTiKnhWILMNcAXUJqmC9mZ8HdV1wARiO3WXg53YVqrRmiLkjv+kKpz7Xot4fqkn8cshrn
	xBTx7jSFuGOEzqrFLhK+W8W48GGFeJDVmwm8Jgv68sFABKp3KqBy7WOU/eQ01BDxDDcdLHD6Ozg
	XIOUS8qDei6gdaCXdLL53Q9tNb2twOHwSYckgohxxO9kZtYN02OMavJwGZ5iJzGQ27+mY6O2S8Y
	OgpJWiY4G8A/Kf3FxTJv+u49V8LglS7rhOoF80YIIXNGa0JBlz3+GyFcVAXPRXroJlRCzI3yHcA
	O9vlbglNp1ppvbzqyBCqtL/9uj1Seb674VdY2+ilT8513hNrF5gCr2p6UFwt3fd4eqHq05iPoMg
	a5SHkbRjTpCV8SeXQFbI0=
X-Received: by 2002:a05:7300:80d6:b0:386:8d2:929b with SMTP id 5a478bee46e88-38b1fc8a879mr5412769eec.23.1798004590747;
        Tue, 22 Dec 2026 21:43:10 -0800 (PST)
X-Received: by 2002:a05:7300:80d6:b0:386:8d2:929b with SMTP id 5a478bee46e88-38b1fc8a879mr5412744eec.23.1798004590162;
        Tue, 22 Dec 2026 21:43:10 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:09 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:49 +0530
Subject: [PATCH 04/22] arm64: dts: qcom: sm8250: Add interconnect paths for
 PCIe controllers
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
Message-Id: <20261223-qcom_pcie_opp-v1-4-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=2564;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=FKD/kRyhlB/TL+NaS7BVYoK5yD7lUyd7miIgHqTcdd8=;
 b=t9g3PI4jdQm9PsirdHLTkjvoc0bsu/qCR4pie/92I7bjXaTmpFYsx+NWdcB8aURDxd6/EGOB8
 Y+1CyJLOtcECYi7f+tsm9n/d1ERiFZldFOfUHK5V8+8CWQSh5QMYpQm
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b5f6f cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=bvY3E1ByFFb03tV5gjAA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: fyCwGncBySC08ZGJFDqaIEO-_Om-ls_N
X-Proofpoint-ORIG-GUID: fyCwGncBySC08ZGJFDqaIEO-_Om-ls_N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX/bf0qfTSIC5z
 HXlWXo9F2Ntha+YDDtfyRDIkwJVEw3QoM2eiGUpmDp/UPSERHYcy74oDf5mgwJw9SHw71Jw+3Ik
 2jtLxi+FRC5MHlhq+f002ohdxVBNOGQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX7mbo0sEI+IVz
 7ZKorBIVPAcPkNMEYNJwaBio/P65D1rPthiUT5hBhhsxYCLOIep0CAkhIXgvpF2ADM6vEwXffyH
 dq41D37dkSrP5nHFLc54EwHCHIqKq9J/Wvm3r1sgRvIakN7fbRL+sYJwV0uW9HxwDWAtUsPrUDC
 WS7fp2s2QUs75uuucpAVp07d5IKJ9ea5Jd03h55fXZ/J5orS3UiYQaSOQKsgU7hcXunqD6M9cF2
 ix4+MIxXBiCGSlGTBWp6FRdViN5vIZHAHx1cz9qfHRoUz19wecwnppPMqVIrCO7YR3q6LmEPr9J
 MsUmz/oMufYAu3CsUWcqwM04xZbgVm0TXYJLNnPxjoVlKQmMt2im5YPupaQr537xGWURSjglt3T
 6SKaIphyGPKDQX8oobuSsyb7+za2xL42qKFWIH++nfg2hKOH4YTNahIOdDl+GzjkRy8QhsdVf0K
 1ytGz9g0qdhRv7IluWA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Add the pcie-mem and cpu-pcie interconnect paths for the PCIe
controllers on SM8250 to describe the bandwidth paths between the
controllers, memory and the CPU.

These paths allow the PCIe driver to vote for interconnect bandwidth
based on the negotiated link speed and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index f415da478c99..28101b7c68a4 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -13,6 +13,7 @@
 #include <dt-bindings/firmware/qcom,scm.h>
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/interconnect/qcom,osm-l3.h>
+#include <dt-bindings/interconnect/qcom,icc.h>
 #include <dt-bindings/interconnect/qcom,sm8250.h>
 #include <dt-bindings/mailbox/qcom-ipcc.h>
 #include <dt-bindings/phy/phy-qcom-qmp.h>
@@ -2202,6 +2203,13 @@ pcie0: pcie@1c00000 {
 			iommu-map = <0x0   &apps_smmu 0x1c00 0x0 0x1>,
 				    <0x100 &apps_smmu 0x1c01 0x0 0x1>;
 
+			interconnects = <&aggre2_noc MASTER_PCIE QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
+					<&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
+					 &system_noc SLAVE_PCIE_0 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "pcie-mem",
+					     "cpu-pcie";
+
 			resets = <&gcc GCC_PCIE_0_BCR>;
 			reset-names = "pci";
 
@@ -2327,6 +2335,13 @@ pcie1: pcie@1c08000 {
 			iommu-map = <0x0   &apps_smmu 0x1c80 0x0 0x1>,
 				    <0x100 &apps_smmu 0x1c81 0x0 0x1>;
 
+			interconnects = <&aggre2_noc MASTER_PCIE_1 QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
+					<&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
+					 &system_noc SLAVE_PCIE_1 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "pcie-mem",
+					     "cpu-pcie";
+
 			resets = <&gcc GCC_PCIE_1_BCR>;
 			reset-names = "pci";
 
@@ -2452,6 +2467,13 @@ pcie2: pcie@1c10000 {
 			iommu-map = <0x0   &apps_smmu 0x1d00 0x0 0x1>,
 				    <0x100 &apps_smmu 0x1d01 0x0 0x1>;
 
+			interconnects = <&aggre1_noc MASTER_PCIE_2 QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
+					<&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
+					 &system_noc SLAVE_PCIE_2 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "pcie-mem",
+					     "cpu-pcie";
+
 			resets = <&gcc GCC_PCIE_2_BCR>;
 			reset-names = "pci";
 

-- 
2.34.1

