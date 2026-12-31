Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693021;
	b=vUXM/AxAaxS3urxZK+33N7on8QzVWEqLjGf0WAcsEDnQP0UR30hJK01Fm9OHHmJvt+nL
	 3C5aFfEB2z8w3x9VysO2eVvo7bjdY02Y36rn0PiOv7NU3g4f1QbpcMG1F4bd1r53zrOVe
	 Rqm1wBhJNhMC5BwKZmowZpLDZ4XY/RaxcBZymEpGRZackeYnvknYiJ/LglbKL0mS6ypIA
	 AYRvCuljQSlK4c8KY9ctByYLLSmBJbNMix69OIFetCMR37tBzberPALgrIlIaG3qPU1nS
	 8GqODUB8BjO3/wL2etNJerQ13bhJ2nq2DocgZPlOOB9OrOuPp3JfxclrqiaeiaYzUyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693021;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pXnSyGNWNb6dj7vfkdB9V0pVOWaNXcNUxmkHFl4c4j8=;
	b=W+kYoLi4Y5Lfko+CnM+lgdHwv7CVfwTojb+HvLNCBTDIpT5dYb91OACP41JhrHfSJF4+
	 f07Bt0exuFy3w9QdSQamtmMCKvhPCWHMqXI8p7ORS4v0Ai8RhDBj45Y1BNFYVCkxrkQiX
	 aMTqjQmOXk++TopKt5jOTxx0dWligTm64bVqpkABmB3APFNIJ048jfCyOg5r/C1t9PDOa
	 Si8m+NZNe3N/8/eL/WFSbCk5rBZrCOGA7iLoiwvnzwaj7K6zsgOnVwMTxY+WdiQvjBHZR
	 zARkSq6GFiFQmmA3MtvDVUP4b3bUpEoBsvEw3j2vhd216iXlw2Ygw3VfYTLlNpTPmqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QkwRD0bR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JPD9TZ2k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74484606A684
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74484606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QkwRD0bR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JPD9TZ2k
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26Y1v808837
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:57:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pXnSyGNWNb6dj7vfkdB9V0pVOWaNXcNUxmkHFl4c4j8=; b=QkwRD0bR/nLjFEyy
	y1RX72htr14IbN5i88+tn/+nGBRwfZFB2MrZ+WPF0uLI+nsl1zyTCfCf/GZl47n2
	ZapkwgGhi26D5T2Bf3ZdevMHfMK48tOZrefU2FgzYoO4Tp7JLC3ZRAu2asZjI8u8
	mPcnDPzeLAN3APMUOSGrbgCGUuTGep7+Sxo+2yGMqRCQvPbv4tXNXzvsVhXf2GwN
	WY7hCCd6FyRbo/90JCbVsVfm0lEm3T0wJA4PRGi3foorLcGeONBHEYE/M6/9bAPi
	l/vNoD912QIOJVWyLbW9xuzBXPlFGU/zDK5MBKNrzqqtMhZYjhO7HUAwwoLklcF2
	mU3zYw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfggrd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:57:00 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f2ea96a96bso989431b3a.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 20:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798693020; x=1799297820; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pXnSyGNWNb6dj7vfkdB9V0pVOWaNXcNUxmkHFl4c4j8=;
        b=JPD9TZ2ktjQ69ljIgExLR79ITABlc2uPzeDgIhAZfuc4vZ+e/3U2YAizJNGcPn8kDb
         5lB19SA4JL0le7KgfxDjstUjZXicE19D4ZQ3hZ+gL18bLvItiyvzc7R/+3+PXKjyb8yT
         zi3NEJ6959jr4xoAJGs0yDBL/495VAUH6tnjGBK/YXxRB9RE4GGnGeCTNq4SFa31KL9F
         bc9hruSnWRXZyX/Astb9deyYP8AEgdfeRadJe0vMwJXDxLUCu8uieSvL2/RqkuetZbNs
         GKOSslKi209JvHDUGXQoMbt9AFNBRdcUFHMLsqNar3RbbUTXZ7sW3SE/na+9stnJPy+H
         /UPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693020; x=1799297820;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pXnSyGNWNb6dj7vfkdB9V0pVOWaNXcNUxmkHFl4c4j8=;
        b=csylnuktgS+VZB1/CH89d8EDy+T0U5dw0zMJozKEtg5ndWCe75NcTnJaJM644eox6d
         mqH1/LdJ07x+hzlwcb1Y5ksVh31WwxJIqVbvO6aEGaxPGcOhZ0MRvC29GqzyYYzlmSEJ
         VxoK9HuDOHFxyX9uJgSr32XTewIaKuNQK0x9pjayqYbbNWkf86pCEbNEEuAD7SEQfBHr
         WmqG3N+hmarUTXdMI8FRmFbcCH+mVH7feuiDYpfrWqsxCRDRaRSbcnqvkT9IPM44eH/x
         qV1TMFEuw5/OBy3exrnBZWYLJwou3qW6xGmo6UNYzHtkQFRwVv7X2kn+ncB6l2YQ8EB/
         cJIw==
