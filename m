Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365364;
	b=gqodc8/l0ryPMFJ35YmFwiZO2c3VKJpDqqV+IzYgK86rEF727Zp83OsIOa2yIGFyiMdQ
	 3b3ifbbhbrjBA0n6uFB0EtNnmGaA5eSYBxJpHWMZQlkwxPDI8q3Pr4fdfHVVSvnEVTSoW
	 tV6WyCSSCgHrX8YbDHgj286byTD3XYjOQTWgt6cnQTjHwjEGNANV0qBccR1+4c1eZ/oi7
	 lscze2D04o+rcWfgOjVUi+/SPtcKLNkSzwG2eKqLAOyByhkkzTDMVAqh+Le5ZdRL48Dfq
	 J9lrWe1Aq7CM0M35uZUjrI29zOj+VrnlF2q4EcndeVS7zmHKcOjJSxytxvNjf8oy16w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365364;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CUJdIzLVfqyTfE78znVUmvrEpaYj2NWMV/zsmSLIuS4=;
	b=c4w9saplAIkBEZlq5o+ah7NX3Sx7sHLsXRWPzPcE0hvTM7KpUf/ZXMJh43tt37tnG1cm
	 k8wuTANyNU9cQ8e1htKqbey87gBUxxxKFAq5R5tLgiLgfnyPBsGXlkc+JNV+eQHw0gaXw
	 HkWu6tDwD9csRfu6AOtrNgXRe3UYxRrOORbVTiE4P5Ml5NSAq5VfH6WiMTxpWUKnKInpw
	 GJ1IbG7llo/TUKS1YbN1yK30BDxqF3V/qeT4YC3Ho9Y0qDb/U0gW+dIjhW2E3EXR24gwr
	 KDNKcMa7NcQDdSvsSNCQ0Jg9IqLm/tet1KAmDhFskzuxb9+rtBLleoGreL0TI1+Hxig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q23Ytzch;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AfaSJtCr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45324606A336
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 06:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45324606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q23Ytzch;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AfaSJtCr
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Gtj52769993
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 06:22:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CUJdIzLVfqyTfE78znVUmvrEpaYj2NWMV/zsmSLIuS4=; b=Q23YtzchIGLcMmYv
	268WtVf2WLk+uK0slgyQBk3X9s/TkL+3Xckuti64AZzFwwQIgzOWBDxatEeDH7Cy
	ovarLXpti8MtyXC0umYNBWInFzf1M4gmZoONeIwj9qDNZqXmsQ4vLcbnFl/v1eJX
	kb7l19hyz8/YzlyGWSkIbCRn/Leh30YIRG+kFba1JvMUIiC3GMyIiRo7aA2AquYY
	7e0FJ3+qDuVYb+enVj4t++dW4quoeLv9xijtQhijpcijYYRKSiabNv/Lo3TkdeUO
	PDYq1n6MvYb++FY9QJ1JyebxdZQVQsKQU8JT+MQJ+z9sN3xIOzgiJjc+pAK8nbSq
	LqMIEw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s06w4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 06:22:43 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8d3a6306dadso422630b3a.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 22:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796365362; x=1796970162; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CUJdIzLVfqyTfE78znVUmvrEpaYj2NWMV/zsmSLIuS4=;
        b=AfaSJtCryhi76hmbRctns174XPLDXLQvskpSk3zr7MvpjnB9Wb+xYm9z8HIBBrFCOb
         6h2QaDabm1Y9NSuNbtHoXfQLTPxRAzHlxe3FoMI3xD4t1rgiD+1vSTYoupNMCitFJ6Sb
         vCn+/cS7xS4yoZ8gm1ZlZLz+EJVWynkxZysRfYnsW1YGpbrdvyPZuClZlcnZDbInM74h
         StxU3Ieuxdt/g5orBinySswDwxkJNDxgZLm1NJDLQba2pWO6d1lNzvLHzJXDj7PNgPgu
         UCUgbqC2g+ec18Nw8X/wA4H4fuYZvfBnL8WfEimelvQ+lukftMdubqcpDuDUGvoY0WqO
         nNVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365362; x=1796970162;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CUJdIzLVfqyTfE78znVUmvrEpaYj2NWMV/zsmSLIuS4=;
        b=n18QgYwHfKMA8rBiu57YtCx4W2jMtneZCsmQ2Oz6vGYESOWhXX2ZlQn3bjgs8sxtCJ
         zNSV5/c+SN0NLFpEADEcoIahl6OEoVK0/xWjo2AWo7xKD+dbGS+VAyYGyPR72Hm95mcv
         J5pc01QPBpljgJ5PJWXuC+MKfy98qMNr2DdhRRzuEkNspPUU9kiYf8WLGjlT19uAMWmV
         jZS2OS8FV1jV/Ipryc/0GoPfmebhQib0CDTbyuk/TJssk9nbett/4WqNkbRRQtlH00Gb
         ZsjA9BdFZ1XgKNHrx0smRwbeq8yDX5uE6N4eFWYVyb260Tuvupp2jpz1FT59J6Q4sL+o
         8/gg==
X-Gm-Message-State: APuU4Z82JG0h54eJcpGBDsI+j5k3E2xNrQ0sJx2Ly/wotcU0hpqRvihs
	+DI9PGzaYP1LbCwrmIYoL5oRDAdilSCFKU9bv9uEYBVwioEI2cMxEUSjugT/rZpw777xE87rDmL
	WipxRMHxUaCOoRImI8WtI1eJGPyIUlyUn5/FY4qAgsdcDewr2ywqapb0/lkNvMTHawRE/33Jh
