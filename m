Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876277;
	b=dPdhCsDSN8mWg+Evp2TgRNT6DUMg9BTOTONYMMwXxPDQvvHSIwwLHkf2thafLXogH0HW
	 ywoBW37TmS/pydajuZl675cOEA9eL++whOZymowY2avMxjjkWe1eTBQ0/xrnuWx6HOqtI
	 881wDFU9AieX6AmNQbXFT6K4RbczGaqOBY2is+iifiqk6xVQPWPlJmeHBsohfVVhzd/xK
	 bFxXH7gXMbUBoQDnNOsKJNg7/4w9nthn/zBhxMvtERnjBzn7vm7xBvJ6SxKWytX/7g1Y7
	 iAI62PGQN6MrFCbrZtZvMCJzVZtJYqvbHpqk5AbT+1HGbsEIOaZG7GBTw5plNXOYomQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876277;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VMbdgGkZQrF88mQxXteKiFGCnv6iHWOYAhVHV4qekpM=;
	b=ERfFuVrLBtLe7kDRlXEJ8XX1BfvzXzvDc71mPLSgXKFJ1ANKPqMcFhrvIoWeVtppeaqJ
	 NlQ43yGls5KMXtxah+BYOQF4Ukei3BTFW+526gOYN1/q5RMDQr9w7404yzEjg9UTZBiXV
	 ZD0qzYG2tZD1Y/krPr70ZyJsXy+Tle4rFhuHErmRac5ZpciCCeefswYbJFCjJCM8nhBPH
	 RxJ1GR/k1ZXpOzc8DQpFAqhj+cL8mvxQ0k0eSUfIlPzLVYtonkT4P2WnlHx0trq3kG23C
	 CyW65cTR9RvlKFiYLNsZ20PElT/aUoChmY1VqnjEYAltcZmGGJohUPVfL2et+g4mwVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LvSQBGbv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h5AeHsvY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F00606A66E
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 18:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8F00606A66E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LvSQBGbv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h5AeHsvY
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQf5t3455573
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 18:04:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VMbdgGkZQrF88mQxXteKiFGCnv6iHWOYAhVHV4qekpM=; b=LvSQBGbvTLnhtXU0
	ptXAHBd4gGFqlNyAnu+UA0tMCWq0kDSpuaa1k8x7S7Q0VpL6j+7zuyfCIDgNsMG3
	Z7zxej2/38oHkkp0d54ple3PKhaE1JzrOOQkL1lvLv81MHBOwBvHcxSQ1miq4skN
	1PvkdM94iBZdN6/i6YnFCCTjUxoCgB9+NW1Gl1Wu6N91NuXYhAy0y4TOhNOHYACZ
	kTwdzSWT2Si78yHdjVX7WpBRq6ZUhqWSUxRj6dyYB5v9H7NYbATZjWCaJHApqVLK
	pUy5t4LyTmhFfeCZRpfem1o4wcwwnX5v8rCjbptdtNWwhxhXVC6UvMJvbWqBICDY
	QIJ6og==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jtbue-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 18:04:36 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0a5868265so330955ad.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797876276; x=1798481076; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VMbdgGkZQrF88mQxXteKiFGCnv6iHWOYAhVHV4qekpM=;
        b=h5AeHsvYhYDBCkJ061cHawnbbHQjvcXLpU6RFo8n2VM8rO1HG1mevf9/TH5amIBOZN
         WIgeR6alECrIqwdoUm9dLVRVJ3oqTQFoBnt9XaZdPYHsS48mRoRje91adtdIgckQymRY
         cvsZbIzbqOTfQLie+AjeFT6arFBF8CPafC/FkNsE5uyIJTOIfrQf8u/jPbYKTCx/Gf4W
         Tmgv4Inx5oAzFwWOZrJ19We3fPVLnDdTaG8ICoqNJfK8FgYro5CnBd98BqwCQgf7jZPH
         0a1DWifluUk0AtrxnvPSTwo16k0zGIIUobAblGQgaNcrM0+xyWnPQ0Ziccapg53QdGPa
         yMmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876276; x=1798481076;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VMbdgGkZQrF88mQxXteKiFGCnv6iHWOYAhVHV4qekpM=;
        b=a0a8279VuPnz7iZo/YBEPQDPIXFCuz0NsXjYZ44W7hPvO834eNCBK3XaURmY2SwgAR
         QtS0XD6Ie7i0yNQINQo+W6TtP/cgTF5ZMjNd/q9W70uuLttB5R6W5z1REw7bKQ2HVZLu
         lR+yi4LeNy11WmWkGnP1mKYsGPCy1vjTzAbd2jDTQ3nRmvSXVE/9ZcGfC3tgjKg/TbC1
         iklGXHKFRXUz7PyfKkNwTijrRFD2DGM3FtCk4GES5PKRMewDDcFWvhWwjTcn3uKpx2Bc
         FROwnrieonAbqJ7o9A5+SGVP9bYkGC0Foe3yUPNf4M4r/YCApRpl5cm9PKQ3PhEWCK9y
         BoMQ==
