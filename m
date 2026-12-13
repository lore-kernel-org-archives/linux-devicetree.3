Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151803;
	b=WDYGTvinauWYVP2w05436YonFFSIKdZQyf9U/hT4RqRcxrh+XJPZWIfwTVle8OQzbOVs
	 UO68fau2H0nq8ZeaeiyLC60+T5e9P3WjLIgBYoSKFkWdVo6Dst9SHclXrQ80T9YxW4jgH
	 wRfanQzdentI3KQMgquELBQPd+uMd6xTQtliGJvK8eulpEaqPAv0gVbcojUCj2p5Rzizd
	 cw7FnUfW7dKJ9JkG4G1vQg/KvaAB76e472Zcma1ZQPcJLMQ3FirGUL1EqAiJqBrOOiAuR
	 Zf3rLYlxTp7/K0Hj2nxT3mjPamBNUB1Hm4Poz9wD3iYaUeFHBXQELhNSInq37jI/60g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151803;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wt6t2uehvbhXsc2A3EkfcnSQTuBIfq+eDpI4CAfBrPU=;
	b=sacFZwMPw6Z04uO+T3Ykrqfr6duRAX2GTY9MSwDd47O06Dz/RJwC2SPWBgeM2r6yumoB
	 5KC/sz36a1JVg6UTeEX3alNb2n2gNzB5tfrFJxVZHuS0Tw3QTZ0tw/o+MwCADn64rhvVX
	 ZmraxmGVXKzqWijrwyd9mhx5nfo7b/Piyy3IIze/I/o8tGQQvLk7weEQKRLtblHjvg4X8
	 bwpNY5Fr6zJWJuIwM+06ID9KX0nYKD2Vv81nq17gYgPycYVXjtuXETifk+Erocxwj81Fs
	 eQL2jo67wNpnGBtYT7UeLbSSaKhxTHMC9jo3fH9KnAsR3NUNeHN8JFSYTInoCZ9j3Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avGXrVuH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A032606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 08:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avGXrVuH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C283E1F00936;
	Sun, 13 Dec 2026 08:50:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151803;
	bh=Wt6t2uehvbhXsc2A3EkfcnSQTuBIfq+eDpI4CAfBrPU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=avGXrVuHrGuv3780Hx74EWrBcTFO58K4OhEq4HKSMM1skg7WGbJ5hp45myMgAyTFC
	 8hueh/umgsUqirtewAJlwLLVTxvQqSoa7j8vM0IuZnHCCjivk8lYEPSBLE0wCNEk6E
	 yW0yfZOXjIhqJvSbAQvT0WeM+iFnQViEOO5FxowA2nsG2/Bvbr2Ckqi9yrLsgvX/61
	 3ZfK7Ch89GUrAwoYncQ62FyLUE6BFDi88pG/SXIK32l6ssODz8A5fxMS5C590Afqjt
	 +8ED6YJ0Zgmohm3DzhaQE2mHW3/i2xVNOWIwrU6q45TgJQBIvNlViS/ic0bWmkCuSm
	 1CM5IWQ2mnuSA==
Message-ID: <sashiko-outbox-266481@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] i2c: mt65xx: Add MT6983 SCP I2C controller support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-i2c-v1-2-2fb1592c46cc@yahoo.com>
References: <20261213-aries-i2c-v1-0-2fb1592c46cc@yahoo.com>
 <20261213-aries-i2c-v1-2-2fb1592c46cc@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:50:02 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] i2c: mt65xx: omit I2C_CONTROL_RS for HS single transfers on
  SCP channel
- [Medium] i2c: mt65xx: missing IRQ sync in mtk_i2c_scp_transfer() after
  wait
- [Medium] i2c: mt65xx: mtk_i2c_probe() requires dma clock for DMA-less
  scp_channel
- [Low] i2c: mt65xx: sub-10 us sleeping poll in mtk_i2c_scp_transfer()
--

commit 31d862023249096dcd90c6dda3d16c9cb86af13b
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

