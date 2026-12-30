Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611437;
	b=LtG+0Krv+stlRkpOQdx1xd3THKQbOyzHYsKlj24W7BSGAhdUC/q2ZQhlktwAv3fMqEgi
	 W5ma9LfG+tRDhEaTY8gI8MuH4n8PkCH/HgR5Ur0KV/bYbNHQnjVykD3Vtz3BrmhONg31C
	 i7sAe62tzIrlVBRXC1kxIXz4Fj7aBrUYSMdmXUnCC1Qsru5wdYW77HcEsN6k6iPNWzHOY
	 Gzwh4miolyoWrkocQJNUJBrHKsxXQI9mYRshQbbV1MsmR1RgYlN8LWwaqGgGIW4EvkEUL
	 9p8qiIazF1AubiV5JpqsQNd87bTrXJsMVDrj9CRjZNLToSJ8IsT+GGTMwppCGywXjGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611437;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
	b=2L+u6cbW0rSm91WlG/f4ApUpTdLfI9XVZHXiHdANqaOKsOev/Q34+SVYiCQjvSPzv4Sy
	 QxCZZ9/yE3WAoEtowx6l2W7hJZD4kZc4VgZWK1MgCZGTUqV1cpTrfRLW8yq9XmxQphfpC
	 GjjAWFyb65ypaZV1KzWTsWARmFFGjazT8CaDlw8lP3pTY/26XbMJI2osbLaw5T+zyh4jM
	 OKW9RT2Bm+C3pEYQVO5j2zIa6Q4Cu7NAnwvZ+QXkJUkV6j6sfqqq4EXyuKO19mFxbuiOW
	 hkmISq3dE8nWrSTg0V6rgBfwB1DFpHLfRObfCMOPzY+n5HPAp66yKpzHcV7Sn2ivGeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIlmLPqx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=enMNTUWt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8C9606A68A
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8C9606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIlmLPqx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=enMNTUWt
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbuLb1553589
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:17:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=; b=AIlmLPqxvUPfRHxy
	rZJTvr8xqiPzGd6+EgBEBhG/wyVioRBaXNUldqzfzYay9c55abiiO8q25/SwYGn+
	v2m2hWHktmkP3RAbiFHksr/SdpJfTm3Rq3l+01Hi90t0URq3AWWSnpicbmAfTFFH
	vCZqRmfUHXizaTIuXQwTaN7L4NcxhSygt0sDQGkD1B+OfO3zm2pMUU/8Ts47A9CY
	vS51Hp7h0rBKXtP82FcoyfukCng322qoC5RVXFHMagrOnt8xhRK0MRGKd7iaBjpJ
	oY52vjy/soU1aErdDYlAOsi5YCRzbDT3M6brZDpvoquz5YohSpJ8JLuw5NUoGS3i
	CePRVw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjne1mne-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:17:16 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e119cacab1so5583407b3a.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 22:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611435; x=1799216235; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
        b=enMNTUWtEC6hfiL/NXqJi8FZVLh+ClNToc6dKYrdGLs8LR+yA3hwie6oPxQtUREkkV
         ib0sCI8YacoaI40f2Iim6GTNJn4Nt2JUndnZ6iR0rleCL7XvZKj77/PS2e//to+ABVnW
         GQpw1tVK+O0MBiuiksHQxxJjPFkvwtEVUGiYAOdyHZJHYA1skEirCBTzObVW5XDOUM4C
         2IGU5Xpk0tN6REhkBmpYJBhfiMK9zZ9bVAn0RCYhxBSsVMZacploFRtIh/vBeDIiYVoj
         yxN4PV5pP0mioPaOlDdUonSxeONxuqEikGEIwWlTarzxu0bAvk3STCJNomYPfzHp8YCb
         UsMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611435; x=1799216235;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
        b=Vm4moxev8KOQTnAP2kxknL9OA3WDHDAg9PgNuCQFDruy+eOY5kTCYmYtaxMC907fdk
         M8PcoKjT81p05epT817B5k8HyK1zt1Av8eXyipBss+Afz9qmzhfbm+m/WibeGBPOE1A+
         hWjhDIOnFpXEASPu2OJtVuMJIZJM9I7uXdeSeI6f3E5H1YuCs6YENuNY+xlrCgHoGvLl
         vb/lGI7YRTBTRdUBvilOoPod2FrYYQVC6Wd5oBuEV8TMEXmonUU212JFbOoONeE7ng95
         drcbi9YlFkGhYjNZcMFFibe5SBFomsmeJLWN5c/G2MnSN1zOEQHClSBMcxX9QmzlVKZv
         HXvQ==
X-Forwarded-Encrypted: i=1; AL+hErG8Kg7T+2IqXB/okSRQa0/SLaYAQdSzc1Hg2YOqDGMYbp4dJrXe4e9Kx0YCBIY1VohFp7TK5Fx3JfaB@vger.kernel.org
X-Gm-Message-State: AB4q+uEaQwrPkutk/JFJD/bm9Bbc+K1Wvh141kqTOLnr0vZoWj6tSziH
	lfDamUhhj+V4jSPkKzQi6lro8xp9KTpgFqsGVp5v/2hMv2O4pxWPAfTUcowoR1WqMT5oaZHx1YX
	/RVNdHAmCSHvO9YbvKrfwMseaIwO5k/2Srqr7ewFY94zLqw/7NjrkVDNdke19lVllYMxY72a4
