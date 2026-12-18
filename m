Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635150;
	b=gRh33ydeMZH4NvvdKBZNsm041PAei8xt22eZ6kygSdaN7IPGF4S3FJ29nYyr9D1Fgs64
	 r7NxPTF7UjRKJLcXyRTIKcBOXsPllY51qBntobh15hFEPU3NdZT96ifbd6bP1qOqNqAyH
	 avXeU3yynu+LdSnH6bObBBmG87yx5/E1TL20PvvVx2YCzz+E9zlNw9wEXeDOQ+I00z1XA
	 VVTirsnyfUW4qJkUjuEAwB/ZJrLUVP9ZFWB9P4O4IFoDmlATZDup2V8ntOs9k3yg9RvpD
	 6I4zOANtFSt9G4E10JYK2uqIx9UktZ3yY7600ztG1iUX88Hw0Lk3slN937wtGuo9kTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635150;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=;
	b=NUIdu1GRaZ6Sxbtl/R9eWw4NNtKWozPPtYOVND30+P25C5BkoHwOpetg9dL+SNyd5vxt
	 VE1zVtpFIUdJcM1DRj2oEtiT8CoD2bJdOEvvxk27VSgn/xaLjpGYVcd+e0SiEzsXvA0fm
	 qWcEimjWY1/5xGtSSINJsr0cjJYFvcWrTtbc4xl3hQAZBNpZE+y91KXhAEiOvcgl+yBCD
	 Ru9QY8o8NLCcy24g83Db5bEgeGK9vKun0levugtiL3ebA6yWLZnVBLFBMK/2tPinuiEVg
	 Bn0ykPcu6xmRgDcYGeAeCjJg+XzZdR3WsNsuNR+a8Zay48IWA5QlO2c2Jowm0q4QhBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PvVEDudc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PfLUiPqQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37973606A33C
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37973606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PvVEDudc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PfLUiPqQ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQmNh332314
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:05:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=; b=PvVEDudcfBP41Bpt
	Zb2P+/odaWhR/F1pJf73O5WYefBmqG8DFtyZyL7uxvkIGL6CcpVfwSz65bSEc5IW
	SW8LnkeQf5AMD1RHVmyeREtauchnOBWszMa1qA1nYCLv8+jn/FwxdKNjrO0q3DSi
	qYYBdqmTdLzilSNRbtVQjJZ0QZL7z2ZuOiBO0E0AvfHB6yzEzRdEXFAMsCJwFBvk
	AK4ULT2tsazaQp+Xs301uifTwD7jeupKkTTeuA+5Oz7uvifFJm1G+5CDfOaiSkPR
	J0mrElgjzO0MeGM5hD6dUIc5bbGqbaVMVbO/ofe6aqQna2QHBFJc5stWwc4zcv1r
	pHxpxA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrft-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:05:48 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a192f244e7so1709576241.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635147; x=1798239947; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=;
        b=PfLUiPqQzK1QqqpP/wukEdaCGw5HsHZY5l8pLM/CCkiDNqRwUZPx9q+gC6N4AgHDui
         VodylKbYdtGZtqiTY1XZ3SiQCSRfVBZA3hTXnzILpyUq/2Ocg8vVRXraj4ibNrLpxL5i
         hes/GAn6To+4tetIp0RijIn7AZs58xplcHdSdjKs4bnKrnLleZE/ap1gQ3ttJBO9iXdP
         V6a7sh8gGRfo0pz0KkWu+WAneoG7Sz3XfyACX32h24nj0vyS/pnMjd2D+9YModHhWNHo
         YVZG62BRM50ghuHW+cLJPFV3X3Hjw2ycJvppv8Nn5syKU9rxADrZ6okKoKqwF8gqz7v/
         ZRgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635147; x=1798239947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=;
        b=GC9nLmIIZFazXjsw6G/OD6LnNyFU0atmBPL9qqb8YAtiJ5dDP5ghO9uIvuUDQG+lAt
         0cddwj+C6fjzIjblvPlyTPOb6HQx6eAZMeLM6hkfU0F86Hva+UzE4WNfWi123ZgwToll
         a+043waqhwRNMaGN2cwJORr+5Acs6NR1CYV4DT04eWjFnPk78wZgcbIJCgxPnP1cp9Ku
         g57XqsdNe76ao1HFi0dOtP+AiK4F028qrWi6Lt/oL2XmfhReyyaXEV8QQ1kjA5IlAvp+
         das7YeQFqpwVltJ5Jf6VFPF/Mpg6oIYc1dhYnSdXS4JXu3YY0kV+1/v8AB+owWyfP+CZ
         RJ4Q==
