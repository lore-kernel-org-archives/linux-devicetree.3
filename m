Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599397;
	b=n9AvTFnjs2Ecc/+Q+vUxphOLqf4aNYWyfKKObj8ndp4hYufEQK2e+x6LHOxb2hygB0xT
	 cH6N2DGD3nLQCrIhL3wu9oOVxg+Rs6FMjiV0pXHizEFZ0eNybV9p+DVJLOIr214kWF0XL
	 Dx9pajpRHi/FFx8gRqKDnSQD1ZBhGCVc7w961U7ULjpcJ4zJ7WQ2bjYnQYiotciI1/LTa
	 tYXCaYraSw97XhYdHEkAdb2otr2oGY+vzAPvNtifz+RHnadrJ06kcNxEEBbsEqRbbJ6U1
	 s3rPwbv1dZ+wJo/pI9kWf/sAI7mByJTrrsP6F/+VMGOg6f8lc7F5dwviRCHteYZio6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599397;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
	b=1xu0cYg6/dMTRP8IwHopg1hMXxF09HIEb0zIlmSSi5RGG9ztx8+umwWteifffgNUNlD0
	 J/YH2+5ie/S7yDF5mQBFUrDpXRfy8rnqbvxuSQMFjtc7Bvl1cMOsU+mtJhjFp+Lmbjscm
	 EC+kh/FEKIBOiQ03xBNmj0NM8Gdo4p11juTCdjLtdbIDPPePvWEHxSZF+Jb730Vz4/mLT
	 WrZop3mqj+5drSM3hDUtHspfzyNjbXqE64L/FpUvTH7BE+jrLW4vODKiWL/+0MfsYuEV7
	 4SfyAX5eUbqYksAOZkOzPfVh2LwRpwYS0eUqCCSFo7ojdbEyb5mcs+V7z5GJw5qytBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Nwm/fXp/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="O3OD/yEK";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88A0606A6A2
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B88A0606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nwm/fXp/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O3OD/yEK
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfmGb3727561
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:09:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=; b=Nwm/fXp//gsfo7ga
	Y07cBrReURJRnDJ4uTRk3IJKpHAXLv3eZOF306DUEILymeBUcKcDtAVgXt6tpZtm
	wu0LVZEuyhLBg/r/4Vq6YFtOcdhMRbG4rYsFwoMVJ5Clm6pnjDgRkBlRkv6A13mW
	ocuapTdybev0f5PufEf7n+dTRwJIvxhOEWRIVl++047xA3V/dSxVpLhBXqUr4TIl
	C0PsjKfXyYLcwkDIl/6A7SMYY92ecA/xhZYg9qOOSBMJGlpNuYLJFsY8+xBOPd/T
	88Etq6Q4gXen9HGKa0FuIsyoACyFQkt0aqwAd3xrOBOmb7aF120V356WGad15N8O
	VO+aZQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9kjt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:09:55 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8ea828e2415so1080868b3a.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:09:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599395; x=1798204195; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
        b=O3OD/yEKz9nZgsBO1XvfjpUVCGackS5Ra+DgMmDFMuEbiZCGyTBOkKW9/5b2pxiExc
         FIgSq/IlV/VB+6x+fFZCtbDnSkAKrB5aEIDsduaZu76o/x7NylX8rwsg53SoeOjeVzxx
         19lLQoACdxjCfQSqgW1dZyWr40bamlCMEp7aExJAjug3lfi2dIxnWp4YaRK2dxXQuo8L
         ba8pcKCwH5/oGsM9qWQFUOxbtW2TT5OAQmB3apgRkItC17qHcPaOQpHbaUGY7HzQwURl
         LDigBNfyUWlhy1uJiOs9su2ulyCFe/2QZMRRij8l/JVkGSi5M8j7m9WqoouYwt0wdIEF
         G/rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599395; x=1798204195;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
        b=dys9chrMnUG96GvRLPGHNl5G3yrqU3I886AcjxepkJId41g5ll8mspJWV7dTknjczr
         8PSlSwBXTEdlJGMWUYWnSkWYpFe2C28DRIONBHw5YarjPErLmpE9Imfi6i0dae4gUWKh
         oawCvp/ogYGakXhnc41sDLq2dZv5NDgIAqXDRZ7nrEKnuJIxWDMB9J1edfKzPnVGqVpB
         hXcpBuqT59sYfOUPuVlNJFJ9o0NxpM5TX2Uecpb5ZTynkcQieIwS/zlJMqBdicbbJfJv
         APPWD1FYlgsgkEqOCdBimC1ApUzj7xZmlBP5z5qM6FEXC7db6mEaGt4Uc53D5LwpAHsO
         7gRQ==
