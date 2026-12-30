Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611197;
	b=CzQH8hXPAoKqOof5gWFLqVU+iMEZpeQQuqOeXyn2Wgr8MRsyHylrqkYaapHwtYRNMveS
	 Bp37dacfmqcqpAX00cYYbJ63Rdx2PbbEh/4SbaQTFF+Crn1+fSE/c0s9cTGTQrlUwYJu0
	 f3VMDt389zTaGXMkNj8XZ6PSdzUui+CJy4SSQxssyVgTk030BsAoTiPJqZChViw/BNALi
	 3WnPnGceZ2AzwT+F+0R3l8uxg7t0Aai3L0q3CyCPk4yOcNe5wq7EA4B/0JbIIgt1+dNtG
	 BjiO9UXswQ1qstjjU1IzVS5Zn67YPxKYOS0f2mwYC3h3BzYKuCNv3QI+GAv8h+1smlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=;
	b=a++F6hZnjtHMK4iMNBnw46a2BIF/K4wE7SRr/8MOf6zpVNAR2m/CkA+s/4Kk/TtBgiaH
	 hnrqsgO6z7CPY0L7zI7ngZELcaPUYvq7ciODQKCiOIbBaD8QPjwk4NyWS7qe2WZfA8bvS
	 MD1YwhYqpYFvcWqFEZSxw+WWjBQYu+iFeI2DA3opnuzuNvxYSuT3O4iY1jrQu/sZwVUiz
	 VRqfQU9XXu7ABUXNh16gtEzG/YIACZuQOedkPHDucSfFw45f4xlh7v8X7LsSqzrBBvRIt
	 veqV6Pt2iIAp1YXLjXNmfrGGoEGmd/FMK5HHVmMBWh7BX4pz61JECd8FDdyh332ieTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cJrBuRJD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M3qYBW1+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B94606A682
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33B94606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cJrBuRJD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M3qYBW1+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbBa33092252
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:13:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=; b=cJrBuRJDVJmL+y4K
	6up4RRsgxZ8BmlQ1Qr9JHTJUeLl2dthjdAZ5DNdmHq6ZfJBAsBTKUtGmQCaWN0QJ
	hJpay01rSwI/I4eu4BPDlFl6VATQt+Dx7KwauOVl2ONSO4OKWISgv9OE+wSmxCsN
	e1u+GGEqrVpMOlSnxHoK0nakc8Q+b97kiVbOPj8BJF28zHxu5eg1mrexS7zu/eTr
	tYWoUm+Fgzd9yxy+x0PARKITcKNjfXUbnheGyI+UVJ+IXVsreataZ7MbbS4Aj1oz
	0uWNIQrvR0BwuGaiEGxPQWbROpBcX4wBXANIMQOzxW7EisbnZBgpiCh1tbUC6IgB
	F8tllw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawh8s2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:13:15 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bce91d3800so496239a91.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 22:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611194; x=1799215994; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=;
        b=M3qYBW1+e6LVQPuqvDUHbN0ECsUweO0G9bcYO92uys9uTLPzc8TvE/p/aj7LdzWS9N
         VANOw4zoPYljSASfUwDt7bzf4BMjTfPn4Q0sk0GsPIyUNazmULiVG2+KyqpcbmgprSn1
         rCFduaGLOLbuaF+cV6L0vqSebkQHO312e/WWfrV28ku72A5Ko9owKNL8d3mcz8pN067p
         zgTCk5bdGjpieTTy2nh26QvqFnaKjJKaLCRe3JACgLC/6J21KLpVLLTpjUb5JRxG1p+6
         +krHp/1fIIJddKUbmQCK7Ak7uJ+vYu6krwz84ipmq138ZVLYPboaI8bZL83VLQkp0SCy
         MVTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611194; x=1799215994;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=;
        b=MTPhnIRExO0MjVoxhhg8Zi54ne0qoNd7EnEeUzktIkoWQiuVcQVIhNTq/iAsinN5IS
         lHuXAH2pUL8XYGQcFoO3w6I7Graca+Vusa0jRylnpKVf4W77NsU/4yATMKJplKVaHh5y
         4cpvlGhiAOAGDw28YCuSdWuX/3SbthKgkOOlq+KZsHiiIyDmL8RA24Oq7ngfExPm3v8x
         LBBxW7qz/q80hC7vDFB/SWoF6LYgYPO0FCpjSjOvcarfxgrQTKCWwM547EfKkZ3uYFkk
         sszjs7ChfH09FKp4b2A0GNlf8hdquuwaxjQ22JkOai2CPSgLZ07smLknA00pV02sPsrH
         lXVA==
X-Forwarded-Encrypted: i=1; AL+hErHC+sKNbFPdUPsHH0Y58OvQ7Z9efyb12VvA+l2FHjDNxpvbhzbfa7o+ko6cukeec9DjpF9FJOL8t9fX@vger.kernel.org
X-Gm-Message-State: AB4q+uEwMCab5oCJP0zxQN+O7XYY4U8EYrbeg03Sbs/BOabcuRGiaDdE
	sYSBIVy4VT/viZvFUoNMRYeVIL9n/m0jhF9ie6zwkiCbyBMxl95YHwnJ6+DIQukWoX81oZIw/wv
	NMLZqMZ9CZPoGxbF5/Yv+nNyqMrc/X5uuxE7N816KQWt9BBetxe6sEN6QW9vc9fh/
