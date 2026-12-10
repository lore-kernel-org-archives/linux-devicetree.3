Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912953;
	b=ec+hv2VNGAO7n1Lp6oAKf9VDB1lLyuII9s0IQke1ftOhq6D9FQx88tunAQ5DC7ayx0ZQ
	 Ri6wmPP3UI93oNGcNz8sXXcEbbop7YlJmQjHkTB8YLTKxmCtzNDnYYxYfcnKcCE9f8h0M
	 rMI8Ftzp0KAx4+gfxLyFtRUXEAvYhj1yK0NoULtDc0KIQJGwb7Z2L/AlLbWlYRuZc1KI0
	 ahkiO3Pfr+5eGL7Fe+ViupUK64IkVLawJRVXOhcCjMZ+90I32nHea0BWA8ACeHt/8viuD
	 iljTSC2/oosH3l8DXUnn8LQnXKWvXCOdjet9Un45ssIoTaKPqAEKYawvB0cZISFUJCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912953;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pfdujUbDNWTzaA22G5wC44Z6V1EUv8VpYdzWPTpEZ4M=;
	b=lDfaBaaqLOh/+uQ7MtFajawCSqHVj801LycsILHIROaRRNs8WeMu71ym2D9c6COdVaiY
	 2kGQPFO8BHVPBxgszpRRocX7itZLyDVghbn1d3MW0gtX/MnLWvVO0Yre2L5/23j3TZjPf
	 Yw/Uks0qFSYuGCODpmoh/QqzuX+n2X64pn9uRklnFzaDN8yAku73P97rrrKd9YMrbcUGt
	 hCRxiMA9Dot8JRK4gbQqxz6R6MVNpoDB86YaGFfUNVHfzCHSmFMX1Ob+z57o752fbxzuH
	 9yBhD8fX3sMMyxq/UccTZW4Xv2WUSRwvni/mbihHXvZ5Vl8RhYtGGBtvHUxF5n+DFpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NnUA9hVP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IEeJ+6Sj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 949E0606A339
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 949E0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NnUA9hVP;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IEeJ+6Sj
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADrwlc1715455
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:29:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=pfdujUbDNWTzaA22G5wC44
	Z6V1EUv8VpYdzWPTpEZ4M=; b=NnUA9hVPM99vUTaQQWadFp8qOqrqZ4BSJ7doPV
	Gef9e+DXnmrvyMqQWd2syKVUbo53oTZTZSXVDhaLeS6QFz5EVhtkyti5rPEtbXlm
	zOfaNY3Ea6S/kT12EGWcy2VIL/bRZ560KyPobWpWeZPX4vhdlkifStIUsS8VoxDq
	ZBUC4ctkFQx66RDMQmjUfvJK+vGBXXk2FR8Vr4VjdCN3kxEFMb7LcsUiTL/H/4Lo
	ZMnTNKB1BWJ75puQjg7LntAxyF1B0Qil9GMTFcNGhHZC7S02J/YkZH2Cx0d33tck
	SYPrIYSjBgOkN5Hop+YbvllGlCTrFMzS7yBBknr6bpeiKC5w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd85s1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:29:11 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e521df962so8651011cf.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796912951; x=1797517751; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pfdujUbDNWTzaA22G5wC44Z6V1EUv8VpYdzWPTpEZ4M=;
        b=IEeJ+6SjXaUOJGk+/cIGqx4eD9sV9VW9aZWTTjEXBCjxexEEWxTnnIDBpudmW8urzF
         Usgv27zyJeYZ8eMggYhGclZn5qCNFm6whUuOdEWeP6sjLGClOJaT0B7VlUqZ5nPbQlHV
         FENZWZD5gyZ7Oz5MTOuGUhF1dRslnUboECfSFM2r3uMfYcypSE4R9rsHsazEVcqLLWdV
         7SmcRdjL6TtMhk+lZOFj47k8Tw1TtPMyeY/MKqHXI86AWK2YkCCtiY6CaizYzTnEApUH
         vH9FsG/o9YqA2BssXDOhUs6bOW1jLTWnqSNRFqMhlNfw6f/0vfqlZrGdHBk3lwlgNZ7i
         MUXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912951; x=1797517751;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pfdujUbDNWTzaA22G5wC44Z6V1EUv8VpYdzWPTpEZ4M=;
        b=RANFqK/o5eTbyMN4SGyfZsWnqczZyd8b2VfW/lZR1RF+D5yOqKG9xaHQfDSvD7h2Kq
         0ylZ8JSQUWnkQTcFWvLgOMZMV3AzOJ9aAJ693Jv7W/tfNDQEX22kXTaoC/G++Y/2POUv
         vembQ2L2Rfl+XwPLIFy3S6v8t91h0nUqZA0O/9E1kNqshVI03NDRJEGYH68FZnApw5yI
         IlGIWau0AlMAiu6lxt7mJbBgJmejuqpPkPIYHfYCFNqtv6Uu6hGoZy1nzGvIwOcngVFM
         XljebNVaZbUaIb2U11fxLcEHhl4LOW1UoUGUpLcqaSL3WCVhZXTMHkC1TGzO1s6IfLF+
         YZRQ==
