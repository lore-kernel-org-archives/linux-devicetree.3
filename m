Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023623;
	b=GiuSa1hrTyD2BbX9x8rGrclbW3WJGyCJX4hLmwD0o8FM3xTXPtIFPV7I7GIRzPANXpr9
	 liRCRoijUzg7rCh5B/S8Eg1bm2Rbu9v7qyJTnoi8LUNjBNjM9TXmPMfC5xenpVHkh5APe
	 ZMxquJySPimR7LEwneEOBCdPy6eGBnpeg/CSSN0QMRyHesr6M4WvIm9BvRMubskEiM9D5
	 cBZ9g+VgUV+JAimBnab03ccmxinC3b/I8u7tOiyg5/Bd6D7qOFYnaLtTkC54VwzS+Zv1J
	 vfLYG82O+T/k3ZjW5fXCseAKDGkWYZKc3wgnpMx9bZ5eaGBBivb8AO6qWzz4tSjg9ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023623;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1KrdO/AM7JS9Yufi4FdRmnSyv6mgH7p71iFMkJm3iMM=;
	b=E4MgtdhqH7Rc8szuSgVZ2GKhqLpGRB2UVQsCJNqmXFM7BPE3LXok98VF/zF+U7yPGF6J
	 Ff5KiGvnze2ppHoeqK60+TfTLxtp1CSBZn8mefWWTkc138kRrJhpXSZAEnfqqXM9W4Jsg
	 drfws/nhDPrwJuuW4r1zVUEh9nRJHBS7Vzdr8FfH1QqRGfvwDP9tLVDkLjRYbAtILtQ7W
	 tx3rm7R3Xz0gbJUw2kM8bNvPzneIOwtSIvYwT3J+zaRaLLgj4EvI1FFUE0MpJU5iYewJg
	 WmtyEq/TOnBpsvkJiDK5/YghSA8lIalZIioAQml6siTln/fJWVEyyeWQYLYPz9+R9oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UmoqIG++;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N2LLwViT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FADC606A33F
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 11:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FADC606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UmoqIG++;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N2LLwViT
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pa35872579
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 11:00:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1KrdO/AM7JS9Yufi4FdRmnSyv6mgH7p71iFMkJm3iMM=; b=UmoqIG++NAhrF5JB
	U3HG7yfkFA6QGr+G0ZmbilgseVENGen7yV49/OIevloCjRJULtp9wfJ2o8+XjBaN
	8sWJg/uImHXaRsPPB7fuuc9zXE1zQ3UuglU/HGuRk5DgO+joOskhw16oQiOx+ezi
	qTo6BgbPsLxJskh3vmGPd7gXlzXpRlhwZv9683TezOdnRXueo0NAnXfCYXw3zBd/
	g0MHItEjMhU0i0g2FruAIBTG7vORv3vDElw2v10nYVuyOVnLBhh6L8CU7QsIYiJk
	3WpeDlkoRc+LkmW6syB25qRdal6OnaI9TAzvPL1PwKp580hDgvwU8I7Z+Ln+AShU
	2eyouA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj3uaf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 11:00:22 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so1510369a91.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 03:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798023621; x=1798628421; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1KrdO/AM7JS9Yufi4FdRmnSyv6mgH7p71iFMkJm3iMM=;
        b=N2LLwViTYWLyQpB3FdmluBfLpVVq8JvYUtNCsW6s1ZcLZaNRcRiFF3rYy31tmeA+IV
         jPz7mk3rN+X4Peu/JzOD1IFPgNjsFL08KnMEU5sqaYlDCa2ld1I0CDWORhVHKID/N2JP
         FCopqsk7sYNBKtb0RsjLRPI+3sHjtpNTN7sQzRNwKwfREobI8cE/6Hs2ngaopCSluUY9
         cCUSAimexwQxMHgmyuNQQ76GgovKmJ29f/UDJqVA86UShCcBD9Jy6Wozr9SczSLdyblc
         2b3o2VvLF9yLeG7t+QkBpVE+ZHUFcHbl+Pg+v+4jx1L2cyPNulcYFTLkF3JtrDYC81Ow
         mlig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023621; x=1798628421;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1KrdO/AM7JS9Yufi4FdRmnSyv6mgH7p71iFMkJm3iMM=;
        b=nMsfkOXDcNKkc9MXnpYOF6FmguYCLjFTGn/HBkJUNATuWz2V183eb5FNwct2W+JkU7
         st1wyRs+NUyeQVjve0vQd5lB0cetsd6MUsum3IrDQsLRBJs+Ju2J5sKcd1mopT1IwVr4
         hjzipC87cCw1kg5ZF3Xzpo/zI87vaVNpIQcIeSR7MuAIkLjNJ3XoYCk1zpce28CGJQ+z
         515dGW5z5x+mC9hOwC0W5aWszHDyNLDLmV6ogbc9X5huY5bip0eY44OlcEbZBFn3CQvq
         gcCMDNH73yKBJYPe1mjaSmdBk7z9Ci92O+SchoGkTr5DlW/nbL2Kk7OSjCm4pw8XX8TR
         e17A==
