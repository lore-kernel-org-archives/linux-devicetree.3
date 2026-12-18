Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635219;
	b=ksK6w2xTgbRk+CveCwfkwqHov6puGfw5qLEOJIoVA0uJejHHLs0WZk1zkHO9rq9gp7qX
	 0VZUMSiF11AnkTHJgRyFu8Z1FO/GmxTHWBXLJCs6/6bm9EcHv78dCIG6JmgIkBnyVSOug
	 Tfqs8zj3iEtIXUP6EB93ce1z7MKRoHA8Ft/EAltaukmPIq1GRIfYpt8yAWVkSmQZ7EzuW
	 4wgTfBYhykF3qylj0t49FLRJCVgDQIcXtov7OBPwPK98eYHD6HWX5WbeBreMvK1xptjh8
	 jDBLmWgvnf58e7akyTdEjBHBwd1gC5IsdU0dVSPN6A6v8fe6qmaHsR3fWTDl8q9qdXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635219;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=;
	b=HIyj7wl0IBicEDlC5Q8fCcZzNK6A3fUxV1UpuoJ+ZHOBGI3/0F/KXYtyePUMqu1RUTQP
	 a3lGn4nyfvUUYsL5qOqDzqSaymN5RZna5+SDled5nZ8Q7VdimZMyQ9QGHLcgip6A17awq
	 LrmkS4TQDOst/8SUa7Ux3tpCeM/s6175cGoQbCtv1RrkfefDydKXuLPMMduJct4f4Qq4h
	 eWAK38sP7Br85ZiKrgrieQfiqAppkGtV2l7qYC7Ly0WbHfBvnQjdgKbIryAOt9JvHYiNA
	 D0o7WRbYY+J/1M0yLAuHJK/3YFvo5bPe2ZA+nS0ObUyunCxOp+GrTyXqoIRwH0BnisQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XeXtxLID;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahJeFkaY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CDC606A68A
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73CDC606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XeXtxLID;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahJeFkaY
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQWk9331576
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=; b=XeXtxLIDwX5TpohL
	E+KfdbzoExwgekyjMO4tFudfw1DBSaPMhe3FB0sRGv+o4If9Im4lnnBBC/9GZKXL
	jKdzCPU2o6Nxwfcf+zf4HOAK7XHerVoDkgzy5wO9OX1eUIWD8WNwEro+HTDhUPid
	PXQK6WKt2GQDOOwHdhxoAgd2tcIq4kSFNACV4Yz4G9BPZCI9KIMJaTshC9rMU8lC
	SLkcWBFiUjRQtgSQN17M4w/VRW3kV2K7nHSEtGc3NNYcUZHfMjZ0JcaJsGOL0qsl
	1qDRwmj1yvaJYmNAwSMWS7lHycbYc6TNBgdHsSoLTFsQx3dm899prK0Qr7QftU+w
	4BojjQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrqu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:06:57 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95041ca2e02so310173685a.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635217; x=1798240017; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=;
        b=ahJeFkaYnOSXoYMNJc3h8kzIOOhHVv0rZgK2vds3sMhVbMxqP3SXBLsnteZAt0NymG
         3vQQzhFkQzn517EZdYrakJhqOxnY33oY/aGziN8MJWmKIHAoCe4r4k4kuYbhswD8K7Pc
         bsWkQuDwA/HKDbUQ5temis+lVWxJrIUzYdFSfS/YfiFO9XAeWu1lCIf1PyVi2z7AzGdq
         KxH1aNhzb+Xd0XjA4HEhvxxxIoCsfnpuDPyMUGm9pp66o+p5BxJEWXaDDDf2FD/rheX4
         uv/qCcORjpZBIr59/d9FQcno93dhWqFdVsYZSzfeXvQ1tQ1xB5lieuIxbwi7U5v2h+qD
         s7rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635217; x=1798240017;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=;
        b=dk1yXWXLRUoc1XwZclLop4lRLkaqyzX8Zw4ZVg6MajWEdno0IQKdsBzXXdmwmAe7YP
         xctULb1sL9EH/5dEFG1JKEjX+Vbe9osnpoWBxNDPNqIgQ21XBewB1kLH9/wqSKcrn2qu
         JHGck1Ib5yW6untidJWo9D2pjHoUNgxFON+RBF4Be8QHHClRdVljC9tmoijCKtMSy/Ab
         JVM4wnxhscUpxq25iWQ00Op6qKjcBgw0nN96Ao1nyYc1mDKHh8NOmD3sKjf9BTN35Reh
         DFuU4fRBW1oJXBiY7VsEV9DMUf5lj3oOM6nZyQG1pUqQFzmGH3Hv+CBWhvB6mJHd1wpd
         yESw==