X-Forwarded-Encrypted: i=1; AL+hErFc5mcUeQWzspoGqyI4iWsO3605jbl9zrJzgBWRIR5vVsc5hHv8wZ4n9ottY26VTJJSe8UlH9iBbDYE@vger.kernel.org
X-Gm-Message-State: AB4q+uF3QpE7N+f6wQ2bbaehGJ8rTaBaagmRogAwoP1kkcDD5JFM/oOo
	tokPimRZQL+2annQWIfMml+6UkakG1V4x8voYpx7XE60iF30Y54p28wx3FZJ1Or+K0DP0BZOCqm
	xVArlkzvA2OofbFdegnzDPmSA3jMLU7xet56Z1ZAPS5EhI36XZ9g9WmKDRRc79sw1
X-Gm-Gg: AZFdTZeCgsULmUEZPhN1bPCDHcbK8zdb6CGLrY9G8oP7IBi5v4ExXi9fxtsEENsz2Ca
	bBt84gzlGwML6xwt1cHV7UVTrAHO3D9XCPwCVhsB4snTVS7ZxwR1s9XxPkbYilqQFUGAm+rSOyH
	tneq6tEN8cnBiJEgPbpFyD5TDHECyDbqSBdWyb1JTex2zbAqsSaTsYXVAB0o3xWG3LLmE7CTAZy
	tcd7gqqTx9+5O0EYwETqnV6TkOL+mt7DAIR7/6///lVh++EYO577K66zh4Oe2SVIIY40WOOxmbl
	PIGqlhIVFbXJfpV+upued9etV6w3eoF9TLknTPoTDep/L5Kzt6GcLOULO9ltxawin2xCfCJA31a
	4iYDkWj8uERLqxi3XGk0hZhhv/lxyLg5cm5NFHerSGpM0P5ZqtfdCXx5MSBxPh3N5ldfyHCwi/6
	8O5UnGxkCZauY=
X-Received: by 2002:a05:6a00:2351:b0:8f2:3e79:758 with SMTP id d2e1a72fcca58-8f23e7908demr149536b3a.45.1797599395153;
        Fri, 18 Dec 2026 05:09:55 -0800 (PST)
X-Received: by 2002:a05:6a00:2351:b0:8f2:3e79:758 with SMTP id d2e1a72fcca58-8f23e7908demr149485b3a.45.1797599394690;
        Fri, 18 Dec 2026 05:09:54 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.09.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:09:54 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:39 +0530
Subject: [PATCH v7 08/10] drm/msm/dp: Add support for DP controllers on
 Nord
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
Message-Id: <20261218-nord-drv-dt-v7-8-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=1278;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=RvPNO+KwTrTfKoqbRpwW8qqFMx7Lx6FmIBXHmSwlWL0=;
 b=3vFIiM/+xM0ORfH1mvlO5g1TeezVaG1Q5fMcFkNIu5bkCptzEE45xAyFeBQ+dx7HsSmyxKchk
 Nu03Kn0SHIIBVHbpZOMUQsCgImUodNkjumYc4bS2Dm7VMQBpMHXS7sH
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXz7D39VpqBPN3
 DxaHAmw/lYrbUDCiIY2kp/w4NpZoFbb5+mXUBIV9J8SxVkqgKx7TK1TWQUsXXjz9R/tJz5w5U8A
 vvoeHO9ko1Bunxl/ni8yL1sU9zlgoG4PCk6zRtM99hjbBwEewe/oGZ5QN5TfehdW/ZKegDsJBfQ
 ZurfumkmV+9bFLU8FQKZLVktnJo+Mo/vnD6X/CDNFcRrH47GC+gxz8jXZi1jSqHkGzRC8AJmIh+
 yirvzX+Av1OO69tGc4zHKZIh9GGH5KjpC8J4nJ95AJdwwsVpWK/TLNsOBNoMNyeKfjE6N9mls3E
 V5ebhACUzrk2MZC6b7wN5/ETn5Np8AjQFWxQmYP+yjcUHoQIAmkh6ZN2UCS1YDPeL0NZVfeHuj3
 kTHM2ndn3tLxSLUijiltdC/FLJ28Tyv3tsrW5LtlOAjyno9IyaczjP8LapAnvsYT+o91qZt5/1Q
 WeLbyp+h/24wu/OGZEA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b2530a3 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=tTS4mT6h1kkz99yYBxkA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: qAkmZBggx_hdcM7bnmfxeizem3Ll9vhD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXxHjC6QwI222z
 W0DwPYWNt5/yXyrmLwhZ0OCZ/5+S8ySzDaubngTydhQiuQ3MWAoNp7gIYLXIoP00J33iNVlh4nN
 Ztwl6LavEayvsxMX1ibnBdatfKF/sjA=
X-Proofpoint-GUID: qAkmZBggx_hdcM7bnmfxeizem3Ll9vhD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord has two MDSS instances, each with two DP controllers. The IO
start addresses for the first MDSS instance's DP controllers are
already covered by the existing SA8775P descriptor table. Add the
IO start addresses for the second MDSS instance's DP controller.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index bea5fc1561e2..f482368d8a14 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -111,6 +111,8 @@ static const struct msm_dp_desc msm_dp_desc_glymur[] = {
 };
 
 static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
+	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
+	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x0af54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
 	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },

-- 
2.34.1

