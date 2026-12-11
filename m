Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968417;
	b=GeIDh6l0KgMBfoSSvCoUMRzNYN2BcvREhNFZSQejj7EHUiD34BK8TGUwycOu2pAH+hSH
	 7hfu9dREVENa7/LdI0k4xyuhEDPMGWElYNrjHZ2zDhNzX0KRJw7Am648WC8gXPo4Z7H4q
	 Y992zWe+ZqcYv3B2ZgV5RTNpiV3TJtMNkKbEAH1Ly7Ahd8NrUAfM+C2YcIaguQlkwW2ft
	 NURnyiQlaa0tuhCtmQl1Q6yh03L3UhwGam2wL9Dz1ogmE6VuYYxOvYoxvjC+SM+EVHkyE
	 rybIM9cFpryZ0PJ+j0SaLqgLjEVti9drsdTiUEdX2SJGXw7dxrJ1dQA5uDMcVQXykbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968417;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0ppGo9PNT2O5NFsa14rg0T2d9LdgMVkLYdjuB51xHQ4=;
	b=n5AFL1yTZUxVlrBZ/WR1BtDS3Gy0bZGwER2bIHopApvTCv70Judxw2mfEmK+YhQ5ZRXn
	 G5TJJMeozd/gMenGXbprrBnO2E+SQJbjap84CPGem1eNLcfaJyuotU8CHVt2MG+ZI6mTI
	 IWsZ6LriFovGJ6EhtBEFfUveNHR2XhvuX/U4Wq2giYoU+tfsESN6JmStt1e491aAN7zhu
	 SU/V+qjuJEHt3us0tNR503CAGgil2OkvOPF94gQ8I0K0Rg4rTnmJdxA/T8DiiqgJVSxH9
	 RNSrjlv/SFnRJ/Z5hshsgCqo/+S6U5l/Gz6cNBf2x7ZjADy53SHtlXesyRGxQgq/IuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="U/PSo5r/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M5xMC4wF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC8E606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC8E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U/PSo5r/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M5xMC4wF
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u2Bi2870310
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:53:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=0ppGo9PNT2O5NFsa14rg0T2d9LdgMVkLYdj
	uB51xHQ4=; b=U/PSo5r/Z8a/DXiyMpuwL+KjHFHm0FSE9zu7eHqXbTRs2cOAdBy
	q1JNqa347xr3mUW5nMPFMTHP/oudn4/aJA6Ccb9XpC2DtfOTfpwbyuIQVjz0gvfD
	lCSpP5YH0AmaO2Uj+EjLBu6bjFl5h3tVqUl5+gPOsLFDE4ebMX2M8PGcfLz97C9B
	ea9lMuKOVxVrO8llksc3AfCxU5XXfqf+BzBbsne5wgyxZAby82mnGHju5Kcwqr82
	nW3WHRbpSX9pDmceru0eZxawMJR0Ho0UdzSR9biDg0lRXo6a3x3guxW5ABcbUmTl
	qktLq8w+h6VqROuF5lGBemwhrSjGOo8SBeg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb93y0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:53:36 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so270133a12.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 21:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796968415; x=1797573215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0ppGo9PNT2O5NFsa14rg0T2d9LdgMVkLYdjuB51xHQ4=;
        b=M5xMC4wFyNXWA9j+C/gcUw+klceiXFIw29GNv9lAR2mh7TeUjc06c4Ly7IetVQo002
         G/HPNDHLTGOAmuptNevLOIdZd6ycsJjrtzCatdZV07sVb8XwsS4yKtFsNiJsaN+JFYcd
         Jg/2nWsBM4t1Zx/UB6Zk5QEJcLDZJ7/VgqOHWfLbdyalpAnxO9chJV0B63ifVAvgUUjc
         QRujKqkowrPrFB+JcmfUljsyycH8U8WSKMjIV/xqDEkrONWg5b+xUIdjqq2FEWuavxoW
         OggSVvjqB6vF2ThOxvFj/ypxesMO+u5Fy5AZousM32RbC7gGLqdMJALCtK8ON+dDVGnN
         R9Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968415; x=1797573215;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ppGo9PNT2O5NFsa14rg0T2d9LdgMVkLYdjuB51xHQ4=;
        b=UFVKdxAm3wSPtQob80EtKJbXeoT6MVl+2Un5boEthO7MQqBoRF5ctF5ayHL1UVSUpa
         IIu8pU4206ujJ5y3Le/eF+tbs28WyEUoA+7qGShlTPc0zW7YxnXHmNv32AocfmeHxKOT
         tBFuv/d5YeP5ZiiMGqg8vYhxOVTgzEmjr8XqKgFRChHXTyEEZLV6RVF/+Kp+aGlCEPMP
         g0qyWS/LDxX8rcQOiUmSfQZyaG6wYvKOpEwsgYj1g/nq68RhLCxEAHs+8KuVNtwx+OTy
         kmftaafzhoQSDMJSFyeC9FbiEYorrkqj9Glchk9a8rJrQCwAfvxlWuoNXcYQqh3hdclL
         DTmQ==
