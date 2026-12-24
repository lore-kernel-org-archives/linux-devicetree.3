Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091864;
	b=cf9z3ptitiD4O3qgfCyR/uzGP8uQ9u4RASbEePnLn8eXXLWDfFI8yE9nOym7ugX0deK6
	 C4Up3UC6lbydhlU6nwNJbFHJxmsRkXwdKJLauaoGbEuKG7Uh2si8RBPku+H6ZS9V1Q7yH
	 4OEjH2bFAaNOAfx7guC9dOFcyQHo6qejgNIikeMBipH5OhvEHfa0CuohFLD90G5xr+Ibj
	 XhNRBm2FVuZh+SgATEvYiFd+gaof98GE42vtTDmGASMupC8AsiKtRA+xZfbGqZSyzAXZU
	 x/Th5Lszqis68PPTUkuIwNCiNtBIGsDE6QRjzJev/WH/RM/NJdCdWVx6k/YBeI1N3TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091864;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=;
	b=rYSOdcJxpax0oiUoS5A7kkLiBFRfl7QhDUr9DWi+FVwUAY2vpeN50vFzVI5/UPCe3rZb
	 +0RkNxRX4Gh2v/c5/n7GGQ34B8a1fTI3nMkITwG1II73H5JX5uLGYU8QdBKopwoF4/asH
	 t95t73krP2ayo6KU1/mlztRpE8WWU7/4pTuzHVo7UavxwCv1wdVIJ90WAE85FGNRC2W27
	 st9F125DkHjY4S4pSg4tAK18b66J92Q8Zk4VzSiLR/IQzfawl858dKmu/8y7nQb+iafaS
	 U6HvZgSSinnwfhVnsWKHj/0QwUKilHFCN7vkD03Lz7y9okZa1zS3zK5YGQA+yCk+75A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QNqcSiPq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q8xSe8n3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A7E606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0A7E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QNqcSiPq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q8xSe8n3
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SOkZ741339
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:57:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=; b=QNqcSiPq8RaXGPUj
	n1tliBudGwwJtCxE/laPTRqgzUqoejlPK5u1p+wj6gxcKZiGL52RE201l1ZmRakM
	gOhUSQsGN4QTU0WAPF8zjjdLug21r6sXHR2Lud1FDpdqfDpwTm5XelJcFHG2Ekrf
	emceiCXe9nY6P7w1pHVxUWcb9K25dYr16X+zpLdNwSlq+q1jAxjjyg+pyS7s5isJ
	kdq9iaeB6ueoGi1tjBxZsHM0UXGDliZRkMTNPAifwJZnMyrf/06peLjhur8GdZj6
	NVeCXF4bNf085s1PcHuLjnCiIKunndmVCW1zp37mbzyBNk/tkEYMW9TcI4d06mUw
	gOnpvg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnjbpq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:57:43 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e1b177df04so1899856b3a.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 21:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091862; x=1798696662; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=;
        b=Q8xSe8n3BN2C1Xo/ruWobpN18coKory9bpbtKegXDPH08vzqjUOrLspMZubNp1tM2T
         ZXmZsIO7fni2F3e6vVgO6eksubJKfcoyDOucYozeP8bKLPnSo3g9PYkmSPN0Xb8BV68V
         InkjCkVo4YqrZ3XVLcFcEdv7YAM7kTLcLq/0GcoXNxhZ/L87yBtwNdEeF8TJsYb+sHaR
         vVCXza3i190E8AIwxhJLvgrIf4rcG4Ju9s1fYWMT/Cmm8Krj6wwUyEBW5onmnNyIlTfU
         MJW9Elun34Qftj2bqFV6p4K28pQrMxAtDMjb5/DURVUTVIJHbqmk/ALqV4tuPpgFY2l2
         383A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091862; x=1798696662;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=;
        b=06s2e4Zj1k3FpHNmywhQiVvlVrLqophn5wRBosq1iUT/lEB3M0+jpo7P3AjURZLUCO
         SGLvLd/VHt7qyi9lqg7CdzpCcrb+10E8jQal4D8geOIPrWH7zPAqGeTQYjHzornAeq9K
         TV5a38kN8FXsjjztoAtpH9lilcI+BlRuvLJRZqIe96v7SCdGIKe/MZHt1lkBF1DscCLm
         7+nyx/HtMnyHOlXo2vyd8fDMQNhjPxaxB9S7AyAQ+vWfGZWrUBun2wTdKQsbICTGqbpQ
         GL8L3c0Gd9FItoofYFTza93ZDkwXWJBbzy3lX+CpAyO6EUrlrkxpKRShDuA0Dqera/I6
         AKHQ==
X-Forwarded-Encrypted: i=1; AL+hErFyUYSy8Cj76FADNSurZsQKJCNvdyq5ZMXynhv4wwXd6lwJM1vvaWkPRQv2ycXfyRxjlN9QJ0nXQBTy@vger.kernel.org
X-Gm-Message-State: AB4q+uFQimE6c9i/EE5wIACM1LSRAENpP2hrE8ky5Oiid4CaUY2Dtvtf
	zG1MVpYQjpjIyGFEJeRhow4I0FtS7R/Jslq1wKaO+LhOt22V/+76H+onLbG5l9yDE3MyxM3jhXS
	yQWCzezUsWd8igRN/xldNRvlekKNH5V7GRPb0rjFEuhVdSQTwuOZ2qiuAud0wgeBd
