Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083571;
	b=dwn819+C0aH3DMfy4kzeUOfcf4epm8FEmYMsRz/iPLXUgauIH4K4RVVXPDlO9/rPzJkB
	 nJlNX517AM2XnK3MJo+16d514fytyOvwEQ810EkkTThrLedbY09M5rCBIoKMzXMnDuGKu
	 rIDixnklM0b1lbgsYlhH4uIHRMSbTnNXplljSWPLpDXMOaqtsbEyEfZcbQeJbH28T6YCb
	 NGod3r1AENCuY7Y/yOhb6td9pIsLdSFUQ8zDirdtPXEk2Iy4iOfMaFO6900Hjsm4HwzXq
	 gRYcz5d9AnPueoG6d6bo3HG39P+YnpkKf0BafJQiGBPWphMvrXPgX/2KKzoBrmJCWHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083571;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E7v3ZYD8ChZhzW+SpMuUELW4titGm39y3F1J4s6INSM=;
	b=ZB+On9ba1Nu6sosVSduKeem9JDjcUlosZBAtS0TSHkxxVz5OcBst9nRu0MQdgWbOKhjw
	 1kU5Zpb4meyrgTZjo9+VNRlSOTXtCmm0iZ41wJaxWWWGegUVySaCwf/COKBCLDEX2J456
	 uQQGVLTu66BB3L3YMKpdu0jywHqvXcx5Pu00ZMhr6Oo+xgrHUC7mUzxiofq+mmSeXg062
	 fS/bExr9I5+RNjsn8Z9GAtNr/hlL+bWWdjNgyKVUTuEMP1qVZf/8SlEH7NuA3iNALv4pW
	 UwgHp+5T79Gem+c5Xth/LiF6CZO2AI8cjiutqVqCmK0ATNc2MG08GGAdWTQ799iFzPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5O+9Iol;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22142606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 03:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5O+9Iol
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 793281F000D9;
	Thu, 24 Dec 2026 03:39:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083570;
	bh=E7v3ZYD8ChZhzW+SpMuUELW4titGm39y3F1J4s6INSM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J5O+9IolBB4KJtO4HFwHwQzE9TEf4KvofF6Ztk4J1wnTvham2/a4kCNua/I+MunCC
	 PgyeR8IOLsjqYX946/bxjQ8rL7su1s0953Oo+UZkajQXMIOlgndorc54Nnm8TgUuxa
	 HTrvU0Y3hVKB2lWNKqHgiZbOHzRc7O4vFofDGhAQniWcEGnsI3teR1q2vyDZxYdBsN
	 XrXad8tBd6KRIoJudn/60Xu8KZYjArk++u6A5tQahad0WhDqjnMZOE3n870Ypx9FIP
	 ewyRMyEE6jOWT0scJ9mmRW/Re0jhfnKZld5Iot97YAnNGx7CVzg4IPscS67jSzCrVX
	 pZpXApOL3BDcw==
Message-ID: <sashiko-outbox-286824@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] media: i2c: dw9807-vcm: Add DW9808 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261224-b4-dw9808-v2-4-bd526d8a1176@enser.io>
References: <20261224-b4-dw9808-v2-0-bd526d8a1176@enser.io>
 <20261224-b4-dw9808-v2-4-bd526d8a1176@enser.io>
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
Date: Thu, 24 Dec 2026 03:39:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] media: dw9807-vcm: lost focus update racing dw9807_set_ctrl()
  with resume
- [Low] media: dw9807-vcm: hardcodes board-specific DW9808
  ring/resonance values
--

commit 7346cf7ec6b28e2f4ae3a2fe378368c9253a84cb
Author: Erik Peterson <emcp@enser.io>

media: i2c: dw9807-vcm: Add DW9808 support

Add a "dongwoon,dw9808" compatible to the dw9807-vcm driver and run the
DW9808 ringing-control register sequence on resume for matching devices.

