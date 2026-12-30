Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611185;
	b=SUvcuPM5Vem+H77BZYMey8Fm5+jfaGyp98o6Mp6bVrsbMq5p1i57785xbR1NcDOup3wZ
	 hqnEdcIoEmZ8GQn90rcZS9WsE1WDwCKMwKRb7P9GVlrRwH7UXhamdNaIBs6UriazBnqYW
	 nAyN/yZ/e4nwTGwHjwiUV8Lc5V9wDAMBzds16sSsoNFbA8/9TxIsWq1pg6dmwrmflKNmZ
	 LP39hXSvJWArjLkkQv7nXLFH8ezM1DIcbOGAjwWLJKKZmTU4+eWeUCqHs+sMgkRJ0oC4I
	 /Cdhuq0l50BoxKSkbBw3+xTyme/aFeRWu6PrG9AMeTM0ADol/FVC10cHdk+48hlV0aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611185;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
	b=5qKIOVk6vXg/ydlAGiUaXJH3tuwhGf3AFjads4lxHZbeG9YxfjSwufYSZgmVT5uFKMo0
	 nWwTOGxh3Z+ww6onDaN7xCpyawHasucfHDivmUtCqefqWXcD3Q97Ohj+C5ImUUInNfDN3
	 XKz+ujjSrXdXkQnIXbgqPnzYqFvGHHujTL0M8KyiRtJsunFPeUBXG5zmoOro17CtSKwOP
	 lJaDRHJ1lGNkJMeu6ZgzEeo+kyaj7f4Fqgp3CUkQfifD+IGlVPJ1NDM2+fP7YuOs6bpaN
	 mKwY0HkuJSxutp35DU1l58ht26v4ZFPXC2P7WBHJV2oDFCzcNmY+QDc1CQ/bcUnsLWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iWfjRtS6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQFtnY1o;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 312CF606A335
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 312CF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iWfjRtS6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQFtnY1o
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNb1KS274788
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:13:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=; b=iWfjRtS62+ei1Y92
	PBFsxncUj8YsOrTmnjFrajnRxVHtEOPgBDhpUbKobdPYjTjYjp9t5JxXwgFZZ18M
	UzOHhB7kc7Nmyu09dPQXV+U0TdjvaeBeARVszlJdGzCev4yyNnEtfclsvpVr0Rj8
	B6vK4805xKFwJY01Vjw8/BY8LFncdWl6RiIUVcWV5vhBBVpXZaIOtDQO4nKYSzfB
	p7skjF8mQgQ7iFZQcy0jryvA+b9bupxi2mMH93tFmIwSDVcsHh6bQ4311w2TWMw/
	DK/M/5TCuVnxgFty5kIxST31mYFbWz3KcF+KIOXHlP1NM7eiKPxxTMZZKoLB1YsK
	KtwzCw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn89me0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:13:04 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so4505555a12.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 22:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611184; x=1799215984; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
        b=kQFtnY1ovylky1y+VOraBtLpwM0qaMMhwitpEMZvCu8OabTCzbdwIdFlsoEqcAscMe
         HDXIFIpWlY/InGY8uCiIJ0vfxExewMhhxeROff2PWOk2tKp20Skv/HgR0+a1rwUgdOYD
         egSmAd/XfauuBx8PYcMqKzDmcwJidYrhOkypSKlmkmE0aF1cx3C1rvUKaUO5Yq670YbP
         sQ159BJLreBtVTSy3Uvw8saq2POjEWWniJp/x5trwxt7L2ECVzgy6IvlELj8nZFXItQs
         Vz6Pwy7DcjHdQPKO45xjKN7VY1D5tqZqFBgyBTZ6toVZJgDq0p656BHnyVsohCWBF2ZJ
         Wgzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611184; x=1799215984;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
        b=Y+HokjlLAePvh+hAsvMv0utfN1zw9sGaXOPBUGyKX29rxacJ6QM+YwlYA9BjC7tipb
         Ueu1prQLTzKr9unGbuLsSaDDW6tw3QLCMVsEk0PVAhbmN2wbvjVgrAN4o8LGd4yLLKi/
         vqLQqlXQv0BYBsDKffQJkBk4oI1kKhF5o7Ug5cjQWnOKQtAmwh8THD6bWZpjaHO5sYg7
         mCIcHk0TCBarT2rYuOt+T3YVuXhqRjX0xqma2usHji4juypkl9lZ2e04xxBi3mXT5jvd
         6RUw88GxIOhu3HP2xx3d9EwA8WCYcXWrhyrgXPUqREAsB0ZDA16XNpYX9s4rCFtbLKX8
         xcZg==
X-Forwarded-Encrypted: i=1; AL+hErGS1bLUHhXJjQeKg4GFI+UyqRjE6te81Jop2Q2Ys8E0FcNZVTQOgLsWmfjkfLoZgpuXoh9CBUKrLWMh@vger.kernel.org
X-Gm-Message-State: AB4q+uEnmZU95L5oWPW3/BfZ735vHwkErJEGwSptZDPhUv9De08q/5Tv
	BYhYsreX6xTDZxYyTfpDfBGKjRMCEuQ1i/VUcvE3RCUUQSiw2jxL8NPXheNcLy8Nr2zypz1XbiG
	RiO7j35NaFNOCvmc83ojUd4rEMBC6fs7FQstGt7rwrFtWqzqySH5vsqrfjI9XghxV
