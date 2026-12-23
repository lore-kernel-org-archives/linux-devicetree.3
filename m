Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004585;
	b=u5IRbrJSnqHlFZkUYtl9nBrEn3RAIz0wimsmIfy04kuT1koL/gCWUt4eW1ACS4xmmopU
	 6t+NF4i6unNFxTcZJ2ICJVG6dxeFQHJytf0cpzTUNB3oyKDQT5XpYBRiohBvkJ9d+o+mD
	 jTEEoGmp9fcyZh8NgjaPo+oh7U2Q7oYmtLTTSR+QQEJ2pIJxH4pBLSTrQEojp8Wx4A92O
	 Eg5MuT1yZj6AVzuLjemRusnoQMD/Uvul4bJXwMJxy5d6GQC6JC+ureDRZNTlFtiAJ757C
	 /bJ/jwWWxEfTR1/8TcKK7k338nCdFtyfL+Hr0qItsppB0KxHTnCNmXOSDEN/ZPWenvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004585;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cxlHiICjIew76JmEERYvPeH4778L/cRJHiHetNHDO2U=;
	b=kTlrxO8SBJTXdjEUQeiy8VQl/SnOCNz3K9pgXul0P1EaKE72OwtTAppYWaKHS3f0LIlJ
	 nNa5bIkFeQTqV5efdGIUqG60Gzr3q0qZVXvR365eVYvWGQscQZodJa6GpX/dFQfGiLXUY
	 nhMit4gZpmSi/rTtjPXn6KioReTIPKm1RWZOsV62xWH2gA5kWxBh/hCpcQAHk8S6rtBMy
	 lvevxj8T6hOq7savk5li9CvK4iyhCVYAOkwcP0mcLqEF6EXhgW7Zf6BDONoEFpjTeRyqv
	 J8aKjiD2envHz1yglfcRWb5aljrQg0PmU0Rbwwptkvqq1EAEzoObdqDX16Cd33sp+4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oY4QA9g9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bwXaBy6P;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54450606A333
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54450606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oY4QA9g9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bwXaBy6P
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41FPX3123024
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cxlHiICjIew76JmEERYvPeH4778L/cRJHiHetNHDO2U=; b=oY4QA9g9HLs+cpbF
	57uPA7pIwtW2H2D4kfDcTTD+HGSD+gtYdojBZVaLCz1sJ+RXAcHCXlIVclFMfm4b
	v0orCCONBEEUFR4DuRBQHzSYABm63z1gw14MCdOv+caf+dnd1oanJq9EJWIHxjxC
	Qzh9VDR/W0Wedan2rqmrtUiIFIaQ06QLzXFofUfYpVe41wrjBWqmdChIUzyPHxHH
	Znpe33qktqcJhRRF3RwKvERJRKb/MmRA8lr5ZI5Q1XtdaaJvYIe8vflz4cvA9f4g
	U7YEp5Y2bNqc8KpluM8MByhF0i+gdEnQ9KCXczIPuL1BNJGW1FXnxLWvZuazNsYt
	bXl7nA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp0yn7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:04 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a9d455ee4so3406753eec.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004583; x=1798609383; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cxlHiICjIew76JmEERYvPeH4778L/cRJHiHetNHDO2U=;
        b=bwXaBy6PD+K5fEZcK5QEJ8jHsW7KHJQjd4JfYVwd6bWLjUm7kxZkAynrfgiWGrMhbj
         waQih7STC4hrHPfeMBvMiyGtN3u1zHgRUQcFLOXy+kqSbmiUCXSgomF2MNL/hH/I+5CP
         MVzfTt1OrMeCwXeo12AZZG7oMer+r6qbrg5qt4ZZ+34kzmPlziB2kKrsfbUlUKQVIYDn
         BbgEkhlQTx1xm/uOmVnbXfCWuC544V3hLXr1YYtq4iqGfxFYqYy9CxvOiZZzcNSWdWOQ
         wLRrqlMT7H84/CTvQUrD8ykW2rzjt1bUL9X8yElrlrZfjiDq1K0rBEUm+6CqgH3DP3hr
         6WHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004583; x=1798609383;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cxlHiICjIew76JmEERYvPeH4778L/cRJHiHetNHDO2U=;
        b=rUzdC564WVnUsdnfpbd5a6C16VgxDOMPKmuT+XaunwA7jF45t0275vM//a2i9bVGuP
         mMEyCGcwuixjZzWqq2uzc+Arx2MmUQMMqIkkQ1DpK/QTaty8JpSLS8LJjTQByInUME+V
         AUzD5PvHUihnE6vo7j8DPyATNnLJj2n2bloKSuQvv5TzzBJC4Y6vlWLWPXYSbLsfhaUM
         NCRp95y3UWMg4N5uOJtuTOSKH3fasiAzUIDhmrC8HUseDkMhxAdjq7yKABo7UWOjavxW
         whkb7VzVFHXU/ba1ImsuaBJ3tS2+YS/2ga9CI6p9JfhR+3kySEfpuLzpnCmW0jlC9/ud
         oaRw==