X-Forwarded-Encrypted: i=1; AL+hErGBUXGmYPGBBziaIwmA7ZjTb+pTG8s5CTRkG6hSqETo6zPHi5dFr3XOhwyIgZ7ntvd7fw4ys7voIP6D@vger.kernel.org
X-Gm-Message-State: AB4q+uFTIh78q/LXOQ2wgjgKLc8+sR8hjH/m77Q6I+q3a9JeCRnsj5Fo
	BExZp75XzKcN0WRCyJQ8cNpyfHP7KPY1noTBPui4E/NxYxcA+7NnBTnA1rYjLcWWjJoTa1QPr/q
	AAaBHLRtcf4AeIVHWZ1O/gUtKdquMYdsJeDpeEkj7MfJrT/FO9qY7fbJ9wFfeK8iF
X-Gm-Gg: AZFdTZfhipXFSeT9eNsOXFOkQgb4EPvjOTuVFhWeqlTtphhLK34eprliZJGGBS/hEZ2
	hdoh3cqbTKA5rGljHEpMj5ywz0HY5J6vAiAKquvq+BxAXjvwKuruvukA1hb5IkAliUQAv6CtZwy
	CoVT988LKanaWNwS5Dnw7vu0BLNT9+ZjtPB7wxneBa88/COmOzTPWjeWTKHnc8lx2Rh7vi4ykZB
	908CEH3YXEPy5P5d8E7CyBUGazzvFThPdF0WdgF7OD/3avNA1Pu4HmAOa0znMYR+pprseicnfv4
	cwvFJmoRaJBGbWAmS4PQ4Yq/YIytNVprqQagn2mUcMQJCFVLl9VQzDreHjVIoqKJnxbO2OYYgJH
	nm5Q/qERS3r1wBn74lFWnPDkan4vcG6K2bKLsSTwaH6YgKX4Fc096Xc+lkCPTIJwYH/x4/VzPVE
	5pDV2PrCkLIqjNlIvfhcdL6nEr+zwZPxbGRu55GKBnvn2n9tK2WvaI4UmBSsmt2vgo8YNnZ+jX
X-Received: by 2002:a05:620a:44ca:b0:93c:bdb4:2be7 with SMTP id af79cd13be357-951de86b730mr6784385a.60.1797635216782;
        Fri, 18 Dec 2026 15:06:56 -0800 (PST)
X-Received: by 2002:a05:620a:44ca:b0:93c:bdb4:2be7 with SMTP id af79cd13be357-951de86b730mr6779485a.60.1797635216305;
        Fri, 18 Dec 2026 15:06:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:04 +0200
