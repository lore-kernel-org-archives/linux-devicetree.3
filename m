Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004649;
	b=SFszY7SEFJtzP7u6ChaxZpfHHx2CqaaPbCmGvAJHXJtTvExz32aHBqXIjwKQIS6Crupg
	 lYNDLFjy06gbMQFJVewEyCb0S5ZsZ7VwQoE2qd47xZv5BFONBSg/PfLWTpE6y881rnkdi
	 vcYfrTB3DKlumBZvGlzl5Dwdw7Yd6Mi6tTCBVE9r2rGpAbNqIleB7nbROziQcia88aEth
	 G5rcA6uQAYxfn+yrf0pAPmzfj8BJB2Hpkl0eRLQhuk2q0WWGq5asfuUxzzWQqIl//1bNh
	 slbJwV8wuA3DAftO04dZVuIBJjuV7OfUBmF6ccJEsBzb0cWxCKm0QgryoR6plz6qarA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cK2OIZX9IP/ADKzi141S2HYXaFgb6IEMcmySn2s/5lY=;
	b=jBr4RXLCeK+J6xDPCF8vw5+G0ry1s6dZWRgFcAxyuzJUqpvIUKBT9vPci+pLKoyzUnXo
	 vZtw2W4WJbYUQYJ56zVKHvwnp6V+mwUPBPOo87F5zbLgOfI2Kb5gcHsjJHjnOGlfzYzuI
	 1bjENMpWPqd+RWYxwJr5zdaIBxnSlTr8sWNkJ6CjYYsXHYh246U0QeXEiG3ShZrpBi91B
	 hKNkT3UzBfPNjxMPv7DSgxSXgEqa8yvaV1TBqWZbk/R5ShfgOZPv9sNflV963FRBfS4x9
	 puDUzqS2mOcInf5mMt7EsI5fIv4lA9xKWg2v8FIiL62TWFfefA9qLUi41XEzT0mUQTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KCi7yqgI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RH3ya7yL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA3E606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BA3E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KCi7yqgI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RH3ya7yL
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41JvC3597300
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:44:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cK2OIZX9IP/ADKzi141S2HYXaFgb6IEMcmySn2s/5lY=; b=KCi7yqgIVMYEGO04
	ujonuu2rDRHyR+BBRQfBHminLTWSaUUNItgckqzA+IWgn8iimWiPJ1ss2ZYnzXeC
	+v3AoWmqdOVXWE1Da4cgTjMrYJ2Nb+DIbu3iaOn/6Q9Axx7G/CG+BPhaQOugFTSD
	L6YMiTXKN15PSAmv+kz5EqDNVT+X5Z+ETALp+hors8ETgu4S2NqMKvn3Tsc+iTzS
	Tqx3hJtWN+hA8YfK/NNsbIXj5bpw+RfhpOHvoL+hC5GY1P2MwhRMCBrNb/X0cw94
	7J3tgC3VXzmeIOMfaXWytzwCp0QSAbHWTRT14iGCzeT0GdHMpkGKl65UyZf1sBK/
	jtmrgg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqtx19-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:44:08 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa7b42477so2426888eec.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004648; x=1798609448; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cK2OIZX9IP/ADKzi141S2HYXaFgb6IEMcmySn2s/5lY=;
        b=RH3ya7yL2kqz6U7MxfpRPqP+IJATVGcIrZ4zmGKI89fLKnW/yOytJ4ZIw2thGWErIZ
         fB12faunsr0ukOsExygJR6Sxw7yFGuDIKximbBFBuVfBlYteDN8rOjCRfDjPcJNmbbtB
         lFHmF6bONDB71kfh/KF7DXsoc51VynChEDj/wt/Hp2uiGeVbdm2dFeNjqLAgMpz4RQjd
         cRQ5Tpxslc/Vlasu2t7r3L+j3AMkB55csPi3YiJ+U+SXcyCZk1mS8xh7MUQWLrdLIcqx
         7rAbKYYQ3oYgtrwqNkxDXQ629oBrhKhqop65fgUCujIhMAtcURvSTOr47j/RehzS4V/u
         nctQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004648; x=1798609448;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cK2OIZX9IP/ADKzi141S2HYXaFgb6IEMcmySn2s/5lY=;
        b=ucibdiBeKnAOiOrxITbvZWkJs+gidQn6rR6RpUsf98NW1s1pO4tU4BA4rUEwVG+FWt
         Wg8Zf/5pHeXdBvu0i2YbDGn0VivDjb5kLei0PVaxB07x40dG9Dy9QHyfdh2FDMwTKa3+
         Vnes97ISg1nXAupX5McaRo945HrRbrNyP9rBSwFTltfLNr9C6UrAp2wzsUboXPxo9ENa
         i8/Gu+/gdCiFXsN+ooUXubBssi0gJT4p5SoA/IfLdIxF3GdmuhjI++UGQR7g1D+xE24I
         nDKAQdKs23UqLIcB+oTSna4p929m6at00VVsGeWt9VAHWM0c+Fix+Cq820qrcvFtOeWK
         +tKw==
