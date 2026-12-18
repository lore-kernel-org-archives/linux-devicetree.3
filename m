Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585939;
	b=2hkTWbEe9T/otRaOkGD1aCy5N38lMgnCTJoT6LiTOrPNLVBZVuK9RGWerYQ5GRnz0JVe
	 hVwENabeYGuS+M2cOLzS98ZKGBNLXnHPDU4B1ik77Ni7StQ0T4J6Xozqj47I08ttT9cX4
	 iLROM+JkxU/uEwdkYw0A1HovPehp4pjZCIqamKTszcDVsjaJBzjLM0t3+2LQ3AQcVdoXT
	 cpuUyykS0CA49Km4gznfih2r/FJ4rXZa+gqqnIJ04SftNR70IzXxp1VBJMi9DtSNJ4LrG
	 s8/Pl3Ba3t58b2NK3LoRhvMsG+2sYQ9Q8yS283GDdrSvSk4bE1sOkkEjXRrNgn9x6hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585939;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Reinject:
	 X-QCInternal:X-QCInternal:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=P6+JDUO6YtuF1xuQKtRkhVwVYGiUVQbyxhktvlbd60I=;
	b=u57j/J7pTycgqt8nezYjqV8VqfTCm3lw2BnUct3T9HdyTPsKx6KTbPuO5f0pDhzJIuTA
	 46pOxbD2t72vPZES8pAEP2P454XfPwDqD98E1dTDpUdNtcKjTUpbs3yTCtkBf4Ln4SXTy
	 8/KW19F2dfjs9ix4+Stbgu7qZkROXr7jthaoRe5mkXMce3mUrMuV5/gx33BySx1mgRJgk
	 7lA1/uk4Z+29oh6VFxeTPkOg7r/cVdCR7XvfpbqzR73CqI8VwIAtUn+ruuPJOki2HgzSd
	 8d/HWKoI+G9HoxNjftlaJyuwU2WNpSF9jMIi6m9os0uDuvTKZH8txs9LO3H3G01RvRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gkflErmI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 149AD606A32E;
	Fri, 18 Dec 2026 09:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 149AD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gkflErmI
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QEpT1472606;
	Fri, 18 Dec 2026 09:25:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=P6+JDUO6YtuF1xuQKtRkhV
	wVYGiUVQbyxhktvlbd60I=; b=gkflErmI7FJntPuuOssJMg46n+4pmZDsnerXma
	GgYQ8QWoGG7AJL36ZkXW9CjT79Cq0ZPzdddFNSBAq20PSoMBF2uyC1tQ47S/GWNv
	88jxJ+ki5lfR9I5qXfDcqpZy1v4BZCO9mpoWg4kBrI2c61s7hgj2J1nk2iUNk5mz
	Iit6Skc2Im4XCfwzg9IKMaRQqHlz/izEFYUdDYN7lv3EXB/j7WPlIT9fv4AqTCDG
	6EWh2pe0Zo+GYgXnQubrGjMHzQc4hxQxn+BMJXVv2FrnymqNFZI1kLYYvDrywuuq
	A7ACRvdT2V7BKj3yJabRUubfqBFIG6hP+Ismcqsz4HKjK8VA==
Received: from aptaippmta01.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum59js9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 09:25:37 +0000 (GMT)
Received: from pps.filterd (aptaippmta01.qualcomm.com [127.0.0.1])
	by APTAIPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI9PZWT2886814;
	Fri, 18 Dec 2026 09:25:35 GMT
Received: from cse-cd04-lnx.ap.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BI9PY9r2886803
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 09:25:35 +0000 (GMT)
Received: from cse-cd04-lnx.ap.qualcomm.com (localhost [127.0.0.1])
	by cse-cd04-lnx.ap.qualcomm.com (Postfix) with ESMTP id 7CEC45AAA;
	Fri, 18 Dec 2026 17:25:34 +0800 (CST)
From: Xueyao An <xueyao.an@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:25:22 +0800
Subject: [PATCH] arm64: dts: qcom: eliza-cqs-som: Add firmware-name to
 QUPv3 nodes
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
Message-Id: <20261218-linux-next-v1-1-1dd685dfdd12@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAf8JGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3ZzMvNIK3bzUihLdRHPjRMNEg+RUSyNTJaCGgqLUtMwKsGHRsbW
 1AO1x8g5cAAAA
