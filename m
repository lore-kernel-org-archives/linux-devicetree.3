Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693059;
	b=Y7usm6YHEZRqPxnF0fgpnPcleqOTSJbhIdDtBywNnOOk5qC34lg9MAiCDK8v7XFfAr1i
	 UJCh+xxUkWMrFZyjo5CgkRavjRBn+TNc+HlbR3X0fngtFKi5mE8zg+80DDw/LLx1FBkwO
	 IB5rTaoj2rAcxZlIMv0hFaq/8KBdYpuiBxRsLRK4c9Q7wiN1r98zCdz7UTYvmjpcw+KnB
	 fTq3Bhem7Ia9KfJZass+p5AzqvPtawb56lG4fPRzUdRkA6Fq+ZFLLEOiUoGKYX+M8H2/m
	 I9GHK//hWQ5VTS5kerhYbZ3OQZEWWGY17uv6CWzNrs/c38fCmL+FOF3rVkJVPKUlzYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693059;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5tlqIP/s5ig7O4CdvlkGlHTcILy/t/SQJktTdSGD6nc=;
	b=GM8iE7ScUbgkTovZr1rp6LHh+63hcZsLsICi/6ezAzijvRKKpl+92fTWj7icU1StwwfD
	 ZiMrk9+SKcD1KMbLXrndNB91/pW9DpHMYhSYUO2sbhvgqd6hhGyoP1Rh0GbhAJQs2bjwH
	 iS3r0EAKcxXGM3dXEa6G15XzrYxC9fjLLbc6+xeRrSBrYjwktkyt2V5aKGw0VcQcEBwcV
	 k9cOmGYBFnkxqWMbEWkV2e101nien5fNqwg0of1zQ5Jy5d2xsuq3iC9SCuE1herC7O35e
	 V0nmlCyAVYBf5NTjkTiiFzZ/uwlRx6kyTV14SIQaSJ7SNJOtevareIdMk97HohdhcUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZO07J9K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FZYEl3nh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F594606A683
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F594606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZO07J9K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FZYEl3nh
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26LDx629582
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:57:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5tlqIP/s5ig7O4CdvlkGlHTcILy/t/SQJktTdSGD6nc=; b=cZO07J9Koxg6AWpD
	dZtZ02953R2FI1wLGr/bjOBFpm0VRKT4+aLv+uZQvyaL07NoLVj1HdQ05EBcqIqn
	t3/pF/xaPoeGT9tJX3hxU3Mr8BzZnVV72zYHicBTzgsFOfTEVcnZAGjiRR4K6daY
	YmQKyO+HBXSF/S43PG/uNcD4px1bF4UmmleHBPO378RseAbpnzTsiSurdH2LGSsP
	jJaCbtl+VbsU5DQf+mWi80RCSrWaal9K3x62+jexX8g9gzAujujTfT6IUScCOpy6
	U04nCOg/5YdIvlRZZlD+lVnmdhnumVKtUYsmZ3NJlRJQE+WkrJ/jKuOc78BzGeY5
	RGHJxw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m39upp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:57:37 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc7656575bso4183494a91.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 20:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798693056; x=1799297856; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5tlqIP/s5ig7O4CdvlkGlHTcILy/t/SQJktTdSGD6nc=;
        b=FZYEl3nhQgH+2KeH+MsM9B9lC+KHmQ7dYrF6kUAJppd31coc0EGfUtMeuQRxV2fzy5
         OwQvWQbBYfXOcdu1PrU0HJ34/k7iP+Pexh60Uui6p6qlbO1M2EB9ImjR2k5tlvIahYHN
         myr9m0AAV29SHODMMqq5cDLy0vzpC330gxEaOXq9/zmklw8nBGT8fH+7wzAqnHDK7c3L
         SBUymGQi0gks6FsCtiWYh3f8luhBg9yy4TYpng2VG4KZ3I8Bi9O8w4JXjf4zRMx1y06O
         ZVdjvuOxqulZbPn3lA4WZEcgl/dSyyCYDtJtTJiDGl+oi/0LfdYjVzyJIQs2EefdZL6S
         s9+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693056; x=1799297856;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5tlqIP/s5ig7O4CdvlkGlHTcILy/t/SQJktTdSGD6nc=;
        b=jJUD8lMZ/DGa5ldgZP/oFlX63ToLO8TFdPFGAL9Dn1dTPcNDPy6yx2kIRGSBDYOLqP
         nDi46J3sejiRlxm5z2WDR1lVxu5RQ4UfHA+VXcy5okCDbCPN8rS/kdsDsKXAMS0LG5S9
         s2uw3R2IS8LlMteLgnYRojb95rZ2hGH/kIw3Ru/LGR/EK33RtA/noNACy7qa1/k+MOh/
         Hp2dMp48UVhHnmIr3xpl0/9oGXJeFATaW8lwlV8PRE5wvhP/MQblSfV6vljqIbA9HLpt
         NuVBBpDXymcrf8PX95e+pu2+HXT8DvnfdSBwFknyYtiZQdfl3H7KaIn7ozy86XWYu7vB
         XvMA==
