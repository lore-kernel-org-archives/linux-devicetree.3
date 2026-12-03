Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310774;
	b=oKCJUJ80i5uoyifrKPOcbwa1D5SQP9HiMdAK4E2Hb9aQ9gJkPdINET+wVNDXXWIlKP3F
	 PFQs+z7PbUp/dpgDkz8LkmnRaRC5SulGf/V9GhvBjtz0QZYCVLJxgMZADMjWXLUD5/R9z
	 /ALsu2KXQNe7pqLXAHYIcV8BYbmfE+T+TcaRVMfn0rwm0SpCieqFUffINoRuzkPqJljkK
	 he4qk5MXaT8cpcQOWXP47dJf37qnBnd8JO0p8fURP3vvYRYNNrUtwnaT602loMoBW499Z
	 De7lUqBhs6JldOiLbuakekJlsiu7dhHX/L176RwhOlYylzdxwOBE7YjUnK05iFsvueA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0lKymM5c0cJ/8bpvG4VSpnSpPdnGwEhzUluhouaOojE=;
	b=GqkAd9mz9M+qO07g9xyqe30QnXP+AMOb02WtGpu6DusTezYuu9t1UyxAsWTxQ1ub6E5v
	 iH1YRMe4ttZPhNFwbKUB1Vitiy40zeVAmf6jY2Lb2iqEJ9IJrKEkcETtlShOUDqmYHN1C
	 x7FWE24/asyBtNx8NnLGZIyj9UhaMk8UeuDgIU5zxHnUdGyw/8/4pBAHABzipkXfA2Hdg
	 eX+Vqvw50bOL8HYATYEsuitIa6KuqjDtjXZF9QbYVaSScJKLr7Am1zqi2xPyuFcfU22yX
	 ygvzJBsmYF/b+FBlu9/wCzkWO0VEBBj5pMAoqKT43L6XzfZ2mMbwBFdr0rDJvezFSOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I7wEpPko;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iSv3YIOg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 675E7606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 675E7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I7wEpPko;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iSv3YIOg
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Eu1Af146122
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 15:12:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=0lKymM5c0cJ/8bpvG4VSpnSpPdnGwEhzUlu
	houaOojE=; b=I7wEpPkou79fOcsLWeh/zHhT/iNRuZ034UsMibHKh9c/2l1xdFi
	3vYCGnMErz7qpm7Dc+qfK3SAPvujIa8WXfh+Fx3He9sjMDeg0xn5FYT0gGjdO1/i
	Ak3gtMZdjO9/70qVmB+P8sVAsCYgrX5QwyqTUOREJIO6cVfxPdVd9kN4tT4xvJ32
	tVVRKh0IXaDcZlhkzuyj9VodxbkZoW8KA6zQgOqicqmgAAcss4NmABIogs3jx/Q1
	mu/TgoZtBtmaAmTl7ZF3NplsINVuBMv/29DMie/fKzUoAyPh4bcpr/dZPxyBR06P
	4A9jGLqjdwCS+NCw9h/TSrIccFDMrrE6KFg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5sf9w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 15:12:52 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so112855975ad.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796310772; x=1796915572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0lKymM5c0cJ/8bpvG4VSpnSpPdnGwEhzUluhouaOojE=;
        b=iSv3YIOgDk4xup2Soh3TzmAZGjxTqiUHhvxpiB+iaAkIrjFjjaCeKt1pf/7lC2gq+F
         gk7g+IvJG2mBCQGBEN6OR3afJgIXYvJ2/pi1Kar+BXnfZfemNsq5hEKurZwQrWie+aNt
         caasLP6+dnAEHEBR70eChHGO4UFU07lCPMLUuavHB24jxKiauwaVzlkHaZjR3jLpVozZ
         +5NpHBTtJGL0Ckl+9vviAalqAVQh/pJcBmrOy2/eEC4ZXjbeQmWf7gWXCrIqUO5xBbuK
         BzWlI6FmiwYJiI50XXd2VH24UJlCXSnLzIXWi7rqgZU6lsUNYupGHFhtph97d/+CDHzf
         5o/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310772; x=1796915572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0lKymM5c0cJ/8bpvG4VSpnSpPdnGwEhzUluhouaOojE=;
        b=A79m7dmGhDPpLaGXeRzeZSso33fXOfyll0T549FJYEaxyEk+DiVTdry4nt4G0YrYwT
         wU2km4Xsun2yA8toKObAWJO79RcC2P8/Nckaw3VFr/urmo+RZQ0BHF4CDXE7jfSk3uu0
         dRQtkdl5MfC7IQN86wjKvIHXclJ2T6jvbD/feg/K1wVZsoPM9uHQBXoj8LXwKmLbp17M
         eIniTPgBDY56yFnFDZl7x/nZ/XfSLMRb165bK8kZW4tRhXbO02sewPuiytKvUbhmwAfI
         PFoLf4JhDdFjq5a2sn4YpWVJbB2629E2bV6b5Z714wnY4JdhlO+yKuUflq/8EHeLfsDy
         KcXQ==
