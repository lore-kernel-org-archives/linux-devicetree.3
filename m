Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611425;
	b=CHnQmiX4msolVolNltxS8xjbFoD8eKO4BZKhTo76fpGwGoPZDp5lRJqIH7CyGxWo9+4V
	 UuAfMVsy9IfswjJ/GBiZeNPwZ13s/F3w6ale9BBMv2mL0hw06az6ucj3pVB+98DU3TA4/
	 1AWiS7Bmi4uQSONksjD2oyP/2yH6mGMZD2GPEXlNC9jLcKx9m1ZSnoCku0EnEZMA5GlQw
	 f8CTVymQSBBNN7/J8fY2xlLgLmo/VAXdMXE9wXZeZTrXT5KQiEqbscNXdekBFAI87DN/9
	 L9jkKFVoXP4F1761+WrXE7aNILo7b6EG0dEbkOsWSbLMsXuUzAh7O9OC1cfmAjbXlJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611425;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
	b=zrCAefTQJ0REehIIHsCDWWOHNOO+M0qsctexpgYebJcpr8W6sz9T1KVmztNXDsZVJDh7
	 hzjufFY7LfJDmvquNXAoqai6nLwkZPFVSCojjpHk4ulodvUHELv/6tMEAGmCELwbay8t7
	 38hdwrty4I6aFYx4HBeJslPtc2PpoUG0zeXHzN8XguVpy+P0jaAlKtCb7ANXHtIQYwBKF
	 aN2HNeOy5OU3kHvRSQeGozR50gNB+LlMGjdJKp2KwOaGrQdwkbhDXo4aSdG3SfBBmXWWY
	 WVASf70cbyy50qRKK9wcMp8CvDmz/Vb/cZe9Hh7Pwf6bVDInWWEUJ0gmUAEATMoM7tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JmghmioR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N+iqNRs5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840F7606A684
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 840F7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JmghmioR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N+iqNRs5
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbtZN2379812
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:17:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=; b=JmghmioRfKeVRKuH
	Rll/CQoIIFGZRtVOtpTk8vUYrXTh6FJXFlHI0PMbLYJmcgCk9GgFcVChE8MlSlgq
	+EKKF1l/uf58SPH/6C74tAHhRq62N8BVlnMRhxqaweyex3f7DQdbEtd3cn0MgmC8
	52V5YNOvHA/v1Zkx05sXXkRPjK0UqnYU3gQP67/g/EttX3HC80yuw2lxZzfV2ux6
	I2jiKTBtwIIHGQ0l6MKqT9wCUNM38Lb8thM2P75EwWfuc6IxL2znllW45uF7wooJ
	cT1ilLKdOyoGqlpeyo4ej8g9uLl3cmpnHy2tL7WV4FX7foiTOSu/X4gDItdQLLA3
	p3N+bg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevsnce-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:17:04 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbcb19c339so6531118a91.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 22:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611424; x=1799216224; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
        b=N+iqNRs5TL1zTTuMg0GAtxqILRmFXyYddMlgRKBrqcOLYMaBbMiygRsJlbbPzltJOZ
         bcexC469aB+gkUDVSPGV5dE/ruUMd02SV1CZe0/DPKMPDMm16q+qjPPVIGbWpIRs1RgB
         9HF6DUPerCPp2C3MEOxY2aaqst3QohbSsjUziKKcacoUWd+5ZvhnCFkj0OrPMJvnuuNY
         bSSaT4TzYgDDnRHS1om9xABpI+dnuSZrfTBPJ8Z+I1PIfibsFCFXpf3xKCEqxwFxruEV
         azMJrp+yBNmRaNg8xSawTQYGb2fiGLHn4XEPFPgVytxPy+Ry7zi1f9hQvqaAC5XzV1yO
         cDvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611424; x=1799216224;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
        b=jL0VuQ2ZY8Y7uwVhIIbcF+U0kJEm6i8OnIiIeovPTQ81nhbCW/+vwwsAZ9UhWSHjXB
         jOTWcBCNV3kUemDXY/VSCziV+O/L3dkCmZpiqZyZ3ex2rxz23vSU4b4wjkqLibN456Gb
         ZqdfMmVpMGA9YGMUm0d/7mSx27bv3dQavnEIj0cg9kq/+usizEcXX+Tuxrvi9air6s0c
         BoSdBYaMcvdTgGVf7c0GGl5aIT/z/sSc2Aeski30Zl5/uJC///UmAUnYq5+VUgsDGSBO
         jpwEw7N4ft/WCpgfbDXR+8Kq84GCIx0+HcDZZZKivxFJzRpXHuSofp1CzE9u/b1tdJR8
         pPUQ==