X-Forwarded-Encrypted: i=1; AL+hErF5JAQnHdc/81FivhjxeVb6rUc2bhgm2cCfft6FiJ1gyW4j33aMc2A9523nBrMWJaPBebb/sOOXN8yp@vger.kernel.org
X-Gm-Message-State: AB4q+uFxCt0TsGcsYHyiVtvztizohc0Zo9+lVGw5O4tV0mhs/qr+CRK6
	T8/GgphR5ah6mc1XqqRgtHpKSgA0T9F4/WPFHSrttVRpmBgx+w7vzXTdjswmy4+zou70P1t4jF9
	ttF39tW9MlYeBhiHwJPtQMfdeGy+4wyutTNybWCYeqE+bjYUUXa3/de9h55FWkERf
X-Gm-Gg: AZFdTZdutRKNIEUOmtZd46x+6uBanzyqOQOmtAd9p6hjRZgR4L2n4O2Hq4/il5torwX
	yfnVwlujnwtF30ZrslXIS1wiuCN9Y/QYKf5Wf5KLYaw1WMHxGUkB+pZPqLidAdcIpEWA9piEJco
	oyuJ+foGL0TuzilSY83S0BuR2xkHmD4FGbx+csnw67B9jUqV/tvk8okTXD9KEwagaonjnFAbZN9
	VHRuGu7mstcv5XHeLezncy5FQqbb4E97j6HI6lqrxuNg2bjHwke+AU1MFWbR8zzg01b0fWn6fol
	i4EeUXM9HOM6eMI+43UPzOLSYTEZrQbY2Tflx4lhpMvwqE0Jd8cQy+DTlu9K8C0ipKiTQtF33/S
	MSsLB18/bVVG0MgL9tFCq3k6ENYMBm5ofmDjwQxRI4aXZNufax6jUaN27Q1Sg1E+APm485C8lt5
	WYMVQQpnVJZiACuhU=
X-Received: by 2002:a17:90b:4b8b:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3bbbb0e7e96mr4210803a91.11.1798023620439;
        Wed, 23 Dec 2026 03:00:20 -0800 (PST)
X-Received: by 2002:a17:90b:4b8b:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3bbbb0e7e96mr4210718a91.11.1798023619574;
        Wed, 23 Dec 2026 03:00:19 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm3296897a91.1.2026.12.23.03.00.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:00:19 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:30:03 +0530
