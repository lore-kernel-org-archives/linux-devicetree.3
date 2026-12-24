Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092105;
	b=GKsUv0cbOemHLCbZhiBTNErQ6qQb3kSjdgEdiPq2cTXtmPSdb2cvO2Awv+i3UpxR7Fnf
	 JaCLmpuPokHdkB53YEfTbaDk6rs77/5RVHUSB2MUOPFpfiAr0vAu8nxf1vvmtZwMms8FQ
	 gSU0/tUXSBt7RK83Oll3gVfDJgP+A833mpSGaedFJ5w4flad2ymLE70AM9B/7Xmn68R/l
	 txE45AOh/wY32ORVCrjVZ2Y8D9VvsDh4+ZbJbKHAaWkzmd7pOkoN5ASBwa8VmzsQ6AwgJ
	 QvPGmcRfpga5vt+F3FwSKgCPy6QXNYEPrr+ejAoD+t2tIcqHvFqwSrk4LRViVBilBcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
	b=MEL5gllRTGacIQiS7m8g+4UllPbWZl7ZSjqo+bDXJ15UfiYgUWhyG6ZHQcASYdRv5Kfn
	 pk00M/Ni7M+fuBKcYA9vNaAHBzHgqGVmNb+cceak4osSV4gcy2g0MwYLx9gNq13W/INRc
	 AkCEX3ojyVtJFMkA8gNdDMleFofys/TaBT5tb2MEKOM4DmEgBx+QDbJEQVBltl4i+2qm6
	 O++GW2d6R5fONhd9yjpEJNBhGxMLmRZLnFD0h/RnU7BNmJupiIX+MKK1f03nnRpoKqZy6
	 MwADr24cpxj5W+AOJDoviB25GY0cn+UjReVXI3vZdXBfGM0oA2Vp67Vrzq3PqHgCaEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lIGEUG4Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="QPNYKo/C";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2393606A337
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2393606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lIGEUG4Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPNYKo/C
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SbE73860252
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:01:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=; b=lIGEUG4ZeBaDbY48
	6ttZMWwJe4uOg455S4l1mRezaPXB+FgbiiSkRZU4KA3HEieaGqvuHpKgI8cznpGy
	psMDuerr8J0Thsfpd95nyaOm+IshYPywGizWn2maKzJso3d1bPLOF4r+iSpxVegr
	RN/lVFDKwY54qmt8cqqguECW96FqeVFhzHxg/lKnsZOwNuTHEL2x72x3bDJwzif2
	w3TUUk64OWVLLKaSqcl1SeIAx9vEidPKuRqoo3fAiXeNSA+QY7C4vwcmVoPhTuAA
	FunLPwsuXT+A0WokBeQ3U7syEelWHD7fqhv9OL0U3JXXi9KraPzaW61rg4wE+FtZ
	fvAssQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2hfx2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:01:43 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e119cacab1so2108646b3a.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 22:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092103; x=1798696903; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
        b=QPNYKo/C+UTmz89xFaTcDFJLY8ThHSeCX1v9qnxzANhPzopNEIeGhvhKA1IuQ0MuuM
         hq26N118qV05NRQ3yr18E+9yG3f6598OMGn3tcaW5pZMJjXw72rj0KVGgrHaGzWE06iC
         5Gd+n2fPGYQZhEMGvP13Vv59fHrVbqoPCnOAfvB4dVLufatu5otnUJYECXfLXfX8HjaP
         Yt2qMUDYw0DuZv7eijqX8BC/VDCHTO1Y6hORBpNGWDsRaG3YGPIO51LLls8riW2xmvuG
         KGqT0IUfHtukgAit4RsyQ9uXsI2vvNLCU04K/xJcgBo8hxagq14oLeXlibplrmEvM+R4
         QVig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092103; x=1798696903;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
        b=cRCVsESU8dPueruSYNNPkSqKM9qIcaSFcmnPDzlNo7DTUb/uqcCQG+vm6zFF//X1qD
         f0Qq/dVqPmdwsY9xTj3V2JGWh8ZzsFXhTR9AXc0/0J2cU0ttnNv98INukAx+JxbnLe46
         v0hywsfpjyQZCJ3DlR7RYiFV/5Ghx1stpr0BdAK67kL9Gvxj+ktBuJTqOEgVnuxQfvxM
         KvVxVFvcgAr5QG1jRjoiRP09uUnXCfsGOIBfAEaKp22VwhpkWc/syo4OIwtF5kNe0kmP
         Q46xndlnucLY99eXXus/XwRDf7JOb8SdN7ySHbfheE86RsX2xLNBgxXwQJg72RWuhMNB
         OBxQ==