X-Forwarded-Encrypted: i=1; AL+hErFm/vz8TrGrhuXqm8Jk78NNvVLco6ypbdp5l+Hn7/BfprcvLn+XEQ9ah6e1+4xATonFaQMN/RDP0RNN@vger.kernel.org
X-Gm-Message-State: APuU4Z8DX9PensODjiR1IFG4MWsQOd4ls3UKxiZNBM7pDCMWNM9Jw0Bt
	/8AQhWvGxL0+QPYtTa+MJsKXCJFOz1zLZP8gk4xAhjLqsECNeyhfwpBR+SLwgNg6Pa5fg0k+4zQ
	knDVsrZnYCKivQsy346AUa9VcGp0Oi9awZL5ejvq0U27pzOLmiLLlxxHR78dM7xvF6T1f2Zna
X-Gm-Gg: AZFdTZd/iQ76oM7TMXl3nwSyfkf/tImTZkMW5hner6GAKgqPqrPefkZt7nqM+SIq2L0
	DaFCi3DEnagOWu1FffHxaHnnzlQtAAmdOpjAFiDdMw+CeMp65EfepMC1pKK7a2v/4SAlY7rHaEK
	VDTV41eQjxyO8casDDvjwpFHZgxbXx0Kaijt+/LKG7DkaYQ2HclYkqoaP4L4BhndQTEvirY6MAV
	wYfJnt99EZA0uN8B7kit0E4DSN5PUP8PSx9Q/RpZ5wXtYeQMS848om2RhswlEZs1gqHWVhuoJ4y
	A7WD6mj3l38Uyrynbv0AV0rWuOUNTPBOTb9J7d3TX2Dw1cI5lnfaVdRWH6g3pG7iiL/FIga207N
	gc4ho+uqFb88ey9EPdnEXR3qohOn6ASdY2eRjWXe4DuZguNRuMp5BC8Pn
X-Received: by 2002:a05:622a:1b22:b0:55c:abad:a72c with SMTP id d75a77b69052e-55e7da42533mr95056631cf.56.1796912950608;
        Thu, 10 Dec 2026 06:29:10 -0800 (PST)
X-Received: by 2002:a05:622a:1b22:b0:55c:abad:a72c with SMTP id d75a77b69052e-55e7da42533mr95055961cf.56.1796912949831;
        Thu, 10 Dec 2026 06:29:09 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d4c7fsm66164635e9.12.2026.12.10.06.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:29:09 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:29:06 +0200
Subject: [PATCH v2] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Add
 touchscreen support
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
Message-Id: <20261210-mahua-t14s-gen7-touchscreen-v2-1-74714a7813af@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NQQ6DIBQFr2JYFyNqUbvqPRoXCF+hqdDywbQx3
 r1oL9DNSyZ5mVkJgjeA5JKtxMNi0DiboDxlRGphJ6BGJSZlUXLGCk5noaOggdVIJ7ANDS5KjdI
 DWNqNvDpz2bZDx0kyPD2M5n3Yb/2PMQ53kGFX7g9tMDj/OfIL23//lRZGGVW8apVSVc2a4uoQ8
 1cUD+nmOU9D+m3bvh6qd6ffAAAA
X-Change-ID: 20261106-mahua-t14s-gen7-touchscreen-9f6356c88b96
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2503;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=i2YSTryjUI1rhwjZrtVgOznbtXCM90oWi4jwK/tOEpo=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGrczWANpDZeTRYrTw1ptPHqBA+IW4ovDVPN9N
 iJ2plgCtzyJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxq3MwAKCRAbX0TJAJUV
 VmEeD/93A/JtS0GK6reagw1NB1sucCrMSnFCmgM6keQnrwNyArJJ+LMR8KE+ErHCfaBpiGB2oSX
 gmQzshy7KfO0l5Po4wNj4VNAtTRuaetj3bFL0e6hVMvBMpeectS2VJ2SFSTV0UhdPhCyIxaUZXE
 PsKz2CU3IxpPavVRwnMNYcKfYozeDgzMhxaQzC86bU6Q2jWXQhesGB0iTBXHjmPYC4qyKt2IEGS
 1Vm9nMOTtK0yPgd76vyA10e+8TFsZsVbkjvlhfVI5AySu+t1kwX5L3DKFYkdCWD/DyZr31ka6kP
 j3VHoow6Gnsm39fJPa0/0iolh3QAJZtZI0dTNwX4POyCrH7ofafDHE7mHDgjdOMfqn57WJsk5is
 YwYYLXxzJzTxruSnhx34jKDT4+MyN2rN9YWKFXnSsY1KaMRwahY8ac+UKwBr+pSqtVJfwkNvC+H
 azc37NQZWz8Whk1hFEgn8fbwNGD9EzgBb4NyjUNMJkULmVZU6G0wzqjbD/SjAnGZCLwaLDcxROo
 fAVKCZp79F/dr1nolrvy+aHfG81Vkpbe44WWOn5T2bM22wYjnwgGAbopn0duXpdVIktd2xGuBQk
 sctjLsntkaBidDq+wIOTZRDSXrhU54Ekv4FYbkWDYbzrCyGOHJvyoh8TEAsGkidHBjCr+WKkgSC
 rGlsw6vOffBwBTA==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: ErovGe2xpCZoIQC8NqbrwQ_VpvA7BTGu
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1ab737 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=4kLBWA6pSY1inCBc7dAA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX+ULlYmEebYs1
 Z28Z3lcEAHXW8vNGyPBkrlxYL/qDzHoO7cohnBqdLT1S8TfcYLcQYEEowzat5dwiSgsmhPUx2Hp
 rUiw0UCF5GQm+Pd+qbfzPlQasx5P/Ew=