Subject: [PATCH v2 1/3] arm64: dts: qcom: monaco-arduino-monza: Fix camera
 GPIO line name for Monza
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
Message-Id: <20261223-monza_sensor-v2-1-b1abc59269db@oss.qualcomm.com>
References: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
In-Reply-To: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023605; l=1667;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=GHL8H5k+hcB92I0Y0n/3KyBEo+opB21hOPZAXS0/gOk=;
 b=1gH8gMHr7MexQ5CvSWQLwRPg11P8FYkFy+SQFeO/HVI5Sc2f2P+HRGMaoH8QUwNabu8v+WHRg
 c19P3Oy9GX8Dw25yCpwrOjw+lS7E1XXwGZz3Waj01wd9lZTC+9kWB8P
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2ba9c6 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BkV1-k2FpCErq2zs4woA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: 9xSwFUDww6P2pbpfOadjrdTq4SSPR3YP
X-Proofpoint-ORIG-GUID: 9xSwFUDww6P2pbpfOadjrdTq4SSPR3YP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX6W4MJVVrrCoT
 eDMofHj5Txz5o55uDoPln7zkCrOGKRMmQROMcxFj8C7/9GYuT4MTrKL+6Oo/AKREJZ+GOmKsmL1
 oAQPMMuqiM7jhTM/EVqFpIXK2ZW4tBc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfXy8xDG+Q4vbM4
 iSdRYf4eDCPc0mFhU+M7sK37KPs4WO+auSR9yJplV2PMSX9s3ChUlPj1UzYh40G89Aw8HTzMp3U
 wulG4L1LG6ghKWEp/SX1wKaz0lRL+MMX4DUevqVJHMwu4p46Pesb+5RcCm8LiaZRmFkmbFKe/nC
 t0EhlmDlXgl20znDOsCqQuE2tbdnWSmu/WDw+YUxlQDnJ7oySSZyRd7Jg7WwB7Df4NLuW/Bw0GM
 JixwK6MXNdai1moqUnwsfx21aV41tbt4EqZpxAJNPTEnMePmR5uFnlzDyIG769w51zeC9R3Q6Uy
 3jCbADrzFxwOj7F847FFykpBJ2ssfQ9CZBNpq6meOdMqQ+ofBucSc/g/CaHd0eOozdjoW1LPAoR
 dY3QeiKISLI+Z+zrcL5XN28i/K6mCp3mN/qg2OxenNnRYeerFz9Y4KBlPFcZ9W7g8Ww2w9EYmcF
 rIMUAlsWIOzoxnfqJ/Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230041

Camera 0 reset is wired to TLMM GPIO64 on Monza, but the GPIO line
name table labels GPIO65 as FLAT0_P17_GPIO. Move the line name to
GPIO64 so the debug metadata matches the actual board wiring.

Fixes: ab10953c2678 ("arm64: dts: qcom: monaco-arduino-monza: Add GPIO line names")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-276852@kernel.org/
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 51e536b6839fced4c0281b2d90e751f21e56e0dc..70df8f9e66129574c62ec7060742733898d26ad9 100644
--- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
@@ -639,8 +639,8 @@ &tlmm {
 			  "", "", "MCU_BOOT0", "CYPD_SWCLK", "",
 			  "", "", "FORCE_USB_BOOT", "", "",
 			  "", "", "JMEDIA_SOC_CC0_SDA", "JMEDIA_SOC_CC0_SCL", "JMEDIA_SOC_CC1_SDA",
-			  "JMEDIA_SOC_CC1_SCL", "", "", "MCU_PG12", "",
-			  "FLAT0_P17_GPIO", "", "JMEDIA_SOC_CAM_MCLK0", "JMEDIA_SOC_CAM_MCLK1", "MCU_PG9",
+			  "JMEDIA_SOC_CC1_SCL", "", "", "MCU_PG12", "FLAT0_P17_GPIO",
+			  "", "", "JMEDIA_SOC_CAM_MCLK0", "JMEDIA_SOC_CAM_MCLK1", "MCU_PG9",
 			  "MCU_PA13_SWDIO", "MCU_PA14_SWCLK", "", "JMISC_SOC_GPIO_0", "JMISC_SOC_GPIO_1",
 			  "FLAT1_P17_GPIO", "", "JHAT_P32_PWM0", "MCU_NRST", "USER_BUTTON",
 			  "JHAT_P31_GPIO", "JHAT_P33_GPIO",  "FLAT2_P17_GPIO", "JHAT_P07_GPCLK0", "JHAT_P36_UART_CTS",

-- 
2.34.1

