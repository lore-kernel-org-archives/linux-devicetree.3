Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908927;
	b=d/R3NdBc0XurjmLtRjNmsktyBXUYjnpzxMOIYbPZTET8DoUKjKIx1S3CSubAposOVuJs
	 pEUj2LH1s1zg1MRRsh0G1aTcE2i9vOT039trtiE0DEK0k7SqRrTY2mzzlt0LjY29wEvE0
	 d5a5wyL0Uk+9P/B8TheQrr5KGMNmzQqKFuEtNXGzTMrZSez2wD9nn2+J9ehK5omy41r87
	 613bkf8y8slGp1sU/SKr3bl8wL8wst5GpOxPBo5VUlnNYOKZSJbVJ+aoyQ218bAzetsVs
	 iHunth4k2SUYxNX7uahkX7QF3/1CUHtd7iIxiOGj87WnDB48/Av4NzCUcn+rm3RLeXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908927;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0+q+/ZFN6FjZvEXdtX1WBRB/WhXlvZEynzg7vcOsVUQ=;
	b=NQ8AwRTU4DRwmR6NZvBno3hslNcYexCerIcb5eywRQHgUC2dolYIVWfwIyTo/43i0CkX
	 hoPiLhQsStUUtapN08vA1/k1+i7eJ5MPnE47pNIByiQZm+aSd1QTdV+eeP4x95IHwm8L+
	 5T4EOm2t+Q5GLGcNtcfFXCMTkL2QkR1W3jT08+YMp0oeLenWw/tdPxxLLlJ7Itb7rkv+t
	 KkEuWHz01ia/JLTPAS6aYSpjL+u4y0DSben0cL7RfEevaHP1o9aNhZxh3MJTj+vbBjhwH
	 Zak9gsNKlyzPGob8xDmzOsF/Rj6jBQmeNy2/G29Gtexz08vS3/9DuI9DeXQNtRvHl7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGp5jaoM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="aEz54S/B";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5CE9606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5CE9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGp5jaoM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aEz54S/B
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8K1gS513212
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:22:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0+q+/ZFN6FjZvEXdtX1WBRB/WhXlvZEynzg7vcOsVUQ=; b=VGp5jaoMI3k0otXz
	z/+RzA3vMnKMzztFhmlaO22lc2TTIwSOTXCmV5mML/dAeDQ6CZE2775dzXuTSOlq
	cfwHk8WUSV4eFcvOv58wD+L5MwLABleJ6N4TXTf2e1WEWadLosfBuSBgqGtRVly2
	d1PKDA5bGJtDLNRHDUUEr8iKFw0BdAmJQNTAz0mvpvqsNdXcEqykTkLJgelxj9fe
	NyM4khtdOmseAp9VbfLSM6ey28lVobCvtr9csxAt19ATvyH+W2AcaTslwZV4pvWV
	vzOWLiVSXE+OWkWJvOX5SO3mIP03yuovZKgS5xtRbtDRyte9zgMIoewCw8jr8/I9
	Y9+qxg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k3whx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:22:05 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844e383so400782685a.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796908925; x=1797513725; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0+q+/ZFN6FjZvEXdtX1WBRB/WhXlvZEynzg7vcOsVUQ=;
        b=aEz54S/BiV9h1lp8ylx0vshaTeNtob5mqW04IqfI2xGprSN/GsXR2Tftpja5QIqiIq
         LrDQuYshaT/Igq9/Mc1XgVx8JU2uVxYrZfAdboQcbIW/Zl56AGFy8rTNPOj7ZrTGU6p8
         q8a5chuI2NDuv2AedPIMgeLDYqaLTLY64NKIu8tYo/0C0iHHRSHYKzQUOgFCF5IDxias
         nXanzvQJwkLsu2ayaH2MzWlKnQtdZXAbHCEhtrcHlPl47vfyOKJ5R5Hj8SKYU9g+eTV2
         8b4BvWhVDvwDYrrwrOozPc7QOX4Rig2np+QDMXsQL9EidZhbhkVQP+J3bton1kpreMkm
         3CDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908925; x=1797513725;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0+q+/ZFN6FjZvEXdtX1WBRB/WhXlvZEynzg7vcOsVUQ=;
        b=QLtmJGyzNCxpqLpUu2thSQ5ixg4Dv4ZS9kxwXrNpX5rePJIAf1BHZzWSGLN8vnBvHe
         8O+kx0DDh+L8mvSVPI6UTkY2RiK/3Jkul3ZBeIXw7IWxVeZyxDJt4i8s+3g/RY6fYjdL
         rat0tQOE6tkfn2JTBLS4g2VFfyAhiuJAAJy1h1FgxjI4ueC6kiYkE+HtjVGNmqQPnxsx
         tJt7OrDHpjd87E+QqwN9UC8HcRZNHzENX6HRvsPOGnPiwAh1i/DdiTqfKUAZrx382kGA
         8/AaNdtiq4TosCtoZVsn0dSgnX1gDG6VI4dJcajWwcNVTRnleAWhJ3Z/GeLf/uycO3sd
         PMeA==
