Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795923101;
	b=M5snaVNqOyuKbn/5Uv+5TNPFxnUIAra8dIWONfW7uMuyXuGgIm4AXoIjxB9/iFbHZFij
	 N6+u5xxYU0tb8C1lkTXjmijpEbupcrAhKd0nqi7VxQaWsTaBAgFeZmpSpOYlchHpMGyNB
	 60U0TzCp7Pw6yBCRsvBIq0uTH2W+PV7PmGZ37QDtp5u7OqkjVW+zQ0W+DYz17WaLn3rYM
	 Uwauo8VbIW9gqR51t4C0zvlggLy1MhwD6vvrFNQNIEdCJc1xvi+0IXmLyzf2WPdQ5Ki42
	 pyZgvbpE48X8uQ7bIKSHan0IWfAdSlH0mR5DbRAUYUTqcpv4+SDKzVO6gT85JongwiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795923101;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=;
	b=5H1S377/NFSykC2v3dAjui5HoNaM080dHH9FWFRlwFC4d4UQdEK7fL9e6yErB8vUWyvB
	 q0oD01Md/cYGmHABeRdXHue0Y3+pfZcwOyPvRRCEl9FlqlT4ec1T7HNSa2lB7u5nGdwpk
	 jp0uaG7wTebkYII3UdcvtwmoXki/edM39ndLTNXdbgZGPSkvhisIKZdWA7yu06jUOg+sZ
	 fv/eNAbEp4FcAcJSXYJv5GEnOeS0zSs9i/S6TaSnYG4MbAFf0ndK31idwAoBfZCQJ/1UL
	 zeh4NkZIWf0/0MyhWINOiv8vy07ieDZk8KE06NagkrhIumeKSDtWuTqDoLhmPPSB5sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m8jCIbkm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CLiOIAZC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3228606A31C
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 03:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3228606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m8jCIbkm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CLiOIAZC
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT0G4Eo2372556
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 03:31:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=; b=m8jCIbkm95kcq2BS
	KV8VmEwTJHLcIur54ZEObq/LLRSTiHdOyG6DmWiJG4E+IO3uBqQ6qJZCcL5Ss0NH
	h/hTwNV4XOR9WQp4/JZcuV6jFzBIpwKq1RWo3VvaaEfJxVOJ7y4tl1X9jdKFsk7D
	D2w4+yxePfx+8woRRFOGJ6jvFiIEpyuVYf4m4q7Tfgx/3RpdmybXM9q3RWbso/Fz
	iIljjlX0D5n954DXE0buiUbxmgFK54YIGXPiixizmo1mIy3+x068fPoXYOkOrFAG
	KiW0rhJaW5Isc7FaGQNUTIdc5R8ibgZ9Ir3AzknDYZfLp5K06dIjJgekeWpzBs+u
	vHnteA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q6325yy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 03:31:39 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b50256700cso131021067b3.3
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 19:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795923099; x=1796527899; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=;
        b=CLiOIAZC+HVkHhdvBBvTFFCdpbq/43HTq/J8D0/sbqucJo+GMVVzGmXwbAc4Yu6vMz
         Rw7NVtMeGZ91eE8BUN3QrWCzLsSL6uDKPMOetnXop+ONjxzTWhWpP81u9XkBAYIyQtIa
         XEJc8lzKI8C+FM+yYVL4K0t8cwuhEIOJ8Gqy1v0F0/YuqFPSMI5f4WCQ7cD5n29NN+yk
         gSZEQxphLCBy7vh9aXiz9r9kHDSR7hOcQ7Scnax4Lzk56LkKuXGL6WJ5an5GrSgGIw3T
         U36/VEdQhXVHTJzE8LXdAD6wcaUTRDNEsR4v7Qov8ohzn3sKL2iFQk2W8s76baWjYzJ5
         TtvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795923099; x=1796527899;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=;
        b=MyWe0r23yHKZioytQzgPfe3FeVC9jtJ6+79YZlneo4g3Tml+KoyrJUNDPMnqZvQ+PG
         DF1K26qgRhA8+frujJ65dUhB5NKuDhsNeNXONpqP2HS7FTgI14KhPVEPNgAdWskq1UKd
         uegZ2Wyj7OEYxcPvbv1U8aGH0kLg0X9/aaWd34jcWcS3fDqopME/mkwgMFgVhnAYVBfZ
         HRC5VqcrO0lmAofRK3zcUANOfTDpMg6N32Xj1VuxOmPto1x5BwLXbSq9n0LThAH/feXK
         e5fdBbPcBRYxivqH4vuWfko2K7zhStmORJ7x2pI+ow+RDMxTSELdD4uBnSOGuV/15i6U
         uMKQ==