X-Forwarded-Encrypted: i=1; AL+hErE7+oBN2hJEHQQKgPbB8AbuszJKzIM+AmifUy2OXU7VNhRIyqntq3rxes/BAhTzVLNKHQ6MgztfA9E5@vger.kernel.org
X-Gm-Message-State: AB4q+uHltGLO7oerrZMO+ReCjB0udbrIM9tZ/FHCroOPCJo+/a8k2V+4
	MVnsnWMfizK/5yWCUWiNrdxyoHCaXKXWAjXRIgGyQTKaJdiXF//2qBw1vz+zf9zQeggWDXzQndY
	+6uaZro9PkGH1p1/eOKts+NH64qdmboT0nL3ancz6A9/XSw8BwTD3wS4Cayz/+gq9
X-Gm-Gg: AZFdTZd0+Y0F9oZaioyNEbpolGbbQcGn0E0YXKgzxQQCvjoVdbNRbcicmtvBxkIsPQ4
	4pjwQ0rrnlfWaW0aA+0BlkbLeFF4SX4um8CVcG1wDmtoYzFgtqJkhKyWL7KrNN5veYjT2yeOahr
	OnG4KuSew7FghFMrBVWSEQ1opkF00IwV/6PdUp23OR+njs+ywaTDpFrn0tl1ziFfk9CqMIzEtYE
	knkCXflX7tpxL0XT/l5rxmeLs73kxiJ8LuFZ1FjCCQYwaGCuBLRVFYdqYH6dDiLqs2koiN7GAB3
	XHWImRfDThdtYv4BnPJV48J54avGKAxk+5pWWTtoStslfWdRsg/Mdyhc6dqJuMEV/WEAyCM7dLW
	kCJLZcwsrH1OvAhyFuNPWHmZDNJahvve5DcWj3vmnaCKGPFLN6w/orAniJl+GHxgBCDa6pB1sZ4
	Ak2UWX2qrhSs0qOvT/xds=
X-Received: by 2002:a05:7301:3f16:b0:387:cb1:2214 with SMTP id 5a478bee46e88-38b2790d954mr5753765eec.22.1798004648149;
        Tue, 22 Dec 2026 21:44:08 -0800 (PST)
X-Received: by 2002:a05:7301:3f16:b0:387:cb1:2214 with SMTP id 5a478bee46e88-38b2790d954mr5753742eec.22.1798004647667;
        Tue, 22 Dec 2026 21:44:07 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.44.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:44:07 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:13:04 +0530
