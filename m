Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566284;
	b=Yk2SWYBlifc3Tb6+wZwQFghr5fA6h0V7rqsOCmsKwF+pXzVjrgM/OurdQPoiXuetIX86
	 NtnCxUgOvGdjUfVDPGE1dPuwpN0YiRAjqkx6/M/l75+kQkG4lKokiaDx+oTnrC1ewJsK8
	 7nVuy/BlzckOCoh94fD0ptjUz2whz5c+6s8NEm3dOhyUOh6dnaVGNlSkd+mnIO9e7Ru+8
	 JDnYD3nbGGeSb5bH+7U9bsTzmLxpuf3zPvSeiLRsUDpkI+Y23uWUDb3LehuSEH496xxma
	 YSsXRMd+J3Y0R3xqVlXSS0S3vkFfYJ74uk8Orz0ARa+MPphtT7ciX1HIgywaZ7aqupw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566284;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
	b=SE+cVcBLtYOGRliYZV+1ZX2pyPt8n60K/9tP0JdmRKb6I5kOHpjINT3DURWkAVH4U0sj
	 n08f4LkBQ5LVL3L8XpwNAb4VLWifCW3fOYVpAeyGm1qVcRlrMULVhGNtal8UcmbqqCb+p
	 fDafIYlnQBHL8Q8VAZ7sGNmxR+NmDE9r4/dn7f/bzK4Tceg0OSWaqSghZ21J5IFjMl52r
	 qb/ny+xmU0XPrG5WRMOdFhk031ERMUHUJoDIB6W8DUi+1ndu5F9R/Dth7fNqVQ65ncs63
	 YJIJL85iwlSpIx0JYUEpwd6J5KxEjIwMUyubdfHwVvc0mUewROIhCWPz/gv94y4Yxrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=En8poPGt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sn9SQMAP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22289606A690
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22289606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=En8poPGt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sn9SQMAP
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBfkQ3641039
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:44:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=; b=En8poPGty431Sx+4
	6IUYOr3NHQaumAYVVoWV5dPQpVW3etKHWUPDofhUAYTZDAyVUpWh4XO1jwuRfcae
	HMjXPqBqwQo70OKuqFF1ecDC06NjmTqotDCrnAJPze8i98W0tIl5K21CFi+p+BcO
	PopUX89bhrdEcOeHA6xu9Hwz8kiD67+lGqi46LLLwZblK160H5FAxb0TYweZiFyx
	5FWGRrlH/GUju7xtey4SkLg/Y7rX8KDFYsE4pcXhpeJbHefYQnPCEH6M/gfgLiVb
	TQDcDECguqCvaXpcA3AkKcfn0KnVBa6R+HJ6DO5zaNsmDQVRyPDoW+iFrLE6Xv2l
	WdGueg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juphn510r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:44:42 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9264e1e1959so98000256d6.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798566281; x=1799171081; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
        b=Sn9SQMAPW+zGVJkbhbaFSdy+aIIj6zXZTUIseFWW5r2+k7h1TK0g3EiwLcPmHphiN+
         d8KMZVAa0J/Aqz6RhbhYlqXFQpdHhd/9U55KrbRazYqDgD7s8dnB4Z9X2KWgcwIJowq2
         G/FMUo+MUmTI8iH9W/Lfv2xSduZZV17HvnbiMrWHR1ArOUIZgfg/68RFLNljcMo+IYmn
         3pDADFnLQIzk2JUscYzGzdUQMPdMfvGgKWaMbYA1eItL/L/Emm18AcW1H/oZtU6plQlM
         umdF0DUTqCleyBmspq7yApDAIvxcdKD2euJeAzogtuI5SSZNk4IyqnZiq/MtNHtemguR
         IXcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566281; x=1799171081;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
        b=qisQ2Ahf58ZNquAIGjvNl1dtHygRmybO2q5zgcEkjXQddcIa3C81WyDUqraRqYyYa9
         OK6XQgNmqlrYZW2WEcTJTFAK/TY1DiIzZGyFjdM5U9jn/M9sbTx8vHclLbQEP44sNtkP
         2Y+hRPa8+sf2gPnutmh0usQOzzz2HKsluuHzzCg/k/+ux69sq59Hlnl1VbGdrulmr9t7
         uXamSP2c6IRAgyIQ9yElgDXb5Tl83GClxPKEfpRLQmuM6E/YMccSkEyiRAFnIehAL+8F
         WmLo30jcpbuqkQGQ2B2SuRPhjVS9oyAZ3C3o3wZCxanHDYiqUs7ZCxN4zckHhVbgTLdN
         xCCw==
