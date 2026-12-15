Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341673;
	b=Zm38aeHA48gazaIkI6I9mAToBcNAtDE+uclayO84aJXeqQQYv3VP3Teq0u13WvQqC4lC
	 B01t7Jtee3HpNurjfTy1GNnHo73bLDQ90ScuVk0YYohcUOcEwXyLi92ot59YSSkMhlWMf
	 c9N1BOf4kPXIu+VbWPQXSKMSeSqSqqyfQCVdMurdwibYoGd4zhhRgxsDMWWeTXMnbP421
	 bG3IDTBPB9vZZIwmEHdYtV4bRKgeNp881uh3QOPkJTyf0ENwmDaVDWibdGVB63qAUMA2Y
	 mI/isMYlLIvA6yOFf5kWHamq8s15EwgtcDPc+k91e0MLf0AHoAYGNE3GbYB7138eb3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341673;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T6lSdyq76hgh6SK2jKsn6ZfmrmlnYkuQRNvRv0xfxSg=;
	b=fADL/gUC+Hd665cPnMWS8k+QEewYBjK/P0ri2qFIPsypZNEofLYVNX6FrbeRGi+q6jdG
	 cVl6uRRO0OsmjPL0L1PnL7T89kX+NW147ZgjHIUnH36qXDkIdeEyPRnYLdadUAvSSQ8FF
	 nzc0jxUkegMmi5Mzb0iSGJcstoE6npsQEJPDvllkpXANobTsg5Ql232WB4HJqHsgQ5Rd8
	 Wey77UgHho+cNzcjjOzsvwDQ0bTkwOzJrQetmlVWPn6Ey2ekggpA19PM9ALmzNuwgaE67
	 y/uH5sJWdBU91Jnihb2AhRbpjuNN3K4Q/ecyyL6kxTN8i64mQr5yNK/dYlskiGTGRNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ZVSv/+w7";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GkUOH01i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C22606A327
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59C22606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZVSv/+w7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GkUOH01i
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Hwe2603122
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:34:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T6lSdyq76hgh6SK2jKsn6ZfmrmlnYkuQRNvRv0xfxSg=; b=ZVSv/+w7amWNDz/Z
	UngRKWI3DjPpOXrQZ5La+AS74gJNzAEHMe4Vn3v0leZACctW0X40Uiluoc5IEOuz
	Y95I2E58ozcJkc/kbdP8fyE0lFKdhFrPG5/4d/wjdiccHRTTouVKzUJoJImRHr5E
	UzKgIIQJMFOXo4Sh2kq4TZMoT/7J6S3XMexxt4LC6XECel46RYC1zpXDvdwJNn2u
	dYJgFGVgRuhd55AZgWMBHonlA8LQpL3p52ypQ/ptSql3gTMMyL8ff1taUBgp5vwf
	DWtsvuMummxhGYdFxRoNzeGfBeyL8kVKWOka3Dzwj/W4oWG7G1UHLbVw74yZtGFO
	s9JMhQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1sk2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:34:31 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b930598cf0so1275545b3a.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341670; x=1797946470; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T6lSdyq76hgh6SK2jKsn6ZfmrmlnYkuQRNvRv0xfxSg=;
        b=GkUOH01itgaLzOMqcJB0hkUYYqgCSDnELRGTOtAtWvNKxSpfVc1RLTSnXtdcoOSpRF
         Db4Mf1OsqFMu2/OoQomKbEA15mUsYBL83xkRFX7bQzpXHqzlvkSFirS6bVeX4qIiT5Bx
         VZL7viEl8F2Yaa8k1R+vhz+Gxsv5OaQd8QttrNdH5PKDk+pwB5oRR/HwIk99W0jaRMNR
         vU5IZ0JPgNYinEvj7UAo0uNxbzdvqYZo2rZ5g7r2BudOEvSD4Q/FeUtFNDMf+h13Vn3m
         06LapoZCT81XcE9SbO0cW1luyeXczv/3Q5UGXD1bmaKnj6HWNFtvIyHpWRHQ82S3nBJc
         P0HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341670; x=1797946470;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T6lSdyq76hgh6SK2jKsn6ZfmrmlnYkuQRNvRv0xfxSg=;
        b=ualt/bej3z75q3BdFXb7jSqX142e8M92aWnVVQXmTC5Fwo0nrcRl0P32SJ0GZ5UAIK
         KHEZuAi4GYZM8uBjSnia099622fztkKm5xb0kHZVPThhhF8ZtZMICnEbT7oYdAhCHQp5
         W5P/7FmOjqj6xpk5KA3TPsyLcSX+IirN2PwgAGJxLu/4W0y4MuMQPoL6qGYCD3zUGyr4
         2RcMU3lIsMcpTcbyOL86SWt8iddMeHVC2ATXuLNdpOVuhO7ANd9upGFYwifI9rcZnjAG
         PdC1J9SL1qq7ahZ8uTCMTF2L3xy9W9fPVun3vYI2Vmc9ZBia8GKlTDvMkk3KpvZDY1Em
         TlpA==
