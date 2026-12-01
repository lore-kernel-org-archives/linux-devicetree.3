Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118068;
	b=zjHpj6NnU+h7o+UrDLl81S6QNxWPGrdKtdE4A2AL0fo5TrTrbvUxqRJy8Nb3H0T+1yoL
	 7BxiZV/iEfEKcwMkBzvnQa/sfc9pYj4cJbG2I68kyMgq9orVDXx5Yxsb0vQj0uYUta3yt
	 7/DE2sRKhAqdzy2deLwOVlKF9fpOQlwi6u018n1kf6UkBgwcvZ5H2tlomHJ0WuaIN2jbc
	 dKLTMpo3XwpqxIVI2e258JmFDQhxnsjZgCVl0xhenwxTvwBEawYc+2yAVpFRvPAYEG4kF
	 bYYDgFoumYZ5ZwARAh/5RpcBgzWAlRghH8/F1DHocRcKGvM+7mzqdEbnQH2jS16JEBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118068;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hfkq8YIxo/HwJl9zoXVPfS/MzjKyiKo6Cf9xWOgI8Is=;
	b=rzQzNDyDi7lkxbuU9EUQq5HcqzY5rzyMBusMNqWW5tYBk+XJPZ3DeFwdGzmQbl4EEtWW
	 kZFeF3eqKFa+YThyWuOwvs9Vv1rarlUSeQLo0Xz8d8excc/VdWaq40MMVDw+Eyv+zMoWX
	 s2BnlA/QAXXTbe3hauw6aF/Kc8XnXnRuBe2hJBwxVDqlMYSerQ4Ey522Tb0NQQgczSyC+
	 HnXbLouB+0aIz3skeenxA+lx5QmgICq7aBfKbcAl2dSJsQhdf0Wm50xMJmqSA+//sbvC9
	 gly4wBgaV3G852tYfJBgZTXya8rh2ToHr60hogB8+ANUWJaIXjKodq2QFLlrInbzOAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkYBg9Gh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a+zmmJQJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61009606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 09:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61009606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkYBg9Gh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a+zmmJQJ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18Q5qv305491
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 09:41:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=hfkq8YIxo/HwJl9zoXVPfS/MzjKyiKo6Cf9
	xWOgI8Is=; b=XkYBg9GhKLcPF5FaqfGmbxeKA/kru4UQZT6JkaQuskK80tAvDL2
	RNZr0XokNOtD112gfQTc3KX3QuIEPpLZ37PyDYFNd30RD5v2hMhQeEOMlcc0SYrs
	HwoTL/Iv7zQH55kzu6caoKfYTrpBdZjIoTMgSP0aUNvHfPOWKGDmcsztZtvu2Ia7
	3/V7mfEh1jLPZp0pGZCUHjU1MBIrgjbSerdcFPGCCwKy1KSkcs2Rz37ryhYpmmbQ
	a86uW6fHbgvxANZxyXSUiaIRjW+wgokNshbH9S0zTojltLlLmoHlvxgaKvSsF7nC
	1V4Ht9a8CiEw6E5QrhXItYX33w+s3juQmxw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbjka3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:41:07 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386177b0516so3592995eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 01:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796118067; x=1796722867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hfkq8YIxo/HwJl9zoXVPfS/MzjKyiKo6Cf9xWOgI8Is=;
        b=a+zmmJQJhxjHlzajXf2fKFlGLtDmLbvYCAVA7W02LoD5lAfrf6imR5BkXmycPoJM/k
         R6AwAQYPLe5HDK3JeM/3wOF3O+gio5HkMexIlSvdMPoHv4I3PhjNNVUE4XZ8mTBUda0Y
         kSb8vGBBVgVRKETJRaAUbHRSC7VtMrvhKIxnChOBQzNnXCE+E5QR+Lek8Qf+iLpS/4rb
         R4MDODBVQUa03QAaBe4Lh2ePsuJhRSZErR7vCSOnhbe6SlCUoT9wJOQyAwwBn3Ry9L6H
         6+kEh1OdJcsuOYrQVsqxYFCTs8YvKt34r9Ti7/iP7/eW+blq5/heaRzA6rSNJGoyGffk
         nsDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118067; x=1796722867;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hfkq8YIxo/HwJl9zoXVPfS/MzjKyiKo6Cf9xWOgI8Is=;
        b=NYr5k+PLUbtvlMIREp4yM/5Ox6HpN4IF+3YFK0drEYRuRYT7xaqlgHXYWJQ8UveEw0
         df2SobG7sTYEaq+v0NB/3zEqTdXn3VZwyVO+y5X7n+IkpfYPzJsIJSo7sFthuL6D0ywf
         1uZ+9BJNaOLvHg3r5wEbO7yI99vbl9VSVYcLOk+TMTBFYa2tpR40TL/ff5js7lFN3GIT
         1PprkBQ0gqXVCxDrDb7s2KO+kk3iGyoeXIJqA0+rksemChWnM4ME+f2oAPuXZ37bAZG/
         fMEsN9S6muZLe3ejto4YW8zFWPJXZEuj7hRUxuET7twRE/au5mAyJeiGORDJdjuGK3Dv
         pbYA==
X-Forwarded-Encrypted: i=1; AL+hErGSGk9sNnbo7Xi+iwMN0DUvNe2LbNfwzdfcQyePSzIhdBMGWVA+6Ycu9dzWILb0b3vV3oUfgd5HU4Hx@vger.kernel.org
X-Gm-Message-State: APuU4Z9HOgI4Mjfa/A/iTPN9BRQ6CDxVcGOhpFwaqiabIIU8gLlqJ3pd
	ZWWUhKWIfJEGxB/leoakfyI0orjL9GpQGvZBUGJC62DixIf/9BuHQ8m/nlOGmsPrpybeSOixdbA
	S46jrEBIPc//Vp686gCJWN6Gb0zs9cEl7vaVBitC+/CZR8n3KY6L5W0aONEnvAeN+
