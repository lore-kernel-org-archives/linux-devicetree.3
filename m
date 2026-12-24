Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092061;
	b=uZh+L+Bv7QM24MBgpOi+30PSTBckumY5doDEIxwED41kHlXTBalHz24leHifjjNdOebl
	 DGlzRXxxxV4uYvE1fPvHu8C63qX7eakzryczjNlz/8kdjaI0Sfmkf7Mgug7cZv5O2VZzs
	 FfYPrOrc7pMIt0sNodbR9ujiUfNOtOIg+YRnwSQnFRNCQ1DhAHtQwCeggGqfzJjkF1RRe
	 FOvkjRF1xmbp7sv0941Sl3D1Rs06t53+euzE87mLrw15AdhD4Pc4HP6ZL1KlvzcnrcPdV
	 QPZyrmhKQMazFgnbbA3smqDSvoSrMxaLACseg5Lrl6aawKnoWRg9vSXSDQqvRakxA4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092061;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d+9ztPplnv3k1/du3UTb6tY4mh5cOgRmMXywa82o0F4=;
	b=G7Ic9Q5YzeRcZjkEc+jaMXszs0sebChrt57A1JKlPTQbfIWLCNLgLZZ0lHD6wiAtuTmB
	 SsYoGKYfAC1H5MD1T7wkT5zk9K9C1kVvAcl+3kav6OTPYD2slersGNBOf1jEZeZ8qOd6r
	 oLMtvdPVe/InoCHeUhuu4FYqURiJRYkHBITBSEM2rUm4KqK+SjAb5Ayp6FKKTOJ4B8JtS
	 cGYXjyYJiu7EdZ0BDsUE9Z27z+KcE2/6rwA/RrYQxR3zYipVRxELEygBtNMCWkeQ/v53o
	 EyddNuh4m7EWtxExCl6JCbARDYl++s40aqV+feoUH68eiePEDokLNdldRQjWSS8mUyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YMn8yPIP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LpAc0nck;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20059606A682
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20059606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YMn8yPIP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LpAc0nck
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SOUH3860140
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:01:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d+9ztPplnv3k1/du3UTb6tY4mh5cOgRmMXywa82o0F4=; b=YMn8yPIPzRlB2p8I
	+33ZsnjPldUuWmse6XeWW5QveNTyKVREnAF3RHCrS3fYiMnE2HkRXRfjNlT8Ql0e
	okkFLkRdxmx5cnXEMIFZVXVJ3+fqMPxOaiZizphRaEI49XcqK+tCFRXvPkvepX8p
	gvesiUWh1/u9j3DGTYvBx68fsUa1Cv47XBcndpeVPezapjUdsr5+FBkviI94WKCy
	EKkpNyw1U/bXNz3cdIN9ddkp3KH+wBV1medqXuzLVa/r5DnOl/p+mLt/7NfmRpkC
	H4uEea9W7q4JHkYqBVP5MB2anYIEzplhtxymtlJkNNcfAS4oWenpMGw1Wt6AlRWK
	BLYzGA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2hfr6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:01:00 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so1990209a12.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 22:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092059; x=1798696859; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d+9ztPplnv3k1/du3UTb6tY4mh5cOgRmMXywa82o0F4=;
        b=LpAc0nckbm9+HVQV4mqTRUg3YOJJcgEg2mCz1/cd5trtFgR1f42mbDMK0dE/mZ3hqT
         ht/r1YqtBpXmYhB1D4G12JXPeu18pLH1a/Tn9wkbxajkBcA0OBHS1kU5vzW2CAR7n9lW
         lFoT9F0Pmb7hi3KLej9gJZ4RC8iulhbnbiQSIgVZbfVbLRMYzmmIXtptlnP9N0Yxg4UU
         XolejhuO/w7mbleOqJ8EWth5vQm/ME6NnnRwdCy/wJ8L7d3BXeefVWNZfv4sNDGeyaXQ
         de+/dcV7Z3dEg0BZmMnWDAjaF4jnUZdsaAhBScClKaPs6mL2XKYdSQZAHQLFSnlF6z4h
         nfFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092059; x=1798696859;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d+9ztPplnv3k1/du3UTb6tY4mh5cOgRmMXywa82o0F4=;
        b=vdLJH0Sxi4qyAfvNNzHcPTYm6huGfQjECQDYdU5CDrkWOM8g+eSMxBfy2tp/ZoyylO
         lfT5bOVoJEaiEdDqpHu7fV1jxdEibgK/ZbxYs4RypVYeHHZxoSvDsfnNC3Bdze9uYNUD
         uM63qZ4/9HUZUeIjXIyjUOfpqt3ckc+I9Z4u/sHbjEJB7HKf9j+PvHRPdyUyq1PLiRuP
         kVutszkyrRUuOmBjDBzQka0dRMWan0MIZopECwEd1IH2kj2x8xkGYKFQoXwn5WVfghyD
         TRGJvtDLl1cDMieBo7eMva2Cuka4VuHyWmvfPYFTzF24c3fGTmXNJyhhIa0Ihlz5M7ee
         qoeA==
