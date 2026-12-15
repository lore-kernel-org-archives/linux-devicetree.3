Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354922;
	b=fwQSkSFwFOOIK+GO/ZKwZxjkoL0hjZL1w7XXcdqw960Al6shB8/fCm/WMdYmXzbnKRst
	 boT50R/lISilktCgmMo12mOMoThm/qpmg0edkcoCbnxDGQUk+xLyk3kA5cwOEqaeHmIfa
	 E+cwxcVXEw4KbybCNY3zO/HTzImvcFnPyWEENbbtrpRjfzaYr549by3Z+pzlYs9X4qjLG
	 Iv72Mc2lJy6kmNJRO5dGdG9mTlIoPWe06ja6MUulQHS4yziIJceOUHTkJYV02XMJS4R6f
	 4jZexopgyhKsuQY3Gj6RAKG/BUFJ/e4RzKSIXpMo/WQSzgCh2+g+ariqmpTTADO4Lww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354922;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aIdLoDKPtfajQL7bSQG5GNwOLlr/AhfefwOucpF5Xos=;
	b=RqeUAHaO3v3ceikpGbzPyfk1uOSX0WfpQZj+uAK/OhkQpow9RSrE1r9W2QSZ0d34KcOf
	 /WM7dkVi46BL9dPELRmmq9WPapyIGIZcAL4xl/pcCQOTIxhcpqdtvOt6AzE2IlyMF+MAu
	 3PzON4ktooG/k1hYJlC+oJIRpuNKk2Y9H+1O8KWDjqnX52PfZ3ttphXsvMGdn6dmxT46N
	 ha8kgqNfczCWZ1/wEI+LWU7FziAshVKdvZ0w0FmTnHP3DEofrOkzUL7wiEV4jiwDpwlMC
	 9bc/qpb/I5CVeOkLab2vT0SOVJaSKTDCiTRmi+014RGB40AHA9+3olkJL506FOkS/Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WPl2CExS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R7QD57mr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 599E4606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 599E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WPl2CExS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R7QD57mr
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGxhtD3730809
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aIdLoDKPtfajQL7bSQG5GNwOLlr/AhfefwOucpF5Xos=; b=WPl2CExS3IuCS1AZ
	ZmhdUNeJMAmftJjUmp80ds0P/RqpZBvgzfpjRXHfJUpOe0z0xOftliPwpKVOezbH
	LEBa4KoWLgm3b0/SwVG/uF+aRdR5dE/p17kvmUzLaSVAcmCrLYR2riqA4OmbPJxf
	R0RI7kD5OftmNX+Az2Tq1D7zU9u1df26OrW1xqRHg04Yuhlhq759q9oE3hE1K3UV
	Kj5C+5yF9jnThLGKKTzjGLZPs0zS0qEnlc+OrbMsiwFWm0CIDYbULLiggkhyB41d
	Z0trLBuRBqY3Xq3MYzzTh8q+tWifoXMeKPiuMcUKoOdxN2+bzVWrqt/J4TBnPDE0
	gEFeTA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e2j0h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:21 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ea8213ca4so9781051cf.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354920; x=1797959720; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIdLoDKPtfajQL7bSQG5GNwOLlr/AhfefwOucpF5Xos=;
        b=R7QD57mrmUJw9o6ODjK0wJXmNDbmEO2VixKX/Boik23MBPgAV8nrD0wjo9jZePX1lN
         U8Bqs/Tq+69nruNskschVTT2WkrDilnSvu/m0oAq2NI/Cxh9RWPJ9sF/Wdgz38KmVYmy
         0lPdvAW1AEqsnKK/EfrlrvARziyYzdSWCRT1L8si4suoevPqZw+uMO8Myd2k8JvsZXDk
         +YRFZ3/Pn6fbIbb7LJOK5EpdsNFnMgmy6JQEoGlMHF8QD04abFfbVw8EoV1coTJt13Dj
         s/rub0iRZzo2tkBSZb9tq+d22p7+6i+CzNniDvEB9ux89pz2fw+1GR/3GjQxB/ay9Bzx
         v+IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354920; x=1797959720;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aIdLoDKPtfajQL7bSQG5GNwOLlr/AhfefwOucpF5Xos=;
        b=p85kXin7AMe+pjk2boc5XQ+fRnwYShrUoxkZ7xtATf0PhI5iP4JRFimVSYYQEnR/c6
         063mxNXrdWNHQZGMKzkKWTSsGyinMqhZzHCXXDyDbVc0CukAUQYyPpCdPHA4ibVjZv2w
         cChUMyupqq/Y0lDDS/VvckTRroI7Pw0Q5OWqCFOu3FMlerjMGlb0vZjeNolhmr0BkR9U
         pGxrkYr0mhstWQxv7JYQCMHuAD9oNNKbGmFcPXFVPnVyF7qBaY8KQAr8vricmMbJHPjz
         oKUh6Waik0oQTEl+iFQsp4/dMXfFYBAQbDeuPlSw9EtxAvdGnLjwCQBiEUVU0jgUWm2H
         pogg==
