Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920455;
	b=Ec/ogSB9WaeM5020izmhj7hBhGREkXk6cBluNJprCnJCTucIxhMgANUdBFU5qpEMk+lt
	 Fy4yCpIPq/9vE88TYhY/Dddl8RnRyl/mkcGPQNycSdW1K4ISZdM6auIiXWM2tNf5rptPv
	 BiR9MucIWCgKD01ht6suPNuGOIDUxL4fl517iIE3XLQaYIddZWMp9gguHvCrPFQSAOrcy
	 CragR7G+zOSd1QQ/08CgNddSvBOR7yOGq0W30JUIYh5B5yKeRKR9SbnZkpzrpXzGHEVBC
	 g9dDObouDLL621AmKpuww3P1Xc0cwNsuOv0qPgSeb3cKqdFsd4p52Ft2IS/G2ir0/6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920455;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OO7ZRoOOOP6YIdCcSZQ6N10X4R6fqAE4taFCDl0t4SY=;
	b=sgaxOOcdSiFwUtlBpZz5QkEoIiw0zC2/Hawmu/vKV8GbaxrMgReVJKwHuzUzGM6RJ0Ez
	 WRTmGtNbiSxyaEkjwsJkXkbTXj7M3cJ84w066nUJmPoUoLxkK1qqBTCIz2BsIoY60G53N
	 kIndRhB7hUVFFwVdooSWA1fFNmAMvChwA1rOsJ30ifY4QWnZaZ3Hmyiv8Y82fpiSmuhHr
	 t8QKplUjpYgN/p6147xf1WAtC5umdQ40VuDgHISb3e80Q4AniNyu3Rh4O+c5U4r0OCAhQ
	 /4ayHhs39ffwrRFv4ciI60gw6f0J9mBqitXrMPPSXPCgI+V3R78TyZsF8d9LI/ULXiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FN4prSUd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1920606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FN4prSUd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87E7B1F0092B;
	Thu, 10 Dec 2026 16:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920454;
	bh=OO7ZRoOOOP6YIdCcSZQ6N10X4R6fqAE4taFCDl0t4SY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FN4prSUdnWfw9TOdg6S0C4oamoAquVy2UCHSfQynFnpTENI1JtZhz6YYGpvEx1qJa
	 H+nIq6zQfRFhFjp27fSmlgxZupeiAsfnFXevaSu83XGw4AOh5SH4tudOSfbFf72W/g
	 dXgoDAzXJLoia+MXWJa6VJKoTZFhUNI3FWB24fVMpyCigSBLQ7w0bImjZlubVWhgV4
	 r2NyD1Pcw2x8q/3k5BWd3V8l9ECGgaSHP+XtPP5boaWhhP+U8lxHFzWSOGMvsgOqIE
	 mxgzjgJjQbZPNnzn7Tb70WQuWXOHl4br0IoTUd+aYWtcuzLsYoi8Hyfbt/S+XQO5pN
	 87Yb8ACgyFb1w==
Message-ID: <sashiko-outbox-261612@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] media: i2c: vc-mipi: add Vision Components MIPI
 Module Controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Leitner" <richard.leitner@linux.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261210-vc-mipi-ctrl-v2-3-3c9b6ee2c497@linux.dev>
References: <20261210-vc-mipi-ctrl-v2-0-3c9b6ee2c497@linux.dev>
 <20261210-vc-mipi-ctrl-v2-3-3c9b6ee2c497@linux.dev>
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
Date: Thu, 10 Dec 2026 16:34:14 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] media: vc-mipi: vc_mipi_i2c_tunnel_functionality() hardcodes
  I2C_FUNC_I2C
- [Medium] media: vc-mipi: vc_mipi_i2c_tunnel_add() drops parent adapter
  quirks
- [Medium] media: vc-mipi: vc_mipi_identify() ROM read breaks on chunked
  I2C reads
- [Medium] media: vc-mipi: vc_mipi_regulator_disable() clears enabled
  state on error
- [Medium] media: vc-mipi: vc_mipi_regulator_enable() skips reset
  rollback on error
- [Medium] media: i2c: vc-mipi: missing rollback on
  vc_mipi_regulator_enable() errors
- [Medium] media: i2c: vc-mipi: tunnel forwards arbitrary addrs and
  skips parent checks
- [Low] media: i2c: vc-mipi: open-coded i2c_lock_bus() duplicates
  i2c_transfer()
--

commit 30e333032b3db5e986961fd73442b585b7f5d410
Author: Richard Leitner <richard.leitner@linux.dev>

media: i2c: vc-mipi: add Vision Components MIPI Module Controller

