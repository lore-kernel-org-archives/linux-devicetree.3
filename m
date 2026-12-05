Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449018;
	b=HUwq+LmGOa5sSQUcfzS+YaXULqDvsmHgh/wZBGcSpGyTokeBIAfS5v/pjkw4m8zLgwwA
	 2GunFJjVRQE2tFCohk03kR8/F3JGT/H8vK6revEkLdRnroJhzeHeYo+9qJxkyJx+SFBcs
	 DmpYyM/8insoJDoriUr6LeJyHzfIveCRJFzA5iy0vPe2s+uuy94OGha+TiyDOEDMzGZgV
	 G7DrGeF6ShJX3WWK5ONr9VBtD0l0HMt7bOmaztt3xRYdZatLFXTakQ4jXjktU3HSOU6iU
	 63SS8bZ/BsTyKnFkjZdQwdCAur5aFFuLRMkahlgZGg1edyqb/XFgl23EExLh9dpxWaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449018;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=;
	b=XlSH8TgMVyyapTkz8gpqFmu+4s+xwWN6/yXo+ZBfUrJOQzmzj92dL3a1JREPgnby9iGP
	 gaXgM1XAqIOk+YkCUgGxIAUxchzWY5+jZzK/No+2xhOjfGgXtb0ir4TSt34pgaT1ln3Q8
	 XqXuJFv8iVViK3UXdPEyxt1vZpZtHBQutvRxPG1S7r6lLR9iFJa2GVu67FdptHtlGx74o
	 9+aozzqFodnKDgJHvE/9/2CpfnPOiQUyFpkF004N5C0EZMTVWFUKZhg8Aa+y4pD+ZmUmt
	 WbWv+JGK9tBFCrEPoqfIJd8f8F1YbtVVRM510WiI31mG8N1HZmOk5STnzDHcQm3axFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gu4Jzb3U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jXot3iOP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93DC1606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 05:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93DC1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gu4Jzb3U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jXot3iOP
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55GEAw405173
	for <devicetree@vger.kernel.org>; Sat, 5 Dec 2026 05:36:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=; b=Gu4Jzb3UX/0jStvm
	2r4BnlhZlWjv/Sqp+lcKJbYXUu6+lsNPDxzGH/h05aaIn9F3q/PO+8W6nbPJjbkX
	/pzr8HxHK4LBm8CDAFRrVme+HVog/fERWpiZDxKVZsXwIxKpNGqbr4Ozl26+eUvv
	rsHZsnQych8W9NuQYTz6txnK10I0jn/7vaY/Iipr+EOtAWV1xI5EcLTgR0g174bE
	39hTKlSteOtISrJxDvBfVrku4i+9czkR5hmhQZrvSlRek9Tx99yZkGRnyEfutA3K
	ICDS6Z+FCrfaod3fcOYKoTOym5QPJw/PbLqDOMUscAOzMU2C227DCeEVPJ3hNZ0s
	CV6GDA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj03yp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 05:36:56 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a079256596so1197640b3a.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 21:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796449015; x=1797053815; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=;
        b=jXot3iOPArzYMY0fQEfou3F70EUCx9gX6yb5O/vomLFm8ft1Y8HUI1l470SoGEW+NM
         RmxKYFszNghMIjPLcfPUAOTIOOCpp8X42PmCWHBLzSooXizljRLQII70JSP5wICqxzFt
         julu5txSCGQP3CNWeWCk3fCmayssuCEKBH+ub27pH9RGOJ9aONLLETN3aZZXnGZj6fw8
         chb7wr9iGAjcPe3zmDtP+zSn0mx7Bfr7dhTHfA8FtFK1q33nBAWIFD7NCzO2W4N4CstA
         9E0j6ewEa2XMcUSJo1Y3GgIyGqu0RFSw4mpNaCAlUUy/a2g7uABQH0dTDF4nmQ4qOoQh
         HxTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449015; x=1797053815;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=;
        b=vcycU+U79HlpdkzmGDFBMGsnBV9QpYu1M3FMy6UPL7ppX7opBERnw0vEmKnQpRTbOU
         doNDpfrQ739O1A72c0oZ9CA5KMttlXS9plI0imvnCA5AO2ouHTeLcewM3rcOStIhNAO4
         7eZMA6FFbN8XAm4dGSailq5WjOG/JydYOzGk3gGg+AQCXIMOxl1k/9PKUB1aumWTZY/j
         3lnR4fRO0iGP+W+RV2YprIJ+01BZ5PHj21/bmsRdYpLsymo+Gt8o7idvmZIQHtGLCFWR
         sDTJroFyqvfJ7TYdhBC4Aj4YUxwSgC+w/RLlLSiC0YcHSlZgb/Uiyk+rxg6rhHiy4dvc
         C9sQ==
