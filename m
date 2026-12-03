Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294269;
	b=qWiz7pBxTNJmWOZp97QZv04QznNyZ4+P2Wpu7XHFuJ1Va+eTptBAXV4JvdahMR/K317b
	 HSvxaxBXlwj3nD7U3C0eYTR5C+747dIkLVym/vlFNgSzDEML/Ky4HGI75X+J0UUi3eHl4
	 sL5ICWI54U4xuNgnD6yz1U2Nd/gsC1frdoctt9Qh0GwkPx1UAx62EmYYWMksFGVPNRyu/
	 ToRFbPkujuDhwq+oZJ3VY2Wyu8waGwxsW0u4OYWyil2Fel9FLNj8+yu7ltkn0zOu2rN41
	 B0IgG5bfAb4vGlHdN5Ud2O5o63/BLbkiiPo2jNbDfXPiAn7x6uoD4UjAoEobwXazlUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t2gbUgDpflbrc/m4hWyeER2/DcJMobhjIE5yYWx4KBs=;
	b=ci2lK5zfttQ+YIJHeRtyjsx9v/YWCWkf/xz1UG3AV8YIrd+2K2D4gKHwAQp9oQrwoNYm
	 hjuZX5WC3cOvfyYySOBAotmuPTg4S4qSF8JChd38hAacHHT1Grc2JIyoloIZ3NVauwKwS
	 KE+85StEqe3Sr/7MjBNcF5/VFOmexlKhHEnEjzf5IuYlxo0xxUkkG+KfX+HTmceiujC2X
	 4Ve+dy1hTXoIHYFjSbuJ2nvSmEb8KNISmUsgECmAICheQBMEW8Yt7DDULb2FaLZ+66GB9
	 eLwHfWMj8TSMa0BspI3mDOM8ZbctM9N6ECB4lxn7Zybt0o2v9vQoo+LmwDXraGmdI2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bTiLGfk5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iQ0Jr91b;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26EAB606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 10:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26EAB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bTiLGfk5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iQ0Jr91b
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGRXf2692210
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 10:37:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t2gbUgDpflbrc/m4hWyeER2/DcJMobhjIE5yYWx4KBs=; b=bTiLGfk5iV3js8hL
	a2CWD2OTgQ0+idiIzqyv4kjbw4td2hzj+ME23LOmzlif8f24G5vb/LHUXzNmhR8N
	LVpuva7L9vwT11tauAvqdjFFOLtytTI4IcqfMcrUgPLLE9Ia/a1kkR67xTs/zfmF
	/5Xd6QWKrPRKxQJ8gEw62S0uNqGdHYD/MaP1HhE2QlnvyfRdk7Bj7dZdKPqodL2I
	70FNmiCzQVT1Q2hEzD6p5ALXOBVE77iXJVTKAENOr8TOcf5T3E5Z32BaobAspKwm
	rRmx1d2LZ4JCDLLJ9kVt3Bhs9CLoi1KXXlRxaAHZmGUnA6AiBc3lF6jCqXTwbhQy
	b2OyeQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g9ayn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 10:37:48 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b6463f95a4so11393569b3a.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 02:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294268; x=1796899068; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t2gbUgDpflbrc/m4hWyeER2/DcJMobhjIE5yYWx4KBs=;
        b=iQ0Jr91bQgZ49MipAVWNIAK6FIzE7kLzFjGXjLbeITrtLYxsHU+zCNOiVTjwQFOoW1
         gNb7zlfADHgxMe+aUGhvAc5iwcUJBJQFNiCEQzrd5fRpYwJK+UmVXvlUNNsFv932n+l1
         LSlq3/eZWKvMKgHJptanihZRpelXouYxChDTF0NV5kLwi4W9S24x/iSGVLwiMsS6iYGE
         9WfDnrMSEPYNo4iREix+37fj5me8DeuukNdTtHOn/ClSYiUKt/ml4E82gPmB2xMHRG/f
         TNNqNOAvQ7ctkKDQlQ4JCRUltPyxqXE3iLHNFtIILFZb87cNw1G+CZxNVmPFSKsT1M33
         W+xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294268; x=1796899068;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t2gbUgDpflbrc/m4hWyeER2/DcJMobhjIE5yYWx4KBs=;
        b=KIn5xNGLLCQpX0hESvo5lTqDmqrrT+azd4WTRTdYUJly8DpQPWFvW7CnBe/B8HXJXn
         Hbbx1oaasuFsicFf+lCauKcMyXObvS0USliY5zTJxYSRuEVjiJ1NswwqQx4r4cMnU1bi
         5JzknwVM1pgjctEU+Ks3HB0Fbga8zxLqpz4MaBEr9PvJf7ExGAlfgty5jaRsEW0wehj4
         4L18B6acc7qH0xxV7MTVtqXAREyvSKSf/XvcKUQ2MzVOBDwK4hx4e0om0g7pfSkuAhvV
         +rsB9HooJu+8sAVB42Ihwhj+mCaJlAuJvJQojzxmDv4yEJdEB/yAEan30uNyylGKygwJ
         Zq6g==