This commit adds the vc-mipi driver for the Vision Components MIPI camera
module controller FPGA, providing a regulator for the sensor supply, a
fixed-rate clock provider, and a tunneled I2C adapter for the downstream
sensor.

> diff --git a/drivers/media/i2c/vc-mipi.c b/drivers/media/i2c/vc-mipi.c
> new file mode 100644
> index 0000000000000..4e4456564abbd
> --- /dev/null
> +++ b/drivers/media/i2c/vc-mipi.c
> @@ -0,0 +1,444 @@

[ ... ]

> +	/* Get the FPGA out of its reset and give it some time to get up */
> +	ret =3D regmap_write(ctrl->regmap, VC_MIPI_REG_RESET, 0);
> +	if (ret < 0)
> +		return ret;
> +	msleep(500);
> +
> +	ret =3D regmap_read(ctrl->regmap, VC_MIPI_REG_STATUS, &val);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (val !=3D VC_MIPI_REG_STATUS_ON) {
> +		dev_err(dev, "Sensor failed to initialize (0x%02x)\n", val);
> +		return -EIO;
> +	}

[Severity: Medium]
If reading VC_MIPI_REG_STATUS fails or reports a status other than
VC_MIPI_REG_STATUS_ON, should this re-assert VC_MIPI_REG_RESET_POWER_DOWN
and VC_MIPI_REG_RESET_RESET before returning?

When ops->enable() fails, _regulator_enable() only disables the parent vcc
supply.  If vcc is shared with another consumer or is always-on, the FPGA
stays powered out of reset while ctrl->enabled remains false and the
regulator core treats it as disabled.

> +	ret =3D regmap_write(ctrl->regmap, VC_MIPI_REG_IO,
> +			   (VC_MIPI_REG_IO_DEFAULT | VC_MIPI_REG_IO_FLASH_ENABLE));
> +	if (ret < 0) {
> +		dev_err(dev, "Failed to enable flash: %d\n", ret);
> +		return ret;
> +	}
> +
> +	ret =3D regmap_write(ctrl->regmap, VC_MIPI_REG_EXTTRIG,
> +			   VC_MIPI_REG_EXTTRIG_DISABLE);
> +	if (ret < 0) {
> +		dev_err(dev, "Failed to disable external trigger: %d\n",
> +			ret);
> +		return ret;
> +	}

[Severity: Medium]
Similarly, if writing VC_MIPI_REG_IO or VC_MIPI_REG_EXTTRIG fails, should
this roll back VC_MIPI_REG_IO to VC_MIPI_REG_IO_DEFAULT and re-assert
VC_MIPI_REG_RESET?

Leaving VC_MIPI_REG_IO_FLASH_ENABLE set and the FPGA out of reset on an
always-on or shared vcc rail leaves the hardware partially configured even
though the regulator core will not call vc_mipi_regulator_disable().

[ ... ]

> +static int vc_mipi_regulator_disable(struct regulator_dev *rdev)
> +{
> +	struct device *dev =3D &rdev->dev;
> +	struct vc_mipi_ctrl *ctrl =3D rdev_get_drvdata(rdev);
> +	int ret;
> +
> +	ret =3D regmap_write(ctrl->regmap, VC_MIPI_REG_IO,
> +			   VC_MIPI_REG_IO_DEFAULT);
> +	if (ret < 0) {
> +		dev_err(dev, "Failed to disable flash: %d\n", ret);
> +		goto out;
> +	}
> +
> +	ret =3D regmap_write(ctrl->regmap, VC_MIPI_REG_RESET,
> +			   VC_MIPI_REG_RESET_POWER_DOWN |
> +			   VC_MIPI_REG_RESET_RESET);
> +
> +out:
> +	ctrl->enabled =3D false;
> +
> +	return ret;
> +}

[Severity: Medium]
Should ctrl->enabled stay true when regmap_write() fails here?

When ops->disable() returns a negative error, _regulator_disable() aborts
the disable and keeps rdev->use_count and the parent vcc supply enabled.
Clearing ctrl->enabled unconditionally makes vc_mipi_regulator_is_enabled()
report disabled while the regulator core and hardware are still enabled,
and jumping to out on the VC_MIPI_REG_IO failure also skips asserting
VC_MIPI_REG_RESET.

[ ... ]

