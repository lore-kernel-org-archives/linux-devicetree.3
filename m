Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092054;
	b=Vh6gxrlzkhzIq5PeJt4h72PE6ojl805lJnDi4ZK+BibFLeVBJvtHYtW+xtX3oc0CNCl5
	 7OOx1yw3vCxHcXH/Sftq7n82tUG2I33dODNFQV2LjjmgQYjNmyMQ6rZnuow1Ic92Wr8aD
	 TuSwl4FaHgmkLsK9HqS382TC7OmaBWyQBsI0oR9LZ2ykam/Zaaw7m/nmSmHMYBdX5J+ci
	 YKBToGRu6uM8vT12PXxwELzzBPPZS6Cl08IkSAe2PUu367yG1gvRz6IY7t2lihdHX2+dj
	 cgiTvhTMhjut2pcMCYk+xgp/8GH2zPsbgIVHKulG+yaOvZkjzzVjAMxjNZ2ved4F3Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092054;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
	b=3+/cK5sdrsGilwoEYWPBHh7W0NWfw3IPoOHOBoNBHJY0t9KbCPJOQSh1KaGDsj6c3yuI
	 0R9Sk4Mrp+aO7dPloHtyCl4bEl+GaoLI1q/KQXthYG+MiCzthxIBfGn/nwxw5E9+q0HgK
	 IAMSA4U12iejbDpSF1B77BzBGEtzSxTaTpgBFQvroeUANiTNDVThVMIm9L4Tfb6SYfEFM
	 0gGw6YxLX7JDaZY3Ok+zc8fyepAlQk+CfmuaD7Leq6cXu2WJm2GH3xdEKb7Wbs0CB9RIq
	 pRwxLPz/8FenKP4KLzoNS9/5Drp1SQD2tSo56RVDQuHVUrg5/3zywY86zKHSjz+4mIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WB/8WdXd";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V3k39Td+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF3F606A686
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AF3F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WB/8WdXd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V3k39Td+
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5Sb142770225
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:00:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=; b=WB/8WdXdSACfpqRu
	fe4riDzHaz12S8lnyloFWHhudl1Shm1VKV+QSdAqEA1BuQ699ZPRo3wYiWCFgvm+
	NCboWVt+3f/Fc1RQvyRL4rwzg9hF4QX88UXTtnMlR+S1m3tsiURTBurOgMNxp6Ge
	SuuUATpVm3wucSWX+uerLQ+XTwf8wUTrPMD4QEAAgzNCNRlLd4JM8IWzRZ2zfrP0
	xzy5Hl9B9RaRZsCCXV6E0YBeIgR+d2Pxefd6jR/+sjpqaOLKDq9s49wAS1S8J8R8
	/RCKij6G1BIFbg+MllAPsmId7BiKXb6ajBW/0pGFAc/qeewYqTncs8QyMFqUS6JR
	NXhe+A==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrd4bu192-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:00:53 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdd97f89731so1496084a12.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 22:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092053; x=1798696853; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
        b=V3k39Td+6q9ApakJ6Q6bNBhmfnT39pIBfmNHiFtWeJnkpHQfotsKva4aSIcHmN68Mx
         xddAkX3f5fXhIlFIS9k8KB62hcf4ptRp9nwHOlr/ndqGAx3zfcrwnV6qL9+IUyBmzCKF
         lrH9mTPZ9Fm707QQAQ1qii0ONh5VvyndXz971lQfiJ0XtxFfWkpjLvihCBT4ySM1rAIl
         g4Y3b3fyrNftXRJWmz7b7bE8r/EAv8dc7eIx6E4XLKlEZxVW8OIzAzo2oPFPB5jr4zWH
         pr6RPX0U7QbXfDqLfmq+P/aOimHOWNnqXnejtuRwRNL+qkLxdVjwx1SmM0cxVRL+TiM4
         GAkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092053; x=1798696853;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
        b=Vz4fvPc0Y7t3yvsEh+rqjsoYsptWcopecjUqa7T/YIw3mFDyPuJBsq9G5bI9B+HMDH
         CeMSuyzjTb9DRybIretTutZPUQUljBc0aNLqKQI9Utrk6RszRL3SHwrxbntSz6UfzJJv
         0U6UcXVgXgwrHfhuh0hmmCk50A+sPZdtMOGU9CyrcwjWti5ywjPJNGIYj9qIuwqVSgoZ
         mnWu8QR2zFpJ96spIBSgzpSQPGgh9dYP39XPhW2r05HVHaVW3nMsrjjrdI2QsSe+Mr4m
         bFGTtEzhf5diiIlZ24LisGnew93zbdJ5+0B48b55sbNjwmCuLfLRTg8lppG4wpoY4z3X
         IOUg==
X-Forwarded-Encrypted: i=1; AL+hErHZAjN8Kvd16vRpmlmUwzqoHEAfNk+yXioxkEObvQ0SaMh/W8RqZhG/odnK+/AlC7YfI9lv3hJK+7Gn@vger.kernel.org
X-Gm-Message-State: AB4q+uGwqqasAZGfUNvcFyXXYYTDrPOpKTt3y0F3r2Fm4Lk7i6ztfz9l
	vHAvspYMi+w0m3diBcn7WClgxjo0E/5D+MAUKwsU9Z4fO0GiUChUccUxsXHIVnTJXR5JfpmpnOI
	inAg9J5LJ8nu3uk95Bg1t+3Xw1NcxBVcvTWlc2a9up2jMfeBPsWmVbpPfh4ZTQv4I
