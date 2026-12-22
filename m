Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959790;
	b=RL2t22iFhaD96PY3RVBi3+yJqRlIHILUUPLm12SlLTOgv0DcSeMlgrNlZrYaY/8XSdwc
	 dZ/+6OcbO5coJAxEioF0TOXOYBYO6XCVgOKY4cfQO4OmSnL25xukoW2xthvTtPugcWofH
	 XPENjyZsSsJpMQgXjK/j5rVZTe34cLTY34MBCpA/166ZM2/IBp/XOXufruHM0A7doXVXQ
	 i78MiXhLPzw6BhTFt/mxbbyLAswGJC3/6gh3FFzU6x2GmD7FOyU/XXCUmVNJvvkhV/Dpb
	 GR0jQYSxWi6TT55YND1DPQ6XmxUl2xqQCbK0EB2FfwNX3wiWaQv5mcFKpxgftF46NHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959790;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n383YIYlSIbQxQhBxL54LqpJS4YJPlXjycpyebqokvQ=;
	b=dFbD7rc76+q6xiinKSIN4hvdvRyXdu8KWDuT/0oToFZhKWiwAmSR+QKtuI6FZ+6VJ3JI
	 B6JgLmOzMo3PruCXSEX/5KGHq/jq7gqlcjHCkuQD4qphijeP+Hi6gZ4c3e7Td7/RGJULX
	 rOnhIwNPVVE5bDToAjbyOZx1KqpzF5rLmqs4+6u6DCDxtm32E7P2NRfh1LZ8iG9se5923
	 rPwomz4hPadTsjGgY+CPRHdY+isMKTQ3uX8kAGH8nISa/5aZn0Nt3OVukwJ+c8CaBEQm6
	 cYkFNVyZ8uxqieodIHQWgry8XtNDdVcvwcKz7PD6uqJJH/D7PELEXkGjd3obaY6B6eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqLrBJbI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8252B606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 17:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqLrBJbI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 095601F000DA;
	Tue, 22 Dec 2026 17:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959790;
	bh=n383YIYlSIbQxQhBxL54LqpJS4YJPlXjycpyebqokvQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hqLrBJbI79HyfP1JwP6VdaeMseihu62TBuk7vWoE+98WqjjtxNNqLAEfzPF6yskvn
	 YGKW/LsiF+bhdPJ3BLpjsKHIKF1T2S3+/NHtZF5AkkdfmjGBGk7nGeRN2hg8tlP+0V
	 LwFujQ8i/TQjwAeKetCbKZLieGuPEaKyByrR4IeAUo/n/YDFQ85yDjMzWoofesdHuG
	 mLxsagW+fkR2mp2Uhj8Eta7nNdgxhE9xQcDlw5/ElmaQBt1tixDa57lEEBv7MV+tR5
	 zujbjWpeyyWFFyoUkbtegCEhLB0z9Oh9CUua2Ejx898r0dhEuAj/9GlKNLSRI4ex6z
	 gAObmdaHsYo+g==
Message-ID: <sashiko-outbox-284698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 06/22] phy: cadence-torrent: replace regmap with
 readw/writew
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-6-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
 <20261222-phy-cadence-torrent-ng-v4-6-5319a401a2e0@bootlin.com>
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
Date: Tue, 22 Dec 2026 17:16:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: cadence-torrent: dev_dbg() in tp_reg_read() floods polling
  loops
--

commit 777ce733e388ef929c580fa30bf37c467f2dab4e
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: replace regmap with readw/writew

This commit removes the regmap and regmap_field abstractions from the Caden=
ce
Torrent PHY driver in favor of direct readw()/writew() and readl()/writel()
helpers, and adds dev_dbg() tracing on each register access.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index 331269834d17f..3c65f8e35a2f2 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> +static u16 tp_reg_read(const struct tp_reg_base *ctx, u32 reg)
> +{
> +	u32 offset =3D reg << ctx->reg_offset_shift;
> +	u16 val =3D readw(ctx->base + offset);
> +
> +	dev_dbg(ctx->dev, "read: 0x%08X =3D 0x%04X\n", ctx->block_off + offset,=
 val);
> +	return val;
> +}

[Severity: Low]
Will this dev_dbg() flood the kernel log when tp_reg_read() is passed to
read_poll_timeout()?

In tp_dp_configure_rate(), four read_poll_timeout() loops pass sleep_us =3D=
 0
with a 5 ms POLL_TIMEOUT_US, so with dynamic debug enabled they call
dev_dbg() on every busy-wait iteration.  That evicts earlier register traces
and, on a slow console, can cause spurious -ETIMEDOUT failures.

tp_phy_on() also polls with tp_reg_read() for up to 100 ms.  Using a quiet
read helper for polling (like the readl_poll_timeout() loops for DPTX) and
logging once after the wait completes would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phy-cadenc=
e-torrent-ng-v4-0-5319a401a2e0@bootlin.com?part=3D6
