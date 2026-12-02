Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205613;
	b=VRUFeDus91Iq65zwq+8JM6dux7nfyJYZB2LxARjK8PSIKvFW7UW8pL872xE8mN18ORyr
	 t0KFNFIqBkTR1mXuYBty3smmqeC48xhdAdduND7CKOelyYL5qZ2/AcdGBr9HpZamr/Mj+
	 XaFIr9ajco1d/Qz5ccKh0MrVbX0KcpDSIonHr2zSnj6LrDb8Ca1pm4rEcF0Uh/8QtXXW3
	 4H4HY2xORcIvGc69tsWFE8+tvJOsBnE7yKPrtOxEdslref5Gl725S647sHIPwYTGYqIsi
	 dhNgeHaTocDN/Tf1s+yvjjK5eXDvXWz6fsDioeamYewADJ8ogt5Tpj+FwecGtjgLW1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205613;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y5j7y3rhEyrTlD4j5hONeQdfK2Ubj6g7j4H6po3wsFA=;
	b=N5z34DXA/iTQcZ8cRIPZNFinhECrU0JZeWsUYEK0IMfL5WBCts0W0VkW+PceCTA+j4V1
	 0md/3qWAARwv+oTEDK0mgcysFE0/RvyhLE7dMIpqX6o2SDeuMVd9F0MJZGUee0lVauXvv
	 5legnt5jSc4ubQcnPry4eVWH3BeOHyv6iv/iSYG+blzqgMqClWqDb+AeqTbBz2qvvFggw
	 OqV0BspQBXRAd82EY2I38DYzjsHNMZMWUU6jgbqB761Ez+D59JUbA/q6rmOTnzs0nG4D1
	 f07VwvT5t2FIbF8GT1FwTm5BMiOpyk5l6MS0AejImGRP9WfZNJK1zrC4jQLCa2iyclg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OKf32o1y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IZNHVod+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65147606A6AF
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65147606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OKf32o1y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IZNHVod+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pLOI3193164
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 10:00:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y5j7y3rhEyrTlD4j5hONeQdfK2Ubj6g7j4H6po3wsFA=; b=OKf32o1yT2aEBsLZ
	4v2dTMjoHyDAOKXIY+FQwNKnSD9ir2R3Css/QFmewpNtyFijxQ83hF8Z1Vlun4gE
	GoXGr+6h6EvT/AHWYd90z5RudYeBdVGcO2K+J6p8nofyevnwzlRqGSO9xEQZTyGY
	uSVJiquMQXXaLmYPwVwOC4zIQeOtR3SqYtYM28Pmz+Ggta9GFeot200q3X9O59qu
	Aw/2glQ9rtVuW7XMhLmaMn+YPWnB1JaunpMQHUgxIOsY3JuQgtUbeMokfpAOovEm
	UA0RqbaxAY7RXm15D7FDjmHhmPQZgyzSahboRmzJTRTjeOGZTb8kknqUl0FhHdy8
	Ny6mmQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m930n3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:00:12 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386b8624cf7so1276958eec.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205612; x=1796810412; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y5j7y3rhEyrTlD4j5hONeQdfK2Ubj6g7j4H6po3wsFA=;
        b=IZNHVod+zKh15MPTWkkdACd7d7lkEWhsE/cGfYCPLjvIoLN6TDIeCDuTMUdXnYmM3M
         r+NOVj2ilrGHoO5nr5FOI0XNepJi7adhw66dznhz2YjiTnksi6OuqWki21y4gNqbJaSo
         UCfbdpvpkX4u5g+g9LDttmjj5Hr6/9ipYOfLrLEUw3QM6llYNdurJQKOgPkqmmDjKSJP
         ypDMwjhn9+Bb/oQFsuS2ntJ849ro/L/JgAUY4bqwxtFnuHTGCrXHN027c52Hegl13nv0
         eru65nTZWYqIc37m3rOO78xv7NgcW4WqmutvcX/49qMH9Iob329obCKq155ekV9DO7mM
         h4oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205612; x=1796810412;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y5j7y3rhEyrTlD4j5hONeQdfK2Ubj6g7j4H6po3wsFA=;
        b=KTBSud5revefjTX+JtMdqCI6XtSbKwXT1xJwdRWm5batD6GoDDh2v6bHmbW5DAcK9c
         syEYUqV3JD7OOuOfOG5E7WvM8tf732s4wQ+hesWFWE6+vHnR2D+03Neg5MA9xivD2j2b
         cmwG4M3M62vFOQMq+TC4gtpt8lVDmoL/+UcIrp1xfX6HDrh2pCCq4pbgrxaRvtg7orhc
         UJOtfiudd4shn6UDqxNSSPlpq8oJ7exrGiCRQElEyx2hewKlbf+8+DZcxcpbWRwqmsXn
         XRR/6vGBLCFFa/Uv9BK5JjABegSIFpuWsF0BIzIbgiZf+lVURxQWLTzoEvHPjkV33fzb
         17xg==
