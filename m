Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710752;
	b=chjZp8P9hMNajvxbdEdXdpDaN/bYOYYn/KcNeHQG0CTsSIFgYYqVlRk9LriK0Snzre0z
	 tbcgJ38Cq8qy+0FyjEFLeO0plv0mpeVjN6pRFnqO63PrDC4o6HCRIh45SQgHmN8Nb3N8H
	 /Hxu6iQxAMmpj4hm3DSMBennLW4mmft5N4TpkBZCiXGa5hbQrcUWgFpmycJnUkjd5uQBm
	 QxMia0SjyRRP1lg2RzfJa3rsS2f7LJ9GvzhPBrMF3WN/H9ndFxofbFPTebBq3zjSodIWb
	 FPBAacqem9mbzlbf89xA6OoFii/MGMDZbL2AjXE8oal2nwDlh9FFopjIQBLZcq8eSnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710752;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lvLOXrvSnuVQOhzCPXOX0OVPJatePp2bf68LdaaKmUQ=;
	b=X8XADzHIXi3mEycZTRXYoZPWW/BHEiE8J7yQOzDJ/qa4xR0CUSZqOmdlXuc+Y7CuoU/L
	 L3PGVf1waZbOU2mya739lLqNxLr+g4ZxCUUL1EcmqPl6IgZQDh60xg471bY4Ef6LZ6yHx
	 8UU4hOEMxqtc7WKtfI8vSii7/HMmaEh3h8FbjB2GyChUBxb1G5sfA7xLXB5cLCxD/2e+T
	 bziNNarTpGKilhSLigEQS54SqPhdTATkXMqbqYujpExrkpY0W2J8osy3pDqwoSDTsQgoR
	 rAIPP7fL8A4mXHNpL9xAjcyM737GEYDE0gyysGQ61+Aw/C9fovbfqIgMTID5LV/XWjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="O6/dNyP3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fI0vYYfR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B6A606A683
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27B6A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O6/dNyP3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fI0vYYfR
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VPLZ495053
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:52:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lvLOXrvSnuVQOhzCPXOX0OVPJatePp2bf68LdaaKmUQ=; b=O6/dNyP3lH1lIsfH
	7Q8B48jLMq2Q1CXoyOjETkavdunoGujqLDEWL4IO3ChsiqSs47STn231RuuSsBw6
	G4E+TVgHYBRA2n7Ebd6ufoEQcC1Z0pU/ZYOIqDRcVifuorEQ3hgfPU+1a6fH2Eyt
	fC8qzwHEQNjHhIyqQWROhnQKOXw6NF8WGkb9UU4wobc031/BYPNxn+10iCVj94b7
	aYAXPfGPWh2KjdUpgx8E+UdNjTBeqhB60kEEBMI5xwP2lV6SEDXrt2aC+PjvPU2b
	iQqHIpz9XAbe6BbMFjVp9W/A80pXktAgEHKQE8Bu19pGMP2QXA1X9/knla+u+8NK
	u1Fxhg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwe7grxff-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:52:30 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f69fa74768so77355445ad.2
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 01:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798710750; x=1799315550; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lvLOXrvSnuVQOhzCPXOX0OVPJatePp2bf68LdaaKmUQ=;
        b=fI0vYYfRpfjHmcfxuqx5rV4Hx2gi78F7SBqAgsivJVhqc9nqFwpTXKtyVUkOMJR0vH
         Mudpu0EvA2J+qWFf66dXriFyEbDoJGgSSsGcFcqx1+pDc5N2c5GYE+1J5Sg4Vz9d22ev
         VTs91OVRpllum6bbgLqhooAVAFDIebbdjwkNZN6OYGeb0kXPUWLuEQFJw5q7RVWVdfOW
         2Rl7uAvWX2QeZHnGc1A3ZUotPJXt8dOHNvL5LZm4Nv1lkt7+aaJXpS5r4AwlUYHZJna1
         L84r6d/jDo2LPnJWVSJEbbK00CwBu67d5evEV5rwQxjLew/AUi08wShS16DZ61xZXktE
         vAbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710750; x=1799315550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lvLOXrvSnuVQOhzCPXOX0OVPJatePp2bf68LdaaKmUQ=;
        b=UeYOBYn+iyttk+Vp0YS/b/VllCgPa0GLLbO828sIaxQ1C0LknvpwTZDbvKvVtli3sm
         Y5pAA37ZGRP31/LPsccZ7Hls/QLSe19nnVHKyS0sAuZaXE3F0EDz/d2AKZh0JCycXLGF
         n8T32nSfJhQgulf98xe7wbnh4X/Qn/iqJLot/rk+dBKtqiGxNMY91sF9wiUaDdaeFcrk
         /TXHr0Y/eUgDFUAW/Z4/gdZN9J/q69mCehBAu2aZxhBi+iKSGJG5pPvZp+In4NnJ4es9
         hSyTrBi0oB3tIh4KIPJGzONKll8Sumxh5KNvzN/2VssjvIl9SLRGaLiQp88VSrjyzyYi
         yZhg==