X-Forwarded-Encrypted: i=1; AL+hErHq2taHYb3xaHh4sX5UmL83FL8FJerGpguqAWWXcuVzeNkqnPlmEMPSNNu8HHZjtHSwiiKrEAbp09Rn@vger.kernel.org
X-Gm-Message-State: AB4q+uHxRqjVDgqtNBj+4iIO3TUMd8WeS+JgC9BNqIH95LHD5KMdU5l4
	NsRuGC5YOHqt6skN1j4RN0rXiiBjn/o8agmEAxFGGmfCkzXZFGr5yorTeC8wO2h8Km0pjNivhFv
	qjwzkxObo2lA7S0usu3cbS6HNQbC7qjddrMQ6eZLZCPMIZFJsw24bXdKfIpWlqymQ
X-Gm-Gg: AZFdTZcvLkOlkNvRCE8MRWalm4wnOWB/fWdavRbl7tKvMj5rMlQUAeBV1yh8NlSscSJ
	ieGCGwYgfOa/VouTxydlji2sXi15dOpNk9oNDmcA1dNXbqLj0rS2nagu5bRR6LPetDGBaDBfCIa
	zoIjw5B5sk2BoMFIvjnkmRZi01lzOVHN0I/I+ELIHMLkqVCIfzIwuqdtIZSUQqGHE8eIWe3v3kP
	u2NjIQdk+qbzD6JX57aIkO/YQwmqt66AToSoCm8qujMZicWQjfMHhU3NXRR3cREhawROb6Ctll9
	Mnx4n1YSX/B8xzQivFSDegVr3Nve0maeGYKGITt1RP+aWipJGebvr9osL+AbMJzE3AoHD8kKWV4
	5GXAVQeqVu6v0iHtisD9BTHqHGH1Q47skds4c+JbfoaoK3JM0NrW2Ceh8JNZ4Msl8QGn+KHXcjx
	M/eoi0uvOM
X-Received: by 2002:a17:90b:3d8d:b0:3b9:59cf:170 with SMTP id 98e67ed59e1d1-3bbbb7d379bmr14658456a91.35.1798693020049;
        Wed, 30 Dec 2026 20:57:00 -0800 (PST)
X-Received: by 2002:a17:90b:3d8d:b0:3b9:59cf:170 with SMTP id 98e67ed59e1d1-3bbbb7d379bmr14658432a91.35.1798693019522;
        Wed, 30 Dec 2026 20:56:59 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.56.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:56:59 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:25 +0530
Subject: [PATCH 03/10] drm/msm/adreno: Use a different zap shader PAS ID
 for the secondary GPU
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
Message-Id: <20261231-nord-gpu-2-v1-3-e21650131973@oss.qualcomm.com>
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
        Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=4336;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=UX8efgkCZxb5ZpAOFZJnn1GbOCkbyQtG6GfIPkJklIY=;
 b=KLwNrzrudiNvRQaFGWOpnb+C4uBQ9ITIQQbnH4TV+Hx/e9ROsj/nKxPhrb8lHikexaYDiTHgK
 KRPSXj3OuSHC57a24PoRQwHD27LAtf38F3l4azs2GXbowFjo2swN8AN
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: tQrrsUsUka0aqPA8AutetgBMiu9arYf2
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b35e09c cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=ILXCstXo7TIjU5grfSAA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX36XtxnB/X59v
 rs5h6OaLFmB15dA7frvtn7T/UXNHkVigSvHycyR3skohAW8MFnEqFwXMl+bXYSBnPcgMCwytm5q
 Kp6hW7JxFPtaGrZsWtCcx6s3ab0/KFk=