X-Forwarded-Encrypted: i=1; AL+hErF659YmS+KSKPRciqE8MvbFdcJD7BAtL9qQ5hSLovLYvExhRgQ9FHYDSe8TAflWebU0UYctwwdw12OB@vger.kernel.org
X-Gm-Message-State: APuU4Z9Bwn8WfBIqF5ixoGYUfKbg5ji9JvHXjrXw0EI9q3ujF0dmZtv0
	WeXyioj8SYia4dFnUM3x7EW6oBGtTFvcM8GebgZP43ecbIP3DP1MoyojIwahlNDcEZ7rqLxEyKx
	KqDwd3F8RFwSOtzOa0hIdnw7eZATfOCIdja7swds70tMyc+js8AEXT9+FC04NavJNZoXv3Fj6
X-Gm-Gg: AZFdTZcmq2vppdbDv6RLBHN7w3zR+KhDMASze1LPJqbfQLE9/5twOZfBRVxVZQPrTeP
	dYg4FxlvyfFqlH1mE4y1KSCObEx57UDCc3rcbbZz4NMCoGN+u4p5tmU1c8A4lg97WjqfeCNJTc4
	DkkWS7TtSql29VkLZCbxEGn/7IG3vd/d749c0XIioURiJQtlC43uvq+c7YTw2LQLifkGrdBclG0
	8+0EKGoRS9zSF9gVB2vR+v2B9ppoxdmS8SXzecw2gKfFmY7w3pf2bm1Czzr++pwQ8Lco7IvdOUr
	/2RwAL5NAluJciwLcLVu25J2dGORovoYU1itKSLjdiFzxIFaT8vvqaWENNfnIRYd9AyQQilbFX5
	YMraR0gVIBRWB11JHOdq5dYjNJeJ+5tUcXpzUGA88U9B91yE33x/7YuY6c4LaHfwhkcM10QJ9+8
	v66BxOYCWLrwgu0O8OQN5/bKpXkHsvJWkCQUIYEZjjysvZeDbflqevGcC3q7vJSg==
X-Received: by 2002:a05:622a:4d8c:b0:530:fd73:6c22 with SMTP id d75a77b69052e-55e7d6f2216mr84634821cf.0.1796908924901;
        Thu, 10 Dec 2026 05:22:04 -0800 (PST)
X-Received: by 2002:a05:622a:4d8c:b0:530:fd73:6c22 with SMTP id d75a77b69052e-55e7d6f2216mr84634131cf.0.1796908924157;
        Thu, 10 Dec 2026 05:22:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045865132sm12370581fa.27.2026.12.10.05.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:22:02 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:21:56 +0200
