Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720610;
	b=4/JyH02BDqRQLvM1DEjeBk2D+CO7YNQhEdbA57CiW2MMI6BMZsS/7J70MXWwJjSLAoI2
	 Wc0UVBn/mpSR8Par5o+5eZVI28ZxSs4vQL1kb3mO9GAurAfNc3smeVsxs4pK1CHsF6gPx
	 hytP6jdMkZsqY8Jk5dcYNN4Rkfy8MCf3tQAG031IXycrznVHqpbp8oSFp8/YYlTAxCrQV
	 n27cocSHg8YE6pnabR4sEa53EEfGCeA26cKxwWK6cFxz/kl7CjhQIt7Kmkf/YEJWePYxl
	 1I+V4ERfMJfGMxqiSNGaybzcf75WF2CA37+314ZhYLQWNj5jIBQUqjTCduPSvz6NQfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720610;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3A4fVbi6PzA/18q5MV5RSuz//Ln3uArlMWUEH2a6hmI=;
	b=SXu1dX6eXLEIokJxP6RHOxEpmPfsT5xuuJi5WYRkWb2/0dEzi/THUKhsN04PQmm127FH
	 mK6d/Or5dm2ql6g2VZgsr1iNbRZ3kyh+Y+4nm4Tr7Sf/ipDjfBuzYaZEciJoDsYl+d/Iz
	 8Tsp3R+b9e9ih59bS44fO9ieMhpoz4ZJWcPvBkvYSXPzAV/ovr132gJI28m75PvXsgU2u
	 EYAxMJ8019Ls1COdd0vXUseHuGsKXtE/2AFtI/HRp7w+5dGWCoUy5xlrXKqF5Zm+ir36g
	 JWyu06Efx2Qx9a7Pu2bpQeNRcZ4gaYy1AD/3hpd5BTxZcC3yFQ6RUAm8a82ZVrHuqCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H3xbuOkK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2zgZQH0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F08606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 09:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F08606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H3xbuOkK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2zgZQH0
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87ODBm1432257
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 09:03:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3A4fVbi6PzA/18q5MV5RSuz//Ln3uArlMWUEH2a6hmI=; b=H3xbuOkKDU/7Qf09
	XNeQ5lW9EfkrEx4oIRg4J3BuqTfhHu799NZjVtjaNd6JcYGxAAOeyVpEVi2sjkjP
	Rck1ReXcYEDVxCLfZCClZCxSlmB1k7o1AKH6L1DcWf4ITtomQC2rw8v6GNIPoISd
	RUzyzn8kxp9E9akjj3mniYqHRAdLYJ3a/JUrLgcOzXv/zIzAQMxWaJlcZVQMrcJs
	lfOs3ahfQLJ5awosTVFmYWwtKDiRFKJz8PbdEt/0vC9/6qyYiLWBVPPNl7kAxwou
	wa+eS7q9Lwj1laxFLQL0RtkzB4YlXmA8xmpxhCEG9CX+ssuu1Knu20G+dEgEHcAC
	tCPz4g==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8cc5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 09:03:29 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so443544b3a.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 01:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720608; x=1797325408; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3A4fVbi6PzA/18q5MV5RSuz//Ln3uArlMWUEH2a6hmI=;
        b=b2zgZQH0lHkBGiorkOJbZPnkmFhxPJKS7KgYSH3gnqqbXXGFw3NrV4KbISWg4HYcMi
         Uc0KvmyN0fQN2YPWqtprb2tL4tU0VG1OQVUfTROwxZyuKpfI2wLbIqMBpkBvllFvPVoo
         pjZe9u6ZX8mQgZaoHYHp+1PL2chuXWj5HGrmqM24NNH/3R6FGr7i1pcWjK00f+brTPVH
         L3sUeZ67/lCIV/3pyhcjrT6jrnDWGyAZRxZCUTlAv6DmFX9s34Vs75V7uCsu3wi1SGK/
         G0Iti88egZ0fSJB3tmG+jQSjPFazZItPfDGgGkJjflSgDRMZJ0BxqmYfSNMQ9XQtHbK9
         Qp6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720608; x=1797325408;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3A4fVbi6PzA/18q5MV5RSuz//Ln3uArlMWUEH2a6hmI=;
        b=22cITbbhobcaauXMqWmc9ULDe1JCAgicj1W/1upwEh9f0+FyGK4UAUXICemjbj6XdJ
         QxYKpHcRpdq9yi2mgW+EHYRTn/PyJzl7gqRxXz7z4E7clTjBYR77Y7wl9QkSSVFVvu7q
         mr2m3CvelRChhGbm/SzX6yFJYAGK/3IkZDwrpmu2nA3V0M//5h1vA9JGaqRXnN2bEuvk
         ni6cq9pMaOzpQSj+F6ci9HRr/xTjzvsx//cKL5FPv9/ixkQMStDxujZSsriMwXeyh8LB
         pfvawY0+opC3w80SAkFTlMqChsYRV4Q9kcQcv6MhnXTqccPeZJlHSUtHdmmK6PvZgxOQ
         ppDQ==
