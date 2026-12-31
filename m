Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693029;
	b=trEAjdfTEx/94Hi5yjtAWJ3C0cRMV4BRwnTIELwOJOmqV46oOQf57+RA+D4lJclzKpDJ
	 t7rwv89tY8oLCd4JOBODlUJcvwBZgKKU6EvJMgZTeyu7zfNSCDX4VCejxZkCVQTE+d752
	 vDTGPjPynrPfxVDIZr0lMpaEPY/tD9mqavXQR4C4fBC0FRXMoLW05eWijmTRFCVsztWkz
	 E/4QviXdZ2HwgO/4JMt52UDOF2CogjEVhgIrZmYKU8ZjKqwM9+hoXNBNw4TTweGt5mgu9
	 dzqbMjr1Gmk8f6nCl+WK38AJZMw9ZVu9yYO27oVASwp5m9nD9d2epLzURmeW5mV68xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693029;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pH5Qw8wgHD7Vg40I1cRFVwFla55nkuraXHCUus+MNCQ=;
	b=BTjDF/9SofW2tgWU48vd93BA9yoELwqcuA/uc2oR2xvGHhEaPRP+nMB0CAmkZpm2TKmS
	 0WtJgntGBSMQVlgSZIJdg0kcS5rFkMT50RmiEOYjCBiKCz5KAdw7cNaca1D0ei6tLC64v
	 BTRnab86MEAUF4UyMKtpuLiwT+eiLfER1ucIIuTOqSemhJogDdCKbzSkG24d2dB50ICks
	 ml0d1HinGdost49wtGFjWZ9ouG9bTkPCUGFby7w9vkVCKotxWKVNFUBEjxAuRFgPpmrfy
	 aWrWMrJU8CJQhdNjeELFdbEgrEdap9Opi3elDhFv4Udhp6E7oH4Aj/7evCYfAji/43g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lKjNmt9n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ajGpz91x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E25606A684
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E25606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lKjNmt9n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ajGpz91x
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26DAm2874102
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:57:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pH5Qw8wgHD7Vg40I1cRFVwFla55nkuraXHCUus+MNCQ=; b=lKjNmt9nIBeM5CmO
	cz76Cr/jZBAQ4f+05YBHpbGDx/fKf9OQ8/DMoC4HWy8+m1qOogKOFZ/IquwauACZ
	j/OPxQvlQsy8AkJYFtY7ZWK4sk6aLLBgp10G6GBJk/zYI0W/VmU6hGW2Qooru3TJ
	iryX2znQXsWUN4X4TKzxa/mXXQ0Ovz56Nt4VNrHIxb1qYAC/I/sHRLpk8KFB1Acd
	DAFyxM9oN/5869Fpkx0P/Yyyf0ZEbf2w4hn3yi7973bi3gYxbjySKGSENAt1z1fd
	2V1vhs2+VvWkhe5ExNzddoq1o6jp4dVFTKFow498H0qI7c0LTlPGd0GkJYHnWkQW
	+1Rc0Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu40ayf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:57:08 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso6153252a91.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 20:57:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798693028; x=1799297828; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pH5Qw8wgHD7Vg40I1cRFVwFla55nkuraXHCUus+MNCQ=;
        b=ajGpz91xsqHkA8jpr6WrD78rrVx064nsc9poHyLpnVinQ4mKgEpTSKCgVTs3KW4I5E
         Hkpwhm3aSG53cJzJaO/j6hleBdQzxNHLiso0oMqQcxi2SPFU7JRbwm5nyV8f5Q88aKS6
         ChYWROiSnnCqO0T2nQ5DBRwJH/N2e4i7Y576p5q/vPYE8txYcP7yuah7ySF+p+T3f5U8
         ngBHBC/YJJc5/3TRI2g/A52BYsLYBW+KhvDflPTSOicPtELogLQh8K/P1DAaTJ3EO+W8
         WXIXfqWacg7MYXqt3UW2WJT0aD7ntiM/+IKHVxarW70Ggn8ZTdtQ8ed7hddhskLkVgAT
         4ZFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693028; x=1799297828;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pH5Qw8wgHD7Vg40I1cRFVwFla55nkuraXHCUus+MNCQ=;
        b=yXVvDyRnfgms2GGCROZ3E21vmxRlfFolWDvoK5RbXQOBLgovnPjyAvrPsKiI6sANrw
         F2avc2y4OYYJJbbxQzSE3TOgjQNtVweV51JvwLH3Q3h6auAfDQBVxgWQDGvAZUPezi7G
         iMEUnvzIF+5khCCSc4+L2FGwmn71XlxaXsav2bnhcquoS03Q399i2K8b23KZKeOO3Og5
         cfJ+kqztiTbs1aKGytZA9VrwT0jsb6F95m5qa0c5FHQb9NyK6Vg72d2HP3EzgDMljG4s
         Rm25Ttd3+/3IZXa4XwmlH37FmOmOKggqRLKBAT7rysj+3Io5q7P80vOx/Y1obVRNV7yL
         Hbsg==
