Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798449372;
	b=Y0WizfumOkgtJlGlknH0eiDbzIBsjP1b9CIq9SZeUcCZv6+A2Njy+76ZElZdDiDwFonR
	 BD6ochaCvD5utv5Y8cxxoTatnAEpeXTE98bBiKTEO1ZsdfKvWiyfZHvWbnM806Mb5xAHu
	 bHo1r74pNlPBRDoAw3zT8KhuikzDwt/hB86C+lCqjiDypGU2QQcEubsulC4CalsTA39dB
	 LvK47VZ68xFHuDgB9iGPqBm7DCz6swOucGQTEpVogM0E59/obZCvQYPHYnF8ubveWp60X
	 DBNszOcXfgXeAcmFerRu579LNn2SPEXNWWbga+INIa4R6vPhiCGhfgeRR2lnXiVrDlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449372;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VbmXai4ss59CPkHr4en0qDC6Py6xzKG37GlCQ4y52cY=;
	b=uyhVNxd+nl3exbLjgoYkiwABF6sIXvM98U/eu09EARq+8Ow7mfXKGgAfDnwSCPQcBC8w
	 3X0EdwQzosR5XfolIcHYCH0XOzIKywpL0mip9CICIqUJmvOFNg3C8X6vjSJrF433ZunCa
	 RbcEMoHnvdqU5w9GF3qcRESyZB7mFuDYLXcWVvl8wWBbVoc2rquQmduQxacL49BTUPiNZ
	 l1i0LtLNVoCxVNl3NTLPvVYE6SpBclXyt7aBUnswVFBvwYFbbi8+2siXKp+hgcUjr32Kv
	 NV4+qtVVL9OCWQKWdbN9/rVYK5Gy93CryMGednBqXrmNUikbTjxnjXnVDkQlyjXNHhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpdkBOe8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7709606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpdkBOe8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D83D1F000D9;
	Mon, 28 Dec 2026 09:16:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798449372;
	bh=VbmXai4ss59CPkHr4en0qDC6Py6xzKG37GlCQ4y52cY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WpdkBOe8mCsXZAdqfmaGsxRuHGHFVF178DorxWQxL0W6eZVy3pXY4t549Saq2at6f
	 wYaNI6naqTTGxT36noFue0wEvNiVTh6RzJswvA9FkEqVNDBhg/20jzz8BTRGNPeYKb
	 t9SvnkHG/Ie1JMUPEFWSwNYr86DWGqRUIlG8R6JRYZ+OPghgNGgZ4ay0vHJ2uMzGP8
	 NZfJdhbnmDI2OiO+/iX8EgW0v+GwfM7QzZNtHWG7cmC2MxLe+hK7oPbUEUdeFRs5In
	 O9xVPPIgHGccveNmuNuIe8YFqx4pWXtilFv2OKj8AeQG0RIhqHsjE0rcmpyuoceIge
	 bWaNWdXWu7/GA==
Message-ID: <sashiko-outbox-290180@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] i2c: hi3516cv610: Add HiSilicon Hi3516CV610 I2C
 controller driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liu Yufei" <lyf98405@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-b4-hi3516cv610-i2c-v1-2-73099003ab35@gmail.com>
References: <20261228-b4-hi3516cv610-i2c-v1-0-73099003ab35@gmail.com>
 <20261228-b4-hi3516cv610-i2c-v1-2-73099003ab35@gmail.com>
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
Date: Mon, 28 Dec 2026 09:16:11 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] i2c: hi3516cv610: timeout IRQ disable races with ISR
  I2C_INTR_EN RMW
- [Medium] i2c: hi3516cv610: missing ALL_CMD_DONE IRQ enable for
  zero-length writes
- [Low] i2c: hi3516cv610: hardware transfer started before enabling
  interrupts
--

commit a78cb91a04468f34e7be90fe40e0a9808b069fac
Author: Liu Yufei <lyf98405@gmail.com>

i2c: hi3516cv610: Add HiSilicon Hi3516CV610 I2C controller driver

This commit adds a platform I2C controller driver for the HiSilicon
Hi3516CV610 SoC using its hardware timing command sequence engine and
64-byte TX/RX FIFOs.

> diff --git a/drivers/i2c/busses/i2c-hi3516cv610.c b/drivers/i2c/busses/i2=
c-hi3516cv610.c
> new file mode 100644
> index 0000000000000..b2a02a77899ba
> --- /dev/null
> +++ b/drivers/i2c/busses/i2c-hi3516cv610.c

[ ... ]

> +static void hi3516cv610_i2c_enable_irq(struct hi3516cv610_i2c_data *data)
> +{
> +	struct i2c_msg *msgs =3D data->msgs;
> +
> +	if (data->msg_num =3D=3D 1) {
> +		if (msgs[0].flags & I2C_M_RD)
> +			writel(I2C_INTR_EN_RX, data->base + I2C_INTR_EN);
> +		else
> +			writel(I2C_INTR_EN_TX, data->base + I2C_INTR_EN);
> +	}
> +	if (data->msg_num =3D=3D 2 &&
> +	    !(msgs[0].flags & I2C_M_RD) &&
> +	    (msgs[1].flags & I2C_M_RD)) {
> +		writel(I2C_INTR_EN_TX_RX, data->base + I2C_INTR_EN);
> +	}
> +}

