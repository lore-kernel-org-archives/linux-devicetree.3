Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956969;
	b=3El5IvVnJISWhw6THWMp8eIeyK4UBZZjUCAf3n4ZJxkvYO7uccoicW0s2Vlc9IBCdLV1
	 I3IUGpM85YXdDhwu/H/jdNMUaYPFylvSHRcGqZd5IBibLzmGuWFhzLwP4oJPcqdNWRfQ1
	 hqXFhve3Y4+RCitRWSQ3TXqMC4QI5OfGK5Ma1+fmSmPL3mN/whPMuke5E0tEDAmrIbTbw
	 Uc/TjInqh2FuUo01YFUKN2UY2NQr3vcI+xDlHjIu7tt5pouDYxOmu45wl9+9ecoGOfj4C
	 UuuCHjMZ638J5EOwPL+tldxe6B982Pw3s9M0Wj+1y3nwsh5rIxi/j65HEytYE04I49g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956969;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yKyZdXH6CC/g8hPfpCwqxxT6ZUJ4heAfbrR3OvQrLJU=;
	b=eMePxOJJR8rAK4eRHwL6FChC5mbs2GI19QHNcTYqwePSWnsjmKQBr0xOJpK2PdYhqaUF
	 piP9SEeTXP7wzrTdat0KDtYXMHQzB9C1e1ltHiMi8gJwKb7ieRhPC55OmC2/viT3OSLSg
	 FGShqWfIXQyF0k+gw9HrohLfg/N1eP6B/wYF4G7bW+F04MFlhRORUhD5Fv1z8oneump3P
	 y69srJmWbxl8ifWEH0XLcS7fXLZSMw8gZojv10m3EE3rjS9yplYJrRDVL2Fsk6o03fK1a
	 Y79BdKpS1lI/ArbWoNZWTL6aUBLkcw5RXz0xTQpNQvhLD1WH3nnO1Sc5dnqZvGuzEaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXr24E2F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F487606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXr24E2F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61A371F0092B;
	Fri, 11 Dec 2026 02:42:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796956968;
	bh=yKyZdXH6CC/g8hPfpCwqxxT6ZUJ4heAfbrR3OvQrLJU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mXr24E2F8NES35x/09U1fDTv7XrU/BGqrEQ5oId/kABDDNFJ+v3e8tV1Jb1AX9chc
	 aWD7CFoNZVpNtTya1vIiRtCPOE+cjWHz767mB0L14Xb01Ad1QpNpHpCG7cjTobZ2gl
	 No7fVzTTomG1oQVASqyuzLg5s3M7SiSnAn9QFxOU8e5M4L+J6WkFqDtKXkMEpUvXkM
	 jpQJlEJhx5TjXP8jE8hSLqeMszbTtMjDFWLpIQxWUa3I/uk7a4otfT491RE7o32gTI
	 cqVzdxdNcDj0GDMWOYMSQZPJ9KNLt9ynFJgcwFt1iHk5w0EoAdgMLYkySImVpkmjlD
	 JE8sBNadoMQbw==
Message-ID: <sashiko-outbox-262395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] nvmem: aspeed: Add read-only AST2600 OTP support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasanth Kumar Padarthi" <prasanth.padarthi10@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211022228.124778-3-prasanth.padarthi10@gmail.com>
References: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
 <20261211022228.124778-3-prasanth.padarthi10@gmail.com>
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
Date: Fri, 11 Dec 2026 02:42:47 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] nvmem: aspeed-otp: unflushed MMIO write before udelay() after
  OTP command
- [Low] nvmem: aspeed: mixing guard(mutex) and goto out_lock in
  aspeed_otp_init()
- [Low] nvmem: aspeed: sleep_us=3D1 in readl_poll_timeout() causes
  usleep_range(1, 1)
- [Low] nvmem: aspeed-otp: mixing guard(mutex) and goto in
  aspeed_otp_init()
--

commit 2fc86b6be9d52ae656450e39dd8d9b0ea03127cb
Author: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>

nvmem: aspeed: Add read-only AST2600 OTP support

This commit adds a read-only NVMEM driver for the ASPEED AST2600 OTP data
region, initializing the OTP macro into read mode and registering the
configured secure prefix as a zero-filled NVMEM keepout.

Link: https://github.com/AspeedTech-BMC/linux/blob/769f62b7baa84d6998723b0e=
a60280e380183553/drivers/soc/aspeed/ast2600-otp.c
Link: https://lore.kernel.org/linux-aspeed/KL1PR0601MB3986A356BD06F98D0FF9A=
D5E80792@KL1PR0601MB3986.apcprd06.prod.outlook.com/

