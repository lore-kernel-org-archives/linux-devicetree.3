Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510966;
	b=FY3AQACpyFEVMvrrAGNjxksAdej5TOxzHnJ6sl0+sZFPCa9yBTcB+F5cW88MOGLw6EsJ
	 L83FOWSAPy2YYuyR1hLj1A9FwDUlFWuS94AxBsu3OacWGQZEMtGG5mU7d6h0dyYD2NPXY
	 luHRHMN7a8aE42cDClEMyEZfetIk+dA75suxEu89bfCUoUq1hXcqFSXicmcnQFLHcVwSD
	 5jXj+pH4t/DqOq1Jef8cRt4YsWXqzasNnzUG6CpYoSQyS1PAls5XKw4y2FxB5A8ixwtpe
	 XufmKiJ2IL5vTS2ulGRVMCrcZaEAqN7bVOXniqzhGhTom5PG01eAairDGYty8hBnvIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510966;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J4CjYLqMJunekmyQnsI+MA0XwyZP1SXlpmmVmlHp62g=;
	b=yZSfoNrQHQza4KXmkcv/dqSfWQIF2DAUwAyk1wIyCf+7t9ZggczYyfrj/gNI4xQdlt1L
	 znr7c/gMii10OCu7CmLZrq8VZ7f0P/avV6FNCjxS9DZVcWTEfAQB0LfmEU9Ezan4I3n7V
	 3mFhV8imcIck3PijAp74FDLrd7DLMbrZYaQxn5uDoTjDQn8ZgDlNDPcrTRMBc2rxx/CYM
	 xTcIY5TtBgkk5vPxQjPopzbRWREJ8uRLJJkIxwhKH6Hxg6qUyw7v3pWwFiYyaSQYzHN94
	 g8z4qnr+WGQZC3dBkSbXIlUA3gC0e681wxL7BMy1/3SPdKHSB3ofYdMvYH9cNMx/piQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsaasgXu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9AF606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsaasgXu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 669991F01564;
	Thu, 17 Dec 2026 12:36:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510965;
	bh=J4CjYLqMJunekmyQnsI+MA0XwyZP1SXlpmmVmlHp62g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GsaasgXuE5ojCyR1sH4LtQWRT0MR/c5pulNmBMAph5XXoDNB57NVSw2iKGOS/s12X
	 Znw6ERr17Jag9tQpm1mL2QKADvvudb7IZypucLkMheD181gl6HWomaqa0lybVnC6DQ
	 G8LqoeuQ/VjPQn8LSKnOMLz/ezZ7mGTCuh6/PA9aFEdLbj96IvT/+Kw+S4mARQfu5v
	 Ru9LdHJgqkAGxObiKrxGLPObsCXA58iRzN5mrfVaURyAuKQQd43xkXrZqmGPlOwmfF
	 NLJt+qIi8ncRpxkH39QOHq9xROInYAPEZEGX6VMuq26xE+wL1BcIORN0bnzf7OjpSq
	 tzhG454OKDsow==
Message-ID: <sashiko-outbox-275237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] media: i2c: vc-mipi: add Vision Components MIPI
 Module Controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Leitner" <richard.leitner@linux.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217-vc-mipi-ctrl-v3-3-f3ae3b8cf5ff@linux.dev>
References: <20261217-vc-mipi-ctrl-v3-0-f3ae3b8cf5ff@linux.dev>
 <20261217-vc-mipi-ctrl-v3-3-f3ae3b8cf5ff@linux.dev>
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
Date: Thu, 17 Dec 2026 12:36:04 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] media: vc-mipi: inherited I2C_AQ_COMB quirks bypass
  max_read_len =3D 1
- [Medium] media: vc-mipi: vc_mipi_identify() ROM read breaks on
  chunked/quirky adapters
- [Medium] media: vc-mipi: vc_mipi_regulator_disable() clears enabled
  state on error
- [Medium] media: vc-mipi: tunnel functionality advertises unsupported
  10-bit/SMBus ops
- [Medium] media: i2c: vc-mipi: probe leaves hardware state out of sync
  on always-on vcc
- [Low] media: i2c: vc-mipi: parent bus busy checks skipped without
  CONFIG_I2C_MUX
- [Low] media: vc-mipi: vc_mipi_regulator_enable() logs wrong error on
  reset failure
- [Low] media: vc-mipi: probe lacks parent I2C_FUNC_I2C check for
  i2c-tunnel
- [Low] media: i2c: vc-mipi: broken tunnel lock_ops and open-coded
  i2c_transfer()
--

commit c7b173a0f2606cf90031e6e2b0837c032093a6d4
Author: Richard Leitner <richard.leitner@linux.dev>

media: i2c: vc-mipi: add Vision Components MIPI Module Controller

This patch adds a driver for the Vision Components MIPI camera module
controller, exposing its regulator, fixed input clock, and tunneled I2C
adapter for the downstream image sensor.

