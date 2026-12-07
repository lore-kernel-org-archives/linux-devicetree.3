Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629887;
	b=acdHE2LQSCigJpyFmZI+fL9y4SojnJrg0S3f7pnpEt/bq34g+QDGobCwsWh3j3QwM/qR
	 0a5dxGV6wnR5lqoVt+HkDc9YpezK7XZ+ZeyCZPSZQek/wpu46jWAy4X+0oFdVCJ3Qqlnd
	 XUA+4Zoh1wgRK3zA706hDR4oVF6CQtEgGeVYNQGnRy7sqRfJ3mo3Fncrv2BCpOBVCzA1M
	 WxXxvMZ5olsyd2sTMukoFYlJ401ZopDH2c9C+e/FttKps8UHkaGlXVk1+WUsfQQGocEfh
	 rjuXaIKbdAGFwZ/iI8LmW7rL0PuKVwBT+T8cpiux9lehZtsKzyZCOCKzWF8azzuU6xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629887;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=bOpZFgprui0p22srSSHySUh1wHQb/h2pKmxrtHYZX4o=;
	b=LS/8e3TrvWnTPs6B6bgDhOOTvO8FCt8s37P+VxON6rHjCigC+awdoFqCxKA76RBP9F46
	 Hf6tB7p+7VOPwtK2Fc1RA4bj4YgjcYq+cI451WpMp4PoeONANySJm8gHj6dk2jWNVxG+8
	 aPUsqBWiP9A/b9pXqkrQV99vZy7BViHcOKipZozsOGJCDb2NnIp70V7S91GaXi9kUMgBX
	 kn3j7OUusTjUvZzXr7RGdtbdGSr1tcYz3aRBupnOU63XFJD+BSLmtxvDhiYtbfKjdt9I9
	 xfm1VEj9cmEo5uiE0ISjyJCOyscAX9yEUEz0EGgZv13ACwoWJDDdczsfyBZM7RsnT7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYXkBGqH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED582606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 07:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYXkBGqH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A7231F00A07;
	Mon,  7 Dec 2026 07:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629886;
	bh=bOpZFgprui0p22srSSHySUh1wHQb/h2pKmxrtHYZX4o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eYXkBGqHo7oo27UszdtSdsi/89gSd5Jn2ATkOs+DyHWxrDV8F2vjPn1tJf7B4mzv/
	 SMMKFSIDb4+jaLcPT+7l/uD5FaDeLkDq1NnpFWz36nM8CLBOp3QgssDLyhYMvkGfE6
	 iihiRQypsVLKA/8dLw44SlKKbqH5vaotO8881TTC9N6oD+n25K3BRguK+NvT8zT5L4
	 V7ABpOxr67s4Ccf44uTl9NZcPSmfGb3QcWvPVxO1hCEgaou3AWfzquU7HgA4vPbWVv
	 Nk7KmWOgjow8lcNQozenNNjEL9eGEV+/iyqk5kqvCQ9D1V/MGNKlddAdCHYAO3YHIF
	 5VBYeR2njvWVQ==
Message-ID: <sashiko-outbox-253512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/panel: ili7807s: Add WLED supply
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arpit Saini" <arpit.saini@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-wled-supply-series-v2-2-8bec8c11c578@oss.qualcomm.com>
References: <20261207-wled-supply-series-v2-0-8bec8c11c578@oss.qualcomm.com>
 <20261207-wled-supply-series-v2-2-8bec8c11c578@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:51:25 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/panel: ili7807s enables WLED in prepare() instead of
  backlight lifecycle
--

commit c05c5b3cdc6a7804a65b4a2c24d16909668c0032
Author: Arpit Saini <arpit.saini@oss.qualcomm.com>

drm/panel: ili7807s: Add WLED supply

This commit adds the wled regulator to ili7807s_supplies[] so it is
enabled and disabled in bulk along with vddi, avdd, and avee.

> diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c b/drivers/gpu/=
drm/panel/panel-ilitek-ili7807s.c
> index 12b491b0bca4c..eba74f2677ed7 100644
> --- a/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c
> +++ b/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c
> @@ -38,6 +38,7 @@ static const struct regulator_bulk_data ili7807s_suppli=
es[] =3D {
>  	{ .supply =3D "vddi" },
>  	{ .supply =3D "avdd" },
>  	{ .supply =3D "avee" },
> +	{ .supply =3D "wled" },
>  };

[Severity: Medium]
Does adding wled to ili7807s_supplies[] power the backlight on too early
and keep it energized while blanked?

ili7807s_prepare() enables ctx->supplies via regulator_bulk_enable(),
which schedules all bulk supplies concurrently without ordering.  This
asserts wled before rail stabilization, ili7807s_reset(), panel init,
and active video scanout, which can cause power-on flashes or artifacts.

Because ili7807s_bl_update_status() only sends DCS brightness commands
and ili7807s_panel_funcs has no enable or disable callbacks, blanking
the backlight or setting brightness to 0 leaves the WLED driver powered
on while the panel stays prepared, wasting power.

During teardown, wled also remains powered through ili7807s_off() and
reset assertion in ili7807s_unprepare() until regulator_bulk_disable().
Requesting wled separately and gating it on backlight (or panel enable
and disable) transitions would keep it aligned with active display use.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-wled-suppl=
y-series-v2-0-8bec8c11c578@oss.qualcomm.com?part=3D2