X-Forwarded-Encrypted: i=1; AL+hErGSTzHHP0Kx5Ewgc57QA/doBDnvsUHtPTP1sQFeMoIgob0Nod5H6rwd0rfiKdNVlWTO7NYu8FI5vm9a@vger.kernel.org
X-Gm-Message-State: AB4q+uFF24blTXQijIHeJC+1z3x21blPBW148ri/25rPupva2P4kieA+
	FIgvTNGxaO1m0f/kd9IOn/EUNg7uMN0L7bmcqWZ3qnIhZkxwJCwebNXTJJ6jT6jcLjuefpdAX9l
	YI5I23QedycykkaQ3i3zKO+yEjOBDYOihjWdxi3r8xd31o5VnPYMwjA8+bYW7p3WC
X-Gm-Gg: AZFdTZe3Ql8w1lQAMiIbu0ezQ3EpJlQRMZ5igNVXIWrBhtoCEYoF71eyh+glnKYxfoy
	npesrU/6X8sH8sXRDIkaGeZdMygADSVMyDbsxeMKldB/bE+FPaiVVA3arqPXguHTj9XoyNR7TSO
	uaf+bUv1WyImWhOvtP7nrGRbckymM2ZsWHNtxJspE7ttDr9iNbPLPs0tKlDGmPUf4EXUG9EKMtJ
	lScmcVQpThjnG6AnIjra7It2tX6WRlCnY7JQ+J5+uZvyTPkUoVl755fR2nAPICzb4p39QxPFlRY
	ZBdspXYBRRGKED1sjGIV30u5DFqZu4JF/rJ2unJPEeRqQjSQ0EAn0tzcIvLMVnBEclgigis8Nwd
	/R1sDRIKnfxGq4yWk+L1cjL3kHY+rFyY7l7GliQf2O5o1MEPlsSFNtVHZjv53JR/WlDw20jhdAL
	oXfSPDeDoq
X-Received: by 2002:a17:90b:17c5:b0:3bb:f479:e25e with SMTP id 98e67ed59e1d1-3bbf479e3camr18482132a91.4.1798693027464;
        Wed, 30 Dec 2026 20:57:07 -0800 (PST)
X-Received: by 2002:a17:90b:17c5:b0:3bb:f479:e25e with SMTP id 98e67ed59e1d1-3bbf479e3camr18482110a91.4.1798693026905;
        Wed, 30 Dec 2026 20:57:06 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:57:06 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:26 +0530
Subject: [PATCH 04/10] drm/msm/adreno: Use a separate Gx rail for the
 secondary GPU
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
Message-Id: <20261231-nord-gpu-2-v1-4-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=2934;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=SXtPoAYjug3TpaGfqbZqAbYhalHh3rCgLDga0nvDCdM=;
 b=4mSJ1b/o3zSonW38XcezwxGObsb2lXR/bmik93hv6vAfe+1TLKF1xxeRnJYG2YBxdpUsjTwKa
 jNJakINXiRoAQnSii9BRq6dWMllI6F4MeF3bBKHzhgdgWmEnRW6ktrl
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX+fD8yarWS+Xv
 Wcm39Uv0NqN75Gs2Rioj5T3nFyFiPZXxvgopJaCrEVcZOQ2l6XF1j4H6UbuptB5BmvRF70QZOFB
 uYOv9jpllKRW6B9DcbEBZSG5ICoRaJs=
X-Proofpoint-GUID: KLCkHw2uI3ltYi9qvTRFlH4GTvRu2TJP
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b35e0a4 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=LXkXdlcFWqOJCbLdE9YA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfXy8XZ30uqiT/f
 IDwrSc9J8yoh64XDboOvWL5Oo6IGHrMcJli6p/QBrLsa0Gcr3kvDCAr6vN69U6vOtymFHF/pOHE
 wmLUC/kngNmvlRxiuEK1ANkZtSd6hpGaoXcSIvKX9V3W5FKyYKJB6xuOLa+kV1sCeEu/RAEY2eg
 aQJIe5ckwbYhgQg2Kz4k08dwE9BBAlowG2gY9isLcpcXSvNZvimunV1TeC6fZvZJa0HMwLWNR+1
 9+wNxCNT5QXYF0dBuSmjitexL2mbr8TJqpL2IFXUWr2a9AC+19xu1Pnsc2ESmWC1hpiUZwdXrY5
 lxrkRlIZJqfNk02sOJGuDHU1l36s35SIPaif882szl2Sa+zuqM5QBVXC9h4l2+Jd1hecvUCAViW
 gFnXDwsF3J6tK8yYkBUs9sgsALtjgKCJMpNFdpFvT4Z+DdRDWXEgUm9DxBTgP66bo8csIrQdbKC
 xUotxpPOHc2XUD9xW6w==