X-Proofpoint-ORIG-GUID: ErovGe2xpCZoIQC8NqbrwQ_VpvA7BTGu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfXxrd6C8GrmdoL
 MLstwfxRi3BihPsbv99Vs67PagirTa2QxAhKenKkiSUYZbSVoiHCDV7hb55RO/2vlO2+O6FwfmF
 9i0E/qyAwNpNxx+7kZYn9BOCfvoo55A+Zn/fNrAtxp30oVcySz/vSuhFkN+Va3/cUS/ShAOmpf+
 pnpspZSPHzVw1gT0YqeZdiu16/AOtN/4LvZDWsVr1RbdCmR+7Tnq9lp7WT33rg/ljxcntOb5iqq
 WjYdv+MQ1mWkPONII16KO+vO/T21XfKCFcZBgg7c/ezFnr1DU/6OioW1IQJM75VO0iygjeJQxx0
 GoQH0xHefvdaBwDW65AzsguFhIAQcKa42eVWGoK6zhKR0jDOvHt9MkRhcwbebiFudPa6CFN2P51
 S99VyUHBsioSPETtUTAFBqtDExXPOXeBQY1mwI6aZCr2siZVWB8KIoEmvl3pwNSt6WrIg02fFSa
 Yzq3gw0OhQUySG7PKjw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100057

The touch SKU of the ThinkPad T14s Gen 7 has a Parade TC3408 I2C-HID
touchscreen at address 0x24 on QUP i2c8. Its interrupt is GPIO 51
(level, active low) and GPIO 48 is the active-low reset line. It is
supplied by the misc 3.3V rail and by the 1.8V L15B rail.

Describe it so the touchscreen works.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Prepared with help from an LLM-based assistant.

Changes in v2:
- Use the specific "parade,tc3408" compatible instead of the generic
  "hid-over-i2c" one, as requested by Konrad.
- Describe the reset GPIO and the vcc33/vccio supplies, as required by
  the parade,tc3408 binding, and stop forcing the reset line high
  through pinctrl.
- Rebase on next-20261209 and use the renamed vreg_l15b0 regulator.
- Link to v1: https://patch.msgid.link/20261106-mahua-t14s-gen7-touchscreen-v1-1-d638ddd34170@oss.qualcomm.com
---
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 37 ++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index b03b74ffcef9..5d6e79888fbd 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -612,6 +612,27 @@ ptn3222_fpr: redriver@4f {
 	};
 };
 
+&i2c8 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	touchscreen@24 {
+		compatible = "parade,tc3408";
+		reg = <0x24>;
+
+		interrupts-extended = <&tlmm 51 IRQ_TYPE_LEVEL_LOW>;
+
+		reset-gpios = <&tlmm 48 GPIO_ACTIVE_LOW>;
+
+		vcc33-supply = <&vreg_misc_3p3>;
+		vccio-supply = <&vreg_l15b0>;
+
+		pinctrl-0 = <&ts0_default>;
+		pinctrl-names = "default";
+	};
+};
+
 &lpass_vamacro {
 	pinctrl-0 = <&dmic01_default>;
 	pinctrl-names = "default";
@@ -986,6 +1007,22 @@ tpad_default: tpad-default-state {
 		bias-disable;
 	};
 
+	ts0_default: ts0-default-state {
+		int-n-pins {
+			pins = "gpio51";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		reset-n-pins {
+			pins = "gpio48";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+	};
+
 	wcd_default: wcd-reset-n-active-state {
 		pins = "gpio191";
 		function = "gpio";

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261106-mahua-t14s-gen7-touchscreen-9f6356c88b96

Best regards,
-- 

Abel

