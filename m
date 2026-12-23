Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985055;
	b=TbR6+JcHIUNeKRFpr4wmFHaaQAiKbu3bNcnqbqZe0VwuisuTEjEF7+2l/5nWurcaRNpV
	 B3Z7KNKIw8pJThV2RdV/NzMwkqtu3lzfLEqatuKIm+OsxJ8iEP+7mjYUnl23nEM54f/AV
	 s76NmTpK9hb0366nkrIn3d5tGFBADXRDvnefqywEtLTeaX3oKwHiJijSW/Ty7ev6I9+6A
	 BbG/4mxrR+uL3kqVR47cu97riuIyloxfmdBJrnFBODUMd5ZJCLhSY7IATn2s43aHY/uiL
	 gZqKW5p/QKg5tkD6l4O/MqDgxatLwuiu1lqh72jepwQkNFCePogWGXTwgUWWVmN7Nzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985055;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9IH0vGEEuT6yfZgt2XLd62gyuiiO4CXY9nBvIgin6ZU=;
	b=pSA5Jq6yY85QIxwL2FBNyUEuhjD55fovV1cXbqgHmsvIC095HsrpZ1UDAQ4XIYsvxcf/
	 FqYtlpHUeqOcencugc3lEj9aFJpeNmDBakS9sJ6tEOlopwbrEzbdCQmrl7vRN2GKdoJvd
	 Xqs/PX0END0E5bNtXzamk2athXJqAV9zPfP74mnn8IFX35vIdfW4Z72+C5pOenqi19yVQ
	 k5AGV9voLkZ76OzBMeDji0wN72jpPx5/WX1xeXIaLAqQAvhm4nK7OXpMx3jRuHoXwmh/a
	 LFCAq9fYPScq9K/luG1HNX7d3pvTogAnLZuEPi0r2Z6eZPc48v+EDLOdCLvWy0eQEyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lNHdPdnL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nardk6kA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9D4606A334
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E9D4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lNHdPdnL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nardk6kA
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaBq53566736
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9IH0vGEEuT6yfZgt2XLd62gyuiiO4CXY9nBvIgin6ZU=; b=lNHdPdnLBqpmeVy3
	mVIv1Adj70XwJH00pnHdO/ZVx77m3Lkycna0hOkzdmoJelZyCH78BB6bOnrj7Cin
	KVKTaW0Jpz/QKPaCatxMKCj8N1g2jZUT2eiZtzunZUYbKYBLan9u7xiRNM25HxXl
	rRXAuOhMl5oP/BqwmYPinAmcENcXzpVvdZRLyw1qgFweMgdnLUZBKJAnvPRzTZlX
	Llmk7CTIWy5Wh4j/yboiOQyXpDY0iXhiL0B/c6DittUsIOVtC2FiAWj5mBC1lqNS
	7AElzFWDiV4JZZME0XmB199vB/j2KMLYTbFlCoArrhZF9strah5HUkjjwwgSe/Di
	kjlm5A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj1rvs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:32 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e09c4d687so194717485a.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985052; x=1798589852; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9IH0vGEEuT6yfZgt2XLd62gyuiiO4CXY9nBvIgin6ZU=;
        b=Nardk6kA5C4qfZkWV4ABGqelMn9qZ/i0fXc7zpidGTRUKdIysi2DecxRKxZghGk2ny
         OekKO0aqZ0xjhBOSI23eBTiRku72jtucOmjIkPqVQtw4jJEZSDTwV2oKwUO+9K5t/Fw3
         z6MHIT+zadlK8J88AkTYhMqc4NZy91YdaCEDKpCZSqikdAt2kBaGiIBgQ1Cvua7A9xqN
         ZJNGT/lA9IxZetbR9SVpbrymIqwamNxQC75NxHSxkrRzVOrlNbBUrKa3xAAbQvmNm9hu
         29p1Ao8mi3bu/cRVUheMEXkqm4iq1WefbsRHtdKAVH/P6HVZ+jaIkkOJ36WuKoUD2kNH
         D88Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985052; x=1798589852;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9IH0vGEEuT6yfZgt2XLd62gyuiiO4CXY9nBvIgin6ZU=;
        b=gtSpvbjgH1DmgSRZU/rYIe7Jk35uZ1HZEdBZ2IpLg7mM5e3iQ4lLSBZxtHAp67xNr8
         gZDCh22voCImEExKi6glCGEjVcE9Zeth3R7asmMc4fsnynBziCOvLpLBAiolVkKok+Bc
         Q6h38PHWNogZIZayOX2kJgAevBHtNRBC1W5iYuSBTnKSRQPYKECk8PSqFAbq309uwkQy
         9lHmFPIOak7anHIt+nN1UPZ2rg+e6rhtb+4T64RALHlpRE+6iU+0QvCxk67OMV4UPscT
         AWLbaqR+NoGiLbII8X0dI2+rvdIcOawQI5TG1kTkWH0LJu99ntsmTUn6DMUhUozqzrof
         b3fg==
