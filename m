Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600105;
	b=ShglmReuoE71/mbvKB7MqI1E9EFP092fl1QUasXOM3jwxYHtQ0A9UBWZ/JUkn5IyBKk3
	 B4YobRXLhisz7+YCl+hW+O9btH8Wzlp0A5G+hNX40+SOQxrpMmajnvja2Q1daLUQhmskG
	 MvQ74EZl+DuRbW8rXYAnhI2Su2tMZL9iqT/2oGYPP5JqlpZVy4eNLuXkXeoww2neVOalF
	 zEOgnShvxgXvnE0tnB4GmbR7cmYIhOGtUQ0kQ6oyEdEX5L2P7Pk4bFwmml+tHy2O++O4I
	 GybziZE/0UPJ0EI1kTa6FAyGVthU62m8+Wtx6VTaoMYBLWKya+pRcSr4pR4OuP54aiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600105;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=clz2OrSqHskxZ9MgqKj4XIj1+QXTSC6CkuvVhMuUrDs=;
	b=WLlhcm1jlRFYRl3rXvkbbOJsXSP0D7IG39VlNII0W/tKQnYx3YjDFlfymnhFJV4X7Ap3
	 A96uoHVAwGu917mcssfWm9kSISaq4l985Je9nL2DKBOw67Q9aMFJZP6ppbOYsNqPAhSl/
	 ulndcTdPKl1FS7MldnmUMrGKV9HbAK7ziBfpQXQVg1dJQ49wwn9Dg7txhSkQU5+Aa1oEZ
	 fKKpO/zX43SDYaHBVECuRr1tZDbktPAEINwVzr4LhQa92q9oBC5ZiE3LTZoBVGBQobYED
	 wEKuyNA/Xu6afHfH8yhOxz8eYiY7NBeiJgHXTvy31iXhkoYLLdZ1dRZjeAjfSI3LYwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKAeZQO9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F89B606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKAeZQO9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46F7B1F000DB;
	Fri, 18 Dec 2026 13:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600104;
	bh=clz2OrSqHskxZ9MgqKj4XIj1+QXTSC6CkuvVhMuUrDs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mKAeZQO9u8jxivv0Hr6NMjC7DZjAwFbZEy7zyYroC8C7/zrkcJRVTZvepkoRR9ye5
	 meVWrKAQ5FJKuHmM09lYH4Oss9vrjv9FTN5QHXCkTETm7PoFk/OQm5PDlTFVSsxqiw
	 cpSBSBK6wDr1Vj+C2s/EE2IFAmCazSygNbfxlR5Zf90Sd24wmqs9126je1RdKYHHCo
	 Cv3jB+j6rAZTyT+kTTcpiiGWJBvX34UewIwwnqT/DMp5Um8ggodP9+lr78IlmpiLwn
	 FCptCAoegGNdFVqxBpHyYFIGBmXJRDQAAKGSGv8Xcs7BCYEFExLCiMVzWD0iUvpZM8
	 VzMBKCr3GpBGQ==
Message-ID: <sashiko-outbox-277762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-nord-drv-dt-v7-3-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
 <20261218-nord-drv-dt-v7-3-4c8863a69d98@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 13:21:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display/msm: inaccurate SM8750 DPU interface delta
  in commit log
--

commit bce373502b4fdc78ed508e2029c78b12507c0e67
Author: Nabige Aala <nabige.aala@oss.qualcomm.com>

dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc

This commit adds the qcom,nord-dpu compatible string to the SM8650 DPU
devicetree binding.

> Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
> differences against SM8750 (v12.0):
>  - Added additional DSPP blocks
>  - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INTF_5
>  - Added one more DP

[Severity: Low]
Is the SM8750 interface comparison accurate?

sm8750_intf[] in drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h
only defines INTF_0 through INTF_3, so SM8750 does not have INTF_5 to
remove.  Relative to SM8750, the Nord DPU catalog (nord_intf[]) adds
INTF_4 as well as INTF_6-INTF_10, and removes only INTF_1 and INTF_2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-nord-drv-d=
t-v7-0-4c8863a69d98@oss.qualcomm.com?part=3D3
