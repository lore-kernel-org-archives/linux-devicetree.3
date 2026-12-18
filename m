Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635271;
	b=bcmu3cnc51P0tJ0P7E0P2Bxp7lulR9PclGhrOWo4TTAEsRHlrYjgE/ZQartsOcROy+dr
	 msO116qX970/oJ2RuLPNS+W9uv8VbhX8s04ElH3hHBDPDdjki24Twap0Tn/yNdpbXKnOC
	 U51Dr7sJeb6Eq5/ns/WR4S8GK/WyZ5lobsUCQ1PS8531j2ZlC6Tr75oL9SY8b3qCnJBpu
	 Q4wB5E5dXogpesndf9a25nwtZHi0cGFpMQvFDThBn3juOVtDXeztncc2gfkRXgffuDsqc
	 oCEbYSfrSOmS91IEz4ozTSQwQuYu1Oit6Q+rBXchCVyQA0Bl3MOXq034uE8srJ+p9TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635271;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=v1Z1nPRjjSKr00BhsmQO43PEuzTgxCmwwilDy2jE9Gw=;
	b=eRhsEivRYv+AoLLmFPyD79RSMo1WvuizzmboXDEXWH0IROUX2gxCGl3Z8trpJhyaG48w
	 lu26D2t6cPQw7Zvlgg70Yo0qfcf5aeC4gd4dnYORpTF3JidXNuIjp+aWG95+VDVfm8xTj
	 17WebLmMVK+52SDaFy3YWsppUcIV/2Rde1QAiEkK1HoJfdQGMPhdpboCSR4eOiaPLGvfP
	 kEgV/DGnRgSjUUfwpbH9agPq23yLPOLtcQ9AfLEg6a2zeJ3q2CvrH0Ie+xrFbb5J4W/Cw
	 J7YgI0wszbXSbyBiqJEY89TLfkY5+weq+OFvyHOowbg6AySxwNOwlXS8BBPc9+2VHMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hmdorfHD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eb7+tvA0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2580C606A33D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2580C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hmdorfHD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eb7+tvA0
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQSK91238964
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:07:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v1Z1nPRjjSKr00BhsmQO43PEuzTgxCmwwilDy2jE9Gw=; b=hmdorfHDuahlzm/X
	2ZVng2U0MyflRriD4WDIMS5pnb2UGUjlfmkExMLeV/4hYPchixjg8nV7gVOazU4v
	QQcYUxgieWPjy7ZE4DL2hbbmYBQvoO3Btjqaay8PnzUzP3kauuJFetVwA0i76UOY
	nrJ/Syzkl5pD+N3iFt+F/NHWll+Jo4VlzDBBcKltPhgmsBbfBZke6Lfz/PWsugty
	RCsHaGs2PT3fyuL8xhmH8QKLR6Ll/98qMcI9ZiFAiLDnLQUKIuanRk/vEX4HWaFp
	YL3TE/P98TZL3kpJfD+dr4K4+yZO+Jk/6HVamzpckBzgLSReHTnad1nlY6wQalB6
	jPF9XQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e262x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:07:50 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5363b06bcb2so44370551cf.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635269; x=1798240069; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v1Z1nPRjjSKr00BhsmQO43PEuzTgxCmwwilDy2jE9Gw=;
        b=eb7+tvA0E5dVnHtSzp2J5hv+FirfwA71e5ZCUjnm+L0Hwbtun/TJmrfTFm08of52qO
         R6vtB1vBhgXu0cVmDD0lL6oWU+jL3qr9adN6W2yroDTf7PWXDmd1FUT3VaZczjZVGz/r
         huSI7OcoqTtWsjqPuTSHpEQFpDsw6SPF9r/OClr4NyrthEtyg9zPg0XocYXCQNIZ/l7S
         4ddDezY8hMDRH7jGT4tFpfc5Q/yGs6RtZ5JMqM7jKkwC8zqdvkBvv3P+V+WROpxrOXgD
         zqrHqy4GXKuTKQNCrg02rsYaBZHkjtxC2QTb59wInAtmTeI8j/uxuMPldqZd+RxnXrUa
         NFlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635269; x=1798240069;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v1Z1nPRjjSKr00BhsmQO43PEuzTgxCmwwilDy2jE9Gw=;
        b=pFiv6aSh2hd9NpCb4Mc7VcLeyy3n3Wynkdbqj3yhG+SMg4w5jhRioPxr8C0sOEizuk
         vxUdKKRaejUVwE4ZTPZHxFXrSnEfEF2jQO8dkqG+m8TXdeKcPlMpYW4Ny7c4ViuhYllI
         EuotCC98ErRc12kdqYdiGtKoqmghRbiqj37wtPfgMaYohu23ohxJKIB2zmDAHQZHxToT
         3CInBw+NnbVd1HvvXeMM43L8i6FRd7SetZlDHPx6jYbcNPkSFjY/Zwp4kXr5yp+QbEAQ
         thZliQ2YH6XYdHTCob7g6UpF4DW9HmGs7bzmxXHcgxl+u3QTQZQ6hlg+IPqV03I7Adzu
         5bKA==