X-Forwarded-Encrypted: i=1; AL+hErHoxTPl6k4IMgsRt9EO9VYVgv64Ttq/Oy7PVmHwYjOejVhD+RDdGvjiY7eAH+FI6Wdxpp4vWvET4PBn@vger.kernel.org
X-Gm-Message-State: AB4q+uHqeXwJO8si3svSveLeGYqFQC+Uo6ewgRULokgpeARn68srBKiz
	/G7Y16tlkejzHzf1eaWnyuhQC0hYgLGzqLPKHQVvUVvK5A5gCvg3Sh/qP3A+LsrbGX2MG2DEryY
	hrRd732h/gNTeSMQl1ec2kc2gpX0OrDp6iYSTjw+7twNxOZ0BKy4gNvIXSeOyX8ZT
X-Gm-Gg: AZFdTZfqwpfxqhbvxmdsBPTmKSStDHWcIzDXcRBX45gHvoaPZ0J0RwOdT6lX6mtJfZW
	dj0JYSBnHoix/sR+J4APF6/UpGohqqw2vQam0XE6zQ4mA1PYfkpD/OSCqwmnS5Iv/PpiAF5G8KZ
	m++TJwyeZDM0/DpCWayRrm5SBLNmQMMegYammWyXB6UTxy9YEI+oZEPY0cSg8Hl75S5Qs4HBg77
	ARX01R+SMigDUpsPmczKDrgujoe7qE5Z5+Y2xj8b0VanfIoJpYqTShSoA8CB5i0CUicw9PYJa/v
	zKVmn/XNiXgoUydK0TLXppXy3PilJtWzjYtJWuskf+eK7gtEYlOUv8xrwgW4pbUk1G/WcDF5w0r
	FXg2MsXhuuDKCzqij89eubc9c8b7fIgFN4zZV2EQomjHtgyfWGVbCSP31rE/zxfnl9g8oKkMUlr
	fMY6w=
X-Received: by 2002:a17:902:cec8:b0:2f7:4663:be4b with SMTP id d9443c01a7336-2f77236e27bmr234448555ad.35.1798710749639;
        Thu, 31 Dec 2026 01:52:29 -0800 (PST)
X-Received: by 2002:a17:902:cec8:b0:2f7:4663:be4b with SMTP id d9443c01a7336-2f77236e27bmr234448255ad.35.1798710749001;
        Thu, 31 Dec 2026 01:52:29 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm239143735ad.72.2026.12.31.01.52.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:52:28 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:21:57 +0530