X-Gm-Gg: AZFdTZeo2PlIzTquc2+Q9QonsXLch/scoet2xjVz0smvFLhG1PHikhWNqeZn+v1tka9
	AqoVPc4igUDJFtkoFqCQDRPN2tNK6P5znlomtG3YR7dN2Isg5GPgkdT95uE7wHX0ywBGx9L5Izd
	VxbDq8w2oyen0eTD0sN2gla6nOkDnBucbNPxWCeVU1gJq9R/CzArpByRiEw/Gm2UceCf1tn2zJO
	4qbZN8KjP0SF66c5k8GuXIFZgXjQzJqTtjcblR4Lr9fXeyv0NL925+TbX0bYXGDLsjUnGgSN0a/
	aWZOLMmE008cbfvblzdknLb8k5CovLSbX2wFb0pn0ImHyxNIViAMF1gXyftxMWC0Teg0crLS0wy
	e1zxGiXR8SKMK0c7E5YTELU0vVXnWBkd8PNh0wq439KqhxzuGKz5LDPC9/TXYtBQs9dUMZjqQ/P
	J3UhDxTEbnBZCBbMVpkgQ=
X-Received: by 2002:a05:6a00:189a:b0:8f2:4125:192d with SMTP id d2e1a72fcca58-8f274dfcdb7mr6286414b3a.33.1798091862469;
        Wed, 23 Dec 2026 21:57:42 -0800 (PST)
X-Received: by 2002:a05:6a00:189a:b0:8f2:4125:192d with SMTP id d2e1a72fcca58-8f274dfcdb7mr6286383b3a.33.1798091862021;
        Wed, 23 Dec 2026 21:57:42 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.57.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:57:41 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:02 +0530
Subject: [PATCH v4 02/25] dt-bindings: virtio: mmio: add optional
 power-domains and iommu-ranges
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-2-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1393;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=AoAnXnxGGolysJoiIlDy99yRq1930JTTF0vTJ7Q8vBw=;
 b=bO5fXnfLqxb/QIqpsE98vUWkHAUfT1IDMnLvGfxL7mRxaZL+vLuhK+Lu3e6IJLaaIVKuhGifa
 qpRK+/j9ay3CXHMj6CbwYE3RyVCnykKQpqSjpbhnYl0TmEsDDp0BN1V
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: Cw1N7ED5kwAf3_SykXX4687CyDxCEFPI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXy/A14ZN1g3i5
 1jelSC5aHsBbxyFg1vaW/iJYJ5sOInZuiGG11UAbMO4y9C5p9Y7s/IGgxvZllTTtLEV0iDdFWGi
 DivFkFl0uahI6Vws6hW/AFxX5DWau4F4KYVMSU80RIPQiCLpjKIu0w7csd7g68PHYKanNxHHmej
 +YnFZfzPF2oBlG/p8khjtN1sa6/Q8TwFtut3U93U1ApBy2sEEB0IvJHUSO6RsRVS14Xe+/6fxnG
 nLwEIm1fKJgjWBGBoWA7i0qab7q9o/u/yuMo8Q+sRBllx6hk7DuKCvFCkqqA9+4I77cZOqf6pQK
 fizD91qi2JD6cME9Gv/Aj1pnCY7sETnIzXt5p0dmWjjQpjthpMT/JSelkjSqjYo/AqoE5Qnf+FJ
 v0Kn0juxdpp3ogG5oX4f58HIDfmiNTh+lyeP2qa+IYWVpxpiO/dEEYjgSY/SiekdW0mJxsIIpGS
 RitFbKjN03fOyLsXnGg==
X-Proofpoint-ORIG-GUID: Cw1N7ED5kwAf3_SykXX4687CyDxCEFPI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX+E+cbUpE9qaM
 LZWxv2NilrV9y0fMoNw7/d5zHXimbu+Qyyq3mwvJBAcaNmIhFFka7MS5j1WROAzgT9C+Av/U4ni
 /7MrPP9+YeWb49xG++JCXTv3i0xVVMw=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2cb457 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=x1HAkEAbD1Cq_DHxxPwA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240023

Document the optional power domain for accessing VirtIO-MMIO
registers and the optional IOVA ranges available to devices behind an
IOMMU.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/virtio/mmio.yaml | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/virtio/mmio.yaml b/Documentation/devicetree/bindings/virtio/mmio.yaml
index 0aa8433f0a5e..f71c8487a50c 100644
--- a/Documentation/devicetree/bindings/virtio/mmio.yaml
+++ b/Documentation/devicetree/bindings/virtio/mmio.yaml
@@ -33,6 +33,19 @@ properties:
     description: Required for devices making accesses thru an IOMMU.
     maxItems: 1
 
+  iommu-ranges:
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+    description: |
+      Usable I/O virtual address ranges for the device. Each range is
+      encoded as an address followed by a size, using the parent bus's
+      #address-cells and #size-cells values. The address is translated
+      through the device tree bus hierarchy.
+
+  power-domains:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    description:
+      Power domain required to access the VirtIO-MMIO registers.
+
   wakeup-source:
     type: boolean
     description: Required for setting irq of a virtio_mmio device as wakeup source.

-- 
2.43.0

