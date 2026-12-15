Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341610;
	b=qyX82ZzWreGuAuKZrSlCkQSqtlzLY2S/Q4w4C9NO1lohhVlHbSgj1xsCjaDPc3JsSVNp
	 YVR/lEAruLwIwil2ZA6hAQNu0bh6DH+xRePmx0e1ZH4IAlYgIyjrBa5N3Dj8mzKS5LQB0
	 IEZkrVjcJ+KHCJz4wYnf2ykQO0oRwOqSj5vpR4dd6ptfpTLyu5aOthLrsFw2gpbP1c/7e
	 uiTGiHKK3wb8cOkApOuqly7x4x4fLLNx2ob4bblDP0Bx01HiDqZxzoTiLloTjKjtkWuBh
	 MHGhLVh5O6Nxx5eSWBy8O+TjIn7DFHflUPbxSmP1hSQ47rX8S0vo9UoVeUWrwnR2Jpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341610;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=21alzW23+ecoHLo6bzkUh/chivjQlrXp4tiAH37mJZY=;
	b=INpg9teXw/fwaFkTniNeINk4BEb0/MmI6D/bnXgex9JMMdCDCMp6a/u3RnGbHtkf0QVJ
	 jvJNv25gbOXl9OMg/GCivbqoGS0USIlgDMFwg28fVXa5IpzFqkMX4gQUDcrK5pSHfzEhB
	 zPt3g0XXKDPLrvJi2Qi6Gth88IkK/uqwvmgptC33sly8H9q4BOMrdgSFZ8NKYZB/9No0v
	 p9Mhc4RHbuZzXG6xDhOHQeFlybSBb36Y0JhTrEIWm8EMuQtPfi4/6njUZXboupQUR+u6E
	 /XvZd084FwjVG4hFoer7OkIKq9iGnfikSZ1sUmZdz9ZMfOiG33FNvlFw9oeXTTNNVMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LS0vvR3u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R+G08HO6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBE3606A329
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BBE3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LS0vvR3u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R+G08HO6
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1bhQ4090807
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:33:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	21alzW23+ecoHLo6bzkUh/chivjQlrXp4tiAH37mJZY=; b=LS0vvR3uC/PBGm5Q
	tGLSylJnWuCzeIXXFGNWz1EycDNoUyzOEPLqvoV8IUHb/DkAzQPUV3fwxxS5j4Pq
	P5CX8avLnoysdwigUzXrpfINiqyxwvWlqJ7d33cUUkBB7JODcYIvxQYolnXaRq3p
	vKtjfDs1wtXWtJfu9mOvDMhnU5QVMpPIAlbWJzjXtI1mVmxgVBIlXzkjLz/X4L6v
	hQ5PSXuqDix9I4ec8yHpNpZ5ruGWxKwl0dKotBrlMBL5cyqCvdVfyG6rYQ2U1gz9
	Gan4oKP2abocSwlz2fYME37Lym6K7bIZ0LgQPzGRozA4E7fyFf5+/LyBRh3kxdzY
	94C1FA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbkp4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:33:28 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0f756c8d0so675053b3a.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341607; x=1797946407; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=21alzW23+ecoHLo6bzkUh/chivjQlrXp4tiAH37mJZY=;
        b=R+G08HO6wJaNOz4qvP89vc25+H7BguVDfc5oW7KEwk+mZz/KQjyjC2RoQ8AAGhuxYn
         ssyaKAniv16GC9s4KhJTTVpMNbI/Ah2KIGQhlRysqZr7UggoBXCXxZktYYH46NU5DUJN
         zZxpbGIZBFYxzSYOpABv8jdIWU43w51OFIl8JxaEGXwzH/cmhG7iXOVHmY3/UX7iFb94
         4ekveUJzVSI7jPAGOoyHptpu3tQDRmRsIUF2W0dEsgP3Vj5MQ/pgmU+PnKeHrjIx1JxZ
         YCYnj8zDIrrmp8+VYpi1Xzec8KI+bYU36lHNrRRXTxXpxwhb8yY5bPkIucus0RqihmWk
         nCYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341607; x=1797946407;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=21alzW23+ecoHLo6bzkUh/chivjQlrXp4tiAH37mJZY=;
        b=Hy6dmjp/qLDJoNyJsVr5UfBwU+Sv3AQnjPBUXckaH9oWq5XjHHfqkuMYf0ICus17xl
         WeJZp0F1ZG88o8zcX5IW0u0NkvbE72/bZGoQ0jeICBY0qwMNMk1VX2dNjhh64OE9CaZZ
         IENe3qfu+Qd975rPFgNzpyzjGTMc4l6NHE2pzT2iuKy4fcsiclze3yB5VY0tp3jZcE6E
         bSRO1lPh5eQfm0r/HSvOuCRYplfYQdipi9loRXNDWBXCUhx941aHw9fmhpWWKObmLZzh
         bpgTJGFk7vNRjnsyyRy7m2ZRCb3Lv7Jq/iscJKrqYYTbcAv2UnX/CjEvayrWgKEOxu6a
         X6mQ==
