Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599356;
	b=orijV/4RMCWTGoWX42iGLhv3Deovk4AYzc7EhGwX0aVPERWBQFopbJDPEmEZCwVDvu3P
	 z0iMnVNQFJR+2fdztyxLxXbKhF2vggEMgszpPQb43HKObPOekhEyxwQXIaCySP4GD1xy3
	 ZotD4RRDUTP3fPsbFf8/+YnXETOz/jGhXaGKhUk4vPzsEEliL2LUiHb6tk69yNYAc0m/d
	 r+gk9Ea+8TtiQKb56cWzn+/RoupES6OY3W94J6cwMrjH6qfC/DExMFmXhy6ZYqpFB1f+E
	 D7g4fJMfar40m4NRrIh3j7kXoxD80XCVPLUtLQGR9AziKBj2gDaHbfpm3eiwhj2CeGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599356;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
	b=2yimHsMF9blNiednyxyGMcTtEXKO89cY5JfcC15IfSvkcoSWJ3S2q5adRP/MXcRovcv4
	 EfiXjYDqrwZldiAvDnCuKse/sF2DCcv2mLsyxCPw+Jnvn9h8l9X1QQYz3HVYhgH0qGli0
	 DTP7peiKxHN8q8kDWR8EU+U68TNP6NZSosyK10FN9Pk6hCFOYKEZ664KonmMkk6dgyJnA
	 wdebTMBXNUtOnbldXcIMKyRNuQ5xx1/Rjr6tYdz0uTXTfHx6FhHAZD8P8D0JQ96ItBQDl
	 lFbf3vYE3OaDMU5zgLxaVYnidYdhlyYY6ASc3SjEItnItdZFFFhUN4wf6yQ7MUpyjlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VWOA/8bi";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ElPipMaG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144BF606A68F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 144BF606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VWOA/8bi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ElPipMaG
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICS2nm1633280
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:09:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=; b=VWOA/8biRCLF2Y3p
	j3+k9A+S5OmST6BJOUVPA+Y+BoCrNEixePsp0iAwRWKdi7un+XsGc4Qx4WIliaV8
	OOFuJhTu04j/jOWuBYsKb0WXqCSi0U/urs1V72jKALAZs1KlaUI4Jz+uzuwO/8m5
	Nvsz6rhM794QEOq+0QIT4Q/k0OKJ3YaW7vGoRWY/LwMgzJd0ZiS4p2cGPsR8vtQC
	zw2G0b1l9LUCPq1DHmydQEZ4XNQH9klu5zs3VwmytKh5tOdgjYbDimJ43XrlDUt9
	CBQt4LA5nrLEtAH4dtFB3LW1pww+VFOcxpVLYW39J6c4Fji3A4uOQRpyV1qWnjaZ
	MEtbuw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3r5de-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:09:12 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e119cacab1so1379504b3a.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599352; x=1798204152; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
        b=ElPipMaGpSd7ZWuAaSQTg4TPdIwLQ+UFK2GyhI0Kpp9diFQ92qcmboEm5EQnu4PGBX
         TwHYxX5I8VXiIxJgqGOtwu99H8vHPeTbsunN8l12SyH76K+22XHhh1+4N5v+oHKBLSV+
         j209abyqK/ECruqlmwho5nBa2FM8cElnppRhghIcdZH9Uy98xDEmjB6O4KOOEe7qhQ9Z
         LguQVZsY8Or0Q71RGdpYSHjAN9rkjs7wGnN27WncND4Q9aJhf3EWjs0XVwl+W7tO4erp
         HANCTNEqvolV8FXUJI10HFfO/uHzDSfKcaKOurkFbyc3zK0mXifKpvC+4dWLTWCy/OD3
         hLTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599352; x=1798204152;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
        b=aSBmrRPRKOQeIbW4Qzs4r3G/Hxph5vSxcsLAIV6GB9Hto4iTTwkr2wKTySbFzM1pBP
         oSxue76WZ5JFuQt7V+//HmAohvcsCIPGmdEviVltyRdsodneLjdi8dZoUSE9l/ejv82D
         H97eHVWCrvUxkr2PwMJpd9d0kqFUr2NeGI1KzK2Pzqk5EdWft8MiWTmB20kZJTG2u/DC
         66yS3ycplmDn9VELGteHTq5rmhK6AcaRpxj2/k7pA4r1uH6hrxRjqYU6uJ8zUsP1hYPL
         0STfIUlboLj5LyGZaiAmO6MIVY7myncDW79QTTv0saawE0tAsAT9qRWaYBk7LChwHswx
         0WZQ==
X-Forwarded-Encrypted: i=1; AL+hErGEyVZ7Yecajj+b/MXJHwvnTUSwmOw84v0EBz1EWgDrH/G6bhVM1XHp97DkXrjpvz5Mdap/UtULNGb+@vger.kernel.org
X-Gm-Message-State: AB4q+uGWnEZIwPwWbUmL/z9viGzlDqSwCH33k8eHDVlhgRmLc+SMxgJD
	0HpNRuKCbAHs1BTNtFWRF2o4lxjNtFWLEpbkhOvepOmR5mPSaBvAz2rOdeuJBrJ2CxuCgQlqAGJ
	mu0Vda/cbqrITP/cWKL95DGflCsonfklSKgV8ISh2mVIZGyIGxfnlOShejT54x4fw