X-Gm-Gg: AZFdTZeSQl++pzEh2cp/JOzdVHuIsO8+Tzr5r87q9C99u+5rhQPoaA1PjDWbv2N4um3
	cMb4NWPdI4cFPnTTeikfC6EIJ1WDizBLrnABv/Jb91lcytHhEEfKARcxfp+57Vd6TdWuGWqUnCk
	AWnsFBCMbIyZTwZOwcR6yUeveaDtV1iEysnSRPNParIt+ygJ5KeQFvaSaBz+bmAPEyMcC3ei17h
	xKk4apG9PeYCTgmrbL1DUCAxF4v1y20PbAHzl4X+9v1CkxCTRxTsw8YnUiBswy0JGBFCFP/031Q
	8wbJbdWpjAQp4d6R/IPd8Si19BY/NOwvdba1U32j0Pk6b0DMO5BE1CL7YMIya1C4oORdtVzNQTj
	jtWbRDaPN3D3E/xzQ8npXTYgWP83ISh2VgmBsbPhIvRf9cvA1NsmcPiojTWaJoQ4c1qqQiyY6NI
	JBJst3p+yBWT/0OSjRORI=
X-Received: by 2002:a17:90b:3941:b0:3bb:7f6e:138d with SMTP id 98e67ed59e1d1-3bbbb9d9b63mr19075181a91.59.1798611194328;
        Tue, 29 Dec 2026 22:13:14 -0800 (PST)
X-Received: by 2002:a17:90b:3941:b0:3bb:7f6e:138d with SMTP id 98e67ed59e1d1-3bbbb9d9b63mr19075123a91.59.1798611193781;
        Tue, 29 Dec 2026 22:13:13 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:13:13 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:36 +0530
Subject: [PATCH v5 02/25] dt-bindings: virtio: mmio: add iommu-ranges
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-2-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1165;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=e0Id8PsYYzL03huoOapZ+iECthEFsk5wFvgXRljiNzw=;
 b=yREL+r/AHPrwac3bH8BciEkNSJnXegSL0pirr9ZoRhNtoDbW7FCmfR6HSvdU61EDOOhkgvjbJ
 8wWStl2N+r8CUlXyVBSGjZpB4uKlBFgdq7CHCS6LNIroxQ7Ayp54vyA
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: uYBwJbIaL09SwUrSnSvoKV6yN4rxGfRU
X-Proofpoint-ORIG-GUID: uYBwJbIaL09SwUrSnSvoKV6yN4rxGfRU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX7GXFPlhLgE2t
 bngF61oDYi1LEEpfiJzMwbX77RnEiHv9G7IyGXVKdWV7oy+HJi1EGtoTN27txoC4kKA/g0/FR/N
 p3agaqJYuF9wtZDTjoRkpcEa1/0wlpY=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b34a0fb cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=IZW7KYpaKWbmseoJkFkA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX7HsY5nk3T7L/
 i2an/yMhO0hOilIFqBswz4R+izSJoL8E2T0UrYDAsFxYPFPcbiSEhJyAyHcX9d0j5pT+bfurBfu
 r2yjyRDRPWyZvsRq7qbrUOHq3NbkCDmFLRMRaGy8e860618WfCOAn2/DBz7mbYBvbfDju/dIsLy
 LkVyHtgTKCSruVrl43t33VHKzTXw4c8qrkAks4vccaDoJMc2F+wV+3ECoHQo1XxMHxb99j/m7hd
 urtSFic/1fLhLipDies2UP0Ye/LOAr13VaGL3ah0+jSaqEi5es0RuePR/icwAjW+lJuqW+oDVCy
 NUqRdGyo+oPDKnYnuIhL4sq3hWfMaKlb2VmnVLn8JMFgt06gbjOMg6IcdoazOFDHG587kb3HH4o
 USYs1RxKToplY5DwtR3otPhDYz0S7uMFXJ2auFchXuO4Jljk5Acl2pDQ7o+DnJ7zqwTioJYYX1m
 WNdVGB4eRiptxweg7ww==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

Document usable I/O virtual address ranges for VirtIO-MMIO devices
behind an IOMMU.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/virtio/mmio.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/virtio/mmio.yaml b/Documentation/devicetree/bindings/virtio/mmio.yaml
index 0aa8433f0a5e..3ecc2ba99cfd 100644
--- a/Documentation/devicetree/bindings/virtio/mmio.yaml
+++ b/Documentation/devicetree/bindings/virtio/mmio.yaml
@@ -33,6 +33,14 @@ properties:
     description: Required for devices making accesses thru an IOMMU.
     maxItems: 1
 
+  iommu-ranges:
+    $ref: /schemas/types.yaml#/definitions/uint32-matrix
+    description: |
+      Usable I/O virtual address ranges for the device. Each range is
+      encoded as an address followed by a size, using the parent bus's
+      #address-cells and #size-cells values. The address is translated
+      through the device tree bus hierarchy.
+
   wakeup-source:
     type: boolean
     description: Required for setting irq of a virtio_mmio device as wakeup source.

-- 
2.43.0