> diff --git a/drivers/nvmem/nvmem-aspeed-otp.c b/drivers/nvmem/nvmem-aspee=
d-otp.c
> new file mode 100644
> index 0000000000000..64acb8af6fc1e
> --- /dev/null
> +++ b/drivers/nvmem/nvmem-aspeed-otp.c

[ ... ]

> +static int aspeed_otp_wait_complete(struct aspeed_otp *priv,
> +				    bool command_issued)
> +	__must_hold(&priv->lock)
> +{
> +	u32 status;
> +	int ret;
> +
> +	/* ASPEED requires at least 1 us after issuing a command. */
> +	if (command_issued)
> +		udelay(1);

[Severity: Medium]
Can the posted write to AST2600_OTP_CMD still be buffered while udelay(1)
runs?

On ARMv7, devm_platform_ioremap_resource() maps device memory with posted
writes and writel() does not flush them before udelay().  If the command
write from aspeed_otp_read_pair() or aspeed_otp_init_read_mode() is
delayed in the store buffer or bus bridge until readl_poll_timeout() reads
AST2600_OTP_STATUS, the poll can observe a stale AST2600_OTP_STATUS_DONE
bit and return stale data from AST2600_OTP_COMPARE_1/2.

Issuing a dummy readl() from the controller (such as AST2600_OTP_STATUS)
before udelay(1) ensures the command write has reached the peripheral
before the 1 us delay starts, per Documentation/memory-barriers.txt.

> +
> +	ret =3D readl_poll_timeout(priv->base + AST2600_OTP_STATUS, status,
> +				 (status & AST2600_OTP_STATUS_DONE) =3D=3D
> +				 AST2600_OTP_STATUS_DONE,
> +				 1, AST2600_OTP_TIMEOUT_US);

[Severity: Low]
Does passing sleep_us =3D 1 to readl_poll_timeout() cause zero-slack
usleep_range(1, 1) calls whenever the first status read does not see
AST2600_OTP_STATUS_DONE?

poll_timeout_us() sleeps with usleep_range((__sleep_us >> 2) + 1,
__sleep_us), which evaluates to usleep_range(1, 1) and arms exact 1 us
hrtimers with no coalescing slack for up to 100 ms on a slow or stalled
command.

Because readl_poll_timeout() polls once before sleeping, raising sleep_us
to 10-20 us preserves the sub-microsecond fast path while giving the timer
subsystem proper slack on retries.

[ ... ]

> +static int aspeed_otp_init(struct aspeed_otp *priv)
> +{
> +	u32 secure_units, extra_read;
> +	u32 data[2];
> +	int ret;
> +
> +	guard(mutex)(&priv->lock);
> +
> +	if (priv->failed)
> +		return -EIO;
> +
> +	ret =3D aspeed_otp_unlock(priv);
> +	if (ret)
> +		goto out_lock;
> +
> +	ret =3D aspeed_otp_init_read_mode(priv);
> +	if (ret)
> +		goto out_lock;
> +
> +	ret =3D aspeed_otp_read_pair(priv, AST2600_OTP_CONF0_ADDR, data);
> +	if (ret)
> +		goto out_lock;
> +
> +	/* Snapshot firmware's read restrictions before registering NVMEM. */
> +	extra_read =3D readl(priv->base + AST2600_OTP_EXTRA_READ_PROTECT);
> +	secure_units =3D max_t(u32, FIELD_GET(AST2600_OTP_CONF0_SEC_SIZE, data[=
0]),
> +			     FIELD_GET(AST2600_OTP_EXTRA_READ_RANGE, extra_read));
> +	priv->secure_keepout.end =3D secure_units * AST2600_OTP_SEC_SIZE_UNIT;
> +
> +out_lock:
> +	aspeed_otp_lock(priv);
> +
> +	return ret;
> +}

[Severity: Low]
As reported by Tan Siewert on v2 [1], should aspeed_otp_init() avoid
mixing guard(mutex) with goto out_lock?

Per include/linux/cleanup.h, scope-based cleanup helpers and goto error
handling should not be mixed in the same function.  Moving the unlocked
sequence into a helper (matching aspeed_otp_read() and
aspeed_otp_read_data()), or using explicit mutex_lock()/mutex_unlock(),
would keep the function to one style.

[1] https://lore.kernel.org/r/f70eee05-1d17-4060-b1ee-f4845b74e3e6@9element=
s.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211022228.1247=
78-1-prasanth.padarthi10@gmail.com?part=3D2