X-Gm-Gg: AZFdTZf08lvfJqKRT4e5Ks6riyuHtCh+FfWKG2spCOyXDSE8TEjeK0oVqdG9Wbs6h4u
	cGjxpWUho5YDa7oe4RsK18QsqCF9f0BKIvMWqgJhFnj12TAXToK2E6COfEtYe8xC2kTdV9VPtKD
	G0g6kNs5+KcLXv8HAHozHqmAqgjDFk78fbHFwSI7AqxIRN03yt4YDRgDTT9cDBAcEFw6nITecIN
	DsxHU/Bb8ACSrQxEFrprf8Qjj1XJLrBJEQs6/9c3W6MpU1o+C1GjcfpEk+5yLgsNuZ1OcOTjyBC
	A3lyunU/UDlTBefzZgmF96AVsnI4Rww/sz3R7QqUbrEFb26Blzk26RWToewaYTqq5/BQb6FkB2Z
	7Ql3yN0XC7UxLtLBs1UqdBOOXK2BooEyt9FwOiCZkux0Z6X3nTDwTEvGl+lM/cAqpxdgyzzyTy/
	M/CPi9gYkDEQo=
X-Received: by 2002:a05:6a00:14c4:b0:8e1:1559:8fb8 with SMTP id d2e1a72fcca58-8f20ff3da8dmr4462260b3a.18.1797599351512;
        Fri, 18 Dec 2026 05:09:11 -0800 (PST)
X-Received: by 2002:a05:6a00:14c4:b0:8e1:1559:8fb8 with SMTP id d2e1a72fcca58-8f20ff3da8dmr4462206b3a.18.1797599351001;
        Fri, 18 Dec 2026 05:09:11 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:09:10 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:34 +0530
Subject: [PATCH v7 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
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
Message-Id: <20261218-nord-drv-dt-v7-3-4c8863a69d98@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=1033;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=97GWNP4IQ7JtTDZlSHIiENcj1pqRVEarHw2QvPKT/b4=;
 b=ZC5xuc2ElsKhKXm41ptB/+JUbS71ki4ZN4lrAVwq7mvOGWBL8REqb7u5vcdPGot72Mec0A9VX
 OmbKwG3QaWRANdunFvW7WF9w3//U8StrBMYcjKUyA+RaitQwEEkdhhk
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: mP-2Ltb70o3nc7DthmwwIsDv1SbWJ-TB
X-Proofpoint-GUID: mP-2Ltb70o3nc7DthmwwIsDv1SbWJ-TB
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b253078 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=N1C_6yC1a-OohJVF11cA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX5s1y1RDCd65p
 R3wCzfz5FfMf1NEi64faAUaE9Ja+NlptjNO6bnSNggRxgmCXqhlPHwQW/zldwvX6kqJR5Imj6pr
 wmt+dH8zwt6399zqkq3l2Tf0o4DoJ3MCC4ELGlpDYSco7Y2/mTz8Nd1XQarT3y4xHnyzuSoRGbj
 h3nXfxMZLROWG5wuVCqfVmB44nbszwjUPSdroKvbXQEMZzrkZmZvYVJuWFmwoaeXtM3RYs1iUDt
 qJsFLgzaV9YlzyCrWjqnfmgzY6lzU2yC+zw8ZjTLWep2ZiYKzJTt8231U+CP0KUQJTujAGVsId1
 nqnZZYu3BiBwDE35aeWvLFnRWmGsg90XY2awEgDxngOKsHi+7aXkQTYIUk8wdU55Eu0TcfbuzpM
 WbrLRkCYeuPWwa2RNyIdfBxbk9pAxyeUgk/ndx6SMCLUxvP/Z+ZZHwVC0ymfLwyt+o+j2efnpzf
 74KgvHJlPulfuqaH81A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXwJTJxPq3Q0r0
 BsNKQsbk861yQyYZn4rzbO3BWZnnfGtlQ4a5whhHALxKvbAwoDGlq0myDwkGvXPqWFo9jZJOdxp
 Q90EMrD24Y1p/opiezz4WtO+dYcau6M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052

Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
differences against SM8750 (v12.0):
 - Added additional DSPP blocks
 - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INTF_5
 - Added one more DP

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
index fc19bedfbc0a..a77d3b887fa6 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
@@ -19,6 +19,7 @@ properties:
           - qcom,glymur-dpu
           - qcom,kaanapali-dpu
           - qcom,milos-dpu
+          - qcom,nord-dpu
           - qcom,sa8775p-dpu
           - qcom,sm8650-dpu
           - qcom,sm8750-dpu

-- 
2.34.1

