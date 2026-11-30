Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047925;
	b=wVcypE6QK11JAE7NtlxpN9QWVkcoMkbq1N0govXPrrLcq89smN6IG1WTW0Noq428oVOu
	 O/sDh2j38Bu9IqqRuX9BjJn02mt7sLK/rkKsq+oOCG7mrjrb9v0l5E60DdkhRJRIfID2Z
	 jM73DosUo6BH+Zg8Leuh1LX/YyYM9/DbCQYR3R7DC/1RmdKNanReFt9M5XL43vfmfipC/
	 aTFiFR0kSecbv+29K9Soea7L8t1+g8urYociDJWtH8kfWyC6EmaEMlhBSxqSfLGKV83tr
	 zVTEh4dCvwTn47rFUNPT++cJtFJDb5YnMtgI0IvTGNilBhJVzjxRuKtwX74V0bcocpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047925;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YpIE8coLkWlBPpUgrpc+x562DHBdGP5QcbIC8AOs0GE=;
	b=MxJjs7epWzGwDXgGhR4ZdAQx6+is62NGu0RlcZ6/N/FG551PYYMGA02Sam1+BFIU+J3U
	 CjY/NHJkjy7rAtZ2BVwOcqPDd5XHN/Emjany9RIbrSQ+SZyWnIY5jDAY9eSfQumvpIa7m
	 m5rVB6dCgw0eqJy7DfBAu3QWsyLsj5mrGTGJWyrgvdFPw7FWuFKKtxORIVszWm7MZzuTD
	 +YpxDcJe8UIvLbFMq3cKU+m4ZzeGIV1Bva7sMrzY2mNkEotVtyJjAzBTujtvcMKdiIJy8
	 t6A4FZJqsqmr013suMq9ep+pgceMap8Ss5FIdazSWzQ5pIiRD4PMBFQnsjCVAo/s7ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="K1koHPD/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UIEZsBHN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002C1606A32F
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 002C1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K1koHPD/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UIEZsBHN
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8MLK2486221
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:12:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=YpIE8coLkWlBPpUgrpc+x5
	62DHBdGP5QcbIC8AOs0GE=; b=K1koHPD/NxCOqk1DjibFKk6nc02K4AGLbZnwdu
	z5SAwzQCLzk6tdEXtmGDbgu5OTSghdPkf6cKjcYaCachrNOp95QOIG+8s2qoLU0+
	tY5XrQEfyjoXFw/sN78hgDs+WGjpJ/ZM7UZRTkDKcWstg/P8XE79k3bm/sCsA8ta
	c62DJTzz6+2fnvZSGIytVR4sYoxBTZqFQNbhDSs88mpht+Lqu4O4mqKgPByhjpPf
	9ZxyUJQPqHvnYxmChtUl7BogZkP/m1VDSwe4Sjq/tS0yYQtQ0wrWs2glBynBT2Mi
	wjvtEjYR2arO+8OJxnodEXJbL1M82WZI8r5xub90r4im944A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477hqq7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:12:03 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38531c1a566so9630483eec.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 06:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796047923; x=1796652723; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YpIE8coLkWlBPpUgrpc+x562DHBdGP5QcbIC8AOs0GE=;
        b=UIEZsBHNN5ZrPtoKaGWV+fnivvapt4yi6wfePt43nv4GnWotjl8Za6R5rIgwEJNaSG
         pQntRKqviQO9CQpHm6nBIqMViDSFh16freO7w3FfvwAmH/+ZYf1c6Nt4DFVBr1qWWnE4
         EU/2poUfB9LFZryTgep8T/cZeUykdQ0nVdsy7lxn4/e+DlmB2HFH9LeUlWXJDvy+80ey
         pCf2fInpGEbPp3m2pd+sm/rn7TU1a7sDo9fGztlKewc4InOHDR+GOXJ17nae6M3gWNIb
         5wzuECEka0sr3cQSbxYHVdyYheV7uKZZ1ZmU+ev2TRxgr0gpiU0Myd5h8HaFQT2OEqxn
         g8iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047923; x=1796652723;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YpIE8coLkWlBPpUgrpc+x562DHBdGP5QcbIC8AOs0GE=;
        b=Tm3PMcfD8i1R1rGGbt95ivFKw1tmRZiJhE6qlourSmuY8voVRE5MUtCrMXKxzherUk
         GTAg4PpiJT4ym26QpBAWjNyMdpDfitURLVSfeHaWCK+Td2v22DR8nchhOpQZxmgj+507
         gjOOJ7QVc1MdmkCe6oRIMVq5XT6TAbhddxHbVoD0H9vlhGDq8rDY9rj6zVu4h8DbXacf
         BzWNmbkz64HRpYgwGXGe53n+Oqi+e93YZyr/un4kvfFml/VpHP0uJMJtVEm9k/owom6H
         FqAdsDeR3+qrNgdsJpPrF9mILjwTB7Fkt4OWl8JQ/0FgVL8+GjE+cBc7FGxa89dAuGBB
         W5ag==
