Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797922506;
	b=iUlcr4UelMhXuWMAJ9btHcoAXau3WT0lDDdKnlEh7EEp0F5gV8XJUNJiW2Wo/MMEqczM
	 AotufsRNq+Ng9FRd9ZGXD/ARcT+iFoKofqvNzESS9B69FthTFRs7B5q1u/3xMnfflVuuz
	 hNq1n38TN2fE1OweBKcH/aM30dOi/ho4f/sCBzebFcEsV1t7b6reiBUm2Sj6bVY8fMi62
	 5b92kSMxADrNJuYALYNeUqtCxMy0kxjaLi2JySyc3sC6HeVR7ooJvA3xhKenMjRWCXw7W
	 DKx6NSsC5GcDHWhFvh84msaE/gkFfF/OLFbOnLoUEk1H/jJY9xjA8hMHNy6H0lbACQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922506;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a1rXcn50hajfVuAPJZrUX4iq00+yNRidQsF/BuQGfeA=;
	b=QIBTLrHoPLtt5BDazBOLx0n5YHcSzqE25yMQAaS9/z5f+ivzah8kCvcfXIIAouTKIjen
	 hWV/8eCyXw17myLCUJHTl+WGNbLzofxHR5kwQktl29hWL93zJ/LiGS8cQ6QuHgEd6dH7d
	 XWqfKPVyAYd+z5Lgo72mzHmwjXldEgwqG51bCq5D0xf7lA0zLT63+BB8WXAYk3GiMsG1R
	 TP8kCbBXsHqiR9Fm8EXsVN4cc4e2XXZH4xzrVpxB5lHUGcmFGe/Hc4EuARKWH4FmJC/sZ
	 D34Zj4q74bga8CZZxpQ6SbTTMTP3WaCjpbTPP61xISONeKkSM09FkWAbTPKfljj7jTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZzAxr8eB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QgVqHt3r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74E1606A33F
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A74E1606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZzAxr8eB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QgVqHt3r
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5Us3c2516092
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:55:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a1rXcn50hajfVuAPJZrUX4iq00+yNRidQsF/BuQGfeA=; b=ZzAxr8eBDmKBb//3
	SHPeBfTQSkg7xlMGjt6WaPvMsDHDQ8+e+ZliDZpUEi/xNip5cLR3eKqzU0vucsJN
	LijIDTRmPHP0AM+p/o5DY+mRoXiJERIZqenA+znGFr0dN0o8FSqYftYLXtyaWZFW
	/x8egcnzK4AakYsnFjwLP/Erwp6nZEkFgE18IhZOTL9i4DQ4mCLs3FPRSLKqZbPp
	zMP/I+izAqI2sfbI+T5kmhrN1zE/1dIYuxx2qcp6ADAdQm0pSmmhZcWcggyxPBkQ
	160Fe9c407dvOCPrpvJk5AubgpI2Dy5LLLnA4VA4dNi81T5mUJcHzIZlTxsq6OdY
	CA9gqQ==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj298fk8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:55:04 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b919289b25so4120527b3.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 22:55:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797922504; cv=none;
        d=google.com; s=arc-20260327;
        b=qy+xeMDW4dtYoxj/IkH/n8318dbKocRaik0vDcSxiT7i84nHKczE/Vsz3VjZczAJnX
         tGNnRqQjLchTlqhsiTC4VM/PsAoBxiXLyeaNI5IfO5DTKnJQZlFe4OhTRYlSJWkwxQix
         iKw83D/HaIYYunIvDwtDVbC3ZM6J5DxGvDb8wQPy100SsSwjs0Ih9G3w90Ruh2PiLVZX
         Y23NNrapx8/e/lxXTS+xdvKCyjp7qH0NZ+RCq1jlKN9Y68PR7gebNTJfLK/vQSAKYsIT
         wOalAa6UPDNV61lIgbUZShGFYK+QKNWvZ5HklVeAsDkN4yNgVL+9EuMM+M+T0IS0GJ/R
         jlWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=a1rXcn50hajfVuAPJZrUX4iq00+yNRidQsF/BuQGfeA=;
        fh=z/97VyEvsa0ydJRSCL7AIsC30yR+GgucZNAuFyXZwn4=;
        b=bytjsk5oqxOC1kmCLGt9KaFHOzW7CV0XHTGUNL+HkKhhIODM4QgDjb2kz4pSEeYggz
         pPMJBCfHuSqgK6rJyEy8/GNssha4PHzob5IljTYitT9NRf3wmxMdYjYYPg1/b0UVeWbE
         T37PSPNuoU3+3B+wp8lJo2pVynKJGi2gMWQal6tlNR1xuaZRHlTMbxIWhvn1WpscClOV
         ocV99R22SfzEwgm8WtYEAGGH0VZf8Ch/xFtDAAzitgACjKT55x1sXLSTece3wHC5iAMo
         hLl+JvAn2+7MFmzxLrdOaDGddajkhW9eBkaxTas4zJMrrML3Y9oDS5FM99bhMfp0RQH/
         dCQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922504; x=1798527304; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a1rXcn50hajfVuAPJZrUX4iq00+yNRidQsF/BuQGfeA=;
        b=QgVqHt3rsPZLLMd7jgrsvvK/PHoSum/20xgbgj9/z/YmyXfOJiRM9vNf2cI9kXQfwI
         /6F3b+8nf6quKhF1sZcFS6cLRDSZ5+kuzQ0TPSDCUkrpocjHlgI8Ec7IN79Tw5syq6mn
         TzAAMIjxbRQgvONuxY1cajoPUhbiyr98aPmsqcDGAZwr4pU2HULsHVx8aQsNwtMpIgZ4
         Y9jgVGD4U6HeMF2FNIzmFi/zQTGKsDGGVDU9/DFOUSzFpxiuoLKntuU4bjai4JA6p8ya
         zkSqcqoZrSfeRyfLbkhESruSXnapHMepawTW1mRJtPlb4GXGUG4Lhpx7Wt8TIu049nNe
         Dn8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922504; x=1798527304;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a1rXcn50hajfVuAPJZrUX4iq00+yNRidQsF/BuQGfeA=;
        b=Kw13euMVaSiwen3u16ed2bQP+FISIy2Uf6xFuPRsmM6Zoaw/aD/c/BwyN+do8XR+Gv
         7aZqRHY5zgGBZNM2d9/Mo3g5ALzb+Qt+be/pzOLCu/r3uIvrk+pgT4LCfubKoz2wy6er
         4r9Gll5bZRQBmUm5J61NET/vNlDY0uKsBeobaBm5Vwl8eEVFm49en5bNM8OxffSCuG+N
         MEM4irsZVa9o9WKqQjd5TWGH5xaNySiK4sl2uNioH1za0iKPYVE4PPEW6KrAg2O50vN6
         Sc9k/z4EwQ3ibcbUq2+zFNttltg5zNb4gyYSnJ77lKvqVbNhxOE/NNiP6WBSx2lJKBzt
         ekaw==
