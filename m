Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635160;
	b=dKqetQr7DiY1S/X/X7oWsBrQ3ENpIhJ6NewQWwQwRaWJ47rgEmiceBy8g3kkUrt9LHz1
	 BKpMwnsW88NvPWOkoF+EPQIcupNVkRJeLlZSAoamNdVksLrf35pSXruQRFb2pBO3BuOKx
	 cyBw3Qw0WE6Qhtp3sFgEeBiTjLQsaT84IYLg7GJo6qa2obTaxmaCdNPoSWJxHeZg/7G2q
	 m+VX+QDMXltbqPXe8kR8ilDHXlTvLv7LXvvRA7ZY+in2IcB/XzLdcR1dWtQkgjE2iid2A
	 9TQmQ3ELylWxvw4qMWKL+S6bEuU/5h1vTbw//gKjUYJqDlm63kN16hLkL6caiM7Ww7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=;
	b=LH9I+Ioohe7JtPrpZ9qtAsXzR3mVRsEL/BW5Lja5ZO1AfAI6gV0ojrGmgz4AV5hYBt0u
	 F9aqvBTONxh3w4D+a7/UqfUxkFDi1N53ZnD5uZ9JyCUbAReXAd4ddtbwZZ5nfeDB5cdS+
	 MUpvWXtArZPZBhTryZqhqb+6j72inrr3nfyG+gWuZHlWfDi56d/d8T4Z2mPHRKgXKs6/H
	 0MVoM4R2RmpwNFbEQ/Do9ZXI5vN8Eozwb/i674xgoQ2t/A4CXAUj1IO2IgM8RwNFt91MM
	 J6y3p3ng7yUHUiC18yUXOvv5HZ7vkOtLRpQ/U+ZGID4ONl+GqdcEJEkQHKNbkxRD3+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EweZ7rk4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cZRrPyAj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70168606A334
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70168606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EweZ7rk4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cZRrPyAj
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQXEL2144151
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:05:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=; b=EweZ7rk48iwvltPT
	/SQrHKc28I8W3GeBjFcZwvcB6F+SS32GOUNJtWX0GTvq1DWHXUAyttFlNtz8SA7j
	J0PYgIlfcXkduI8z4kAk6Sj3woEUlar8YxU2P1P9kYxoRgFZK6eOYs4oK3opqGYe
	kYvdr6EvmXE8YuBqb6QrCbpdPn5jZV3ZkChqFKF7SKZhq4tPfsvqV4CPWmXE6Toe
	hPzdB5b2xuC+u5r3PeZ09N3oLL8uPg/ARdNkLUUjflijiIywyg8NO+B1K3CRG84p
	szmoGjmJMmigUZYOXZwYdEJwMmxLVptXRvJjzcD6P+fD/aB56ICSV3HnW7PhCKod
	bQnM2w==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1ekn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:05:59 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a1840dc0f2so358447241.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635158; x=1798239958; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=;
        b=cZRrPyAj9UrTigaHAw+sJzDydRcY/ezy/CUkbq4OCGYsWUT/h0985tT7bcoT1kdhBK
         vSlD4tVZcSMq06jqU6WKfYwIkoC4Rb8PTiBQztc/JZoWO//D0zOsnqstyGcDWfimizlg
         lKHKjxhwgMlId5suIyirGCT4zxc4MwUcRpuxM617YQevG9dVvvy9ZlwmdOaIBEJKxaZE
         uHbxWuKYvpzi96YL5egsoRrTWYNtSX6d6tyZ5XxWgmuVeTU+VT8xXPPZ09o200Rso8N6
         HH6FFRpPrkxgsPRhVrKBaULyPeyg4rZUa52G4oIrhiSeTk68wnBCmcoeJkKVWVVa32N+
         JwNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635158; x=1798239958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=;
        b=uq/vuBqeHETK1ax4o/0cb2I6WdMgJw8Lpx00jLtBLjzNzmcNQeySYii60aB2eXi+Zk
         JbeyXma2DtJ25QkOdcXrBZZoC/HRs86BDMvFv3ooMIXzo/UOqqpwLQ3Q1eGNmwPdmkQa
         Vw7gAZrqwdAuxgQYIPJgDMA1b3BnA6UuAjKTV7fgT8DTu7HzRsV3gRBKBWNTQNmCGruX
         e2iEih0D5X/F09Y4qsCCtIKG5BTE5m1fx7Sa+WKyVCczMB+Az/a5i7S/bbgukroAv5Zs
         feOW55eatOORF8CzKu43oWkMcIogYCXpR3ubocDwby12spZ4vIDMsHlBFxynzjyj90vH
         OCyQ==