Subject: [PATCH 19/22] arm64: dts: qcom: sm8150: Add interconnect paths for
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
Message-Id: <20261223-qcom_pcie_opp-v1-19-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=2086;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=CqhvKjSQLinZqJnOT6SoHBo7D4G3R8M6E2Wqy/xzTfY=;
 b=1ApzIxZjSmWAJMc5zVVlkR0K9dQ/cJs/ZBGJpdRTXz2BzvoIwAs9ur0m9TUrktUDIBOiJ7zPL
 iSAO1JfQdPTBfrSPQzFw0+PwJFEkAkKJ3rhSeCbcz42jnS6WRBL5vpx
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: UQHKCilJoitDRwux7wuGWeEQZxvJ6IAe
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2b5fa8 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=bvY3E1ByFFb03tV5gjAA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: UQHKCilJoitDRwux7wuGWeEQZxvJ6IAe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX4j9aiAMIes9v
 z0w07wCNuCN0QQEVo2lFaTbnugUthzCiWlKjiD3WLJ1Meb8LSqTb93aHb8yK3bTsofqYvMB4qIh
 eUdvi4OZdLq8N0LuplXPusjOBS2HdhQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX0vg601PQNsaS
 2NmLpB0aruyiHHEMY0GThroycJyuVjI4/aV7zWCxELwnQXivtv835x2DLh85xSkCs25DZ2VBXS9
 BiB9mLuWMxa3DUKvHiR89yiszSc5ivKdhboIcxI+8g9ET+k0FlTO2LJxsGPUvo9dDoCeONIgJMs
 5RkKM4Wf/PtwEtWEG3hZjebiN4v5wBx0mRvvAMweSaLBLJ1d+sooKLBWCY1M7rIFP9ahlnoOZdA
 cJYq9l+xNBgoEsfqFIusnmT5xXU2ARNUm/rnawn0zyGwEUWkCaSnv5zXs610v+FfP2iPHq9Yb+D
 7xTd3iX1z+k9Qsc8UIZTuijx37OGiRQdktNtjRx05qPhr0Qsx23H9Lgbp5Gmnx4sKSrjvRBHByI
 WsHvg3j9o0t0xEIz4eaQviTqfJcr6VGXgFggbkKiQiLFulnXhqjr07TP4WeBaeUN+zyCktASdjG
 Nek1mFHEVbSK2QcWhVA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Add the pcie-mem and cpu-pcie interconnect paths for the PCIe
controllers on SM8150 to describe the bandwidth paths between the
controllers, memory and the CPU.

These paths allow the PCIe driver to vote for interconnect bandwidth
based on the negotiated link speed and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150.dtsi | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/qcom/sm8150.dtsi
index 293fcbacff34..aa76d7ac3802 100644
--- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
@@ -17,6 +17,7 @@
 #include <dt-bindings/clock/qcom,gpucc-sm8150.h>
 #include <dt-bindings/clock/qcom,videocc-sm8150.h>
 #include <dt-bindings/interconnect/qcom,osm-l3.h>
+#include <dt-bindings/interconnect/qcom,icc.h>
 #include <dt-bindings/interconnect/qcom,sm8150.h>
 #include <dt-bindings/clock/qcom,sm8150-camcc.h>
 #include <dt-bindings/thermal/thermal.h>
@@ -1898,6 +1899,13 @@ pcie0: pcie@1c00000 {
 			iommu-map = <0x0   &apps_smmu 0x1d80 0x0 0x1>,
 				    <0x100 &apps_smmu 0x1d81 0x0 0x1>;
 
+			interconnects = <&aggre2_noc MASTER_PCIE QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
+					<&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
+					 &config_noc SLAVE_PCIE_0_CFG QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "pcie-mem",
+					     "cpu-pcie";
+
 			resets = <&gcc GCC_PCIE_0_BCR>;
 			reset-names = "pci";
 
@@ -2014,6 +2022,13 @@ pcie1: pcie@1c08000 {
 			iommu-map = <0x0   &apps_smmu 0x1e00 0x0 0x1>,
 				    <0x100 &apps_smmu 0x1e01 0x0 0x1>;
 
+			interconnects = <&aggre2_noc MASTER_PCIE_1 QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
+					<&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
+					 &config_noc SLAVE_PCIE_1_CFG QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "pcie-mem",
+					     "cpu-pcie";
+
 			resets = <&gcc GCC_PCIE_1_BCR>;
 			reset-names = "pci";
 

-- 
2.34.1

