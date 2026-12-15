Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341600;
	b=ZkDi2MbVi7Tkiq7utihCPnQRPiUN3gt5eLaPN2XBmOO3Y7+jc2XO5T4AeN5EOatMAi1s
	 kiTAaC2bleXcGNtIom80iWMO7dg8SJzqffFP3oIulOsFJw5vcZjP5/adjHQwTP9cOEBQ8
	 RA4g0f/KMT+Y+n+dVIRnOIWc1RBnI72yuIAnnkmOkusI2sEqqxP75LvA44iGQyzO3ri48
	 fE/Ri0XPpDmc5ThaFyBecw9iReKa7FfVPGiqm/c0aNV13KJTiRAM8iSqv272SNy6s/tR2
	 OWpTdFs3WSaTbgfVsyK1rcz6CvzfjFx2lTMrsH91jQfq7wwPXfN6pzYGW2u87FHYXZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341600;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Dx75q12K0H1sUtNvnkbkXIM4C1Lp59RzB23b6mkKKQs=;
	b=rxG3Cr7f+gK9HGba9w6+6VWUv5lewC9qg22z8A8WswyFdf4JZjkVGHUEh2HEaXIn2HbM
	 a87lro1gPBtP5pyLhNfeC8IM/BjIR6ItYr7V7l6rCbWhOqiysm2pf0xVPZwJVIlq8HJyR
	 en3TQO31EK1vSXg327hlUtdy4rT7yfaqAONO0sWyH3cbt6ZVKJONMb+b/HbYrduLTA9Yk
	 eXvgJFeKanXs/kGpBDyIovHqxbzsuUb8d0jAYuprAA6PI51xkIbHpFxoRTuJtB4liG+oo
	 KgvtCxzgByQ2N5H4zElZ2PS3NgVYWzLq+t/wTxCmF8/Ye/2v8x5zQY04HdP9pqDPijw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lr8Y39MT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QhC1164X;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF734606A695
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF734606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lr8Y39MT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QhC1164X
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Wp8866884
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:33:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dx75q12K0H1sUtNvnkbkXIM4C1Lp59RzB23b6mkKKQs=; b=Lr8Y39MTLZ9Mdbzr
	c2TFy9zrX8SCDNvnFEYcUqWH2y54o3+4CYyNx26s7/pWtmNHpxpLAer53/CLMKmt
	7JFtL5NwZv6Oblp+rDJRAlqzImwQZITuu7H9qh7ovN64qocb0dv3PCIwqm+ztEgy
	VcRyR4XAtMPsbn0bitXjLkQHK8TIwQ6cCkx+zUQkZZQMFT+SXvLgmr5eLmGt8jq7
	ZizGKZHJK05aCRPZ5im20qzrWgSxNmRJCa8XOAKpKvKXR4Vejraql4LlbhtPK0DV
	tYfcz9o+JTGMSfPq9eYMscAcULiUmBcfLRG6Y6TLjwjmAwI4C7UU05G88BFQ1HZ1
	ySCwSA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0a2mt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:33:18 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8eab13d75efso467405b3a.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341598; x=1797946398; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dx75q12K0H1sUtNvnkbkXIM4C1Lp59RzB23b6mkKKQs=;
        b=QhC1164Xt/0eACLeVrFC6opw7W5KvwKl2iv6o0gb6jV37sxUo80n2QqCwbIDBLbuks
         b0NDU+/jMkrEuCLgrXV4hUtjQfyYMtE0MN5YrshVz110DssJMNa6dvu79cJeGWhM5N2+
         nRcej39NZiX8jjbvf+d+WTQ2zcHHsfsD8OxFX/BgJu0UMtRvAnQ1kHf9qvbYMjLfZEx6
         on9gr//e3zuIrG7tgIuFTQ4XtsLA+n3I2mvZIk/twARzxEoEkm7/Cv8vEEy4lbVvP51d
         d+DBMbIWxCJ3sjzW6BWol2kbZxnZO2Bb90eM21vwPDe9sTSGKuE5FPe5oYayLw25Jww8
         WQVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341598; x=1797946398;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dx75q12K0H1sUtNvnkbkXIM4C1Lp59RzB23b6mkKKQs=;
        b=gnnJb9X095QULT+F6Ya50+31UtK16m4M/qmsbFRxIb5jyUMc6NBMbFOsGotDwCD5wr
         MwhpTdqXIpgTyMuwfa3VsTgL+pSSFuCCo/J+WLakIVFIv0T2ric/g5h/5gqe6VDt6TYz
         bJ7fMp91FW8DcaHZNL6OUKLrHQiHLfNqjS7IxEsPqarCcc+1gPzHP05KcAgA/RWNBXgz
         Ai9AfZgyc1VteWJuCTfgycxEF8tZg2YtuVYFEUfR31VDFidsjbjKx85y0VYFAEeuoSXG
         X1zcb/Ba4oC/GvH76Qv7Z0Nb83mlFJJ/xHRj4w7KjZUzs92Kga07oYulNBkaEBj0o++P
         tTIg==