i2c: mt65xx: Add MT6983 SCP I2C controller support

This patch adds support for the MT6983 SCP I2C controller channel, which
uses the v3 register layout at offset 0x200 and transfers data through a
16-byte FIFO without a DMA engine.

> diff --git a/drivers/i2c/busses/i2c-mt65xx.c b/drivers/i2c/busses/i2c-mt6=
5xx.c
> index 45d0d7156d6e9..2556cd32b3d14 100644
> --- a/drivers/i2c/busses/i2c-mt65xx.c
> +++ b/drivers/i2c/busses/i2c-mt65xx.c

[ ... ]

> @@ -993,6 +1032,80 @@ static void i2c_dump_register(struct mtk_i2c *i2c)
>  		readl(i2c->pdmabase + OFFSET_RX_4G_MODE));
>  }
> =20
> +static int mtk_i2c_scp_transfer(struct mtk_i2c *i2c, struct i2c_msg *msg=
s)
> +{
> +	const u16 mask =3D I2C_HS_NACKERR | I2C_ACKERR |
> +			 I2C_ARB_LOST | I2C_TRANSAC_COMP;
> +	struct i2c_msg *rx =3D NULL;
> +	void __iomem *channel =3D i2c->base + I2C_SCP_CHANNEL_OFFSET;
> +	u16 control =3D I2C_CONTROL_ACKERR_DET_EN | I2C_CONTROL_CLK_EXT_EN;
> +	u16 transactions =3D 1;
> +	u16 value, start;
> +	int byte, ret;
> +
> +	if (i2c->op =3D=3D I2C_MASTER_RD) {
> +		rx =3D msgs;
> +	} else if (i2c->op =3D=3D I2C_MASTER_WRRD) {
> +		rx =3D msgs + 1;
> +		control |=3D I2C_CONTROL_DIR_CHANGE | I2C_CONTROL_RS;
> +		transactions =3D I2C_WRRD_TRANAC_VALUE;
> +		mtk_i2c_writew(i2c, rx->len, OFFSET_TRANSFER_LEN_AUX);
> +	}

[Severity: Medium]
Does single-message High-Speed mode need I2C_CONTROL_RS set in control?

When clock-frequency exceeds I2C_MAX_FAST_MODE_PLUS_FREQ, mtk_i2c_set_speed=
()
and mtk_i2c_init_hw() enable High-Speed mode in OFFSET_HS.  Unlike
mtk_i2c_do_transfer(), which sets I2C_CONTROL_RS whenever i2c->speed_hz >
I2C_MAX_FAST_MODE_PLUS_FREQ, mtk_i2c_scp_transfer() only sets it for
I2C_MASTER_WRRD, so single-message reads and writes emit a STOP instead of a
repeated START after the High-Speed master code.

[ ... ]

> +	if (rx !=3D msgs) {
> +		for (byte =3D 0; byte < msgs->len; byte++)
> +			writeb(msgs->buf[byte], channel + i2c->dev_comp->regs[OFFSET_DATA_POR=
T]);
> +		ret =3D readw_poll_timeout(channel + i2c->dev_comp->regs[OFFSET_FIFO_S=
TAT],
> +					 value, (value & I2C_SCP_FIFO_LEVEL) =3D=3D msgs->len,
> +					 1, 40);

[Severity: Low]
Should this poll use readw_poll_timeout_atomic() or pass sleep_us =3D 0 ins=
tead
of 1?

With sleep_us =3D 1, readw_poll_timeout() calls usleep_range(1, 1) whenever=
 the
first read does not match, arming a zero-slack hrtimer and scheduling out f=
or
a 40 us FIFO poll, which can burn the whole timeout budget on one wakeup.
mtk_i2c_do_transfer() passes sleep_us =3D 0 for its 100 us poll.

[ ... ]

> +	mtk_i2c_writew(i2c, mask, OFFSET_INTR_MASK);
> +	mtk_i2c_writew(i2c, I2C_TRANSAC_START, OFFSET_START);
> +	ret =3D wait_for_completion_timeout(&i2c->msg_complete, i2c->adap.timeo=
ut);
> +	mtk_i2c_writew(i2c, 0, OFFSET_INTR_MASK);
> +
> +	if (!ret) {
> +		start =3D mtk_i2c_readw(i2c, OFFSET_START);
> +		writew(I2C_FSM_RST | I2C_SOFT_RST,
> +		       i2c->base + i2c->dev_comp->regs[OFFSET_SOFTRESET]);
> +		mtk_i2c_init_hw(i2c);
> +		if (start & I2C_RESUME_ARBIT)
> +			writew(I2C_RESUME_ARBIT, i2c->base + i2c->dev_comp->regs[OFFSET_START=
]);
> +		dev_dbg(i2c->dev, "SCP I2C address %#x timed out\n", msgs->addr);
> +		return -ETIMEDOUT;
> +	}
> +
> +	if (i2c->irq_stat & I2C_ARB_LOST)
> +		return -EAGAIN;

[Severity: Medium]
Can an in-flight mtk_i2c_irq() race with controller reset or clock gating
after wait_for_completion_timeout() returns?

CPU0                              CPU1
mtk_i2c_scp_transfer()
  wait_for_completion_timeout()
    (times out)
                                  mtk_i2c_irq()  <hardirq>
  mtk_i2c_writew(..., 0,
                 OFFSET_INTR_MASK)
  mtk_i2c_init_hw()
  return -ETIMEDOUT
mtk_i2c_transfer()
  clk_bulk_disable()
                                    mtk_i2c_readw(..., OFFSET_INTR_STAT)
                                      <-- unclocked MMIO access

Masking OFFSET_INTR_MASK stops new interrupts, but does not wait for a
handler already running on another CPU.  On a timeout or after I2C_ARB_LOST
wakes the waiter, a concurrent mtk_i2c_irq() can touch OFFSET_INTR_STAT aft=
er
clk_bulk_disable() gates the clocks (risking a bus hang or SError), or
mutate i2c->irq_stat and call complete(&i2c->msg_complete) during the next
transfer or immediate retry.

Storing the IRQ number in struct mtk_i2c and calling synchronize_irq() after
masking OFFSET_INTR_MASK (or serializing irq_stat and masking with a
spinlock) would close this race.

[ ... ]

> @@ -1396,9 +1512,12 @@ static int mtk_i2c_probe(struct platform_device *p=
dev)
>  	if (IS_ERR(i2c->base))
>  		return PTR_ERR(i2c->base);
> =20
> -	i2c->pdmabase =3D devm_platform_get_and_ioremap_resource(pdev, 1, NULL);
> -	if (IS_ERR(i2c->pdmabase))
> -		return PTR_ERR(i2c->pdmabase);
> +	i2c->dev_comp =3D of_device_get_match_data(&pdev->dev);
> +	if (!i2c->dev_comp->scp_channel) {
> +		i2c->pdmabase =3D devm_platform_get_and_ioremap_resource(pdev, 1, NULL=
);
> +		if (IS_ERR(i2c->pdmabase))
> +			return PTR_ERR(i2c->pdmabase);
> +	}

[Severity: Medium]
Should mtk_i2c_probe() also skip requesting the "dma" clock when scp_channel
is true?

Further down in mtk_i2c_probe(), devm_clk_get(&pdev->dev, "dma") is still
called unconditionally even though MT6983 SCP I2C has no DMA engine.  A DT
node that omits a non-existent "dma" clock will fail probe with -ENOENT, or
have to provide a bogus clock that gets toggled on every transfer.

Since clk_bulk_*() tolerates NULL entries (as already used for "arb" and
"pmic"), skipping the "dma" clock lookup when scp_channel is true (alongside
relaxing clocks in the DT binding) would avoid requiring a dummy clock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-i2c-=
v1-0-2fb1592c46cc@yahoo.com?part=3D2