X-Forwarded-Encrypted: i=1; AL+hErGLuwGsnmK77UWuhm7J34XEHdhap/X8Yd+ty34Wmux5zJPVymzQ9fNM6RvanKyhZsrCoeR8MhET5OEx@vger.kernel.org
X-Gm-Message-State: APuU4Z+D91Rni/lx3Kb96sOgPEW8EkH6nXGNfjFg+GC+K1pHRleBrvHG
	tflSRobexUoorcsRHRIOL2zDLW9oRw5VzyOdItHMEmpkTMr88GS2vQ+xdbyQ9mLEko7CWhDXBUd
	vKyLBw+agr7IHp1Sq9nuwK0G6z6Umofu4iDV/D2bCm1DAWrNXg10UH/RGV4XkLlcD
X-Gm-Gg: AZFdTZdTRwWD+ySNOJnL8e/632v5KX5zCYIjyM7qrsqIZEZR579xnnLmFatmSIsO1RF
	xrUckTUb5IquvxdMRRVn1h3+exn0uJgZER3FNsy3xoz5dfn7klPqgX2EHR/MccG2cXg+OCPdvAH
	l30a4jQ50qQ6fNwsRvBAM/LLRBpObqQJcys9NCeqHnN3vMKgX8jO6Rc0kvx7Xl894X7aYjPldf1
	AK8Va0YAIHylEOQ+iFzYHfEVzXIXM4VIDfcZvgVdP+pZOqNTFbHT8q4lwZIKYnyj458n6smnTxd
	9SW7VyTCGx63ed/au87AIAIFY8XpS2WMDCOUD/j+xxriu2U4CQfoO7IUlyW7UB7jhBQbE3sL5m9
	upLamLCqWtsRTbhhVJUOqZieeuNsq23mGNQ94iVgSFQOeQSTOoI0wdlk81SPDDTeAyFFzh2M3U1
	TktKsnodQi/sRgnUfXvY8=
X-Received: by 2002:a05:7301:269e:b0:376:5b99:a816 with SMTP id 5a478bee46e88-3856c2c3fb4mr38299844eec.3.1796205611794;
        Wed, 02 Dec 2026 02:00:11 -0800 (PST)
X-Received: by 2002:a05:7301:269e:b0:376:5b99:a816 with SMTP id 5a478bee46e88-3856c2c3fb4mr38299768eec.3.1796205610936;
        Wed, 02 Dec 2026 02:00:10 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm30896170eec.22.2026.12.02.02.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:10 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 02:00:05 -0800
Subject: [PATCH v5 3/3] arm64: dts: qcom: Add refgen supplies for PCIe PHY
 on Glymur and Mahua boards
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
Message-Id: <20261202-phyrefgen_1202-v5-3-0b2b82abf684@oss.qualcomm.com>
References: <20261202-phyrefgen_1202-v5-0-0b2b82abf684@oss.qualcomm.com>
In-Reply-To: <20261202-phyrefgen_1202-v5-0-0b2b82abf684@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, Qiang Yu <qiang.yu@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205607; l=2817;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=64T37lr53i2I4KuqEu1W7LoU1Kh6oVSS9GRJEbR3rWk=;
 b=1SMaiHopnyEa/Wm5oLBnDCTwKvEtBTOf2x6u7ICBt1SmzltbX/GOoAUqeZWmH/sDvzz6EBr04
 m8ZSPzqkCc3Br3M0tK12AUPukqwVYVkepssTfJ5u0Y8s91c3RMyYa3m
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX8kzebJH0xpC+
 bb3FHVJ685C2rnKUuW2L3Z6kPDoiX4DC5eOEyuWsmwNjFmXzPCfpGgybq1a0UWOH2q5+/PZIpLm
 bBamKk7EUWoJVgoRBlvMrovVxPOY7S5AKOUcTeoF9ALNZ8FMQJIeKWNEJJMaXHVjxGoApaqLZRT
 FkOR5Jn3QeMk9BupXyKT42X288/PcJa/VQ2PQlCQPHw5rgzA537Z74Jj5ITyyicV9y0RBk1ZHZs
 nRdxK1mKq6mAWd/7/VGGGJMVvNq1ORVxVt0zQHiT9wCJEKsQA0yWGk4zSevYR70VKMYKFzetw/o
 MyckJphngFalZQSvWSnpC1//F//Zub1BvMEA9mHQ5Dcb6gP2x1E3IPttW45W3viVk+S+HY71ats
 pVw1bGZyz0Fy/1JxNwh+bFBztwcQ4rnIyssOSmAMxu7VpTNQ76rSFyaZDF56PyruWjvQF6OIjTB
 MKfFwBDcx2vS8a+HCDA==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fec2c cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=-PjsvDeUDyun_ePfLtwA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX4yBIDqGWdlIy
 vzZ2DGsjxc+pEnKllx8+4U1t5GcHxpWeX/Inw111XaR7Rk1s9c3cQ51g5SptMQnd0pe2iLzPP/p
 hDH1mgB/aCNLk4J7yTiw2uFedOoSAJo=
