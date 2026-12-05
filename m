Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796497191;
	b=zUDfGnpdib02Mqc2us2dGHg65xign02WVW0TeA9Qxpy1lrUMFCZK3NFaY371OnifGg/Z
	 j0KcDnV+E+Q9QSy1d3u1RWdN5s9pbsWd/54fpqwJ/1W78xgZwf/3hE4/UUbBrd2/uxhEO
	 xmahCnM/J8mCkw2gGFeBNldgcSjUPSbKKlxv51v+m81a3XXPj2+xjgAe1nediVEVtJD1+
	 s3o43RYiljAEYX3wHyrp5oX2sr/3mK+y84MUcCjbu9iCuDwMtjRCFprgceuQ89Kr5pVe9
	 GE5DUqGWX87POM33epS/XCX1843xBnEb5ImFXNsZXmAP8rPbauw2lCjbYcpch7Vzr4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796497191;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HmRMKgtZ/zK+O3R7SqxkkhbCJoUmVHVmGIRI0Zs9fp8=;
	b=MPGCiIIU0pX5H2mDbahDVH5Z2GPSYryHiEEObro5rYLzPVZ9R4zJy8Cin9eBnmh8m5NV
	 gen1XuXL+jc22nHSEp3gTeW8awSEIPHGX+w+XlDXeufFT/AWhZSDm2Es3jMugmLwsBEY0
	 bu5peyTMUrFsLfVfibDk74LNTFKQOI0fSpFr2cFgnHAr6WYSyZfv4SGeeSYmG92JYJ8PH
	 PuCR3GTS4ZY9XgSCAzKyfEAqMq2dJ5hNpUd7E6552ZSQywR3rw2UCmPdXGE/vbPyKT7rD
	 KLDAE+J8qyRnGob1/FP36lyw3xn+xE1ECVEKzZGEGNvjPWW1lYQOsUNHarpWrOwOF4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nrSKllK7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hGd1PTK1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACFC606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 18:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ACFC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nrSKllK7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hGd1PTK1
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5GmHMT513414
	for <devicetree@vger.kernel.org>; Sat, 5 Dec 2026 18:59:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=HmRMKgtZ/zK+O3R7Sqxkkh
	bCJoUmVHVmGIRI0Zs9fp8=; b=nrSKllK72uQlW0ktkJJI0vSwdu4TMJOgGvxz/y
	o0rHHDLSu1r5L61aa+vMspgCRiG91j5IpdfSoFPacneKNOiVbbFJKQn1PYMloN+e
	gVoTJLsIeexcX8vwRAoPdufB5LeiXjdqZ6afWA5Mhhg8J9oASMcGW19k8RVyBoMU
	eBAQym1DQPg6RZGp50Wpq+10ub48XWNoboHMKrKuithTFH5Y7/4ZMJWYBBFulXEz
	Lkt1UgbFKpDvupTG+R36jglyp31iCA6//D7w4wAbZN2FuDcPHktVCIq2GTCvVGi3
	9bAftEPKqVOCZxeD3gieU+Vf7XJZvP7VL0/CpMStFLci8Apg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshht9u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 18:59:49 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f48795so7876307c88.0
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 10:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796497189; x=1797101989; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HmRMKgtZ/zK+O3R7SqxkkhbCJoUmVHVmGIRI0Zs9fp8=;
        b=hGd1PTK1bbKxW9K7ZIOXnGG2afDOoeib54QySZh+ME9SJOn4SKxafQq1Xu73wTQoXw
         py9h7VVIqRDB+p/y2WveoZ3/TpPKmxo7/DA50Gsz9pDiD4HbkAcHQHGSUUjICbC//GR8
         1HpPdiiVwwU+OURpjdj0yMi6BRRBgZMNOajG/bi0x+wWKhzsYB/ASykAJgRlDXaFas8n
         agW5bzm5GE8aB38Q4N1JcbnJOBxoQn2VMd3fKaVaiIHuP4t/nKYnERO8kX9x8GhDDnu9
         VB+kgCZLs3dB91Nb1LD7AcvbxCO4qDKbYotWRbntKyE0QJmogC7m/czoQcBKJz0Kt8AT
         f9cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796497189; x=1797101989;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HmRMKgtZ/zK+O3R7SqxkkhbCJoUmVHVmGIRI0Zs9fp8=;
        b=njbeG83yx/y4ZhDTaLPp6i09i4EsMR/vzTpsM4EN7x7Vtz7BUNKkYLbf/EQ35JfE4O
         JGLNfy6K/gZYsOKreue5gsayhzdReqWJbihW0QEC9IX6/mr+yZvWST9kjWS2xXvb3XQQ
         rQgW0E9R5ar4LCg9vOo4Je3DlwfpPGQ7sGWt29uwuh6VG5fQbxFvf1/QVmNcPMj0HCpq
         tpUNYQ80sOZ8jevImWNk5ah3DjVfndalYpwCBU/fPraoaY1HwoJrFaMMvD8DpcitPzYF
         dnycWgZGIo2eDak71zIr1S2oqiR7/ZWI8pZjAcvY4AHcbXcBtAgn4nU5MOAmjFO1nCqF
         gxng==
