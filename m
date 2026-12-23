Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004635;
	b=x6aK32gNuItw8BBe0xyDZdSXrncYs/JwUikDKA7xU1Psxyt+5piRjQlBEg0aDbD2gWYR
	 UVyrCCD0OgvRciHJlW5QsfhxcHHqTWR/EkNXz9lAbrUncJEc35VrMp0tDkTURSDzZejuf
	 oKSpvddFh8zXQsuc6wwyihzc1iSIvDD31QPeG67pRL1RUV4GJJz9WhqX13oue3ozRVBpJ
	 N/oxIXoOJzlGMtD9km3M0whwiaVGETcjpS1VOFryYxgX+miXPYYmx2R+rBupsbQLKvJ9O
	 1kos2oxhdAUbyCJlKOfUNCzZl3mloREdRzG/l2KxpZs3IdMXWp3aW/GDydJMOwTR/LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MS8jgmzfKpzxxmsGdHDgSOY6a94CSALDuGOXiRCnH54=;
	b=Gn8mBg6PJZQv0YfGjtyxunGcCNCwMr3FEwtdMf+SBeEEQ9twiclPgY2srbuOGje0nmIN
	 QqiYKmgWNOY26g47EDtYeu/3DJqPlV42mwZLC7/x6h4Hwhqk9EQqTpDaozQ35+iHhc5QK
	 dpcIjRS2utDVfzzYS1zZUK6zP/FUOi1OIvybLsKqI9WXP8KJr7e5Ly8MPjb4O0XAP2pcV
	 F7wcGbhWF0nMywt9nrjE06kfq4KS1VXc0+QiQpei3yh2CxhcMqpDdD9gcHzIg5Es4uyiI
	 Nlf+0AbpGSITCMeJAgMd0/DVkFyHm3WxQ3dGKfEfhUXd0kcroA96d8m5q2SxrnRznfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZTsK6GT6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TX7p93Ao;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A61606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A61606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZTsK6GT6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TX7p93Ao
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41NfV4190661
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MS8jgmzfKpzxxmsGdHDgSOY6a94CSALDuGOXiRCnH54=; b=ZTsK6GT6QQZe/39S
	+Lg0HO39xWuDBmugtzguIC43+Y+AIu2cG+G497BiGT6AKsVbzRYss/4B+v761Keu
	5aMrMnAYmbTos/YpAWeC4Bd5szODWi3ojqVFUnNlpixws5Oh39qvPEPjEfw1jAEk
	QPb+sa4zlVqNE+87TzjkP9vC1HaVp6KOIGbibmr9cppoLZ3+UX66XbwyWF4PzatN
	n9ZTkZ9Ue/RHFGboeKlDW+YnzfGAyfolzrvrLD/yULjdBlxZ0OeNavJtgo7vVNZ7
	x0iKsG9AStwx4ECU8B4SZn5WtRgjkRXbrwiQGAYbdz/j/+O3IYLTIcETzZxRSIFu
	uDCqmw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqy53hs3j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:53 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aac41160eso3501806eec.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:43:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004633; x=1798609433; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MS8jgmzfKpzxxmsGdHDgSOY6a94CSALDuGOXiRCnH54=;
        b=TX7p93AoRjluDbiiD5PfMvrD4JrXk7YGckYNmdXMcg7OltuvVQYK5UwWURxugYrqSf
         vA8dz+JZ6RJlJ0o59oDxuLiLbZL/c58sISy/CMp18ttXhmjdgSTG82ZQzdIIhHYCKoFE
         if8ccjiEQkjYlKzOGhJm8Amq2UF3sS8+uK8CvrMo4N7tEBJ5s8BxjFUvTs4PmW2CXkKW
         bZnsJ+7H4EjQSaayMi750eT3zhkRkFdqFDaQT2qlhpaJqseIW8ObMcV7lNBSFDOt9kxD
         RGU8923IR18SFIvhYQAICX5OEfhwR2iqmQFEmtIehXBuIox22jau7M2ihYgBbecbGW/r
         fwlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004633; x=1798609433;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MS8jgmzfKpzxxmsGdHDgSOY6a94CSALDuGOXiRCnH54=;
        b=eBsT4P5Z/ZTuHZTQZO8cTs72GGcbtMkJNyK1cIoR9c7Q75LWEWmu4XSahz/98MKcl6
         SDAKtejwAWJOnbnkSzirL2sHsfpV5fxcwFGa7dFowEdNGjMO+lZ8Z37jcgFcJPKG4OM+
         z/LVMRPKIh6iSeSlr+EGPSL/i7CvDw+yDHMG4CmGVG5ekN5cuTX70OvfPU01bGX6L4D1
         Q/CntvTA4ObtFFkC05y9bNgUsfU9ME1mypUNG3RGj5GQg6MKSmKcxE2pnSRAVadlSP7K
         q1QRbHqmLDuy3pdIXUk7LtX7siZY+1zdllVTlpVy2hsUB68vfIMwNq76FzWOUOxKNHsc
         KFJg==
