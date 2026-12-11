Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985842;
	b=NPgs9ZzWUkN2MlPumvpBfPHwkgskaA7hxwM/koX5Vc2DbG2DjmjFbHJFaqaY0s9HQV4d
	 a1EC4sU+AX/IUEhEo37ATQ6p08RyQzLLBBnbypd5j/tJY1REjIBskzcCy1NfROCRVR4o8
	 nZKOCTYZk7IUDVPBAGjF1TKTTyRAwc4FQ13vWCWQcYe7Jo9lpPnrQtaCxko4CoYtXWlzf
	 Mac3qWljFlV+n7pyNefv8btfibe6aw4E/yD062u7Bi6xhDD1KBvrGoixdKkbQEqJmaj7+
	 K+lrvjEQNOhs9UtzCSl5FCzGYCqhBJgJe4qE7t4qgmcxR5gFAzfKRRfgU+lPBES660A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dm/9WzR5GDr0fvCa8AJyB0uKbZ4BpsJTnCVouRgnzJs=;
	b=ct9VhG3u3sRA7Ej0SgQAiF5/QqsAhv5hEPBOFQ1I32Jt9IhayAa4Rg3icyaBY2DVNCi9
	 3oIuNxVpAPNG843dAc9InB9b+3R9AjPfKnCsUiTmS8g4gd08LKZKarehYzQLHweTzWTpT
	 qFXEmVjtGyGhVzxmNDiHalNZqqYIx+J/foZssuu5ZIUNVPqhkpC7jiTP9Lentj1621aGW
	 nD1zho7AFz5mlvW706kqw9X3qorJrV5NkqQojLVxcDN/4kIGpEFILOaTVd4iIY4uLMh8f
	 48uZtKgNzqIP3iQoGuPO14tRZ+wcblgIIovnSRerIEqWtRAMTMeCnnkVcZ1AP9UKyKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMtrJFbV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPvqUfaM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B63606A334
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:44:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B63606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMtrJFbV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPvqUfaM
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pgW73513410
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:44:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dm/9WzR5GDr0fvCa8AJyB0uKbZ4BpsJTnCVouRgnzJs=; b=lMtrJFbVPOhrZX+A
	S0HQNmF9TaA5ra+CevBxMDJ/nvDtcbAuBpOJq3gWEYpcecegTiAPrVnm7bSeaDoj
	ywl677as5PmoQnjt91ZRhY33KGK9CGP1wnbq9DVy2c+hC4RkYs1Oso0KOcHyPTRP
	BjWehSXCnZIjRpEn2GVUdEvohnxSrn+/MIxm2K1wWIfyQVfAQFvBtQYFA/ZbhVmJ
	3h8xpeYu5IO7LqzE4aYJF4WCQoQtrYOi5cf2mqUg3dzGFKRommu+Vb1JRYsmKeXg
	Ftihqxtp5Gyq+eJ08KGDaNTmBmNbmgcL/GEgBvL0ntlFsMraJ+mVlf7oTFvqHS/l
	lyntDg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdawvj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:44:00 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f20dc236b7so8468785ad.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985840; x=1797590640; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dm/9WzR5GDr0fvCa8AJyB0uKbZ4BpsJTnCVouRgnzJs=;
        b=HPvqUfaM9pR6vH/ms6ewRgsfzFi+mgPJqvnnMC4iRQn7Ad5QfePk+ET1FnAWyPt41n
         QG+hr54RjcnBmUg/p0Gp+p2q3Cz1s8hUzxRqFaUOszqqjyPsbhgZA6Uu/b3jO57QYeFs
         kou3UuqG15wKzJ/uz43Ap0g6TPdPuEj2r/qL52q2/SaZ8HuQPhKHdHoKBPsjDL3jaGVe
         KJbWeQG6+D4zq9/e8muPG86WJwCqaKHWRZ5sX3nBKxfvCf3vRh0MBGspy1AmXNntCZ+g
         rinO8KOPtXgqcDcM09oqKx2T2fvCC7nOMXWg1LuGSI0/axbwtmk6CQnSCSAITbahGVWs
         g7vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985840; x=1797590640;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dm/9WzR5GDr0fvCa8AJyB0uKbZ4BpsJTnCVouRgnzJs=;
        b=uEwkvNZlVteG+dr3fPwdIZwuf9mJnYN1YLJZNLr5XIvrLsOvP5zSnBw7aaWODUMUDi
         3SimBJ8KBzEexTOucEHY3S318dUPxNuCAb3gDic/g+JrUvqOVAEyN6epwhCWNuDlMcnI
         aJckThyb7ZyaYonHZf+N1CFhNJGbnyYDdnd6T5nYwAgddlBmP5HIFHhbYJT8hwmCNJ+3
         +ziLs85N2GcWmxXKwIJqf1g9lSYHNz7eKNQiQFnpLkuS3sKyoXwF6/+bP3cHKqVEEr94
         5P+2K/iNTAPIO7KUJq44r+lQdYw93Qo6hScIsQf94VNreUDU9pYdSwv4PJdtfxGUCZQ3
         q6hQ==