X-Gm-Gg: AZFdTZciqF6QTQ35zTnMNJQHUtsznoZ1EUHua95SijbykI5fslQLuCwaJ31IXJlA4Pq
	2M8UHqS0TGPIp0fk0IEHgWNR+JPoZTOqhb4YkBjkUT1jcGhmq7NUAsT9ZHcddhWp1LFEGi7YO/S
	vxptqtxJ2z+sKxaKCY6lfhuKnAiYVP0KcuF7c6D3LGgqOBhtgqumyE3jFJz1p4TY29aI2Ehdkl/
	cxszLLAjkM9ojWPxzXOmCy6WUd0IyiFpAhJv6MtanICkhDtwQL6FrzSx4gRFMZ9gBJYo8kaMbEb
	YhB+BZ6pCwXYtUsIwlZy2Gb0L3Ree2gSjEmTVASsctRgN6m7Ug264+0cGolMmHKyqopMISeKSGu
	Xq8UHIvywBPSnbVznuckMjYY6DD6plcUnev3LnpXNgewEwWjpsZhMb4evUPmQfn3BVKSZOYAsYM
	sNdwba7n0b+tt3SkSfkymsiUeMEy6OSHGD
X-Received: by 2002:a05:6a00:3014:b0:899:74d0:8a72 with SMTP id d2e1a72fcca58-8de2eea85fcmr1157193b3a.59.1796365361876;
        Thu, 03 Dec 2026 22:22:41 -0800 (PST)
X-Received: by 2002:a05:6a00:3014:b0:899:74d0:8a72 with SMTP id d2e1a72fcca58-8de2eea85fcmr1157169b3a.59.1796365361417;
        Thu, 03 Dec 2026 22:22:41 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1397d865sm806197b3a.56.2026.12.03.22.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:22:41 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 14:22:28 +0800
Subject: [PATCH v5 4/5] arm64: defconfig: enable NVMEM_LAYOUT_QCOM_ETH_MAC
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
Message-Id: <20261204-nvmem-byte-mask-for-split-macaddr-v5-4-13c12a99383f@oss.qualcomm.com>
References: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
In-Reply-To: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796365347; l=689;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=Q/cJ57FkExjzhIyTzcpxib2+laUqEOz5+y++DWfBwUA=;
 b=Giu3RRT0lR3ZUmiu7Bovq5+qfqWZ/o4FGejcJBQBVyNNw64rLKgd7ooKqoeU130i6Mhy6prHI
 dp3NJ5Du0a8BK4Dgz3tYCTd0/Kx8mht++ZgR9g3GV8lWPnj/5btjJ3Y
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyNSBTYWx0ZWRfX2MNsIpQSUDGH
 IMGwUTet6uupRNKYpPxKTUqPV4lx7DBTvNnVr185ara8PQZw9gK3VFXKx5FDS8oiwokfXDpfFcD
 lvXgNMxbXi5XMArEIHk+yuHC8uilgm1n6qVC8/bvsP4sEFIj5ULYvOcKTl+3gSrOO/O1O6qB7pQ
 R9LAoJDJcVV1yDuPYGp7LlDkxkGII2k9XEr8rbb6LH/qXNz1XnYQAKM0naS0lr0rVmBisegFAM3
 hPogXxO8iMcvLntu2Y2Td3bDSw7hyqdf4WN4ryAla82ezKcs7KUicDZYL/uQPQvrLEpXyx+12sR
 DKdmWaL1gS5+C4y18J2qkPmDUEJ0neUEpUrWLLMc7wOn/V2Cb/0jF6u+2BLR04+5DSKa16+f9DO
 B6z864qB2OCSDpNL7aMa2NaO5kqEVtZCFXVKhGb1aKm4GoI+1dX6/YQ4GtZG1b5TFuMM0u091Pn
 Kpx2XrQq7mQbJnY19dg==
X-Proofpoint-ORIG-GUID: 0lXpjXFOkSM0MxRANtm9fYGNpQjDqk_0
X-Proofpoint-GUID: 0lXpjXFOkSM0MxRANtm9fYGNpQjDqk_0
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b125c33 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=_cjplTEOFRalOk0HfywA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyNSBTYWx0ZWRfX4wsfxP5Fya/T
 B2ubWI1f5I6yGN2pSbOD6jo/Ov5OWpAjSJVY/xjGWtaWucdeK89j4ku8nJfncQJPCCLrG5dNegy
 O12kAT5TB0bjm5LggXPxuzh/eH4LsWk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040025

Enable the Qualcomm eFuse Ethernet MAC address NVMEM layout driver for
arm64 builds.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21..f7355450f22e 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1728,6 +1728,7 @@ CONFIG_NVMEM_IMX_OCOTP=y
 CONFIG_NVMEM_IMX_OCOTP_ELE=m
 CONFIG_NVMEM_IMX_OCOTP_SCU=y
 CONFIG_NVMEM_LAYERSCAPE_SFP=m
+CONFIG_NVMEM_LAYOUT_QCOM_ETH_MAC=y
 CONFIG_NVMEM_MESON_EFUSE=m
 CONFIG_NVMEM_MTK_EFUSE=y
 CONFIG_NVMEM_QCOM_QFPROM=y

-- 
2.34.1