X-Forwarded-Encrypted: i=1; AL+hErFG/TmX8Ol8sVFGiqzhGPTo6cESf6KARiKaaJgAN6PBALCXkrQYM2wCWwcBulHNFJFqZiC+A+PTURHX@vger.kernel.org
X-Gm-Message-State: AB4q+uG8uM+05Xb9AIEF1Ktudw0cHJmcNbzaYhVjMVvdiejOsbsHJhFq
	cJc1zz0boTqBy79uglXWVGD+blkBjmmKilX+zwMCaca2rtWvamk8hHeeIcrr++hf7K5l1/Obig6
	6ptG8Akgrb8iWcTy5qmKbbxJf9/kfN9kKbzmwg4zTZP1OyMkIzo34KFX2OJpWzqDmyiyBvGOQxB
	I5D3cg49WM7mPrdyBjhM7F/dSD2NTjJ8CY2zSn420=
X-Gm-Gg: AZFdTZf8WuS3m1okyuQLKIIwjVa/xX9QZg7JrDkaz7lX9GN73T/J6oKoARIBYVA8HXj
	3FyMQbseAYKKIUleOW4gZgaEBnd/Xy6mEMCQk81fNdsO4/5YvA1DcbkjpbX4dkOC8dwmUFFal7I
	P9V55jyRxl6KLxeBbyqG0F7+wy6nqlGZElC6A9O0t8gBOqQ6Or+93vhn5nGrXn+x4M18NP
X-Received: by 2002:a05:690e:d4e:b0:681:e141:b0ec with SMTP id 956f58d0204a3-6820ebde08fmr226809d50.117.1797922504263;
        Mon, 21 Dec 2026 22:55:04 -0800 (PST)
X-Received: by 2002:a05:690e:d4e:b0:681:e141:b0ec with SMTP id
 956f58d0204a3-6820ebde08fmr226805d50.117.1797922503901; Mon, 21 Dec 2026
 22:55:03 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
 <20261221-qcom-sgmii-scmi-sa8797p-v2-2-f018169fd1ae@oss.qualcomm.com> <sashiko-outbox-281181@kernel.org>
