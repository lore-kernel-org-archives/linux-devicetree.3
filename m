Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611392;
	b=SN+fevZoBJDsQyWrlUkxb1NDXGJD7GIZ062Take/9xmuKl+aUtw40asgEacEpKCuMPvP
	 rXKLLZtD2ED4OWD1IZFv44VUoHJlGR5OxzhM0bjbd7KYP20r0rU1xgYr4VKXSJhY5JGaK
	 B/TEdfPS3F/ypAa8vSwKwpDjya2moZbz0aAcOt5RG80TBZcPpIFJKfXVcYBtewxYhi42U
	 1oBNZafIoUPBCuURaW9cbg+GcnVvXBoOXdb0ihqNGu8vByrqfT2+78VnvYmwlGxdSuHtM
	 7afScCWeNpilxLnE+EmEPiCZNbqGAWGGE6t8i/GPo66rOGk46LPD/9qihc165FNT+kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611392;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=;
	b=CcW7hVkM4FzQAA4fyUH69wfackbE8ocjIr/Qbi4/ulXUNxmYosY80M9ZyFO/aUQOrFtI
	 BPfzsHRn0F5njarnfWLruI87GTwF7H6ezMx+thESXheywjpRm1N4QjclFqNijshKRyaxg
	 MW4Lsx8e0rdLAREE4KYOyxq1Wekw911koVKaJvyfSdTPywin5TrjWjzqPb2M6u7bJw4xq
	 cRJL32OA80FHjT/fH7HSj7xRf/MrI3S0Yfq2TtYKkKWIdwsB/kpNqvcW8J+CyI0eaGFfn
	 i95jtXbD1AyhvuQcQV8OgPg4GrEaq19SLUv2/5WMoccymf71Rha6p13L4y/U4xHqYJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSzp5auQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AgzHE+go;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09587606A686
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09587606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSzp5auQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AgzHE+go
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbrKe2379719
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:16:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=; b=MSzp5auQq/nSCDqC
	VBxFZIpFbX5CZE6MieCkiqkTfTFAE6NZ4HLufUNix85aRRtTfTvXfHsd+J5q9FzJ
	5zDvZtQ1t9UeSNZIEtv+vCd93tZS0YVh/axxAlHlzvWeROktAPfWwi+0/m3gAT2j
	Bl9Tfa4c8lfKqYO/aqjShG3/SqQ/hCPH+Ec2k8dkNo56RbJouxFI08bpDEsveLiQ
	lysSllcXcoYzYN2GZN8t5jur+vafAK5mbAIP9R3+3OLh1lfF4k11c0HdfBR38naz
	09ykUJ8hUTj+HkTC2SuD+5Jy9F8sRzKLO4T3GqjSNotE9dQ9cZ+CEI1ebYjIasS4
	mQJ/Ng==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevsn99-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:16:31 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9b67a813aso7653882a91.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 22:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611391; x=1799216191; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=;
        b=AgzHE+go9i31xnr0/+pE8/fuyAApgDylyO/RWBKJ9bmwPjkqC3ix6QoVrcx3fs9jlo
         fAv4pD5uPD9x3S+t0uzgNIyvhJcIAN+WalH2PeRLmoyJyVHNBosWmm0ht19UhC9LBZyW
         eqkoU8uXm+Cs50DYxbTEW7f2thnbTzE6UC6b8sNF2I5wMRZsSBr6Tce5GfiJ9x80Qqy5
         y9OSHZmpZICaz1aQphERnJKp2rGKZj58aakCmU3fuWHHUZft44iBJpykuscV1lBGAYxz
         Ft8e1pmEMDX/AP7S952y4hOGo85cYbQd5/gmPLUyDOhkt1qekCEWfp1PwBHuMNYfTrCh
         H0Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611391; x=1799216191;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=;
        b=aL3cx+Mb9BPPx7p70c4mc1FPFwT/lNXhTiXWJt1cCFN/zKKTvpl5shAgcpTek6xBHK
         N1mL3YjdprTD9CnfGYhtlroJUjm4tJIMSgWxYJWz6UPiabPFRZudjKulAmUmTtzJL7fD
         MKukvLLfK93HXRF1Zi8R3Fo9fabzDduHVAS0j2oE210pwki2X1BmVdwmwMSwUzgbQR0r
         GElF9TUyKk5KqjARHgswqK4aUPhLclD/HvM8mzJY+uRG+lRPyDyJHuw/4LHRKXnJ9yb/
         K+6+f61hnAEvc9wk5LJxT1qpIOah6jkZiBC9bzsDDIj02fcTGfG7xh+Yl7lR8S7KIT4n
         9S1g==