X-Forwarded-Encrypted: i=1; AL+hErHVMvoOZ5N1VD9RyT49gKZuJI7KWmqyCpqQU/xU5HNlNFDKHXgE/siV6AUK4vCUQF1V7qbYuO69Sf3h@vger.kernel.org
X-Gm-Message-State: AB4q+uHoGU27zuM5k6Jz1kJBFwc+u0ocGddZf2HMvdYBM9OcF+c63sW+
	wK7O3lODfXzapxdfiTtOtCiPO3gYtcqBTuJb5gn01qK9lqkp6kLihyTlFW0YhpEmSyAyFY8HSwM
	C+dq1skZQMheEG1eDPUfrEatLM+gFu6dWZ5bdgitjT3isdqPJDcH13UsLJuPLTApG
X-Gm-Gg: AZFdTZex5zbXU5Tt/PaeiRBVPqjm8K8RjHTEmJbG27Rhujs5Aw6Vis61FbMRfnKYYia
	IMEVKymVeAYB/k3Y9TU/wV8yEwJs5++DSw/CD9xyGJDUsPhjf+FAOQOnMLs3wxCPCUAIA8DgFA/
	gETm7eUWeER0PuE7B2Wyqh2QixfwfYYlH5glusrWZ9bkOJgNrqKEVmubJ6JdP1HinH5Sa9H40Ka
	+pJv3H3EEwf4eNhWnICCEbv3QTb3A9vbw+zA1XxFHNa5Y73njV3OMs8Q3JVJFb9XNCRkwBKspXA
	AQASwYhwRLcbRE7XP0T1YKmUP9tCzpj2qYfR1zkaZyERt3As2j/4YxLaVSdc7aAGzWNnb68klCC
	CIjiYw49I4UL69drrW8DTNXfoKZ1zUUlzg4BS12RwSQ8+pCT5lNdquue2bd9TjbARVo+MHLbZD9
	JEtIZpDR39myR1A7d95MA=
X-Received: by 2002:a05:6a00:1a92:b0:8f2:362c:4701 with SMTP id d2e1a72fcca58-8f274e02030mr6812523b3a.36.1798092102708;
        Wed, 23 Dec 2026 22:01:42 -0800 (PST)
X-Received: by 2002:a05:6a00:1a92:b0:8f2:362c:4701 with SMTP id d2e1a72fcca58-8f274e02030mr6812479b3a.36.1798092102170;
        Wed, 23 Dec 2026 22:01:42 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:01:41 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:24 +0530
Subject: [PATCH v4 24/25] drm/msm: Register the DCP backend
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-24-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=903;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=XytBkmrDXXpB22bCBA4FFRJIczZTGJ2tfvMC+hBtirY=;
 b=8WYplz2YV2QCbsG6xZKs5cOCHD24eEExUaFQhq//1nONkQN8oZuTpRiEJJp8teeI5WdutOiBr
 5zvzzCIqB2EAckpsghxiwJX/NT+ORN+zn0Q2cb1GeWh+JptrDP3lI4U
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXxAtStChznWcN
 Ml1JOskxMI6drYWp9uGqodXvXNUt3s4W0P87ysx1pjamakRWFBlpbPFPPFXWirBf792jKeO5DRI
 YCBDbZ0RiajaJNjxqSVXehwDvLlraVk2cVJjBIZLH62j4Kc7ItxaPM40cLXgvQuZ306goyF33Yv
 A/B3Bh3syCAvNsYi4xt/nUEnTd2OJkmqQCtCI0jAwBfmEG/hZAJ6mUlu5QrHx+fLne52QAd/5Sg
 OEevpJ/f/IiEHaufC8RKIwrFfOjf72F70wJO62YBiWUiKoyCLjwi7qgrRea3k8dDZ9hgdD0e4OO
 fWLfrHYKKxDqFcA3R+3OLkryLI7Njl3A3eKvhNzhXq64rtBtlt19y14dX81Z/IoaDpEFFstK8A6
 +elbKDDFSZuXO/lv9LVpybUGPJ6uKAGebciqmTRPIRiIQk5gLKzgA8eslJ+Qj/5fg7yPavmo/mT
 N4zTvpbDiPJEy60vIfg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXxJAGgaYwKkGr
 9GMxxwfY0XIqmYcgLhyRsnudtXxC4/N+8NVcfBgN40M8ZxkDP7mV8cJcCEHcAhTNd+tGxOoQCHk
 7qhMRcHiV42inSivRMIfOwzejwJDHO8=
X-Proofpoint-GUID: OHKd7BpPWLp1qZtdCxsjoUOXnX0cghv6
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2cb547 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=BMemq1xz1GlmVizxLk0A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: OHKd7BpPWLp1qZtdCxsjoUOXnX0cghv6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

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