X-Forwarded-Encrypted: i=1; AL+hErHOW5QCdlchzIvl0ZCdRvHc3i3jDi/QO3wbNVjJfb4OB5yxkDy72KXvb3QTGmgr2H26XeZsVrxHCtjH@vger.kernel.org
X-Gm-Message-State: APuU4Z94BFnTJmhQkGkkBafapoce+fDHKthb8wGGXEs1L5CNJfVO0WaE
	Ia58FhkOR/ufX+mwjXvSqnD8JCrDcn/S7Tv5hUL0I3T6scdApP5J31KHIPcuKNaK8UGEQuNcHB7
	C0yNa7yywmh2qijCz14PhnHPbL3uekIi10gcnxDBuzIpVt0krVV/nX4Rwkgu8MxSA
X-Gm-Gg: AZFdTZew//wZXj/z497JbtgEQMy/iyThsTb54GECpBxGi6ZzWMGlIeCSo++9m5XUJz0
	CmupOCOBHzMr3Nw7GDSptXVPc9HTuBKU8Lv/3SBSp0xkpbS7XtJG9I+jM/3X+HnsAD6ORYZ1xph
	rtW5MsyxxchW2ssCwpdL4jcXk6UZhHfD0WvzegpZ0CNhf96/a7Nt2M8Jw09X2hULBttGLsKT3xU
	E+0AKpazd61wvvpddOedU0Tk/GnBl+3vIihnSm11tIFQgYTE4G8J2Grz88IAPqCLZcHIN5nNe5+
	sAmdcWcceJmI2Bsn2u0sl1Sx6Xw4fPafeaHo/oRQQLH9VjEPX90FX5MQl60SdcwsBKJQT4F8MIg
	qrW3q5D4gfh+g8M2Odv+DuE/UYzqajZga9XzEmEEd5WtvhZMLMC/n3TkldrNFhLBHSmrIOOgDoy
	Qx9HVL
X-Received: by 2002:a05:6a00:b82:b0:8e4:342b:5f12 with SMTP id d2e1a72fcca58-8e4342b5f9bmr590665b3a.1.1796720608353;
        Tue, 08 Dec 2026 01:03:28 -0800 (PST)
X-Received: by 2002:a05:6a00:b82:b0:8e4:342b:5f12 with SMTP id d2e1a72fcca58-8e4342b5f9bmr590644b3a.1.1796720607878;
        Tue, 08 Dec 2026 01:03:27 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e430b06b43sm622260b3a.41.2026.12.08.01.03.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:03:27 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 14:33:02 +0530
Subject: [PATCH v3 4/6] arm64: dts: qcom: glymur-crd: Add PM8010 camera
 PMIC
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
Message-Id: <20261208-glymur_camss_dts-v3-4-29cfeb218683@oss.qualcomm.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
In-Reply-To: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Christian Cortner <ccortner@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796720581; l=2828;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=681To97A5n8OgjRXuMXj3shNknM1T0ded9lKDd31bD8=;
 b=yGXWBL8/l3xRwVelrcN77Otrwg6RkPVyVrIpVPI8qnFgTmM37kQA6huTeVJVFdXGYrLIS3JFs
 aHZBVRx20uxCBKDzv0VNijXsIog5vjAPmFtSVxxJwJi/e/cLgBOYasD
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX3oT6l5pH9biV
 raDz0XfN8GF+DtoudbiOJ1YKU1lNZDIs+42Woq72JgZnq/NpuZDDE4V6ihXPc7a0qBt7scFg5xD
 2FPeVcipIv94nzbH0d5aiecTmPfjvf4=
