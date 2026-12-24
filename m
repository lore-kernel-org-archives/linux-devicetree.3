Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096104;
	b=cYCv2KcEUwmlg2zbFQYpcJnIzbUUNg4jPJHfptJwQVKxOC9K1rOrFsiIct3fUUsJoGCa
	 rw30tV2dbe/6FcdyVYKbcInHGIQ2hGXcEcTxNAMKB/HXRTHRbMMzYQvUtM6KmWiGADdCt
	 M2RTdeCySHsNZdV6Gscx+b0vuJwBPUeakx4wXAlDgQLlnzkfSXrD0SuDi17632K1MCHb9
	 unb41KcJaOoHxXDMr1z7c23/DuZ/IKRS/WI0R313fBbtas6vznmilg130pY2A436CWHLq
	 Df4FBgLuTFOCGN0ravSTWsmeQD8FnCG22pMdg1WYdYi5rXOqFOzNqRh6H3M58DO1iHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096104;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bs4925z6Hffz9HtG9fyw2/GUsAgUAxFRnP6gMtSCUbQ=;
	b=UfZQe4hqbc/besI6pqSKZpCTnJdeRN0MnuUR9vu5FtLWGa+9AgKkSMM5VgqZkI2DGeCk
	 G0Z08xfrqjkzeeq3cMEzd/2SfEcGUX8+B7mi+b0dW1EcowvMryqcpDZUWcg3UgaOonSmq
	 H2yOIn1KP5xkFpnE8GEMAJ2U8nilGsOfDjY4OmheDasuC+FriLLpckU7h1Pq+4hEdPaFN
	 Wob+hxQJSzFlXloXri0AS0XliV/D2S52jp2KRIfs6bOO4zq/EKcbbkQ0KM0dQQhZdvFlw
	 TQQDJ70hU5k+nnWuQBC3DdgkbFzQlsfGfmPmtu+ZnTkoM7QAUJvDcO2efSkigYJVgcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6u6hqqu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 949AF606A31A;
	Thu, 24 Dec 2026 07:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6u6hqqu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F410A1F000D9;
	Thu, 24 Dec 2026 07:08:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798096104;
	bh=Bs4925z6Hffz9HtG9fyw2/GUsAgUAxFRnP6gMtSCUbQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l6u6hqquaVJ3PYwkadd+5740Y+i9+UOxpAAe3/5fIhmEG1N6RwW+0JGq/5BTEe5C8
	 z6Gh5qnrXXTZtiO9V1Dk171ddgO3qZQMBXw+X80odyfRdmlXNZKIYkniadtUPWZ12Z
	 3jNNuh9DunzPhQGG0p7+AEAwijkj2pM2ehNPbMR+WQNiI8n/A4heaU7Svb6RT1eWd9
	 AHeq0w/mqBco/RFQZKjzsdJYSiVNzN4CtKlYStJlNJeEYFcoFsxoUgJeZ26C23NDSQ
	 Dudg/FUZz1j5bbnn9a9nggDz/Cuno9VRf0jrqKCIZTzRvxYcZ2V/xuBK0qouZvqrcc
	 v9hh8mmaid3RA==
Message-ID: <sashiko-outbox-286970@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] arm64: defconfig: Enable Novatek NT37802 panel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-b4-jshekhar-maili-dcp-enable-v2-1-f984855a485d@oss.qualcomm.com>
References: <20261224-b4-jshekhar-maili-dcp-enable-v2-0-f984855a485d@oss.qualcomm.com>
 <20261224-b4-jshekhar-maili-dcp-enable-v2-1-f984855a485d@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 07:08:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: defconfig: undefined Kconfig symbol
  CONFIG_DRM_PANEL_NOVATEK_NT37802
--

commit 86506f04eca9020c0b8dfdd8fd8b092a61784596
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

arm64: defconfig: Enable Novatek NT37802 panel

This commit enables CONFIG_DRM_PANEL_NOVATEK_NT37802 as a module in
arm64 defconfig for the Maili MTP DCP display.

> diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
> index 40202afc5e837..7cbacfb965a2f 100644
> --- a/arch/arm64/configs/defconfig
> +++ b/arch/arm64/configs/defconfig
> @@ -1048,6 +1048,7 @@ CONFIG_DRM_PANEL_NOVATEK_NT36672A=3Dm
>  CONFIG_DRM_PANEL_NOVATEK_NT36672E=3Dm
>  CONFIG_DRM_PANEL_NOVATEK_NT37705=3Dm
>  CONFIG_DRM_PANEL_NOVATEK_NT37801=3Dm
> +CONFIG_DRM_PANEL_NOVATEK_NT37802=3Dm
>  CONFIG_DRM_PANEL_RAYDIUM_RM67191=3Dm
>  CONFIG_DRM_PANEL_RAYDIUM_RM692E5=3Dm
>  CONFIG_DRM_PANEL_RENESAS_R63419=3Dm

[Severity: Medium]
Is DRM_PANEL_NOVATEK_NT37802 missing a prerequisite driver patch?

DRM_PANEL_NOVATEK_NT37802 is not defined in drivers/gpu/drm/panel/Kconfig
or elsewhere in the tree, even after the rest of this series.  Because
kconfig ignores unknown symbols, no driver is enabled, savedefconfig drops
the entry, and W=3Dce builds fail on the unknown symbol warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-b4-jshekha=
r-maili-dcp-enable-v2-0-f984855a485d@oss.qualcomm.com?part=3D1