Subject: [PATCH 4/7] arm64: dts: qcom: glymur: Add ADC support for Glymur
 boards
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
Message-Id: <20261231-gen4_adc_dt-v1-4-0e0a9903e8cd@oss.qualcomm.com>
References: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
In-Reply-To: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710727; l=8782;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=MepiqS+47kHACLKipohBE6eAee/usxwXXDT1SZbGN3o=;
 b=6mU1oL+kRWs98vdsT8rV2FFP0rihzc64AwjfCecpkAbt7hJFOGjBxiZIb3wGWcPn93xLmK7Al
 sMxEALg2bmEArSZy5lFptcQ/5cLLsToWMKPsWEt8jTAE39ZDvZnDpOD
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX2zri7EcoXX/E
 GcOq/DXWqA+l9C6PjHurUQC0GQvys9o4lS8p2YiKuB49kqN8bmYwJBPPf5GTlTdnLXEALocTGs4
 51PAHH8leLir6a2IvaZbSO29fT6YkuA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfXxNOEvxJ83axe
 F+a9Cs1Vn5AVc7ruH1TFZrw2v56FpzbEXStCVfztskX4+Ap/jI0i7OfKkLlkc6kg6Kv0fBe3fjD
 RFlQqeTxaEJIF7TZd/JDJLC3V/mnmJmC775Yj2OUgYY5HDbDkcU7U+mbOJTHcvtB2hQxKv4g67h
 fAI0mgWKhoyYg9kB910FndZ6eX6tOY9/FSFpm5X4Wvg6QRINCSCZHWv/KHFqkaxD25A351TOkI4
 TgV0J8OQX6JcvTrIaKEFx07PpECShAJAKVLfja+S4CyoIPQsw/Lcf6MDT8tj6TLiMdxZLp1BtpQ
 mCpFPjn3JWqPQZnQvo0bfY9jt11JFmiYntjTp6bM36B2Uo7AMJ0VhgULrDffz2V+DZ8aYyJzTSA
 wXhQkU6lSJyPfsLNYWsRYFKgXFPqkMwn5/IZgWjDpj5hMFOFCVBxbdN2LCn7ImJS4PLU0Kwewxp
 rNXMJoexVtrEm3vHMGw==
X-Authority-Analysis: v=2.4 cv=d4hgWhjE c=1 sm=1 tr=0 ts=6b3625de cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=5GrCnCWAaQCD6vnymB4A:9 a=3Twl01LU5zo1QbzG:21
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: Wy7S3hwuEQw68ryk_ViGpgaSNzD_hoz8
X-Proofpoint-ORIG-GUID: Wy7S3hwuEQw68ryk_ViGpgaSNzD_hoz8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0
 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310039

Add the ADC channels under the PMK8850 ADC node for the
other PMICs on the board with ADC peripherals. This includes
voltage reference, die temperature and VPH power channels
per PMIC.

Add a thermal zone corresponding to the PMK8850 xo_therm
ADC thermistor channel to enable temperature monitoring.

Also add io-channels and io-channel-names properties to the
temp_alarm nodes so that they can get temperature reading
from the newly added ADC die_temp channels.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dts     |  32 +++++
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi    | 192 ++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/glymur-sip-crd.dts |  27 ++++
 arch/arm64/boot/dts/qcom/kalambo-crd.dts    |   5 +
 arch/arm64/boot/dts/qcom/mahua-crd.dts      |   5 +
 5 files changed, 261 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dts b/arch/arm64/boot/dts/qcom/glymur-crd.dts
index 439838e8a27e..78bff09ab734 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dts
@@ -12,3 +12,35 @@ / {
 	model = "Qualcomm Technologies, Inc. Glymur CRD";
 	compatible = "qcom,glymur-crd", "qcom,glymur";
 };
+
+&pmcx0102_d_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 3)>;
+	io-channel-names = "thermal";
+};
+
+&pmk8850_vadc {
+	channel@300 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 3)>;
+		label = "pmcx0102_d_e0_offset_ref";
+	};
+
+	channel@301 {
+		reg = <ADC5_GEN4_1P25VREF(0, 3)>;
+		label = "pmcx0102_d_e0_vref_1p25";
+	};
+
+	channel@303 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 3)>;
+		label = "pmcx0102_d_e0_die_temp";
+	};
+
+	channel@38e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 3)>;
+		label = "pmcx0102_d_e0_vph_pwr";
+	};
+};
+
+&pmh0110_h_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 7)>;
+	io-channel-names = "thermal";
+};
diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 5960980a67dc..bf9a35ed97d8 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -126,6 +126,26 @@ pmic_glink_ss_in1: endpoint {
 		};
 	};
 