X-Forwarded-Encrypted: i=1; AL+hErGSln3m+K3LHwoS7SuA7YTolzQcJZv/goyZJqVYzTPRCkaOg4G9irC17benIAYHDnNEs/lw7hOrGNh1@vger.kernel.org
X-Gm-Message-State: AB4q+uG5Rmq2+IjZvb44yJJRfpYXdO+GaoBEJT+kR+0uZVBBgHKv5nll
	HJN920aBZRbeTPyTZFgN38tgEATSHPEWlE0yA/RjFf5VFzblsF/l1d/Onrm7X1RglqULG0v9SUt
	rWWGArrpBGlp094Upot4notJsY8vs8i15YOsH+ex30q7F9nZ+W4t9/ZkFdwrO8f7c
X-Gm-Gg: AZFdTZdImEneTr2xElx3m4mZ93qgR6eHG/VK+t3/HYrprkgcZGOFsn/0g/5BLWDKX/v
	RgqR7ZMKUAN4rZ4qKcMnQXxhCwG39HHoimMj8dA7uVXgxVAQCh/eJkbu9MhxRprkT8i60DeHi+P
	0LWgx5zSUOwZrqoZwCxdf+PN7lzoqzotEUvKufVI+BdJ93kKMW2EZesdnkdlGxXqfIL0yuejPfe
	tf9AyNuF00OmCNWw8pYEx5KcB4OZLv9Yr5HY3V8E1A0jWZdClvXNR2mBNQEnUnTdreUpoN/TTFa
	WXA8e0ODKTmaKLzNsj2drzYEO+Bec2nFBZ8JPJuN3r6nRoD1L3TDoUm9xqJS+DUDL021Yyh1x5w
	dBuUcbcC5Zinh02MOgDejOGpD1Gy05P9E7WRgK4z+RD8edYOxM03/6a9SJ1vZtiPf0FKikXdBuV
	KtmnYw/0/oSQuUlJGCzK4=
X-Received: by 2002:a17:90b:48c7:b0:3bc:8d0a:ff74 with SMTP id 98e67ed59e1d1-3bc8d0b0203mr5959865a91.1.1798611423884;
        Tue, 29 Dec 2026 22:17:03 -0800 (PST)
X-Received: by 2002:a17:90b:48c7:b0:3bc:8d0a:ff74 with SMTP id 98e67ed59e1d1-3bc8d0b0203mr5959818a91.1.1798611423356;
        Tue, 29 Dec 2026 22:17:03 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:17:03 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:57 +0530
Subject: [PATCH v5 23/25] drm/msm: Support KMS backends without a display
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-23-a036104d5bbf@oss.qualcomm.com>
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
        iommu@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1173;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=4zvsbHzDiOvU3xR50sPnnab9GszVtSZiEsDSit3TX/8=;
 b=nw6OrUFbSdF1En56O5Ew+fTtAfNC0SrCCdHFgqwO6SL3tezH+luJg5BOkib4sP5akoTy2+vdv
 bz+1VduIMyLBcDJ6ag9kNY3GUHOsClX8No8zL4Yeb70LHV57CsGumDk
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXwcDJjaYhyDRX
 yAAvBqXg6kK27oDCMdrqJHQgz/lgYnCHbw7IDGjcEQe4KO+2/xt9HgTAljcHt54NEUcSfx/yrar
 lbyzg3zkmlHxtzUsX1H1cK6WZMFDjWU=
X-Proofpoint-ORIG-GUID: Ll8kAFjF443gEr0IfDptANgiMU_Menvv
X-Proofpoint-GUID: Ll8kAFjF443gEr0IfDptANgiMU_Menvv
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b34a1e0 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=g9RcmOnx5enkyd0xrYgA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX4cRKABNf6Onn
 XYvqIjzvETGSq5w9rDeuuMArfVrl9Ooelm+KABP2YaPQIy9CgUrlmZSibrmekEfC6ysBIUjMpvC
 kXVYtO3c3urnmvbHun4ZIHhGoEUYgQgLol5mibmSKHPRW1aLFHJRBV97m0dyHY00iYJRL1S2Tur
 Up2sAjTwczfOr8bcDLrmnjV1AKfwTBtmvkEEGEKaLD4+4rqx0wL8sNpR8lGzBcXX1k29kI+AV4S
 4fL2X5VK+rG4e9910PGxvLoVD2flHgDvGjbtXl964TYiQTlP+ESJZQgjw7c0PmE5QSH/Zl/9y4R
 qTGQc+2ck+KT4dIGdiEhB/EMUmSC4L7xxii8FykeIbVVCsi2Vje+r1znmEhacFS39bUMqGuXAfj
 Ljo8hKNICGc15T3FQHjk3aSFRqekhH7Yi9oF/rAgsgfSsZEW47zLczrXrVmp6azJOFiucYTuOAg
 kiLMYQ64U5wAEpt9sGA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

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

