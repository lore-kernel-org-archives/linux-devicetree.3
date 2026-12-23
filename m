Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004589;
	b=x70sGqhRW+Eku4SBnIcVPKIpTs0AGh5ezOW9kAWbhBSWf2mS5Yg68o1bdxZpPAp9CqaJ
	 /l5FKT29LtDLpfJvN0dfa7yu4UY98YlMC0YTmjbFav0NuZZRRDGeeqBEuoKUpfJ45v9kk
	 mzAZZJOp+mQZ8xVLC3QtJYkiioDsg1+y3niRYrf2I9Nuv2IFk1tz75ZOKnR0DHkqx3dim
	 mieCWGapf0JC7rQR6uku/dVJ/prtPUnP2XQoBd5WGApS3Vb99gRcNhyD1iqEYz4UMF+xB
	 7w2zd8AQIP+NdMusN9xsbnTVFMo4nabL5GrKr4XVPAordPpzSrVtsDoyPBtWcv9ge+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=plTbmn03VrrvuVhe2ISl2j2f09ubsPDEoQm+ljJv4c8=;
	b=EF0R3Qq+QEeZQHKglPbKPKgeQxZvgDoscPrBEIsc6txQ04vcnq30KeZ2uyEbD9cGUywN
	 fkpHyGX7FHs0rbf2iLcTyg4c6UaMjhG52WLEAKB2JDOefKPjXBEx2a8oE8upxzICxei91
	 oC6+21HFZ0zucetWsrrplg0rk+lRB8cq1MhdalPVgJXASDJIutLsJ6pa1Gwa/pCmqS9Nf
	 CrfZFt9GkTHb6mflWgwoBMX7umgq4//WgSsxnTuhofC5IS/ywUZpmv1qmTWqSPjPcsGRy
	 QwpqfV4YyaoGdSj/RZNj2z0NPU66lVqCtsqGBdnBMBO2hEyAPpvURLbBSlutupyhHag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ts3PRncr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VMaJW1jg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A214E606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A214E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ts3PRncr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VMaJW1jg
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41Krl1584884
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	plTbmn03VrrvuVhe2ISl2j2f09ubsPDEoQm+ljJv4c8=; b=Ts3PRncrPKeAmgrL
	+kQH/jLlmRSY77uQPCOGOTXvtVk6z3EOidN9tWvvuaXhX+N77OZapbyK38+vp814
	XgnjyIV7wBJmguAv3msm3OY0JsMIJ1xQbMnYMls1MEpoTQ9RS9xRNcl+ILd/3Rl/
	0GmKAPwTARdcV6FKnPa4ieKZIZDsqcuYsdnrz77qfX6LDW9mT96zegLrfk1rBvfA
	kGVUZEqHR31byjsygexSTqKF89XUcojZ+VZh5gaFtblYbPr57XxYcLzSV9WUZA5R
	1kMT1sErFiJdJEizSMkd5XZblTzWv3ZlMcBqYAWa87Y3JOvnwaLpvhmYHkPd3Hyr
	exjJkA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwaca7nj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:07 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aa164ef9bso4505462eec.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004587; x=1798609387; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=plTbmn03VrrvuVhe2ISl2j2f09ubsPDEoQm+ljJv4c8=;
        b=VMaJW1jgCAsDKwZ1nHVj5zTII/VI/vqBZZMrzQOjSS/3smYuKnwUZPspUmQS8Mx3d/
         NKH8GXdt6kSpzEPnJq1Osy9CRRs1BXa/1+sImhEOPO3s6avPGnYXQIiB4vTRYz8U0dLe
         UPf3dq2rH++s4Y0RwuQ16YRJaXgPZkjKBrchA8it+85bg/ZEIUUaM4WUj0stE5X0wrgL
         JzrnQWi4QDtoeXbtyozq44wnOQZuR3VdYHYhY6ZHrzNueV4D79sY84HIJSilRk+8IRoT
         8jOVrfxqxatimNooN4Nopg0t8NeBB3i1oav847SWRX24t5T3hCRDCGDBiMqT2gql6LlX
         XDRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004587; x=1798609387;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=plTbmn03VrrvuVhe2ISl2j2f09ubsPDEoQm+ljJv4c8=;
        b=JZ18svu3Hszuq7QXS9RQnzpdb1JA4KVwu4Hy5IrDmADO7Db2HZ8YDnpTmmZl72BE55
         4S+sIGdgKAkAOGoBtDf6i83vYP82BkD0obXkyUrZuKR4j+zeJKewjpoBweNZm8JTB6G3
         qGONy/2MwHw8EUPZMvt3ZgS9JEvmSPbGYHMyX1XMGyBJlNqSBz+N0uXP0RDbta5xfIgb
         cHy2nW6xd8t/ZX+Y0/fS4knio2nSCTyWmZ1JF2VcUyDdbKHmOPB6hTTsOL4UdpOjhzi2
         3YJQV+dHyOriKH+S0JKfcsmZ2UNBii/ZfpQSMiawy71VJLw0QOP1S9e6lyu6La/oIxzL
         FtZA==
