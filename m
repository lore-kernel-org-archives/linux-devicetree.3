Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092094;
	b=A3bNSqjPmKg0f2VDU4k8qnM2uAcwU47tlyPDRllFhOMRDQaMdrCz0ndT6V9+s3TBk8p6
	 ExPMH1SbaoWS8iSZP7+aRcyWV/TqeDB93QhrZKqst1YS3KVcDy4OMuL9M3OcsPkTYWcqd
	 2avoFv94K5sziPK/GDpJiUIfON7bizpMy5PuT0uBhl0z1jh3yusp4ejoYRi7ndm7m7mKo
	 2Uol50V2pZgN6p9wtSkybeYDtVNuHXyF2EAByyRyRkngNL9vlzYfDt7vrlQa7bcyGuhbZ
	 pkDmmXoSmkyL+h16NhzqxV4skqUt1VktJ+rzsYJSPYc7tQTbaMbdTp7Mfy8XeEGhuxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092094;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
	b=uai2m13XAVz0r32nDV3YrVCh/x9DctdDP7ubTcZ4O+QPqZaN/Pn7FqYXBbdZ/wZUdH2V
	 bw+rqYhkeW2QC0k947CLRuBwMZ2t7LXoNGRgE/PwqZ6+m5+VZsrT3pHVRgIGxgvcUjYOp
	 FDoIvX0tBw/9x5LV40sFWFBQ8sdohGwecoHo7KVQjfrFXaFdyvYYdk/DhqiRN+zODqJ9h
	 x+sYb+1f486oxD00Ra5eC3nn9Q2TNsSeOiMFNfjJG/Rvkz6+EuJSdtH8NvM5Ql1Ixv9Sn
	 VRjHnac6R6kPETDA2c1DLx/FHVrPO6HkNaDkOWhxwGsPAh9RdfEX/JpJmNHXfojSkJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WpG7H90Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="eFac2/Y1";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E16606A337
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E16606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WpG7H90Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eFac2/Y1
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SbDx3860252
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:01:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=; b=WpG7H90Y8YfUAG2C
	ctWjj9kR9xknMchYsIQJDj2+E6FhrJr3etyPuw6GZSgNBq578HUWU1fpTjzprMBx
	hEaXylhf9GLdKmuRg7x6r5Vh9fiHSanmxbI6NTGwAW4Yk21lnRp9R3KFLJRFx2ak
	VrQIZfHaSCTTr1pJG8attAZ7OdBfp3zeIjdWCRGu9CDnWeGPBJWrTBRdP6dH/b/V
	mCiEDNrZP1D/+9B3wnhKd0WVjxeQOxujIDjR+imKGEE20sN48MyuDVxEnLNY/So3
	4ZT7YKwUWJVqOwR05QR6JeBPXNASpRXAS0jU6HDRotgCzY86v/79FwIvmiGi3r5Q
	klfQlA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2hfv1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:01:32 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f13f7adbaeso2405414b3a.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 22:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092092; x=1798696892; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
        b=eFac2/Y1T7iQp/WZaTTFRbiE2K7AkWOPvlEvxUNtQQIZ5mQyPOC9ADg8DFTUD2e5yL
         wRjQI7+igkBsBd795CmjH7z5qYqHQzcEkJ8J5adPRPtn3ahgVFaWwCHVc6//Uk+sQcSR
         NHi9crVzQKLhalMi9uDYWGmJCdMIvxwyMRx9oFidMcpTeROcoQ3JrYEE6nAkRnAi0c3U
         XossYXeUxKunHucyv7zFQ5qOZOPH/Zt4b/SRXbh+6jRkBFvFCaZ4YdhyZ5wb/5TNIfs0
         RVbpD455lNCvx1pYDhducto5Bb6fftMMkmCK3ExFhYq+iFAA/yd8OuWEKo3dy7XjVfj3
         LLRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092092; x=1798696892;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
        b=s++oxeoEPm7wo9wX1cJlQTscRmQekCfIf8KKxrAMZPxpygGnv0mPkLxtd+OA8cK5uB
         XxhAqS6kOz0qVzPQjdgoTYHHFYspztTXkyDZzKjaHTSA1nBqq/7kLTwcdIO36JzCWCI7
         OE5qjSunEmrniwJdP9+NkP2mNGRTcJ/Zils8MfNd+UY5HStlr3gXujqbrtaSMIjVE4Ds
         urfAtiSWtMV93am2B/O6d474u09M6F5yHsgXbQFg4oi5eLX0RNUDZIcKv3zkXCRSTpec
         28qDKH2DC3wIpYS1d7v8oenBq76D+i+iXrY1fnnmFF6wy40QmWENINEiN485qKZqrXDr
         JPLw==
X-Forwarded-Encrypted: i=1; AL+hErEJ5bn5oEVaktY05OAXgfyZdDCpDfXoXBEWpoKqB8naS4YpGODZgeUGbhpiPx9jcpRcmyiXSadVOyOZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGTrIrymlu1Ih2O1hG65DFIDIOD72FL10fARNh7uJ5J69DbcCGW
	HpPq8Eavm5ixNJUXfDqQbw1aEslATjylzau7J0ZGe0cq2c+2oPMNX6psaLkEa5z5UFwEY72Ooyj
	wGe2Iy38riw/l/1XyG11n9+JC9DOcsg8EMs/7QJRlqPs4lgcpFyeclDZpBbuKub02