X-Proofpoint-ORIG-GUID: tQrrsUsUka0aqPA8AutetgBMiu9arYf2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX9EXZVgv1TpBD
 kCT1N2sHbrZbPSBIRcV09BFcJRJprI5wO6V74LsU5yU4nn1n2W7mYBE6KY/ayRHINYiM3A6uAqi
 mKCDs+m1uMhNv0cS/12Mn2l7U8FIGZcyd7lUv3xbWu9L8e7F3/bNuuJ1b9YOX9OzJQA7pgFE4QD
 sld23diRxX/3J/LEaFe9dbgQ6PzPfY0bKlo9ae27OvjnsWEXb3bEDJ6TYoBa6IEihlEQl43tjqg
 pN3kDTHGEkeOhP/UUpwYL+hti9tOKeTQHjYwPXIUSIULptllNTRy/TjGG7DLvnHZU4+KE8m3Jwd
 qSOUujkW1caVf4kwIyX1j68hC/idZ3wNGoWt45yFrZNo318iLSV+wmLs7/dEYRlRCoWfegZoM52
 xfiA5glmx3qOhDzji46YN97Na2QRgVYjb3+UcqovuUX741tHXOBKlEP9CeFeFpvy7gO3P4rcsZ3
 KXjx+Q4zv+bA1fhLEhA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310019

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

The zap shader is always loaded with PAS ID 13. On a SoC with 2 GPUs,
the secondary GPU can use a different PAS ID.

Pick the PAS ID based on ADRENO_QUIRK_SECONDARY_GPU, and let
adreno_zap_shader_load() make that choice itself instead of every caller
passing the ID.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c   | 4 +---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c   | 4 +---
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c   | 2 --
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 8 +++++++-
 drivers/gpu/drm/msm/adreno/adreno_gpu.h | 6 +++++-
 5 files changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 05a5f787d2aa..15b5b626be2e 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -16,8 +16,6 @@
 extern bool hang_debug;
 static void a5xx_dump(struct msm_gpu *gpu);
 
-#define GPU_PAS_ID 13
-
 static void update_shadow_rptr(struct msm_gpu *gpu, struct msm_ringbuffer *ring)
 {
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
@@ -699,7 +697,7 @@ static int a5xx_zap_shader_init(struct msm_gpu *gpu)
 	if (loaded)
 		return a5xx_zap_shader_resume(gpu);
 
-	ret = adreno_zap_shader_load(gpu, GPU_PAS_ID);
+	ret = adreno_zap_shader_load(gpu);
 
 	loaded = !ret;
 	return ret;
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 6b69a754e1d9..90ec55f9508f 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -14,8 +14,6 @@
 #include <linux/pm_domain.h>
 #include <linux/soc/qcom/llcc-qcom.h>
 
-#define GPU_PAS_ID 13
-
 static u64 a6xx_gmu_get_timestamp(struct msm_gpu *gpu)
 {
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
@@ -1141,7 +1139,7 @@ int a6xx_zap_shader_init(struct msm_gpu *gpu)
 	if (a6xx_gpu->zap_loaded)
 		return 0;
 
-	ret = adreno_zap_shader_load(gpu, GPU_PAS_ID);
+	ret = adreno_zap_shader_load(gpu);
 
 	a6xx_gpu->zap_loaded = !ret;
 	return ret;
diff --git a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
index cfd72470f0b6..fab3337992c6 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
@@ -14,8 +14,6 @@
 #include <linux/pm_domain.h>
 #include <linux/soc/qcom/llcc-qcom.h>
 
-#define GPU_PAS_ID 13
-
 static void a8xx_aperture_slice_set(struct msm_gpu *gpu, u32 val)
 {
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index ffe2f2ff98fb..e754fb5c0342 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -172,14 +172,20 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 	return ret;
 }
 
-int adreno_zap_shader_load(struct msm_gpu *gpu, u32 pasid)
+int adreno_zap_shader_load(struct msm_gpu *gpu)
 {
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
+	u32 pasid;
 
 	/* Short cut if we determine the zap shader isn't available/needed */
 	if (!adreno_gpu->zap_available)
 		return -ENODEV;
 
+	if (adreno_gpu->info->quirks & ADRENO_QUIRK_SECONDARY_GPU)
+		pasid = GPU_PAS_ID_SECONDARY;
+	else
+		pasid = GPU_PAS_ID;
+
 	return zap_shader_load_mdt(gpu, adreno_gpu->info->zapfw, pasid);
 }
 
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
index 3f007eaff9cf..a83ad505ebc8 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
@@ -718,11 +718,15 @@ void adreno_check_and_reenable_stall(struct adreno_gpu *gpu);
 
 int adreno_read_speedbin(struct device *dev, u32 *speedbin);
 
+/* PAS IDs of the zap shader of the primary and the secondary GPU */
+#define GPU_PAS_ID		13
+#define GPU_PAS_ID_SECONDARY	62
+
 /*
  * For a5xx and a6xx targets load the zap shader that is used to pull the GPU
  * out of secure mode
  */
-int adreno_zap_shader_load(struct msm_gpu *gpu, u32 pasid);
+int adreno_zap_shader_load(struct msm_gpu *gpu);
 
 /* ringbuffer helpers (the parts that are adreno specific) */
 

-- 
2.55.0