X-Forwarded-Encrypted: i=1; AL+hErFVKExkuTnaeivaqFZL99LByOKdgnCuQifmIDFcC10ePLNAlCqxGnnjf3NgRC7m3SkiRSetk64BRB0c@vger.kernel.org
X-Gm-Message-State: AB4q+uHwrkSP6eDHuI+fOocxVf72o5VGMQCeFNSmRSLMGFmx9btZub0N
	dtJp6K6M42rsM1COU7hI0Nrvd+gFKpWwkmZA12yqgVBZNjH9OQBj/IYcR+aa2rTNOnNp6gtIEt3
	6LVlAHN1hPleXWvRGlRDELik6sQctLt+dotlmZWteO1jhMaZjyfWW96h8SvKOh9RG
X-Gm-Gg: AZFdTZdjvVA3dXDF2GO5/G2Z8G8bpZwCR5ZocHpz5tihfGffmBq5IV5t4/Qw5Xk71IA
	Ysb1C5N/m4xVV4Lnz7NHlExYc3tT6oRuI6evYWhfjMjQ5+M0m2loUtTp27Bvb5kW07npW0/EK18
	KTIkr54GWab/rWsUd5vZlKNBOOzHAcSeRRiR8zQs4a409ro3WCNtxhY/9hApB6E5vmScZE/HsA1
	zH9LLX5/SjRo4pdEV4n57oKX0iTIar/Putincnx4l2pxF07uCkO415JxtXyAZIyc2WagHnznyf8
	tgXo/SIftNm2Z09s+fm8Fx3GF59s6YfA3jx/tTCXMysLbOh/rG1l8x+0U8X15Gs5WxEiuKk+wV/
	rtDzdgHISCKqr9Qtkzw5qPxemtw/90BiwprX3JXsUnEC8qBOX1uOzjx/frPSvcE+TZvg3retjZs
	WLjnNuyDUTQ+jWBBZC0dk=
X-Received: by 2002:a05:7301:5f07:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38b2783ca19mr5909121eec.30.1798004633021;
        Tue, 22 Dec 2026 21:43:53 -0800 (PST)
X-Received: by 2002:a05:7301:5f07:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38b2783ca19mr5909091eec.30.1798004632472;
        Tue, 22 Dec 2026 21:43:52 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:52 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:13:00 +0530
Subject: [PATCH 15/22] arm64: dts: qcom: sc8280xp: Add OPP tables for PCIe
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
Message-Id: <20261223-qcom_pcie_opp-v1-15-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=10020;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=z0g1XtzgLPrDMa9IozhJedc+rHuYs5rB7Ivv6bxglBM=;
 b=9Kp2uQyMwY7mP990AfucKgtisvA7NQd4pNJE6mGt/VoOiJqafvkJF9ai4oM6wSp7y6f+XRTLQ
 kqv0XBMpSjiDrzxzyn3/fggbAVWl8CKQ2RCYZUmzEhLn7DDhTXg7udE
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX4rOnu1l6lU0a
 W8pUI6654Lh4wS733M13HgU14HcfuyZvRrgYOescm/1PXsqiLsujfv3OWm6Nq/0nxu7mvYxQP4l
 jvzx0h29WsGGFKopHge2Pz3VFneRE6DKRktU61YbzSdTx+MxmjaPy8HH8BOot7vz/vOUJu66mNl
 8wZNWfUUbHAjTwhZW0XzMR3urdH+3n7M/2ZX/Q1Nu0BTa0e09PvUW1FlzwZy6tJT0sylgQmcfpJ
 OllvMzBHp6zImriowSqVBvo8nnJ0NzoH5pDPnUcVcjL4PfVVX2Q+QQpywgzNN9PVPaHAXugregj
 jfzgLCUMbUqyRghsitee/O3fFsxdvdDRur0L11xtZWA1n80OSvpJbcSJ9dafzyGw6NOcTySOIuO
 0xY+C5nMlR70128gHWcYEhrNx2qxAqcL7RIiDjDgZCOcrFzYxdaDomZUVg4s2/RvBdgbCr5kC/j
 xNCdUmL55lUeFQOyjCw==
