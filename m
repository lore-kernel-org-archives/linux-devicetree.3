Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569706;
	b=b/fLxXCKSZGlBsEnNBElG0Y0FI9HXiruungEpdiNac8N5kG0VRf967U3JKTVeLyv1Xjh
	 YUPSokQKhEXWmLQWtyR9O06qRAW+PXvbUaWVpNPS3EXXMtHVVofobhdfMcw1Kp6AOCRyQ
	 kPY0tcxOFWlXwI8a/E1UYFNmxH5UIQJxcr2kIa6gtKydBTRS4ZAR/rsgwfEchqQ6XuEN5
	 0cIbG1TyTNYP4Zat/MjtvZ4YPXJ27Ee25B7TOwCMV0Duy7rPA3u2Bbus5bBxSD3Gb5Bgv
	 8ZtWgMvlyXXYqnbvKO+DFToYF+bZp0CKSlULvq5xNZKL4vEhPiJtYMlGptcZn0cx5sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569706;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w8SeZV8x/qJhXwrprQVeYx9xFrY+KkuF8hxf2F9QVf0=;
	b=TsdiV3HBCbuJopkUpDxtHt6NwyLJ5j9unb3hclDxONTZgV6IbIp9kbBE46lxHuucHgH2
	 UoPo+V/S09qJX905hegYw2aEn/YD+v01ZlROx4O86E3ngXlKfhOvYo2NS5jpwvvBsVtFK
	 GPS8IK5JqDs00VZrtKsFJCxovHJqjclBBeUn4wN2IBdlIKYeo8vlqEXmg6yXQbTCVkD6w
	 7frAnDVxzzEVO1qf0ZpBR8i7PXc7PGOHRIhpxRiWNREy7Y1n7kGQ0E7epQecyJ9cy4Q1p
	 LxAbEjsjDXwWUQcmj8U1EzOQE7EqTYMdiTjOpkUTEIv8RKuKEiQt6b2Xv7lYlaeO/OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSOPL50R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4944A606A683
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 18:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSOPL50R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3D471F000DA;
	Tue, 29 Dec 2026 18:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798569706;
	bh=w8SeZV8x/qJhXwrprQVeYx9xFrY+KkuF8hxf2F9QVf0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aSOPL50RRhOYudx833xshUNXd3Wn1bU7QP7PUdmqdVnVXjpI50waTw4H0zskInWT1
	 SUilKD7FmYAgPX4bgnClusgBElHCwr8yEI+/ohwh+p3eSQZ8MIIN4MLyYw/TygzRBd
	 IOTOhEil+WFAfBLRYd9owhTbTeFIJ013Y4SUCar4OQ1qS45yTWE9XyHxkcOgM0+Lko
	 eovvltD0KmXkvLwKU1q/Crb5mDuHIuJXNpvtS2G4vE8bjdveDKrSGASaeWBnR8zu8X
	 q7P97zUHaKOSHipx6vULgo2+F05Er01M+vb3Hk5OW6CE8T912i2AriCvOTLCqHKS5T
	 ycmYMGkYj+ciw==
Message-ID: <sashiko-outbox-291950@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/3] media: i2c: ov5675: Support the OV5678 RGB-IR
 variant
Reply-To: sashiko-reviews@lists.linux.dev
To: dingdang66686 <dingdang66686@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261230-ov5678-v1-2-91feaab34ca3@gmail.com>
References: <20261230-ov5678-v1-0-91feaab34ca3@gmail.com>
 <20261230-ov5678-v1-2-91feaab34ca3@gmail.com>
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
Date: Tue, 29 Dec 2026 18:41:45 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] media: ov5675: OV5678 4x4 RGB-IR sensor exposed as 2x2 Bayer
  format
- [Medium] media: ov5675: OV5678 VTS override clobbered with +10 in
  ov5675_set_ctrl()
- [Low] media: ov5675: redundant variant-gated endpoint check in
  ov5675_get_hwcfg()
--

commit 366a8a8e083de1ca25030d0fadbbcfd2d0babbbf
Author: dingdang66686 <dingdang66686@gmail.com>

media: i2c: ov5675: Support the OV5678 RGB-IR variant

This commit adds support for the OmniVision OV5678 RGB-IR sensor variant to
the ov5675 driver, using ACPI and Device Tree match data to select its PLL
and VTS settings.

> diff --git a/drivers/media/i2c/ov5675.c b/drivers/media/i2c/ov5675.c
> index 47837d13c1f24..88baf3816c931 100644
> --- a/drivers/media/i2c/ov5675.c
> +++ b/drivers/media/i2c/ov5675.c