X-Forwarded-Encrypted: i=1; AL+hErEH5Csigqd4mlE2mK4JlrPpB1D+vL/lgyRGjxd9jvr5S7jntlP9BPw4TIG2xgZXLBKQZec8giIqryX8@vger.kernel.org
X-Gm-Message-State: APuU4Z9S6ERCx0XlIyiL5eEpUv9w3/KNYWH/wzfouXzNXAJVZw6dObtB
	jnNcdcY0go20B+aAX5im/1ltri7JDIWPL7J2QoAiyUZACCDJm9WO1sA4Go5mX0sXXzqQaNhZ8DP
	kCV0POcdLGI+/wk0/R8GwbVEU4vVTMzSudSZjfUvJEg1NRIsgt2Hya4rqYlzyPCUF
X-Gm-Gg: AZFdTZfilerHk/vyBMV1VVCICs0xT1M8+ZghZYTxdRprErtrN3n5bOx03nqEBTS1Wsy
	Oklt8fIcZFYcs/EMDz0y2Zj1twn0n/FdtlsOvzvWo7E4NGvMYH909KD9lJwZpySNrymZt8EeXTh
	GduRlRt+ma6/12RgJIkHMDjwDHoq8HAihKzskEQJqhe8j92nXn9IjdPeLoxqnQjbxntjuXGHj6m
	H6jfH+Q3BQ2o98vzBZtUV/u92JoLt+RmFAexy9dpDJXWlvixmZTzHqRFV9L58DdNSBPA1rurcKr
	cV6XDKVluPve/ftfelLnIouFuoYa0o0jvy3pcjOppv9idTQCHcdZcjzN8Rvu0iN+BLG39X/5ETc
	cYDYFxHDyb4+sDfYUn0W6RdP6I4P1uuhxdKRUm5Ktk+l/YJ4gZBa5FwKwZKNwhh1xBHk4LcjzfS
	ss1wqzvbX2lw==
X-Received: by 2002:a05:690e:1698:b0:67c:831:4a2a with SMTP id 956f58d0204a3-67df445362cmr10497413d50.59.1795923098838;
        Sat, 28 Nov 2026 19:31:38 -0800 (PST)
X-Received: by 2002:a05:690e:1698:b0:67c:831:4a2a with SMTP id 956f58d0204a3-67df445362cmr10497381d50.59.1795923098081;
        Sat, 28 Nov 2026 19:31:38 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33e01e1sm13324388d50.23.2026.11.28.19.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:31:37 -0800 (PST)
Date: Sat, 28 Nov 2026 22:31:33 -0500
Message-ID: <96f49428e3a3f9ea4e58ae8f85bc66ac.guodong.xu@oss.qualcomm.com>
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
        dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org,
        devicetree@vger.kernel.org, spacemit@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-clk@vger.kernel.org