[Severity: Medium]
Can a zero-length write time out because I2C_INTR_ALL_CMD_DONE is never
enabled?

hi3516cv610_i2c_func() advertises I2C_FUNC_SMBUS_EMUL (which includes
SMBus Quick writes with len =3D=3D 0) without setting I2C_AQ_NO_ZERO_LEN_WR=
ITE.
For such a transfer, hi3516cv610_i2c_append_write() emits no TX FIFO
commands, yet I2C_INTR_EN_TX and I2C_INTR_EN_TX_RX leave
I2C_INTR_ALL_CMD_DONE masked and rely on an I2C_INTR_TX_LT_WM interrupt in
hi3516cv610_i2c_isr() to unmask it.  If the controller only raises
I2C_INTR_TX_LT_WM during active TX FIFO use, the transfer hangs until the
2-second timeout; otherwise it takes an unnecessary TX interrupt.

When data->tx_len =3D=3D 0, hi3516cv610_i2c_enable_irq() could enable
I2C_INTR_ALL_CMD_DONE directly without I2C_INTR_TX_LT_WM.

> +
> +static int hi3516cv610_i2c_start_xfer(struct hi3516cv610_i2c_data *data)
> +{
> +	int ret;
> +
> +	hi3516cv610_i2c_disable_irq(data);
> +	writel(I2C_INTR_ALL, data->base + I2C_INTR_RAW);
> +
> +	hi3516cv610_i2c_setup_dev_addr(data);
> +	ret =3D hi3516cv610_i2c_build_timing_cmd(data);
> +	if (ret < 0)
> +		return ret;
> +
> +	writel(I2C_CTRL1_START, data->base + I2C_CTRL1);
> +
> +	hi3516cv610_i2c_enable_irq(data);
> +
> +	return 0;
> +}

[Severity: Low]
Is it safe to write I2C_CTRL1_START before unmasking interrupts in
hi3516cv610_i2c_enable_irq()?

hi3516cv610_i2c_start_xfer() runs in preemptible context with interrupts
masked and I2C_TX_FIFO empty.  If the thread is preempted between these two
lines, the controller runs on the bus without IRQ servicing, risking a TX
FIFO underrun, an RX FIFO overflow on reads larger than 64 bytes, or
prolonged SCL clock stretching.  Enabling interrupts before writing
I2C_CTRL1_START avoids running the transfer with interrupts masked.

[ ... ]

> +static int hi3516cv610_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg=
 *msgs,
> +				int num)
> +{
> +	struct hi3516cv610_i2c_data *data =3D i2c_get_adapdata(adap);
> +	int ret;
> +
> +	hi3516cv610_i2c_reset_xfer(data);
> +	reinit_completion(&data->cmd_complete);
> +	data->msg_num =3D num;
> +	data->msgs =3D msgs;
> +
> +	ret =3D hi3516cv610_i2c_start_xfer(data);
> +	if (ret < 0)
> +		goto out;
> +
> +	if (!wait_for_completion_timeout(&data->cmd_complete, adap->timeout)) {
> +		hi3516cv610_i2c_disable_irq(data);
> +		synchronize_irq(data->irq);
> +		hi3516cv610_i2c_clear_fifo(data);
> +		dev_err(data->dev, "bus transfer timeout\n");
> +		ret =3D -ETIMEDOUT;
> +		goto out;
> +	}

[Severity: Medium]
Can the timeout cleanup race with hi3516cv610_i2c_isr() re-enabling
I2C_INTR_EN?

hi3516cv610_i2c_isr() performs an unlocked read-modify-write on I2C_INTR_EN
when data->tx_len reaches 0, unconditionally setting I2C_INTR_ALL_CMD_DONE.
If that runs concurrently with hi3516cv610_i2c_disable_irq() on timeout,
I2C_INTR_EN is left non-zero when synchronize_irq() returns, and there is no
synchronize_irq() after hi3516cv610_i2c_clear_fifo():

CPU0                                 CPU1
hi3516cv610_i2c_xfer()               hi3516cv610_i2c_isr()
  wait_for_completion_timeout() =3D=3D 0   /* I2C_INTR_TX_LT_WM, tx_len =3D=
=3D 0 */
  hi3516cv610_i2c_disable_irq()
    writel(0, I2C_INTR_EN)
                                       en =3D readl(I2C_INTR_EN)
                                       en |=3D I2C_INTR_ALL_CMD_DONE
                                       writel(en, I2C_INTR_EN)
                                       return IRQ_HANDLED
  synchronize_irq(data->irq)
                                     hi3516cv610_i2c_isr()  /* second IRQ */
  hi3516cv610_i2c_clear_fifo()
  hi3516cv610_i2c_reset_xfer()
    data->rx_buf =3D NULL
                                       *data->rx_buf++ =3D ... <-- NULL der=
ef

Depending on timing, the second ISR can also write into a caller buffer
freed after -ETIMEDOUT returns (use-after-free) or underflow data->rx_len.
Protecting I2C_INTR_EN and transfer state with a spinlock, or wrapping the
timeout cleanup in disable_irq()/enable_irq(), would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b4-hi3516c=
v610-i2c-v1-0-73099003ab35@gmail.com?part=3D2