X-Forwarded-Encrypted: i=1; AL+hErG8MNeIK2mpezl4DcrxZvHSd95dfCWaDniRS9YMzmuqufFn0ktBDu5hs6tAFlGwYapveqWsRFETw8yh@vger.kernel.org
X-Gm-Message-State: AB4q+uFuVf+Ab/EJNMOFuxhHNjlTxGZ6bsDh7x+ZgWruGdK0NF5dJDet
	T2jjw4Tq+S8qnffhf/A+LnmOw53uPwFFhKnZ3rGY4I8/b4XHMTvOCCOEElluttI0yfhjk3JXqNs
	hGCC1L4k7GQT3kid7t5DvnQxOuAk1W4M8utI5EpBDnW8+osOlUBj85P96X+oZR+RW
X-Gm-Gg: AZFdTZenkAZdcLhZJZ61x44CmA2I0x+bTtrGxgNJckEY5WIU3go/wxb3c0FHJiETy0D
	RfY0kPEOtxu378S1OYV770JcosRvt/F7vmT4Q3YgF1NcwbyafqGIoxByZDclUxib2GqPe/0la3W
	AFddW7o7d/sB0nYNeEF3u3kHokKdlTTTL81gbvuLE2LUXbqBupuJVzSQj9yKH7KbtzFgsowauzq
	pc0iKm8L045PTaCuKkdDUIO7pZdwpxqy0EwP4gRl0c5y5eN6bq5TKDuQfE3XXhlgJWID+mPJwSU
	cCBYp9DRhAhD6sV2jvZ9IBJK799tWNbM9eF7NwVr+HXgk7Gt8kn8XUk1ikWO19LNX/mWmMLduyV
	+plf9+Q89VqJeVrCj32C4bG6fr7xy1iUlXm+a4LILlEMiuMiUqVgQ0w+dRvWFwfxcO+c+CpnlRt
	APOXl/IY0N
X-Received: by 2002:a17:90b:4d83:b0:3b9:4b13:8714 with SMTP id 98e67ed59e1d1-3bbbb7b44c3mr20910966a91.37.1798693056544;
        Wed, 30 Dec 2026 20:57:36 -0800 (PST)
X-Received: by 2002:a17:90b:4d83:b0:3b9:4b13:8714 with SMTP id 98e67ed59e1d1-3bbbb7b44c3mr20910939a91.37.1798693056043;
        Wed, 30 Dec 2026 20:57:36 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:57:35 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:30 +0530
