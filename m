Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986502;
	b=sd0zEcRtK5/KWh6l2Xqpk/7FWWWU0t3KQLMvJ00bmpFzbVTbi6tqXDsamfB0dczklCKU
	 N8/tnd4ik73UudzY2Hn/RpDDoZ7cNwEvZUmnS9r5AfJHsgxEWpEVtEEupV/Y+Ut3qP2iQ
	 uUqBH6BX57J7TGbSbMZvR3EgRq0KE6SZxcwibS8T18zqHyEdhvo/NFD2IiEMhvKTFWIuw
	 qlt7SeNKlWh70KRYvpn20QX5906qOjiwJIwSduvL5+RvvKmJMF5F1QLdCvhyAcv96uFj0
	 IYLjBOcG9kvBq4GuXPQ0lT6Q0U80OtBPAVa4oFGrF6e0lEbFNwsNc1FAKOfDN3d6EAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986502;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lPyVc3ebvtJHkaVnWXdjSOlYnmtQO6KouwrOVrE5Zoc=;
	b=DmtcvSUeNsBfVP2mah2k0FGDAgLGKSzNWeDN8qs7CjP2Mh2a9OewHmHHBfta0FtWNsvw
	 nq5M0XLsSZfxLLRoEr6ijCni1q1k1kch12/hxL0EgCBk3VokHwKlqkB450UpN8phMc4g7
	 TnUKK4faCIm9jUMcF31x5iDNLioPxXb3iRjovPHuaKv0S9DIk+7W6lKBqf5Y8mGl6gzX0
	 MW504l6ctXD+PUkOoyJmsRBTyICnvZHM/4H79g5vYxapmLzcAd9lh+qasRa/aEJ/X4BiS
	 iYaCZz6XmH+EJtHLGzJgNd0BI0XJ652GqTBzoULN8YPbFCmjGwIMJpt4ZamI/rI/35g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xou5r6M2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N+B+6g4D;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63DC606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B63DC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xou5r6M2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N+B+6g4D
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pD6A2380357
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:55:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lPyVc3ebvtJHkaVnWXdjSOlYnmtQO6KouwrOVrE5Zoc=; b=Xou5r6M2ZAonRIMU
	lL1H8u8RxEVdu2AdGVGJJ6ADkHPKdaJixcW4OQ5heG9bH6v9OAkM6uQZXKBt5T75
	N2bHSF1b4JxwS9FvcNRzs5OxW5GNoZMHYwUAhc3qaG/cXz+fCBTd85GHAnhW6tpg
	RDuxB91G0jLQAqJxxOdOrq40EaNuGllUDgAfAu3nNViY/oVUB66Hepn9453ShK8T
	odqhgsSh436hVADemN1AD/H+RClZ0qP3nr2hLwb3sVBzaU67L7dk7fMXlYuOHqg5
	Ve/XM6vPWOy4Ds37K0qWBqSPH9eMhyAJk1kR4SWu81+KqYthfdiKGSULNnXmJdlE
	bOSh8Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fba2hj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:55:01 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso757231a91.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986500; x=1797591300; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lPyVc3ebvtJHkaVnWXdjSOlYnmtQO6KouwrOVrE5Zoc=;
        b=N+B+6g4D6blMHr6RNN38m660j4kC0GbZDuZmzqgsh0Ox7IVaXtZiuN20YxoaXy2llv
         gv8Xih6gsVb1zKLzLoK22TuE0oh46kFPR8nk0izF07Dwf8b1Rzq2PPnATi1M7DRndGPv
         Dq94ep5IV0RngH6vxTWbLTpmkMgkRoeLHbhdoRCuPhNp4G/k4x9S9FgRzyYNHDGhnNP1
         WPQTuRGatJskNqzdjQ4zrTNdV7Z1Eqrv3w8jg0y2Sd+1AC5UXYl9Iwc82UG5SJImcwbt
         Q58ytwUbYi34uWOnM9wyDJqa4C4oRV3QKkqCNd6pYLqg9Dwq2VXV9ib9OW4ZsIHFtrm4
         cKYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986500; x=1797591300;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lPyVc3ebvtJHkaVnWXdjSOlYnmtQO6KouwrOVrE5Zoc=;
        b=XzdhT/IpsEhYvadR66bDM6zltzbezFGyKgYchUk+XrIRKXvmOu1Rw5gkcfJC6F4E9j
         qF06ln0T21SdEGq3fiZTKWDbfeFdugZui9ToMxGotwWGxbtiV/5dIeJntMFK2soCIzNd
         uY/EbhKnNqiU/19tPPR0liM4moVAkSq8QWnKfeZKBOGwrIQX3XPR/Nhc335J+wVbk/vh
         azu98NutE3mG75kIc9TiEn0YQJfvpideOalxL646kesmbV7/UitwBBR2tKZe0qzUEgWU
         t96K/SGqWyYTjI4uShbHtjiPL2sPdEjFEhVfUIJFne21ErENnYdqXTyWMfCofKkasaiM
         oBSw==
X-Forwarded-Encrypted: i=1; AL+hErFV7oKlynlpy5KxmD1ZqXwE5B5ZocBBQ6nO/UaQ7qrvFSVJ3AIgy80wleNQazbF4rozu8jrcfeHPr6y@vger.kernel.org
X-Gm-Message-State: AB4q+uF+9RTpuzAqP9vcE3Q7HYlVCvB+i8EjOZ/x/66/GlrbhPafE4kq
	lg0EPDi8BRyDb6rlWqmmvYB4DuT750awgAMUmdpBF5DljCfuPIchGnYU0LYapBnxq/15z55QoKv
	6v0oXa1rpga5t5VnCsKMAUCmTPKattYZmzcN1jr/PL3jGp3GzthhjzldyN+KpHCD6