X-Forwarded-Encrypted: i=1; AL+hErHl+qEcyXeTyEy15xmvylnZJaOOKefJSXBO8n+hK4VNEbUPDZpcFiULpxJMGT0QcICfNouom05nPrla@vger.kernel.org
X-Gm-Message-State: AB4q+uH5MkAuPN21ErYRLytUgGpqFexJTiHamDinPstgFclIQnG4E6Xw
	wxc4/VPrPxz2iuk87gNlnylXMHvvh78pzl+uSDvODR1Iok5zlo+Y4kM0NcFP02RFINLMezCNFX2
	nix5elsz30xdN/aOx2kQbFQI57JFcj/pGlZZsUybjd2oXEiPEQ9yfXi+XC8DEoPM9
X-Gm-Gg: AZFdTZf+0LwQEHnT3M8oibUcDkKF+vrelLvIE36ueOlMemPnKAhX2v8EQBMoDzlb5xs
	YchPoxYVUM1zVK+rnkslku05rLcIfMFhHF5lFTRkHHTbtOeb5WI2RHpFMuW1p9kGpnsLa+WlkYt
	T111STny7vl2uxcGJLJz48AGJFI4uPWgJ1zbEsxw3t8eJzxTJujpSMg9hqmsuaR7MCOeZmSmPpi
	S7QHbLw527yqgi0N9fHv/A06IcRGBuRhUfRLQE38WgkOj0lgqZQdWb89tfrcfyw6SlSGvzh1nZP
	Ji6EbUF9D3VdXBoYKfZLP6vmAc8OsQrLiEQWvroboYfi6U/OX+34IR0NpUAfavq6QH2mjpRFdQQ
	jg6jPGg84W0TgfLaS+3KHhPX6uRByWSDZuTtt77GGfhr+/+Cacmkt2SE7Kk91TMLa7n8b7DoSfw
	==
X-Received: by 2002:a05:6a00:1782:b0:8e2:aea0:116b with SMTP id d2e1a72fcca58-8e9eb780a51mr7917826b3a.58.1797341598113;
        Tue, 15 Dec 2026 05:33:18 -0800 (PST)
X-Received: by 2002:a05:6a00:1782:b0:8e2:aea0:116b with SMTP id d2e1a72fcca58-8e9eb780a51mr7917777b3a.58.1797341597586;
        Tue, 15 Dec 2026 05:33:17 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:33:17 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:30 +0530
