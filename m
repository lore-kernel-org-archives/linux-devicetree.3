Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437542;
	b=07P8Kt639N6GITOzN/s3ykrRMxrwbZJ/Lxh8d9x/huqZJNMLgaj7FP5GOO7XeIZZZ4me
	 tbYRQ3unVrCVv3EHJppbX70j5GKS+0EadKhwT1XLwydQKzEfFvku/q9ATzP+wYHDWmIRL
	 8hyZYbVknsH1IPtXLSrKGXOYCb8V63JhWHfpZdc7DhuWJJ1qtCrdlO37diiWm+QbhNdz7
	 NJcLa9QCJajlfsWQX9giN+hgQaz+928LUEUR5+BJUqrwDVRmvlmhjawXw0lfBVdUrNlAN
	 K8z5HAofArnErenyAfzie68ymRaqJzl93JQeTmdkCbOZlz8NID6sXCFdkpZXbnVHapA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437542;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xqyjQlSBMVC6fLhOvz9HFRlMAxlwr7Q+XcvXoitbLWk=;
	b=BWVEBzAlH24IMUj5lHlmW6l1K3jCWrZVnQOejHst7amKxCrvWNQMNVmgt/e0jPpfMtHW
	 MD/Ok9xDj6WzBUd194MoCfkjfYE3GXeRLH5qdvVxafxfGgG/vzi9GT0gABVX4emh2UFgA
	 3K2K0obRa1nEifAqimNeTV7CDq2FNzDjtARFB5lzeb486Cd5VbRWROGik32V++WtaREgG
	 BLlmbXsECSIsULRtsF6xE9NaarP1d1rCWentPwkw3C3g0lYLGyrQAR+pao6AZLqnSEkTX
	 2YzRJd0BhZsye/giSWHO1mNudFKP/dEw7La+KJ4PSCK1KKgeaa51cxRlH6bFMe2TbRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HU42GiZH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16DA1606A332
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HU42GiZH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EC311F0156C;
	Wed, 16 Dec 2026 16:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437541;
	bh=xqyjQlSBMVC6fLhOvz9HFRlMAxlwr7Q+XcvXoitbLWk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HU42GiZHGkLgr17mNCa1W2wVoF/x+JN4WRpnbLla6qfk4v+taa10WGKKcXnVACV4Q
	 DxYZ5h00zB9uqdVBaNHorVftK3Sbe7jdpN9gtCq6qMBIrumBVTHmaOhPrGwQKJ3oEA
	 sVU0q/RPsKvYp+sbkVZ3YuC5c7vIdf0M+UIZAMI5/mRViO8rObpiGEVaMIRZzoD7h9
	 85LpYkqnewB9UBKPvVgQ20MdKMPRxN3ofN921SrxkTgL1qxRQIMBrLOH1i+95U+TX4
	 e57tiQyqubmn4dIfHReRA21QtiHQGHICF9Kxjs6dPKaKfUCnujJ4UZb22WByXgNqZj
	 86aWRrstWi56Q==
Message-ID: <sashiko-outbox-273434@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 09/13] drm/tegra: output: Make panel parsing
 configurable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216154956.405944-10-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
 <20261216154956.405944-10-clamor95@gmail.com>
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
Date: Wed, 16 Dec 2026 16:12:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/tegra: missing Fixes trailer for dual-DSI probe regression
--

commit a62f611261d9e95921545a5db537e8b0e6f766df
Author: Svyatoslav Ryhel <clamor95@gmail.com>

> drm/tegra: output: Make panel parsing configurable
>
> The tegra_output_probe() function performs panel parsing unconditionally,
> even for devices that do not require it or that handle panel parsing on
> their own (like DSI).
>
> This causes devices with dual DSI panels to fail, because they rely on the
> OF graph to find the secondary DSI controller, whereas
> tegra_output_probe() treats this port as a direct connection to the panel.
> An example of such a device is the Xiaomi Mi Pad. Make panel parsing
> configurable.
>
> Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>

[Severity: Low]
This fixes a dual-DSI probe failure caused by the unconditional
drm_of_find_panel_or_bridge() lookup in tegra_output_probe().  Should
this include:

  Fixes: f00b9dd579d0 ("drm/tegra: output: Support DRM bridges")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216154956.4059=
44-1-clamor95@gmail.com?part=3D9
