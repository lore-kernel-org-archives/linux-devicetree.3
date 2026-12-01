Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105790;
	b=BubippeguWVac/Z0SRLv+q/xeCyuV+Nrb2feCxlD7/ls1QqKfd3RtYcYPDw/UyGOS/lf
	 Bg3zzvdGWatK9av+F4jHi0bR+PoAjCkGOQAHMPNoPQ28+Fmsyn5fmqIprYVMcTJpIbpNJ
	 zud8RmRr81VgpYgNiAntk+O49dBAOAUVLboSzMnIdYXlD2xinlJz0gcdvYA+B0biphTJF
	 Sqa0Suf1J7jHgj4+8quOi/sNtjifcadaDjKEjPGKFAAt75KxcO4RsauXoOILZM9/pKhTC
	 rue29nAFuSTKLtbW0awZ7EW31/IhlIuYOmtl5LvXFMF0m+d4ZXDDBulMnB4OqB4/OCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ytCthgNRHolnR9ea60x252A5fsGGRabU2Oqrxdl99qg=;
	b=A44DJKQDIWzQU0yKJ+7MmT9gp2pAWDaXE4mCc13NET9YkKORb3WR9r7jeBKMeGY6Fdmn
	 WbmgeK11XFWE73YGuJah5TyLcc4quqbOWfw7jy+c5BO2Y13vExBXitmHcOfrxYAl/mp5f
	 ATg291CK4YjwFsceBTzfrrtJ3rCBGuwq7yJWuvvdo0NoRL4rYYZXUzngjn+MI0GNkVHKc
	 Hz1flY3gycD7kcZaoCHZxv2nZ41Qm4HQauOzCBiQSGGjj5EkB98CyfVWB2IK0TWOU0ZxI
	 2BV/IhUZNl0qCNJ5QM9FHJyi01XdDSzg9LK2KuJ1AVg9n3zElrMuS6TIwe4n43xYm/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EpB/9QLq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X4DaAMbD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A91606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 06:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A91606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EpB/9QLq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X4DaAMbD
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B14tvaE742461
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 06:16:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ytCthgNRHolnR9ea60x252A5fsGGRabU2Oqrxdl99qg=; b=EpB/9QLq9ZAyctu9
	QkImAb2V8vu6NZ7OcqBiMoWcL+L7NeCE/jKpAQCOmu7ELWorZv1tcdGOvwx0uxy/
	phiwYfYzl6l9FCovmhNW4wF4eqNPvU93lgd6pLkJ6gzJXruds1vaqSp1P/BpUBxr
	I7TQT0ZWOs3jewIVbwwpwAAlQ0Dzr2rRofw4cu9DAqH/0tiOjhqgzXeak5GmwbNJ
	hSF0JWDTEtR9+bU8S263Ll2i+fM4mMj5R5iUHXbJK0A5YPIFIVpa3eAaiJanfxBJ
	zDXP9vTySIGrpEWgovwl+fxY3Mg1PwqV7aq+HICLBBEaewhKfPLOJ4ih01vtoeOJ
	DzEsfg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4r8r8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 06:16:28 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f09a37f41dso83574295ad.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 22:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796105787; x=1796710587; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ytCthgNRHolnR9ea60x252A5fsGGRabU2Oqrxdl99qg=;
        b=X4DaAMbD32F3+PCZQ8QBU0S1eTkpPKDoc3a7AUgvJBhxAOUxwLatK8goquF5b233Oc
         OxruPlSjHTAC0UNWcL65X0aWerjmpSkVtbyHOd7yuzTbAjUVl3NI/GOgzMRAM1qInYBe
         xBvjn8zTsGDqwS9raqUw+pm3aRnCefcfh4SDaJoX2CVQh4NSBS0knufCheB+H56St29y
         5fqivV50+nVsnVvSIh4BV2W1bJGymKRuxHUL9DbM83tHEqddOtk9FAUQ6omlv65grAOl
         bH3OCQGRVjJjXjnXY0OrgCqysz6hpjknJVj3D3eqhJa+i09SYJ26SrDtP3lOso5XA7P6
         GiLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105787; x=1796710587;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ytCthgNRHolnR9ea60x252A5fsGGRabU2Oqrxdl99qg=;
        b=eyDX+JCH6my6+RFTHoqZBVNYAff0Y+bIrLW4t1mwyQwsB8jWw3XAPsu1FmfLm6TWQm
         KVS3xOr3APyl2Zs1py4t1TGdfE5laW1Apm0c6altml4RZgVVUF0OtH5db6XerEQrL5nK
         BiNnyjNp3iqhYAgiHNb3UwtHBSHIC2oRrY8KRuwwn5N2aRfwnuZWQ8JphHLoeO9iaW4d
         D0wzU1XDzIpJdND4b9wQ+V1caR8gBG4lL9KlAMF4B+uXEkl0SejHpxcbyxtSOzJgurTl
         jAG+ASF49+R1y5YJHIq7Z/R4RIJDBBVW0e9q1YTMy4Mc8YS6BpPxwT9/HSeKx8bStFEE
         OO1Q==
