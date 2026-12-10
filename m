Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871862;
	b=uDT/SuFI9q6BvHyZS5afSzJsH//eHwJgieEJt1vmwZj35u2YNPEZ9hyEaT/yPTQqWpw9
	 ohEYbq0L9qMESSvXtDRpZ1tvnZh68xlHNlaiRO+AOlUJ8DjGoGrfv8wsGioxRW3jpWO2f
	 l9iEM4eq39RrAQOKw4DufT5OPWbV1grCBwc6x6stZg+TWjYzuoTfr93rGVgVIkknemxWs
	 r+a34Tz3nAFEJ8VgSXnCAVmWSNCGK+YYBzXDoBWdIWsQTuwd/lraftXMGDWiuXs7DathY
	 DdmKh1yYZjFiFw7QfYSl1My3gxFw07gFxZJYKoISWjVK3f7JXU4VT3gBLmJGRY3L2Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871862;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KgjeEn27b6ONNPe818MzH8cdwHA3lIoxsAHIalsa4pE=;
	b=erGSJNBoRFHLgqKqoNLZ5MiDMpEsUgTeWUADthnaT+KyAMS5Q8EqlKDvGYCp+VdSBawa
	 ywofooceyLXnHGfuh6F7RppVx6vf6vUn5ac6lRNnGvlrST+6S4uLSg2BZKitSjM5jGa5H
	 7yc/yHwFdE78kxjO3eTAmlBEBgckslo3e3714U/T8rc/xH5BLsua7t3lC/wdErP5JCGDQ
	 TDXXRWyQDOJu+8JIbQqCm7IWq4pzNAOgf2y5CNA4/zYieuCvP4W7elm5bG13KR2rFpHV9
	 jt49Wpb6/PbJGlDb1IivdcDNbKLckZnSrId8RGBkXEAJ5M1iInHiYUsObRq0C3XJULA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=galtO61C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MgGDeK7l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BD4606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BD4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=galtO61C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MgGDeK7l
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9KZnkR1114232
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:04:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KgjeEn27b6O
	NNPe818MzH8cdwHA3lIoxsAHIalsa4pE=; b=galtO61C8vLMXMgampHjtatnt7u
	WSaxwANPZ4LGxKs3U98lba52MltU2npWHxdDYH/ESksTc8YNopOdHXjHY8jVrhjT
	iX2qpM2Jjo9VZXUcER/N0kNRmLo+ozYgcVMTzjyWUP/YRhrAeLh8wezm2WHFImaw
	835vBNasHYZ371eblO2Mau1HVzav9csm5cpdxeChgYvkotTMXG4UkNWvTiIidJm+
	OUMsYsfJVm13tt7LMeumiNMKKF14H1erRvf8CmbwyKOvr/so4ofsmdWtBFpeEoqe
	X1puu0zk3IbaRo2hM+/hsKMdgOKDj0U/W5t1mqw27j2RfwAvvrZ5Pn7nYlg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mrauv8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:04:20 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b56c696405so1976702c88.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 19:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796871860; x=1797476660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KgjeEn27b6ONNPe818MzH8cdwHA3lIoxsAHIalsa4pE=;
        b=MgGDeK7loaZSvAqNn9rEqxzfhrnJlpLQ8XCdylRnKTpP1OZKbBY3ItZBuDNyaNlZau
         hsseTd/matjVEeRk2U3fnTvEjA367bUkISyDgUqdWxHQbaJzgH8IeeeNwVltT1oZjc2d
         FUscnaoIylt0N4hHzL1TQJ0pzb+rLs8soGxmDFDx3ZoelkL2htBJHoD2ZbEguEpdLmpr
         X2W98/bVFDn7Ar4z3pHy/cvgS7C/XZ/iB3na3t2eIHdpF9bQggHkxHwn2HWrYj6bgew8
         sykOjDzonbAqhtA/vo+zCnEZGwE7qBgdQgEpChk2CaddSCL+X3bjbUx/3ZWP7Re+S4zr
         JayA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871860; x=1797476660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KgjeEn27b6ONNPe818MzH8cdwHA3lIoxsAHIalsa4pE=;
        b=sInHLs17wz8OydXaonYw/hotFh029Q/Idy0JiXX8E0G7UaBuDEwvhdQvzg2xKUhEZC
         8ZArFz/UkrssAu1rIhVRwvdm84pQTeXlJteLaipDfGJxeotTQxiReVf/nlmvaGSJaSSm
         3x1oqxOnGBuuX4igmjRTM3LgNWqtcbc0zWrDbkJRyG/kzgeYsR7tYx4GcqPWUwfDLjiV
         Km1/E8/AMLvb2ocVJtBTDIjKo2VDTgMJsxFb9jWM4r5dvl/NrSsO39bA9QsR657ZWLGd
         Y4QaT1Nj1T6Fe8hWOsfzzEYfur2JWbh1dSHb1pa945B27GRSegod3T6RPyRxaOFb8KF6
         XKlQ==