X-Forwarded-Encrypted: i=1; AL+hErGe8TaAOsDqhh5YMcZY+ckE9Iymzo+7zqi/kB2Dlrc0idUn2uQxbh8DGNSxuF2rqj7F2S0uULdTj1c6@vger.kernel.org
X-Gm-Message-State: AB4q+uF3iX10AZT//zEM1bybcnSjYFFpft6l2FA/BBfluQLyUiGOJ7KY
	8uVi7m6xgTFSPYWv/Vr147dF0o7H8XeJ6aiyoCXditFGQQTaYGPkhyAKavXJksAghSnd48/4jGT
	qNQ6EemdZPw5DiDpujzfGRoRiyRBfM3aAk6wcqWcwW7kaMpLisqec+vj/xQDMApAV
X-Gm-Gg: AZFdTZewRl+R9AuBg2am2RztKTBNyqTfACd0mT5U0Y6wLyU0woH9BBQpIwjCVMhIkfe
	Rih/coqBn8emDdYOCBx0aNBD/rZlXLD9IO5SgCtneDX/8B18a4y7788FZrQ/XYJII+yDmR97Kj2
	QG80eISVKLMgULscP/cRVKlZ8kYiRV3jXD5zVYHrNxVhyn4wnvxxgoveTefXKVIp/FKxySq1WSi
	mbFPPK5CH6ugCKtPnLti0/yD0+IBoaGcEsOMYIJECpZhazAsuT8OOWajXRngkL7RnW3iKi14iOh
	GOfykEyyv65hgCqgoHtRxisI8DzLHXXNwmeJMoFPfJXB08iIUlnt/G2K47tvHvSczgEh4sqXiCb
	DSDZAfNADJ6JDY0/SkLN4jDBKPsl2gbanKLp2YN5AtpBFaBz3mvCOaa5WZvPuQobIMHDwV5Q15d
	oTBu8hrjFdAcTnN3JY8oo60WZ1jYP1IXMWmWH6Nb6tBRVEdpuQd/2m4dhnc3r9VFnlJBR6yPhy
X-Received: by 2002:ac8:46d2:0:b0:560:3093:d7b with SMTP id d75a77b69052e-5606a51ad33mr745101cf.42.1797635269189;
        Fri, 18 Dec 2026 15:07:49 -0800 (PST)
X-Received: by 2002:ac8:46d2:0:b0:560:3093:d7b with SMTP id d75a77b69052e-5606a51ad33mr744261cf.42.1797635268496;
        Fri, 18 Dec 2026 15:07:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:25 +0200
Subject: [PATCH v16 41/70] pmdomain: qcom: add the SDM630 GFX CPR4 driver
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
Message-Id: <20261219-cpr3-gfx-v16-41-1c47a84870e3@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6794;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=QisbfguSU9okE8ptZpCvRjV4D0szoIqQRWMZNcADVto=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bqHpOHp96td9qeuGPzy71/ngTJ/E5wvXhv6yY5ndXn+
 yQ3rxfP62Q0ZmFg5GKQFVNk8SlomRqzKTnsw46p9TCDWJlApjBwcQrARBrOsP8zfpDpblJ8/bXO
 oaj+izs/SnXF+cYlql2ewDF7xptco9Nv9itObqn9G7vCw9G5669Kq9otlVhll8mRuae6V9g5/42
 pqa4PYwjhl7Q10zUQ+Jz/ZnkeT2X/8l07xaUKD3g2dqwq+Wg3b6N1SnOw3vX3gQW3OeZ+NHxaZf
 84iPVP2MWJjhrLS4QOTDJu8nrb8uNoG0NMnWxPTcN5Htf4rS8Sk5Y3v1aUrjTr6zJZmriGU7NyS
 WZ+h9WJFK4JvcGeSp69bWZeNhNWhKdVb3UJPTW3PUbs0CXT5/Iey15/VLKxsqhk8nw/e4/vN82V
 os01/O9X/9h1/+/ZqaX/xVfMtDd2n1izycB61s4znKovAQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b25bcc6 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=Mujjh0LLWPmugvqZsaEA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: B8SS_3Pgs3itLk0fPeJncXfCiIc_88jr
