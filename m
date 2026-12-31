Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676252;
	b=Lz8l477+5SOmP3y6VhtcLg0mF5wf2uJZR3vaX74k6QEr9cdYxe3bMmUeD2g9lFyt3RSO
	 61CrTFUGsbAl5u1GJDvN1Lk1jJfLnJgcbs9XwGK8W5XUI7iy9vb5Mb6/2VmpzStt01VD+
	 sZGrY/6Jm3c13qkwTXJs3oJNWQsS/rRSMG21uxiKrusGb0d38d/CsVZvdtoJZ1TBmzZB2
	 P2WgX9QffSk3ntesz1yP+itcgInF2aL0XE5WjDB2jBRxnbKjynqcKTksD2n7TAfywVb5T
	 hsIY+b7O56w0T6aFJoNJVfm8FZcHc6ViJD5NFweEEG2CuvfpHDhFuW/x9o9NbcSxr0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676252;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I16O0rUqwmZv12iGq98ZF0qebpRMAbf/dmJdX1r/NSY=;
	b=cGV/Sh5ury7PoL8OAi5J4Qk21p4lPWp955+OgNd10k9WWOgO3aJbbqyQijtq6Ob6tkiI
	 gS5OAOTdw/GzXc79dgG83T3woqBqZJAMHL5PotptTUx3NN9RrGPb/gBjlOPuGY6vIbYbd
	 GDNaCBcggZtscSp96xxcxC7ZXCItFzg9ebbRp2SVSzGP3xzwtH5/2e+DnyDwfYdluP6e7
	 Au/bdL3xvlflOlzcDLvYLjJt66oYleXQlR6qVNtfXw+eXg0wKBzg4rMyoex8V/lsHPetD
	 M5r9Ot8cfhnCPAxBckawEwdTCKxDR6dR/o17i6Xulk9XQX0QMDTj4OmZVt7KxVTfQqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUHLOruO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BjB9ZY06;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF80606A693
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAF80606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUHLOruO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BjB9ZY06
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIuUPh743198
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:17:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I16O0rUqwmZv12iGq98ZF0qebpRMAbf/dmJdX1r/NSY=; b=DUHLOruOH0bsHrEr
	hGENzc8zGdb47HkG4Np+/pChFKdNJEn0qOeQ2P34pbyO/00aEER7i2H4FP0XDtEP
	VhDIUGaVo/Cz4B3ocRWyYVqbCE5gl49S/Khrjmi3Br6r0nSLFq1W7f37u/MNQ7M/
	y3irTSKyYpj3XOlc7Yce6iNvzVOdoU0JNIBDCeeDk2ZjGVZaE2F4LrRufj8su/vc
	RpDGMBAS7SRDsEL4RwPUQCtWLkdykt94RSEoWv3FD7NzOSmSopZ7WodMyTd9hIqX
	daoNjIJ+JVKQUFvKhE8z4/5EZWoAChmxou8gUwjsTGMiyYledGXjXNVOt1d6E8qE
	8rjBcA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevvagu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:17:31 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso6057841a91.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798676250; x=1799281050; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I16O0rUqwmZv12iGq98ZF0qebpRMAbf/dmJdX1r/NSY=;
        b=BjB9ZY06QmKHcwiMbEkpTGleCNK8HT3LGazDMGeX57EG9Nuz81zIEIAscUm3ntTEOe
         wki+FVauSFSrNMsrUAuOsF9E3Dm6wyASYKTNvsHzK4tB7kij+UU/qAiJoVDRwnjBhfX9
         RCGWM/Tg8BAESzDOEUedMdrMJWSPiWZN+rsONsWgFOG6cXC08TWdttQRfHqzvOL6MH0G
         rPJWaI/qQk/+EfzM5FTuG3QbOVL7//xcVfkUQT3eXrzjIE0PA330ea4+FWkCFuuRLHJY
         VVbUb/vwWYTM79dnmFGSbXgrZ96tnETwiaoqyoZDVByPUyReRGOlzP7AXJg85ZaEBRnf
         0p4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798676250; x=1799281050;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I16O0rUqwmZv12iGq98ZF0qebpRMAbf/dmJdX1r/NSY=;
        b=o+1XTZuXmfM3a+HyMCSQI6UdMA1KiuEkCMKWg+YPu+Gy9iosLDawONptjgCQgWN23m
         0Dh/UyjNSYpbWm3Sqmzh+q4MPO7Y/CwmrXU36qKnteG8Bx7aMpIX5Mn7XlCioTVKvQGz
         bhHwZRUzqCEnB1eB3ztv5Q/Bo1WMERGdPxNVKIv8KzZV+GK3PQnLUUbsaOobq+s7Pq5K
         mKQ4UYjxIH86aHjsv1oIbYorrg4sQy1b25K8dG6UkGPyzhDWd/EKvpMLvaDqQJYiGpg8
         kd6OiTX6ZeobZVrSGJ+yDdTqjIqi/gLEBiPjD6zmFR2zHa0qpt1hQxvPnqcWTIglVY1D
         p9Mg==