X-Gm-Gg: AZFdTZc+5VNZlQSo56nX15in6nj1tLvxy0iqGS/gBowXfTaxyE64YIF/Hno99nKyDlG
	1bn0rLyZ1rLlaRPMX38VRjPgx7jZjaUGlwX/VCWiCrP6NKDBFoCwYuaRiYPv6shOF9cQF5NNk6D
	TgjPOTvVc+3R2FVl0CCp84Np//gAUZ/ZRoxu86S1Xtily761OMi/y6tKNK5XV1Kx7eNlMbF5ZkZ
	tLE7VL9Wq0RTe3OIK/fWFfFWgLLkLxML6jqDBeVn3N4oTGPC5h9xIadyBPG52a2kCYTExHc7v1g
	tpvZAxyF7FVwutzR897fq6Eda2YratTFLeXF92bC6OUlFB1xd2GZwgmZQDKGxWQ35DOEbmmRLkG
	lGwuCBmsIrVSFfPddC0bcpIjMFWfAujFJRax/+KgadZw7ZekHZCzI3Fe5FmHH6QrvwVM7Cxx1Vp
	0=
X-Received: by 2002:a17:90b:57eb:b0:3b1:ba59:56a1 with SMTP id 98e67ed59e1d1-3b8ba824e38mr1871550a91.39.1796986500487;
        Fri, 11 Dec 2026 02:55:00 -0800 (PST)
X-Received: by 2002:a17:90b:57eb:b0:3b1:ba59:56a1 with SMTP id 98e67ed59e1d1-3b8ba824e38mr1871525a91.39.1796986500053;
        Fri, 11 Dec 2026 02:55:00 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:59 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:51 +0530
Subject: [PATCH v5 07/10] drm/msm: mdss: Add support for MDSS on Nord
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
Message-Id: <20261211-nord-drv-dt-v5-7-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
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
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=1045;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=TPerpE5ONNENjbD0VpPMST3VE3Vhdc5WPReM48stMG8=;
 b=eHxDFo5oKqZc0RxP698kwZsprmIshOLFdg51wXDz6RKCCpKiit6S+TZZy7dLBBHLrYkq2yBBm
 Wpu+EKvCsWLDnkwhc3XYJzGGfP3VuLRxE3hOWlyvc3yXl3UlK4gGIwB
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX8Vb7cidrU4iZ
 NPraMVRG7dpDMqONTAn8vORMO+a5uBNWzf5qiag22LuHje1b40RXVuxcbLLPG4shNEtt/guWbij
 /2z5u5WeEi/TUzmGPfO1qxBl8iBOdEU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX6Ly6iZUSV3Ml
 KFsI0AxoATTrAjMSlYUd4DUsyi9Xy0tlr/e5foHzmHYdW+whNclGVMD66QHWpX3yOOPuqu5L0YC
 IsEHlcAA+XlbCLn2Huf4Xo73Z+R1DfOi5E/8WQgO10fWk4lLRdf/IOyGM+VRls1kIWukYQ39iKv
 tTW2LTjT+w0uWqorfDZdDT19l5xruj2ph1EvxJdZzRJLZaK3oZHa2hfjSbnp2oj1T78Y5nHKcki
 Ye491Ac4DJH2tWS+eF16iFXuHdxkx7KjWlPJpgVKyrnmH/I7DtHSoEnOBdtnTKR3mnl96AdIeUU
 4CHyR0GQ+cCErpt8nsCtfkP8X1qvkOAiC8adMuye+Eq+Hor0ZHtpwqzgVB1dzgGTiVAnrfalaFO
 kKzLTLavvZRPGUvA/EML5M3VKQ+wSoSWGliByXbO3nQF2bCSWVmf5Kd/f1Bz4EJjRbu9m+1Hhxp
 kM1FAYA13+g+dv/zAXA==
X-Proofpoint-ORIG-GUID: XMEnQ4sipbZKOQ0EWq3ASp-7LvtDs4Ks
X-Proofpoint-GUID: XMEnQ4sipbZKOQ0EWq3ASp-7LvtDs4Ks
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bd685 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=ikCT10dxFQO67KJDykEA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Add Mobile Display Subsystem (MDSS) support for the Nord
platform.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_mdss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mdss.c
index 9087c4b290db..90bcc8c28dc2 100644
--- a/drivers/gpu/drm/msm/msm_mdss.c
+++ b/drivers/gpu/drm/msm/msm_mdss.c
@@ -531,6 +531,7 @@ static const struct of_device_id mdss_dt_match[] = {
 	{ .compatible = "qcom,kaanapali-mdss", .data = &data_57k },
 	{ .compatible = "qcom,milos-mdss", .data = &data_14k },
 	{ .compatible = "qcom,msm8998-mdss", .data = &data_76k8 },
+	{ .compatible = "qcom,nord-mdss", .data = &data_57k },
 	{ .compatible = "qcom,qcm2290-mdss", .data = &data_76k8 },
 	{ .compatible = "qcom,qcs8300-mdss", .data = &data_74k },
 	{ .compatible = "qcom,sa8775p-mdss", .data = &data_74k },

-- 
2.34.1