X-Proofpoint-ORIG-GUID: B8SS_3Pgs3itLk0fPeJncXfCiIc_88jr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX6AIib3uLheqh
 Ks6ZxkhhaN+bglqWSYRwb0aHRcBDUfUGhzhU0RCmMnxa2y/wdhmkO6+7SufFLuY+trpZ20fT0ot
 AGOW5Y463Hzin1eqyy5p0VI6TjzG+6U3kEQuJ3tACEVYR4D2+oMNiIndGgW2MS0QfmJQZ9hhl+a
 llo4eQBeLIi4k7BLqmFYj7IIOPOQEabeEBzE01FtAbzzX3ZyUBLhdWE75xTpfkz7hsDQYpUhUPI
 oOxln6XEz7/dnylJNChQ33TppAJuIlRPKFfWUhNJ5rPItTu4Y9q/6SIEnvovSIw6ItpNsf7CKHm
 N1QyyvxcOxtoXInSleQ8OGb2+e2HZQ92mIi18p3+MvdKu3dTy6mbiHBiVNLujlw1PCgHJfEvBIj
 gHnT4akVIdApfiAf8b4MfWTY/U/nDTfNTuHzBxflpbKBErP9qtt1To4rz+4+OjCcz26HsHdiRuI
 c6+lROldcLJf9ICGMDw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXxAhSGRZ5Xd0K
 N/HycgxK6W76MJWw8UjvFUhcZk86JnTpDjBxfU050+xY2pohxC+4TfEP7/cURUG01J1ZSBKcgmf
 e3HkLG7m9CWFab0ep80v3+g0Y4VNvmI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

On SDM630 and SDM660 the GPU has no separate rail. It runs from
VDD_CX, and at the lowest GPU levels its memories need the low-voltage
accelerator setting. The vendor kernel switches this setting from the
GFX CPR driver around each voltage change. With the GPU voting CX
directly, nothing switches it.

Add a driver for the GFX CPR4 controller: a power domain whose parent
is CX. Its performance levels require CX levels through the OPP table,
and on the way it switches the selector bit in the TCSR. genpd raises
the parent before calling the child when the level goes up, and lowers
it after the child when the level goes down, which is the order the
setting needs. A dropped vote leaves the setting alone, since nothing
runs from the rail then. The controller itself is not touched, because
the vendor kernel runs it open loop while the GPU runs from the head
switch.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/Kconfig    |  16 +++++
 drivers/pmdomain/qcom/Makefile   |   1 +
 drivers/pmdomain/qcom/cpr4-gfx.c | 136 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 153 insertions(+)

diff --git a/drivers/pmdomain/qcom/Kconfig b/drivers/pmdomain/qcom/Kconfig
index a2b6d8ba24d5..da1669f05725 100644
--- a/drivers/pmdomain/qcom/Kconfig
+++ b/drivers/pmdomain/qcom/Kconfig
@@ -39,6 +39,22 @@ config QCOM_CPR3_GFX
 	  in step with it, and lowers it further in closed loop when the
 	  controller clocks and interrupt are described.
 
+config QCOM_CPR4_GFX
+	tristate "Qualcomm Core Power Reduction v4 (GFX) driver"
+	depends on ARCH_QCOM || COMPILE_TEST
+	depends on HAS_IOMEM
+	default SDM_GPUCC_660
+	select MFD_SYSCON
+	select PM_GENERIC_DOMAINS
+	select PM_GENERIC_DOMAINS_OF
+	select PM_OPP
+	help
+	  Say Y here to enable support for the CPR4 driver for the GPU power
+	  rail on SDM630/SDM660-family SoCs. There the GPU runs from VDD_CX
+	  and the GFX memories need a different accelerator setting at low
+	  and high voltage levels; the driver votes the level on VDD_CX and
+	  switches the setting around the voltage change.
+
 config QCOM_CPRH
 	tristate "Qualcomm Core Power Reduction Hardened (CPRh) support"
 	depends on (ARCH_QCOM || COMPILE_TEST) && HAS_IOMEM
diff --git a/drivers/pmdomain/qcom/Makefile b/drivers/pmdomain/qcom/Makefile
index 91a5576b1fde..7b0f5d38da09 100644
--- a/drivers/pmdomain/qcom/Makefile
+++ b/drivers/pmdomain/qcom/Makefile
@@ -3,5 +3,6 @@ obj-$(CONFIG_QCOM_CPR_COMMON)	+= cpr-common.o
 obj-$(CONFIG_QCOM_CPR)		+= cpr.o
 obj-$(CONFIG_QCOM_CPR3_GFX)	+= cpr3-gfx.o
 obj-$(CONFIG_QCOM_CPRH)		+= cprh.o
+obj-$(CONFIG_QCOM_CPR4_GFX)	+= cpr4-gfx.o
 obj-$(CONFIG_QCOM_RPMPD)	+= rpmpd.o
 obj-$(CONFIG_QCOM_RPMHPD)	+= rpmhpd.o