X-Forwarded-Encrypted: i=1; AL+hErGrSEOgiOh/CQ1OMOMXXVN8qoK6JbmyMjFnctm3eatkmqCD/nNyQ1Aqn+79ITZwzo0qmqUKgmit+tlV@vger.kernel.org
X-Gm-Message-State: AB4q+uGm7Ae9i8CGy2p3hEZomPi24v1TUWj5myTmUbsEpZ55nabUyGRI
	qs/+HQCq1zF4ViW8evaN/OPD7qZoJRAzo3AnFoLq0W1Scw/vo2IZfrvjB37mOM99KH5GVioeLFh
	eYhguI1QTwyMta3tnLJQcdVxfcFYQYJPXhlVYVBU8buFARpBc7wGLhKtuulDUBk6G
X-Gm-Gg: AZFdTZc7yAhIO4r2QjYEo8STbLtyYKteTLerh4TSuryP030xUmi0vORTkiqSUExtyNE
	EazTwn2gA47A1nVhqJ7SW9fwpnhiRiApNIo4IDiXBFVtUMEKzLNtbq75HXoFWSO9dgGXdKVd7PH
	dZPRSokcTPV8ZI6sl3T3mu/JLGIKnwATGrr3beTbLclHo0Owox2nK0gphuH39cue7ueCc/I9PZ2
	A77qbybEMonW7VRNxtQByQFchEmdA1RBVMSGbK/e6wluu/7djVT4E8zTpqjJtVhBUzdTH3K4iLb
	ozAE32GPz9klfaZ08IOOMH1t35APNC774V7t31xsmjS0K7l86tvEInC7ISFOUzCBGahOZqBYxSh
	yhP7QSNmYWRLwCGBAK64igemg6F6M03z71/6tfM0d8aK3LcS/UkI9ZNSaXvBfzgwwomAnpkuy8H
	/QBzZsMO5zEezx1dqUv+yXMIR1cxrnGUL45fE+32bujUaY21LhOgv9NJpJlSkUu/SAoPJfe0W6
X-Received: by 2002:ac8:5708:0:b0:560:2144:8d6d with SMTP id d75a77b69052e-5603dd31adcmr38091cf.75.1797354920453;
        Tue, 15 Dec 2026 09:15:20 -0800 (PST)
X-Received: by 2002:ac8:5708:0:b0:560:2144:8d6d with SMTP id d75a77b69052e-5603dd31adcmr37421cf.75.1797354919889;
        Tue, 15 Dec 2026 09:15:19 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:17 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:52 +0200
Subject: [PATCH v2 14/14] ARM: dts: qcom: apq8074-dragonboard: enable the
 USB3 host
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
Message-Id: <20261215-msm8974-usb3-v2-14-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3000;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=CFiaR5pRZ6CwwZig1L7so30gQO2/KerozmlNkRhMVmc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWJlQIhP6tcNY59lXroK+biosiIQq4qU92LQ
 6t4oSbymBeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1iQAKCRCLPIo+Aiko
 1UGWB/9UlpHpwfjb8S+S6zhQVDeJ15YugODywLAAmfnR1Voq21QpADg5LjylXDVKLQDgAOXaEAK
 AgSR4CUTQCbxymIAcZ2ntK2qDGK0csgnpOcmhq1H0+GirnPW5UlnWKCMEUv+0Eqr1MMRTnQqClj
 K2ng+vXhsfeZxTRLdv4X9rZzQ4FYsXo2HCT+GKLLG3ejbc2wGDockLek61LgR6klYp05U9qciYJ
 kASowU3kpqh8wtQNy+Xly9cFvqaqBtEZ8OZp5d23iIsB4Z5G6f2QXbIOJi2PQ+nac02XXmNUe6I
 2Xy8lLfvOL3cdrVjJs1XEqZldb1Gu5erRWppBhv3CTPZ2upA
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX7oapWZFMTxe+
 SysamewjeeYCf34hCgzudO7XVgEylpsdKt2mfeP5/0qPpf262hu0jwP1QyKASLJESMmadADVkNa
 YbekCW1bqdd433bLtzwB6yA7ejBsFRY=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b2175a9 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=Qmj58Mw3lRqonrIqtZoA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: weyC3HF4OTxLGItKgyfbC0Eu3Cx0xgA8