X-Forwarded-Encrypted: i=1; AL+hErEL1aNe02q/D0xnlTrvmFDThSQWbWMTKelE24VNT+0YUBPBwt49J+SVFtFeY1eObnBdvdFfPAPWi884@vger.kernel.org
X-Gm-Message-State: AB4q+uEqHgcqQ5nOfEs9hGHJzXs7kAvRdYbqypDMpLUBp2H4l1diDrIO
	Tg2XFSIVUg/llnJbChQQWDuQRpKCSI2kXw4B4IUrP28hJRxG8A4x66GUNl+f5pHShitbZvMWlFw
	GyYOTyBDJPvbyAYJ4N1oyJgDFtyYAUSNuRoJbl91x4KDL1A0OkZzk38DiZifWsTru
X-Gm-Gg: AZFdTZdR/MgH8VwxxbWni0m01zgoc+WH0QnaUKldF+aG6D3SixcgiZl5UJmFG3t82Ol
	6HfoGNn4h2F+eoVxq0fF8cMIMc8UxVKIOTvPCO3QD8510WjfsAfJlpawbEeHjt026JFlhbdU7fb
	pi3h4EJTEI0fqjPlbQtX0D6aEwet9gW9GOPiyWpw4lZtYTe1StDX7wz20rVt8gqaq5sIELAHVwW
	vXeS7WS9kFMlwkqcWyyHMJTouPEh6j1L3D6/2iCX6+QZLn5oFfpBDqHW7L5J8smKZ5tYIGhZ+ft
	0idbIm51csOVcYM43syrYcvBwVoiWlfX987ZwYElCyLWrgyFr3d9kFJQNPYvrwB/izI7zszNTMX
	Rq9c4/QsEuyWAsp00qnyAd89598WIKkWLHioCZ2cwH8owk9FYrS8uT3lYhx2Yy6fztzv+eqsaDA
	==
X-Received: by 2002:a05:6a00:4091:b0:8e9:7071:9cc5 with SMTP id d2e1a72fcca58-8e9e90470demr7401632b3a.18.1797341670240;
        Tue, 15 Dec 2026 05:34:30 -0800 (PST)
X-Received: by 2002:a05:6a00:4091:b0:8e9:7071:9cc5 with SMTP id d2e1a72fcca58-8e9e90470demr7401606b3a.18.1797341669699;
        Tue, 15 Dec 2026 05:34:29 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:29 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:38 +0530
Subject: [PATCH v2 13/17] arm64: dts: qcom: hawi: Add GPU cooling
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-hawi-gpu-v2-13-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=7405;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=JpB2WnARktJ3siWLiTv3F+F0SMalVzvKWUG7WP5wK3M=;
 b=n0ZA/TbGrVjzY80spTlb/rgjWjxE2OaeLbR/xHX4ZoBpU1hY8jfIPP5lBL1hq6WfMaUHCeQ7k
 RQWIZy1HnTqAB3ygdIEdilhd+lggB2iweiVbMf4E3pHnGr17yQ66bQh
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX2hImXiLGQ8Xg
 FS1Emr8IUmy/YYAsrB+yOr/lextY4HaJ0tev0NTVHqAitEq5QG6P9mkDMvWDK6q5yssTQYgjZjO
 257DTglAj12XXt6FxPimeIwGK1h/RX8=