X-Gm-Gg: AZFdTZcSfcct7c/ggKm5h4XdzM+V1h9tCBhJfbyCtvt8H9ppQJpXMby06+R9ZrvKrsn
	6BW7hUSyfizxHKjwc9RQEtntVmsjztZR6pxHIYXCfs8aM2g3nsBAYK21GVDpZ5BiBDmY9ENUxCf
	FSd2nozwAmQjkzigftkcB9XTCBRX9EI5gxx0ntris7s8YIVhfWm1P2mde10GIIrP+jmQQEBbpOR
	7SGM25Dn6FRj+Wa1fhf5h2zCoV3UGLiDK6rU+HVLNSd3JRk8FumaEy/P2D2L9Tk4avZw07SCIxq
	hqFJCOF8RQ2o/f847dMAUPlYsCVcPchRDVmJlQBy4MYczck9pWFjDF9nZKimvmWZSsH0AJ4sAeJ
	ic6OiJe2rGD/3ObwvrPXDe0Zsw83kwUEHUZqQAjTv2qIQ6hJOJ/El5X5yWrydjMoayM/TTk5gy9
	37GEKf2tBJ40P1NsDdv/kqXe8oR2UGTMeaix2u
X-Received: by 2002:a05:7300:ce11:b0:381:a037:b060 with SMTP id 5a478bee46e88-3856e63b3dfmr37188443eec.9.1796118066743;
        Tue, 01 Dec 2026 01:41:06 -0800 (PST)
X-Received: by 2002:a05:7300:ce11:b0:381:a037:b060 with SMTP id 5a478bee46e88-3856e63b3dfmr37188409eec.9.1796118066111;
        Tue, 01 Dec 2026 01:41:06 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm120136706eec.21.2026.12.01.01.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:41:05 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: robh@kernel.org, saravanak@kernel.org, andersson@kernel.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: aisheng.dong@nxp.com, qperret@google.com, sibi.sankar@oss.qualcomm.com,
        devicetree@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH 1/6] of: reserved_mem: Don't report a freed region as allocated
Date: Tue,  1 Dec 2026 01:41:02 -0800
Message-Id: <20261201094102.1645095-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0e9633 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=RjYnM05HyrqKK7Jxi8EA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX1xXNQqMHs3GN
 5TlwJ+ERmKY1ZUhP5eSBfLs1T/+vfxjpNuQ93bsHH3LnrWoaeUTRCV/0Ik4BN7iyJqepG62lnI5
 i/rkCRCUlxVZmZrKbAkQCqPimCC23ic=
X-Proofpoint-GUID: RsP4ZPeluexG8Vf5ZI7aU_YfcAs7ti0C
X-Proofpoint-ORIG-GUID: RsP4ZPeluexG8Vf5ZI7aU_YfcAs7ti0C
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX9kfRUTXRPdB0
 HO2hBKBQJsKYV3yxl/3K+nvhca3zHFaQnsYRZxdf6MNemZaZ2Pk/HbMBODVrWdM2Ax7Q2hjf35E
 vzJeknJ3ztm6xPdzZZ2+BzDOYUWSTDZrPUn8Q+hqgLd27+Dmax4HiCoQzuvrvnIaQVxadFzJsT9
 XlZq7bWOD27c/tXhOp9oTIndN3jKP2VKkdi6HKn8xCFYOq3/rp0dq57GEeqMaP0NWOTx5A8OTss
 +MofjLi52WQtLdjEreAKgrlXU/7co6n1FXbQ98gc86C7/i5o3zEnXAawgjMM6LHXvhr/5Mb8NcG
 8RPZQgr/L8v0IAONr+LWhrCu18jIFuNsTyY4Jsjdj03uxIspFuCINEmxoDhyTxt9UR43VWEuvtj
 UBL3BSXRXabVRTEYWc5vwV0iXGsIRnKaXZENcueAJZBulEkZM1k5CukQeY3kwNCK8cHMLQf5V9V
 +QmrRBkSBmTI2ueG+tw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010038

early_init_dt_alloc_reserved_memory_arch() stores the allocated base in
*res_base before it marks the block nomap. If memblock_mark_nomap()
fails, the block is returned to memblock and an error is returned, but
*res_base still holds the freed address.

__reserved_mem_alloc_size() only treats base == 0 as failure, so for a
dynamically allocated no-map region (and for the last range of an
alloc-ranges list) it goes on to register memory that memblock may hand
out to someone else.

Only set *res_base once the allocation has fully succeeded.

Fixes: 7b25995f5319 ("of: of_reserved_mem: mark nomap memory instead of removing")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
Found by reading the code with the help of an LLM.

 drivers/of/of_reserved_mem.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/of/of_reserved_mem.c b/drivers/of/of_reserved_mem.c
index a5cd8c2fffc3..d2aeb2c0a1e6 100644
--- a/drivers/of/of_reserved_mem.c
+++ b/drivers/of/of_reserved_mem.c
@@ -45,15 +45,16 @@ static int __init early_init_dt_alloc_reserved_memory_arch(phys_addr_t size,
 	if (!base)
 		return -ENOMEM;
 
-	*res_base = base;
 	if (nomap) {
 		err = memblock_mark_nomap(base, size);
-		if (err)
+		if (err) {
 			memblock_phys_free(base, size);
+			return err;
+		}
 	}
 
-	if (!err)
-		kmemleak_ignore_phys(base);
+	*res_base = base;
+	kmemleak_ignore_phys(base);
 
 	return err;
 }
-- 
2.34.1