+	thermal-zones {
+		xo-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX1_THM_100K_PU(0, 0)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+	};
+
 	vreg_edp_3p3: regulator-edp-3p3 {
 		compatible = "regulator-fixed";
 
@@ -688,6 +708,21 @@ &pcie6_port0 {
 	wake-gpios = <&tlmm 151 GPIO_ACTIVE_LOW>;
 };
 
+&pmcx0102_c_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 2)>;
+	io-channel-names = "thermal";
+};
+
+&pmcx0102_c_e1_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(1, 2)>;
+	io-channel-names = "thermal";
+};
+
+&pmcx0102_d_e1_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(1, 3)>;
+	io-channel-names = "thermal";
+};
+
 &pmh0110_f_e1_gpios {
 	nvme_sec_reg_en: nvme-reg-en-state {
 		pins = "gpio14";
@@ -711,6 +746,11 @@ nvme_reg_en: nvme-reg-en-state {
 	};
 };
 
+&pmh0101_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 1)>;
+	io-channel-names = "thermal";
+};
+
 &pmh0110_f_e0_gpios {
 	misc_3p3_reg_en: misc-3p3-reg-en-state {
 		pins = "gpio6";
@@ -724,10 +764,162 @@ misc_3p3_reg_en: misc-3p3-reg-en-state {
 	};
 };
 
+&pmh0110_f_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 5)>;
+	io-channel-names = "thermal";
+};
+
+&pmh0110_f_e1_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(1, 5)>;
+	io-channel-names = "thermal";
+};
+
 &pmk8850_rtc {
 	qcom,no-alarm;
 };
 