X-Forwarded-Encrypted: i=1; AL+hErFQuUD5qKjz/AyaHHErBCABXG0Um77Z4IyszirKoX58hAn6Euri03z1dH/NIQqEEJQF7p3+ImfU64xc@vger.kernel.org
X-Gm-Message-State: AB4q+uFY2IXJ85q4cmKhCPVZWbuwev7REhRewhBDS+Z3rkRwQ8DCYkvd
	qX3DYCRwuNfvRVAXbn0NnGw8mGfmeyN/Gg0+1/5LlS4mfP4p2el6NUYE+N0wtTsaVIyIvr4YZTi
	c39zxsV6jDgO5FETchTKZYX+TuRN6MFoGewuAnY6vWzawqENb4NWvOJqVmDzLD7o0
X-Gm-Gg: AZFdTZe7VUqOqsqemBCeDAoypka521Vmk5tCCGR8wkUpJ7aTXmLj3LxUu6KDyEVUXRI
	D5gfrpF6XQf1FCFxWLdhTcvpsgVGDwcM/AFZCwz2kMGZbXWAob16C3+rdizGhoH96wX/LiRwiR6
	jqMDU/oIMocpvhKEzqoeIL60AWI+ByYc48/JcK5qQ045Okeqxq8X/KFJoq00BQ0aCsEuxP1TA+1
	W3B9N+e6gcJBADBGMSfn6BEeeFUEZbTdJNGYBRzxdfhWKRnAH/YCaNkNIZY19XqQ9sE6n5KgwIS
	gEk687hDufruDA+gcuCnNjXg9kFBaEF1+5tV2VsJab/o01dMcsOO4jVwGl5rW+am+5xvPu1GjOh
	ODZGpnIFxI5Vu/n5APSOjUG8r6x/Q99BhpEkKIdWVpAJlG5eV3l206RI135e/dmgD6lTIiACarR
	DQfEBSGyW5HSBPZ+XmLpM=
X-Received: by 2002:a05:693c:2d91:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38b2795c505mr6269055eec.31.1798004586958;
        Tue, 22 Dec 2026 21:43:06 -0800 (PST)
X-Received: by 2002:a05:693c:2d91:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38b2795c505mr6269024eec.31.1798004586428;
        Tue, 22 Dec 2026 21:43:06 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:06 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:48 +0530