X-Forwarded-Encrypted: i=1; AL+hErH23ROTzKzZ4y9J12zqGy9pg0/NZgiBI5UAEO/ArXaQiFaI4lURnkT0NJG8Pm81wOcO8ewb44IdPzeG@vger.kernel.org
X-Gm-Message-State: APuU4Z+YbtxAq2NIqqwFj68UVrRnXjJynV4ZPX1v64MNO6dDCGmaray3
	6yGOhP2sAapjKphR1KEn09PFnageurGGp6xvD5ASdaaCJ44ud8Kg5enlezEtU50qybijUSgeg+n
	MBHL90hxeJitITf7iV3bpuSuIQDrLRjjVlkJfBcdEsPEIV0hs74DOOc5uzTu9hafH
X-Gm-Gg: AZFdTZee/m0yr39oeY62VzoonksyXPAznPEziueafgelNl4rKDR0wpJkya+mwW0L+T8
	E4L6NLMWrIHKca8i+npHV1lwQwHvKs+EvEnAqQ0qNwqrHyOUFS3+ylDNeSUhkeiTUljuNh+tvsO
	IR4aqXzsouUb8MgosH5akGV7cpa70mVHGgaCPpvZ62/boq6WxLRIZc9l4laAKB2gsp2M9mGJ7We
	YcArXcCHxMykRBrgBq0kza5/Ik7uf5TccpiSTDBRbzHTGeYmasQX7DDGiURr2mNzpWj82JT3k+Z
	nq/gAhiEEy8whz0WlhvIEudt28iXbl5Elq6A6gVLqHk8VMRImAmUnkh0iV0lsiEqoK5e96pUakm
	1tN+DgCgEA4BIo4VQfwE2JraZ4MPUCGl+ZPnML1RGF5Xuwx8QeEHI349PsgTrmvhhEhcBzG7xiM
	X7ImI9UuS6jLD7eHF7Shd3iJlMHXKdcOFk/Ut5Ox++Sg==
X-Received: by 2002:a17:90b:52:b0:3b4:f457:9e5d with SMTP id 98e67ed59e1d1-3b4f457a24amr22796394a91.9.1796105787316;
        Mon, 30 Nov 2026 22:16:27 -0800 (PST)
X-Received: by 2002:a17:90b:52:b0:3b4:f457:9e5d with SMTP id 98e67ed59e1d1-3b4f457a24amr22796369a91.9.1796105786872;
        Mon, 30 Nov 2026 22:16:26 -0800 (PST)
Received: from yijiyang-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb2076sm56886662a91.2.2026.11.30.22.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:16:26 -0800 (PST)
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 14:04:50 +0800
Subject: [PATCH v3 2/2] arm64: dts: qcom: maili-mtp: Add WCN7850 Bluetooth
 support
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
Message-Id: <20261201-wlan-bt-v3-2-c09de113daa1@oss.qualcomm.com>
References: <20261201-wlan-bt-v3-0-c09de113daa1@oss.qualcomm.com>
In-Reply-To: <20261201-wlan-bt-v3-0-c09de113daa1@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Yijie Yang <yijie.yang@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796105776; l=2067;
 i=yijie.yang@oss.qualcomm.com; s=20240408; h=from:subject:message-id;
 bh=yU5kD6UM9LK31t35dJSwQKEbUK95XHGkVIplWugS+Ug=;
 b=269IQpSJ1JI+GcYnXKi5Y2qxWDGcJLFSOKWH6mlCwfyx/7r2qSr3rqJ6e/3+f9YSu5NiCLySt
 XXAjDuFpKd/CcK8lLZlMl1HIUURGvJiMbrvkPYUkK/mpfEpt8Z88MRw
