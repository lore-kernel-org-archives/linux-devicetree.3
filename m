Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758212;
	b=J5WGrft/Vel+AGB4sy1t9GxjCb+E3kvbCTrB8+7IhN3/mnheJTkuNsA6j8501hUGXGxf
	 ko/s9j8V3p7Et8dXp5JSbPRXFRUL+2d+BSyNVkF/MAXiVFJwT+dlAfYe6OBJf4hnJAqV8
	 TUyAm4ZshwJooVnz6zs8nAsXBnnPGLElCZZPbyh+eJPaxBLMPLV1AmGOI5mN/qgWgcut2
	 7mn/kWl+KZCax0jfxRpnXlvIXWVownhHUD9IjyI9ElzqIsRojNbOMqT5L2bXdHWZWxIw0
	 Rmycvmix0rIMip+GMbiY8Yn5WN9lQrndvZkb1kyOe3pfv2qDQAECkeKws1gZLqqVvlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758212;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yXSD1+p/aOpZpKGJIVCm7eabF9Bww/FrjS7HSubrWNc=;
	b=HR9sqbelu6jxqshq9bsQj1ZKYdGOWxJtKB1yOXDHHLgwKiaf90yuyCnvZWuNezlH/8/z
	 TLF48y9ye3k4D5uv7WGo0xbfWSP9SuD04Ax6FB2KkKwWAPKuXOJ/LNMWUuDhqVSx/KMng
	 exvt+9+xSTNJvs5KTtuu0gYwBYeHRhIlCKzjAkMdDyKK9W03TPGyctR1cDfhaMfP7U6Zt
	 UfwZHaV3auYepKLrhGq2tT2FiIDAU74FgDFeb46vHzeazEsNPckHFqeL3iVclE4++O39d
	 IOQCjHD0gbtWEp6LqCw8DUltagQZrze7M0NIiNwquaJBSjYqa5AqXqGEK52ubJKqC+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="n/mnJl9O";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Imgk2Nx6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FC6606A68C
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 19:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63FC6606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n/mnJl9O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Imgk2Nx6
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqI4H3610186
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 19:30:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yXSD1+p/aOpZpKGJIVCm7eabF9Bww/FrjS7HSubrWNc=; b=n/mnJl9ORrC/qSqw
	/xENkJUZ4pRuJxTqpiPkNCaEBRfKETavnlR4ynwPzaoZSkPOmEY42agu0cKxVc6o
	AQyXWSDW2Qjj3Q1pzs+8DqNmmOkRhYXks377/urhtv71EohUx2AY6yRHHaDeSbHc
	DFYKGAhfYvOQodSLcJbOBJGT3FYPwIwFWRdJioNX8DDhF+i+uInrVjzxZ81GhFgf
	7m7XhRrQM8qNPqocZtN2v2IpZHmb21DW/cf0WFtA60Zghn2mrnuKoc6yicuD6xHm
	xsZwM3IHhtDgPQWvlKFo5kUq0TMuCDjhM8J0aDCqic5dnapZllyugenc2aBNncql
	94JdUw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh184p7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 19:30:10 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d57f6ea49bso28187137.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 11:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796758209; x=1797363009; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yXSD1+p/aOpZpKGJIVCm7eabF9Bww/FrjS7HSubrWNc=;
        b=Imgk2Nx6Xrz4GHfG6BJEvJtR1oDMyWktzcEXTfCxG8JvZ+xY1O98XAhkccOdMUeGOF
         Qx+60EAvKPtByQw1Bf22dfmOWKCI//7t0GajfMuuSUp4N4JPgvMZ2TK45dEtkhuQwPKA
         a0ZCcZb4CsrX29Je27EGIJQFNpuOONTkxr3Ra9sgGs+JcZdNDW7Q+UzCi0rdZ/I8biPL
         TJxgw0bhxZ8xYx9Gmp9Q4Hr+73WYKQW8/6vah0alK2DXIkeXgy2+jouQ98bOnTLSxn3g
         NbJOalvKDujXhFI90DA8ck/m0ojYg6KGkHrLYLtR+RYJyFnhbhZi+32XCmRH0DSAocT/
         pSOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758209; x=1797363009;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yXSD1+p/aOpZpKGJIVCm7eabF9Bww/FrjS7HSubrWNc=;
        b=B3cFNggLbsnoLvbZACAjZvnM2crvU0fGQFBhY3J6h7PnZTQYltBomvRyMjZZkAm+Nb
         bciuNd1OMwbL04ekKFEe25tUhBSiF9CF0pjYL1hBxhOhcJ/NahdWcB2IcGKLU9mP5ZDK
         7i7Y66Z1VsD4ewmEukWT1K234KLJKRumIDxH3hoWDZU2SyGQxO8I0O9jXk8QSM4p2Shr
         axlTj5cH5PJPDIR+CBti2for1lS9e7TTD8MXs36Pml/CNR5BAaet4LqITcl0hySx8e6S
         HxPHt/GSpbbnPfEEAeu/g0aWqlsNyhvmKMOH4y+OfmFPV2T7+Cw3e1d9zjtv9D/44Ahe
         apiA==