X-Forwarded-Encrypted: i=1; AL+hErGx3YrltbVPGEKO2ensoiTEv/PBue4LLrHNTsc2XlVED4+P5t3w9ms3rXiK+kuKVkbjiixXPo2SMQ1e@vger.kernel.org
X-Gm-Message-State: AB4q+uEeHsqhsNuKfkwYdPZHS4zMaUcQY2GySf84REZAtu1/18wztBba
	8CIbZTW6zutA3XaUjCZV6vZT+KHNk5ZZAPxjUJNg5sktn8P0+1UoqBR99k8tsqTyt4gwRaYIQt2
	X7x6XdkYQk4CtuVVt8qvCjzx4e80/pZO8LSQ2VwBq7hfyOe09YjRkuF2FJDdBOb5r
X-Gm-Gg: AZFdTZcoxYQtwb2Pypfn1ZrARueLxfp0NqcmNeGVAxMPkuHqn5v3XhOXjV74X3Qei5c
	YIob7EJ6SIGvzPukYpH2c0Bz7/R6QYcYR3zLvGlYgs+oC5LqqUuOmTK7wvMrwizfpHP/HlGFZrh
	eMtJXuJmUTLcItQW/KYERFzRDd7/hKuj04fS5I8WH13DDqA3wv0M7pnGCSGrXmoO7R2BX+gKZtN
	jx+zn9IPwQGl0geAGr4SxK9kIMEG5QhNMPB2wPYvznhG4Dr7XW9thank55RrlqBxJUQG4yUyVys
	FSvt/GmZWqET99IoHwGY3alwqmFAps51n8lp8toLstnHbuNo/V3HLzfhOwswTeMpjCPGNT6HbtH
	310Lu83e5lcbonSzjucIVbV+0wso5gBAi/1cpjjAgDmIglPvjgHwsbqxVN8jv+IT3Ruz4NHTABg
	Pt8BKWhXpYwLBuBhD1CvM=
X-Received: by 2002:a05:6a00:2e8f:b0:8e0:467b:9b2a with SMTP id d2e1a72fcca58-8f274d71fbamr6420415b3a.25.1798092058999;
        Wed, 23 Dec 2026 22:00:58 -0800 (PST)
X-Received: by 2002:a05:6a00:2e8f:b0:8e0:467b:9b2a with SMTP id d2e1a72fcca58-8f274d71fbamr6420354b3a.25.1798092058481;
        Wed, 23 Dec 2026 22:00:58 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:00:58 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:20 +0530