X-Developer-Key: i=yijie.yang@oss.qualcomm.com; a=ed25519;
 pk=XvMv0rxjrXLYFdBXoFjTdOdAwDT5SPbQ5uAKGESDihk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNCBTYWx0ZWRfX2uU65+OCBDPN
 U2WgFZU0P9kEhuifVslYdhseVdLlTfwoSKFJeKjpNXiErQNZadViLzNySKkbjzZIzrVWMSAEZx/
 3jB5wbZRmGO2064bLzTocAZ/dw4KmEfy4xigYzORK0vMJW20+oP+BU0vRMuFJVuUEsUR5oCAgy6
 MmBp60vZwUx7/g+E+S29wVnBvsHBUIIDBIh0nJD8vF7jWFgcT0iR7y7dyqAScWQI4XQY/m/BKyf
 38qsXq/Blh8b/ffMy1ZcelxQBODhP1QP0a1MwvIzlbiQsN7utebmh0L4wgIq7Y2rQohC4uX0e6U
 FLK4ArU9Fb2FJ4VRk022Vl5dLj+Ahs1XXNFOpxmkrC4Nt4yZ0i6ZLp74j+mmDLJ326+wSrf8ICM
 2Pv55ydv/KVU16jQNwHZSNjqS+qefv1AC+h5UxnTWC4v8NKs/Qz/J7mZFEEBflpMtVAbeaLI8jP
 /3WRbrjyVOOc3bCF5Og==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0e663c cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=R0MM0Ny8nPPmWmS7J_kA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNCBTYWx0ZWRfX5GrrF03zqpVd
 cSL6Y35rT+AMaJLw7JB2Med8mvrKG5Fi5xqrkOpyQT0zrtzT9jPWsqrCEX6bn0zBggt/lHAniUU
 eEWCKJjv5XAqIzCfbe6cYn4/NdhHhkQ=
X-Proofpoint-GUID: 1p5GUKEZSOpf1Mlt0CImPBjz3w8JA31h
X-Proofpoint-ORIG-GUID: 1p5GUKEZSOpf1Mlt0CImPBjz3w8JA31h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010024

Enable WCN785x Bluetooth on Maili MTP board.

Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili-mtp.dts | 34 +++++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts/qcom/maili-mtp.dts
index 7d60d7c61f52..686aa89066de 100644
--- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts
@@ -146,9 +146,10 @@ sdcard_vdd_3p0: sdcard-vdd-3p0 {
 	wcn7850-pmu {
 		compatible = "qcom,wcn7850-pmu";
 
-		pinctrl-0 = <&wlan_en>, <&sw_ctrl_default>;
+		pinctrl-0 = <&bt_default>, <&wlan_en>, <&sw_ctrl_default>;
 		pinctrl-names = "default";
 
+		bt-enable-gpios = <&pmh0104_c_e0_gpios 6 GPIO_ACTIVE_HIGH>;
 		wlan-enable-gpios = <&pmh0104_c_e0_gpios 7 GPIO_ACTIVE_HIGH>;
 
 		vdd-supply = <&vreg_s1j_0p8>;
@@ -178,6 +179,10 @@ vreg_pmu_wlmx_0p85: ldo3 {
 				regulator-name = "vreg_pmu_wlmx_0p85";
 			};
 
+			vreg_pmu_btcmx_0p85: ldo4 {
+				regulator-name = "vreg_pmu_btcmx_0p85";
+			};
+
 			vreg_pmu_rfa_0p8: ldo5 {
 				regulator-name = "vreg_pmu_rfa_0p8";
 			};
@@ -872,6 +877,15 @@ led-1 {
 };
 
 &pmh0104_c_e0_gpios {
+	bt_default: bt-default-state {
+		pins = "gpio6";
+		function = "normal";
+		input-disable;
+		output-enable;
+		bias-disable;
+		power-source = <1>;
+	};
+
 	sd_card_eldo_en: sd-card-eldo-en-state {
 		pins = "gpio5";
 		function = "normal";
@@ -999,6 +1013,24 @@ &uart7 {
 	status = "okay";
 };
 
+&uart18 {
+	status = "okay";
+
+	bluetooth {
+		compatible = "qcom,wcn7850-bt";
+
+		vddrfacmn-supply = <&vreg_pmu_rfa_cmn>;
+		vddaon-supply = <&vreg_pmu_aon_0p59>;
+		vddwlcx-supply = <&vreg_pmu_wlcx_0p8>;
+		vddwlmx-supply = <&vreg_pmu_wlmx_0p85>;
+		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
+		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
+		vddrfa1p8-supply = <&vreg_pmu_rfa_1p8>;
+
+		max-speed = <3200000>;
+	};
+};
+
 &ufs_mem_hc {
 	reset-gpios = <&tlmm 226 GPIO_ACTIVE_LOW>;
 

-- 
2.34.1