Subject: [PATCH v16 20/70] pmdomain: qcom: cpr-common: Add support for flat
 fuse adjustment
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
Message-Id: <20261219-cpr3-gfx-v16-20-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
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
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2151;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=MX4wbn2s+2EqLGIgkylKNo/6xsB5BRCbG5oVQWdsAgg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwomrQBbPdoJF8f6CJNeMXHV1Qo1lJjdG3mB
 GTH/jJfY1eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KAAKCRCLPIo+Aiko
 1eNSCACiGNAV4eVkbtoty1biKys5op/1ojhc6ScJaX5mGiuUcfZCpkH3wSEc6lqW+unMTJYbLMG
 PEJlkqqlaShrwTxPni1JxoQokXtFBIoraFZcKkM23P1NSELDu+c3v4+FLLq0Tpwq+PgvPNbapec
 46TGCcMsCnkC7zokOdTL7riFwnR7r6gjJwMYpYhFCzb8h+GW2IfXq+zOAPVo3b/RbREfhxxSOsX
 C/5r59G8jNHbLyD8CYBILR+nEGPsN6+bpFbhiyKoviEppcIbjr0N1WKWYIQjk9IHvmxyfaG242n
 F8TIf8koIfmGTNoS/Mp9RE30fy008BlPFcgYCMWP9tlQjG1E
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: q030Cfr3C3wtyz_tK489EyHA_9tr_RNS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX3TO0YfMUtYpW
 PyUQ+IW7xsqRcdzB44tn6l41Y+8tcfUWl/6KW2UoVjmo5nWSzAAywlpMBunkBcZyBl5gY3Kv+6F
 LmTovRDgYSJ5WQLfTjZv/z0Mr3VPD5U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX/eXtdSD6pCnI
 zWwoofaMDtWT9qF6ViXePBPfI9FgGr09barkl64Zeo9Vhf3RoCR1gijWLakfm2ZyosOMtLhMk8M
 5sEI3cx/6+C2p2XXk4wJiIVQvCcdy0i86yW8QoImbDr4QbjAi6nv95TuzFWz8rAzMfz6t/5dkli
 nH6Jzz+SI1/1NthmvYoWRoOQ60bvmVddJyjzMeJt/nGraXvgbuZ+tjKmPRFPnEgVCmXfOGuV7Dt
 PCvqto/Tn3pN5SLMXn1Bn8rBnSV7bulU21jqD1gqchs28p6tTWo6LdSWZDyv5OYa7zgtocrWQ0r
 uyYitjb8EN2c1XKSvQmPwrTtHonzpQUS7o4W+Qtph5OGkV00tNkD9lAMxstjoz1vljy1l4grS5E
 YLvuRQ5WDiOiMOh0b1NdAZMD9xRwCYzzOmwZHzWyjTjTyG0u3Ds/HkYbU7/HgfvqjYAj3HmeU21
 DWOGf0D/niLlNrZlRqA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bc91 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=tVI0ZWmoAAAA:8
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=XbtVAuadWsDt54RRKHMA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=-BPWgnxRz2uhmvdm1NTO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: q030Cfr3C3wtyz_tK489EyHA_9tr_RNS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>

CPR3 makes use of post-calculation flat value adjustments. Add the
necessary bits to the common functions to support it.

Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
[Konrad: separate this patch out of a bigger one]
Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 9 ++++++---
 drivers/pmdomain/qcom/cpr-common.h | 1 +
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index d10cfc8cf56f..f388263bfb55 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -49,7 +49,7 @@ int cpr_populate_ring_osc_idx(struct device *dev,
 EXPORT_SYMBOL_GPL(cpr_populate_ring_osc_idx);
 
 static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
-			    int step_volt, const char *init_v_efuse,
+			    int adj, int step_volt, const char *init_v_efuse,
 			    struct device *dev)
 {
 	int steps, uV;
@@ -67,6 +67,9 @@ static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
 
 	uV = ref_uV + steps * step_size_uV;
 
+	/* Apply open-loop fixed adjustments to fused values */
+	uV += adj;
+
 	return DIV_ROUND_UP(uV, step_volt) * step_volt;
 }
 
@@ -119,8 +122,8 @@ int cpr_populate_fuse_common(struct device *dev,
 
 	/* Populate uV */
 	uV = cpr_read_fuse_uV(init_v_width, init_v_step,
-			      fdata->ref_uV, step_volt,
-			      cpr_fuse->init_voltage, dev);
+			      fdata->ref_uV, fdata->volt_oloop_adjust,
+			      step_volt, cpr_fuse->init_voltage, dev);
 	if (uV < 0)
 		return uV;
 
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index 5cdfc6e80336..f3a297860c2c 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -22,6 +22,7 @@ struct fuse_corner_data {
 	int ref_uV;
 	int max_uV;
 	int min_uV;
+	int volt_oloop_adjust;
 	int max_volt_scale;
 	int max_quot_scale;
 	/* fuse quot */

-- 
2.47.3