X-Forwarded-Encrypted: i=1; AL+hErECdWfnhTrEcQEBM8EWI/OVxhY3N87kdmIXGF1PVWVy790HMfrJAtayQH80hhQc30sWjHE9oVvu9K4m@vger.kernel.org
X-Gm-Message-State: APuU4Z9LayEMnNQ6MpMyY2D1bdUO8iMduQSI57+b4iLR+IFcExTYkmNI
	Wl+dHQEzSJOvjzXvf2taf8rjPSwZAw8gsaGUsq9ZONxBLUL6dJZJE9HMfwLl4o/qzRso9FbphEP
	ly9B4FT/ZZRHcpllXcz+FI3VDVY4JdmnTglzE9XxlQeLqRUu1cglUn6ddOIwZ3KfG
X-Gm-Gg: AZFdTZeFN/LLk9WKJIRxqARjX7r5WB7U2vG/GZJtWft53PnZgFvlZvRNO50nO9w5Z8W
	AHsysKc+7syGUefPb4CW20NBmQ+CKmleoCYbCTInFH7BVvac89jn/7hIzVtjreWfG9fo6v1RagU
	SPJkb1FXIqOFnWNd2Qi57sTYxU6Tu/DpKHRSAXVBT7hnwF7Lvs71xh2+vU5xAZZhLSpd5M0g5LI
	Q41TgcWFEhHK3hMrG28hgOUvk5FV/XNbeRC1Sz8nxZ3UodzBLxAVeCmNoDg4JcYJVGhnDzfvcLC
	M016JC++9hgu8CsBiJq+tCpyLLe+wnzPLLZ6sKAB4OOgskf1lASiUtpapi5ZdtHOgt7VKUSyMUs
	hQDdSHyGfrFWBjzsJG2gkXFf+CSbXsbEfs0qZfiumD1iMC8kzWh/yeCiLgZLIpFViCTw7gSHZk1
	2ZKYKgJB/6qiTAgAFh6jDCFNRzaT2s8V8uVJxA
X-Received: by 2002:a17:902:ec81:b0:2f0:44b2:648a with SMTP id d9443c01a7336-2f161981dcemr110789265ad.42.1796310771467;
        Thu, 03 Dec 2026 07:12:51 -0800 (PST)
X-Received: by 2002:a17:902:ec81:b0:2f0:44b2:648a with SMTP id d9443c01a7336-2f161981dcemr110788935ad.42.1796310770881;
        Thu, 03 Dec 2026 07:12:50 -0800 (PST)