To: andersson@kernel.org, conor+dt@kernel.org, krzk+dt@kernel.org,
        konradybcio@kernel.org, robh@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        abelvesa@kernel.org, Xueyao An <xueyao.an@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797585934; l=1458;
 i=xueyao.an@oss.qualcomm.com; s=20260731; h=from:subject:message-id;
 bh=IHrxqxYbaUldgssbbndxf7voekHTAVwpkyjMp+znN3o=;
 b=mDzligqwi6vOGD457ahvX5Bg+LTcq26xD7G+mc+5ImoeRAUIFsz7dPm3OKvqvqIUy03RVFimu
 r5cqjKbdIOtDvuXu6f+/thivKLARXKV+pbyf/BxbRSckERJyoVVYX49
X-Developer-Key: i=xueyao.an@oss.qualcomm.com; a=ed25519;
 pk=xdXxTCmAvJOeuWK2Ha+rIG0eavyAC3aCtK7uDArBbJ0=
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX1PTG8mUhKWvo
 kxoVqZbUMb0ZyFBCfEWFWJyeXDwj1x5as6TvjvQUpUEBipVcMiM3T1k33M4R7qjln610KbU6cJD
 XYJ5erbIyZZ8FRqx6PXyWZWcgZHNB5Q95PnStkmZ6rJQCCDBUvg33mbTqUzjcZIR5HyR+p4yNP/
 iVcZf3swnEDvVVD5jqoqwUTc1+ppH8x8fhTBTf7jRo9YeNdk94Z1/JEoHXr/9t1vQ1F9JyMZ9pO
 pb0WnPByRbUhpm7Gdr3Jhik6pLbBEqOPSJQXlKYr3e3roQVpAdJ2bkP3/IpdN0MJHO8F6yFQLxf
 8TiUe8NzmF5ZrNJqPMRgsrcgTwnfwtJ7zrx1qfvmZnwIxvSGVd0AtmbjWPKgRlYI8ZcCfYpL+Zv
 L+Sl6p3Ym1h+zuUawSAZ6KG/4TxqiLHNT+mmU8VhUlTg1nIdIciiamXT8JF0FF+LJ3jq1SwzhXZ
 up/ewn1nUO+ibsfo8OQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX26ojV5uMpBq0
 T6M1dwEDrhYEkqc+5NeJowSb5QbjOSCZLzQcIxCBA6Lpv8wWz8AZgjvX96YuEyGmZaoqJFFVPOQ
 aX43gIQJg1Bci/G4rcRe5zicPHf+8qY=
X-Proofpoint-ORIG-GUID: LTAoc1cTtC-6tBaQ9Z5onwgCoojBpTAE
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24fc11 cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=qYP2-3tqCT9T78oikOUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: LTAoc1cTtC-6tBaQ9Z5onwgCoojBpTAE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1011 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180037

Traditionally, firmware loading for Serial Engines (SE) in the QUP hardware
of Qualcomm SoCs has been managed by TrustZone (TZ). While this approach
ensures secure SE assignment and access control, it limits flexibility for
developers who need to enable various protocols on different SEs.

Add the firmware-name property to QUPv3 nodes in the device tree to enable
firmware loading from the Linux environment. Handle SE assignments and
access control permissions directly within Linux, removing the dependency
on TrustZone.

Signed-off-by: Xueyao An <xueyao.an@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza-cqs-som.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza-cqs-som.dtsi b/arch/arm64/boot/dts/qcom/eliza-cqs-som.dtsi
index a378a500d9e0..e40250c5d071 100644
--- a/arch/arm64/boot/dts/qcom/eliza-cqs-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza-cqs-som.dtsi
@@ -394,6 +394,18 @@ &remoteproc_cdsp {
 	status = "okay";
 };
 
+&qupv3_1 {
+	firmware-name = "qcom/eliza/qupv3fw.elf";
+
+	status = "okay";
+};
+
+&qupv3_2 {
+	firmware-name = "qcom/eliza/qupv3fw.elf";
+
+	status = "okay";
+};
+
 &tlmm {
 	gpio-reserved-ranges = <20 4>,   /* NFC SPI */
 			       <111 2>,  /* WCN UART1 */

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-linux-next-a73a1a0ce925

Best regards,
-- 
Xueyao An <xueyao.an@oss.qualcomm.com>