X-Forwarded-Encrypted: i=1; AL+hErG0GVq46rJFNlXmdeNHyfFcOeVU7xUzp9w5M3cxWnzG79xhjQf4Er8TbUKiPf9rZTR38E0rJ8+eBWqZ@vger.kernel.org
X-Gm-Message-State: AB4q+uG0IzNVJGbQZFksdr3ds1DrSwi/d4DEpZTJF78b0WKUOkGWnXQt
	ZC5neazT0XlsT+VT+fxv4MpWGmaz8JQEP7Jc2tPymuMvCOUqfpKgw/MtKOijhI+s8C9HsOVqymi
	8ZkPSieCzCSO72adsDG0UpGVmBKze2IPwDxLBMjAnfa35Fdfn0m7bp1YxphyHb+cJ
X-Gm-Gg: AZFdTZcZzoKLu7c4kHBUFV3q/whRBEGP6k0xEndPRYHBlNMPYL55d6e9HNMFzrOEn3z
	mlaIJL0FKxc7AFiTRkOh3OzTtBzNcraNK76A2oKCCuhB2KuQ/AtnsKwRsMOpx7A2cmn/5A0CdBa
	ewfUUW5zJJ7ZbkXdQLa6PMQGBEZ/VtnzBCf5TJIzjF3mVdj8Y3wOLgYRi0nxgRGIJFg81V8Kt2w
	lP467VcrkU+fNBGEMPQcdcOLonSAD9ewJ+lVOMZA2cC36I7FcyYBBnX9KSssaJy7Fu/Jtes5MEp
	J3dtBUMdPL9/Um+fdO8rsDIU65jVSQ/FkHpYRUm+DjGJZmbSVQu3NaG2A/M3okAZ5n4RDH+wNM+
	3n+ReixSUukrUU5CFf5aeUwzDZJatTxY3IIuOXUiDCc6Azp5Q6m5krTDJsuwXQFke1KXMMUYmMM
	L+sHydgQbp36VhYH0NSlYvmJwRBEWOs+iBFTD1tEg2KLT8N/2NQaSYoxE1ueOIx325U0Nel6w2
X-Received: by 2002:a05:6102:b10:b0:7c3:fcb:180c with SMTP id ada2fe7eead31-7dd908b2cdcmr69862137.20.1797635147510;
        Fri, 18 Dec 2026 15:05:47 -0800 (PST)
X-Received: by 2002:a05:6102:b10:b0:7c3:fcb:180c with SMTP id ada2fe7eead31-7dd908b2cdcmr69824137.20.1797635147040;
        Fri, 18 Dec 2026 15:05:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:05:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:45 +0200