X-Forwarded-Encrypted: i=1; AL+hErHdy74w6ncMy76LU8yq7RqRFYc0WMFfDejJ2yogWUcg9t4lEHDo1rY/OG1jrFO/xHV6NUBwGlY5a6Xf@vger.kernel.org
X-Gm-Message-State: AB4q+uFceDw/5ZFOWGu1VKSxJSPy74AuIiSSFKCqtjhq11wqUYCRLBvi
	6ZoAY9tvW/W5YyRbzb1Di3HkZUtbonBf98tQ89nqQp2wOC9+JvbN+pnEKl69tDeNhfG4EL0/KJq
	pFQyM7WIUbyLEwbUeySCsjR5VYSiix9NkHFxxlkEHDafNCwPQ8XfK4XNqR493Fe0s
X-Gm-Gg: AZFdTZdSnV5wZEIk9MB+WRn2z5X3vtAVcOtKIGKmQpnWZ131slhEoQXUZwiW6iPPo2B
	kZguUjaspT5CH0UpRT8E9/HCrewauV4a8estzCiYKjVUNPa6aO+Y7r+Lq61v+C6hC9CY1Qz2i0t
	xI94eQtdb44wxSsuL+nsoHGhq11ZI/ednoYST/oIfnuDN6Q+VRXVa92+wvbcRY9V6UcWi+Nd/xh
	LbfyVqVK+spHn078p0MefKPNb13eQzJ0GRsG7nahzLXtck7CvuwG2mEpe0bZlpJsOM29YjYX0uc
	/yGm6u/aqSp8mthVEZfOkaiDKrh/lAlPRFXdiijBs43pyZCS8m8PYFzZqZv4NfI4NO53YyIG/Tb
	WzILnMKF9ZNnAhWZNHEZt6c0mR7Xstl5z5WeKh3LnZ/6DXpRGZ80aAo11vJw0wWWYl/m+60KpOa
	pLWF8gWOxZBc5EremEDUcc5z3HEo++joFuXSzrWEbuqlmQnax8DbXymp6ZLPvNU0FwrX5e6qGR
X-Received: by 2002:a05:6102:512c:b0:7d2:d45e:5c9d with SMTP id ada2fe7eead31-7dd90868d36mr56431137.13.1797635158467;
        Fri, 18 Dec 2026 15:05:58 -0800 (PST)
X-Received: by 2002:a05:6102:512c:b0:7d2:d45e:5c9d with SMTP id ada2fe7eead31-7dd90868d36mr56367137.13.1797635158051;
        Fri, 18 Dec 2026 15:05:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:05:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:49 +0200
