Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693607;
	b=Vl1poAhLtOITZZ6QNMHe0mFXyuo3f/NbC18Bq5BuUkjJJ79dneTGDIr0IY8tZOJMBzxU
	 5Vl537mdqtHxS8uY8nSouDnoWpg2JZglvAN5FL9JHrqHMUY8G/OUBqzv2Szpp8RBFmyO/
	 qm6QIVXbDfBexT2pVKQeXPrGjt/gcSpAGxLXdvAp8OXcG+7qTYR9AVEC17MxsDEbxJM7U
	 JDbdcg+WORcB5XwTVnLt1vTu+emZqV6tvu8+1yt1rYugnqMJ5GhfuJaNSyMOKEqONrMsU
	 KgUBDrXnAfFDgOYAFOzhKrqRq8x6dHOpYWo7jJhTjX32ghPJstm4+ylWyfTzNPmhf4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693607;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X2mO1ZCKyI4RZo7oX4hCJX8Kx78gPB6qxNEEmLeATzg=;
	b=H42er25CegTz0bYhRDluEO7nQXqOU1AmX1h9FOI4xlj7XDM4nUalvVCzDet+nqL9PBzv
	 IVwDOWzYmx5I0v3A34gzVza5imMCiJnMX3QW6o+R6BPro+AXBTChW2/sBA1t4GvK24cfP
	 fxj0cu8POyv0pNQaSfN+H9vONwflF8jP2zZr0isvqvTZ7qBRFgZDpm1jBGYO9qAqzugMq
	 8v++vG8QPooJrCG1nu0QJN5ILJrmwM6jl155EjP5rNHve7enI0OHZhqpsNS87ncVMonxt
	 RHNx2KW6khc8YX5MZwPRxNaH1spfSy8n7RwdK/pjNE9FS7BOuCZ8W6FOYttbquzd6NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPvpADRz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF82606A31F;
	Thu, 31 Dec 2026 05:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPvpADRz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F6D91F000DA;
	Thu, 31 Dec 2026 05:06:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798693607;
	bh=X2mO1ZCKyI4RZo7oX4hCJX8Kx78gPB6qxNEEmLeATzg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gPvpADRz7GfaAGpbWEZqXXI+4+uoHpMedI7tMyt3k8SpNjYrqVnjBjTromojO130R
	 WJJbSKA6oiGnkqJFNDnsVqjUSrR9i1os7p/NNAjnPZDUmHxCjJq4grLfZgP0QHVBd9
	 yO02AP/coQGnhk4hA9BNVDmstLZZpyA7MhsIwKMvwc5+t+EkugzPk7L/SgZSuBWzSD
	 vSx8OeUMDgznDzEEeFRPGdo8nLr+94yOTCVZSgN/+MRccFV/GJy7SsKENb/HJpKRCe
	 wm14JZWozjKrlIOvkenB8a8b2Kc+FMSUAYV7lFjQbGkW+/AgEunXvjor5Z6LA/ENNp
	 uKPTm7c/PkuEw==
Message-ID: <sashiko-outbox-293601@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/10] drm/msm/adreno: Track zap shader state per GPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akhil P Oommen" <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-nord-gpu-2-v1-1-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
 <20261231-nord-gpu-2-v1-1-e21650131973@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 05:06:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/adreno: a5xx_zap_shader_init() still uses static bool
  loaded
--

commit dd1002cf1ef912b4e16abb0591931ecbcf2bbe3d
Author: Shivam Rawat <shivrawa@qti.qualcomm.com>

drm/msm/adreno: Track zap shader state per GPU

This commit moves zap_available from a file-scope static into struct
adreno_gpu and moves zap_loaded from a function-local static in
a6xx_zap_shader_init() into struct a6xx_gpu so multiple GPU instances do
not share zap shader state.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h b/drivers/gpu/drm/msm/=
adreno/a6xx_gpu.h
> index 703120f49db57..817afe25f3ff0 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
> @@ -101,6 +101,7 @@ struct a6xx_gpu {
>  	unsigned int preempt_level;
>  	bool uses_gmem;
>  	bool skip_save_restore;
> +	bool zap_loaded;
> =20
>  	struct drm_gem_object *preempt_postamble_bo;
>  	void *preempt_postamble_ptr;

[Severity: Low]
Should zap_loaded live in struct adreno_gpu alongside zap_available so
a5xx_zap_shader_init() can use it too?

a5xx_zap_shader_init() still tracks loaded in a function-local static, so
unbind/rebind without module unload makes a fresh A5xx instance call
a5xx_zap_shader_resume() instead of adreno_zap_shader_load().  Putting
zap_loaded in struct adreno_gpu fixes both and avoids to_a6xx_gpu().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-nord-gpu-2=
-v1-0-e21650131973@oss.qualcomm.com?part=3D1
