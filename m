Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341592;
	b=bGEzUKGzWVa4VbPFmR8YQpOmwP0CnpHSMCWAagbOWG6jHsLeSSGFaGa7sevZ3YfDXJcf
	 L8FRBv3PLxvpl7cWQ05As9qpxTMTmYGMHG0cN1eHQahFiJbv5+G0wXq+OwxaBy6PILLKn
	 j/vIMTkLWSp8HmfQ17a0lfK6IDJAIs/0rMKMEt9YBN7vEkPRlb+ntJcKrJRYYpMLooyFF
	 Qvv4XKUkExJNgeXI5/3FncJ7eYRx/EDsFoFTBq0KOB1Rz3VP+mOyInQKroZurFxJK5jWi
	 fCeAD+UajCpPWNnWuOxakeWcf5ZrSB9TuB/iMeS7cnDllghQtelTl0fyLIvnkowoHiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341592;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WNGhJwF83wiKtiwz2DCk+P6LkhTto9wZlInELenpmfc=;
	b=LTiDixOnShXU315MnFYHfntuZfD5AEZiybtNojhM9L2InrXuwu0+wntMMKuEEC/JKOdY
	 iYvGQWNH9uUG93eaQ7rzv9xvnWpvHidjOxLdnYPnkBAReXLuo9ofdkvT3JSiG1EYRq3tp
	 eXk3fbyuwPHq62vutdjZnH6WAk6rr+quIpCl4TXi7dP9kgZ1Ey1yj0HTH3B9mMRT4mWk5
	 AprljcanGaI1k78lXA6TS6qAbtlnDoFwCk8UdTiN4Wy0J+vlnD882tnJOe9TwF9YcHZDe
	 c3ZAYzO3FHqqM6Pk+JLtC4T+BQVlvg6fjS22ePE+dv11bkHIQP65S5+4qmfQuNyfCbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ef0l1v4G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jol6HKTV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 732D1606A32C
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 732D1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ef0l1v4G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jol6HKTV
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD2dFo2052280
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:33:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WNGhJwF83wiKtiwz2DCk+P6LkhTto9wZlInELenpmfc=; b=ef0l1v4GDq1Ieta/
	CVmMl96kAV4gsjcN9wCT/gIdA8C10Cxr4FZ35IYzOM6W8osBnlNb7gffsQeupINI
	uDPg9ZfxGrVen2F5UnFKqgzMuN0Xw93rW00DYCgRTF0yFRB3EBPocdv5tqclGMWh
	SPIbPsLFew9rNdwCYt2xblbAjSOgg3q2Jb8XzeGNn7ULsbwe2Uj+s71DVXlq8NWj
	/ejSMhcyklRMG8rkf3IpDElxNJZ/3l0fsQcXlbIIC3Or/nl4j5AYO95P+++rml3E
	w7WCJ+DFnJNllxrl+IMXK1YeOzkyukvnsBkFhaBtE5VG3E59CLAXLZGIVG9yVJuv
	oyRlvw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhtyr0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:33:10 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e798e36558so589046b3a.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341589; x=1797946389; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WNGhJwF83wiKtiwz2DCk+P6LkhTto9wZlInELenpmfc=;
        b=jol6HKTVe9mVBBfA7TZpbdfwmmSCrPlwvH1i0xAkSHFOU9hlPUuQPWj5Xb/D80YC5y
         wocXV1hGC338oLtUvt6wZ6+c77wQ34ijf0JaV/gLFV4xIXMyV+zgBsv5zay637TgCBMm
         badn1jIFswux1m6XqO6NwAAFTtR4TAuJL8pQg2rD/8EcCqyATLVkO6GdqzAfUA/PxYWn
         ohoMwbvM+sGw7090I4L3ftY11u44V6KNKPQLyaUND5FByWLXxfmkrTRPhn0hWsYqsfwM
         DDWCVCkzogJiGfYPcQ94cRXvqbIAD0tdpPDszJdHHoYTSYoQAr4fIwNXqbtZTQ5R4IRy
         DLkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341589; x=1797946389;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WNGhJwF83wiKtiwz2DCk+P6LkhTto9wZlInELenpmfc=;
        b=1hDKQXD9UDo7LITlKB37Qvmv/CvrPqFgq1pJh4RdxqcJ8ygz5eJkh0u8z85KZYR3wl
         5J87F1J6Xqg1ho+xfp/8ev660gnXo1h0OMSyLSuWrRKPXaJF7yWKxcSS7pNoThad74Vn
         KxuEdXyeFFhQYNGQ1M+acdV7RWjmzoMxjrRKCwjFLmM18uyW6YHdrupsvB10Y+8DnuIj
         HawoLLlOsDkLyJP0grF9Py/qOsyo6IM9ItB4LvtTRx4RWVU9TPQKUmQD1kgqTfiqjklU
         sC1B8eh0YkhF2FWsJQLJMxapqHEC+NYUUwdVkzDbyfqUM0VgadYhfHjnfwA6yo5MmKww
         1Jkg==
X-Forwarded-Encrypted: i=1; AL+hErHA7Rv7CpZDl2AIf4o/oREtBte2luoNJ857lx2LVPpSXJeUrtK4dMbu04QStSNTS7DT6skrq9Hx02AW@vger.kernel.org
X-Gm-Message-State: AB4q+uHXdam+XCDBUTM0Ri5uMGey/E+tEk3WKffMshcoB6O2dI8vqwxP
	88iZTdh+VA4vqSlpuAzRnLe/PkwAVSJ/Mt3cliv9rrgTHhAd3uRxS3FrF8OiN9y61wBGJl0awhc
	8qYOUAxlu1/qe7+wWmZyc5KpdwpxSoN0+hcg50JSHi9mQcxN01C7wvoZ0x9s9CvUd