X-Forwarded-Encrypted: i=1; AL+hErGgRdg5xPaviD9dHlNWCJeBwkHF2T0Dw69QZ7AU8N5dpg4bqo+eOK6D68yfvAVQn1rIhnxBoYVzcp2v@vger.kernel.org
X-Gm-Message-State: AB4q+uHOjPaJ+ftnVyBokIuFVCjx4mrlAjV73zFl6ubsWssRVeCy2wZ0
	VNmikjPm6NrV77gR+2LJ+cDGoCO03NMelTjBPPqfxNnNQjFXuVFGqLNN/8m6rtt9s3SIaoYDR+O
	OX1mDV2snPf9CasEtD8dLQ6DoHTQDNeY6WFf5+F4YKrC3WFUf5EDB89cUXECtLmqM
X-Gm-Gg: AZFdTZdiIeQ/R63wPVKcCuEfwOZfCcZcWsWZDzl+N2HJ8NNo5GdGwF1Q4Jqurp6mQ2k
	LkBvnBybEwNJdCDXRTiVYmXlsOE+/YpiaIV99rwYaT7cIPd9GikMVmSIRaEdD4RfFn2bbL95o9o
	Ha+Nukne3xUBvYym6m6DIeDmd7QREbaEgdB/rH9iHb1mihYcloebF8QUVelKKXCNnvW/oB0HJKN
	3eH4xFprNNDsKxiK4Qd/xbe8Gz/HDipEF67f/1p7Mf+BWmBgRAZcjx8/X4JcmRdKuUl9TSe2b74
	dgYxCSRMutVoUkPDxOmLZESAa1gpvH4wff27Z+3ZpUE8CGZNSFPRZLdarSe8hNHKEIKBrQzU2Ie
	meGMvhF2wUF1fHTvD8K8ZKKDEntH6IbJOA5bu0SSWEAFreGoMRvgRYQrE3eXd5hCs9p3Avl8wSw
	LD9cClixvKHw==
X-Received: by 2002:a17:903:19cb:b0:2e9:a090:dd69 with SMTP id d9443c01a7336-2f1ba1b4b9dmr37010875ad.39.1796449015283;
        Fri, 04 Dec 2026 21:36:55 -0800 (PST)
X-Received: by 2002:a17:903:19cb:b0:2e9:a090:dd69 with SMTP id d9443c01a7336-2f1ba1b4b9dmr37010475ad.39.1796449014619;
        Fri, 04 Dec 2026 21:36:54 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7962452sm22713765ad.60.2026.12.04.21.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:36:54 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:49 -0500
Message-ID: <0631148803151ec032f09542477758ec.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Cody Kang <codykang.hk@gmail.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, Yao Zi <me@ziyao.cc>,
        Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
        Icenowy Zheng <uwu@icenowy.me>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Sarah Emery <sarah.emery@canonical.com>,
        Ze Huang <ze.huang@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Cody Kang <codykang@vsit.ai>,
        James Morris <jmorris@namei.org>, dri-devel@lists.freedesktop.org,
        linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
        spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 05/16] phy: spacemit: add Innosilicon DP TX PHY driver