X-Gm-Message-State: AB4q+uFlJadyFjY56X8RDNuy0BhGhI/PeuT3k3hx4H/TS1XhaVzZVZsg
	xYRbw2UapcFNlfxXxJ/pKMhmTtFA98nZPYpvS2pi4wnQYEZPdNz1GN+PszKT/yD5Nro+MoDWvTM
	Xxlaq4MwSnZOcBdMZ5gLL2l/5qCtzdQ2mI1/BenNDrrBAYflSoiQb+5weA9f3dovd
X-Gm-Gg: AZFdTZeDlUWWAIMtzfbnpqcIuzBpVV3wUVV6MYZLk9LyWBYGZ4Q09x1yMefdBOqiEB+
	0EktbqpNKIpTIrAankig0ehVxOn9gP0oD4FgqbSVyj0JVPyw662XR0ynoKtnH/yohAVoi5NPXE0
	8bA9NCqwAE3vqsbX0go1AZNJSaqAyqWak9SOYxvhJBoBxFnf5+cL0ZGXllq+YAMzBqbCMwBBNY5
	O0K47xz2nblYKzKl2fctPQ62o07slaG1sHDrJY0g1KR10oidyd23XPk5W60c60QzorlQynKNpE0
	k0uTBuzH1uQLmMXa9fM+HWY7Cuf8F0C22MPBIMp/Ef1EkG+Z90Rxl52GWd8ob4LzslLHFZiM7pF
	J+aOnl44R9dhHWxWjUwoMWSyPflYk3W79RXaetdKyf45a3YurmMq+H6tE
X-Received: by 2002:a05:6102:688c:b0:7db:2856:2dc3 with SMTP id ada2fe7eead31-7db48fc19c0mr144048137.29.1796758209169;
        Tue, 08 Dec 2026 11:30:09 -0800 (PST)
X-Received: by 2002:a05:6102:688c:b0:7db:2856:2dc3 with SMTP id ada2fe7eead31-7db48fc19c0mr143964137.29.1796758208106;
        Tue, 08 Dec 2026 11:30:08 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad849sm974050f8f.49.2026.12.08.11.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:30:07 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 21:29:50 +0200