X-Forwarded-Encrypted: i=1; AL+hErFxuHROiGWtw2bwRIzlmwe+JbjAcMVFoXFniEzsB95Asmkgt3M8fJu1Fa9pm0tPcWRnmYssmlBtY9yC@vger.kernel.org
X-Gm-Message-State: AB4q+uH/7cny3Cs9yKpxSNUjVf/UVG9kj75O9gDam0fjjuu8QrfSH0wm
	HKy6yVkPYo1jpC/AZ6Fuq8NHLGN6hMY+77prw2Bf1Kg0woIHmLvfs9D2rFdXjdmSFkyqpxTZpzW
	YPJtb9kq4LcEBvwCkxOlU6U4cs5kKT537B7wZXjs8nUrQJxwnnX8eyvm1adMWXodg
X-Gm-Gg: AZFdTZepNDlxKPHJ7PIGkoLQFU5OfS5y4NEYRx4K/hqy9O0yKTQMA/dC2T/XcmLJZsO
	HA30jq24s+mVdJ2OiYfW2unzSJXT22p9H1CJsUP96S2TSigMpd22Tu5qpsGQTkCigjaktM2Gm+D
	yfI1u2SN73AWWc9WAWbDqis7xXlwsGmfqCJBLvTpG2TauRKvXh/5nP2WAu63G9J6sDHAlUFXFFk
	tT+m8ElEPjRvV9de+MW477WCoKjtSEjxtP2XN37SOkNWk3Cxs02+en9tQIf1cf/rCiTZkgHtkKC
	EOultnVAInMZAO2Bwy/cqX2qycgPxp93YEOmsdqNKkNzGVSgABf8Jyx3Mtut9/q737W+dJhX/FQ
	4AQqy+UI9dvzuMYXP6cnwdOIfoM5Y+hbeOJVxd6/oVOI1qLs4hOJnw0qtAz4eexg8oQ6bmeiyY4
	7+pQ3TDTWeigze5yJiAYY=
X-Received: by 2002:a05:7300:d505:b0:38a:9316:a3c7 with SMTP id 5a478bee46e88-38b18309a11mr6093476eec.21.1798004583249;
        Tue, 22 Dec 2026 21:43:03 -0800 (PST)
X-Received: by 2002:a05:7300:d505:b0:38a:9316:a3c7 with SMTP id 5a478bee46e88-38b18309a11mr6093460eec.21.1798004582704;
        Tue, 22 Dec 2026 21:43:02 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:02 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:47 +0530
Subject: [PATCH 02/22] arm64: dts: qcom: kodiak: Add OPP tables for PCIe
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
Message-Id: <20261223-qcom_pcie_opp-v1-2-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=3575;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=j93oUeISCvz8OVyu2y2sMLLtlMca/WqXi2TXd7Do75A=;
 b=74au2OQ2/m3v34jhnbxZIKhoROrZWqSCSBC4+GHPyw3uSP8HWRt/eCnPaKls0LD9mDxN94X31
 rUgyqQPk1rSAsOQGIdIi9VWXEfmnkxNGvNvCzNnBKX2gedjivV2V1tL
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b5f68 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=qQkGquXN9PvF_GGjQ98A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: dW3yMl821kjeHG29ETt7uX97glBm085-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX3GqQxut4u/Jb
 rhZEmWGbKsf0axichMu+oTG65kyZT6gLbrHQ3KcGE1ooaiWPItKa1xabhJov4PtRREbX2pWjmW5
 SbLZLNojAfY7mqVgoNwiukwkEtKDqPA=
X-Proofpoint-ORIG-GUID: dW3yMl821kjeHG29ETt7uX97glBm085-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfXzoVJd88BLCJ7
 pL3oIxXy54ee4w6CgjkGZr/EtwE1Kx1J53DXJfw4gwL5Wrf7ATYxwcEzc4piWy9jU03NM+nR59Z
 HkNpYx0guIg2I9ggSL4EmasdBRf4tZRvh4alBoaSSBPBvGL2b3PO8f88r7jo+WY6iy5cQ33TWvc
 3E6nnYo5UANcTx2VXGGm7ZXukqF5KQVei8eaCk/2orfmE/RdN3bFvNT2vDCd8D2D4HVBCsmpf41
 SRktKdW8zUlzV3yit0sH2P3U+22ztUGcIV5PoqDnkjD5E5EBGjb9UrTiWttXFmMJVgeykK+MzKA
 Pm5JTo4a1h5/M9ccSef+34BVkXG1lrkkW7KxmRSYfsFSgF3EwFBfCFl/eTIyWZHcufic5JlNGFs
 beGu1O3yY1KLBcISF3Tm/yU6dQNHx8Q7oO7TBpTRl9vEKTQDpGAtS1VhIKmZlhwaM6cnZzSujnu
 Pas5F6El2eD/eqgTHFA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230020

Add Operating Performance Points (OPP) tables for the PCIe controllers
on Kodiak to describe the supported link speeds and widths along with
their corresponding power domain performance states and interconnect
bandwidth requirements.

These tables allow the PCIe controllers to scale their power and
interconnect bandwidth requirements based on the negotiated link speed
and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 84 ++++++++++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 47c8bdba6648..d1672a226110 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -2237,6 +2237,8 @@ pcie0: pcie@1c00000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <1>;
 
+			operating-points-v2 = <&pcie0_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -2316,6 +2318,34 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 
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
+					required-opps = <&rpmhpd_opp_svs>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie0_port: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -2372,6 +2402,8 @@ pcie1: pcie@1c08000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie1_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -2456,6 +2488,58 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 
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
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_nom>;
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