Subject: [PATCH v4 20/25] drm/msm: Register DRM private data through devres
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-20-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=2481;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=O/YTaGoGjnqGOKlJ+lEQG/zwaz5pbJ9DN2TVE3Cy1YQ=;
 b=5V4o/N22Q8wQd3sImoi7GD+HFieMUDk81wdEoQp+3Tec41Bfhrluh7lU1LgKWl2s4clAH7F5W
 cmPFi0llEx7Cb8nTvJneGZyNiOibpwpit9CynN7Qo29RIHf1uRapbHc
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX+vRQyKnUY5Vj
 gTXWh3DG52h2tn2RFfgsK0JKQXkwoex0gJLHEHOA73LFg5ImGqAyBbkoSqpLrCY3Iq2eC7FQknz
 c+Ob/S/x83QKI07vaUol3Gubr2Ai2/o9eXBpOEEUVEOaJrRbeie5+78m+B/gsY1ku43+IQ8cTxi
 zYaePbihs9cPCpgDBmFkxtK5Uoc1rt+bMSY4RqSNtOkpabxvV5QhCEZj4rt4u/csKJ0eUCJlwWk
 cNTSRYaEvKjjuFnVX4J13YjyjTOjXYTZ5veLwWmvgDI9GRu5EUGDXqmyJjQ5ttql3BDag2ifUKc
 A7g20iyPK0jtf2ovYpB8tfCXcRaiFYa3LLLbML8DqdWA+aMUK5BrEAHDCjSCud4lZdq+WPX3kJ9
 Evwh5TOB8ejieHIwx+x9gMpgHnrw02F7zgYqeK5fA/MIt1Nq9FbzDeY/Oiw0atlgATgNvL8ZbeH
 IHko0CJu+0R2V6CcydA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX3F8E4FdL0Mye
 cIkEi+ruK8tNY+DiQ2ZovUd777NGj6cSpj1/YO5m0aqSy7pdq3MREIjmvxda5LjmVk9MJ3Kdw8R
 NdB1L4qUdv/cIcTlWCJexeJMB1qKEk4=
X-Proofpoint-GUID: cd0HEflvvrGEosgqSOqdUYfwQQDyMPee
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2cb51c cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=CoXjSYQBkbJwkPef8mcA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: cd0HEflvvrGEosgqSOqdUYfwQQDyMPee
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

MSM now retrieves DRM private data from a devres entry identified by
msm_drm_priv_release. Factor the allocation and registration into
msm_drm_alloc_priv so it can be reused by both msm_drv_probe and DCP
before component registration.

This ensures DRM private data survives component unbind/rebind cycles,
fixing the case where msm_drm_get_priv returns NULL after component
matching completes.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 18 +++++++++++++++---
 drivers/gpu/drm/msm/msm_drv.h |  1 +
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index be00e72bc624..20bf751fb360 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -143,6 +143,20 @@ static void msm_drm_priv_release(struct device *dev, void *res)
 	/* The devres core frees the allocation after this callback. */
 }
 
+struct msm_drm_private *msm_drm_alloc_priv(struct device *dev)
+{
+	struct msm_drm_private *priv;
+
+	priv = devres_alloc(msm_drm_priv_release, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return NULL;
+
+	/* Register before component binding so priv survives unbind/rebind. */
+	devres_add(dev, priv);
+
+	return priv;
+}
+
 struct msm_drm_private *msm_drm_get_priv(struct device *dev)
 {
 	return devres_find(dev, msm_drm_priv_release, NULL, NULL);
@@ -1156,14 +1170,12 @@ int msm_drv_probe(struct device *master_dev,
 	struct component_match *match = NULL;
 	int ret;
 
-	priv = devres_alloc(msm_drm_priv_release, sizeof(*priv), GFP_KERNEL);
+	priv = msm_drm_alloc_priv(master_dev);
 	if (!priv)
 		return -ENOMEM;
 
 	priv->kms = kms;
 	priv->kms_init = kms_init;
-	/* Register before component binding so priv survives unbind/rebind. */
-	devres_add(master_dev, priv);
 
 	/* Add mdp components if we have KMS. */
 	if (kms_init) {
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 102b855129cf..eb41b3d97bf2 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -530,6 +530,7 @@ int msm_add_gpu_components(struct device *dev,
 			   struct device_node *gpu_np,
 			   struct component_match **matchptr);
 
+struct msm_drm_private *msm_drm_alloc_priv(struct device *dev);
 struct msm_drm_private *msm_drm_get_priv(struct device *dev);
 
 int msm_kms_pm_prepare(struct device *dev);

-- 
2.43.0