X-Proofpoint-GUID: 23fjXzyL-c4y7RiCJyz3zRx0Ti_Z56lg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX3xtgFvL7OD/a
 9clf20Q7SlTky243KjAog07ld93okAXrDCEmvauXDGA5zCkHhv2yLbO3r/i4XBqBvyqn5WlXNNv
 vuE1/0cYkWqZ5Tk7Wgp4Rc8avlagx+I=
X-Proofpoint-ORIG-GUID: 23fjXzyL-c4y7RiCJyz3zRx0Ti_Z56lg
X-Authority-Analysis: v=2.4 cv=Bt8IUoX5 c=1 sm=1 tr=0 ts=6b2b5f99 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=0YZnkYH-Kwr_kGOSl84A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Add Operating Performance Points (OPP) tables for the PCIe controllers
on SC8280XP and SA8540P to describe the supported link speeds and widths
along with their corresponding power domain performance states and
interconnect bandwidth requirements.

These tables allow the PCIe controllers to scale their power and
interconnect bandwidth requirements based on the negotiated link speed
and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi | 294 +++++++++++++++++++++++++++++++++
 1 file changed, 294 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
index d17475c3e66c..18af376b21e3 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
@@ -2175,6 +2175,8 @@ pcie4: pcie@1c00000 {
 			linux,pci-domain = <6>;
 			num-lanes = <1>;
 
+			operating-points-v2 = <&pcie4_opp_table>;
+
 			msi-map = <0x0 &its 0xe0000 0x10000>;
 
 			interrupts = <GIC_SPI 141 IRQ_TYPE_LEVEL_HIGH>,
@@ -2224,6 +2226,34 @@ pcie4: pcie@1c00000 {
 
 			status = "disabled";
 
+			pcie4_opp_table: opp-table {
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
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie4_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -2287,6 +2317,8 @@ pcie3b: pcie@1c08000 {
 			linux,pci-domain = <5>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie3b_opp_table>;
+
 			msi-map = <0x0 &its 0xd0000 0x10000>;
 
 			interrupts = <GIC_SPI 145 IRQ_TYPE_LEVEL_HIGH>,
@@ -2334,6 +2366,58 @@ pcie3b: pcie@1c08000 {
 
 			status = "disabled";
 
+			pcie3b_opp_table: opp-table {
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
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie3b_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -2397,6 +2481,8 @@ pcie3a: pcie@1c10000 {
 			linux,pci-domain = <4>;
 			num-lanes = <4>;
 
+			operating-points-v2 = <&pcie3a_opp_table>;
+
 			msi-map = <0x0 &its 0xc0000 0x10000>;
 
 			interrupts = <GIC_SPI 312 IRQ_TYPE_LEVEL_HIGH>,
@@ -2444,6 +2530,82 @@ pcie3a: pcie@1c10000 {
 
 			status = "disabled";
 
+			pcie3a_opp_table: opp-table {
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
+				/* 2.5 GT/s x4 */
+				opp-10000000-1 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1000000 1>;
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
+				/* 5.0 GT/s x4 */
+				opp-20000000-2 {
+					opp-hz = /bits/ 64 <20000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <2000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x4 */
+				opp-32000000-3 {
+					opp-hz = /bits/ 64 <32000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <3938000 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie3a_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -2510,6 +2672,8 @@ pcie2b: pcie@1c18000 {
 			linux,pci-domain = <3>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie2b_opp_table>;
+
 			msi-map = <0x0 &its 0xb0000 0x10000>;
 
 			interrupts = <GIC_SPI 306 IRQ_TYPE_LEVEL_HIGH>,
@@ -2557,6 +2721,58 @@ pcie2b: pcie@1c18000 {
 
 			status = "disabled";
 
+			pcie2b_opp_table: opp-table {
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
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie2b_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -2620,6 +2836,8 @@ pcie2a: pcie@1c20000 {
 			linux,pci-domain = <2>;
 			num-lanes = <4>;
 
+			operating-points-v2 = <&pcie2a_opp_table>;
+
 			msi-map = <0x0 &its 0xa0000 0x10000>;
 
 			interrupts = <GIC_SPI 86 IRQ_TYPE_LEVEL_HIGH>,
@@ -2667,6 +2885,82 @@ pcie2a: pcie@1c20000 {
 
 			status = "disabled";
 
+			pcie2a_opp_table: opp-table {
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
+				/* 2.5 GT/s x4 */
+				opp-10000000-1 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1000000 1>;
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
+				/* 5.0 GT/s x4 */
+				opp-20000000-2 {
+					opp-hz = /bits/ 64 <20000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <2000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x4 */
+				opp-32000000-3 {
+					opp-hz = /bits/ 64 <32000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <3938000 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie2a_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;

-- 
2.34.1