X-Forwarded-Encrypted: i=1; AL+hErFRaVwcbzIR2fbT6nuis9yRrAKw953sTKbskCm0vCI+paR9R/IHAYp0qarPtd2Cnx/l1qdIUnt3mlnn@vger.kernel.org
X-Gm-Message-State: AB4q+uGfyF6w7DHTJZwZp1mUeuaEzhcc7BMCXM8JO9hPV98LCdwcQG+j
	qxdrT/NdZDFDEfocHBCKkAgyB/E5RVQbRCgCD39U9GJItJ/MZQ8YTXKL5sOV3225yC3A01D9wSF
	KIyLTESpT8LOWNR8BsZkCViFzqHWOiefINRVifYa08jnYvU+jRQf1uZfjcnVjZbk2
X-Gm-Gg: AZFdTZcdFCdhYIxWKJ4jwJsQTURc81bCr47XnUIE2fXJ1ybMX3206wqx1MBqr1VKylB
	E534Rp79MH6ky2ZuYf5RdCvPUR7DsMe5ibUHVl0SFa/2a7VfKM45Qhdv1C5q4xUvD4gpJH7LA90
	Kc/9ff41IsHa4tb5JeXEPTk76myJOUD9m1mLi9/R7eyrVGpSW0ceI0l6s4R5uURlsfaXemp5DX5
	Xz7KQAEujH+l12qO7AXi+SYd2miH/JAwxfd7qY6iPJ2MnKIeoj7cc8GntlC5UUWpXM40ImYqTfw
	ymq1hWk18OdTafejwHJTNwkAJIWbDbhcPn6YvJC44EhIdHIdj77oEPvHm/WsTgyRFfSvtP9Tu5Z
	9BYG778qeoH4St+p9ALToVlYNKZVwHI+9dB2pA7rHBATY3KCnEKd3pCfk04Zn482sBbaG2Yp7lg
	==
X-Received: by 2002:a17:90b:164c:b0:3b1:2d77:daf with SMTP id 98e67ed59e1d1-3b9319ae953mr1719901a91.30.1797341607440;
        Tue, 15 Dec 2026 05:33:27 -0800 (PST)
X-Received: by 2002:a17:90b:164c:b0:3b1:2d77:daf with SMTP id 98e67ed59e1d1-3b9319ae953mr1719865a91.30.1797341606711;
        Tue, 15 Dec 2026 05:33:26 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.33.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:33:26 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:31 +0530
Subject: [PATCH v2 06/17] drm/msm/a6xx: Rename "gmu_mx" power domain to
 "mxg"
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
Message-Id: <20261215-hawi-gpu-v2-6-25da554ab8bb@oss.qualcomm.com>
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
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=3418;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=owM0hUb+/1OcLLIV306IFnbCF0Wv1kn75Co6spLl4Bc=;
 b=W3d+jATvFdeWaZDRGyv17J6dzTgcY6H11s5yskUYw9kk5goqRky4pkb8CLOv/RvE2Is+JB8+9
 qbovMHqNIY/D4znMrKVVfW8x7iHiAtDP5eyvjbrurDYUD10DfxQTYNY
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX6JfSd8/3YeTv
 t0hljGrTq8PN35QE172YsDN2pM2/PP/fdtwzcLs8dQkLMeO8lhJ1mlVOxDNhGl1Z9QuSt4IaK5Z
 3Pjx82MaCqYZWMjEdC6qbRN1H8Yw1E8=
X-Proofpoint-GUID: 5zVq4DZXXqH4sgKL1Bv2A330LUiHxpPe
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2141a8 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=76fbDDBo68xkG8AuBfwA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: 5zVq4DZXXqH4sgKL1Bv2A330LUiHxpPe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX77vOG1XF0ShV
 54H2Bea5rG9wrqOuGYu7mH3WuD/9ulVyuw2Ss29vRGE++481lhX821t5UMFoVFFeiKwJyLXfaC6
 2cM4zqANWQKm3mGFtkYACXhRoT2YFwy96xhyLcBTXHQQhaJDqG5CDv1L9X8k6VwlonEAbNhVZmU
 ayR8l+6bFmWQnXV0h3n9nlWEeq5fFqVBGUidmgq1tdcatE0PkZIe5GQttGrQtClTTk1oIVQzqVl
 yzKchHXslKmvcmhDwtr2Tpu271ZY8bEP7JPM94kTosW7ZT2SgZrYa7XAgrm8YiSUslsXVH6zhVk
 rqXgPUx71o86z/FBJwAFhynDqV4zbdCsaNvnHZ6SdOzcGcit8MV0+1o3snnysfnAMwmrrHYkl/k
 oLHzAx+D5kOCvt0+/NohhoQbdZxjWlcVlFdRTBF30YummtTKVjwHKX04Q9Xms4vcyHHwzvBJSyu
 NNPWXthDmGPm8hrlp8Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