X-Gm-Gg: AZFdTZfWfCBJUNc9MZY+Vfm76+c6Mvq747uv3r8tDedOR5zCdp/oH3ypTYaHfiNYqWF
	JrYddnzyUl8o06Vk7c02x5zs1TDB29mvvekepRMzuGEIyaqPU5rvjMJeS75X8IBLufTx5dbj4Hi
	wbIYv7QC0+aQACsw2IdJM09kBBypJD//4yofV02cYdwBoQyXC6G8oA07bghUn32YqDmI0pYItii
	mMfLFjb+87tzdCxMlBsIfbZcMO9oUKCC8+RofQABJ2XbzGrHcacCtQ3uufUd3SiRiWO1u2Crrz6
	8YGnoXF030//8xT3hfEMx6E9fdgjrAvL6Gn0EYCPWdOPDY/eBBcH7AysNJZcbfL/VdMcDkKG/v6
	7x7hzjZTr7WlwCZnHQjdmUKKhBgtvTkbMIwreEYU9yiUWyiIE17Zmv1v9I+7qTgoH968oSsGQ/t
	E0a6sKokyASYH4TdSa9VA=
X-Received: by 2002:a17:90b:c05:b0:3b8:dac9:d328 with SMTP id 98e67ed59e1d1-3bbadd467f2mr4680380a91.53.1798092048242;
        Wed, 23 Dec 2026 22:00:48 -0800 (PST)
X-Received: by 2002:a17:90b:c05:b0:3b8:dac9:d328 with SMTP id 98e67ed59e1d1-3bbadd467f2mr4680328a91.53.1798092047685;
        Wed, 23 Dec 2026 22:00:47 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:00:47 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:19 +0530
Subject: [PATCH v4 19/25] drm/msm: Export GPU component matching helper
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-19-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1828;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=AjlG6R+6ThUxOIMtim8G8y03J9b8sk//ac0hM7AwAno=;
 b=tUkO+apGqiC1YM2ZVA/Ba/r6hLEKjaYWmSKC97zBCq1u/M6ZlZ9gP2niaSKQiJfYCuLJ42nGy
 Tp1NH2nZGZvCbo+IEIUeYEyGHu0eluIn1/xoO9qCBJX2PpeMnth4jlN
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-ORIG-GUID: w3QiY_hbApg0EANT7PZYBMNArASlf62x
X-Proofpoint-GUID: w3QiY_hbApg0EANT7PZYBMNArASlf62x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXzMv3HtnfuudQ
 b/jY64n4+SwoY3hKfH22W8ljduM5xYlGr+9ng7/HnIp57jK9C0w/NG5iAxYDWtR6eAIWdTmFVOq
 D5CYl0AHCGcOyt7Nu8IMVzxLqWC87Io=
X-Authority-Analysis: v=2.4 cv=ANQlMPdo c=1 sm=1 tr=0 ts=6b2cb515 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=mz8N674Hdxlc7ZGPZMMA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX59/sFrCivY/Q
 zeSxkdBrXBLM8o66b9EvR1GC0oXOVct3Uu4kBJPR73ATvm0eTGRG6ZOA4yrQx+edKo3bVPpZg0O
 Hf9bC9sUOgM9wYV3iA61/PgYlg4G7eKzyaT0xvPgkbDMxtMlCG6pD0ZFEVuoRu0qAET5NUSH4a5
 hojjwIrmsE0I5BfO7Sb30jhHAas16wteeyiiiuAbXvw0jhaudm3giQzRNdKv4x2qqA6KPzpsRpn
 asfzRLLg4s6eALM+o/nZw6EOLLeg8Lbqy0kxiCLgByMwl1upbjDlcYbrz6Xc0ThRuE96rMK06Lp
 pk6+4PwbBRNqKD3G1faqVxjvk30DTfafnrAObTevZWRuQj/7cO96JjT1gdrgpv+oV4APDSCS4hA
 /x3q3eCICzEdM7UxznjZVaEcd4yuQYGiXhzLF9en8WbnO/COmgl+fYYNC3rocE3le017fBvdbKy
 OyzmaTpCzJFXyBXiZRA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 malwarescore=0 phishscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240023

The DCP DRM master needs to reuse MSM's GPU-component matching logic.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 8 ++++----
 drivers/gpu/drm/msm/msm_drv.h | 3 +++
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 42cf102e9fd5..be00e72bc624 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -1103,9 +1103,9 @@ static const struct of_device_id msm_gpu_match[] = {
 	{ },
 };
 
-static int add_gpu_components(struct device *dev,
-			      struct device_node *gpu_np,
-			      struct component_match **matchptr)
+int msm_add_gpu_components(struct device *dev,
+			   struct device_node *gpu_np,
+			   struct component_match **matchptr)
 {
 	struct device_node *np __free(device_node) = gpu_np ?
 		of_node_get(gpu_np) : of_find_matching_node(NULL, msm_gpu_match);
@@ -1173,7 +1173,7 @@ int msm_drv_probe(struct device *master_dev,
 	}
 
 	if (!kms_init || !msm_separate_gpu_kms_components()) {
-		ret = add_gpu_components(master_dev, gpu_np, &match);
+		ret = msm_add_gpu_components(master_dev, gpu_np, &match);
 		if (ret)
 			return ret;
 	}
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 3357c32ffd21..102b855129cf 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -526,6 +526,9 @@ static inline unsigned long timeout_to_jiffies(const ktime_t *timeout)
 /* Driver helpers */
 
 extern const struct component_master_ops msm_drm_ops;
+int msm_add_gpu_components(struct device *dev,
+			   struct device_node *gpu_np,
+			   struct component_match **matchptr);
 
 struct msm_drm_private *msm_drm_get_priv(struct device *dev);
 

-- 
2.43.0