X-Proofpoint-GUID: weyC3HF4OTxLGItKgyfbC0Eu3Cx0xgA8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX3naUy5t9YCYF
 cWVNhsGySSCZLYx94BjKSaAs/BCeH3cJo/Vpiep66rYfWtugQBHx2rMBxhPCE94MyyvWWWJjQyA
 9SoZgctZ1Ai5rw2Ve4G6HZeS0b6jKz6ZELqXtkBtl4qZ2DbS0v6WMH7KuTlN7ilSjUcN/AUw074
 bQ2kp22M29UVMQY7K8ck6nLdiEmrPd45f77T1t9KWmCFrFeTWf1JD2M11Z58Iw2dvpxFiwLnUPA
 C419BaTkjJ+iJ0HkDSQcZ1ZG4yeQrMRVOKrCDLQzYva9v7SCfgfMyg4a/jvEH1pxmtrDSzUGbbE
 MXUVqb4T5aYb10UetZclGSbf5lfFhjD4DMGFr01VPiFxbTFkgs9eBjKU7ysguFgFHWquq3twpYt
 GgZt1Jbm0Cz4uOubvfAXuPPcgvx/cvLQE6uRbIaq8FcdMIwo600JXXu+2uOxn4q0NjCFqlvNdXh
 DwJsxjRM3yiVzx/d2Hg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068

The USB3 port of the dragonboard drives the onboard TUSB8040A hub with
the AX88179 GbE controller and the PL2775 USB-SATA bridge behind it,
but the controller is disabled and nothing describes the devices, so
their reset lines float and their supplies are unmanaged.

Enable the DWC3 controller in host mode together with both of its
PHYs, and describe the onboard chain as device nodes under the
controller: the TUSB8040A hub pair (with the EEPROM-programmed
0451:8041/0451:8043 IDs this board reports), the AX88179 on the DN2
port and the PL2775 on the DN0 port, each with its PM8941 reset GPIO,
all powered from the always-on 3.3V carrier board rail, modeled as a
fixed regulator.

The SuperSpeed PHY is required even for the hub's USB 2.0 half to
respond: with the SS PHY left uninitialized the hub connects but never
answers enumeration at any speed.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 61 ++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
index d3ae6c6a6f83..083fd8fa0aea 100644
--- a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
+++ b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
@@ -50,6 +50,15 @@ mpss_region: mpss@ac00000 {
 		};
 	};
 
+	pwr_c_3p3: regulator-pwr-c-3p3 {
+		compatible = "regulator-fixed";
+		regulator-name = "pwr_c_3p3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
 	vreg_boost: vreg-boost {
 		compatible = "regulator-fixed";
 
@@ -477,3 +486,55 @@ &usb_hs2_phy {
 	extcon = <&smbb>;
 	qcom,init-seq = /bits/ 8 <0x1 0x63>;
 };
+
+&usb3 {
+	dr_mode = "host";
+
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	status = "okay";
+
+	/* TI TUSB8040A four port hub */
+	hub_2_0: hub@1 {
+		compatible = "usb451,8043";
+		reg = <1>;
+		peer-hub = <&hub_3_0>;
+		reset-gpios = <&pm8941_gpios 6 GPIO_ACTIVE_LOW>;
+		vdd-supply = <&pwr_c_3p3>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		/* Prolific PL2775 USB-SATA bridge on the DN0 port */
+		device@1 {
+			compatible = "usb67b,2775";
+			reg = <1>;
+			reset-gpios = <&pm8941_gpios 10 GPIO_ACTIVE_LOW>;
+			vdd-supply = <&pwr_c_3p3>;
+		};
+
+		/* ASIX AX88179 USB-GbE controller on the DN2 port */
+		ethernet@3 {
+			compatible = "usbb95,1790";
+			reg = <3>;
+			reset-gpios = <&pm8941_gpios 9 GPIO_ACTIVE_LOW>;
+			vdd-supply = <&pwr_c_3p3>;
+		};
+	};
+
+	hub_3_0: hub@2 {
+		compatible = "usb451,8041";
+		reg = <2>;
+		peer-hub = <&hub_2_0>;
+		reset-gpios = <&pm8941_gpios 6 GPIO_ACTIVE_LOW>;
+		vdd-supply = <&pwr_c_3p3>;
+	};
+};
+
+&usb3_hs_phy {
+	status = "okay";
+};
+
+&usb3_ss_phy {
+	status = "okay";
+};

-- 
2.47.3

