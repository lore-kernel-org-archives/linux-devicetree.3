Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759231;
	b=RDXBfPe3dSx/4rPbW/Vo2Ki4nQ2L/CYWRpFaGACaLJpoQbzpaWG6EkOA1jeBy1HXdi+z
	 Rd2zWGCFRnihFyVlrgnBk2OxuVoJ9Z6SoxOFTeYeU4K2ZVhT9KEwnZQA4cdLhudoYttb1
	 oAbP9dQf9mbCaau2TPrtj3j1Erdpb5JYSqM+B1FWelZAZM8TqkXDLUmsD4+Jpsuurppuf
	 GRfR5YjRiqGgpg6dkRHV3T/zO4Ke+L6TB6FDOTAA+/EMdpHtnHuvcJ2oDacbpXqz4WKHr
	 KMv/IHSrLiFSRv1e8O7vRGCKn1+8wFfSTa64RNgygQ7ehLvk4HbEUwXLzs8Wq5C7eog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759231;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3UnjGQUo1/KHD6qnkGATSnTgWXx2Rt6hNz24AOLENA4=;
	b=S39/v0oDOItnz0uvlxJQRC6EN6zag0c+es+XKzi0/kc7kz44IW1G0fk/L/2vBEbFcU1u
	 9exqZeo+ctSP0jAg3dRwtIX9W6iTX739SE8ay8LVzER1SPRSWjHZea9FI75YjFnndmRPx
	 07WM+FUVW6qxP7mNPpRuHG9plXn/4QDzeGWd6778Ol6eDDibRO+LVt+s53P0YbSz6ilq9
	 7Qcr/Ll47J3ioYaJdM2RoAP4YSSQJlWj3pkIXerCA2E6HHEA7i6HdGWlXgkZX3KlZZlKr
	 h1xBeQZXDYGTGgCEcSZ9jEMpD6+qsmjs7FRX+0DyFuyvVY4jngvOr0h0IHMVo5cvgeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i9XJwnKl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B07606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 19:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i9XJwnKl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77C231F0092B;
	Tue,  8 Dec 2026 19:47:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759230;
	bh=3UnjGQUo1/KHD6qnkGATSnTgWXx2Rt6hNz24AOLENA4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i9XJwnKl1CIO3EGW0OXTdXNNWC8o0m0hlLpJtGqwDyuVJkP/TTd7XeMQWaHOgtOuf
	 FWnJjo3sSavVy6Wbm0IphY6E+dD4tiyVxoBYPX10+agpbFamdFCDquv6/HPic+mpSR
	 XIu+Lgg+Obnq8GWrq9ln1l/fnUTjNOQzb/O3kKS0z/ISIBBS18uF1gsPlyCh9hzVEG
	 tZVL6B+Oqk4QTyON69peOx/anIWw4laeT5+kQUXDFBPG3ruDurxASGRZVFMJx9jO4J
	 OffOHLBLx/CNolK+8O01Rt6gTVHGgVWMXFEArPVjPn2lzn2f6AVc8+E2Ag+ZOT0gQE
	 ZlcjUhyB9t5tQ==
Message-ID: <sashiko-outbox-257355@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] platform: arm64: lenovo-thinkpad-t14s: Add Gen 7
 EC support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abel Vesa" <abel.vesa@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-t14s-gen7-ec-v3-2-1cd317a26c74@oss.qualcomm.com>
References: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
 <20261208-t14s-gen7-ec-v3-2-1cd317a26c74@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 19:47:10 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] platform/arm64: Gen 7 suspend/resume clobbers power and lid
  LED state
- [Medium] platform/arm64: Gen 7 PM hooks race with unsuspended leds_wq
  work
- [Medium] platform/arm64: data race on ec->mic_mute_cache in Gen 7 mic
  mute LED callbacks
- [Low] platform/arm64: missing I2C short-transfer checks in Gen 7 EC
  helpers
- [Low] platform/arm64: unused linux/mutex.h include in
  lenovo-thinkpad-t14s.c
--

commit 9b20df5061b60e7cad4a1b28a8aba49b320bb3d7
Author: Abel Vesa <abel.vesa@oss.qualcomm.com>

platform: arm64: lenovo-thinkpad-t14s: Add Gen 7 EC support

This commit adds support for the ThinkPad T14s Gen 7 embedded controller,
introducing its I2C register/event protocol and handling Gen 7 differences
in keyboard backlight, mic mute LED, hotkey events, and suspend/resume.

> diff --git a/drivers/platform/arm64/lenovo-thinkpad-t14s.c b/drivers/plat=
form/arm64/lenovo-thinkpad-t14s.c
> index a291daba05773..8dca04a4e2c61 100644
> --- a/drivers/platform/arm64/lenovo-thinkpad-t14s.c
> +++ b/drivers/platform/arm64/lenovo-thinkpad-t14s.c
> @@ -17,7 +17,9 @@
>  #include <linux/interrupt.h>
>  #include <linux/leds.h>
>  #include <linux/lockdep.h>
> +#include <linux/minmax.h>
>  #include <linux/module.h>
> +#include <linux/mutex.h>
>  #include <linux/regmap.h>