Subject: [PATCH 1/2] misc: fastrpc: Place SDM845 SLPI session buffers in
 their SID window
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
Message-Id: <20261210-sdm845-slpi-v1-1-b6060bab638a@oss.qualcomm.com>
References: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
In-Reply-To: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4910;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=JlZGPGAIJg1E412Sl+Ps72WPxpq5cPjdpqSrGgbmFM4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrGqd32jYOsTIijHkr7YzeEA0yssiNC8GbUEqws
 nGvw0ss3XWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxqndwAKCRCLPIo+Aiko
 1QFjB/4xr9fMxeWtKK5edX2RNfrJy6GKgWZMWqu9+CNPn9zgje8UMb+Qv+vcYZ1hQD9xZ5EuU9o
 TPZGBpZR7Zlw7mJ+pCYA4NYowiNnnmxsMn99UwnZD4V3elD7z7zJXXHLNM2etmilLi2XhF8HJg5
 Pjw0vo3QvdGf1gXnNdmxu63HbAfqBvGil2fJdpdF2xpAKzjeoLSD+RcEK3f98xDNfXR5C02eY+1
 gt7xYJCpC1wbMB4PNrud7YEes2tBzXyIhhOvmg0x2dHpx0NkdUa8JfqatUltT46MHgV5Kps5gI+
 RPLgx0G50GnhVzaUoXoEFdCLwAJWsHEEfdE80YvJJ85QlRHM
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: hn1mEbfvXaeYDCPz_48YsPfUcgldTYfZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX3h4CFh9jjs2l
 b1ZmMAxAy2s7FIToMbdURIdfT35hj5X6vEMaHMgtPX6CVmVaCfrdbZSGs9POxVNhGpkC9Btjwnw
 hqL5gP+DIG0AxHY9W2sD+t2+B27s3FU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfXzxcwlUZ0/zib
 CbVcE7LNZyFllAojDjPCqJnE6KVgvR06j9RO/sKYE7QYhLvWQ//4e+Tky6aFsW3upG4jYznuaym
 iZ17PZw5oa4qPY2HupkSa4tXNQp3qxcxiUy8iZroz/vq29At3SR2LkGU57L6xi4ZzoWzBruEr0l
 99PfUcNOvWtivcj4fICqlAqP9KpeSx/yzR+G77rQ+DIAsauamhUJ35PmW7RVlSV8sF5KtaG1l0d
 gSstzhi0ofjDxVaWOjCS9kbd0fFjgrk74wxNuruRt0rjgApPq1cVyTGs0TFs/WRhrXRAT+TJxav
 s6h9iHDGCqSl+fFFC+YzSevBu8mDQN4EY46rRuac+ukqqrtRqP/xtIcdOMz2lZPth3o2veAqu8P
 8uLdWPPEGbT2CpIhfpWT4Qudu9yLYSVq65ZXyLcOm51H9dQwCnsoPznbZg62ct9pzy5Id4QUMvG
 Bmy9OI5vAT0ZIP3bImA==
X-Proofpoint-ORIG-GUID: hn1mEbfvXaeYDCPz_48YsPfUcgldTYfZ
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1aa77d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=nGn8wzwZRQoCXGdgne0A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100053

The SDM845 SLPI selects the SMMU stream for a fastrpc session from the
session ID in address bits 32 and up (SID 0x7a0 + session), but unlike
the other DSPs it does not strip those bits before the transaction
reaches the SMMU. The driver maps buffers below 4G and adds the session
ID on top, so every access faults in a translated session. Without the
bits set the SLPI uses its default stream 0x7a0, which belongs to the
hypervisor and only reaches memory assigned to SSC_Q6; anything else
there is a fatal fault that resets the SoC.

For the SDSP on SDM845 set each session's DMA mask to the top of its
window, (sid << 32) | 0xffffffff, so the IOVAs already carry the
session ID, and stop adding it on top. Each compute bank has its own
stream and domain, so the session keeps a full 4G of IOVA space.