Subject: [PATCH v16 01/70] drm/msm/a5xx: power the GPU down again when its
 resume fails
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
Message-Id: <20261219-cpr3-gfx-v16-1-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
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
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1431;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=oFtuHONseb+vHmrkAFdIPbuEjp3kM+17AGiNZ4TieN8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwdv7lmip+1HMHlyQTum4qAqEYPQMZDSWGYt
 +gs8CtuFjGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8HQAKCRCLPIo+Aiko
 1Z8iCACWB91PYFTDKlyeWXMOn6eIIhqR3AWScaepMWJK+88hyqD/mc00Ibod/XB5HemOKwfP/C3
 w47R7zM/O/NQv/IJXhIX5Z5JphFEiDkb0mlrD6sOr0gADM2Wf6wskFXTDDoRKb01muYMwDZiCaL
 gZuB9VLyrDtI8gk6e+2jUslryNyve/I/JmystRH7vaIySL1VpJpkBunK817q1T5CnEqyPI6TrsM
 VlUFufLJ4xC4RXACJpxRYXiQ5EAZWp0DizquLwNY1PQnyiOmqVBligSEXlrRPSZ2saWgz8EzR3o
 Lmq0UrueK5ZcEOXWq2huE8Itr0uZpxuLjH/ecR8bKBgSlMsC
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: QRM743WY2fRJo9UVySEmEvyXQI1Hof4_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXwanzl3xgevzt
 B0BBv0bdg7uFMtE/xzqWvm6Oc7D7K3QpxO9HBayzAWREk2d+bfbbJDJ/SnSrFbRzpc4sd5LAv1J
 A1xbyjHGxcznjOSRVVL45UvsclLJGoc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXzwFxqvEezY+l
 H/JhmjzLWCCWAzwJm9/rIFkK1wJTzYEO8mIAX4LxP+vwdermHWNZFAG+vGM7sa9KHkhY6YlcZqm
 YyI5HqHhNsuNfm+9z1TsxE9gurr1e6EAbHNKesQpFUmGAAmKRHVItjhCwWHupe17F730t95/vJi
 pLoSnarmGUX+GgdKihNSn2grPRCxC9CMM+qRB3mj9BtTPl16dUUDlqA3+T73HQpZj0Nx6tER6xQ
 BvxZtjmHZffwygTgQdJQpx2giDdD+ZzLQuuguEI0GgeUlzaCxhLTVeP5oBswtl4/biglV/TDFPb
 gF719fRHwD+Do4jKp9qJFH1j6LvR4K1lMs9kkxoTpgl6AUUh6QjBg1xf4XJScjmN3mjl4gScsDY
 XYal7Bvkbxs+MCn4AyINIxIlrtF0y6SPi1gY2CFoY1FUcUPhJvYZlp6jn1fA1fMOUDu74eeV8II
 MgtgOQDioVHbiXY9fpA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bc4c cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=lTDu8XOu4M1d4wXkRaEA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: QRM743WY2fRJo9UVySEmEvyXQI1Hof4_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

When the RBCCU or SP power domain does not come up, a5xx_pm_resume()
returns an error with the core clocks and regulators still on. The
runtime PM core then considers the GPU suspended and never calls the
suspend callback, so they stay on for good.

Undo msm_gpu_pm_resume() on these errors.

Fixes: 2401a0084614 ("drm/msm: gpu: Add support for the GPMU")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 05a5f787d2aa..647628cc772e 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -1412,16 +1412,23 @@ static int a5xx_pm_resume(struct msm_gpu *gpu)
 		DRM_ERROR("%s: timeout waiting for RBCCU GDSC enable: %X\n",
 			gpu->name,
 			gpu_read(gpu, REG_A5XX_GPMU_RBCCU_PWR_CLK_STATUS));
-		return ret;
+		goto err_suspend;
 	}
 
 	/* Turn on the SP domain */
 	gpu_write(gpu, REG_A5XX_GPMU_SP_POWER_CNTL, 0x778000);
 	ret = spin_usecs(gpu, 20, REG_A5XX_GPMU_SP_PWR_CLK_STATUS,
 		(1 << 20), (1 << 20));
-	if (ret)
+	if (ret) {
 		DRM_ERROR("%s: timeout waiting for SP GDSC enable\n",
 			gpu->name);
+		goto err_suspend;
+	}
+
+	return 0;
+
+err_suspend:
+	msm_gpu_pm_suspend(gpu);
 
 	return ret;
 }

-- 
2.47.3