> diff --git a/drivers/media/i2c/Kconfig b/drivers/media/i2c/Kconfig
> index 11c30252540e9..a2798931f387a 100644
> --- a/drivers/media/i2c/Kconfig
> +++ b/drivers/media/i2c/Kconfig
> @@ -891,6 +891,20 @@ config VIDEO_T4KA3
>  	  To compile this driver as a module, choose M here: the
>  	  module will be called t4ka3.
> =20
> +config VIDEO_VC_MIPI
> +	tristate "Vision Components MIPI Module support"
> +	select REGMAP_I2C
> +	depends on OF && I2C && REGULATOR && COMMON_CLK

[Severity: Low]
Should VIDEO_VC_MIPI also depend on or select I2C_MUX?

vc_mipi_i2c_tunnel_add() parents ctrl->i2c_tunnel directly under
i2c->adapter->dev, but i2c_parent_is_i2c_adapter() unconditionally returns
NULL when CONFIG_I2C_MUX is disabled.  Without it, i2c_check_addr_busy() and
i2cdev_check_addr() skip checking the parent bus, so registering a sensor at
an address already owned on the parent bus will not fail with -EBUSY.

> diff --git a/drivers/media/i2c/vc-mipi.c b/drivers/media/i2c/vc-mipi.c
> new file mode 100644
> index 0000000000000..f1fcfd05543d4
> --- /dev/null
> +++ b/drivers/media/i2c/vc-mipi.c

[ ... ]

> +err_reg_enable_reset:
> +	if (vc_mipi_reset_power_down(ctrl))
> +		dev_err(dev, "Failed to reset on error during enable: %d\n",
> +			ret);
> +	return ret;
> +}

[Severity: Low]
Does this log the earlier enable failure in ret instead of the error
returned by vc_mipi_reset_power_down()?  Saving its return value in a
separate variable would report the actual reset failure while still
returning ret.

> +
> +
> +static int vc_mipi_regulator_disable(struct regulator_dev *rdev)
> +{
> +	struct vc_mipi_ctrl *ctrl =3D rdev_get_drvdata(rdev);
> +
> +	ctrl->enabled =3D false;
> +	return vc_mipi_reset_power_down(ctrl);
> +}

[Severity: Medium]
Should ctrl->enabled only be cleared after vc_mipi_reset_power_down()
succeeds?

If the regmap write fails, _regulator_disable() aborts the disable and keeps
both use_count and the parent vcc supply enabled, while
vc_mipi_regulator_is_enabled() already reports the regulator as disabled.

[ ... ]