This relies on the IOMMU DMA allocator handing out addresses top-down
from the mask; the DMA API has no lower bound. A reserved-memory
iommu-addresses region can't express it either, since the compute
banks' parent has #size-cells = <0>. Check every buffer and mapping
against the window and fail it instead, so an address outside the
window can never reach the SLPI.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 49 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ea0adc8f8d75..ba56b7d507da 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -340,6 +340,8 @@ struct fastrpc_channel_ctx {
 	atomic_t ctx_seq;
 	u64 dma_mask;
 	const struct fastrpc_soc_data *soc_data;
+	/* The DSP emits the session ID bits as part of the address */
+	bool sid_in_iova;
 };
 
 struct fastrpc_device {
@@ -377,6 +379,8 @@ static inline dma_addr_t fastrpc_ipa_to_dma_addr(struct fastrpc_channel_ctx *cct
 {
 	if (!cctx->soc_data->sid_pos)
 		return 0;
+	if (cctx->sid_in_iova)
+		return iova;
 	return iova & GENMASK_ULL(cctx->soc_data->sid_pos - 1, 0);
 }
 
@@ -387,9 +391,23 @@ static inline dma_addr_t fastrpc_ipa_to_dma_addr(struct fastrpc_channel_ctx *cct
 static inline u64 fastrpc_sid_offset(struct fastrpc_channel_ctx *cctx,
 				     struct fastrpc_session_ctx *sctx)
 {
+	if (cctx->sid_in_iova)
+		return 0;
 	return (u64)sctx->sid << cctx->soc_data->sid_pos;
 }
 
+static bool fastrpc_in_sid_window(struct fastrpc_channel_ctx *cctx,
+				  struct fastrpc_session_ctx *sctx,
+				  dma_addr_t addr, u64 size)
+{
+	u32 pos = cctx->soc_data->sid_pos;
+
+	if (!cctx->sid_in_iova)
+		return true;
+
+	return addr >> pos == sctx->sid && (addr + size - 1) >> pos == sctx->sid;
+}
+
 static void fastrpc_free_map(struct kref *ref)
 {
 	struct fastrpc_map *map;
@@ -533,6 +551,14 @@ static int fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 
 	buf = *obuf;
 
+	if (fl->sctx && fl->sctx->sid &&
+	    !fastrpc_in_sid_window(fl->cctx, fl->sctx, buf->dma_addr, buf->size)) {
+		dev_err(dev, "buffer %pad outside session %d window\n",
+			&buf->dma_addr, fl->sctx->sid);
+		fastrpc_buf_free(buf);
+		return -ENOMEM;
+	}
+
 	if (fl->sctx && fl->sctx->sid)
 		buf->dma_addr += fastrpc_sid_offset(fl->cctx, fl->sctx);
 
@@ -1007,6 +1033,13 @@ static int fastrpc_map_attach(struct fastrpc_user *fl, int fd,
 		err = -EINVAL;
 		goto get_err;
 	}
+	if (!(attr & FASTRPC_ATTR_SECUREMAP) &&
+	    !fastrpc_in_sid_window(fl->cctx, sess, map->dma_addr, map->size)) {
+		dev_err(sess->dev, "dma-buf fd %d mapped outside session %d window\n",
+			fd, sess->sid);
+		err = -ENOMEM;
+		goto get_err;
+	}
 	map->va = sg_virt(map->table->sgl);
 	map->len = len;
 
@@ -2495,6 +2528,16 @@ static int fastrpc_cb_init(struct platform_device *pdev)
 		dma_bits = cctx->soc_data->dma_addr_bits_cdsp;
 
 	spin_unlock_irqrestore(&cctx->lock, flags);
+
+	if (cctx->sid_in_iova && sid) {
+		u32 pos = cctx->soc_data->sid_pos;
+
+		rc = dma_set_mask_and_coherent(dev, ((u64)sid << pos) | DMA_BIT_MASK(pos));
+		if (rc)
+			dev_err(dev, "session %u DMA window setup failed\n", sid);
+		return rc;
+	}
+
 	rc = dma_set_mask(dev, DMA_BIT_MASK(dma_bits));
 	if (rc) {
 		dev_err(dev, "%u-bit DMA enable failed\n", dma_bits);
@@ -2773,6 +2816,12 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	secure_dsp = !(of_property_read_bool(rdev->of_node, "qcom,non-secure-domain"));
 	data->secure = secure_dsp;
 	data->soc_data = soc_data;
+	/*
+	 * The SDM845 SLPI picks its stream from the session ID bits but does
+	 * not strip them, so the SMMU sees them as part of the IOVA.
+	 */
+	data->sid_in_iova = domain_id == SDSP_DOMAIN_ID &&
+			    of_machine_is_compatible("qcom,sdm845");
 	data->poll_mode_supported = soc_data->poll_mode_supported ||
 		of_machine_get_match(fastrpc_poll_supported_machines);
 

-- 
2.47.3

