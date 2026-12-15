Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341583;
	b=p1RADYvUjUpptNp0fdRtgJKJcW8TJHO0eV3G2/jAzjfKM82vMDtj1OJ/tMpX7y8/Eul9
	 BW1jKBfZqJejzQRT6M6lTwDRdcj1g1z44YEJ2JC5URevPK25eroM55o14HNZvGXZr3Pc6
	 iN3Da8e0EdKSIg1ZLSU93AP/x0vQ5+Jd/epAncBkgUhxH4qbMkiROE1+3eY234/zhfhNb
	 ZRv5QPrhhgDbjjjFSzcu3a0N3bB3zAvJeY45GeeBdv8M6BLe+bR2oVNc7EZ7mDEhReeQ3
	 KTltcv2NOEPltcnykKDkUK0uvQAoXCWNNkV1g2rckW9rrwuKAKFMdO0ZS30T7LTdsug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dj03p6FRVwyt7qTBBM1axFcl2JWZCthirpRyok1kMTw=;
	b=W08nXw1/wBciB7C746BvhhVNgi750Go2sH/SFePJGNRtraegn+qkqPzKtx9kVYLJUZZi
	 sc78cYhX6oM0XtMFoMrMDarlLA1LFrJk1zsH24HT0Ndpf2QxxmYKT6MfRI1I0GOJJQhSe
	 JIE/7wGBzRQaCUvsaWyfDccoN1VfyKhImDm7VmY+4TirAFZnVlYk2agGqnzWsD7jxLpkd
	 obCX29YdmF30K2su1Vghmzj4AqFG3DCBeCXKtGCg5GiVzkQjgERVTMMb5dI+A923HqgIp
	 hrqpu52yjV6YxP9fZIGJb2Mr3D+IQIg6D4Iq8vQUy1eGXBPclWjODyQ9rR8k/XGNnkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cx4RlrOG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cKwP0eTu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C03606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C03606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cx4RlrOG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cKwP0eTu
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1fqq4091060
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:33:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dj03p6FRVwyt7qTBBM1axFcl2JWZCthirpRyok1kMTw=; b=cx4RlrOGZpRStIjB
	qmpSdx2M7d6hcgDvv8j2gX4zXsiKc3fntgO2keNb+dIFfUoEgiCbvvSI5D4BCBoq
	7PZC4b8tMJYqrlw29xpx7fw2WPkXqrkVqWqya8mNKc2uJT2/C27lLN42J8ZQhN5r
	9Qx/gaULZtv5PJhrLXd+wSMm8zGKK2vSSUzX+KCqIrhxu2AFUatjSc1/jP7rf3ih
	2IN5F4udSqeV/sCjbhX4OyyN186z9X0sFkydTtDOLA7fdG7UAZZGwzDJayKLvjeo
	WpSoqCv4YKPO8vf4uYcvc0trYMLgikHXhKAXCOJFL7plfUcu6ca8cb+z5blqgvcT
	rH1hMg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbkm7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:33:00 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso847039b3a.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341580; x=1797946380; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dj03p6FRVwyt7qTBBM1axFcl2JWZCthirpRyok1kMTw=;
        b=cKwP0eTuYfhsv3m2fPi0SlN8kDb1UMR1zv0vDIvcjjEocVkZp/lxsV8HKDMGOrlS5C
         Ff6nqH5SXdcOT2/d2rMqyb/PryUtztIWCJjN+iVrTF4picbooh/yl+GE1bMine/Q5beT
         eHNBLZH9yEk8PzCEFChPUZ7CzMOGkiHu8fuSqOo6ul0YPTSMHnYpai50wJQRWYY4B8Q0
         54oa5q78HX4YbXx/6EtWUl6S9Y1cu8bRYLRqoN05QMv//abB9+P1BN2K5yqD+0agM3Wm
         n0K8Sl/VoREXwX22XLJhZAOmV2aIrRfr2xvQpo9v3JQrZsbDzevPkN/9SwTHLxG5KOEl
         r+Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341580; x=1797946380;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dj03p6FRVwyt7qTBBM1axFcl2JWZCthirpRyok1kMTw=;
        b=iVtlRYkpMZTQZ0H6VxbqgP6LJFu55m6RVhWhIRQqgrrMeF3RPC1f7ziR7puAzBgMlD
         LM8TOqJLNs170KFp/H30pJMAGucpKAbvuQw/GWgKbrM9hiBPqyujvqrUkICe1D3miPdf
         cR6otRnc+wwtV5Cf7Yk+cxnGPgIxWoI2ICw4+qgfVnXpKihPBUckPPgi4RNb2fcdAdC5
         keq2g8KcpfrG9nfsjunl2TNnVVSqNPn+9eoCSIoxsKKO9RKuaTO2rASPFTKVLENnPAG9
         XVnhymuBLFofM/TXNVgJBb26HzabjJUMZAYMS+ItWjCA+e7P1uG+HUHHGCP2Q8iV56zm
         Qi1Q==