X-Gm-Gg: AZFdTZe1UZLASuza7H09Vv706zY8fS1WWnCAwnXKEcf+x/iuG4onp6LFQUZ4lK14xxw
	z8Xltmyo1MK1N0bgAMsH3aRSrf4adNa2GbhfEHk5AvYLw1x1ci3vpoQldvt+NO0yZ3kw72UZlp7
	exGALB7YaZo6GXjzwKuQwJvNfvLDbr6L+FnqRogxyqNAUhx/XlflwkmE2C0OsHw6wv4qnC4bbFJ
	iKWR+EPtVi57pO2HZ4iGuRYPao01SceCqW6lN0OgyLAv/I/VdjQcwIFMwIkNbFwSrSxR9mLD2v8
	ZP9taZkPSbpZ1RBVUk+4k8nK9zIOLyBAzFgwD8zKmXePSqVrkvHMGctONw3v0NAe5MsqqN7u/fC
	0WYHmxFRXDWSmJMNs07pqv5ky3vMq0gYVI6CuBWe9mCnUqB+dZW3Su2fa7NnRgSi7h9S9VB02FA
	rnA/rd7rGifsghowquq8c=
X-Received: by 2002:a17:90a:1657:b0:3bb:f590:adc0 with SMTP id 98e67ed59e1d1-3bc2105459emr10315656a91.54.1798611183517;
        Tue, 29 Dec 2026 22:13:03 -0800 (PST)
X-Received: by 2002:a17:90a:1657:b0:3bb:f590:adc0 with SMTP id 98e67ed59e1d1-3bc2105459emr10315621a91.54.1798611183017;
        Tue, 29 Dec 2026 22:13:03 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.12.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:13:02 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:35 +0530
Subject: [PATCH v5 01/25] virtio: Add vendor-specific device ID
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-1-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1122;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=GarfczuQMc+vTCQFOwF20nMoLmGibGyTdxH8fgzaj4Y=;
 b=SwmsF1yrQlQh1psOqDsZvkhUx19/jPxadq+uN+ggJ/bG1ejRFwpRfrT5TydfWX4+ndILRzCZn
 0EztJ+axu1hDlty9hgXzgJVdVaQSbXH8qU3AGp9f4ct3AX2Zy1qr+S1
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX0jzxRo29LM8y
 nzkAJqzYVkEbOgDHrL3ZDthENGdrN9XzIsb7BbIiTI4ktW1QfDYrQRDDZ+fwYRlGxMKrKPVmT+1
 vE1bwvyyw7HiJ3m7dP4nq3oM48qAwMz0xPA5V3e8wTB58XWSsnPZjGatLvdrCVD+n8xyZGoqy8B
 we9dotpcOt0Rej0hADp4ovXnTJ+RyfUl+dXJ3j7KHUVzBBTZserqIvzGJfyaE0r+a4Sxv3WEuqJ
 O4ItCJyZC5RcEQZR5JR99/Fn9bY7HJ1ofa2GcVtoJE6t580AdEJ5A+EZosOTY4JedHrMvLFxeXR
 N6N04lGP97TI7bL6CAJ/IksgjbScb86pKg3FXp1yFpHEHcrwMh6rUD+ELIYiMW9THmsloj5qf18
 kh7TRjEgQL3VOgToreK3ddgo12Y/eyWc0iSoMpxPsr6t8En0TI0/0NmX8u/tZFzV86Pr2fb9vZY
 eLBoIveelxHvVF91qOQ==
X-Proofpoint-ORIG-GUID: q5-zvh_nnw4XMd2ZBrqbSsr0vPULSyg7
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b34a0f0 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=Gva-buRrl8eeyeTSwpAA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: q5-zvh_nnw4XMd2ZBrqbSsr0vPULSyg7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX4T3wu+UwzV7c
 C8PB1U0eecZmX0tC9PF43DPSr1WJIFUnEvyzxZCb72HzonbRTVCdLqTXm4f8jNyMXLPa+em0J42
 xnSDG6aZvReZJaeaGVRgm6KDivmIIZc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

Define VIRTIO_ID_VENDOR with the proposed device ID value 52 for generic
vendor-specific VirtIO devices. This allows vendor-specific functions to
share one VirtIO device ID and be distinguished using their vendor ID and
platform description.

The value is proposed for VirtIO TC allocation and must not be merged
until the ID is formally allocated. The DCP function driver should match
the generic device ID together with Qualcomm vendor identification and
the DT-described transport.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 include/uapi/linux/virtio_ids.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_ids.h
index f9056af0c622..9a8b6a6a03a4 100644
--- a/include/uapi/linux/virtio_ids.h
+++ b/include/uapi/linux/virtio_ids.h
@@ -70,6 +70,7 @@
 #define VIRTIO_ID_GPIO			41 /* virtio gpio */
 #define VIRTIO_ID_SPI			45 /* virtio spi */
 #define VIRTIO_ID_MEDIA			48 /* virtio media */
+#define VIRTIO_ID_VENDOR		52 /* virtio vendor-specific device */
 
 /*
  * Virtio Transitional IDs

-- 
2.43.0

