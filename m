Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535287;
	b=5CdNmqbuuf5ZjIklqkG54Sk51l3B2Dkb0lQtFEoqwlInKA/Oaf1esylNZKuzxzCZkN8N
	 BbaGSBhalndBSeO7f57jsXvWJefCXf+NG021PKKXii2G4cNRJjoBARyp1XOPgSjIPWiMG
	 by189/7TH6eL3gWXKNLTdWEPrIz9mwexBOGXDKiVu90XYGKYQWaANeuQzfUZ01sLVWnmt
	 qLVCn7psooiRREcPLdkIPtqDmTYPVQdCavmfmgq68OjjaSaSHu+tE4ASqh28m6flaNbcs
	 7nGPPfj/GqzU+bNpQUzT87bbzHdExXoEZMVkQ9TNCvk6JIaAjwudD/J8V31ZiaB6UJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535287;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W137D1C8MTiDEPa03bO7OtMiCf7+BSay0N0UdoKaocY=;
	b=vYVpbeCaK5m+4bkjxZzAppGwu7RMeX8ijoN24mK3RDerBM8t1RqgnfJPvh0R1cBo/Wp3
	 n8zC15KhBn3vJWwEITOUGRTYNQguXPbdHoUnsWm/mGnrFF1vhfzTsNoPH2ai3KhklUAMw
	 AqwpXW/eUsiXdRC7O5VbvpGx4enbBMFEFY+rWgc+mR3HLfzsCLRfoEiybm+885jk0ptSg
	 qndl5uiw1szJI5hHXogGTnGiQnwaBMYzJoKDt9R8VmxkOpn0FRoVTdYt9oXn8Tv1nZlJS
	 kDB8pwb6OA1QBx7ufbVurgRoHK3n3lm/oJH6ummFhBsvZZcxQYNuSt/ReSP2Ni67X/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtJUd9pn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E617606A684
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtJUd9pn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB5591F000D9;
	Thu, 17 Dec 2026 19:21:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535287;
	bh=W137D1C8MTiDEPa03bO7OtMiCf7+BSay0N0UdoKaocY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HtJUd9pnONfINd35o7zthguh7sCdhgBK+RiB7eaIrlsbZh4Qhw5Cm5RExX2HmbxFU
	 qIgE1A8uKlODllZsiki+tZRABk/xPFVi5WN/D+QS6uo8fIzbkbOTTyNhojuQaitTPs
	 tb3RYFw5c/BsiPjRIY9wkyrX9J1TCMd1wCgNKWCjHmIq+3hgVsoP8D3ZLpTf2ziaez
	 bbCqJgwuNoHcLAobgt/MiyaHOBSwQHYrDERZrAfwmZp/a8bYvbuC8zq2dbzEtHsNTt
	 lGyld4t5JcmucSUVCzBDLJx+0RzoxgsRjry8YbHpTfL6mcErozzIjQBtQT9A77UY2N
	 iDBUaj5T3ReEQ==
Message-ID: <sashiko-outbox-276042@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/36] media: qcom: av1e: Use the firmware frame size
 limits
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-16-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-16-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:21:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] media: qcom: av1e: 64-line height alignment can exceed
  firmware max_height
- [Medium] media: qcom: av1e: missing release-acquire ordering
  publishing core->caps
--

commit 61ec161059a3764f61efdf120b0df896b50df31d
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Use the firmware frame size limits

This commit parses the firmware minimum and maximum frame dimensions from
HFI_PROP_CODEC_CAPS and uses them to clamp the OUTPUT format, the default
format set at open, and the range reported by VIDIOC_ENUM_FRAMESIZES.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media=
/platform/qcom/av1e/av1e_vidc.c
> index 62c11391b6b26..27da10748afc4 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_vidc.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c
> @@ -65,6 +65,29 @@ static struct av1e_inst *av1e_file_to_inst(struct file=
 *filp)
>  	return av1e_fh_to_inst(file_to_v4l2_fh(filp));
>  }
> =20
> +/*
> + * The firmware range narrows the driver one, a zero max means no limit.=
 Both
> + * ends are even for NV12, an empty range falls back to the driver defau=
lts.
> + */
> +static void av1e_dim_range(u32 fw_min, u32 fw_max, u32 *min, u32 *max)
> +{
> +	*min =3D ALIGN(max_t(u32, fw_min, AV1E_DEF_MIN_DIM), 2);
> +	*max =3D ALIGN_DOWN(min_t(u32, fw_max ?: AV1E_DEF_MAX_DIM, AV1E_DEF_MAX=
_DIM), 2);
> +	if (*min > *max) {
> +		*min =3D AV1E_DEF_MIN_DIM;
> +		*max =3D AV1E_DEF_MAX_DIM;
> +	}
> +}

[Severity: Medium]
Can the 64-line height alignment in av1e_calc_fmt() push the negotiated
height past the firmware max_height?

av1e_dim_range() aligns height limits to 2 and av1e_enum_framesizes()
advertises step_height =3D 2, but av1e_calc_fmt() overwrites src->height
with r.height[1], which av1e_calc_buffer_reqs() rounds up to a multiple
of 64 (AV1E_NV12_HEIGHT_ALIGN is 32, then doubled).

If the firmware reports a non-64-aligned max_height such as 2160,
VIDIOC_TRY_FMT or VIDIOC_S_FMT for 2160 rounds pix->height up to 2176.
That exceeds both the firmware limit and VIDIOC_ENUM_FRAMESIZES, breaking
the V4L2 contract and storing 2176 in inst->in_height and fmt_dst.height.

> +static void av1e_dim_limits(struct av1e_core *core, u32 *min_w, u32 *max=
_w, u32 *min_h,
> +			    u32 *max_h)
> +{
> +	const struct av1e_codec_caps *caps =3D &core->caps;
> +
> +	av1e_dim_range(caps->min_width, caps->max_width, min_w, max_w);
> +	av1e_dim_range(caps->min_height, caps->max_height, min_h, max_h);
> +}

[Severity: Medium]
Is there sufficient memory ordering to read core->caps locklessly here?

av1e_core_init() populates core->caps under core->lock and publishes
completion with a plain store to core->state, while its fast path returns
early on a relaxed READ_ONCE(core->state) =3D=3D AV1E_CORE_INIT:

CPU0                              CPU1
av1e_open()                       av1e_open()
  av1e_core_init()                  av1e_core_init()
    mutex_lock(&core->lock)
    ...
    caps->max_width =3D ...
    core->state =3D AV1E_CORE_INIT
                                      READ_ONCE(core->state)
                                      return 0
                                    av1e_dim_limits()
                                      caps->max_width  <-- stale/zero

On arm64, neither the plain store nor READ_ONCE() orders the core->caps
writes before av1e_dim_limits(), so a concurrent open can see zeroed
caps and silently fall back to AV1E_DEF_MAX_DIM.

The plain stores to core->state in av1e_core_init() and av1e_core_deinit()
also race with READ_ONCE(core->state).  Using smp_store_release() and
smp_load_acquire() for AV1E_CORE_INIT, plus WRITE_ONCE() in
av1e_core_deinit(), would close both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D15