Subject: [PATCH 08/10] arm64: dts: qcom: nord: Add Adreno a735 GPU cooling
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
Message-Id: <20261231-nord-gpu-2-v1-8-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=3158;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=U54Rw8QLU5ggJCjxqM7YXJU+1Cd9YPG77fAAIBP79w4=;
 b=4qSVCf89y09/69k+MHLPdvDSPbDaO2RLaLFjsWvWYjpoYpVCGOjSP2zPTgM7oXoeloyqhxgWa
 lZQljmQ/0prDViD42uLyOquOcKg9kFGMdPFJear+pCw52Y2gxr44LUp
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b35e0c1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=CQQ9BW9CTK_Pc6cmB8cA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX6SeX9njIE9NF
 2bWVrP9sJzSxTWxNPLd1mWLG8ZhL7ZIv50l8bUdv0JZ2pCVMzqH86WdxNc8ZIjmwNJJLZMHfk9k
 owzVSQPiSt3h/Rdg/Y1OeuMl5F7J5QY=
X-Proofpoint-ORIG-GUID: 7aJ3VYky6s9Ko9jrKEsK2qOIyeU0c1T4
X-Proofpoint-GUID: 7aJ3VYky6s9Ko9jrKEsK2qOIyeU0c1T4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX376zaz3J4Bfo
 GTDjLo/vE/QKkwH2CDL0LxZEkB7lyiQx9/RfjKpFQCQg6Scw4BaC3UJZStagUi38zYsir5v/dzE
 iHniztQigYKLsofWu5N+1n3mT+iTDTQaWsbAkLfP0rotiSNq8jT7/toaLVqCLoinquNIR9BorVh
 Rpkv4FQuHX+o07t7wJp9i35yXd5v17X9JcZySkzoql9HIyeie/bxYXgo9hYJBOOqfQvQQvEswx1
 lYfGbMPn55+HQBdz+JZs4VbdbhPAV9DgDZwyX+DvjssjdHkPMMLDc2hDI2a3SXRpzPaMSRcR3+G
 1A0OsiD2nk5sSn60GT7LXCczBtnZeRELnspR+R6yz+A7UVHiKmeYCuO5uElSzPwpIJDUpxF5EGN
 n1U6P83TvMsVEG1APZwar1jRSQJGqHjNxbf3uhJEGpC7WhOSmp+a/sqMdBW0ymAQKURZSI4rOLB
 IevClLZCB2hHhEyFxog==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310019

From: Haritha S K <haritha.k@oss.qualcomm.com>

Unlike the CPU, the GPU does not throttle its speed automatically when
it reaches high temperatures. Set up cooling for the Adreno 735 by
throttling it when it reaches 105°C.

Introduce a passive polling delay to ensure more than one "passive"
thermal point is considered when throttling the GPU thermal zones.

Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 44 +++++++++++++++++++++++++++++++-------
 1 file changed, 36 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index 4f3b18f78fdc..0693a781fecd 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -5832,12 +5832,12 @@ map0 {
 		};
 
 		gpuss-1-0-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens6 5>;
 
 			trips {
-				trip-point0 {
+				gpuss_1_0_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -5849,15 +5849,22 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_1_0_alert0>;
+					cooling-device = <&gpu_1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-1-1-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens6 6>;
 
 			trips {
-				trip-point0 {
+				gpuss_1_1_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -5869,6 +5876,13 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_1_1_alert0>;
+					cooling-device = <&gpu_1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		cv-0-thermal {
@@ -6208,12 +6222,12 @@ map0 {
 		};
 
 		gpuss-1-2-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens7 5>;
 
 			trips {
-				trip-point0 {
+				gpuss_1_2_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -6225,15 +6239,22 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_1_2_alert0>;
+					cooling-device = <&gpu_1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-1-0-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens7 6>;
 
 			trips {
-				trip-point0 {
+				gpu_1_0_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -6245,6 +6266,13 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_1_0_alert0>;
+					cooling-device = <&gpu_1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		cv-1-thermal {

-- 
2.55.0