In-Reply-To: <sashiko-outbox-281181@kernel.org>
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:54:52 +0800
X-Gm-Features: Aa3M54rTKjLhJtW48i_e7SpHxN2drxdEjbZaYbxCnRDgQB5appP0wUmqMAL1rm8
Message-ID: <CALEwO=kimfViW9AJ4RmsnYm2gwrhmSiUw8VLNgLhtX0U06iSnQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] phy: qcom: sgmii-eth-scmi: switch from OPP to
 performance domains
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com, Manivannan Sadhasivam <mani@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX+JXqkZWjs3nu
 pxiPRMIU/ozGH7q4t83Uc/4QGLJHjYXYHFmdpdibtRDfCMO9w/DOv5AGjMsp+m+Xbh6J3s9ntu+
 mw8jW+/MP7yvCzjeJYqxHjfVeULECEM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfXzwJBX7AU9Qg0
 G1Z+bOM1254Iql9eL4qbnDdooPCE1ojtTI2OLmjeClG1Dx2pPOIw16S0jybR+OTyTCVjiuJEk8K
 TOk79FCNxejRipFxk3riJq41PirxJI7gU8fZcLYCZmVMseg0Y9iOH6xJLaH2cyUKWWLrNCv0U3u
 TYzN6XDoe7xF8Ui+fmLnsR9Of3aZUcPeKeaRDJWEoGR7+QvFXlP/tyvwyAISnXAiD2gdxjxrMze
 LiEJvdX/l78mnES1935y6BU4QBIjtU9v+PCpp0kc28Y5ru8bWVd8MhpTFlj0f422QkImZTSDvl8
 TYAgn/zNRbcZKoAD9pL3xE1jtp9j51ffOuncMIcFXrEmVJ84eEM5X9DkCpphXL0mIUgW7zmUxwo
 lNIbprPUo7Gpd7SIMKhBs+7WRFUu96k6GicQOgbc7pcIJgoMUgU8E8wh345gAmst2oErBbTFrpI
 XouMBz22yYMnmSo7ZOg==
X-Proofpoint-ORIG-GUID: HTXrxYfXKaFvjhrAJJgqulAEUka-KY3i
X-Proofpoint-GUID: HTXrxYfXKaFvjhrAJJgqulAEUka-KY3i
X-Authority-Analysis: v=2.4 cv=B9EsQ+tM c=1 sm=1 tr=0 ts=6b2a1ec8 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=vVg8k97m062owegCYpIA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 adultscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

On Mon, Dec 21, 2026 at 4:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: qcom: synthetic incomplete dev_pm_domain_list in probe()
> --
>
> commit 2022cad2d3f7af278b89e058d4c534bdce31fdfd
> Author: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
>
> phy: qcom: sgmii-eth-scmi: switch from OPP to performance domains
>
> This commit replaces the OPP API in the Qualcomm SCMI SGMII PHY driver
> with genpd performance states and adds power_on/power_off callbacks so
> the driver can support SoCs with multiple performance domains.
>
> > diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/p=
hy/qualcomm/phy-qcom-sgmii-eth-scmi.c
> > index 81bed5702bc17..bd4ed0f896c61 100644
> > --- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
> > +++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
>
> [ ... ]
>
> > +     if (cfg->num_pds =3D=3D 1) {
> > +             /*
> > +              * The device core has already attached the single perfor=
mance
> > +              * domain before probe. Wrap it so the rest of the driver=
 can
> > +              * always address the active domain through pds->pd_devs[=
].
> > +              */
> > +             if (!dev->pm_domain)
> > +                     return dev_err_probe(dev, -ENODEV,
> > +                                          "no performance domain attac=
hed\n");
> > +
> > +             priv->pds =3D devm_kzalloc(dev, sizeof(*priv->pds), GFP_K=
ERNEL);
> > +             if (!priv->pds)
> > +                     return -ENOMEM;
> > +
> > +             priv->pds->pd_devs =3D devm_kcalloc(dev, 1, sizeof(*priv-=
>pds->pd_devs),
> > +                                               GFP_KERNEL);
> > +             if (!priv->pds->pd_devs)
> > +                     return -ENOMEM;
> >
> > -     ret =3D devm_add_action_or_reset(dev, qcom_dwmac_sgmii_phy_scmi_d=
rop_level, dev);
> > +             priv->pds->pd_devs[0] =3D dev;
> > +             priv->pds->num_pds =3D 1;
> > +     } else {
>
> [Severity: Low]
> Should the driver be manually allocating and populating a partial
> struct dev_pm_domain_list here?
>
> struct dev_pm_domain_list is owned by the PM-domain core, which builds it
> in dev_pm_domain_attach_list() and expects valid opp_tokens and pd_links
> in dev_pm_domain_detach_list().  The single-domain path leaves both NULL
> and adds two extra devm allocations solely to index pd_devs[0].
>
> Outside probe(), the driver never reads num_pds, pd_links, or opp_tokens.
> Using priv->pds ? priv->pds->pd_devs[priv->active_pd_idx] : dev (or
> storing a struct device **pd_devs pointer in priv) avoids both
> allocations and leaves struct dev_pm_domain_list to the PM core.
>

Agreed, there's no need to build a dev_pm_domain_list for the single
domain. I'll drop both allocations in v3. The device is needed in
power_on(), power_off() and apply_state(), so I'll put your expression
in a small helper instead of repeating it in each of them.

Best Regards,
Jichao Zhu