X-Proofpoint-ORIG-GUID: KUbHuAOvSzg00NOhC4_XPEFxQoO0wo8s
X-Proofpoint-GUID: KUbHuAOvSzg00NOhC4_XPEFxQoO0wo8s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

The PCIe PHYs on Glymur and Mahua require a reference voltage provided by
REFGEN, which in turn is powered by two LDOs.

Since there is no devicetree node for REFGEN, add the vdda-refgen0p9 and
vdda-refgen1p2 supplies for each PCIe PHY node.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-cob.dtsi | 6 ++++++
 arch/arm64/boot/dts/qcom/glymur-sip.dtsi | 6 ++++++
 arch/arm64/boot/dts/qcom/mahua-crd.dts   | 2 ++
 3 files changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-cob.dtsi b/arch/arm64/boot/dts/qcom/glymur-cob.dtsi
index 5dd4ef0f5d72..0b9b186331b9 100644
--- a/arch/arm64/boot/dts/qcom/glymur-cob.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-cob.dtsi
@@ -204,6 +204,8 @@ &mdss_dp3_phy {
 &pcie4_phy {
 	vdda-phy-supply = <&vreg_l1c1>;
 	vdda-pll-supply = <&vreg_l4f1>;
+	vdda-refgen0p9-supply = <&vreg_l1c1>;
+	vdda-refgen1p2-supply = <&vreg_l4f1>;
 };
 
 &pcie3_phy {
@@ -217,11 +219,15 @@ &pcie3_phy {
 &pcie5_phy {
 	vdda-phy-supply = <&vreg_l2f0>;
 	vdda-pll-supply = <&vreg_l4h0>;
+	vdda-refgen0p9-supply = <&vreg_l2f0>;
+	vdda-refgen1p2-supply = <&vreg_l4h0>;
 };
 
 &pcie6_phy {
 	vdda-phy-supply = <&vreg_l1c1>;
 	vdda-pll-supply = <&vreg_l4f1>;
+	vdda-refgen0p9-supply = <&vreg_l1c1>;
+	vdda-refgen1p2-supply = <&vreg_l4f1>;
 };
 
 &smb2370_j_e2_eusb2_repeater {
diff --git a/arch/arm64/boot/dts/qcom/glymur-sip.dtsi b/arch/arm64/boot/dts/qcom/glymur-sip.dtsi
index 4acc002a36ee..848faf8fc761 100644
--- a/arch/arm64/boot/dts/qcom/glymur-sip.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-sip.dtsi
@@ -193,6 +193,8 @@ &mdss_dp3_phy {
 &pcie4_phy {
 	vdda-phy-supply = <&vreg_l1c1>;
 	vdda-pll-supply = <&vreg_l4f1>;
+	vdda-refgen0p9-supply = <&vreg_l1c1>;
+	vdda-refgen1p2-supply = <&vreg_l4f1>;
 };
 
 &pcie3_phy {
@@ -206,11 +208,15 @@ &pcie3_phy {
 &pcie5_phy {
 	vdda-phy-supply = <&vreg_l2f0>;
 	vdda-pll-supply = <&vreg_l4c0>;
+	vdda-refgen0p9-supply = <&vreg_l2f0>;
+	vdda-refgen1p2-supply = <&vreg_l4c0>;
 };
 
 &pcie6_phy {
 	vdda-phy-supply = <&vreg_l1c1>;
 	vdda-pll-supply = <&vreg_l4f1>;
+	vdda-refgen0p9-supply = <&vreg_l1c1>;
+	vdda-refgen1p2-supply = <&vreg_l4f1>;
 };
 
 &smb2370_j_e2_eusb2_repeater {
diff --git a/arch/arm64/boot/dts/qcom/mahua-crd.dts b/arch/arm64/boot/dts/qcom/mahua-crd.dts
index c8a1669e57f3..d743da4441fd 100644
--- a/arch/arm64/boot/dts/qcom/mahua-crd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-crd.dts
@@ -16,4 +16,6 @@ / {
 &pcie3b_phy {
 	vdda-phy-supply = <&vreg_l3c1>;
 	vdda-pll-supply = <&vreg_l2c1>;
+	vdda-refgen0p9-supply = <&vreg_l1c1>;
+	vdda-refgen1p2-supply = <&vreg_l4f1>;
 };

-- 
2.34.1