X-Proofpoint-GUID: g7uP8MLt1CG8hf55QoVQXMuE3PbDlG6e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX5mTlKBW80soU
 I3MMHeHS5rzY52zSkXN3f0D6MMqS6a6aJ5LRBDhBdYJH34RksuLGyGwvNNIdz5ko8VhF2eXZ/3C
 BY7R1Lt361UyBuGBPE6JwYtdPN4d7gFq+JR1nM1nvJtDyUUtqFVNcyjWsP5wcxTDZ589Adqw2NB
 Zg20X+0aJIAqHKBehPk4+77P21r+5n1GesT7H9fOy6xfLI3wj215kfIBu/t9qnO6ohdtTi1ble5
 ChtVrd6iH3IeITgvA3zSS8u58roEKxnx/IR3DjdMbtr11eJkebh5riDWlrtdqaKADCf+ESvNva0
 m1Y6onL4XtosbdCB19j9hNpjm/09c9NRc9Jv9zAOJkNLmH/j+Nfka/Bx89t+nVeLPIGNp+NZYv4
 1UyJKH1r9A7BPIunNnzqmfzrfSXUSJC/ZoC87mBlBloA57rdmoCehvy4g0IKEG2OfJ83vFmUK60
 FcHwB0S2nH7dEG8qpOQ==
X-Proofpoint-ORIG-GUID: g7uP8MLt1CG8hf55QoVQXMuE3PbDlG6e
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17c7e1 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=o7Fm7CHYE8stcAh43noA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

Add the PM8010 PMIC node with seven LDO regulators and pinctrl
configuration for reset pin. The LDOs are needed to power the
camera sensors and associated hardware.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 75 ++++++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index cdc24b273877eda6f2837dd3cb85c8997248b74a..9df4fba130e75740e1a7ab003b4c61f29d13ee07 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -565,6 +565,72 @@ ptn3222_1: redriver@47 {
 
 		#phy-cells = <0>;
 	};
+
+	pm8010: pmic@8 {
+		compatible = "qcom,pm8010-i2c";
+		reg = <0x8>;
+
+		reset-gpios = <&tlmm 106 GPIO_ACTIVE_LOW>;
+
+		vdd-l1-l2-supply = <&vreg_l6p>;
+		vdd-l3-l4-supply = <&vreg_bob1_e0>;
+		vdd-l5-supply = <&vreg_bob1_e0>;
+		vdd-l6-supply = <&vreg_bob1_e0>;
+		vdd-l7-supply = <&vreg_bob1_e0>;
+
+		pinctrl-names = "default";
+		pinctrl-0 = <&pm8010_default>;
+
+		gpio-controller;
+		#gpio-cells = <2>;
+		gpio-ranges = <&pm8010 0 0 2>;
+
+		#thermal-sensor-cells = <0>;
+
+		regulators {
+			vreg_l1p: ldo1 {
+				regulator-name = "vreg_l1p";
+				regulator-min-microvolt = <1200000>;
+				regulator-max-microvolt = <1200000>;
+			};
+
+			vreg_l2p: ldo2 {
+				regulator-name = "vreg_l2p";
+				regulator-min-microvolt = <1200000>;
+				regulator-max-microvolt = <1200000>;
+			};
+
+			vreg_l3p: ldo3 {
+				regulator-name = "vreg_l3p";
+				regulator-min-microvolt = <2800000>;
+				regulator-max-microvolt = <2800000>;
+			};
+
+			vreg_l4p: ldo4 {
+				regulator-name = "vreg_l4p";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+			};
+
+			vreg_l5p: ldo5 {
+				regulator-name = "vreg_l5p";
+				regulator-min-microvolt = <2800000>;
+				regulator-max-microvolt = <2800000>;
+			};
+
+			vreg_l6p: ldo6 {
+				regulator-name = "vreg_l6p";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+			};
+
+			vreg_l7p: ldo7 {
+				regulator-name = "vreg_l7p";
+				regulator-min-microvolt = <2800000>;
+				regulator-max-microvolt = <2800000>;
+			};
+		};
+	};
 };
 
 &i2c8 {
@@ -1032,6 +1098,15 @@ wake-n-pins {
 		};
 	};
 
+	pm8010_default: pm8010-default-state {
+		reset-n-pins {
+			pins = "gpio106";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+	};
+
 	sdc2_card_det_n: sd-card-det-n-state {
 		pins = "gpio221";
 		function = "gpio";

-- 
2.34.1