Subject: [PATCH v2 05/17] drm/msm/a6xx: Clarify RPMH dependency vote
 variable names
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
Message-Id: <20261215-hawi-gpu-v2-5-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=2494;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=LVXR6kiK3zKzVeRRo7F32Q6QRFe+rbeU04EUN3Smws4=;
 b=Kf/iSoewHt4EKqywHBFkliWYxe8birXferlLgRVg53f5HKjnS/FZ0ug8wiGJsH+g6wrp/c3uh
 9fZh6PCLIq4D4JPh/hgOyEwIi9MN06CgW2d7ayq/N2/KZVmf8LDt3Wa
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX+cV9svX4kOu7
 jNECzezuJ1hbMbf57zm/GGe20iVj9Ya2K1XYGNfCNo1isG0wjFFJ3oUdhDyti0DwjpDa2UNMIF2
 kVRN7yfyWiR1cAcEziERHoYqC40OQQgTZxCRI1ZD2QL8V1WoKLV/KWDR0ibNteRA7cqqbFQydMd
 OPGrViYAI+k0T7+3+d7yAjDNTGK89OHZ5okOH/c79BFXkVkU6g/9hemWZVWJNhPgOqiYfZiATTC
 NR0vaEjuse3h4duYhi/PKkCOGOTFVkODndjkyKLCRonna2mwndF3AshDHScwPBEGbDp0VqmQGBR
 tAHupR0+0ehOYmgIsxh1Nx+tpbl5xUNTZpUWKMv8OahJ6X2VpOLEIdnWBig6jCtK/3ar+2zn8WP
 cJHw2mqkXaxS2vmBzfep8om2HoyQqXXq7fR8XMyyotnPqayKGS63NbuI3544pgJoOWqTjY9YMfj
 YNwhmHfecEjDTPQeFgQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21419e cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=a0VKUS6qsCGvuuptfEYA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXzy1AitVkcT27
 krJekfByHb898QsJUBjjpCOSTn01rtBxFcGZ85ALwETuValmjpxkN0VtiGHsbnh+n1Z0JbU3fsZ
 IhQ12AixZ8zYlB8auDrEhNirp4Rro5c=
X-Proofpoint-ORIG-GUID: ZYZfKeO7x70QaZB685jX4dK9iIgKj6jv
X-Proofpoint-GUID: ZYZfKeO7x70QaZB685jX4dK9iIgKj6jv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

Use mx_count, mx_index, gx_index and bx_index to make each rail's table
entry count and corner index explicit when building dependency votes.
This makes the complex dependency vote logic easier to follow.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 868026558112..f620b7d06578 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1832,9 +1832,9 @@ static int a6xx_gmu_rpmh_dep_votes_init(struct device *dev, u32 *votes,
 		unsigned long *freqs, int freqs_count)
 {
 	const u16 *mx, *gx = NULL, *gbx;
-	size_t count, gx_count = 0, gbx_count = 0;
+	size_t mx_count, gx_count = 0, gbx_count = 0;
 
-	mx = a6xx_gmu_rpmh_read_arc("mx.lvl", &count);
+	mx = a6xx_gmu_rpmh_read_arc("mx.lvl", &mx_count);
 	if (IS_ERR(mx))
 		return PTR_ERR(mx);
 
@@ -1863,31 +1863,31 @@ static int a6xx_gmu_rpmh_dep_votes_init(struct device *dev, u32 *votes,
 	/* Construct a vote for rest of the corners */
 	for (int i = 1; i < freqs_count; i++) {
 		unsigned int level = a6xx_gmu_get_arc_level(dev, freqs[i]);
-		int index = a6xx_gmu_rpmh_arc_index(dev, mx, count, level, true);
-		int bx;
+		int mx_index, gx_index, bx_index;
 
-		if (index < 0)
-			return index;
+		mx_index = a6xx_gmu_rpmh_arc_index(dev, mx, mx_count, level, true);
+		if (mx_index < 0)
+			return mx_index;
 
 		/* Construct the vote */
-		votes[i] = (0x3fff << 14) | (index << 8) | (0xff);
+		votes[i] = (0x3fff << 14) | (mx_index << 8) | (0xff);
 
 		if (!gbx)
 			continue;
 
-		index = a6xx_gmu_rpmh_arc_index(dev, gx, gx_count, level, false);
-		if (index < 0)
-			return index;
+		gx_index = a6xx_gmu_rpmh_arc_index(dev, gx, gx_count, level, false);
+		if (gx_index < 0)
+			return gx_index;
 
 		/*
 		 * Find the BX corner that satisfies that Gx level, falling
 		 * back to the highest BX corner if none is high enough.
 		 */
-		bx = a6xx_gmu_rpmh_arc_index(dev, gbx, gbx_count, gx[index], true);
-		if (bx < 0)
-			return bx;
+		bx_index = a6xx_gmu_rpmh_arc_index(dev, gbx, gbx_count, gx[gx_index], true);
+		if (bx_index < 0)
+			return bx_index;
 
-		FIELD_MODIFY(GMU_BX_MASK, &votes[i], bx);
+		FIELD_MODIFY(GMU_BX_MASK, &votes[i], bx_index);
 	}
 
 	return 0;

-- 
2.55.0