> diff --git a/drivers/media/i2c/dw9807-vcm.c b/drivers/media/i2c/dw9807-vc=
m.c
> index f4448288b210e..caaff32a61811 100644
> --- a/drivers/media/i2c/dw9807-vcm.c
> +++ b/drivers/media/i2c/dw9807-vcm.c
> @@ -39,12 +39,30 @@
>  #define DW9807_MODE_ADDR	0x06
>  #define DW9807_RESONANCE_ADDR	0x07
> =20
> +/*
> + * DW9808 ringing control, set up after every power-up as Samsung's actu=
ator
> + * driver does: MODE and RESONANCE, then CTL with PD clear and RING_EN s=
et.
> + */
> +#define DW9807_CTL_PD		0x01
> +#define DW9808_CTL_RING_EN	0x02
> +#define DW9808_MODE_VAL		0x61
> +#define DW9808_RESONANCE_VAL	0x1f

[Severity: Low]
Should DW9808_MODE_VAL (0x61) and DW9808_RESONANCE_VAL (0x1f) be
hardcoded for all "dongwoon,dw9808" devices?

On Dongwoon VCMs sharing this register layout, register 0x06 selects the
ringing mode and clock prescaler while 0x07 programs the natural
vibration period (Tvib) of the specific lens assembly.  Writing Samsung
Galaxy Tab S6 values unconditionally in dw9808_setup_ring() would
mistune ringing compensation and degrade lens settling on any other board
using a DW9808 with a different actuator module.

Decomposing the register fields and supporting optional firmware
properties with defaults, as dw9768.c and dw9719.c do, would avoid
baking one board's tuning into the compatible.

[ ... ]

> @@ -258,6 +308,15 @@ static int dw9807_vcm_resume(struct device *dev)
>  		goto err_vio_off;
>  	}
> =20
> +	if (dw9807_dev->ring_mode) {
> +		usleep_range(5000, 5500);
> +		ret =3D dw9808_setup_ring(client);
> +		if (ret) {
> +			dev_err(dev, "ring mode setup failed: %d\n", ret);
> +			goto err_power_down;
> +		}
> +	}
> +
>  	for (val =3D dw9807_dev->current_val % DW9807_CTRL_STEPS;
>  	     val < dw9807_dev->current_val + DW9807_CTRL_STEPS - 1;
>  	     val +=3D DW9807_CTRL_STEPS) {

[Severity: Medium]
Can a V4L2_CID_FOCUS_ABSOLUTE update be silently lost if
dw9807_set_ctrl() races with dw9807_vcm_resume()?

dw9807_vcm_resume() writes the DAC from current_val without holding
ctrls_vcm.lock and then sleeps in usleep_range() before returning.
While the callback is running, runtime_status stays RPM_RESUMING, so
pm_runtime_get_if_in_use() in dw9807_set_ctrl() (added in commit
"media: i2c: dw9807-vcm: Power up in probe without runtime PM") returns
0:

CPU0 (dw9807_open)                CPU1 (VIDIOC_S_CTRL)
rpm_resume()
  runtime_status =3D RPM_RESUMING
  dw9807_vcm_resume()
    dw9807_set_dac(old_val)
    usleep_range(...)
                                  dw9807_set_ctrl()
                                    current_val =3D new_val
                                    pm_runtime_get_if_in_use() -> 0
                                    return 0  <-- DAC write skipped
  runtime_status =3D RPM_ACTIVE

Because __v4l2_device_register_subdev() exposes sd->ctrl_handler on the
parent v4l2_device, VIDIOC_S_CTRL can run concurrently with subdev open,
and dw9808_setup_ring() extends the RPM_RESUMING window further.  The
ioctl returns 0 and updates the V4L2 control cache, leaving the DAC at
the old position while later writes of the same value are skipped.

Serializing power-state transitions and DAC updates under ctrls_vcm.lock,
or reapplying controls after pm_runtime_resume_and_get() returns, would
close the window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-b4-dw9808-=
v2-0-bd526d8a1176@enser.io?part=3D4