Subject: [PATCH v3 4/4] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7:
 Describe the Embedded Controller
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
Message-Id: <20261208-t14s-gen7-ec-v3-4-1cd317a26c74@oss.qualcomm.com>
References: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
In-Reply-To: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        platform-driver-x86@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1879;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=vPJYo6J+bT4TpxLqA3/Es0jINXmft0N8ccso7tuTlUQ=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGFq0Mm8wLj2Z1PgBgLmpCigouFWXLlQLmdBjv
 oYsRlyKW6KJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxhatAAKCRAbX0TJAJUV
 Vqr/D/0QDfAyug2lhr5Ym2SjOYpuFuWTow7i0LmSH0Rr+xG7mT4aj/fvS3nboaWsY8nQERNXVRO
 uIpJZeH0G3xb35pOrxCT2WQ/PXqkmsiIZgvaClyzNodOmHdf4iihlCccJ8NGKJBYs/a3YrWrTeW
 dU2RJseCzK2dz5qnHmsGJUWrrkzsqAP8NrObQeITAY30SEkXthJ4lmTTiJVcfuWNKGzBQcoSAWj
 01EfFqRGkHSrGAxDL+mZ4liWIBxjvS7jKIkP8fRqYTlbdoUu/l3Qp1kVXJajBihTCPhTFtBPduF
 2gPMpsZoZbZiy/o/fYTJffjEnnlhjvbhSBISY+ElwIgvl/F0jlixZRTtyu4b5hNTI8Ruv1CL73+
 yaHjKxjXKfnIljlyohlqIeHq4V7gUxWtyXl0eGi7P19Olu04E9zlTMGftJ2vX2Qd7TaI4o35r/s
 PHVINtHJ8hylmogpQEmTPJ+Sr369eW/StqzRGDTvsmQtVB/0JYOEufXWvuoSNiUOXNEZdXJRWuQ
 jaEFXb/8cGpqKRZijo1Ebk+oAsKCEvhxs9e4OPvlyxydWPDkU0xilAMAjRi3m6KLylmRN1Yn2S6
 /Lz/hLpaPg9qXEftkFYkEpYaXzFosjdVhiADQb+28KfnqiQG1CSTC08NRJlaLyWbu1k8h9yRGZF
 0MKUgWn6OC/uUgw==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-ORIG-GUID: ZnBA8rJHPqfazlkgO3nkNGy6M31Bibgp
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b185ac2 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=-ko0rdnKxUD0urDMsK4A:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX+0Z7e2sTQCsA
 mVIfqpn1+KFrkgkamSfG743J5h6qnDUKc9HDVwhAeIMxj93I/S4yez8fMaSckUC8BWHPYPv4mhL
 p9qPPamv0GD6n8d4KoqBRIgYe3kn0rZAJ+4lgQd3XKzJux3yeMuSnon8ZBTOxWaxugpMzgJJLnc
 JoEYJTePcbx04Pg4QNWO6rgNJ1kGmeqnl6pJBzpr1U7rP4vrgyLgt/JYWzs+Qe3Z0H+owjVsErA
 iTNlCmWAxzzuDAq3UGXsXv2VrbvO2Y5r7XE3hyAggkww745KL5TPw6SqcAqbzkAQbvVf82qhXO1
 d+YSLBq56Z0CiGMqR5uCdEIkS+HcHDUapXAdYiSEKedA9VF05xbqsyxeujv6ZU1uHWj3MK2t/LX
 ziYvCrCphpiFaPoX3mtJdJvSREkYsFcwEHtsmQVoPR3ApCbbnoQvLfGr8M3sLqgcpFL8RWr8ZP9
 mgQBeZuGSp1Phs/Xvxw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX8PcWbxWiiT2w
 gS3i1wwGPsduNO75mc4gNR3LtgcBcfIpZSZqktWImonvAuX8r44htHhc/4mNYDPOfAYNtO+YvpL
 ag3XiXG97HEhllj/SHcLHtvbOdWvJvw=
X-Proofpoint-GUID: ZnBA8rJHPqfazlkgO3nkNGy6M31Bibgp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080070

The ThinkPad T14s Gen 7 has its embedded controller at 0x28 on QUP
i2c9 (ACPI \_SB.IC10). It uses a different command protocol than the
Gen 6 one, so describe it with the Gen 7 compatible. Its interrupt is
GPIO 66, as on the Gen 6, but the firmware describes it as edge
triggered, active low. Using a level trigger makes the handler fire
continuously while the EC holds the line low, with no event pending.

This provides the EC hotkeys, LEDs and keyboard backlight.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 24 ++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index c4b4eddf5e4e..a5ebb0f3a5bc 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -612,6 +612,24 @@ ptn3222_fpr: redriver@4f {
 	};
 };
 
+&i2c9 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	embedded-controller@28 {
+		compatible = "lenovo,thinkpad-t14s-gen7-ec";
+		reg = <0x28>;
+
+		interrupts-extended = <&tlmm 66 IRQ_TYPE_EDGE_FALLING>;
+
+		pinctrl-0 = <&ec_int_n_default>;
+		pinctrl-names = "default";
+
+		wakeup-source;
+	};
+};
+
 &lpass_vamacro {
 	pinctrl-0 = <&dmic01_default>;
 	pinctrl-names = "default";
@@ -886,6 +904,12 @@ edp_bl_reg_en: edp-bl-reg-en-state {
 		bias-disable;
 	};
 
+	ec_int_n_default: ec-int-n-state {
+		pins = "gpio66";
+		function = "gpio";
+		bias-disable;
+	};
+
 	kybd_default: kybd-default-state {
 		pins = "gpio67";
 		function = "gpio";

-- 
2.54.0