X-Forwarded-Encrypted: i=1; AL+hErFcqL2wpbg1sSwccAXdnh8Fc+myKJUo/aAFep7gnDLdWYCzfz3K9ZRXRCAFnhz0NSGLtQKrbuCAgqjT@vger.kernel.org
X-Gm-Message-State: AB4q+uGWW76JhkEJcXcKa9otA/3h8biCqgyhBVmY3X/IKDFRAQ8p1yg8
	8vwgUgAEYpbvHDi5NzFxe1ARvTcIjkE1APGxP6jBQXrqyMsQUpNeCNyT9RyltBn/Hm4AH0Ke+In
	s9GNZdI9SrTwCe1rm1VS2zgpRCnAcH379TGLPmGG45tKhLlRlhUXAbPJteSVst9m9
X-Gm-Gg: AZFdTZeKSKlqyh2LCkqZiwZrR43Y0hGCYEiWG45lwTUb0Id8KeRVgXVlr1XZ/fJr5BX
	siyFoZ04/uw4YxqaSonApstDdEUF37HEKLA7StFbOv35lkc2RqHUSy55+zWxSoEyd8XK6WQIOIN
	6yFmAPiDClgtXci37plHB/TnnwrI3jPlnt2hHUou45ujQeFRSfqxmXehTPD+ZbWlNg05eSnlon0
	Kon3d7L68dZ41OqLQf7Lh0s/pkM1tN66jwZTGukkFmTe0fTSd3+0nnT5HBAwpZd3d4Y0MXVEVps
	U2TsMFGVlgy2K3qPztQdoHIcgsrjHeQLap4zyuwk72nrgP9U/PLY14DU0Y7x670YeASqanKxPZ+
	r8bWyzTY/6HR1ZXFZBlVh1rmsX8pck6tQ4SWCkcjGhxrEQKkjsXQzezz2Wn+4e6j7nxG8Mpk4Mo
	boz48wr2clv0uGIzJ500XYaadBqtzwfza49xy5I+qPU0EOzaa1mIqIpCW8juMkOLJUW8PUUyVQ
X-Received: by 2002:a05:620a:3903:b0:953:7eb7:306 with SMTP id af79cd13be357-9562ad8df52mr5257078285a.37.1798566281419;
        Tue, 29 Dec 2026 09:44:41 -0800 (PST)
X-Received: by 2002:a05:620a:3903:b0:953:7eb7:306 with SMTP id af79cd13be357-9562ad8df52mr5257072885a.37.1798566280762;
        Tue, 29 Dec 2026 09:44:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c755fac11dsm177544e87.34.2026.12.29.09.44.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:44:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:44:18 +0200
Subject: [PATCH v3 2/6] interconnect: qcom: icc-rpm: depopulate SMD RPM
 child NoCs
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
Message-Id: <20261229-msm8998-icc-v3-2-2a9e88f2cf4c@oss.qualcomm.com>
References: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
In-Reply-To: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vladimir Kanishchev <grenudi@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2196;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Xh72lNqYplYKcJYE7R0i/iKu7/QRhdm8ZKGDpnSua0Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM/F85fwRNQPTCz934YunlFBlS2e9BM0y2+IhD
 6HHQwuFkciJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPxfAAKCRCLPIo+Aiko
 1WvmCACrwD1SZLuYVbVudsp2/aBvHpRS5oIsKG64nQy9yZvAZfUnuwU99DQNhVSL8fgspE9dKO9
 LyVj7KszAFZQvW8PuAxoqwnnbu9naRTbMa5bUcJPCyFrxv/sagZ+pk3gkX0CTs+HFO7srVdfWMV
 6PJiR43zkbFL2RrRpnMIFyvLTGq0h7p5OXRQf94CVabys+wZFyX0r3aPr3A8UPSBFBGQ1XBD3jN
 AQJqfCyaS7FhtWbVroV9LHrkew2MYv05ga2msZnWVZ8bH9xC+giryapC72kSiSEjykZF9GGUZv/
 tZtS53Rk6AvjrNy2UMPe3iQEdEwqs7/pSlviFcAlvF6VO6Rm
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: -RJ9PIsSkrEbrXiCmeXADur8dRWoQO6q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfXxcU+zv80/lik
 USeLohubwsMGPLEWpFDCB/ckjrTyKRBvlBw0CVC/7t7b2kHf+2dzgof+l25d4RJMlXr2TWN/81/
 VHBWYjJhTxc9hnUV5XFXpIAWg3eV970=