> +static int vc_mipi_i2c_tunnel_xfer(struct i2c_adapter *i2c_adapter, stru=
ct i2c_msg *msgs, int num)
> +{
> +	struct i2c_client *i2c =3D i2c_get_adapdata(i2c_adapter);
> +	struct vc_mipi_ctrl *ctrl =3D i2c_get_clientdata(i2c);
> +	struct i2c_adapter *parent =3D i2c->adapter;
> +	int i, ret;
> +
> +	/*
> +	 * The FPGA only tunnels transactions addressed to the sensor; reject
> +	 * other addresses so they cannot reach unrelated devices on the parent
> +	 * bus.
> +	 */
> +	for (i =3D 0; i < num; i++) {
> +		if ((msgs[i].flags & I2C_M_TEN) ||
> +		    msgs[i].addr !=3D ctrl->sensor_addr)
> +			return -ENXIO;
> +	}
> +
> +	i2c_lock_bus(parent, I2C_LOCK_SEGMENT);
> +	ret =3D __i2c_transfer(i2c->adapter, msgs, num);
> +	i2c_unlock_bus(parent, I2C_LOCK_SEGMENT);

[Severity: Low]
Can this use i2c_transfer(parent, msgs, num) instead of open-coding the
parent lock and __i2c_transfer()?

Because vc_mipi_i2c_tunnel_algorithm has no master_xfer_atomic, an atomic
transfer falls back here and calls the sleeping i2c_lock_bus() instead of
__i2c_lock_bus_helper()'s trylock path.

Separately, vc_mipi_i2c_tunnel_add() leaves i2c_adapter->lock_ops NULL, so
the default lock_ops ignore I2C_LOCK_ROOT_ADAPTER and never lock parent.
Delegating lock_ops to parent would fix both.

[ ... ]

> +static u32 vc_mipi_i2c_tunnel_functionality(struct i2c_adapter *i2c_adap=
ter)
> +{
> +	struct i2c_client *i2c =3D i2c_get_adapdata(i2c_adapter);
> +	u32 func =3D i2c_get_functionality(i2c->adapter);
> +
> +	if (!(func & I2C_FUNC_I2C))
> +		return 0;
> +
> +	return func & ~(I2C_FUNC_SLAVE | I2C_FUNC_SMBUS_HOST_NOTIFY);
> +}

[Severity: Medium]
Does this advertise 10-bit addressing and multi-byte SMBus read capabilities
that the tunnel cannot support?

vc_mipi_i2c_tunnel_xfer() rejects I2C_M_TEN with -ENXIO, yet
I2C_FUNC_10BIT_ADDR is passed through from the parent.  With .smbus_xfer
unset, SMBus calls are emulated over vc_mipi_i2c_tunnel_xfer() under
max_read_len =3D 1.

As a result, i2c_smbus_read_i2c_block_data_or_emulated() attempts multi-byte
block or word reads that fail with -EOPNOTSUPP instead of falling back to
single-byte reads, and emulated SMBus block reads (I2C_M_RECV_LEN) bypass
max_read_len =3D 1 to issue multi-byte wire reads.

Masking out I2C_FUNC_10BIT_ADDR, I2C_FUNC_SMBUS_PEC, and the multi-byte
SMBus read/proc-call flags would keep the advertised capabilities accurate.

[ ... ]

> +	if (i2c->adapter->quirks)
> +		ctrl->i2c_tunnel_quirks =3D *i2c->adapter->quirks;
> +	ctrl->i2c_tunnel_quirks.max_read_len =3D 1;

[Severity: Medium]
Can combined reads bypass max_read_len =3D 1 when the parent adapter sets
I2C_AQ_COMB?

In i2c_check_for_quirks(), a 2-message transfer on an I2C_AQ_COMB adapter
checks max_comb_1st_msg_len and max_comb_2nd_msg_len and skips the
max_read_len check.  On parents like i2c-mt65xx (max_comb_2nd_msg_len =3D 3=
1),
multi-byte register reads reach the FPGA and hit the firmware bug.

Separately, reads with I2C_M_RECV_LEN pass with len =3D 1 even without
I2C_AQ_COMB.  Clamping max_comb_2nd_msg_len to 1 for I2C_AQ_COMB_READ_SECOND
and rejecting I2C_M_RD messages with len > 1 or I2C_M_RECV_LEN in
vc_mipi_i2c_tunnel_xfer() would enforce the limit in both cases.

[ ... ]

> +static int vc_mipi_identify(struct vc_mipi_ctrl *ctrl)
> +{
> +	struct vc_mipi_descriptor_rom rom;
> +	unsigned int addr;
> +	int ret;
> +
> +	ret =3D regmap_raw_read(ctrl->regmap, VC_MIPI_REG_ROM, &rom, sizeof(rom=
));
> +	if (ret < 0) {
> +		dev_err(ctrl->dev, "Failed to read ROM: %d\n", ret);
> +		return ret;
> +	}
> +
> +	if (memcmp(&rom.magic, "mipi-module", sizeof(rom.magic))) {

[Severity: Medium]
Does this 75-byte regmap_raw_read() break on host I2C adapters with read
length quirks?

When the parent adapter sets max_read_len < 75, regmap_raw_read() splits the
transfer into chunks and advances reg by the chunk size.  On Qualcomm CCI
(max_read_len =3D 12), the firmware's duplicated first byte drops ROM[11]
across the chunk boundary and fails the magic check with -EINVAL.

For 13 <=3D max_read_len < 75, later ROM fields are silently corrupted at e=
ach
chunk boundary, and on I2C_AQ_COMB adapters with max_comb_2nd_msg_len < 75
(such as i2c-mt65xx) the unchunked read fails with -EOPNOTSUPP.  Reading the
ROM byte-by-byte with regmap_read() would avoid all of these cases.

[ ... ]

> +	ctrl->regmap =3D devm_regmap_init_i2c(i2c, &vc_mipi_regmap_config);
> +	if (IS_ERR(ctrl->regmap)) {
> +		return dev_err_probe(dev, PTR_ERR(ctrl->regmap),
> +				     "Failed to init regmap\n");
> +	}

[Severity: Low]
Should vc_mipi_i2c_probe() check i2c_check_functionality(i2c->adapter,
I2C_FUNC_I2C) and return -EOPNOTSUPP early?

devm_regmap_init_i2c() can fall back to SMBus reg16 transport on SMBus-only
adapters, so probe can succeed and register a non-functional i2c-tunnel
whose functionality() returns 0 and whose transfers all fail with
-EOPNOTSUPP.

[ ... ]

> +	ret =3D vc_mipi_identify(ctrl);
> +	regulator_disable(ctrl->supply);
> +	if (ret < 0)
> +		return ret;

[Severity: Medium]
Can this leave the FPGA out of reset while ctrl->enabled is false when
vcc-supply is always-on or shared with another consumer?

If the module was already active before probe (such as after a warm reboot),
regulator_disable() does not remove power and regulator_disable_unused()
skips it because ctrl->enabled is false.  A later vc_mipi_regulator_enable()
then writes 0 to VC_MIPI_REG_RESET without ever asserting reset.

Calling vc_mipi_reset_power_down(ctrl) before regulator_disable(ctrl->suppl=
y)
would keep hardware state in sync with ctrl->enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-vc-mipi-ct=
rl-v3-0-f3ae3b8cf5ff@linux.dev?part=3D3