In-Reply-To: <20261129-k3-display-v4-5-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-5-ce6cf7988202@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAyMiBTYWx0ZWRfX4h6GJLs7dbe/
 sWlZKY0mY9olGQN/pJF3DLB9owWtp5IdVg6UhX3ZxDFmbWJbelYuwfiUD9x4V7NuNQPMkY3zx+O
 Gbp5HfOWm9wheQJolReSh7on1LwZAi0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAyMiBTYWx0ZWRfXwj09xyketFsE
 3M+ASUdrlj8jNj7NzooD8/gc9pqrbjdnXHYoYlpUwcEJQcLnGB8Afla0ZT740MWpEieXi6IoVR7
 cc74tA0L51LMrQ+tHLiQbYoaS3up2EkRJNo4xaHFteO72Jprw9Ry/OXTzVVVuOGhKZvRZKg2CSw
 A7lf+wgcRThlTkSYZrDa1WP4QHkIfZhB5Z1EazBjhm4A/cTnpQq96cK0kbMbVAKIGZGwV87MyYG
 wMB/xFyL9BkV/i5+6mxgrgsTirgeIw/iLsLzcz7uJCYWTm7jdchzpxBP1nQcf5jIZkeNzzxoaD7
 74ySXa+ZAxALvZC7fPx5Vq9K9FEH76cMWFz2sKzpJFqsRYUHpo1EwkVuyW9BRA0w4+R7FuQmPEV
 ToDA/bQSrQTsFVCbEvXpUEDE+slpI5ryNJLhwMD32YWVvJiwyfovjXScAdlrhaxbRPXohEsqvS9
 V7bNOt013RiW72uqfJg==
X-Proofpoint-ORIG-GUID: 4nmeKepCPjEKOmHQmFrwzXkZHGA3syDh
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b13a2f8 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=5S3CA2cioSLLhwxDJU8A:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: 4nmeKepCPjEKOmHQmFrwzXkZHGA3syDh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050022

Hi Cody,

On Sun, 29 Nov 2026 20:32:17 +0800, Cody Kang wrote:
[...]
> +static int k3_inno_dp_phy_power_on(struct phy *phy)
[...]
> +	/* The pixel PLL may only be started once the MPLL has locked. */
> +	ret = k3_inno_dp_phy_wait_mpll_lock(p);
> +	if (ret) {
> +		dev_err(p->dev,
> +			"DP PHY core PLL not locked, pixel PLL not started\n");
> +		goto err_power_down;
> +	}
> +
> +	ret = regmap_write_bits(p->regmap, DPTX_ANA_PREPLL,
> +				DPTX_ANA_PREPLL_PD, 0);
> +	if (ret)
> +		return ret;

The error path above goes to err_power_down. I see no good reason why
this one returns directly.

[...]
> +static int k3_inno_dp_phy_exit(struct phy *phy)
> +{
> +	struct k3_inno_dp_phy *p = phy_get_drvdata(phy);
> +	struct regmap *rm = p->regmap;
> +
> +	regmap_write_bits(rm, DPTX_PHY_CTRL, DPTX_PHY_CTRL_XMIT_EN, 0);
> +
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D0,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D0, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D1,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D1, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D2,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D2, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D3,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D3, 0));
> +
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D0,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D0, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D1,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D1, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D2,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D2, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D3,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D3, 0));

Why not take the same approach as when you init these lanes? Instead
of turning them off one by one, turn them off in a batch, e.g.:

	regmap_clear_bits(rm, DPTX_ANA_TX_ENABLE,
			  DPTX_ANA_TX_EN_LDO_D3 | DPTX_ANA_TX_EN_LDO_D2 |
			  DPTX_ANA_TX_EN_LDO_D1 | DPTX_ANA_TX_EN_LDO_D0 |
			  DPTX_ANA_TX_EN_DRV_D3 | DPTX_ANA_TX_EN_DRV_D2 |
			  DPTX_ANA_TX_EN_DRV_D1 | DPTX_ANA_TX_EN_DRV_D0);

Guodong