Received: from ap-kernel-sh04-lnx.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f07d6d4bddsm193437255ad.62.2026.12.03.07.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:12:50 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH RESEND] arm64: dts: qcom: nord: Fix GPI DMA wiring of QUP SPI engines
Date: Thu,  3 Dec 2026 23:12:26 +0800
Message-ID: <20261203151226.4108394-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: _LjPqF6zPDJLcfAtkEUtqjWoGPKX-KSy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MCBTYWx0ZWRfX5/0azXvkl2bF
 BKglN3vB61ilPInhb+A+Cs1tN7SnGvJbqbnshwqFeGxmAqjX3ZAW7RyPZDh1N11O1tlzBC8hgGT
 VCyU9uNwcqpgSJr8Q2QcyRc31jqSpzFetDZxPn0PwQ+w6vwR0OAY1CBXJTdI47higrchaUW/klC
 Tuxj3dggtFfBUHL2RcC8ETuuLsNl8GDAnii7iBh40usUcGw8hqSV1Jhq70mmbwKU7lJEqV563cP
 iPG/QCvjRArl5dXxImT3T9Z9b7DWe2mTl39sCSN3ptl/tNMM5cDmfRZ9kDPZRCOq3CStuiYh8sH
 tDyof4rpzyVhl1pQK/Mos/fsQGuuy22neYNoRpHjjMMlcMZr6AV8OsItsGzt39pz3DOODXoFU4q
 sxn7MHVesU6QhlxstnjhOdfREAG3CHdIEk/x0puW+OivtrbtFtRSNKnkrrUc4Pyi/9UE7YzulbO
 upd1y9CiWeXqF32UbKQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MCBTYWx0ZWRfX0nWXB3wgeNej
 YlkhF87xhO90VzodLzjPPl0fsOKwLCriC9wcYkKr0GCtnAwXGrTpnRUHinUuhUVfmdM20M0kqgr
 ShTT9eltjHtWqnyx/mJUBThi5pHo9a8=
X-Proofpoint-ORIG-GUID: _LjPqF6zPDJLcfAtkEUtqjWoGPKX-KSy
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b1186f4 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=if-8UaqqpKS-Wo8cnIYA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030060