DT bindings for Hawi/Maili is now updated to rename "gmu_mx" power domain
to "mxg". Follow the same on the driver side and also update related
variables to match it.

While we are at it, add DL_FLAG_STATELESS to mxg_link like cx_link.
Otherwise, device_link_add() creates a managed link and the
device_link_del() in the clean up path of a6xx_gmu_pdev_bind() triggers
an "Unable to drop a managed device link reference" warning.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 31 ++++++++++++++++---------------
 drivers/gpu/drm/msm/adreno/a6xx_gmu.h |  2 +-
 2 files changed, 17 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index f620b7d06578..dd73d0d0f42c 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -2198,8 +2198,8 @@ static void a6xx_gmu_destroy(struct a6xx_gpu *a6xx_gpu)
 		dev_pm_domain_detach(gmu->gxpd, false);
 	}
 
-	if (!IS_ERR_OR_NULL(gmu->gmu_mxpd))
-		dev_pm_domain_detach(gmu->gmu_mxpd, false);
+	if (!IS_ERR_OR_NULL(gmu->mxg_pd))
+		dev_pm_domain_detach(gmu->mxg_pd, false);
 
 	if (!IS_ERR_OR_NULL(gmu->qmp))
 		qmp_put(gmu->qmp);
@@ -2334,7 +2334,7 @@ static int a6xx_gmu_pdev_bind(struct a6xx_gpu *a6xx_gpu, struct device *dev)
 	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
 	struct msm_gpu *gpu = &adreno_gpu->base;
 	struct a6xx_gmu *gmu = &a6xx_gpu->gmu;
-	struct device_link *gmu_mx_link = NULL;
+	struct device_link *mxg_link = NULL;
 	struct device_link *cx_link;
 	resource_size_t start;
 	struct resource *res;
@@ -2483,17 +2483,18 @@ static int a6xx_gmu_pdev_bind(struct a6xx_gpu *a6xx_gpu, struct device *dev)
 	}
 
 	/* Optionally attach the GMU MX power domain */
-	gmu->gmu_mxpd = dev_pm_domain_attach_by_name(gmu->dev, "gmu_mx");
-	if (IS_ERR(gmu->gmu_mxpd)) {
-		ret = PTR_ERR(gmu->gmu_mxpd);
+	gmu->mxg_pd = dev_pm_domain_attach_by_name(gmu->dev, "mxg");
+	if (IS_ERR(gmu->mxg_pd)) {
+		ret = PTR_ERR(gmu->mxg_pd);
 		goto detach_cxpd_link;
 	}
 
-	if (gmu->gmu_mxpd) {
-		gmu_mx_link = device_link_add(gmu->dev, gmu->gmu_mxpd, DL_FLAG_PM_RUNTIME);
-		if (!gmu_mx_link) {
+	if (gmu->mxg_pd) {
+		mxg_link = device_link_add(gmu->dev, gmu->mxg_pd,
+					   DL_FLAG_PM_RUNTIME | DL_FLAG_STATELESS);
+		if (!mxg_link) {
 			ret = -ENODEV;
-			goto detach_gmu_mxpd;
+			goto detach_mxg_pd;
 		}
 	}
 
@@ -2539,12 +2540,12 @@ static int a6xx_gmu_pdev_bind(struct a6xx_gpu *a6xx_gpu, struct device *dev)
 	if (!IS_ERR_OR_NULL(gmu->qmp))
 		qmp_put(gmu->qmp);
 
-	if (!IS_ERR_OR_NULL(gmu_mx_link))
-		device_link_del(gmu_mx_link);
+	if (!IS_ERR_OR_NULL(mxg_link))
+		device_link_del(mxg_link);
 
-detach_gmu_mxpd:
-	if (gmu->gmu_mxpd)
-		dev_pm_domain_detach(gmu->gmu_mxpd, false);
+detach_mxg_pd:
+	if (gmu->mxg_pd)
+		dev_pm_domain_detach(gmu->mxg_pd, false);
 
 detach_cxpd_link:
 	device_link_del(cx_link);
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.h b/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
index b9e966e602e2..fc66d8fe37bd 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
@@ -77,7 +77,7 @@ struct a6xx_gmu {
 
 	struct device *gxpd;
 	struct device *cxpd;
-	struct device *gmu_mxpd;
+	struct device *mxg_pd;
 
 	int idle_level;
 

-- 
2.55.0