X-Forwarded-Encrypted: i=1; AL+hErErjV02Y3OfdBoKUJveAy7uokpKftepFQpBglj//pguY4hb6VOCY31cqciGFpU4hrDPeMOA+LGBEs/q@vger.kernel.org
X-Gm-Message-State: APuU4Z+r1lC6iJ38hpiSxS2i/gc67U7JDTO7jUguvrCRy+574vJ1JPyM
	RRJ8OUXZqTQ0H21zWE8HotngkPNtEAmroPJjSYbB24+yM3/WYGDztS2DjL9+PIZ65b7cIDCUkWa
	s68ynoLQAHUunjhpz3M4BZBJsmPs7MZxYzsjEiVBRsFGnOsltXJONu6joWJ12fXIE
X-Gm-Gg: AZFdTZcKrFy5YEI7e4r1wBo25WJulguWbYBW/966DjWcilbGuVQd+zlVnfw02A3lAeK
	kNd3ZdcnR/zHlm7vdvHaQpA1kEGsnFOH9J22hjZRsNCggcHw2IvEaUsLFh2uK066Dkr+hdxJtBx
	XiKvN67B3QMy41DQcCRGuYmWVHfjhpGsM/qYY6Y1qbjiVEd2nLqLel6U+wyw9p09C3UGTkGRV83
	Y6ySFj8b1SfDC0jWQtPzg0x/pjBFRPALrmJIknv963CdcC8/TABmr82LGBCJ8AXv266PrhdxkNW
	u+YfswGODDU87P9ZtpTfH2c53nADCaMNzJ2cEVz9Csib1S0rjNh2es05GHkLoDTIOSeefGBss23
	R2F9tBg138YfpjG/6zzgXGgLv7ja7Jt1SZQHN+icNRtxCsxwK3klFKYQ5kAgmpWUGxnXbO8bGdn
	1kQuZukxW4rNeSEe8ezd5jlEvF8FmQmDzCMc7fPrGX0Q==
X-Received: by 2002:a05:7022:221b:b0:1b3:a9c6:b293 with SMTP id a92af1059eb24-1b5d7118900mr8975906c88.25.1796497188355;
        Sat, 05 Dec 2026 10:59:48 -0800 (PST)
X-Received: by 2002:a05:7022:221b:b0:1b3:a9c6:b293 with SMTP id a92af1059eb24-1b5d7118900mr8975872c88.25.1796497187796;
        Sat, 05 Dec 2026 10:59:47 -0800 (PST)