X-Gm-Gg: AZFdTZc+248cvLdpmJibIhBkG8Jz3AHk9Vv2Job+j51kxBgPe++ADWLdYO5vxlEc/hw
	9mole0hvEkh9aQxjRJHd+Z+vuc3LO2OlB1JBiFzCiW69rFnz7+A277FrSAPajLYbOCL2A2pguq2
	7P6SRbSBBpd3hiucrOUtUO/a0Xf4TMFHiC8+OBUEgy79nlgwP2l9fT/MG+DJtwzXq8CWY+FOh+p
	D6lGlTWMDKJK4Sh6CADPoxaRtlcwoRDPsjsA/LOSm7AM5X8wm4/y8YDqxd1xR9mSc8iuUBjtJhT
	4IIed4OxFoXfZ52FzUL1M+VGdX8pVJTJWsEiGI0XCBjtL9bJH9uIc9xFHS3RddQI/7priaoigUi
	qFEucJWZBNPWaPvahUo/5YuKz1PZRc2zKTLCX5I06/Tt1tOaxvJwtBOrDiZjAr4BGQQ02VG7rkv
	FcJfiaQIwk9Digixndwh8=
X-Received: by 2002:a05:6a00:a25c:b0:8e1:227e:1b99 with SMTP id d2e1a72fcca58-8f274d916f3mr7415042b3a.35.1798092091949;
        Wed, 23 Dec 2026 22:01:31 -0800 (PST)
X-Received: by 2002:a05:6a00:a25c:b0:8e1:227e:1b99 with SMTP id d2e1a72fcca58-8f274d916f3mr7414980b3a.35.1798092091382;
        Wed, 23 Dec 2026 22:01:31 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.01.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:01:31 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:23 +0530
Subject: [PATCH v4 23/25] drm/msm: Support KMS backends without a display
 IRQ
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-23-cc623f1deaa0@oss.qualcomm.com>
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
        iommu@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1173;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=4zvsbHzDiOvU3xR50sPnnab9GszVtSZiEsDSit3TX/8=;
 b=wbey5voIBOq28+scqWCpI6KI4y/6ihaGkxvxGvAqAtdtp84NOBJu6uoyJobQUHK/sl2Th4XcS
 7LuIOOMPn/BBfDY1trvcVfiawoSsf8wWYN4rMA3uKKpj8aFMZZ8AyH2
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX3vZHmlJhjNa4
 M2efiOpxtkx6Ur3oHR35YHI29CqW2bUovIfADgcM7y3doz89I/8SKv3qw2j9IaI9fyun0xfJV25
 86vDFkzbmqCwVVxXARLAZdZ2NFAhHaak7CyUrT0RR71UXttzOQ/y3Pj7OLwoS86cqdnj32VlNqB
 ZaQsia7pUr4F9sD4wIDkVBTD4rv1sr83q1Ils5nXbzdp+2TEVpk5bJ4wN+GV+dvwc5tmEGfK9zZ
 69cphEvUCUJ+n7B+n8ZNUf42kO2XZOae248PbBh1UkANflMdvik36jd+8Y34NAbWx10WMRi+0H0
 qR7ZKWMw3ZZNM2QrSA1ZPWDPtssMxo5y6/LG7KzuXfDAe+cL34FD0PJgpqizs8/AM7KEPX+sDqF
 Wd97QzVddwwJujgqc+N1WAvHrnXb4u5ExZXVh/y9ts7i0mDuSSczrlhDyE+wtE3F8uzv8stRfuq
 JnCAqiQX4aL7VDRkuwg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX2nyuQl3cXU6i
 NGdDNfqLJGRVKN9HDxadGimDFmFUkw5Vr4SdtX7p/uYjn8jqj5g3ZrfWbXnvEGi//gs4B64R5yS
 i2BGtgJH21XOGZshUylI2SPjKsj6p6A=
X-Proofpoint-GUID: -LDoCOYrVQlKrbGEYHIzoyMDKzgn7mP3
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2cb53c cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=g9RcmOnx5enkyd0xrYgA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: -LDoCOYrVQlKrbGEYHIzoyMDKzgn7mP3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

The DCP (Display Co-Processor) KMS backend receives display events
through firmware over VirtIO and therefore has no host-visible display
interrupt. Rejecting it during common KMS initialization prevents it
from using the MSM DRM framework.

Allow KMS backends to use IRQ_NOTCONNECTED. DCP receives VSYNC and
frame-scan completion as asynchronous HFI events over VirtIO; its IPCC
interrupt is reserved for power-notify acknowledgments. Existing
IRQ-backed KMS implementations retain their current request and
teardown flow.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_kms.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
index 9fa770db7a48..5b57f2ec77a8 100644
--- a/drivers/gpu/drm/msm/msm_kms.c
+++ b/drivers/gpu/drm/msm/msm_kms.c
@@ -72,7 +72,7 @@ static int msm_irq_install(struct drm_device *dev, unsigned int irq)
 	int ret;
 
 	if (irq == IRQ_NOTCONNECTED)
-		return -ENOTCONN;
+		return 0;
 
 	msm_irq_preinstall(dev);
 

-- 
2.43.0