[Severity: Low]
Is <linux/mutex.h> still needed here?  The driver does not use struct
mutex and serializes Gen 7 transfers with i2c_lock_bus() instead.

[ ... ]

> @@ -206,6 +243,85 @@ static int t14s_ec_read_evt(struct t14s_ec *ec, u8 *=
val)
>  	return ret;
>  }
> =20
> +static int t14s_gen7_ec_cmd_read(struct t14s_ec *ec, u8 cmd, u8 arg, u8 =
*val)
> +{
> +	struct i2c_client *client =3D to_i2c_client(ec->dev);
> +	u8 req[2] =3D { cmd, arg };
> +	struct i2c_msg msgs[2] =3D {
> +		{ .addr =3D client->addr, .flags =3D 0, .len =3D 2, .buf =3D &req[0] },
> +		{ .addr =3D client->addr, .flags =3D I2C_M_RD, .len =3D 1, .buf =3D va=
l },
> +	};
> +	int ret;
> +
> +	i2c_lock_bus(client->adapter, I2C_LOCK_SEGMENT);
> +
> +	/* Send cmd + arg */
> +	ret =3D __i2c_transfer(client->adapter, msgs, 1);
> +	if (ret < 0)
> +		goto out;
> +
> +	/* Resend the cmd byte + read the value */
> +	msgs[0].len =3D 1;
> +	ret =3D __i2c_transfer(client->adapter, msgs, 2);
> +	if (ret < 0)
> +		goto out;
> +
> +	ret =3D ret =3D=3D 2 ? 0 : -EIO;
> +out:
> +	i2c_unlock_bus(client->adapter, I2C_LOCK_SEGMENT);
> +	return ret;
> +}
> +
> +static int t14s_gen7_ec_write(void *context, unsigned int reg,
> +			      unsigned int val)
> +{
> +	struct t14s_ec *ec =3D context;
> +	struct i2c_client *client =3D to_i2c_client(ec->dev);
> +	u8 buf[3] =3D { T14S_GEN7_EC_CMD_WR, reg, val };
> +	int ret;
> +
> +	ret =3D i2c_master_send(client, buf, sizeof(buf));
> +	if (ret < 0)
> +		return ret;
> +
> +	return 0;
> +}

[Severity: Low]
Should both helpers also reject non-negative short transfers?

If the first __i2c_transfer() returns 0, t14s_gen7_ec_cmd_read() continues
to the read phase without having sent cmd and arg, unlike the second
transfer which checks ret =3D=3D 2.  Similarly, i2c_master_send() returns 0
when zero messages are transferred, so t14s_gen7_ec_write() would report
success instead of -EIO unless it checks ret !=3D sizeof(buf).

[ ... ]

