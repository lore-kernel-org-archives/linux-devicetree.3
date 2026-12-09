Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846420;
	b=T/x9ysjhabaG8XqCf9YVdU0vhlw6zXhbyHM+tYmkBtOOUNuBai/cCyoWvgccPNJyhkc2
	 84XRV9uhgLnC0m/f83us0WG0PEtEEPSaDO+wPQ3d8aVDL9KmzVlgh57V3GPRsPCyUUlC1
	 GtrpzHuYW5eOxJOCRRFGjeMJtemd+rHfuRjGUYCBZU6rSzroYL3owd9ZAL4jfxBHGfTGV
	 wh03JaIcvDPC6C/CvGlUjilJzq7EKyQpTp2hoo6Fay9kpBeDgM/2s7Lq21L+DDr7PLsU5
	 E7x9X0EFEgqvweeLCahnqIVnsDSCR4TpK5UbbvCEgELLYiaBRUpE6Df1s/80xWVtlYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846420;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xC8Q7Q3vk7lFwT4K19YwPIbsC5BOrj2BcbsYflf++cM=;
	b=etfQxlrXhYiXzCOu804Mfx2fCrJ16BwJeY472JB/rhrkPL/IcdjiNeXh1i4J/co5CH93
	 +77LUiIqO4OYJ6AxcVh90stPvvk80wWY0VQqO2P8p/wgV5VjJIlhGoKLjt6/8kdZqfVy4
	 cTB6XC7sTZ+Y6CAqa9OM8eAafW+Z9FMqruG6YPiFKjCh7jxF2JqWtfMJP8SvJtl5bKgqC
	 aAGSvj5da+58k2R+1nBI057PTIPet9oGkHqwp50y52ydw3UB0tcoz2186pK9KMQSa9jT0
	 yoD/i3naSkGtPvWyhlyJni8NAX9qpGY32G73u82+npWqEGUEcMZwdtJjjdWue5RCrDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lvSACHwD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OYKLiLEI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A84A606A31A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 20:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A84A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lvSACHwD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OYKLiLEI
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GCg5e1062890
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 20:00:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=xC8Q7Q3vk7l
	FwT4K19YwPIbsC5BOrj2BcbsYflf++cM=; b=lvSACHwD8ajp2JfFsPtXs/jGt7N
	gdNPFDbmTL5F1toEA7QFe2HesaNnPXi4cnfLt2Wu9rZZSqFeHYcB7eoZue+kQ7V6
	ZRuxjHExAaIyBwFLixQDmYptmjhvvDcJ5D4qxzcRNNYLw5O6qHfaGOlZbzwmRM2n
	Kkqnpaj8uAwJRG0xnoNmkUQo4pvs3BzWUoWFewMA6oQW0DTqEMdn003zBr2zMiGU
	C9fPKL0vgbVNoG99zVKDyt6BA6Fq6gqxfenPQ/uNqn4ow3U7QK+3D0kL8IG/h69n
	8nBGupBkT7k9iSO1NuKZpQsfiiFUmpWM8KNfx5x63MeeuYEZeAQcql5RSSQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqthwu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 20:00:18 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso1100462b3a.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 12:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796846418; x=1797451218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xC8Q7Q3vk7lFwT4K19YwPIbsC5BOrj2BcbsYflf++cM=;
        b=OYKLiLEI6kMpeaLP8tfD25mh9qpBgvCq+3B27OKSF5Gg6kIZOxZkjSBpD1eXUZ4HA2
         7cTwgtnLh3g77TGfUA8L5XqIYiPxy7MPTdCozSdzOXyMmJ4ioV238mRytIoLeIqFbz3p
         6XCRMIWWH/HK/4Bd734gmVDzZ2hKTQ4k5qv6fHT/mDkt69f+I1oX64/3y3tmeBI+wJV7
         N+ckmu+uC+nqetujR9WebazE49mUhb0BxE3PwUgg3NqmrJvaHzRrpPXVRg/5dlB0myuc
         MQmm1/Gfq2V5Oq+Lnd/3vD9F5OVQiW47vfxWwwLSBihfPACLxIWaJ0aVUUm29/GkK3Zu
         +fCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846418; x=1797451218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xC8Q7Q3vk7lFwT4K19YwPIbsC5BOrj2BcbsYflf++cM=;
        b=K1bgIco4bDbhVREDaZdWJEwn2WYxyu4VAc59kXrsqJ/4W+h+R1xORkEa+IHGg3loVl
         FbVTxNiRG+3t7cT1pCqsssp6u9yZ3bKh6m/KjCiXROr29r9KqGFGScUoBSbRDV18LxcC
         97dPgkOYVZn2vzO00myfUkWAzvT245Z1Xh9Z8XUqHIbdMLxnw6I1o4Or+iy8WcGSdWWJ
         ggwmwmn2EnBPo/6/DUDTsro0CmznM8r3mNT/57dyh/CFNiTAYSQKy1ZYaitfyJ3vEmwm
         LT4oBA7DSI0koB54JTXZGuJyPHQfrkZQlYcjF6qN7DvLgKF4dv+IEGF7EhwVF7dPtcxl
         fTrQ==