X-Forwarded-Encrypted: i=1; AL+hErHmpsM/soceElgy0d7jBr6jMtjQr3zFi29J8QFBEYe2nsSFtdsYNhL7zbCpXDdhTjXAZ8u1jjgCYqTS@vger.kernel.org
X-Gm-Message-State: AB4q+uGPVrfvfAsmt0wRpurMFOUAvsJMMsrtczJly2SEczF0B8B2/83F
	bjDM5lPqhzM75sSAMqwX611pNXs1i8t2n9BG3Qxh8YKMzUB6JQSLXtzc9h2xxPkzDt6Y9an39Be
	EkTw4ByO7BSCBMDZ1aEO+r+kr6/14qF5rm4sI0ynuCeUlEbN6jbIAzA6VBc3DQyA1
X-Gm-Gg: AZFdTZfbIuHe7HEW/0dB5HboESg2khvzUArZxM9bCF3EbqMCdCCiSbApcZX/RKKHYBp
	pE7bIbindasCtOLMPSJterlLPUF6pAGy2zfAZ9Xsj63f3/UxJkCvGE03Cw2t3CMr64CGFut6gSK
	xIT1BHw+Rx007TClIeZdm2kg0d+aNAT1WEUZI9c3uNfYYRMkcC379I2GFiUCkJStRFkFxgASeAB
	4UqIiPDIurULASJEJ6+KdY1cF4GC3oASihVN6mTFb2D5WrKSUVjQd+lRwekkJNtEhVqehRIwQjA
	oaHN60TayrEQP7v/ALWfyZoZIxT4cOL9bvViTQsNIGA9FgXMTUL1RFckq6yNeWi2/qwT/2bne6g
	KycYilvcSP0pk9GOFf9sbjNmXwz/1KDrDZ1Sxh+jmw6XJhZeExOP4GYdBuQ8uOSb6TEZQoxHiJf
	0JwQEhi6dh
X-Received: by 2002:a17:902:cecb:b0:2f7:41d6:798f with SMTP id d9443c01a7336-2f741d67a2fmr25176835ad.10.1797876275625;
        Mon, 21 Dec 2026 10:04:35 -0800 (PST)
X-Received: by 2002:a17:902:cecb:b0:2f7:41d6:798f with SMTP id d9443c01a7336-2f741d67a2fmr25176565ad.10.1797876275143;
        Mon, 21 Dec 2026 10:04:35 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm50245655ad.21.2026.12.21.10.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:04:34 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 23:34:13 +0530
Subject: [PATCH v2 3/4] arm64: dts: qcom: shikra: Add PWM controller node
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
Message-Id: <20261221-pwm_qcom_shikra-v2-3-128cf98b2ad6@oss.qualcomm.com>
References: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
In-Reply-To: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-GUID: RiLa5mOvV8vt-Gu3uuqlBSTv1y8I9DeS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX5e/FnjrPrp0B
 VK59kjSEBAogTBIVuS3UAGhyypqP2BEvLV7onLbcCXDWyO/OQPU4ELSXuYBedutpagDtuwb2gHC
 Zn7tbG64KfUxsy+0t7UUThwR/GyHmMA=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b296a34 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=NBgptWoPGZhDPHLgi5UA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: RiLa5mOvV8vt-Gu3uuqlBSTv1y8I9DeS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfXyDlelhPaDe26
 JaNfGfi6Ma0RjGBxvEZN9evHWepIilGY4PRtYAGwNp5wxtujZ1AOLfWtq8sZthu6rkoxPkDjIEA
 ZCtugKnKg/KjapuaOxiT2UCHpSduvvdEzo2716VPFgLHYW9ZN4lU+mWb4YWyNfUNZGqkzbAThO1
 WSI7Bfy80URIqUTB/L96fbri9oafl+1lvCRwosYW2n+yJ5OcEg1H+Z7Ijw6b/A2B6ERQO9FXyhR
 stQ7ogc80mhHVwWJwbV/919fB0wdnFUQvYZmLPlhhyaYE/pJo3Ch3YlUoT+5huSIbJ2k0SJzCQ1
 dcdd5CGXneGLG14HlE5etIWJPqDfKrWuZIUmOi9Zw+TBcaRbGgQyo5hNbmJV3B3QFDRBzve6dpH
 h01zAmR7auu87yDcv6m+NNh1iIL7op2Vpn4p0izHgW4VXR29r5USWma0h8Z01ZXIk9/0JDrvgGp
 hxtf81jOc0+xxDBALsQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210041

Add the Shikra PWM controller node with a single MMIO range covering
the shared control registers and all ten channels. Specify the AHB
and core clocks and request a 9.6 MHz core clock rate.

Leave the node disabled by default so boards can enable it as needed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db1756982328b33a54e43de339377536954f..272c4149f55293b13a4b1f9c5cd8d64846620990 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -1306,6 +1306,18 @@ sram@4690000 {
 			reg = <0x0 0x04690000 0x0 0x14000>;
 		};
 
+		pwm: pwm@4700000 {
+			compatible = "qcom,shikra-pwm";
+			reg = <0x0 0x04700000 0x0 0xa01c>;
+			clocks = <&gcc GCC_PDM_AHB_CLK>, <&gcc GCC_PWM0_XO512_CLK>;
+			clock-names = "ahb", "core";
+			assigned-clocks = <&gcc GCC_PWM0_XO512_CLK>;
+			assigned-clock-rates = <9600000>;
+			#pwm-cells = <3>;
+
+			status = "disabled";
+		};
+
 		sdhc_1: mmc@4744000 {
 			compatible = "qcom,shikra-sdhci", "qcom,sdhci-msm-v5";
 

-- 
2.34.1