X-Gm-Gg: AZFdTZdTSlc7QLHA6SnF0cdEUVqjbsLvXWwlj3Z2x5E5/fu1Acey9MgLDb6J3cQgeQs
	JQdamaeX7BoETypvtshHJ0ryJeGRWCv67QIjYITl6ErJ238uSPbd4tHIEdvarVcFlXlNdEiue+X
	H3/qaXHehvhjK1Oah8o6xlmgXi4ZLTKmyYqtkWsofOJMZvITVPD+IM+1fZoXhbfFHniiN7989R9
	XyT2HMsIokqVRqdnGeuSlRa++TuA0so1CURGfVpqMr5EnWzHhYMf9NPerGYes80F4MGuQR4X63a
	9Wv5fUzGtahhszcpOT5t3nznZ7JLc7gYMvtUtW/wkh1byZXgdf+mQ/53gahPDUQVVDTV7Mr78V2
	7UC5JxzzPj3yNBAsB4MFA2+YIGcIgnXtGrE2W5aoSlbFERfUk/KUgv0Bji85ojydBjgRdqscNXF
	nSjr7NhW++i03pRNKlkuU=
X-Received: by 2002:a17:90b:3b8e:b0:3b9:c09a:d360 with SMTP id 98e67ed59e1d1-3bbbb48d277mr19283284a91.24.1798611434610;
        Tue, 29 Dec 2026 22:17:14 -0800 (PST)
X-Received: by 2002:a17:90b:3b8e:b0:3b9:c09a:d360 with SMTP id 98e67ed59e1d1-3bbbb48d277mr19283256a91.24.1798611434114;
        Tue, 29 Dec 2026 22:17:14 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:17:13 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:58 +0530
Subject: [PATCH v5 24/25] drm/msm: Register the DCP backend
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-24-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=903;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=XytBkmrDXXpB22bCBA4FFRJIczZTGJ2tfvMC+hBtirY=;
 b=O+PJrNQD8gOWZVL/UI8idSOxPzcoBUv+hthyGzA5yUR279dL7DAxfYzYPB9huetskK0WzENSq
 IiXIs0mNa8NCE+K3qnMbY2WVQ6uruRHgHg3bpo/vghrAJ1d3KZMSikD
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: Xs1hYvWtsgq1YeXbclmC_MhBN7mcuIaO
X-Authority-Analysis: v=2.4 cv=Y/ZtIReN c=1 sm=1 tr=0 ts=6b34a1ec cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=BMemq1xz1GlmVizxLk0A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX7zf5m9Hzm0uD
 I3MVrE/hz7YkOIGZRLVIAYXb3j0lQWG5g/QEAwve2ucwX5mci48VFKilutAzefdhm3oE+Hodv3c
 HlbL+9bkFf7+Yp7+Cz8JpC4TJ8Px368=
X-Proofpoint-ORIG-GUID: Xs1hYvWtsgq1YeXbclmC_MhBN7mcuIaO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX+dFQqJzPFbxM
 JxkzxK/jz02+7tSG8xWhiwxBFQxxGdft3xci0IJCMqbnok5kHyMnMNhW4w1i7HaGHcAyLcEXl7L
 d7uMvQkxd4gJgBWbIH1f1NMZG/WsQuvhtTXoMnIm0dBffUgULuJgpyjTj09s3LeSj/KZPAzBtZ8
 Fw1Bdrgmn3+gcTbhJt0I4U6GJltdsp4sBvdSBr8lmc9kz2SpMXK6Wf4eiwAGTSMHmn/ZKIs4b/s
 A+i6dgB6VeB6K21KQMQhnld1l+tegB8pN1fMGG+YNX/CMIAiw+IrUCRuzG9sd5eHaVPRSu/Ltb2
 +ToNia+t3jqxLGEShQY3zRpeYsfadCSW7qu2lVXkGj06haJQM3fgMyCTyVKpfX3N08GjpwZxF9K
 zFwXix8gVntb3C3h5xTgR+JPJ/KliSN8sgNkP/p+5FhJUGakGVItB2orjMw9SXvsIY6A19Dg00p
 wI48kve84QMMgyepSdg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

The DCP display device is discovered over VirtIO, so the MSM DRM core
must have the DCP backend registered for it to bind.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 20bf751fb360..3dc1fedf0650 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -1222,6 +1222,7 @@ static int __init msm_drm_register(void)
 	DBG("init");
 	msm_mdp_register();
 	msm_dpu_register();
+	msm_dcp_register();
 	msm_dsi_register();
 	msm_hdmi_register();
 	msm_dp_register();
@@ -1243,6 +1244,7 @@ static void __exit msm_drm_unregister(void)
 	msm_dsi_unregister();
 	msm_mdp_unregister();
 	msm_dpu_unregister();
+	msm_dcp_unregister();
 }
 
 module_init(msm_drm_register);

-- 
2.43.0