X-Forwarded-Encrypted: i=1; AL+hErF7lNuDTIZHtxTerLPccUi/HF13Le5Ft2Ekgnsi/e2me053zL+EW5YKCMzKLWbwf5fjnl3itQ+XAlY/@vger.kernel.org
X-Gm-Message-State: AB4q+uE1nlAOPDp49Je6HJnbjDJHeXk0nw7wlyzThP8PFWuYwYR+aO+g
	oiMhsAV6yY9cs3zc69x+dL1WxAHq4Yy6tc+r59tFuX7gaH6jY2oE7nliXZl3SJxqHy1BSweiF75
	ess6ZdW8hEH7dPeBingiiTixoRtW6Wh2HBZJsBRxJM27Dc6cU6/Mfg98YiEEiyH/8
X-Gm-Gg: AZFdTZdU791qP3gfG6Sh2A1NJtspyPgfNvjoQt+fJHNeoEnJQPbwsM5yefo8lucKuM3
	uTFoflXfRreuPkV2UYDeJrCJbxEfD+Ltn3Hda+dvTQiQZLs0PrdBv7Jt/t/nGJlZZQu5uN76Y6m
	LiFoeKQa+acuPzCfhAKANURcBJXwXJyMg400llZBI/eKSx+YArx4LpQ5GyuCaoYYULkxASngp8B
	+QXb716KB/9Es+dL/tLs94VGYLzePRdUBOnCxeoZFiF7JxovkswYxSFa4RgpabSHBgW+zrC2dhf
	ARR29YOdT3eNWkDl1GQoZze/K8YRpnUCVavopOjrfQaDJ6g6N9m8TsVHCVnoolOt8su275lb1Fy
	qLQm104cv/3gftUtnMZMK5WZM8WlIsvcaa3D96wgIB0ylydM3DjjayaRAEbHAYS1WAOynMxdPeQ
	==
X-Received: by 2002:a05:6a00:194a:b0:8e9:301c:89d9 with SMTP id d2e1a72fcca58-8e9eb095525mr8560930b3a.39.1797341579981;
        Tue, 15 Dec 2026 05:32:59 -0800 (PST)
X-Received: by 2002:a05:6a00:194a:b0:8e9:301c:89d9 with SMTP id d2e1a72fcca58-8e9eb095525mr8560896b3a.39.1797341579524;
        Tue, 15 Dec 2026 05:32:59 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.32.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:32:59 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:28 +0530