+&pmk8850_vadc {
+	channel@100 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 1)>;
+		label = "pmh0101_offset_ref";
+	};
+
+	channel@101 {
+		reg = <ADC5_GEN4_1P25VREF(0, 1)>;
+		label = "pmh0101_vref_1p25";
+	};
+
+	channel@103 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 1)>;
+		label = "pmh0101_die_temp";
+	};
+
+	channel@18e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 1)>;
+		label = "pmh0101_vph_pwr";
+	};
+
+	channel@200 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 2)>;
+		label = "pmcx0102_c_e0_offset_ref";
+	};
+
+	channel@201 {
+		reg = <ADC5_GEN4_1P25VREF(0, 2)>;
+		label = "pmcx0102_c_e0_vref_1p25";
+	};
+
+	channel@203 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 2)>;
+		label = "pmcx0102_c_e0_die_temp";
+	};
+
+	channel@28e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 2)>;
+		label = "pmcx0102_c_e0_vph_pwr";
+	};
+
+	channel@500 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 5)>;
+		label = "pmh0110_f_e0_offset_ref";
+	};
+
+	channel@501 {
+		reg = <ADC5_GEN4_1P25VREF(0, 5)>;
+		label = "pmh0110_f_e0_vref_1p25";
+	};
+
+	channel@503 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 5)>;
+		label = "pmh0110_f_e0_die_temp";
+	};
+
+	channel@58e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 5)>;
+		label = "pmh0110_f_e0_vph_pwr";
+	};
+
+	channel@700 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 7)>;
+		label = "pmh0110_h_e0_offset_ref";
+	};
+
+	channel@701 {
+		reg = <ADC5_GEN4_1P25VREF(0, 7)>;
+		label = "pmh0110_h_e0_vref_1p25";
+	};
+
+	channel@703 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 7)>;
+		label = "pmh0110_h_e0_die_temp";
+	};
+
+	channel@78e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 7)>;
+		label = "pmh0110_h_e0_vph_pwr";
+	};
+
+	channel@2200 {
+		reg = <ADC5_GEN4_OFFSET_REF(1, 2)>;
+		label = "pmcx0102_c_e1_offset_ref";
+	};
+
+	channel@2201 {
+		reg = <ADC5_GEN4_1P25VREF(1, 2)>;
+		label = "pmcx0102_c_e1_vref_1p25";
+	};
+
+	channel@2203 {
+		reg = <ADC5_GEN4_DIE_TEMP(1, 2)>;
+		label = "pmcx0102_c_e1_die_temp";
+	};
+
+	channel@228e {
+		reg = <ADC5_GEN4_VPH_PWR(1, 2)>;
+		label = "pmcx0102_c_e1_vph_pwr";
+	};
+
+	channel@2300 {
+		reg = <ADC5_GEN4_OFFSET_REF(1, 3)>;
+		label = "pmcx0102_d_e1_offset_ref";
+	};
+
+	channel@2301 {
+		reg = <ADC5_GEN4_1P25VREF(1, 3)>;
+		label = "pmcx0102_d_e1_vref_1p25";
+	};
+
+	channel@2303 {
+		reg = <ADC5_GEN4_DIE_TEMP(1, 3)>;
+		label = "pmcx0102_d_e1_die_temp";
+	};
+
+	channel@238e {
+		reg = <ADC5_GEN4_VPH_PWR(1, 3)>;
+		label = "pmcx0102_d_e1_vph_pwr";
+	};
+
+	channel@2500 {
+		reg = <ADC5_GEN4_OFFSET_REF(1, 5)>;
+		label = "pmh0110_f_e1_offset_ref";
+	};
+
+	channel@2501 {
+		reg = <ADC5_GEN4_1P25VREF(1, 5)>;
+		label = "pmh0110_f_e1_vref_1p25";
+	};
+
+	channel@2503 {
+		reg = <ADC5_GEN4_DIE_TEMP(1, 5)>;
+		label = "pmh0110_f_e1_die_temp";
+	};
+
+	channel@258e {
+		reg = <ADC5_GEN4_VPH_PWR(1, 5)>;
+		label = "pmh0110_f_e1_vph_pwr";
+	};
+};
+
 &pon_resin {
 	linux,code = <KEY_VOLUMEDOWN>;
 	status = "okay";
diff --git a/arch/arm64/boot/dts/qcom/glymur-sip-crd.dts b/arch/arm64/boot/dts/qcom/glymur-sip-crd.dts
index 5b4c6f80cfab..7820c50f4457 100644
--- a/arch/arm64/boot/dts/qcom/glymur-sip-crd.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-sip-crd.dts
@@ -12,3 +12,30 @@ / {
 	model = "Qualcomm Technologies, Inc. Glymur CRD (SiP)";
 	compatible = "qcom,glymur-sip-crd", "qcom,glymur";
 };
+
+&pmcx0102_d_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 3)>;
+	io-channel-names = "thermal";
+};
+
+&pmk8850_vadc {
+	channel@300 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 3)>;
+		label = "pmcx0102_d_e0_offset_ref";
+	};
+
+	channel@301 {
+		reg = <ADC5_GEN4_1P25VREF(0, 3)>;
+		label = "pmcx0102_d_e0_vref_1p25";
+	};
+
+	channel@303 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 3)>;
+		label = "pmcx0102_d_e0_die_temp";
+	};
+
+	channel@38e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 3)>;
+		label = "pmcx0102_d_e0_vph_pwr";
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/kalambo-crd.dts b/arch/arm64/boot/dts/qcom/kalambo-crd.dts
index a596d13b8881..cf4e10fd3614 100644
--- a/arch/arm64/boot/dts/qcom/kalambo-crd.dts
+++ b/arch/arm64/boot/dts/qcom/kalambo-crd.dts
@@ -12,3 +12,8 @@ / {
 	model = "Qualcomm Technologies, Inc. Kalambo CRD";
 	compatible = "qcom,kalambo-crd", "qcom,kalambo";
 };
+
+&pmh0110_h_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 7)>;
+	io-channel-names = "thermal";
+};
diff --git a/arch/arm64/boot/dts/qcom/mahua-crd.dts b/arch/arm64/boot/dts/qcom/mahua-crd.dts
index 4e4b253b3e94..8aebc6f0ad21 100644
--- a/arch/arm64/boot/dts/qcom/mahua-crd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-crd.dts
@@ -33,3 +33,8 @@ &pcie3b_phy {
 	vdda-phy-supply = <&vreg_l3c1>;
 	vdda-pll-supply = <&vreg_l2c1>;
 };
+
+&pmh0110_h_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 7)>;
+	io-channel-names = "thermal";
+};

-- 
2.43.0