X-Forwarded-Encrypted: i=1; AL+hErH3ThQErQEPil+R9vG6LX4u1tUqTgdmm5V8u+GBqzVwdzpGsGfHrQFOV057q3zGb3Kw5EGdY69nl3hw@vger.kernel.org
X-Gm-Message-State: APuU4Z+nvTlpmJ0J+/c19MZVW2KOPyQBWlu86dcJOs+qzfM/KXqR3cUK
	Ez7IFy6AHSoeJM9JGxw+cxdQBX2T4lUZJyiOX8bEaXUHxifDXXzNQAKUkkf08V9AlMjNs2TzZbP
	9/AaOgGwmq/n6zUKSTMVuCLg6lHKZW/nMpoWmbWPmuoWs1l0eshaVWF1PadqC0geh
X-Gm-Gg: AZFdTZdcFNfQevwQRzeebofVQ2OIV6ibH9PfiqhR5iRgfB8ig5EgACTZWMUqNujIRld
	DgitlQ2HY144lrf64vPiJt1M6u/p023hsf25W2+3dD6CdR7y99p4nL9sqex+BLb3BQCb5ymwbgW
	VqA0Jo0RnHRIEgO0V/+MISi8xwAQ4hwEoW9wcLOByZrK8GMHEaaHJbDB18UkaiGYE4YRCrBaP5p
	CkOCltk4ckw5UbCIYPPtN6gDkDCpZ6nW7nTTgl/0mg39hi+Ko2OZVKDcKQocl6jXW2H9k/ardv7
	maklAXaROi84L2hItFrK3lxa9maQwCQX4qNxxz+4lnIEjqPnEO3U+zySSiNmuSfFbKCM7BLDhHo
	lwvjYzfHg341x/eSlRMdhDVloD6OKI5olK5/51U5DwVxJuf7kGUx/jxoAIkpyMHwAJjgb17RPiX
	A=
X-Received: by 2002:a05:7300:5994:b0:386:a915:8b97 with SMTP id 5a478bee46e88-386a9158dcamr31660585eec.27.1796047922594;
        Mon, 30 Nov 2026 06:12:02 -0800 (PST)
X-Received: by 2002:a05:7300:5994:b0:386:a915:8b97 with SMTP id 5a478bee46e88-386a9158dcamr31660535eec.27.1796047921966;
        Mon, 30 Nov 2026 06:12:01 -0800 (PST)
Received: from [10.213.101.15] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm27226504eec.4.2026.11.30.06.11.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:12:01 -0800 (PST)
From: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 19:41:52 +0530
Subject: [PATCH v2] arm64: dts: qcom: mahua-qcb: Enable UFS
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
Message-Id: <20261130-mahua-qcb-ufs-changes-v2-1-35d6b0650d23@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIACeEDWsC/4WNTQ6CMBCFr0Jm7RDaaJu68h6GRWkHaSJUOpZoC
 He34gHcvOR7eT8rMKVADOdqhURL4BCnAvJQgRvsdCMMvjDIRiohpMHRDtni7DrMPeMvw2hcR9o
 2jfQnD6X7SNSH1757bQsPgZ8xvfebRXzdf4uLQIFaK2u8MkTqeInM9Zzt3cVxrItAu23bB8/m1
 qnBAAAA
X-Change-ID: 20261129-mahua-qcb-ufs-changes-9cbe7a002d5d
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        nitin.rawat@oss.qualcomm.com,
        Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796047917; l=3144;
 i=pradeep.pragallapati@oss.qualcomm.com; s=20260911;
 h=from:subject:message-id; bh=LR/0ZXCzPSDEdTPPIcrRCCiAbCiSym8GTi4YrqIRtMg=;
 b=LOTV7j+ezyLoiTIbPZS5mgyjtNUlH3vMz3WsZdJw8EEKHO5wga3BFMXToUXWbpz0tS5zjx2dB
 NQdJnamgOPtCGmO/GGGOFxXrC7QTRtyqi6XctTkQAhkLPZ11JeLXazZ
X-Developer-Key: i=pradeep.pragallapati@oss.qualcomm.com; a=ed25519;
 pk=uyRUsge8nQMwf3iW/e/o0U8z9nWLCMm1MGKxEftztic=
X-Proofpoint-ORIG-GUID: TwHlLcfCEsCDr7AZbtPcSz-8JmMH6rqT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NiBTYWx0ZWRfX/Rq2MKV9VvKW
 dgCMMghEUXBWkv+pNyAaQ7T/5xZ2F7GaBEmTt6NFd3kXVmsKRgd6fieYLWjSwT4gu/3jONADBpJ
 nEW687AA4T0nQiuSQUVAioU/6+QLPt0=