X-Forwarded-Encrypted: i=1; AL+hErFsSWfGK1nWw7TpDWrPJqxoI/L6OaP+lmo827fUwoWDN6s+sPPlRxKx/u0a4/S4hjqpMaotLGzwGQLm@vger.kernel.org
X-Gm-Message-State: AB4q+uHYt6GYOYBGOmsHTHy9KNx4HVcnYb8gVIkY/sx7sfYit/EQ02i8
	ktYNARBMUxsJiyNOXA1v8OrU67PvieyIILmpx5neAsQMAZIY1A0XDmYC55SLkkTSv8L9rcFx43M
	1HOqkN8BG9qTmOWQSIl186z/w5UVVD8vgINMxA2eo75/Em3ITF8chF+j974d2IyRi
X-Gm-Gg: AZFdTZeZIRCzNoPg1ipGYu6g6ubFtA5Ze+WQgLU9ZLOsazSyBhHzncuYYPoJSqFKfNA
	0HDO50L98ps6yI/VakPxQJ5uoIZECamyP1QQ/tsFonW1+bC2iecZUwHUi7yEsqioFRczGpGdWJe
	WwH5mmvIvC8sLEfzE6m19hnDNbwbMHYXqDx2sZQ37EmVDp6m9RcLQxGM2Fm5NPH/z1LJvuQn8ri
	ls3d/5Jj23u6BGSBHoIhwxQy+ZqHG+PE9SyREXQzdFGCYwXyVZ19+ZvfnVMIl1xpXreO0uR+LYZ
	I/Ycq8kK5YnYiRT0gT/taFWPnOJk5vZqJETmnJ3qagxpKygGonj5Az6CCnRsPWUD5QBSgneRFdU
	SUGZGhDssKzGN5LnVwrEIYQcC3d2HIuJugTY6DpYMfl1ynCd9rZfV/LojYrLXS7w2d01SDqEjlk
	yAeuLfhMbMz0U20u94Lg==
X-Received: by 2002:a17:902:e741:b0:2ed:101c:480a with SMTP id d9443c01a7336-2f47bc3fc60mr23380455ad.37.1796985839944;
        Fri, 11 Dec 2026 02:43:59 -0800 (PST)
X-Received: by 2002:a17:902:e741:b0:2ed:101c:480a with SMTP id d9443c01a7336-2f47bc3fc60mr23380215ad.37.1796985839364;
        Fri, 11 Dec 2026 02:43:59 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ab420sm14648575ad.61.2026.12.11.02.43.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:43:59 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:13:15 +0530