diff --git a/drivers/pmdomain/qcom/cpr4-gfx.c b/drivers/pmdomain/qcom/cpr4-gfx.c
new file mode 100644
index 000000000000..b88c6538c683
--- /dev/null
+++ b/drivers/pmdomain/qcom/cpr4-gfx.c
@@ -0,0 +1,136 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/mfd/syscon.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/pm_domain.h>
+#include <linux/pm_runtime.h>
+#include <linux/regmap.h>
+
+#define GFX_MEM_ACC_SEL_LOW_VOLTAGE	BIT(0)
+
+/**
+ * struct gfx_mem_acc_desc - SoC specific memory accelerator settings
+ * @reg:         offset of the selector in the TCSR
+ * @low_voltage: per performance state, starting from 1: whether the GFX
+ *               memories need the low voltage setting
+ * @num_levels:  number of entries in @low_voltage
+ */
+struct gfx_mem_acc_desc {
+	unsigned int reg;
+	const bool *low_voltage;
+	unsigned int num_levels;
+};
+
+struct gfx_mem_acc {
+	struct generic_pm_domain pd;
+	struct regmap *tcsr;
+	const struct gfx_mem_acc_desc *desc;
+};
+
+static int gfx_mem_acc_set_performance_state(struct generic_pm_domain *pd,
+					     unsigned int state)
+{
+	struct gfx_mem_acc *acc = container_of(pd, struct gfx_mem_acc, pd);
+
+	/* Nothing runs from the rail without a vote, keep the last setting */
+	if (!state)
+		return 0;
+
+	if (state > acc->desc->num_levels)
+		return -EINVAL;
+
+	return regmap_assign_bits(acc->tcsr, acc->desc->reg,
+				  GFX_MEM_ACC_SEL_LOW_VOLTAGE,
+				  acc->desc->low_voltage[state - 1]);
+}
+
+static int gfx_mem_acc_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct gfx_mem_acc *acc;
+	int ret;
+
+	/* The rail is the parent domain, the levels are voted on it */
+	if (!dev->pm_domain)
+		return dev_err_probe(dev, -ENODEV, "no parent power domain\n");
+
+	acc = devm_kzalloc(dev, sizeof(*acc), GFP_KERNEL);
+	if (!acc)
+		return -ENOMEM;
+
+	acc->desc = of_device_get_match_data(dev);
+	if (!acc->desc)
+		return -EINVAL;
+
+	acc->tcsr = syscon_regmap_lookup_by_phandle(dev->of_node, "acc-syscon");
+	if (IS_ERR(acc->tcsr))
+		return dev_err_probe(dev, PTR_ERR(acc->tcsr),
+				     "failed to get the TCSR regmap\n");
+
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		return ret;
+
+	acc->pd.name = dev_name(dev);
+	acc->pd.set_performance_state = gfx_mem_acc_set_performance_state;
+
+	ret = pm_genpd_init(&acc->pd, NULL, true);
+	if (ret)
+		return ret;
+
+	ret = pm_genpd_add_subdomain(pd_to_genpd(dev->pm_domain), &acc->pd);
+	if (ret)
+		goto err_remove_genpd;
+
+	ret = of_genpd_add_provider_simple(dev->of_node, &acc->pd);
+	if (ret)
+		goto err_remove_subdomain;
+
+	return 0;
+
+err_remove_subdomain:
+	pm_genpd_remove_subdomain(pd_to_genpd(dev->pm_domain), &acc->pd);
+err_remove_genpd:
+	pm_genpd_remove(&acc->pd);
+
+	return ret;
+}
+
+static const bool sdm630_gfx_mem_acc_low_voltage[] = {
+	true, true, true, false, false, false, false,
+};
+
+static const struct gfx_mem_acc_desc sdm630_gfx_mem_acc = {
+	.reg = 0xf004,
+	.low_voltage = sdm630_gfx_mem_acc_low_voltage,
+	.num_levels = ARRAY_SIZE(sdm630_gfx_mem_acc_low_voltage),
+};
+
+static const struct of_device_id gfx_mem_acc_match[] = {
+	{ .compatible = "qcom,sdm630-cpr4-gfx", .data = &sdm630_gfx_mem_acc },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, gfx_mem_acc_match);
+
+static struct platform_driver gfx_mem_acc_driver = {
+	.probe = gfx_mem_acc_probe,
+	.driver = {
+		.name = "qcom-cpr4-gfx",
+		.of_match_table = gfx_mem_acc_match,
+		.suppress_bind_attrs = true,
+	},
+};
+
+static int __init gfx_mem_acc_init(void)
+{
+	return platform_driver_register(&gfx_mem_acc_driver);
+}
+module_init(gfx_mem_acc_init);
+
+MODULE_DESCRIPTION("SDM630/SDM660 GFX Core Power Reduction (CPR4) driver");
+MODULE_LICENSE("GPL");

-- 
2.47.3

