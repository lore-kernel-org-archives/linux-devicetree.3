Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841792;
	b=GDRRF+01kXk87GP4L5D0rVDna/qRGeNfDeNtbkz6OPkYbE0o3SUpEBPh/5yYEsg9ltTN
	 GRABCzgnpbyAN9KV7hgDisoB9uDKyEkibDDD3rBAZuhNJXmY55u9RFXPBeRakj+c9QoWn
	 e4cGEBwKUyWPs6HObYkz47ti9NaN/O/jkrdhTWqGcz8TUUjCwBSxuD81nMTWEov8dMb0E
	 eUS0/KqM0HBInPlWt9OlrhkYa3tDR7RRoBeN7wgFvBc/dERVytnwLO85LQpI6hV9d/BcE
	 5iYhnyJstPB6mSpKXb/5c7O/5Ga/LRFC0j/iL2wjZxbrAXCSL8R3IWU+y+prD5W7frw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841792;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=65FY79lkemw7WsiakWQT9h6fJuXNqzTw/krvqZVnb4s=;
	b=U2TGWAOY+fm9Dht8752wNE7yrdQExzJs2TJStFMdRb+JfS4PS8pJhijI6vXt56IaMvwn
	 +2FtEk6+dpp3S4h2e2KNXClJJVbYe4JQicFhXhHPaMdvkFCxskYnZWOyt2E85+3KykmwP
	 n65ydY04XPV9Pr38yMgLUZw8IPqJwRyQUGKW2f+xFd+XGDHvZ+wVGcqkDVN/nhjbn1AIs
	 Jwoqr1zxLNDCaJ1WTdlSUJPR9AMuvjq2rUoE5YbHdD3dpdEf92D59hU5V/s9WfPTcJAWK
	 8hDDCHr13DaBIhK+tFZPOldSM6CZaXb+SI/GoHbkuQwNsD+TzHjfOW2wU7+WNe8+BeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFA+KC6g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB550606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFA+KC6g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E7F31F000D9;
	Mon, 21 Dec 2026 08:29:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841792;
	bh=65FY79lkemw7WsiakWQT9h6fJuXNqzTw/krvqZVnb4s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NFA+KC6gJd6hxRIT5FegUXNeD69WoZxY141+MwJP6lPSUEFmor5kstz68PvL07mNe
	 A09WQb8AESejTFb5h3J1SPrHz5eUvyRRa7kh/GOf52Qihl7a//mCRdMHvyUWsyvULM
	 vGpCOQWgjh1kwwjGicmbET9qIx8N1osWmdhvmaW6/NRQFYGOjzR/Hh1GXR/I1eD40v
	 KmwtArTtHs/P6qSdaagQ2A/sAA02vPgGP9XGGpVtEyZvL+q8mBdze3JH6S+5ZigpKH
	 /csEmvWXgq/lSEzqQYVHSrsLJXDfXohEzKqZq9BMhBN+iPlHZpGakZb7IENsxL8+gG
	 NKdI7fiso2xaA==
Message-ID: <sashiko-outbox-281212@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] power: supply: max17042_battery: Read the
 temperature from an io-channel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-b4-max17042-v1-5-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
 <20261221-b4-max17042-v1-5-90ae61a26cc5@enser.io>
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
Date: Mon, 21 Dec 2026 08:29:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] power: supply: max17042: link failure when CONFIG_IIO is
  disabled
--

commit f25e7de96f0afce63f4dad56ffaae05d2c8ed108
Author: Erik Peterson <emcp@enser.io>

power: supply: max17042_battery: Read the temperature from an io-channel

This commit adds support for reading the battery temperature from a "temp"
IIO channel when one is provided by the device tree.

> diff --git a/drivers/power/supply/Kconfig b/drivers/power/supply/Kconfig
> index 4e2e862f8a499..c26fe33598a49 100644
> --- a/drivers/power/supply/Kconfig
> +++ b/drivers/power/supply/Kconfig
> @@ -481,6 +481,7 @@ config BATTERY_MAX17040
>  config BATTERY_MAX17042
>  	tristate "Maxim MAX17042/17047/17050/8997/8966 family Fuel Gauge"
>  	depends on I2C
> +	depends on IIO || !IIO
>  	select REGMAP_I2C
>  	help
>  	  MAX17042 is fuel-gauge systems for lithium-ion (Li+) batteries

[Severity: Medium]
Does this break the build when CONFIG_IIO is disabled?

"depends on IIO || !IIO" allows CONFIG_BATTERY_MAX17042=3Dy or m with
CONFIG_IIO=3Dn, while max17042_probe() and max17042_get_temperature() call
devm_iio_channel_get() and iio_read_channel_processed() unconditionally.
include/linux/iio/consumer.h has no !CONFIG_IIO stubs, so the link fails.

Guard the IIO calls and MODULE_IMPORT_NS() with IS_ENABLED(CONFIG_IIO), or
change Kconfig to "depends on IIO".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-max1704=
2-v1-0-90ae61a26cc5@enser.io?part=3D5