X-Gm-Gg: AZFdTZehVvELRLORfSc8K5Ka8vxchMXPiFq2U3A0Vb7X6BIBUQDx2N4YAFd0iF5qToj
	zWO0S/XBu1KctNJsI8CmF4FaJvlYMK1UaOaJR0OcbiVfyOWDGsVdzy5K67j7OxxGM8Fqj8cbmd5
	Fuujr/9ydT+g9Q288KARReYynv8iRv+xdDsJq4cN4tbs62WW846YROFJVMJh8oMqditbre9cFQ9
	oGtTfp7RXCHmoLgDFPVvWH3LC8lr+RMgHcGVu75KPSKq9k6gmd/li4mHW7TW17Qi30mqdeqgoAb
	5M1IdBBnYBqYnO/mlGwXmGeAJYFaDRWfR9RGmJ2p1nopWI2//qhMMi6JOPv8iwq3ErhGttmc0+Y
	1Pu7u52pouSSAvOk1V1QaZ/ZF9C3XGQcEsrxmk+rJ0dD3KfV033A6uerSjtEtUjensU0A5NUFLA
	==
X-Received: by 2002:a05:6a00:414c:b0:8e0:e24c:85a9 with SMTP id d2e1a72fcca58-8ef3c885c04mr1431010b3a.14.1797341589114;
        Tue, 15 Dec 2026 05:33:09 -0800 (PST)
X-Received: by 2002:a05:6a00:414c:b0:8e0:e24c:85a9 with SMTP id d2e1a72fcca58-8ef3c885c04mr1430990b3a.14.1797341588577;
        Tue, 15 Dec 2026 05:33:08 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.32.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:33:08 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:29 +0530
Subject: [PATCH v2 04/17] drm/msm/a6xx: Reject malformed GBX RPMH tables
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
Message-Id: <20261215-hawi-gpu-v2-4-25da554ab8bb@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=1132;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=JqXdjts41U3Uy+o8n1gMWUnuurat7xiBwqAmR+nhGNI=;
 b=AM1OJsKvkCPVnw5WPhXowl1arFDlDW8N3GdmQ8hWnpp/lej1OWUrg5sMa987SR4fSEXnNhACe
 SHSzzp/eESmCAnkOtRjIEIq1GQ0QWy7qAd5/Wh4SfIhluD5TAInHr2n
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX03jXk06lhULY
 k8/1CF6qjxD86Iby49dJ1mMdAsWTcKLUwjuLKcWrctorpnr/vwC3Qeuv+CGc7tWMpni9Gc+ydoh
 CjxqgEXvs+wwhefG+1azi0MHISSHsbiZwDYB8FPwXFlHOl5/l9fXWBP/EzUiZr4oUqWso/a6Kds
 Di+9IOfNXVJgcVcwwNVyAOweoDaqqludPsXWKU1btQGs7QvzEKkMDUrGW67PiNGZtWqgGsYgbjd
 B31sYmC2rgUY9x8WXU17wkct2fb84WGig1SKvvfYm024LSlXmzxEfkGcdDuGX2of8K0dnC+oSSy
 2Ly9SVwP2AHG0k6lDueSfMgHBEF5UEDO9HiFWQpIhkkYJ0aOpobksR5uaWB0sRA3sZb4QOGKkB9
 grNH7AP256DDKfdhvXfDrkPmme+BdAbL/7n1vAzRVy8wgEnThhebLr7XAsYNIQAloduOBVfoPGv
 hlC5Rs+bROWxDM0Cz1g==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b214196 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=yqKxnA4B9vU82hv16OoA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: 8eGEiXmjt06kecMrPkjeghnIm00YKO6x
X-Proofpoint-GUID: 8eGEiXmjt06kecMrPkjeghnIm00YKO6x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX7/pggdTlg6oH
 hn6Zvaan2mh8xE4A5duetxPHuHAxYHTMGVUYbgqO0AsP49XsBYNclvs8IrlGgiUHaB21MLLI284
 D5QvVvEqbh+We8O2xDc+/RbaMEfVbP0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

An error reading gbx.lvl currently disables BX voting silently which can
lead to hard to root cause issues. So, skip BX voting only in case of
-ENODEV. Log and propagate all other errors.

Fixes: 020b8eaa1db8 ("drm/msm/a6xx: Add BX rail support to GMU dependency votes")
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 48f61b62b58a..868026558112 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1846,8 +1846,11 @@ static int a6xx_gmu_rpmh_dep_votes_init(struct device *dev, u32 *votes,
 	 * are needed as well.
 	 */
 	gbx = a6xx_gmu_rpmh_read_arc("gbx.lvl", &gbx_count);
-	if (IS_ERR(gbx)) {
+	if (gbx == ERR_PTR(-ENODEV)) {
 		gbx = NULL;
+	} else if (IS_ERR(gbx)) {
+		dev_err(dev, "Failed to read gbx.lvl: %pe\n", gbx);
+		return PTR_ERR(gbx);
 	} else {
 		gx = a6xx_gmu_rpmh_read_arc("gfx.lvl", &gx_count);
 		if (IS_ERR(gx))

-- 
2.55.0