X-Forwarded-Encrypted: i=1; AL+hErE2pGKCgJEOnk/p6u/Fxijqddy/SH09G/m+jxp1qRrV0EKKPojsNb5Rk/6CYDxmCf07WBP5jBlETiQy@vger.kernel.org
X-Gm-Message-State: AB4q+uE/x6Bgho37q1pkZUbHURH52Fvrcd5loV/sdFGbvOXIP1pw3Rmr
	gMTkj3tao/hL9wh/nHsZ0gYUNdZ1y1XUdRZkhI12PhzgI8Nz+YmftrOhU2W4y1C3xEA8My0Gjfr
	Vl2IArT0jjZ60Q3qrCFVQSQCvnwwbZJ50cJFrhK6puRgdyRI4QCEhEigbcOoRm2sB
X-Gm-Gg: AZFdTZc2sfsFfU+0gqvo/yOL4P+n3S5ZFfPN1AS0ma6noNh5ZATdUhmZx/e9INK2ZUI
	wfmHbnd/DUoeCfK/Hf92lGP7kiFWkaNV1KSteMPu/nNgD9Cxy9NTrEfjKHTLutaVWW4Y7c2YRmn
	cIoq+WQrRHmR782ZomS3qAvc3KKjHgKovuQOqhtin++I7kChUCc4r848BOvWjlD2CBL7ikQy9aL
	OCWpOk7m4aDxk/Lt9G33yGgZmSXsS9T8VR0DUC/Lwm3DSpenM8CJKPSi2OPLJ/V5tiYmVpupK5U
	r9rT843BHKfYRm3vi2T6pBBe5eMSghFeLzJpArKR//tMQQBMJpHe16GkykCOD8l+yPdVw9fdOY2
	CuK62YzFlpXoYljh4zB3kgMOPWaf1dzqjXbIr6RM39d27AuB2VGVPiJ83qA4JFDyi/O1CcL/JcP
	sXUZWUlmrtEHT/NLJ4tYFhoIzUtv8En1MaxYHua+XZrQKjPwPDRChABn7DQcDu+MjRU1+/PLcf
X-Received: by 2002:a05:620a:450b:b0:94d:5ad3:f737 with SMTP id af79cd13be357-9562d1841bamr677437985a.25.1797985052332;
        Tue, 22 Dec 2026 16:17:32 -0800 (PST)
X-Received: by 2002:a05:620a:450b:b0:94d:5ad3:f737 with SMTP id af79cd13be357-9562d1841bamr677433185a.25.1797985051830;
        Tue, 22 Dec 2026 16:17:31 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:29 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:16:57 +0200