Subject: [PATCH v4 2/2] arm64: dts: qcom: nord: Enable PCIe controllers for
 GearVM variant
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
Message-Id: <20261211-nord-pcie-fw-dt-v4-2-f32bd46fb9dd@oss.qualcomm.com>
References: <20261211-nord-pcie-fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com>
In-Reply-To: <20261211-nord-pcie-fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796985823; l=4623;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=wXioOEDCnWqOo7Icu3J1WAKyjfngGlaHwnEkvpl8YUU=;
 b=CUt7UNbXK/+GoEILtKmC9nN6jIYBvG8DPFHhbb8UnH1b+ULmP0tDROSJdnfPUn3Tkubr7via/
 MHCabz/IwUcBnDJ0/6ai4LJw64MG+pUdJ9hvZH+i9LQSEVBwrvh+7Cz
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-GUID: a0TKsnZxvesyQ0dman6vKWpX9_lk0Onw
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bd3f0 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=miBUnQUdkwZbh1AYBkAA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: a0TKsnZxvesyQ0dman6vKWpX9_lk0Onw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfXx5/2a2xKye3E
 7EPrN1HzUsnD49gXSqB0iUNeb1SYVt4HIDZG9xIBC/h1KVcIBBrjTHLbax3fTrnDLMadvJMXyLr
 BxTMStetfoA+FZAuBFPPWH0/HGprbwfWwati+ggq1FiJp7gOG+gL+q3Qn30jlyBiTKKH0zjhByX
 1KpYsE8QRAgYGmaxv1asxU4euEGTBH6JQt+4YO8pdi8c/oRAixz27v7gASh5g7ilVqxFOzjXKPd
 zC/UQPTZHrP47EnyrFwvoEXLTSKgrmNfSQnbf+9Gna6DH/NXJoBX/g7ZAGVvSHzYTFpxAHRkdjM
 UytGPcC8n9WVPWjJK33CqoESa3bT+OgIYma4PmngwoZQM3hTvTvxb39eh2XbR+nrVRCerXo20qJ
 5a/QleueNO2NRRUZCeklAKkEDUnvzr0LljXwqhhgz710AlkSPqWNAeRsIirf73ID2cix3A3MMas
 R6A1dwNX1rggJjmyqbw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX3NUGnEHo3xrK
 2NHmnSmP7YjFnRh49AgbdiBw6TqzYr3BWHa3eiXukwLgKvsrUXsCBOoe1KtTfOEUAmLj+JHjnQC
 KEi1jqghz9a9HcKmfyMFER0nE176R14=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042

Add GearVM-specific overrides for the Nord PCIe controllers and enable
the required SCMI power-domain to support PCIe controller enablement
on GearVM platforms.

Add a 64-bit prefetchable memory window to the PCIe ranges in
nord.dtsi, shared by both the embedded and GearVM variants.

Enable PCIe0 and PCIe1 on the Nord RIDE platform.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
Note: The GearVM PCIe nodes override the nord.dtsi nodes in place. The
node names keep the unit address of the PARF register base from
nord.dtsi, while "reg" is replaced with the firmware-managed ECAM base,
so they no longer match. This triggers W=1 dtc simple_bus_reg warnings,
which are known and acknowledged.
---
 arch/arm64/boot/dts/qcom/nord-gearvm.dtsi | 36 +++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord-ride.dts    | 16 ++++++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi        | 12 +++++++----
 3 files changed, 60 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi b/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
index 5514f9a6f49f..c528c7e07d64 100644
--- a/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
@@ -2098,6 +2098,42 @@ &i2c20 {
 			     "perf";
 };
 