X-Proofpoint-ORIG-GUID: KLCkHw2uI3ltYi9qvTRFlH4GTvRu2TJP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310019

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

The GMU votes are always built from the "gfx.lvl" Gx rail in cmd-db. On
a SoC with 2 GPUs, the secondary GPU can have its own Gx rail, so pick
it based on ADRENO_QUIRK_SECONDARY_GPU.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 48f61b62b58a..d62f900d61a1 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1829,7 +1829,7 @@ static int a6xx_gmu_rpmh_arc_votes_init(struct device *dev, u32 *votes,
 #define GMU_BX_MASK	GENMASK(25, 20)
 
 static int a6xx_gmu_rpmh_dep_votes_init(struct device *dev, u32 *votes,
-		unsigned long *freqs, int freqs_count)
+		unsigned long *freqs, int freqs_count, const char *gx_id)
 {
 	const u16 *mx, *gx = NULL, *gbx;
 	size_t count, gx_count = 0, gbx_count = 0;
@@ -1842,14 +1842,14 @@ static int a6xx_gmu_rpmh_dep_votes_init(struct device *dev, u32 *votes,
 	 * Targets with a third memory rail (BX), in addition to GX and MX,
 	 * expect a per-corner BX vote packed into the dependency vote. Detect
 	 * such targets by the presence of the "gbx.lvl" RPMh resource. The BX
-	 * corner is matched against the Gx rail level, so the "gfx.lvl" corners
-	 * are needed as well.
+	 * corner is matched against the Gx rail level, so the Gx corners are
+	 * needed as well.
 	 */
 	gbx = a6xx_gmu_rpmh_read_arc("gbx.lvl", &gbx_count);
 	if (IS_ERR(gbx)) {
 		gbx = NULL;
 	} else {
-		gx = a6xx_gmu_rpmh_read_arc("gfx.lvl", &gx_count);
+		gx = a6xx_gmu_rpmh_read_arc(gx_id, &gx_count);
 		if (IS_ERR(gx))
 			return PTR_ERR(gx);
 	}
@@ -1905,6 +1905,7 @@ static int a6xx_gmu_rpmh_votes_init(struct a6xx_gmu *gmu)
 	const struct a6xx_info *info = adreno_gpu->info->a6xx;
 	struct msm_gpu *gpu = &adreno_gpu->base;
 	size_t gmxc_lvl_count;
+	const char *gx_id;
 	const char *sec_id;
 	const u16 *gmxc;
 	int ret;
@@ -1916,12 +1917,16 @@ static int a6xx_gmu_rpmh_votes_init(struct a6xx_gmu *gmu)
 	/* If GMxC has levels, prefer it as the secondary rail for GX votes */
 	sec_id = IS_ERR_OR_NULL(gmxc) ? "mx.lvl" : "gmxc.lvl";
 
+	gx_id = (adreno_gpu->info->quirks & ADRENO_QUIRK_SECONDARY_GPU) ?
+		"gfx1.lvl" : "gfx.lvl";
+
 	/* Build the GX votes */
 	ret = a6xx_gmu_rpmh_arc_votes_init(&gpu->pdev->dev, gmu->gx_arc_votes,
-		gmu->gpu_freqs, gmu->nr_gpu_freqs, "gfx.lvl", sec_id);
+		gmu->gpu_freqs, gmu->nr_gpu_freqs,
+		gx_id, sec_id);
 
 	ret |= a6xx_gmu_rpmh_dep_votes_init(&gpu->pdev->dev, gmu->dep_arc_votes,
-		gmu->gpu_freqs, gmu->nr_gpu_freqs);
+		gmu->gpu_freqs, gmu->nr_gpu_freqs, gx_id);
 
 	/* Build the CX votes */
 	ret |= a6xx_gmu_rpmh_arc_votes_init(gmu->dev, gmu->cx_arc_votes,

-- 
2.55.0