X-Forwarded-Encrypted: i=1; AL+hErGqAEllDRmSfwNhitWNSoX7jwoSgCejYMqT1MEIO7GRu7QwL6AXhsJVzExpHy4E1d4NBYxAl0KOhSbL@vger.kernel.org
X-Gm-Message-State: APuU4Z+ie3rlpzYPqpw99tfUIJZvwi1/0IRCNeZuVPYBG/C7SkbkRyjV
	bKMBcmeDG6oYnW3WmoXxWE55PoHMa2Ao0w01ZV5l715VetBcZSQDQDIIZlPvB3Pq23HI25yJVub
	ue7IOjUi8Y01uPLyQ+J3Sqbm7HJHBbPH26lCUQK61o8Q6Vx23dnXIprL5PVoLhhQX
X-Gm-Gg: AZFdTZe+wMqKiNMoN3E0dbgT19/46rMyAUdJ0CG5SseBMSmn7Ud+GKeo/3mhDABSQyq
	Dwak4nnytGDQ2zyP+muyw13o8J+WVVUlPbXK7ChuMtLrgu+yjxjeJuvYry24oQBuv0J6vwy9dWf
	knCDfETuX7Xwls9jeiYlIx6wyi1UzXtoMrJRe5h2dMImaDCpSzN6NWsCPmZ9JSZlHCkhL0Z6lLS
	XYuaArrDIfhFnxRZVJm0fDVodjertcrrxOvr6yCVJ8Z1ZCaVeaGRevJ+2eICzuss/7wMPalkI2t
	n/j8hwhI4KBliEB+3Qrwyxevh8ANiNZ0iTXzMBGzBjMkJtkZGsuBY/byf/kZjy2lDpZw56s8EwU
	1Jc9cYrAZoXJYzgsTA35OR+cQMH1MpwU7droFk73Nd7Jckuq6HdSpSCktsdJnf3El4H4Um2M3Cf
	IT
X-Received: by 2002:a05:6a00:2d28:b0:880:5fe5:a818 with SMTP id d2e1a72fcca58-8c87d80b5f6mr40181943b3a.59.1796294267824;
        Thu, 03 Dec 2026 02:37:47 -0800 (PST)
X-Received: by 2002:a05:6a00:2d28:b0:880:5fe5:a818 with SMTP id d2e1a72fcca58-8c87d80b5f6mr40181920b3a.59.1796294267329;
        Thu, 03 Dec 2026 02:37:47 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:37:46 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:18 +0530
Subject: [PATCH v4 08/10] drm/msm/dp: Add support for DP controllers on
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
Message-Id: <20261203-nord-drv-dt-v4-8-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
In-Reply-To: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=1225;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=XJxZ9JOwZTbboBKfrzjZDalKlNgV2kQ+8L218FILiig=;
 b=TWA0SI3tj2G2DXKoDxwQT8qWO+E0RLM0C31yXFIOU1HmIe8LmlEhfeYOGJYfxglypUjaQaMD6
 +C1LtfJWuMJDaPDo/x+drPxwXjmJQ4+velDZ5X3EQPLHQQmFu/1Jit6
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: y5Eg53OfC1zAU8KLD4TI0Bnel0rEuL4a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX446qD4WGOHkk
 DIdetUUGqfjVp8xV3K7kSfeA8D57olI9u12WerJ+yoKdMVC/q3SQMoOti7Hn+7yX26x2UG2Dx6u
 ELyXuDuUsFkwCHbhDcc1kvJF7HTZjRo+VxWDkO6SMtDUnoKOOW0w+Wb46iU2hCLqdqHCpiZoHkt
 8EKmo/PDzVU3Y9Tbnk0H+0E1kD6UvcSpSsA5Q4ZzePgwXHM2FYapJlkP/befJRKodsi1dOzo5bH
 RRAPaS0tY97Wl86E+U8nuzVq6eSgb4/vCRGKRWNGiS8+5h0jLI+Ih1r912nRn690J1jfHFneFzW
 u8YCLiLfk9ql4w9zQQ+qupn/7a6CsodEJWRQ6TddydtmnzHeOLYSn+itz1rYXERXX8WXoN6zo9P
 FoTb4NjkkzhiuHLpEp/XTS74MHvCmlPiH8hjYssZX4RUoPXEriCQjx7BstzI9V8iSCyx/b9SjH3
 dM85VA8KwDI+VOGvhSA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX6h4ZM+y21e2n
 Wwr2LP61uuTrId8qJldQ++y6RJ4c3cGnmpEtq7YSC/J3vfGmXXCm0qh7TVXuDahazn9tg8Fta4B
 7ceagIwoAqUgVs/lRPc6OXDzFKupDn0=
X-Proofpoint-GUID: y5Eg53OfC1zAU8KLD4TI0Bnel0rEuL4a
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b11467c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=tTS4mT6h1kkz99yYBxkA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042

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
index bc646d172abe..8b1b01af11cf 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -108,6 +108,8 @@ static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
 	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
 	{ .io_start = 0x2215c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
+	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
+	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{}
 };
 

-- 
2.34.1

