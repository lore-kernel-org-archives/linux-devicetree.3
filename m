Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598031;
	b=EH3J1DISwcoxUEQmO4Vj7h2l0wv2py/fZUlhL9QRrN2fXmu90nFP3Co0CTptWqXl29qs
	 ud1eJ5qmCJFDEsLYhhgTKFsOF6lUn+GsLNOmIMKwufUiARXw0U4KChH7llKB409+X4+g9
	 8fKY1mYwytJ8k11/ZSrqnQsY/I+iIBGoDIMnbfSbGs9bEsPVQ1+CNd+zRVpxbE8d4o0SU
	 vPgunSBQjcZ82S7MhBYX/uFpjphfsXR5KWV40zU2jDTweFucUsLNOGNCXaVzIXXJPvKd+
	 4bxQexc1pxVDnpBaR0Qz0WuMINoqggDbcANfoADlEKbgQqGObGi208y9N2E8TfmRN8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598031;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lY7Nm5vq8uUfE+a3icni5dFyRTJOVbB8ehCTljtX5sA=;
	b=MLHcloAVYdcDKQbdCFk33Pa46kGfcijm7Ir+ZqG5D8tfNc0qtAgGeGZ5aYK6XNEpWeiE
	 p0WiR4xXNqdNe16+fcqued2K3S70leP//HJp2Fd91cCWD8I5pM0IVzG5Ap6pemRg954Gp
	 UpPHJelpKPBOCaj48fdlG0mSks88KjLyW5rmdcwE9J9KNUxwxlhwN3PCHsxZzsQ9V8rhg
	 e07iqNK3U+d+YaOmyrLohhMi4KkStB3Ir54yWctObnJTq1a+euYzIBUkuFPwU6kKZgyU0
	 FokSGuDuJZeWLSnnT3nFEpGhWNlUYfgcXUYTO80O4MMLVFvXnMyuenoD8QMiOA0ICUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkMguRr2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB492606A692
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkMguRr2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 077271F000D9;
	Fri, 18 Dec 2026 12:47:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598031;
	bh=lY7Nm5vq8uUfE+a3icni5dFyRTJOVbB8ehCTljtX5sA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VkMguRr2r4iz/SxrtfcKvvcCI+rAXeje27a0RWJ5RuNA0pbRUIcBHroM8sqs5Mkpq
	 NHokC+kZUyZPwzJWqbJVcBWLmS3ql/5TIrlKHrRsqWCOkZjHhCDOmfpBplPSKgtEMj
	 KFHUKbODUX0bZU/fa9+pxplO3HWjZx1kJHulWQSeQ9nENMXYhBHecPTSSokx2eKl8O
	 Zbi+ZoXumi94nxIsy5GMyY0/kHHyZRA97MSzHN4O3d47IG1k/7ExHOfhqwlhE1qPub
	 0v+cOreuszQaM49lSHluQjnC+cMBJ1jszip3JkujeLzQrpJmdboHo2clErtLrXZr29
	 0zCvo+d+AS97Q==
Message-ID: <sashiko-outbox-277658@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-nord-drv-dt-v6-3-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
 <20261218-nord-drv-dt-v6-3-ee40272a9c80@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 12:47:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display/msm: inaccurate SM8750 DPU interface delta
  in commit log
--

commit 9568f87d3fb7bea45ef3c1a85137078fe27d3c39
Author: Nabige Aala <nabige.aala@oss.qualcomm.com>

dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc

This commit adds the qcom,nord-dpu compatible string to the
qcom,sm8650-dpu DT binding schema.

> Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
> differences against SM8750 (v12.0):
>  - Added additional DSPP blocks
>  - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INTF_5

[Severity: Low]
Is this interface delta against SM8750 accurate?

sm8750_intf[] in drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h
defines only INTF_0 through INTF_3, so SM8750 has no INTF_5 to remove.
Later in this series, commit "drm/msm/dpu: Add support for DPU 12.1 on
Nord" also adds INTF_4 alongside INTF_6-INTF_10 in nord_intf[].

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-nord-drv-d=
t-v6-0-ee40272a9c80@oss.qualcomm.com?part=3D3
