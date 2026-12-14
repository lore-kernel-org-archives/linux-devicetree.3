Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233099;
	b=wbmWlqL7coA/1rDJxTbxXAVvEvLl/LEcYjLGYq4dF0jpeY1aBcm6+s9ht0/ZVL/wcsyh
	 ZqeOqXQ43EjMyte2MYQ1FuWsFNaHC2sz9w//c0sZLS4wf8VzW9mxobrn0mRhFb8n3BzcP
	 tRlM6kwHNuNQEpDc6wC4KNxSIETI2DORH0Il4hmE+AoKn2g0guH/RVuOkwajWuho44bVT
	 UHZapgeYS8hgpS1oFTvll2we3JyE5tIyJhUsV3X2yLOVdGB5fRjQ+HlCJbJ5XBDGc5y44
	 PWHLOUtWqMXPPFy6adtqRRuoxEDtsDDVEfHjTFywHS4O1/yINpQ1iP9Ai12ipGMkdCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233099;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0NDAajU5IVCutJfRslCzUx7Wb5qIu4TzapqznDtgMW4=;
	b=JYwXmcw+/FRV4KKx4C5wmwa1K85nlkVq04dQH2P4YhfKyJrjp1B1GISyuxL/zkkMYVws
	 xUfhX9pqIJZqHeBPaIcKA1/BU58N4qw6GhMZ7LX8/PSwxCrvSRqfw5YCrO8tnus/ktSbZ
	 Xr02EBMk50q7qoT+r07tCtj0sgPufZhjmreUkxHXuaMMWvVuI5O4XdKLAiKWqt19GpaeZ
	 SZD6F8dCEW5NTj31J+A+6gJ091ErmvafMwjOn+tIAr4b4XS9DiVnPfn0aGMC2y01nHazD
	 U0nipd8ChJfTDUDsqzCUIdKX4eSwhzZ1uOP/3eVS+3upENgDSv9aOPm0p5W3HjvEmYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DhDXzlSh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8B7606A32E
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DhDXzlSh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 486471F01564;
	Mon, 14 Dec 2026 07:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233098;
	bh=0NDAajU5IVCutJfRslCzUx7Wb5qIu4TzapqznDtgMW4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DhDXzlShQj0DgLR2ZfKxbJy6oely+/p0DTn6z6gR2O2ntS4qSlPe411crAmTrMfMi
	 BPHGKK4CzKvzzBOQeee1t83hBFXXLhzRA6hgD8+6mWwXY7NwuoYBwqCnJFBC6UnWou
	 Rac9FdLf8toqYch6gaV9YjgAndcfW86L0QFsK8/5ribCVSXV+9z4uvV5LgHwBW6pb8
	 8Vi4DS36VwWsrr4hTNIyUWXi8mk8iI6VEXgsPPUu5Ue8RROqh2wOHSe5cj9hZAN6z7
	 maMuZZOLmfA3sbV8mggT2q5Z90pYn+8gYQ/kc/MIKQoMtMPwJa7jBpCcyFCsZjWl55
	 iT4L954Nq/8zg==
Message-ID: <sashiko-outbox-267975@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanjie Yang" <yuanjie.yang@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 07:24:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/panel-edp: CH7513 bridge added to edp_panels with
  hardcoded short delays
--

commit bf94fb289dd351d9e94c40399230f806b7c71166
Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>

drm/panel-edp: Add Chrontel CH7513

This commit adds an entry for the Chrontel CH7513 eDP-to-LVDS bridge
(panel ID CHR 0x408c) to edp_panels[] in panel-edp.c using the
delay_200_500_e50 timing profile.

> diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/pa=
nel-edp.c
> index 66bef06f2c5e3..26c288af9ee9b 100644
> --- a/drivers/gpu/drm/panel/panel-edp.c
> +++ b/drivers/gpu/drm/panel/panel-edp.c
> @@ -2081,6 +2081,7 @@ static const struct edp_panel_entry edp_panels[] =
=3D {
>  	EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ea, &delay_200_500_e50, "NV140FHM-T0=
A"),
>  	EDP_PANEL_ENTRY('B', 'O', 'E', 0x3910, &delay_200_500_e50, "NV116WH2-M3=
2"),
> =20
> +	EDP_PANEL_ENTRY('C', 'H', 'R', 0x408c, &delay_200_500_e50, "CH7513"),

[Severity: Medium]
Should an eDP-to-LVDS bridge chip like CH7513 be added to edp_panels[]
with hardcoded short delays?

find_edp_panel() falls back to matching panel_id alone, so every CH7513
reporting CHR 0x408c gets delay_200_500_e50 (enable 50 ms, disable 0 ms,
unprepare 500 ms).  generic_edp_panel_probe() then overwrites the whole
desc->delay struct, wiping out DT HPD delay properties as well.

Because CH7513 can drive arbitrary downstream LVDS panels that routinely
require longer sequencing delays (for example 200 ms enable, 110 ms
disable, and 1000 ms unprepare), forcing these short timings can cause
visual glitches, power-off display flash, or failed power-cycle recovery.

The commit message also calls delay_200_500_e50 "the generic delays",
but it is one of the shortest panel-specific presets rather than the
driver's generic fallback in panel_edp_set_conservative_timings().

Modeling CH7513 as a drm_bridge chained to a downstream LVDS panel
driver (as done by parade-ps8622 or nxp-ptn3460) would let the bridge
and panel each enforce their own power-sequencing constraints.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-hamoa_come=
_edp-v1-0-a1e60279ce19@oss.qualcomm.com?part=3D1