> +static int vc_mipi_i2c_tunnel_xfer(struct i2c_adapter *i2c_adapter, stru=
ct i2c_msg *msgs, int num)
> +{
> +	struct i2c_client *i2c =3D i2c_get_adapdata(i2c_adapter);
> +	struct i2c_adapter *parent =3D i2c->adapter;
> +	int ret;
> +
> +	i2c_lock_bus(parent, I2C_LOCK_SEGMENT);
> +	ret =3D __i2c_transfer(i2c->adapter, msgs, num);
> +	i2c_unlock_bus(parent, I2C_LOCK_SEGMENT);

[Severity: Low]
Can this call i2c_transfer(parent, msgs, num) instead of open-coding the
lock, __i2c_transfer(), and unlock sequence?

Using i2c_transfer() avoids duplicating the core helper and goes through
__i2c_lock_bus_helper(), which uses non-blocking i2c_trylock_bus() instead
of sleeping i2c_lock_bus() if a transfer ever runs in atomic mode.

[ ... ]

> +static u32 vc_mipi_i2c_tunnel_functionality(struct i2c_adapter *i2c_adap=
ter)
> +{
> +	return I2C_FUNC_I2C;
> +}

[Severity: High]
Does hardcoding I2C_FUNC_I2C break downstream sensor drivers that check for
SMBus emulation flags via i2c_check_functionality()?

Because smbus_xfer is NULL, the I2C core emulates SMBus operations over
xfer, yet drivers such as imx296_probe() require I2C_FUNC_SMBUS_BYTE_DATA
and fail probe with -EIO when only I2C_FUNC_I2C is advertised.  With
max_read_len set to 1, single-byte read and write SMBus emulation flags can
be advertised while excluding multi-byte SMBus reads.

Returning I2C_FUNC_I2C without consulting the parent adapter also falsely
advertises raw I2C on SMBus-only parents (where __i2c_transfer() fails with
-EOPNOTSUPP), and strips parent flags like I2C_FUNC_NOSTART so every
cci_write() or regmap_bulk_write() falls back to kzalloc(), memcpy(), and
kfree() in _regmap_raw_write_impl().

[ ... ]

> +	i2c_adapter->owner       =3D THIS_MODULE;
> +	i2c_adapter->algo        =3D &vc_mipi_i2c_tunnel_algorithm;
> +	i2c_adapter->quirks      =3D &vc_mipi_i2c_tunnel_quirks;

[Severity: Medium]
Should i2c_adapter->quirks inherit and merge parent->quirks instead of
replacing them with a static table that only sets max_read_len =3D 1?

Downstream regmap and V4L2 CCI drivers inspect only their immediate
adapter's quirks in regmap_get_i2c_bus() to split writes.  When the parent
host controller sets max_write_len (such as i2c-qcom-cci with
max_write_len =3D 10), hiding that limit causes regmap to send unsplit writ=
es
that __i2c_transfer() on the parent then rejects with -EOPNOTSUPP.

> +	i2c_adapter->dev.parent  =3D dev;
> +	i2c_adapter->dev.of_node =3D n;

[Severity: Medium]
Does setting dev.parent to the i2c_client device bypass parent-bus
busy-address checks while vc_mipi_i2c_tunnel_xfer() forwards arbitrary
addresses to the parent bus?

i2c_parent_is_i2c_adapter() checks whether dev.parent->type is
&i2c_adapter_type, so it returns NULL here and both i2cdev_check_addr() and
i2c_check_addr_busy() skip checking the parent bus.  Because
vc_mipi_i2c_tunnel_xfer() also does not restrict msgs[i].addr to the
tunneled sensor address, clients on the tunnel can send transactions to
kernel-driver-owned devices on the parent host bus.

[ ... ]

> +	ret =3D regmap_raw_read(ctrl->regmap, VC_MIPI_REG_ROM, &rom, sizeof(rom=
));
> +	if (ret < 0) {
> +		dev_err(ctrl->dev, "Failed to read ROM: %d\n", ret);
> +		return ret;
> +	}
> +
> +	if (memcmp(&rom.magic, "mipi-module", sizeof(rom.magic))) {

[Severity: Medium]
Does reading the 75-byte ROM with a single regmap_raw_read() break when the
parent I2C adapter enforces a smaller max_read_len?

When map->max_raw_read is smaller than sizeof(rom) (for example
max_read_len =3D 12 on i2c-qcom-cci), regmap_raw_read() splits the transfer
into multiple bus reads and advances the register address by chunk_regs
each time.  Each chunk re-triggers the duplicate-first-byte firmware bug,
skipping a byte at every chunk boundary and causing the magic check to fail
with -EINVAL (or corrupting later ROM fields when max_read_len >=3D 13).
Setting .use_single_read =3D true in vc_mipi_regmap_config or reading
byte-by-byte without the dummy byte would avoid the auto-increment bug.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-vc-mipi-ct=
rl-v2-0-3c9b6ee2c497@linux.dev?part=3D3