X-Forwarded-Encrypted: i=1; AL+hErEGt+v4E9Hfs+av4QW9nbIzy+5+zvtqvtKUnsZVFOySkGPwHxIDU2ZdRj28T5Bq+cpX4kYCNXs1WTrj@vger.kernel.org
X-Gm-Message-State: APuU4Z8ESSDGyoBI2NJgzcDKDUEdCW0OfHgPVjbfSsmZfemX0WxJmYZx
	vRgtza+Ege/SKhnpiuslJn1zJouGUjVSmPFu7WGK7jo//sx0o9/8vI6v1csMUZ1DxjqFf476cQ+
	EICrBUAnEPHCFVZimFBb+UJx58qFNava2+BYpGyOesgNEBqPvXs8vMZwTI9ru56c9/WJgWridRD
	k=
X-Gm-Gg: AZFdTZdUNd4/LeHGH6ZaAAgpoq8H8x9FqMRnDmYX41mS/e79fkuyU95M+cQxwTPdM6+
	D9AnknP30+xp2vudFiSxji9nWiUKuESS5cDmymcLRqvPZYSDk8drh88iOVNeTlqAjSNjRSbo9b3
	17D//Q1JkcBEB3VdOEM6/NRm2rdr7pWUTUox6p/wK67E4CQ60AR+pUM9io406CjiUUPco+keQRz
	Dx2h7xs6kG2Yz7VGgwbFzjxCYffvzjtrtAlsww+Wixt9NKFnQ/9MzlekolLDl3lGxs9GA/Pew8J
	9YTIXsd08ZFM53gGKO4EM++Ix2m2t0HAsyRheVcYv/VeTTyj6hsRGIf/I2cb4kiB6f3NocgQMnv
	Uaanj4jRBZn7RJi/nnZkiHr99Ee7DNPr4rJVo9UXjvlvbIAD9U6KGMA21A3XSNhwslPuupzZoTK
	Bb8ZEoc97fe+osWezCpwKzwlOBhuKKNJKjGOef
X-Received: by 2002:a05:6a20:c91a:b0:3eb:7d71:2696 with SMTP id adf61e73a8af0-41f32db6c78mr2251426637.40.1796968415537;
        Thu, 10 Dec 2026 21:53:35 -0800 (PST)
X-Received: by 2002:a05:6a20:c91a:b0:3eb:7d71:2696 with SMTP id adf61e73a8af0-41f32db6c78mr2251393637.40.1796968415054;
        Thu, 10 Dec 2026 21:53:35 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f24575b4sm835527b3a.36.2026.12.10.21.53.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:53:34 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: robh@kernel.org, saravanak@kernel.org
Cc: m.szyprowski@samsung.com, qperret@google.com, aisheng.dong@nxp.com,
        sibi.sankar@oss.qualcomm.com, devicetree@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v2] of: reserved_mem: Don't report a freed region as allocated
Date: Thu, 10 Dec 2026 21:53:31 -0800
Message-Id: <20261211055331.4080549-1-gopikrishna.garmidi@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 0ivVWEWQxaO3jyUoNOujMie9hiXE1urW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMyBTYWx0ZWRfX2he/eiliek6g
 Tg+tGWj0ZW944YRwdDqxIEA5Kug2HMYiTXLtNGOQu6JHbLnyLAd3tUJQdPD4ZyApUPpDKslIVjK
 nnkbMkjgEfZKKfO1RGdkkV30uF9jb7gZ166Tx5fmoR9T+4SEduns69NAXgeW/3/ayaAOi4WmHTJ
 XAToEqvn0ROHDspaRaYM3RE4e2gEuyNhMGHLH9hTzyn2NHGU5iP2RuUjLMZzANyK/t3+3o2YOAz
 Q9T6jwf2nmPzahymcEMXjMYLEkvIZZKxE8jy9Bh9kHeKsYwWdJpe3iy1h6s6C1xxdXUO8725U40
 Hf8MYIqMRboM1l/+dvtJfb+p0/xkLnhDgEXZDTBB9zlKOc3pE857vFtxc32W4apI9eEFwjHFkA9
 VHI15XGTNTN/7yrnVKDJewu6e9OSoMbNZnU1i9ipGz8R4Z5HEUDNIroB1k6/n1Jo/qcsIGqlXDe
 JVUTJuqTyFuNelrFr3A==
X-Proofpoint-GUID: 0ivVWEWQxaO3jyUoNOujMie9hiXE1urW
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1b8fe0 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=RjYnM05HyrqKK7Jxi8EA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMyBTYWx0ZWRfX+Dc2WOnYm7yN
 0ksy/IDdkxZAyU7AxDNITnugtJZfvUBud25ocJKZe9rD2y5KwcDltmbH4Gu+Bctnec0DnAsjNTV
 /Wmx1mbx4rpALIx6OVnPj6fCM5mOZPs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110023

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
changes in v2:
- Send as a standalone patch instead of as part of a series, since it is
  independent of the other patches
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