> @@ -383,7 +506,10 @@ static enum led_brightness t14s_mic_mute_led_get(str=
uct led_classdev *led_cdev)
>  	struct t14s_ec *ec =3D container_of(led_cdev, struct t14s_ec,
>  					  led_mic_mute);
> =20
> -	return t14s_audio_led_get(ec, T14S_EC_MIC_MUTE_LED);
> +	if (ec->variant =3D=3D &t14s_ec_variant)
> +		return t14s_audio_led_get(ec, T14S_EC_MIC_MUTE_LED);
> +
> +	return ec->mic_mute_cache;
>  }
> =20
>  static int t14s_mic_mute_led_set(struct led_classdev *led_cdev,
> @@ -391,8 +517,19 @@ static int t14s_mic_mute_led_set(struct led_classdev=
 *led_cdev,
>  {
>  	struct t14s_ec *ec =3D container_of(led_cdev, struct t14s_ec,
>  					  led_mic_mute);
> +	int ret;
> +
> +	if (ec->variant =3D=3D &t14s_ec_variant)
> +		return t14s_audio_led_set(ec, T14S_EC_MIC_MUTE_LED, brightness);
> +
> +	ret =3D regmap_write(ec->regmap, T14S_EC_REG_LED,
> +			   T14S_GEN7_EC_LED_MIC_MUTE |
> +			   (brightness ? T14S_EC_LED_ON : T14S_EC_LED_OFF));
> +	if (ret < 0)
> +		return ret;
> =20
> -	return t14s_audio_led_set(ec, T14S_EC_MIC_MUTE_LED, brightness);
> +	ec->mic_mute_cache =3D brightness ? LED_ON : LED_OFF;
> +	return 0;
>  }

[Severity: Medium]
Can t14s_mic_mute_led_get() race with t14s_mic_mute_led_set() on
ec->mic_mute_cache?

set_brightness_delayed() runs t14s_mic_mute_led_set() on leds_wq without
holding led_cdev->led_access, while brightness_show() holds only
led_access when calling led_update_brightness() -> t14s_mic_mute_led_get():

CPU0 (sysfs read)                 kworker (leds_wq)
                                  set_brightness_delayed()
                                    t14s_mic_mute_led_set()
                                      regmap_write(...)
brightness_show()
  lock(&led_cdev->led_access)
  led_update_brightness()
    t14s_mic_mute_led_get()
      return ec->mic_mute_cache;  <-- data race / stale value
    led_cdev->brightness =3D ret;
                                      ec->mic_mute_cache =3D ...;

Besides the unsynchronized access to ec->mic_mute_cache, a read while the
queued write is in flight causes led_update_brightness() to overwrite
led_cdev->brightness back to the stale cached value.  Leaving
brightness_get unset on Gen 7, like the other write-only LEDs registered
by t14s_init_led(), avoids mic_mute_cache altogether.

[ ... ]

> @@ -624,8 +784,15 @@ static int t14s_ec_suspend(struct device *dev)
> =20
>  	led_classdev_suspend(&ec->kbd_backlight);
> =20
> -	t14s_ec_write_sequence(ec, T14S_EC_REG_MODERN_STANDBY,
> -			       T14S_EC_MODERN_STANDBY_ENTRY, 3);
> +	if (ec->variant =3D=3D &t14s_ec_variant) {
> +		t14s_ec_write_sequence(ec, T14S_EC_REG_MODERN_STANDBY,
> +				       T14S_EC_MODERN_STANDBY_ENTRY, 3);
> +	} else {
> +		regmap_assign_bits(ec->regmap, T14S_EC_REG_MODERN_STANDBY_GEN7,
> +				   T14S_EC_MODERN_STANDBY_GEN7_ESLS, 1);
> +		t14s_led_set_status(ec, &ec->led_pwr_btn, T14S_EC_LED_GLOW);
> +		t14s_led_set_status(ec, &ec->led_lid_logo_dot, T14S_EC_LED_GLOW);
> +	}
> =20
>  	return 0;
>  }

[Severity: Medium]
Can t14s_ec_suspend() and t14s_ec_resume() race with leds_wq work on
led_pwr_btn and led_lid_logo_dot?

t14s_init_led() does not set LED_CORE_SUSPENDRESUME, and t14s_ec_suspend()
only suspends kbd_backlight.  Because leds_wq is not WQ_FREEZABLE, an
active LED trigger or pending brightness update can run
set_brightness_delayed() during suspend or resume, and
t14s_led_set_status() drops the regmap lock before updating led->cache:

CPU0 (suspend)                    kworker (leds_wq)
t14s_ec_suspend()
  t14s_led_set_status(...)
    regmap_write(...)
                                  set_brightness_delayed()
                                    t14s_led_brightness_set()
                                      t14s_led_set_status(...)
                                        regmap_write(...)
                                        led->cache =3D T14S_EC_LED_ON;
    led->cache =3D T14S_EC_LED_GLOW;  <-- cache diverges from hardware

This can overwrite the suspend glow or resume state, leave led->cache out
of sync with the EC, or issue I2C transfers after the adapter suspends.
Suspending these LED class devices (or flushing their set_brightness_work)
before touching them in PM hooks would prevent the race.

> @@ -634,8 +801,15 @@ static int t14s_ec_resume(struct device *dev)
>  {
>  	struct t14s_ec *ec =3D dev_get_drvdata(dev);
> =20
> -	t14s_ec_write_sequence(ec, T14S_EC_REG_MODERN_STANDBY,
> -			       T14S_EC_MODERN_STANDBY_EXIT, 3);
> +	if (ec->variant =3D=3D &t14s_ec_variant) {
> +		t14s_ec_write_sequence(ec, T14S_EC_REG_MODERN_STANDBY,
> +				       T14S_EC_MODERN_STANDBY_EXIT, 3);
> +	} else {
> +		regmap_assign_bits(ec->regmap, T14S_EC_REG_MODERN_STANDBY_GEN7,
> +				   T14S_EC_MODERN_STANDBY_GEN7_ESLS, 0);
> +		t14s_led_set_status(ec, &ec->led_pwr_btn, T14S_EC_LED_ON);
> +		t14s_led_set_status(ec, &ec->led_lid_logo_dot, T14S_EC_LED_ON);
> +	}

[Severity: Medium]
Does Gen 7 suspend/resume clobber user-configured off or blink state on
led_pwr_btn and led_lid_logo_dot?

t14s_led_set_status() unconditionally overwrites led->cache, so writing
T14S_EC_LED_GLOW in t14s_ec_suspend() discards any prior T14S_EC_LED_OFF
or T14S_EC_LED_BLINK state, and t14s_ec_resume() unconditionally forces
both LEDs to T14S_EC_LED_ON.  An LED turned off via sysfs comes back
physically lit while sysfs brightness still reports 0, and a
hardware-blinking LED loses its cached blink mode.

Writing T14S_EC_REG_LED directly for the suspend glow and restoring
led->cache on resume would preserve the pre-suspend state.  Also, the
commit message says the firmware makes these LEDs glow while suspended,
whereas the driver writes T14S_EC_LED_GLOW and T14S_EC_LED_ON itself.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-t14s-gen7-=
ec-v3-0-1cd317a26c74@oss.qualcomm.com?part=3D2