X-Forwarded-Encrypted: i=1; AL+hErHza5ra9QbunJ6Z1+c59xUqXxxJilZnBzyB5fJ861JWW0VqKsouv9ctGPnBLLMsaLFSIlleMcQb6ebZ@vger.kernel.org
X-Gm-Message-State: APuU4Z/yh/Z3mRRmrTVs9bgatK1KZZ1LVBaJVpR1/FM0u+kcuL6rcm87
	JGG7SfDp/6KACDsTyTmNsYepy4qWCVyQ5BQKzjhpDE6NQOxHXoWywfJ4udoG6/Ri+FFcxZ5iNO3
	4NrIIYXHCiEF23XBgQI2SirsVmbBI4ocX7qj9bARWepfaJgvsQwDCIoQLN5o3/kkV
X-Gm-Gg: AZFdTZfWf32oI45/7Q35HyBMKb31zYJAeUtUhPRufeoxQf7BG8PCd7TYTcNh3Gt5Eo0
	alMAEuE6AIIoCDHW9BIC1oybifaTx/ZgXvxn7gn0pLiibKDt9/iEoNNjAEZLW790N51pgHS5Uhb
	zKX5ymmzoUl3Uquer7SoPDcBBSIoVMEAncN+4EoO28OaVcw5Y0es2F+8bACvOC94CP7yostHIRE
	+jvVp6KuDkSM//eaz2pj/sHNnZXJlTLVVX4bD+QNYxUg3wH4zO4VoeQirxQtHeI+1aaoWFoQWig
	2kQRY3+xu5poOb/KfwC/He7K4rk/ETi9RyBrLr6Y78/OFnIz7DsQegt6audDiLukC/lwlUGVQ01
	wmQ+vVqLEe/3m2fJMIXVBzAjASSdclmNAXNm0k/kAoZPmMcrR1ZRCykXJ6hTj9BSsR55man9Sf9
	p+ikCAn4pFNxrIt7L7Fp6zA593Zibag/kk
X-Received: by 2002:a05:701b:2041:20b0:177:9a5b:a89 with SMTP id a92af1059eb24-1b5fe8c1378mr4424076c88.29.1796871859800;
        Wed, 09 Dec 2026 19:04:19 -0800 (PST)
X-Received: by 2002:a05:701b:2041:20b0:177:9a5b:a89 with SMTP id a92af1059eb24-1b5fe8c1378mr4424058c88.29.1796871859243;
        Wed, 09 Dec 2026 19:04:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm28560747eec.3.2026.12.09.19.04.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:04:19 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 1/2] soc: qcom: socinfo: Correct SoC ID for Nord SA8797P