X-Forwarded-Encrypted: i=1; AL+hErHITLq8uYzmktGABZqkq6AEFecyfawkULd9mbvZwgyUikfhMt1IMT06CYffCkkNrvTxbZ5SPJxD+uGa@vger.kernel.org
X-Gm-Message-State: AB4q+uE3a4/in7YawNEOhKXDFUDL25wvyMZLEK+KkXD6PiXQsoiqiYTQ
	/ABSKYgZX3C7wiJEwwAnblSOuxoBhn/owF2+hG/9Fqwbf2WwpjCtf4VkA52OmxcPFAWN2VbA0Tt
	476l8x4cdGIkFaO04XEr+fz5nOTMe0eF+5rcDxtXPsa/ErDE5BqYa1qaoMD/5NXFZ
X-Gm-Gg: AZFdTZdy2uKy27BovxJOJLRJDGt+k11DG3Ya8SzU+2TYSHUp5vN3DOoogr+PymqQJRz
	h0En2HJc8O7JbRkF9EC2aJMcnBy3mlE0W9CWrd36qEZshdOPFNnHyGAB96naCgI0PDaO9gnBW/Y
	GokSUyQxuBW6BIoEzTF2rQej55Vq8zWqHUVwCNFCrG+fbLwVesUHHNDwXJ94Sprv1HVzYC2xrhF
	tU+Y2XKXRuxIvrtUn47GQtMiH3xi40iyWFeKqy1hWnV4hjYXFG9fx5Y8ct32allvqGDikLcgmwP
	iW/Dq8zeoU/vPD4HFGS5OwIrPSp/gourPvo6EWl9tS6mziS2kXkRU4MgUatAzyHeZQ6uBsAEyXC
	1G/5LVfqE/0fzha/cgzWhvWjUyrewVVsv1EUSLHnbnW62MC+3BjCQ42+0u9A30xT2bb3asHPH/q
	vT60ZLtgZr
X-Received: by 2002:a17:90a:e7d0:b0:3b9:b93b:93cc with SMTP id 98e67ed59e1d1-3bbbb7bf457mr21795015a91.32.1798676250083;
        Wed, 30 Dec 2026 16:17:30 -0800 (PST)
X-Received: by 2002:a17:90a:e7d0:b0:3b9:b93b:93cc with SMTP id 98e67ed59e1d1-3bbbb7bf457mr21794981a91.32.1798676249515;
        Wed, 30 Dec 2026 16:17:29 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4bff3d33esm975318a12.25.2026.12.30.16.17.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:17:29 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 05:47:00 +0530
Subject: [PATCH v3 2/3] arm64: dts: qcom: nord: Add GPU cooling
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
Message-Id: <20261231-nord-gpu1-v3-2-85d21872d466@oss.qualcomm.com>
References: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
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
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Aastha Pandey <aastha.pandey@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798676227; l=10660;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=B1dfK4gCKZddSTL8I+olLNCWdRo6eqcn/Hw6y9cJYi4=;
 b=NHlcLyjIoHk/lsPxfpeD7XKinHbZj4w5FAVVv0/xkDEQpFqWG9DuxL9Ti3tRZMk8+77odMCGy
 mDmirN9gMk4B4aOjOzjERNZ7DJxhnM9crg6yo4w52YNrgi+GRd/8goe
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAwMCBTYWx0ZWRfXwe0vyAGuqBsy
 fF6L28UM71iE8rzQBHyNP6sUEl82bkN98TYsIfQnYwQ3FoZ8TKP/Rfb+uo29sxKgUQG54KufO9P
 qN+sG7GrT5v47CflZJ+ABODhJl/A25M=
X-Proofpoint-ORIG-GUID: Y-g47LIy3vq4TXeZlvL_9EjqGuBRhNeI
X-Proofpoint-GUID: Y-g47LIy3vq4TXeZlvL_9EjqGuBRhNeI
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b359f1b cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=yCG-QwAGxuN6-aCC_u4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAwMCBTYWx0ZWRfX7ygR8dwR5VQS
 1xAhMrMYYeV2H23HiXojosOwhzAS1wquv9W7VvWQ/81X8V9ZLFbQ3/+vPxc0S5XNzz3PWdNdRSQ
 6L/WgCu1f/39YcT/F5CrEq+FJzKsDjJmSNw0K1O0s/Hpx8QCDlqIjCwH8jXqnoOSqYwoj9TljBH
 LCHKR45+SG9rPh2qCEOUYqLjOhqnn+QlqL5iL3F0viCXuTsn6NWv1uG6tBPRFomrg9G3N3TD41L
 TYgmVjIaD9BJPNlFT1chzD66RPyd4VHkYkzQsgTtPEFSO9N2/Vf1v/FZY2EDoQoTi3rxbSmXNFX
 7WtvNeciJN8dGmkeP2ghs/UZJwVqTU9TGXRVzIadwS6IUQwUZa0n68MqlYf5XPCtaHtNnx+tYvK
 rfExqT66Dv6iq+5EGXQwp+lmh5WswGzlrCx20D+dfDucCHlsj80aIILhG08IBrWiLM9S4WrDWrY
 jw6D/eUCHQrNB5CF6FQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310000