Commit d8005dd04efc ("arm64: dts: qcom: nord: wire up GPI DMA for QUP
I2C/SPI engines") put the QCOM_GPI_SPI channels of SE 0-3, 7, 8, 11
and 12 into the uartN nodes instead of their spiN siblings, and left
spi4 and spi14..spi19 without any. The UART nodes now carry dmas
properties the GENI UART binding doesn't allow, and 15 of 18 SPI
engines can't use GPI DMA.

Move the channels from the UART nodes to the SPI nodes, and add the
missing ones for spi4 and spi14..spi19.

Fixes: d8005dd04efc ("arm64: dts: qcom: nord: wire up GPI DMA for QUP I2C/SPI engines")
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
Rebase on Bjorn's arm64-for-7.5 branch to avoid applying issue.

 arch/arm64/boot/dts/qcom/nord.dtsi | 92 +++++++++++++++++++-----------
 1 file changed, 60 insertions(+), 32 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index 5e3fa74a1fee..ced5319ef26b 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -1086,6 +1086,10 @@ spi14: spi@880000 {
 				reg = <0x0 0x00880000 0x0 0x4000>;
 				interrupts = <GIC_SPI 373 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma2 0 0 QCOM_GPI_SPI>,
+				       <&gpi_dma2 1 0 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1117,6 +1121,10 @@ spi15: spi@884000 {
 				reg = <0x0 0x00884000 0x0 0x4000>;
 				interrupts = <GIC_SPI 583 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma2 0 1 QCOM_GPI_SPI>,
+				       <&gpi_dma2 1 1 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1148,6 +1156,10 @@ spi16: spi@888000 {
 				reg = <0x0 0x00888000 0x0 0x4000>;
 				interrupts = <GIC_SPI 584 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma2 0 2 QCOM_GPI_SPI>,
+				       <&gpi_dma2 1 2 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1179,6 +1191,10 @@ spi17: spi@88c000 {
 				reg = <0x0 0x0088c000 0x0 0x4000>;
 				interrupts = <GIC_SPI 585 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma2 0 3 QCOM_GPI_SPI>,
+				       <&gpi_dma2 1 3 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1210,6 +1226,10 @@ spi18: spi@890000 {
 				reg = <0x0 0x00890000 0x0 0x4000>;
 				interrupts = <GIC_SPI 586 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma2 0 4 QCOM_GPI_SPI>,
+				       <&gpi_dma2 1 4 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1241,6 +1261,10 @@ spi19: spi@894000 {
 				reg = <0x0 0x00894000 0x0 0x4000>;
 				interrupts = <GIC_SPI 587 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma2 0 5 QCOM_GPI_SPI>,
+				       <&gpi_dma2 1 5 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1337,6 +1361,10 @@ spi0: spi@980000 {
 				reg = <0x0 0x00980000 0x0 0x4000>;
 				interrupts = <GIC_SPI 314 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma0 0 0 QCOM_GPI_SPI>,
+				       <&gpi_dma0 1 0 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1345,10 +1373,6 @@ uart0: serial@980000 {
 				reg = <0x0 0x00980000 0x0 0x4000>;
 				interrupts = <GIC_SPI 314 IRQ_TYPE_LEVEL_HIGH>;
 
-				dmas = <&gpi_dma0 0 0 QCOM_GPI_SPI>,
-				       <&gpi_dma0 1 0 QCOM_GPI_SPI>;
-				dma-names = "tx", "rx";
-
 				status = "disabled";
 			};
 
@@ -1372,6 +1396,10 @@ spi1: spi@984000 {
 				reg = <0x0 0x00984000 0x0 0x4000>;
 				interrupts = <GIC_SPI 513 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma0 0 1 QCOM_GPI_SPI>,
+				       <&gpi_dma0 1 1 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1380,10 +1408,6 @@ uart1: serial@984000 {
 				reg = <0x0 0x00984000 0x0 0x4000>;
 				interrupts = <GIC_SPI 513 IRQ_TYPE_LEVEL_HIGH>;
 
-				dmas = <&gpi_dma0 0 1 QCOM_GPI_SPI>,
-				       <&gpi_dma0 1 1 QCOM_GPI_SPI>;
-				dma-names = "tx", "rx";
-
 				status = "disabled";
 			};
 
@@ -1407,6 +1431,10 @@ spi2: spi@988000 {
 				reg = <0x0 0x00988000 0x0 0x4000>;
 				interrupts = <GIC_SPI 514 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma0 0 2 QCOM_GPI_SPI>,
+				       <&gpi_dma0 1 2 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1415,10 +1443,6 @@ uart2: serial@988000 {
 				reg = <0x0 0x00988000 0x0 0x4000>;
 				interrupts = <GIC_SPI 514 IRQ_TYPE_LEVEL_HIGH>;
 
-				dmas = <&gpi_dma0 0 2 QCOM_GPI_SPI>,
-				       <&gpi_dma0 1 2 QCOM_GPI_SPI>;
-				dma-names = "tx", "rx";
-
 				status = "disabled";
 			};
 
@@ -1442,6 +1466,10 @@ spi3: spi@98c000 {
 				reg = <0x0 0x0098c000 0x0 0x4000>;
 				interrupts = <GIC_SPI 515 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma0 0 3 QCOM_GPI_SPI>,
+				       <&gpi_dma0 1 3 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1450,10 +1478,6 @@ uart3: serial@98c000 {
 				reg = <0x0 0x0098c000 0x0 0x4000>;
 				interrupts = <GIC_SPI 515 IRQ_TYPE_LEVEL_HIGH>;
 
-				dmas = <&gpi_dma0 0 3 QCOM_GPI_SPI>,
-				       <&gpi_dma0 1 3 QCOM_GPI_SPI>;
-				dma-names = "tx", "rx";
-
 				status = "disabled";
 			};
 
@@ -1477,6 +1501,10 @@ spi4: spi@990000 {
 				reg = <0x0 0x00990000 0x0 0x4000>;
 				interrupts = <GIC_SPI 516 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma0 0 4 QCOM_GPI_SPI>,
+				       <&gpi_dma0 1 4 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1573,6 +1601,10 @@ spi7: spi@a80000 {
 				reg = <0x0 0x00a80000 0x0 0x4000>;
 				interrupts = <GIC_SPI 353 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma1 0 0 QCOM_GPI_SPI>,
+				       <&gpi_dma1 1 0 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1581,10 +1613,6 @@ uart7: serial@a80000 {
 				reg = <0x0 0x00a80000 0x0 0x4000>;
 				interrupts = <GIC_SPI 353 IRQ_TYPE_LEVEL_HIGH>;
 
-				dmas = <&gpi_dma1 0 0 QCOM_GPI_SPI>,
-				       <&gpi_dma1 1 0 QCOM_GPI_SPI>;
-				dma-names = "tx", "rx";
-
 				status = "disabled";
 			};
 
@@ -1608,6 +1636,10 @@ spi8: spi@a84000 {
 				reg = <0x0 0x00a84000 0x0 0x4000>;
 				interrupts = <GIC_SPI 354 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma1 0 1 QCOM_GPI_SPI>,
+				       <&gpi_dma1 1 1 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1616,10 +1648,6 @@ uart8: serial@a84000 {
 				reg = <0x0 0x00a84000 0x0 0x4000>;
 				interrupts = <GIC_SPI 354 IRQ_TYPE_LEVEL_HIGH>;
 
-				dmas = <&gpi_dma1 0 1 QCOM_GPI_SPI>,
-				       <&gpi_dma1 1 1 QCOM_GPI_SPI>;
-				dma-names = "tx", "rx";
-
 				status = "disabled";
 			};
 
@@ -1689,6 +1717,10 @@ spi11: spi@a90000 {
 				reg = <0x0 0x00a90000 0x0 0x4000>;
 				interrupts = <GIC_SPI 357 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma1 0 4 QCOM_GPI_SPI>,
+				       <&gpi_dma1 1 4 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1697,10 +1729,6 @@ uart11: serial@a90000 {
 				reg = <0x0 0x00a90000 0x0 0x4000>;
 				interrupts = <GIC_SPI 357 IRQ_TYPE_LEVEL_HIGH>;
 
-				dmas = <&gpi_dma1 0 4 QCOM_GPI_SPI>,
-				       <&gpi_dma1 1 4 QCOM_GPI_SPI>;
-				dma-names = "tx", "rx";
-
 				status = "disabled";
 			};
 
@@ -1724,6 +1752,10 @@ spi12: spi@a94000 {
 				reg = <0x0 0x00a94000 0x0 0x4000>;
 				interrupts = <GIC_SPI 358 IRQ_TYPE_LEVEL_HIGH>;
 
+				dmas = <&gpi_dma1 0 5 QCOM_GPI_SPI>,
+				       <&gpi_dma1 1 5 QCOM_GPI_SPI>;
+				dma-names = "tx", "rx";
+
 				status = "disabled";
 			};
 
@@ -1732,10 +1764,6 @@ uart12: serial@a94000 {
 				reg = <0x0 0x00a94000 0x0 0x4000>;
 				interrupts = <GIC_SPI 358 IRQ_TYPE_LEVEL_HIGH>;
 
-				dmas = <&gpi_dma1 0 5 QCOM_GPI_SPI>,
-				       <&gpi_dma1 1 5 QCOM_GPI_SPI>;
-				dma-names = "tx", "rx";
-
 				status = "disabled";
 			};
 
-- 
2.43.0