Subject: Re: [PATCH v3 09/17] drm/spacemit: add Saturn DPU hardware backend
In-Reply-To: <20261121-k3-display-v3-9-ec419e8e96b8@gmail.com>
References: <20261121-k3-display-v3-0-ec419e8e96b8@gmail.com>
 <20261121-k3-display-v3-9-ec419e8e96b8@gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfXwm8HjZNNuXX8
 +w5dxA2ujgdDSkrQhvSW7FEHBa/Wb/6cAZ+aqr1BK2WZoqvn0QOaBxOFyfcVlQ7HlrHlw9pNDq9
 2DLISlnuHRHTH0i0fdL/wfH0cJ88cOQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfXzNLCTKmT0IzC
 IfEp1zeUXmvtuNEaOl16EihLTwmyj8AUAg6kBsrjLys13QYFVszUbLKJ/WdLjn9Ld4IMv1f3HxV
 LTdoQzhOJB923S4nZtAuK/5RaeaxvWj5UwLfzXwxhxZaQAbtdO/gfitkiDcsrY9ECFvCwciAZOZ
 9+YQ4/BGC+2+QMvPrNoGOwnihpvVWogTKe4pMzpUzb8GwNRHfpjPq8OzuQDFj5VlH+Y4aOVCxp1
 h0D43XfnjtS2DjAcZVnsbk0yiWhH9XquWfXQFwE1MAHRqr88NOZ2VFgpTl3EIaIKVAhkJiucCH9
 hJ41cI+M6dbV1XjNiWbaPHO95w5bOWvvb+jNwapcJVKVA7OeD91mNlGYGooFf+jX6DPX71/kYHu
 s3S7VjDb6k25v45QoF0H26I7OsM48QqlZP8rCEFYqfjkN/VGnY46EWJp/pBRqAFne2Pe3MiJGcD
 GiG4Lm5/IqdPsILyG2A==
X-Proofpoint-ORIG-GUID: 6qzwiMD0vaVIUPl27e6eOo3h8dspFxj4
X-Authority-Analysis: v=2.4 cv=WtO+otfv c=1 sm=1 tr=0 ts=6b0b9c9b cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=Q4ON_txRMTLcrLp_3zoA:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-GUID: 6qzwiMD0vaVIUPl27e6eOo3h8dspFxj4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290013

Hi Cody,

On Sat, 21 Nov 2026 15:40:48 +0800, Cody Kang via B4 Relay wrote:
[...]
> +int spacemit_dpu_enable_clocks(struct spacemit_drm_private *priv)
> +{
> +	struct dpu_clk_context *clk_ctx = &priv->clk_ctx;
> +	int ret;
> +
> +	/*
> +	 * Rate left alone: the mode's pixel clock is the DP PHY's PLL. This
> +	 * input only has to run for the "lcd" reset to reach the DPU.
> +	 */
> +	ret = clk_prepare_enable(clk_ctx->pxclk);
> +	if (ret)
> +		goto err;
> +
> +	ret = clk_prepare_enable(clk_ctx->mclk);
> +	if (ret)
> +		goto err_pxclk;
> +	spacemit_dpu_clk_set_rate(priv->dev, clk_ctx->mclk, DPU_MCLK_DEFAULT,
> +				  "mclk");
> +
> +	/* The escape clock only has to run for the "esc" reset to propagate. */
> +	ret = clk_prepare_enable(clk_ctx->escclk);
> +	if (ret)
> +		goto err_mclk;
> +
> +	ret = clk_prepare_enable(clk_ctx->aclk);
> +	if (ret)
> +		goto err_escclk;
> +	spacemit_dpu_clk_set_rate(priv->dev, clk_ctx->aclk, DPU_AXICLK_DEFAULT,
> +				  "aclk");
> +
> +	ret = clk_prepare_enable(clk_ctx->dscclk);
> +	if (ret)
> +		goto err_aclk;

Could these five calls be one call with the clk bulk API?

> +
> +	return 0;
> +
> +err_aclk:
> +	clk_disable_unprepare(clk_ctx->aclk);
> +err_escclk:
> +	clk_disable_unprepare(clk_ctx->escclk);
> +err_mclk:
> +	clk_disable_unprepare(clk_ctx->mclk);
> +err_pxclk:
> +	clk_disable_unprepare(clk_ctx->pxclk);

Then these labels could go as well.

Guodong