Subject: [PATCH v2 03/17] drm/msm/a8xx: Fix crash with devcoredump on Hawi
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
Message-Id: <20261215-hawi-gpu-v2-3-25da554ab8bb@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=1661;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=0KnOzxyV3hp7pW/VoaVlw6UxjL0LKM5ezS467rbqUnw=;
 b=WUgzOQCnyUGswv856k7+mOb8q2OsQxRwoNohEnxPmRHo8n0Bws6IFhwTy0vJh4ypBQ4nFoFEp
 lxB0iSHwclmDzDd+4aOJ9hVHgz+vyg2lZKvdDPR3EhMDuGcZqiU8+46
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX//ANPVEHiN75
 3ZY3DR6sMq9hh/eIbkTPE7tQNd39DWYMimOAziig0OfQ0X1q+J+V13ffJkFw8wbkT8dNBBkxXKB
 r8d7eJj5IK8fqtTlr8DvdMt1eIcQfJA=
X-Proofpoint-GUID: thmGFzwzpRoSy9y7Q1lY9munl5FGWKKN
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b21418d cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=0GhTsVecXL8KZFilkXkA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: thmGFzwzpRoSy9y7Q1lY9munl5FGWKKN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXxhYydB6++Sq+
 YtOBYtxL2KJcSL69nax41bRIHbUgaOnL9n/g8dqsOrKyxV0uAcfuNgpeRSLruusKX/wPwgL8avl
 7PxnKVcRdFuSOnhWq33WpIckRt4YmgQkIg8WIcujsT7i3U1Hw1ffc376KPvg7NqWg7g/EJuyVcC
 qBEE0x9mHIeBa2G0ry1nPWHXaIcDnxwFHFFnSEGDVcZIziwXQPJ5Z96jj8emMAMy+Wf7kGep1nw
 DDk7u3cdVsTRyaKPtJAH0KooeyJcLi8noUMzIrqLXLc15Z9+FBLXMe6oq6R+ur3xDlUHj4pLO1i
 5NWgAg4OjHoMG+2sQs6NfiaKsvOCg0upsPj4dKGIRQXX8W6Cp4Hpxl3yx5Cpgi5G9gn0+oaK54A
 VqGa2GJCkCbSDgLN0/p8QyJfihsQ/GSpkcI6njBm/Y7WRhdn4Jud6KGLIr3k+ZaJF/7eGJb5zd8
 Zi1Dx/b/3F4BzuVKFfQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

On Hawi, devcoredump capture reads GMU CX registers 0x20415 and
0x20416 (byte addresses 0x3d81054 and 0x3d81058). These registers
are inaccessible to the kernel, so the reads cause a synchronous
external abort.

Remove this range from hawi_gmucx_registers and update its register
count to avoid the faulting reads during capture.

Fixes: f3816c62a065 ("drm/msm/a8xx: Import generated headers")
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h b/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
index c701b74173ba..706b6a55ab24 100644
--- a/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
+++ b/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
@@ -498,7 +498,7 @@ static_assert(IS_ALIGNED(sizeof(hawi_gmuao_registers), 8));
  * Block   : ['GMUCX', 'GMUCX_RAM']
  * REGION  : UNSLICE
  * Pipeline: PIPE_NONE
- * pairs   : 146 (Regs:747)
+ * pairs   : 145 (Regs:745)
  */
 static const u32 hawi_gmucx_registers[] = {
 	 0x1f400, 0x1f40b, 0x1f40f, 0x1f411, 0x1f500, 0x1f500, 0x1f507, 0x1f507,
@@ -537,7 +537,7 @@ static const u32 hawi_gmucx_registers[] = {
 	 0x20304, 0x20305, 0x20308, 0x2030c, 0x20310, 0x20314, 0x20318, 0x2031a,
 	 0x20320, 0x20322, 0x20324, 0x20326, 0x20328, 0x2032a, 0x2032c, 0x2032e,
 	 0x20330, 0x20333, 0x20338, 0x20338, 0x20340, 0x2034f, 0x20378, 0x2037d,
-	 0x20380, 0x20385, 0x20415, 0x20416,
+	 0x20380, 0x20385,
 	 UINT_MAX, UINT_MAX,
 };
 static_assert(IS_ALIGNED(sizeof(hawi_gmucx_registers), 8));

-- 
2.55.0