X-Authority-Analysis: v=2.4 cv=OYMNnRTY c=1 sm=1 tr=0 ts=6b33f18a cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=e1y0tE9BwqTnTAXGza4A:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: -RJ9PIsSkrEbrXiCmeXADur8dRWoQO6q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX3HafLK9n+xt/
 Hq0+UD1pEAA9c5jvTLclPgRqLo0x7bUIm7xyJICRxjIayAtjuAYZCuT0PjUnaiaIQdMuYkOtWSW
 vwqcsqsrZW8KqaqTfk+RTg/Yfx5Gy//OPe2Ks++XvlR0BxgGnAcbtUYIBTnw1hi3PPCeTcbRBii
 AKmXOo00fNRv9mItMS3h3ET6xQV5s+wrYR2RixMquALb/Q2OIcjIFjYq49C4JSORjvI6dNljRiE
 5klZ9oMAhcJKXcyKYfGGiDwc+4Q1Ril7eGNCYv8p+F/QlZyc6/UZDcx+CFJ87qfy0B0g/Pn3CFa
 y3WkWB2oRTQo7PKH/uJMb53T1iFimQNE34kNso9xnSmCF5bxmFTaIimvsG2adachwM7KQ4Do/mL
 fT9c4bMuyxOxlcveprjQ1irmIl4c78muz50Dhw4QNp07Ah5juQ7GgX1cEpxzsaL/pKMVilmJmP9
 Jj3ar1ZVLpzelmQk5aQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290070

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

qnoc_probe() creates the child NoC devices (the QCM2290 and SM6115
virtual NoCs, the MSM8939 SNoC MM and the MSM8998 MMSS AHB NoC) with
of_platform_populate(), but nothing ever removes them. Unbinding the
parent NoC therefore leaves the children bound, although they live in
the parent's register space and use the parent's regmap, which devres
frees together with the parent. Binding the parent again does not
recreate them either, as their DT nodes are still marked as populated,
so they keep running with the state of the previous parent instance.

Depopulate them at the start of qnoc_remove(), so that they go away
before the provider they depend on, and on the probe error path, as a
failing of_platform_populate() leaves the children it already created.

Fixes: e39bf2972c6e ("interconnect: icc-rpm: Support child NoC device probe")
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
[db: use of_platform_depopulate(), also on the probe error path]
Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/interconnect/qcom/icc-rpm.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/interconnect/qcom/icc-rpm.c b/drivers/interconnect/qcom/icc-rpm.c
index a533f0f15fbd..f2ed7b852289 100644
--- a/drivers/interconnect/qcom/icc-rpm.c
+++ b/drivers/interconnect/qcom/icc-rpm.c
@@ -677,12 +677,13 @@ int qnoc_probe(struct platform_device *pdev)
 	if (of_get_child_count(dev->of_node) > 0) {
 		ret = of_platform_populate(dev->of_node, NULL, NULL, dev);
 		if (ret)
-			goto err_deregister_provider;
+			goto err_depopulate;
 	}
 
 	return 0;
 
-err_deregister_provider:
+err_depopulate:
+	of_platform_depopulate(dev);
 	icc_provider_deregister(provider);
 err_remove_nodes:
 	icc_nodes_remove(provider);
@@ -697,6 +698,7 @@ void qnoc_remove(struct platform_device *pdev)
 {
 	struct qcom_icc_provider *qp = platform_get_drvdata(pdev);
 
+	of_platform_depopulate(&pdev->dev);
 	icc_provider_deregister(&qp->provider);
 	icc_nodes_remove(&qp->provider);
 	clk_disable_unprepare(qp->bus_clk);

-- 
2.47.3