X-Proofpoint-GUID: TwHlLcfCEsCDr7AZbtPcSz-8JmMH6rqT
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d8433 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=k9jzdvGWDvutgEp3ezQA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NiBTYWx0ZWRfX1mL3EPRFp2c1
 R/lN41SFGsL+wGZdEm77/pmIdmHzKCihG5hOEJhHekvHTBtTCZVpQCXFv6ZN7gfGYnhVGhICGXy
 L5tk4CKZL/l++VfuSpIaQ4tupdQ9sXw9eOTYCIbHpUD/VkO6k439ub7xYlswQPOq2PrLRz0AM/L
 C3ikeSC9nn1QzrObb2iEVVEIyi+e4cNgIAOqKCyUpc01gQK0Js+dCMlIZBIZJYPKXblaF5tucGz
 LZ9EHs68XI4juCHXjphG/Mcz5fj0tMOhbRcyO9iX/PTX5w58WaJQCtIu75/8v8eSjYpkc2QRaSV
 jH742+iiujiQVQNevt+hAZwIYOVTy+2p+8sWv7REfZv+pfNB+luL3lkLlrITEzhA4VpgOUY7TsQ
 3tVrb9DkahYUC+ijDgx+d3u9cteW+YxksKWq0PWao+kFIiAifIAzV10Z1NxG0dG2sRSmPvGrxB9
 gotM9wO+Oz3fn4xCSew==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300056

Mahua reuses the Glymur UFS configuration without any changes.
Move the UFS controller and UFS PHY nodes from glymur-qcb.dts to
glymur-qcb.dtsi so they can be shared by both Glymur and Mahua QCB
platforms. Also update the UFS PHY handle for the symbol clocks in
the GCC node.

Signed-off-by: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
---
Changes in v2:
- Move UFS and UFS PHY nodes from glymur-qcb.dts to glymur-qcb.dtsi [Konrad, sashiko-bot]
- Update the commit message to reflect mahua.dtsi change [sashiko-bot]
- Link to v1: https://lore.kernel.org/r/20261129-mahua-qcb-ufs-changes-v1-1-776a9d69ee64@oss.qualcomm.com
---
 arch/arm64/boot/dts/qcom/glymur-qcb.dts  | 18 ------------------
 arch/arm64/boot/dts/qcom/glymur-qcb.dtsi | 18 ++++++++++++++++++
 arch/arm64/boot/dts/qcom/mahua.dtsi      |  6 +++---
 3 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-qcb.dts b/arch/arm64/boot/dts/qcom/glymur-qcb.dts
index 3242f8ffbba5..42eca6c7db07 100644
--- a/arch/arm64/boot/dts/qcom/glymur-qcb.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-qcb.dts
@@ -12,21 +12,3 @@ / {
 	model = "Qualcomm Technologies, Inc. Glymur QCB";
 	compatible = "qcom,glymur-qcb", "qcom,glymur";
 };
-
-&ufs_mem_hc {
-	reset-gpios = <&tlmm 250 GPIO_ACTIVE_LOW>;
-
-	vcc-supply = <&vreg_l17b0>;
-	vcc-max-microamp = <1200000>;
-	vccq-supply = <&vreg_l12b0>;
-	vccq-max-microamp = <1200000>;
-
-	status = "okay";
-};
-
-&ufs_mem_phy {
-	vdda-phy-supply = <&vreg_l1c1>;
-	vdda-pll-supply = <&vreg_l4f1>;
-
-	status = "okay";
-};
diff --git a/arch/arm64/boot/dts/qcom/glymur-qcb.dtsi b/arch/arm64/boot/dts/qcom/glymur-qcb.dtsi
index 7173ab5bbeba..b3f0883ea009 100644
--- a/arch/arm64/boot/dts/qcom/glymur-qcb.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-qcb.dtsi
@@ -472,3 +472,21 @@ bluetooth {
 		vddrfa1p8-supply = <&vreg_pmu_rfa_1p8>;
 	};
 };
+
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 250 GPIO_ACTIVE_LOW>;
+
+	vcc-supply = <&vreg_l17b0>;
+	vcc-max-microamp = <1200000>;
+	vccq-supply = <&vreg_l12b0>;
+	vccq-max-microamp = <1200000>;
+
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	vdda-phy-supply = <&vreg_l1c1>;
+	vdda-pll-supply = <&vreg_l4f1>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
index e7141f8c9e0d..9478a0b5f178 100644
--- a/arch/arm64/boot/dts/qcom/mahua.dtsi
+++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
@@ -122,9 +122,9 @@ &gcc {
 		 <0>,				/* QUSB4 1 PHY RX 1 */
 		 <0>,				/* QUSB4 2 PHY RX 0 */
 		 <0>,				/* QUSB4 2 PHY RX 1 */
-		 <0>,				/* UFS PHY RX Symbol 0 */
-		 <0>,				/* UFS PHY RX Symbol 1 */
-		 <0>,				/* UFS PHY TX Symbol 0 */
+		 <&ufs_mem_phy 0>,
+		 <&ufs_mem_phy 1>,
+		 <&ufs_mem_phy 2>,
 		 <&usb_0_qmpphy QMP_USB43DP_USB3_PIPE_CLK>,
 		 <&usb_1_qmpphy QMP_USB43DP_USB3_PIPE_CLK>,
 		 <&usb_2_qmpphy QMP_USB43DP_USB3_PIPE_CLK>,

---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261129-mahua-qcb-ufs-changes-9cbe7a002d5d

Best regards,
-- 
Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>