From: Aastha Pandey <aastha.pandey@oss.qualcomm.com>

Unlike the CPU, the GPU does not throttle its speed automatically when
it reaches high temperatures.

Set up GPU cooling on Nord by throttling the Adreno 753 GPU when it
reaches 105°C. Label the passive trip points of the GPU thermal zones,
map them to the GPU as a cooling device, and add a passive polling
delay so the thermal framework can monitor the zones while throttling.

The thermal zones and the GPU node are both described in nord.dtsi, so
do it there. On the GearVM variant the GPU node stays disabled, no
cooling device gets registered for it, and the maps are simply left
unbound.

Signed-off-by: Aastha Pandey <aastha.pandey@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 177 ++++++++++++++++++++++++++++++-------
 1 file changed, 145 insertions(+), 32 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ccbdf4c4381a..ca5cc3d61a6e 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -8,6 +8,7 @@
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/mailbox/qcom-ipcc.h>
 #include <dt-bindings/soc/qcom,gpr.h>
+#include <dt-bindings/thermal/thermal.h>
 
 #include "nord-ipcc.h"
 
@@ -5680,12 +5681,12 @@ trip-point1 {
 		};
 
 		gpuss-0-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens6 1>;
 
 			trips {
-				trip-point0 {
+				gpuss0_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -5697,15 +5698,22 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss0_alert0>;
+					cooling-device = <&gpu_0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-1-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens6 2>;
 
 			trips {
-				trip-point0 {
+				gpuss1_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -5717,15 +5725,22 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss1_alert0>;
+					cooling-device = <&gpu_0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-2-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens6 3>;
 
 			trips {
-				trip-point0 {
+				gpuss2_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -5737,15 +5752,22 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss2_alert0>;
+					cooling-device = <&gpu_0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-0-0-0-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens6 4>;
 
 			trips {
-				trip-point0 {
+				gpu_0_0_0_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -5757,6 +5779,13 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_0_0_alert0>;
+					cooling-device = <&gpu_0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-1-0-thermal {
@@ -5900,12 +5929,12 @@ trip-point1 {
 		};
 
 		gpuss-0-1-1-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens6 12>;
 
 			trips {
-				trip-point0 {
+				gpuss_0_1_1_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -5917,15 +5946,22 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_0_1_1_alert0>;
+					cooling-device = <&gpu_0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-1-1-1-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens6 13>;
 
 			trips {
-				trip-point0 {
+				gpuss_1_1_1_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -5937,15 +5973,22 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_1_1_1_alert0>;
+					cooling-device = <&gpu_0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-2-1-1-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens6 14>;
 
 			trips {
-				trip-point0 {
+				gpuss_2_1_1_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -5957,15 +6000,22 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_2_1_1_alert0>;
+					cooling-device = <&gpu_0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-0-1-1-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens6 15>;
 
 			trips {
-				trip-point0 {
+				gpu_0_1_1_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -5977,6 +6027,13 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_1_1_alert0>;
+					cooling-device = <&gpu_0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		amux-7-thermal {
@@ -6000,12 +6057,12 @@ trip-point1 {
 		};
 
 		gpuss-0-1-0-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens7 1>;
 
 			trips {
-				trip-point0 {
+				gpuss_0_1_0_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -6017,15 +6074,22 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_0_1_0_alert0>;
+					cooling-device = <&gpu_0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-1-1-0-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens7 2>;
 
 			trips {
-				trip-point0 {
+				gpuss_1_1_0_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -6037,15 +6101,22 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_1_1_0_alert0>;
+					cooling-device = <&gpu_0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-2-1-0-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens7 3>;
 
 			trips {
-				trip-point0 {
+				gpuss_2_1_0_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -6057,15 +6128,22 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_2_1_0_alert0>;
+					cooling-device = <&gpu_0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-0-1-0-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens7 4>;
 
 			trips {
-				trip-point0 {
+				gpu_0_1_0_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -6077,6 +6155,13 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_1_0_alert0>;
+					cooling-device = <&gpu_0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-1-2-thermal {
@@ -6220,12 +6305,12 @@ trip-point1 {
 		};
 
 		gpuss-0-1-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens7 12>;
 
 			trips {
-				trip-point0 {
+				gpuss_0_1_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -6237,15 +6322,22 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_0_1_alert0>;
+					cooling-device = <&gpu_0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-1-0-1-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens7 13>;
 
 			trips {
-				trip-point0 {
+				gpuss_1_0_1_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -6257,15 +6349,22 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_1_0_1_alert0>;
+					cooling-device = <&gpu_0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-2-0-1-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens7 14>;
 
 			trips {
-				trip-point0 {
+				gpuss_2_0_1_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -6277,15 +6376,22 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_2_0_1_alert0>;
+					cooling-device = <&gpu_0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-0-0-1-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens7 15>;
 
 			trips {
-				trip-point0 {
+				gpu_0_0_1_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -6297,6 +6403,13 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_0_1_alert0>;
+					cooling-device = <&gpu_0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 	};
 };

-- 
2.55.0