[ ... ]

> @@ -590,8 +620,17 @@ static int ov5675_write_reg_list(struct ov5675 *ov56=
75,
>  	int ret;
> =20
>  	for (i =3D 0; i < r_list->num_of_regs; i++) {
> -		ret =3D ov5675_write_reg(ov5675, r_list->regs[i].address, 1,
> -				       r_list->regs[i].val);
> +		u16 addr =3D r_list->regs[i].address;
> +		u8 value =3D r_list->regs[i].val;
> +
> +		/* Preserve the order of the two VTS writes in the mode table. */
> +		if (ov5675->variant && r_list =3D=3D &ov5675->cur_mode->reg_list) {
> +			if (addr =3D=3D OV5675_REG_VTS)
> +				value =3D ov5675->cur_mode->vts_def >> 8;
> +			else if (addr =3D=3D OV5675_REG_VTS + 1)
> +				value =3D ov5675->cur_mode->vts_def & 0xff;
> +		}
> +		ret =3D ov5675_write_reg(ov5675, addr, 1, value);

[Severity: Medium]
Does __v4l2_ctrl_handler_setup() overwrite these VTS values before
streaming starts?

In ov5675_start_streaming(), __v4l2_ctrl_handler_setup() runs right after
ov5675_write_reg_list() and invokes ov5675_set_ctrl() for V4L2_CID_VBLANK:

drivers/media/i2c/ov5675.c:ov5675_set_ctrl() {
	case V4L2_CID_VBLANK:
		ret =3D ov5675_write_reg(ov5675, OV5675_REG_VTS,
				       OV5675_REG_VALUE_16BIT,
				       ov5675->cur_mode->height + ctrl->val +
				       10);
		break;
}

Because ov5675_probe() sets both vts_def and vts_min to 2000 and 1014,
ov5675_set_ctrl() overwrites OV5675_REG_VTS with 2010 or 1024.  OV5678
then runs 10 lines longer than the timing reported to userspace, and
userspace cannot lower VBLANK below its minimum to compensate.

[ ... ]

> @@ -1135,7 +1177,7 @@ static int ov5675_open(struct v4l2_subdev *sd, stru=
ct v4l2_subdev_fh *fh)
>  	struct ov5675 *ov5675 =3D to_ov5675(sd);
> =20
>  	mutex_lock(&ov5675->mutex);
> -	ov5675_update_pad_format(&supported_modes[0],
> +	ov5675_update_pad_format(&ov5675->modes[0],
>  				 v4l2_subdev_state_get_format(fh->state, 0));
>  	mutex_unlock(&ov5675->mutex);

[Severity: Medium]
Should OV5678 be exposed as MEDIA_BUS_FMT_SGRBG10_1X10 when it uses a 4x4
RGB-IR mosaic?

ov5675_update_pad_format(), ov5675_enum_mbus_code(), and
ov5675_enum_frame_size() all advertise and enforce
MEDIA_BUS_FMT_SGRBG10_1X10, which describes a 2x2 GRBG Bayer pattern
rather than generic RAW10 transport.

Standard V4L2/ISP pipelines will apply 2x2 Bayer demosaicing and corrupt
the color and IR channels.  Shipping this also locks in a UAPI media bus
format that cannot later be changed to a proper RGB-IR code without
breaking userspace.

[ ... ]

> @@ -1184,6 +1226,9 @@ static int ov5675_get_hwcfg(struct ov5675 *ov5675)
> =20
>  	ep =3D fwnode_graph_get_endpoint_by_id(fwnode, 0, 0,
>  					     FWNODE_GRAPH_ENDPOINT_NEXT);
> +	if (!ep && ov5675->variant)
> +		return is_acpi_device_node(fwnode) ? -EPROBE_DEFER : -EINVAL;
> +
>  	ret =3D v4l2_fwnode_endpoint_alloc_parse(ep, &bus_cfg);

[Severity: Low]
Is this variant-specific !ep check needed in ov5675_get_hwcfg()?

Commit c409dea36f00 ("media: i2c: ov5675: Wait for endpoint") removed the
local !ep check because __v4l2_fwnode_endpoint_parse() already returns
-EPROBE_DEFER when passed a NULL endpoint.

Adding this check duplicates that ACPI deferral while making OV5678 return
-EINVAL instead of -EPROBE_DEFER on non-ACPI fwnodes, which diverges from
OV5675 and blocks probe deferral for non-ACPI software-node bridges.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-ov5678-v1-=
0-91feaab34ca3@gmail.com?part=3D2