X-Proofpoint-GUID: 0BDQq4K18BerFrHEwuF8roIVCiUPrY0z
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2141e7 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=FGf9z4Ax-beoPfFoyYcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXz8rDpyoNTAqE
 Lk3gdMGjt+nD7AKo5E09FG+tMzqq9hode7a0NGcsE3wqoJnUR/DoJVUaissrmpq30V6ZpIzznBd
 jEQMmtgJbxRHWGMK2OIaki0x29dscyPT6/zpJWFSB8HkmivrBpwR1146ouXgH02RKa6EQNcYm7o
 X21jGrgRn7KC1vZFHvha/HNiurDSsin2hlUoLqPHyDWWDEGDgrSQnn+snsZTkfjkzJdTM//e+8T
 C8OBdXgO0xo80v5jdvstriMwFHFYbXQLyv+uRQTrqBF/mv0OTEkiwywVqjVxEJVaO22TPfZEvul
 FmWG6zrwYepI8VriFDJ2nyrdzZXL4x28xabGH/ahh1vSYPHPBCLpqxBF7ImZ9nJ3F1JdvsxxGsL
 pcxlatdll9DfCES+DZx2oJRnSIHYDOFn+HiQjkF/ppgEQxyMwbs07NbjYyKcpIUuCbp/FXlzFrm
 h0Tpk6qCEoBtzAPjO0w==
X-Proofpoint-ORIG-GUID: 0BDQq4K18BerFrHEwuF8roIVCiUPrY0z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

From: Haritha S K <haritha.k@oss.qualcomm.com>

Unlike the CPU, the GPU does not throttle its speed
automatically when it reaches high temperatures.

Set up GPU cooling by throttling the GPU speed
when reaching 105°C.

Introduce a passive polling delay to ensure more than one "passive"
thermal point is considered when throttling the GPU thermal zones.

Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 166 +++++++++++++++++++++++++++++++++++++
 1 file changed, 166 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 91d68be453e1..08450bc718d2 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -21,6 +21,7 @@
 #include <dt-bindings/power/qcom,rpmhpd.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
 #include <dt-bindings/soc/qcom,rpmh-rsc.h>
+#include <dt-bindings/thermal/thermal.h>
 
 #include "hawi-ipcc.h"
 
@@ -6480,9 +6481,17 @@ ddr-critical {
 		};
 
 		gpu-0-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 0>;
 
 			trips {
+				gpu_0_0_alert0: gpu-0-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6495,12 +6504,27 @@ gpu-0-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-0-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 1>;
 
 			trips {
+				gpu_0_1_alert0: gpu-0-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6513,12 +6537,27 @@ gpu-0-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-0-2-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 2>;
 
 			trips {
+				gpu_0_2_alert0: gpu-0-2-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6531,12 +6570,27 @@ gpu-0-2-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_2_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-1-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 3>;
 
 			trips {
+				gpu_1_0_alert0: gpu-1-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6549,12 +6603,27 @@ gpu-1-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_1_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-1-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 4>;
 
 			trips {
+				gpu_1_1_alert0: gpu-1-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6567,12 +6636,27 @@ gpu-1-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_1_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-1-2-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 5>;
 
 			trips {
+				gpu_1_2_alert0: gpu-1-2-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6585,12 +6669,27 @@ gpu-1-2-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_1_2_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-2-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 6>;
 
 			trips {
+				gpu_2_0_alert0: gpu-2-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6603,12 +6702,27 @@ gpu-2-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_2_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-2-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 7>;
 
 			trips {
+				gpu_2_1_alert0: gpu-2-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6621,12 +6735,27 @@ gpu-2-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_2_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-2-2-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 8>;
 
 			trips {
+				gpu_2_2_alert0: gpu-2-2-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6639,12 +6768,27 @@ gpu-2-2-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_2_2_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 9>;
 
 			trips {
+				gpuss_0_alert0: gpuss-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6657,12 +6801,27 @@ gpuss-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 10>;
 
 			trips {
+				gpuss_1_alert0: gpuss-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6675,6 +6834,13 @@ gpuss-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		mdmss-0-thermal {

-- 
2.55.0