Subject: [PATCH v3 03/19] iommu/qcom: do the secure init before enabling
 any context bank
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-3-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2264;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/mPwe3Re7kjkt4Dgi5gME3Wcm4Fz83GxsMYGc+cbyHY=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGsrEv7I/yL/wRoBor2Bki5+AP39Bt81sn5cc2Z9gaRJVyLH4
 IkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrKxL+AAoJEIs8ij4CKSjV5lwH/j5j
 Jp3JW3vs4AXONGIWJePNJ3S7YS+sQGqQpM1g83A0S9bWouxeflghi1UTmm+bmNvtvZKzwiDwzsZ
 OfkUKM9seAp6V19aoQIw4bmBsCve3Wea8j1IASghz2DpsB+gOfc7fHQETzv1HUZUJmkie/Oghid
 Z1ZhejIKNKyO/CT6RSjmt7VmTfdi9LdIdCHP2O7cLPrkmxI4yE9UcR9IKg58AijgyKDq+2+uxAl
 Oej1fwkvUGIcTqCt0UgL/jYVo1EsA+/NkWjUQsOSl7I20cKFt7LrYlWSLifDhA4qS+HhJ0lyW+c
 XhOxAvXGJU2hn5Vjy//nfRZmiPQGeSu1iAoQnRQ=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b131c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=q-q68KgVEASYoFKMSU8A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: M5s24ANLqXWzjNoaTI5XJBHj58QPm6bR
X-Proofpoint-ORIG-GUID: M5s24ANLqXWzjNoaTI5XJBHj58QPm6bR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXxYkAANpCv5dY
 I21wijX13i9fr4WQxegUQs7znjfz31opPI+852/vMxlD/pFNH8B7puU7JCpPHnsZaIACWCsmaOB
 Gp/4LnPOb8O0diUq2XypbGajd3qdD5A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX4GCOmt2GJJ7K
 S+578fVpPTwuxD6APqFxqx+KMAXvQj6+QVhlpQSJDIJrzdO5qfWNyD4BKlCdesMsMeoY486VHVu
 hc3spJAIaeOS4lfraXAkrYkgX6EWjz8AbW/a0Pj+Vp0CmtCfKutj4ZEkgidpAFok3y2hBW6HNUZ
 X3VD1V0cH73BwBEFoWaL4f7WV2i8WwQ4gxYO2BPBqF3g3XTIdFg8gaOFJlLw4sPIdzqjclcuJad
 Mhu2Qjf+wYK+U6gdALRWlHtb3hcIxXfPzgBMUZpfFhHKq/xgQ8ckrO5BtT5EOdo5Sl2WwU+OFlY
 du6D1v76JmfWOZJGbiIbqoSxMOly5Q3/0hwz0OMaiFAPmX4OEKCzz20P+Yf10bvR+d+FhoSWeRT
 WoAPZ8FSWw108pbM41mZULjcHnfcfEZgZ57abrMB3kmov324K9PZyemizhM+YB8wSourdaQW4QK
 w8hk3H1kGDk98hAPTpg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

If qcom_scm_restore_sec_cfg() fails for one of the context banks of a
device, qcom_iommu_init_domain() frees the page tables, but the context
banks programmed by the earlier loop iterations are left enabled,
translating through the freed tables, with ctx->domain pointing at a
domain which the core is about to free. A fault on such a context bank
then passes the stale domain to report_iommu_fault().

Restore the secure configuration of all the context banks first, before
allocating the page tables and programming any of them, so that a
failure leaves no context bank enabled and no domain pointer published.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 7ecbf659c626..8e2fb0fd22ff 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -238,6 +238,20 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		.iommu_dev	= qcom_iommu->dev,
 	};
 
+	for (i = 0; i < fwspec->num_ids; i++) {
+		struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[fwspec->ids[i]];
+
+		if (ctx->secure_init)
+			continue;
+
+		ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
+		if (ret) {
+			dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
+			goto out_unlock;
+		}
+		ctx->secure_init = true;
+	}
+
 	qcom_domain->iommu = qcom_iommu;
 	qcom_domain->fwspec = fwspec;
 
@@ -254,15 +268,6 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	for (i = 0; i < fwspec->num_ids; i++) {
 		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
 
-		if (!ctx->secure_init) {
-			ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
-			if (ret) {
-				dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
-				goto out_clear_iommu;
-			}
-			ctx->secure_init = true;
-		}
-
 		/* Secured QSMMU-500/QSMMU-v2 contexts cannot be programmed */
 		if (ctx->secured_ctx) {
 			ctx->domain = domain;

-- 
2.47.3