Subject: [PATCH 03/22] arm64: dts: qcom: lemans: Add OPP tables for PCIe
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
Message-Id: <20261223-qcom_pcie_opp-v1-3-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=5929;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=5mC40L9skoa4y6gvT6JIf4krkqocOKpnbMyA27xmqiI=;
 b=WmlWk4f49oOselCMZk4QUAYHLX9LW484MXFmotGf1C7TmNQS1YtNLcDVcl/+JVo0rBSEALAJN
 LAamzHf6HmZD982EsUOj2VQzvBuA0LNt/6DhaRFydZBLLO9jIrbMu0E
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: Yb1r4H6jA04FbJApspzKScquM64wa7SN
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2b5f6b cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=hNZP5i6h11z2s_4BSHIA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfXziQE+/mSyu+S
 EYgv7g88FaNqgqqSK96BrM5OYxY6q6Ou1OGWAAYV//xUio1fYaxPBZkCmheEI2mfES6gLm7x3eh
 utlBJZLXp3QLzkKdK4YJB2e+m5Ts9e6jLddGBHvO5sai7lFvWLVBmQZBohZWKwjyltBVI48gewl
 BjEp45NtlPFB6c07HbqsZUT7uu2KWhoO1vSdkxiVml/qJAE6Euvu/D+sChxcEc+MAcmRLfOv9cK
 tBepcs1AeOh/Ht5SVcPxJtCutH8pOj0VnPI/y/P6LeQY/3X39AbwXHas25GyJETp/NAuMZzIo0p
 SdpO+JOSmgf2QjZhQ4MCthwP/t+CIwhMKBtyBV76rpOq0YA/vmxB2etAguXdMzcT8QMg5W21uOp
 oka57qzYMhSIjuEEOQm7U0r1gFud/HG4lFtWQRQl/sRPASXkJ/3r04TkDUnM+Eh76IVQ0vR61J0
 qpNOWR+Rdj9lWA87paQ==
X-Proofpoint-ORIG-GUID: Yb1r4H6jA04FbJApspzKScquM64wa7SN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfXwtQUajXMpvAr
 xhIOz90IsSDvG6Y7yn9PqBGq1rin4Isr/giSJKQnZ1zPMO6XNCwx4yUusYGocldbdpiscgkoJOs
 2n12SwyrTjHAFHwZMB8UMCsX6AnOZE8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230020

Add Operating Performance Points (OPP) tables for the PCIe controllers
on Lemans to describe the supported link speeds and widths along with
their corresponding power domain performance states and interconnect
bandwidth requirements.

These tables allow the PCIe controllers to scale their power and
interconnect bandwidth requirements based on the negotiated link speed
and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 172 +++++++++++++++++++++++++++++++++++
 1 file changed, 172 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 1fdb72fa5518..4cd5497d332c 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -2699,6 +2699,8 @@ pcie0: pcie@1c00000 {
 			linux,pci-domain = <0>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie0_opp_table>;
+
 			interrupts = <GIC_SPI 307 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 308 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 309 IRQ_TYPE_LEVEL_HIGH>,
@@ -2758,6 +2760,74 @@ pcie0: pcie@1c00000 {
 
 			status = "disabled";
 
+			pcie0_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
+					opp-hz = /bits/ 64 <2500000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+
+				/* 16.0 GT/s x1 */
+				opp-16000000-4 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <4>;
+				};
+
+				/* 16.0 GT/s x2 */
+				opp-32000000-4 {
+					opp-hz = /bits/ 64 <32000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <3938000 1>;
+					opp-level = <4>;
+				};
+			};
+
 			pcieport0: pcie@0 {
 				compatible = "pciclass,0604";
 				device_type = "pci";
@@ -2872,6 +2942,8 @@ pcie1: pcie@1c10000 {
 			linux,pci-domain = <1>;
 			num-lanes = <4>;
 
+			operating-points-v2 = <&pcie1_opp_table>;
+
 			interrupts = <GIC_SPI 519 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 140 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 141 IRQ_TYPE_LEVEL_HIGH>,
@@ -2931,6 +3003,106 @@ pcie1: pcie@1c10000 {
 
 			status = "disabled";
 
+			pcie1_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
+					opp-hz = /bits/ 64 <2500000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x4 */
+				opp-10000000-1 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x4 */
+				opp-20000000-2 {
+					opp-hz = /bits/ 64 <20000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <2000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x4 */
+				opp-32000000-3 {
+					opp-hz = /bits/ 64 <32000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <3938000 1>;
+					opp-level = <3>;
+				};
+
+				/* 16.0 GT/s x1 */
+				opp-16000000-4 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <4>;
+				};
+
+				/* 16.0 GT/s x2 */
+				opp-32000000-4 {
+					opp-hz = /bits/ 64 <32000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <3938000 1>;
+					opp-level = <4>;
+				};
+
+				/* 16.0 GT/s x4 */
+				opp-64000000-4 {
+					opp-hz = /bits/ 64 <64000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <7876000 1>;
+					opp-level = <4>;
+				};
+			};
+
 			pcie1_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;

-- 
2.34.1