X-Forwarded-Encrypted: i=1; AL+hErHVIWE1SNNKR7kprx1FH/GIIWfjpLlxwNaBVDxNgtQWj5uO7JUK8P8W9VrQ6U+j3o8yeI+fNtRw5Z4R@vger.kernel.org
X-Gm-Message-State: AB4q+uGYEVrh978f0KmcT1moB4SMBxN6dzukuqq0VZk+9deOiWz0N6Vm
	bJM6wF+imJ+BB6dBNxdGoGXuiQSe/mKVH3SfuzNeYpo287j/R+AScMP8uAdx321XrcX92dcrolr
	8o/3oDF0gDEiAKg3+d/01NYImlY76sUlJLkV5TJO11Wv9WabrSXiT2EushA/ntA21JHWyxVbb
X-Gm-Gg: AZFdTZcfYR/HShujwGl8p6+IeqIyu83mFV+84WRV2bMZSqZJt9L9VsgVU2ffdIIXq3D
	CsNj6cFbPfUmifU0M4dqDhmn6x8M6ZyOczPLG28SqNAH/If+fvszebAuhKhiFky2ib6MjQRcTwQ
	2NnKAjo0PSL0Cv02hRYCimW3jlMwfnXfGeWEoE/SDtyIk2mrgNafHJbSBI34VKkDKRQ5VJGlEb5
	tK2gdCKmL1nXLJNDLVISKmp7bx2jyyI9YSEK+ZljXb69JOV9qH3Se09gwB03N2Lp6tBc/Ljclpv
	VwO/XOp4I9G0pZPLX+O2Yu/YFV37lu3MxQ4cd8+1tbLsT1IHI1G81eEK4lh1d76/UYS8a1KriCb
	YfFx5Tp3nKM8uffHiq+BtFneh2Mz7r6nPc90IOrLKmCAWT41QZLYidE7puRKHz44AhQnFeOfAxK
	WZnbo4h82rlI8KduI7mNoU4HLZ6R4OsosnndXkITqXCp6l9p2tiDmb20Sz
X-Received: by 2002:a05:6a00:3316:b0:8e1:f4ea:1d7c with SMTP id d2e1a72fcca58-8e4fa14825bmr3708358b3a.42.1796846416560;
        Wed, 09 Dec 2026 12:00:16 -0800 (PST)
X-Received: by 2002:a05:6a00:3316:b0:8e1:f4ea:1d7c with SMTP id d2e1a72fcca58-8e4fa14825bmr3708323b3a.42.1796846415898;
        Wed, 09 Dec 2026 12:00:15 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc477381sm2355024b3a.41.2026.12.09.12.00.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:00:15 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v3 1/2] dt-bindings: firmware: qcom,scm: Document SCM on Seca SoC
Date: Thu, 10 Dec 2026 01:30:05 +0530
Message-ID: <b3b7c8b6a7200b85e2d321e125833631603eb454.1796846406.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796846406.git.yadu.mg@oss.qualcomm.com>
References: <cover.1796846406.git.yadu.mg@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b19b352 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=ODRdVJhh_vstC5G3r_sA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3NSBTYWx0ZWRfX184eAOBZgnrB
 +RuBhN0sFwp5+0wpFx6rYAzSKNzeL6GXGjLKLOqMTuMeTB+GBlKa3cnpBjWP9AVqII25jHO4gbw
 5CPMdgfNBTVEBeGCDrg1erQjIVqwnXU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3NSBTYWx0ZWRfX9riuV0hcl6ZC
 ih5GL8WqqJiwM1d9SK2Xm/VNYD5h8rxcw0XUvlazZPhmBiISAMzFidL3+eno03iCEP5qxmDCjKE
 PhVE+W0H/cJtxDYYZX3luzJRdUxVn3Kr3iJRT9m3jOuszcsMemtxzKD/zlZRLe+kEcis48KSf3u
 B9jGUhBYg8WspQwW9QNr7reUe0sN6OxTRFunSR3fKd8uuCFcsNeii9y1693+1E9vnJtys+AOwvZ
 /k/89hUAbp70VWtJNtqJoRjMw9fdL7LAQAHP7j92L3OC0YYcGvIv4kEXjqIhlETBT/ZqwOCQz9E
 uxS/fCpV1WkynDQBao5SkM3EiJDvNQkeh4dKkBE78/hS1koDmjq08jejR28s28zpGdTBwypBnBm
 cawyPWes63M4aUa6Cag2Oi865OOoL+SaS2cbKFbMjlnmNzpTSHE8wQuRzPVenVJsSv2oJMNtYD7
 7ezCH89QKoN299R5HDw==
X-Proofpoint-ORIG-GUID: u_HlA7UsvPfPOGiL7gFQ2dsrRtbpKUGB
X-Proofpoint-GUID: u_HlA7UsvPfPOGiL7gFQ2dsrRtbpKUGB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090075

Add qcom,scm-seca compatible string for the secure channel manager
in Qualcomm Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index 40a267c54b00..c52ece62c9bb 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -70,6 +70,7 @@ properties:
           - qcom,scm-sdx55
           - qcom,scm-sdx65
           - qcom,scm-sdx75
+          - qcom,scm-seca
           - qcom,scm-shikra
           - qcom,scm-sm6115
           - qcom,scm-sm6125
-- 
2.43.0