Received: from [127.0.1.1] (108-89-202-162.lightspeed.sndgca.sbcglobal.net. [108.89.202.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm21261471c88.8.2026.12.05.10.59.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 10:59:47 -0800 (PST)
From: Jason Pettit <jason.pettit@oss.qualcomm.com>
Date: Sat, 05 Dec 2026 10:59:47 -0800
Subject: [PATCH] arm64: dts: qcom: glymur-hp-omnibook-ultra-kg0xxx: Use
 glymur-cob.dtsi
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
Message-Id: <20261205-hp-omnibook-cob-v1-1-c0322be03d0c@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIACJfFGsC/yXMQQrCMBBA0auEWTuQTKlBryIuTDq1o5gpiUqh5
 O5NdfkW/69QOAsXOJsVMn+liKYGdzAQp1u6M8rQDGTp6Mj2OM2oryRB9YlRA7LztiPvyZ5GaNW
 ceZTld7xc/y6f8OD43jdQ6wbAgPZ1cwAAAA==
X-Change-ID: 20261205-hp-omnibook-cob-e1703277209f
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Jason Pettit <jason.pettit@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA3NSBTYWx0ZWRfX2bhUFK+PduLo
 +bUeZH+HN5GHi+arniOK+NTVNjO4X9Vi45AxNaQLbgoO96ssLO5reFVRgp8rLvaBDpCAVFxCtIg
 LQJcIogNaSmsdNzljz7gQpuqSv8ueNU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA3NSBTYWx0ZWRfX51Bvo9zxIBsE
 npzMnk+1HkusI3Q/o8rSzu+kOAvQ4JVRurtWcXIZKBLKvTJkVze+13IAb+MLVjbiY8Vrc+nB82I
 W7zkua2l80n2PEzRGVHkArupktMzvRNHf/GMeOYAtYcQ/EI5RqsPLAEo1XMYFRemW6WvBWnjl3A
 r+VKmx4skunPiJp92B4R17GUkg5ZWd6j6205Emk/vxgXxWcoi/kyUS76kDGe1TXyEo57EcOYSXh
 bz7GFQz8yimKwmvyFSKrqhjN9mskbEPd6rgBzCBkYCjjQ20a0Cl26PzGWmjzi7P3NFZVX75x+6o
 U0OrsubFveFX7EHB2r84WV+KZzSRrWatSLP4+C+2TGrgjnu8KbsrTjJHeAEBN+Xsrr1aWMt8DgU
 mA12up2ciEtJIglzSO1/8uZf1oiipzfarouF36w8pmgvQ+LZHD2cmwUY9Z3sFFXZLL3EuTDG2gy
 BYXRpvOKw6P6cLKY/Qg==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b145f25 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=AgdIAmbgiPN5lz+IpyuXaA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=qMriR03m-HHR1ewUOnoA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: L1oYu6s74QylLo-pMECsTo09zSowUQp4
X-Proofpoint-GUID: L1oYu6s74QylLo-pMECsTo09zSowUQp4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050075

The OmniBook Ultra 14-kg0xxx uses the compute-on-board PMIC and
regulator layout described by glymur-cob.dtsi. Include it instead of
glymur.dtsi and the individual PMIC dtsi files, and drop the board's
own copies of the regulators and of the PHY, eUSB2 repeater and TCSR
supplies it provides. This also replaces the board-local
vreg_<ldo>_eN_<voltage> labels with the vreg_<ldo><pmic><bus> names
used by glymur-cob.dtsi and the other Glymur boards.

This changes the following for this board, taking the values
glymur-cob.dtsi settled on in commit 6fdce1f4a17b ("arm64: dts: qcom:
Consolidate Glymur CoB power grid"):

 - vreg_l3c1 and vreg_l2c1 (pcie3 PHY) move from 936 mV to 952 mV and
   from 1.2 V to 1.216 V; vreg_l2f0 (USB QMP PHY and TCSR refgen) moves
   from 936 mV to 944 mV.
 - vreg_l15b0 becomes always-on and vreg_l4c1 regulator-boot-on.
 - The remaining CoB rails are registered, though unused by this board.

Tested on the OmniBook Ultra 14-kg0xxx: NVMe, Wi-Fi, Bluetooth, USB-C,
display, GPU, audio and cameras work.

Signed-off-by: Jason Pettit <jason.pettit@oss.qualcomm.com>
---
Follow-up to v3 of "Add HP OmniBook Ultra 14-kg0xxx" [1], which was
applied as commit 6f7474b1c817. This change was prepared as v4 of that
series; it is sent as a standalone patch on top of next-20261204.

This patch was prepared with the help of an LLM (Claude).

[1] https://lore.kernel.org/all/20261108-hp-omnibook-v2-v3-0-f489fd0bdf33@oss.qualcomm.com/
---
 .../dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts   | 249 +--------------------
 1 file changed, 12 insertions(+), 237 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts b/arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts
index 1c5b6859079a..c4a60e380453 100644
--- a/arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts
@@ -4,14 +4,7 @@
  */
 /dts-v1/;
 
-#include "glymur.dtsi"
-
-#include "pmcx0102.dtsi"
-#include "pmh0101.dtsi"
-#include "pmh0110-glymur.dtsi"
-#include "pmh0104-glymur.dtsi"
-#include "pmk8850.dtsi"
-#include "smb2370.dtsi"
+#include "glymur-cob.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/gpio-keys.h>
@@ -269,9 +262,9 @@ wcn7850-pmu {
 		vdd-supply = <&vreg_wcn_0p95>;
 		vddaon-supply = <&vreg_wcn_0p95>;
 		vdddig-supply = <&vreg_wcn_0p95>;
-		vddio-supply = <&vreg_l15b_e0_1p8>;
-		vddrfa1p2-supply = <&vreg_l15b_e0_1p8>;
-		vddrfa1p8-supply = <&vreg_l15b_e0_1p8>;
+		vddio-supply = <&vreg_l15b0>;
+		vddrfa1p2-supply = <&vreg_l15b0>;
+		vddrfa1p8-supply = <&vreg_l15b0>;
 
 		wlan-enable-gpios = <&tlmm 117 GPIO_ACTIVE_HIGH>;
 		bt-enable-gpios = <&tlmm 116 GPIO_ACTIVE_HIGH>;
@@ -323,151 +316,6 @@ vreg_pmu_pcie_1p8: ldo9 {
 	};
 };
 
-&apps_rsc {
-	regulators-0 {
-		compatible = "qcom,pmh0101-rpmh-regulators";
-		qcom,pmic-id = "B_E0";
-
-		vreg_l1b_e0_1p8: ldo1 {
-			regulator-name = "vreg_l1b_e0_1p8";
-			regulator-min-microvolt = <1800000>;
-			regulator-max-microvolt = <1800000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-		};
-
-		vreg_l7b_e0_3p1: ldo7 {
-			regulator-name = "vreg_l7b_e0_3p1";
-			regulator-min-microvolt = <3072000>;
-			regulator-max-microvolt = <3072000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-		};
-
-		vreg_l15b_e0_1p8: ldo15 {
-			regulator-name = "vreg_l15b_e0_1p8";
-			regulator-min-microvolt = <1800000>;
-			regulator-max-microvolt = <1800000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-		};
-
-		vreg_l18b_e0_1p2: ldo18 {
-			regulator-name = "vreg_l18b_e0_1p2";
-			regulator-min-microvolt = <1200000>;
-			regulator-max-microvolt = <1200000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-
-			/*
-			 * This is also reference voltage for &pcie3b wake and
-			 * reset signals.
-			 */
-			regulator-always-on;
-		};
-	};
-
-	regulators-1 {
-		compatible = "qcom,pmh0110-rpmh-regulators";
-		qcom,pmic-id = "F_E0";
-
-		vreg_l2f_e0_0p94: ldo2 {
-			regulator-name = "vreg_l2f_e0_0p94";
-			regulator-min-microvolt = <936000>;
-			regulator-max-microvolt = <936000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-		};
-
-		vreg_l3f_e0_0p91: ldo3 {
-			regulator-name = "vreg_l3f_e0_0p91";
-			regulator-min-microvolt = <912000>;
-			regulator-max-microvolt = <912000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-		};
-	};
-
-	regulators-2 {
-		compatible = "qcom,pmh0110-rpmh-regulators";
-		qcom,pmic-id = "H_E0";
-
-		vreg_l1h_e0_0p94: ldo1 {
-			regulator-name = "vreg_l1h_e0_0p94";
-			regulator-min-microvolt = <936000>;
-			regulator-max-microvolt = <936000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-		};
-
-		vreg_l2h_e0_0p88: ldo2 {
-			regulator-name = "vreg_l2h_e0_0p88";
-			regulator-min-microvolt = <880000>;
-			regulator-max-microvolt = <880000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-		};
-
-		vreg_l4h_e0_1p2: ldo4 {
-			regulator-name = "vreg_l4h_e0_1p2";
-			regulator-min-microvolt = <1200000>;
-			regulator-max-microvolt = <1200000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-		};
-	};
-
-	regulators-3 {
-		compatible = "qcom,pmh0110-rpmh-regulators";
-		qcom,pmic-id = "F_E1";
-
-		vreg_l1f_e1_0p9: ldo1 {
-			regulator-name = "vreg_l1f_e1_0p9";
-			regulator-min-microvolt = <904000>;
-			regulator-max-microvolt = <904000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-		};
-
-		vreg_l2f_e1_0p88: ldo2 {
-			regulator-name = "vreg_l2f_e1_0p88";
-			regulator-min-microvolt = <880000>;
-			regulator-max-microvolt = <880000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-		};
-
-		vreg_l4f_e1_1p2: ldo4 {
-			regulator-name = "vreg_l4f_e1_1p2";
-			regulator-min-microvolt = <1200000>;
-			regulator-max-microvolt = <1200000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-		};
-	};
-
-	regulators-4 {
-		compatible = "qcom,pmcx0102-rpmh-regulators";
-		qcom,pmic-id = "C_E1";
-
-		vreg_l1c_e1_0p91: ldo1 {
-			regulator-name = "vreg_l1c_e1_0p91";
-			regulator-min-microvolt = <912000>;
-			regulator-max-microvolt = <912000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-		};
-
-		vreg_l2c_e1_1p2: ldo2 {
-			regulator-name = "vreg_l2c_e1_1p2";
-			regulator-min-microvolt = <1200000>;
-			regulator-max-microvolt = <1200000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-		};
-
-		vreg_l3c_e1_0p94: ldo3 {
-			regulator-name = "vreg_l3c_e1_0p94";
-			regulator-min-microvolt = <936000>;
-			regulator-max-microvolt = <936000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-		};
-
-		vreg_l4c_e1_0p91: ldo4 {
-			regulator-name = "vreg_l4c_e1_0p91";
-			regulator-min-microvolt = <912000>;
-			regulator-max-microvolt = <912000>;
-			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
-		};
-	};
-};
-
 &i2c0 {
 	clock-frequency = <400000>;
 
@@ -526,8 +374,6 @@ touchscreen@10 {
 };
 
 &lpass_vamacro {
-	vdd-micb-supply = <&vreg_l1b_e0_1p8>;
-
 	pinctrl-0 = <&dmic01_default>;
 	pinctrl-names = "default";
 
@@ -597,19 +443,10 @@ &mdss_dp3_out {
 };
 
 &mdss_dp3_phy {
-	vdda-phy-supply = <&vreg_l2f_e1_0p88>;
-	vdda-pll-supply = <&vreg_l4f_e1_1p2>;
-
 	status = "okay";
 };
 
 &pcie3_phy {
-	vdda-phy-supply = <&vreg_l3c_e1_0p94>;
-	vdda-pll-supply = <&vreg_l2c_e1_1p2>;
-
-	vdda-refgen0p9-supply = <&vreg_l1c_e1_0p91>;
-	vdda-refgen1p2-supply = <&vreg_l4f_e1_1p2>;
-
 	status = "okay";
 };
 
@@ -635,9 +472,6 @@ &pcie4 {
 };
 
 &pcie4_phy {
-	vdda-phy-supply = <&vreg_l1c_e1_0p91>;
-	vdda-pll-supply = <&vreg_l4f_e1_1p2>;
-
 	status = "okay";
 };
 
@@ -687,25 +521,10 @@ &remoteproc_cdsp {
 	status = "okay";
 };
 
-&smb2370_j_e2_eusb2_repeater {
-	vdd18-supply = <&vreg_l15b_e0_1p8>;
-	vdd3-supply = <&vreg_l7b_e0_3p1>;
-};
-
-&smb2370_k_e2_eusb2_repeater {
-	vdd18-supply = <&vreg_l15b_e0_1p8>;
-	vdd3-supply = <&vreg_l7b_e0_3p1>;
-};
-
 &smb2370_l_e2 {
 	status = "okay";
 };
 
-&smb2370_l_e2_eusb2_repeater {
-	vdd18-supply = <&vreg_l15b_e0_1p8>;
-	vdd3-supply = <&vreg_l7b_e0_3p1>;
-};
-
 &swr0 {
 	status = "okay";
 
@@ -716,8 +535,8 @@ left_woofer: speaker@0,0 {
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
 		#sound-dai-cells = <0>;
 		sound-name-prefix = "WooferLeft";
-		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
-		vdd-io-supply = <&vreg_l18b_e0_1p2>;
+		vdd-1p8-supply = <&vreg_l15b0>;
+		vdd-io-supply = <&vreg_l18b0>;
 		qcom,port-mapping = <1 2 3 7 12 14>;
 	};
 
@@ -728,8 +547,8 @@ left_tweeter: speaker@0,1 {
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
 		#sound-dai-cells = <0>;
 		sound-name-prefix = "TweeterLeft";
-		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
-		vdd-io-supply = <&vreg_l18b_e0_1p2>;
+		vdd-1p8-supply = <&vreg_l15b0>;
+		vdd-io-supply = <&vreg_l18b0>;
 		qcom,port-mapping = <4 5 6 7 13 15>;
 	};
 };
@@ -744,8 +563,8 @@ right_woofer: speaker@0,0 {
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
 		#sound-dai-cells = <0>;
 		sound-name-prefix = "WooferRight";
-		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
-		vdd-io-supply = <&vreg_l18b_e0_1p2>;
+		vdd-1p8-supply = <&vreg_l15b0>;
+		vdd-io-supply = <&vreg_l18b0>;
 		qcom,port-mapping = <1 2 3 7 12 14>;
 	};
 
@@ -756,32 +575,12 @@ right_tweeter: speaker@0,1 {
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
 		#sound-dai-cells = <0>;
 		sound-name-prefix = "TweeterRight";
-		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
-		vdd-io-supply = <&vreg_l18b_e0_1p2>;
+		vdd-1p8-supply = <&vreg_l15b0>;
+		vdd-io-supply = <&vreg_l18b0>;
 		qcom,port-mapping = <4 5 6 7 13 15>;
 	};
 };
 
-&tcsr {
-	vdda-qrefrpt0-0p9-supply = <&vreg_l2f_e1_0p88>;
-	vdda-qrefrpt1-0p9-supply = <&vreg_l2f_e1_0p88>;
-	vdda-qrefrpt2-0p9-supply = <&vreg_l2f_e1_0p88>;
-	vdda-qrefrpt3-0p9-supply = <&vreg_l2h_e0_0p88>;
-	vdda-qrefrpt4-0p9-supply = <&vreg_l2h_e0_0p88>;
-	vdda-qrefrx0-0p9-supply = <&vreg_l2f_e1_0p88>;
-	vdda-qrefrx1-0p9-supply = <&vreg_l2f_e1_0p88>;
-	vdda-qrefrx2-0p9-supply = <&vreg_l2f_e1_0p88>;
-	vdda-qrefrx4-0p9-supply = <&vreg_l2h_e0_0p88>;
-	vdda-qrefrx5-0p9-supply = <&vreg_l3f_e0_0p91>;
-	vdda-qreftx0-0p9-supply = <&vreg_l3f_e0_0p91>;
-	vdda-qreftx0-1p2-supply = <&vreg_l4h_e0_1p2>;
-	vdda-qreftx1-0p9-supply = <&vreg_l1f_e1_0p9>;
-	vdda-refgen3-0p9-supply = <&vreg_l2f_e0_0p94>;
-	vdda-refgen3-1p2-supply = <&vreg_l4h_e0_1p2>;
-	vdda-refgen4-0p9-supply = <&vreg_l1f_e1_0p9>;
-	vdda-refgen4-1p2-supply = <&vreg_l4f_e1_1p2>;
-};
-
 &tlmm {
 	gpio-reserved-ranges = <4 4>,	/* EC secure I3C */
 			       <10 2>,	/* SoC debug UART */
@@ -921,19 +720,12 @@ &usb_0_dwc3_hs {
 };
 
 &usb_0_hsphy {
-	vdd-supply = <&vreg_l3f_e0_0p91>;
-	vdda12-supply = <&vreg_l4h_e0_1p2>;
-
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
 	status = "okay";
 };
 
 &usb_0_qmpphy {
-	refgen-supply = <&vreg_l2f_e0_0p94>;
-	vdda-phy-supply = <&vreg_l3f_e0_0p91>;
-	vdda-pll-supply = <&vreg_l4h_e0_1p2>;
-
 	status = "okay";
 };
 
@@ -950,19 +742,12 @@ &usb_1_dwc3_hs {
 };
 
 &usb_1_hsphy {
-	vdd-supply = <&vreg_l3f_e0_0p91>;
-	vdda12-supply = <&vreg_l4h_e0_1p2>;
-
 	phys = <&smb2370_k_e2_eusb2_repeater>;
 
 	status = "okay";
 };
 
 &usb_1_qmpphy {
-	refgen-supply = <&vreg_l2f_e0_0p94>;
-	vdda-phy-supply = <&vreg_l1h_e0_0p94>;
-	vdda-pll-supply = <&vreg_l4h_e0_1p2>;
-
 	status = "okay";
 };
 
@@ -979,19 +764,12 @@ &usb_2_dwc3_hs {
 };
 
 &usb_2_hsphy {
-	vdd-supply = <&vreg_l4c_e1_0p91>;
-	vdda12-supply = <&vreg_l4f_e1_1p2>;
-
 	phys = <&smb2370_l_e2_eusb2_repeater>;
 
 	status = "okay";
 };
 
 &usb_2_qmpphy {
-	vdda-phy-supply = <&vreg_l4c_e1_0p91>;
-	vdda-pll-supply = <&vreg_l4f_e1_1p2>;
-	refgen-supply = <&vreg_l4f_e1_1p2>;
-
 	status = "okay";
 };
 
@@ -1006,8 +784,5 @@ &usb_hs {
 };
 
 &usb_hs_phy {
-	vdd-supply = <&vreg_l2h_e0_0p88>;
-	vdda12-supply = <&vreg_l4h_e0_1p2>;
-
 	status = "okay";
 };

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261205-hp-omnibook-cob-e1703277209f

Best regards,
--  
Jason Pettit <jason.pettit@oss.qualcomm.com>