+&pcie0 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,pcie-sa8797p", "qcom,pcie-sa8255p";
+	reg = <0x50 0x00000000 0x0 0x10000000>;
+	power-domains = <&scmi5_pd 0>;
+};
+
+&pcie1 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,pcie-sa8797p", "qcom,pcie-sa8255p";
+	reg = <0x48 0x00000000 0x0 0x10000000>;
+	power-domains = <&scmi6_pd 0>;
+};
+
+&pcie2 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,pcie-sa8797p", "qcom,pcie-sa8255p";
+	reg = <0x40 0x00000000 0x0 0x10000000>;
+	power-domains = <&scmi32_pd 0>;
+};
+
+&pcie3 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,pcie-sa8797p", "qcom,pcie-sa8255p";
+	reg = <0x4 0x00000000 0x0 0x10000000>;
+	power-domains = <&scmi33_pd 0>;
+};
+
 &qupv3_0 {
 	compatible = "qcom,sa8797p-geni-se-qup",
 		     "qcom,sa8255p-geni-se-qup";
diff --git a/arch/arm64/boot/dts/qcom/nord-ride.dts b/arch/arm64/boot/dts/qcom/nord-ride.dts
index 1af4117d24d7..3892830cc58a 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride.dts
@@ -45,6 +45,14 @@ &scmi3 {
 	status = "okay";
 };
 
+&scmi5 {
+	status = "okay";
+};
+
+&scmi6 {
+	status = "okay";
+};
+
 &scmi9 {
 	status = "okay";
 };
@@ -241,6 +249,14 @@ trip1 {
 	};
 };
 
+&pcie0 {
+	status = "okay";
+};
+
+&pcie1 {
+	status = "okay";
+};
+
 &uart4 {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc496..a877b388faa8 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -1894,7 +1894,8 @@ pcie0: pci@1b80000 {
 				    "mhi";
 
 			ranges = <0x01000000 0x0 0x00000000 0x0 0x40200000 0x0 0x100000>,
-				 <0x02000000 0x0 0x40300000 0x0 0x40300000 0x0 0xfd00000>;
+				 <0x02000000 0x0 0x40300000 0x0 0x40300000 0x0 0xfd00000>,
+				 <0x43000000 0x50 0x10100000 0x50 0x10100000 0x8 0x00000000>;
 
 			bus-range = <0x00 0xff>;
 			device_type = "pci";
@@ -1965,7 +1966,8 @@ pcie1: pci@1b88000 {
 				    "mhi";
 
 			ranges = <0x01000000 0x0 0x00000000 0x0 0x50200000 0x0 0x100000>,
-				 <0x02000000 0x0 0x50300000 0x0 0x50300000 0x0 0xfd00000>;
+				 <0x02000000 0x0 0x50300000 0x0 0x50300000 0x0 0xfd00000>,
+				 <0x43000000 0x48 0x10100000 0x48 0x10100000 0x4 0x00000000>;
 
 			bus-range = <0x00 0xff>;
 			device_type = "pci";
@@ -2036,7 +2038,8 @@ pcie2: pci@1b90000 {
 				    "mhi";
 
 			ranges = <0x01000000 0x0 0x00000000 0x0 0x60200000 0x0 0x100000>,
-				 <0x02000000 0x0 0x60300000 0x0 0x60300000 0x0 0xfd00000>;
+				 <0x02000000 0x0 0x60300000 0x0 0x60300000 0x0 0xfd00000>,
+				 <0x43000000 0x40 0x10100000 0x40 0x10100000 0x4 0x00000000>;
 
 			bus-range = <0x00 0xff>;
 			device_type = "pci";
@@ -2107,7 +2110,8 @@ pcie3: pci@1b98000 {
 				    "mhi";
 
 			ranges = <0x01000000 0x0 0x00000000 0x0 0x70200000 0x0 0x100000>,
-				 <0x02000000 0x0 0x70300000 0x0 0x70300000 0x0 0xfd00000>;
+				 <0x02000000 0x0 0x70300000 0x0 0x70300000 0x0 0xfd00000>,
+				 <0x43000000 0x4 0x10100000 0x4 0x10100000 0x0 0x80000000>;
 
 			bus-range = <0x00 0xff>;
 			device_type = "pci";

-- 
2.43.0