X-Forwarded-Encrypted: i=1; AL+hErGYN14QryPQSPnUvyCaXh1iBQsBvQDX0vSVzVZxU64a++ebk8Vz2xg1kNvttsrbJ/55JmXEZalveUnd@vger.kernel.org
X-Gm-Message-State: AB4q+uF8aYoAI3aKeREx0ZpEExDaq5XEv4N5axZMuZwLR7UC+wfPIAOo
	XaE9vN/VTZnYhaJV0tJB0k7uIRg4cH/OevhqtofqVkJm2VGeg7SZJ39qVvOXyz/NGnIvmDf/GiN
	FgU6ODJ6UBuJYUGCJtBjrDJ6f97TSiTQw5FLd7T541CLcCQWaZ9UVjfzt8Aa0TCII
X-Gm-Gg: AZFdTZfYUoHoN8w8Q0lVj34YPO4/QydoC7+6aQM3CalmnJxXfLEC/++SkkUzEt2Rlzu
	fW3aijnnpUXYg4ORe5UO+GJG2bLktGJM0jZXt2KApy69FzHKnaQgEParaeXsOEP0bcJUV1dB1lp
	nCPY191HqYOVfVwU3iIgdosiYaM1d0fofeh1uGiVHbg7hpxtwyhFlnPnhC2q+pk1f8BszH50FMx
	C6CQneTLYjLHIBDoaGBKMBEQzEoKEy+aicjXys3pX4tDjLw3APXF9VneMlBfetXaYjnsvq7xuVB
	wyi0SLxFAXMn1eZbmwgcrLSSLCPy9wS/c8REXJFDL+vh7V8I99PgtyPGE37GjAgl22qyVVyBy4a
	k54GekR8Ua2xK6+hv3xPPZGbz6F2wJZnQUnAT1TQaThedNl2i0X9Xj2r62l49hlrxPE2RiCpuQ5
	kSFCcJB0IDYUGezkgkAAM=
X-Received: by 2002:a17:90b:2784:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3bbbb7daaa1mr20319113a91.46.1798611390593;
        Tue, 29 Dec 2026 22:16:30 -0800 (PST)
X-Received: by 2002:a17:90b:2784:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3bbbb7daaa1mr20319073a91.46.1798611390041;
        Tue, 29 Dec 2026 22:16:30 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:16:29 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:54 +0530
Subject: [PATCH v5 20/25] drm/msm: Factor DRM private data devres
 registration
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-20-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=2370;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=0exBDwjkNFIXdd2pyxVHOxjjOsQ3T20EFLHnEwM9Rrg=;
 b=P0A6LKP6h1YKPmQ0vcLtZMqYAhHNSRyv/yWzHE8jV5YbDXo/l5G1gjy/rGkyee70Puim/WoyY
 E4P41TDqaCIDcBadUszv9VIxC9kRecRUCkPzLjFfzYwxjGM9Ie2scyH
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXxfDsMI8R1lo0
 X59m5FpJzSDqZnqHgWziuSS9U8DWQfKwFJWWT8xFZkmRAtRn0jMvh8MxmIuCquup+0qnDsPrRjK
 Sb/4R2m2lqOen/b1sW08aLId6FetJhs=
X-Proofpoint-ORIG-GUID: XhNi8M4wqmS9OIT_WS-qye4Lc10ulgxo
X-Proofpoint-GUID: XhNi8M4wqmS9OIT_WS-qye4Lc10ulgxo
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b34a1bf cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Btq-CrBZ4dOK8GCVLg4A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX0P36s7ejOpXZ
 hATsLlMkKEpjk2cgzk/xWwVkPdFWv1mmcS+IliHcV90nqNe1RzKom5ZC7UYPMBn1Kcc3x1cPEIj
 l4VdFUHJhRwt1ZnS2swBYlt1uWDrkesUDZKBOe+R5an7Ch+Tvgl4ZhcyIRDOlghMozAdZT3+exj
 ir0nVEQflYOhbupW2gtlLavowE0FXfYGTt2iZvUnt4LOICWOGw4+6AYd+oxh3emyPoMhQsbQq0T
 anuvLC02mgHHh4TChaAa+zpUHl+IjoYzqCSen3wLjzzUoznBkrlDPKX1YYVMo5QVXzkqIEJ1liI
 mNYLKYAnGvEvLiObeGBcA67AJUYuIkcURDy3pbItvE0OGdtOXILqjCfp64IGWfjqxjmMctXNVaA
 H4ak+r9ASH4xYtA4jgA9cbr1Um1juRCIbGRmJhT1cAOQQzbN3wiGvZyWKchraQ8DM90r8EvNbE+
 7WE9y3UTL7ZgCe0x80w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

Move allocation and devres registration of struct msm_drm_private from
msm_drv_probe() into msm_drm_alloc_priv(). This keeps existing probe
behavior unchanged and provides a helper for DCP to register DRM private
data before component registration.

No functional change in this patch.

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

