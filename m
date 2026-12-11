Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987586;
	b=2HOKPpRFPmn54tzNJYovSK3uE2V5ap/PHTB8T1TxRgTM8DbMQ6qjd8ch9HUHU7vgGqBd
	 29aIc2P1wSIaCS7rjPdPRdcsLdyHIc5MjkYddMe38zubAsRDyXZgimUeqLnulXQJ28itj
	 vtFwURZUynHcBduxKKetWSTIdzyA7Eo8QaBrfYtI8v75UkCBwaLlTr1A5wbt4Kwgvokz0
	 1u4A1i5zDwP8c6Z8m/mTRuMPe0ylpSYWoQMN5qO5xbQqyldFOTR7T5wBbd6zziZpwYLvj
	 q7H0qTCKrTaZUS3S/LXEh9VU8i0ZDi9hOnDtRdSqA0rEZhty6Og/+vdetThdXmYlM+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987586;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mDLDroh/n6GRWk0Rv2iU0d4/wU2x2iKgV/cPAro/g/k=;
	b=WhTaMDc7+NPBBvBuyKNZg4anOVT8apfZWU5B/kD+VC9AwBWCUeraXq4eHDcq8GKzNoUH
	 tJg692hlE0LzzblxKJTvevl3Gy22pb5vGII+eTJC00jnlALxoqiOwraB5nX92QLXFOqf2
	 KuryCWTLyOkt22RNqJf8l+S69r9PdMX9qPMMPsGLHwCKaVfMwVat8mX5j/DRGozD5zTa8
	 lSeUr0Byx2GgKyxEVgmRxvs+UA/6l8L4ba0UH8VSAu7QzeDJXB43CR32cZ8yqMzlomgwj
	 TeNrTd5R/5UJRtxWAHdVLD+KCuMO6lDH6nnryhrpslE/t+kncMS+g0o3wmqw3zyPY2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Chqqez2a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 032AD606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Chqqez2a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B9791F00A04;
	Fri, 11 Dec 2026 11:13:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987585;
	bh=mDLDroh/n6GRWk0Rv2iU0d4/wU2x2iKgV/cPAro/g/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Chqqez2aSWJlftO0Xp8hejYc+HuC1sSM9wHUoR7GPNlr98sMssdJHmcRZj3NQZq+W
	 aP0WTXlOwafsL+YTRh1VyvVVmmfySxEODY/bfTyde3K3Rf2i5gCKb5QFHwcWpFYCOB
	 dnlXOsbWv2QHusB9dW4iSfLrdV8y5x6ngfKCTuueEalumrXy9Ru31NInKqaM5BKcBo
	 kuxx0OWRuvgLPzxt+m4hcN4wX6o+nZMbO38cFlvQwTxVmzGDhevPSIY20FUjKE/2w4
	 DL/MjK5PpdbjCvyCVnArBxWdxn8+O5RmLAbDwLT7hNPlFJPqWNqyJlwb80ecIf/DPe
	 rwucqedA20ELQ==
Message-ID: <sashiko-outbox-263235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261211-nord-drv-dt-v5-3-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
 <20261211-nord-drv-dt-v5-3-e33a86730caa@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 11:13:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display/msm: inaccurate SM8750 DPU interface delta
  in commit log
--

commit e619faa806c03ab8e131165a6eef913187cc86ed
Author: Nabige Aala <nabige.aala@oss.qualcomm.com>

dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc

This commit adds the qcom,nord-dpu compatible string to the SM8650 DPU
devicetree binding.

> Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
> differences against SM8750 (v12.0):
>  - Added additional DSPP blocks
>  - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INF_5

[Severity: Low]
Is this interface delta against SM8750 accurate?

sm8750_intf[] in drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h
only defines INTF_0 through INTF_3, so SM8750 has no INTF_5 (also
misspelled as INF_5) to remove.  The Nord MDSS binding and DPU catalog in
this series also add INTF_4 in addition to INTF_6 through INTF_10, while
removing only INTF_1 and INTF_2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-nord-drv-d=
t-v5-0-e33a86730caa@oss.qualcomm.com?part=3D3