Date: Thu, 10 Dec 2026 11:03:57 +0800
Message-ID: <20261210030358.754233-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210030358.754233-1-shengchao.guo@oss.qualcomm.com>
References: <20261210030358.754233-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: UHqLzMzvMfodFanvB9m7VBOPn_k5puIG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfX/7fIv8VWIXLV
 bOBvQp7siYLvWwhy5f9rq1P+vBDZ5YfkIf5b2Omw8J2BN3vrgUo5p+vS3F5JcHuabPaSA3N1t+H
 oTNksu0WSi3QuJ7EGCyGyq1yQUl2Cp4=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b1a16b4 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=7hvOKoLgy14yJmyOurQA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-GUID: UHqLzMzvMfodFanvB9m7VBOPn_k5puIG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfX+GEv5ySvN84C
 v4mS+ig2hx0E5r/QHPOEYENf34A59egKEvDwusPbLG2raRfkGzVzNDqZ5qIDvwR+dHaG6OrqNjC
 8YK9nJLEAsoH/6cyKu4Gy+2lT4F1+5usTzyyLMuQ4s0xWEa5A3WVc+tp9GKtijE7FllZrZYe+yL
 8ycGknqdIQvAydk5ohm6v8RlnJZLVqgP/9GebKTUPs8f7DFU1hbp1jEc1eqr+5bVEmtjQ0sOVbq
 dPQkaVTKnViH3QzvhYx9CI0o5VDA6yYUzcdaecjXy1mWO1uoFsn/PZ3tF/3eoZ5Q1PgFa1CNIdc
 eFfFvPwUwjFdsR4zS8NEurSQai97njnB60Q6kgn9nWg72AfzBBw3UBPh/FS81WaBoO+uIde5YLw
 RkM6kkPO3lwrCH3czcDLzWKb49jZpNk/IV644PD+bDCRDukcE5y2la32rSX8FykJBYdThxTCQi/
 R1x2otamea4B9CkXrdg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100011

SoC ID 690 was added as SA8797P, but per Qualcomm chip info that ID
belongs to the QAM8797P/QAM8397P Snapdragon Ride module SKUs of the
Nord (NordAU) SoC. SA8797P itself is the default chip info variant of
the family with ID 648. As a result, boards with these modules report
a misleading "SA8797P" as machine in /sys/devices/soc0.

Correct QCOM_ID_SA8797P to 648 and add QCOM_ID_QAM8797P for 690. As
ID 690 is shared by both QAM8797P and QAM8397P, name it "QAM8x97P" to
cover both.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/soc/qcom/socinfo.c       | 3 ++-
 include/linux/soc/qcom/socinfo.h | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 1b18f3d7c061..37e6964639cf 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -553,6 +553,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(SM7635) },
 	{ qcom_board_id(SM6650) },
 	{ qcom_board_id(SM6650P) },
+	{ qcom_board_id(SA8797P) },
 	{ qcom_board_id(IPQ5321) },
 	{ qcom_board_id(IPQ5424) },
 	{ qcom_board_id(QCM6690) },
@@ -565,7 +566,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(QCS8275) },
 	{ qcom_board_id(QCS9075) },
 	{ qcom_board_id(QCS615) },
-	{ qcom_board_id(SA8797P) },
+	{ qcom_board_id_named(QAM8797P, "QAM8x97P") },
 	{ qcom_board_id(SM8975) },
 	{ qcom_board_id(CQ7790M) },
 	{ qcom_board_id(CQ7790S) },
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index 1241a26008b6..764eac66c74a 100644
--- a/include/linux/soc/qcom/socinfo.h
+++ b/include/linux/soc/qcom/socinfo.h
@@ -170,6 +170,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_SM7635			636
 #define QCOM_ID_SM6650			640
 #define QCOM_ID_SM6650P			641
+#define QCOM_ID_SA8797P			648
 #define QCOM_ID_IPQ5321			650
 #define QCOM_ID_IPQ5424			651
 #define QCOM_ID_QCM6690			657
@@ -182,7 +183,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_QCS8275			675
 #define QCOM_ID_QCS9075			676
 #define QCOM_ID_QCS615			680
-#define QCOM_ID_SA8797P			690
+#define QCOM_ID_QAM8797P		690
 #define QCOM_ID_SM8975			707
 #define QCOM_ID_CQ7790M			731
 #define QCOM_ID_CQ7790S			732
-- 
2.43.0