Subject: [PATCH v16 05/70] regulator: core: drop the supply event
 forwarding when registration fails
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
Message-Id: <20261219-cpr3-gfx-v16-5-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1476;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uWyssFfwPyE4ZNyjTAcmA/vwmbpaafpkMM3D2c5JCvI=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bqHvnGR9z3da6sUzO92HL7wvFTrsE8evvncj5a8XDNf
 GU+Vc2VnYzGLAyMXAyyYoosPgUtU2M2JYd92DG1HmYQKxPIFAYuTgGYyGUz9v9Z2XEKnBast6cs
 +uAf5vfeZcKKtbc9Hhx/o+36TdZ5weKumL2cn4yj55gJS66cKrSpeIP3uqVxSd2p7OxqxbKCPxL
 /mMdUu/j8CMjOuNgsF60d1Pt0GYvza4dGWa51svkT6kyTi9PrrzCb+glkc9ocLK6+yJCXkef0/n
 toYujs/1ZLz7TNktrG6/vtUu7N2sXT2h7MOlNR5JyfX/HVmWvBpw9H/FfwLC4InJylGmaq3ffHb
 e+rkL/qDNxhL82nBTkcOfTg5IvjnxNLGVjmVzXbCLXOzZv/lU3trP1vrXPieefiS6pT2x/OeqP0
 8CZjbNKio46SCo6zZKVuPeGt3Fcavst2QfyC5QzXW9iTAQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25bc57 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=y_Mdrpg5IuBuByT15vYA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: ORboMwlrnYdyeSZEBfedstJJWq7bnOjI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX8q2P0qS8FgVU
 f0yaxxrqnzyZXYqyUNwje5fv6aCshmOnJQ+1/KcgdZAhR/tKNZdYO0azw21vT5DPNMJeToNb0VL
 Bm8+CGrAspC5rk7luQXS1tNvvZIoslPG+aXhMg/SZbsUyPTPZWZq+Qj1mBJ8gnQ8qr9DY5bu8ns
 vuqzD36mGj4RUWagsJFQUeAu5tJZa3sigvFdz3pWrQGBXv5c07PLXBavRe+F3oixlbxbOdKY2iR
 tvsAQ25UUawDUxcNV/IVQTpHrP6pSoIcRTlWJYUSDGu+rT7LoG5ATNd/Ug9fVfysunNsEKUeUSV
 A5NU5Tbqcw8x26hAN6bGSbvgpJK7+08NSOnN4a3I5s0uLJGKUc3mXy2L4ubeeTMjxeYEU1NZHLx
 0AlOcwB+Wkm+CVgaZCFX5rgXbSRyAw6HZcQ9WurYCJJEMxCzTm5UoLYQ6rlUp1p9HG+D8Gu+HfX
 P0FL0jumbdLNqS0/l8g==
X-Proofpoint-ORIG-GUID: ORboMwlrnYdyeSZEBfedstJJWq7bnOjI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX0Lw8ZjYLGuIC
 2ZyLMEanbpiHwBFIPrUUxIgxWFOInDfE2poMaA8ibUuWh34scNdnPud109//Z3kJ2niuaHftR0+
 Mxo9DDg5XnbOIRYdMuVWDe+kU8W06gY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

A regulator that needs its supply to set its constraints, such as one
in bypass, resolves the supply early in regulator_register(), which
also registers its event forwarding notifier on the supply. If setting
the constraints then fails, the error path puts the supply but leaves
the notifier on the supply's chain, and frees the regulator with it.

The chain then points into freed memory. The next regulator allocated
at the same address and supplied by the same regulator - typically the
dummy one - finds its notifier "already registered" and fails with
-EEXIST, along with a warning from notifier_chain_register(); any
forwarded event would touch the freed regulator.

Unregister the event forwarding before putting the supply.

Fixes: 433e294c3c5b ("regulator: core: forward undervoltage events downstream by default")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index 8b734c2d9c84..d65b75c48006 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -6392,6 +6392,7 @@ regulator_register(struct device *dev,
 	regulator_remove_coupling(rdev);
 	mutex_unlock(&regulator_list_mutex);
 wash:
+	unregister_regulator_event_forwarding(rdev);
 	regulator_put(rdev->supply);
 	kfree(rdev->coupling_desc.coupled_rdevs);
 	mutex_lock(&regulator_list_mutex);

-- 
2.47.3

