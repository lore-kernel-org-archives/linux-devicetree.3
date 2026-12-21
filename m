Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848839;
	b=Sb6gDUokxXwOb7RjcMcb14HZSWooHzkQpO155DK1Zzl+prd8oKIRnld4e1JSDIdwG3Bg
	 yAdx+eV3RuKSGT/NjY/lOJbEE2Kpd5ugHXIhxrXHpcpG9WvayMhKIKPvpdStVkkp2U9eX
	 dan/W2plxE0CHSTKX1q8lepMJlpntdROHy+ODtwQS02s4BAKu8RFDZh/I3JyYdb7dxfc1
	 Lk6GasiXzvXVt4xWgo4HDvCchPvNafTe6x5+mkG6B+eB1MXi/wYLfPTuuoO11J96QFRJC
	 MSXkNDo68+7ZfOcgScy/Z96zruQOGtAvCF5jUi/SofXqx5AIU3ij73hTf/vv9OKItZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=S/h2FLeTN16iyIpFgBN8EvsdJ/drBqHXzOCYP5midtQ=;
	b=ln6NVn5W1/K4yeWWxAZdbF7ek6Q+FJdLnFQc5WbXqcTbezTDtR92re+IhWjIUSO+w9x3
	 r0tvWZ0fbWL3c5oEPc10v3gnjUxWe9kFE1wFEwQB9OAV1rkDuRQTxhr7+oVcqmhDWM4Zq
	 kMIJZC7lYU9Kg7g62vICC52M8EQq/Zx4Ot37zAK/IIqeh50RLb6TIsAJMzcomS8s2XAIn
	 1Udgy0wnnBTYLkOL/s7F9z4VgRasjFObIghSPeNNbZHrOpmoI+p7UGJoxLeXrA1iKfbYS
	 jG/ejS7DsRhEr61J4aNEHWw8sLkzmE60xYgddaWldauR3mfPytpAuGlkwvIqpz3ktPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hHZAk+mG;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53AC8606A684
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53AC8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hHZAk+mG
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso2396660f8f.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 02:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797848837; x=1798453637; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=S/h2FLeTN16iyIpFgBN8EvsdJ/drBqHXzOCYP5midtQ=;
        b=hHZAk+mGerrb5wBgN7lhRsrvKAk0Tr0Ziy8Ls7Nz+azUWKFuuSEcu7SwNMUNyqS/yL
         xu+sBsf0wmSdxxa8aaph5hn0ZXNqVSEU0wtK/U2isDgZ0A/dVz0mMgRCezo+3TQ31mjl
         InvgXeKUn+Fz8bET8kJ9MpElLEhmfnHSiGigqqRqYLNpDJ/OHt34Z3oy+yOV5nqmKsIM
         54taDwbPX9/j4AZ8EtW+oy+2x8qhItYZ/iPzTiYsojmYSlzHL58Ovx4wA3PVKiZGldg8
         zEbYmpGmpF63rGVJRBD0miweSZ6Sisuc5D/XRuS+42h7AZHLUau/eW90KLK0kvkKsu6x
         MbAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848837; x=1798453637;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S/h2FLeTN16iyIpFgBN8EvsdJ/drBqHXzOCYP5midtQ=;
        b=2lxe0LRAqHGup21Y66/bqhFTrxi1REIKDVot2WbXCTXPre2A6Ez/UyigwfrUeCcM7P
         rcjfsG2VUP1wxrMw+kPd578Hpn8j+ZSQXmg0h7hOq9upnc9JW8Rsrn7Cnuh3cKXDjfTj
         3E+ozon7D8VCyo/QSHovvjXfgOzUHpGGshLBFb85iX1TEMw14JaDx2iYBu5zNbDGDI59
         u6gVXB0SsJcRAcOwZcoUsq7WyWXWGnkWOXoGl1QvN4uWOII7bRNKqw0hvEKLQLa/6UnO
         C54XN6eOEYfmCO0EynTVj+kyEGok5SRO9keGeNd/jykml3iiokmGXhRjMQMuvLHAgGDq
         C+zw==
X-Forwarded-Encrypted: i=1; AL+hErHmU1VsOx+ZKNs0ogVZJTq/dv/HtiivEEiFordgbfXpsw8gl1sG2xx+VJpqGop0ymqlvjC464uaMfqQ@vger.kernel.org
X-Gm-Message-State: AB4q+uE7Ec8tmLPzPcFCvhHweunAMQ9T3JD130ibLU1EACQghAqG2mz7
	f2E3hhGQUyymG41osfxV1Jdqo64ObjLGsNzJLE/TTZ6zCqpyLOOOrRuV7WnSYzS+02I=
X-Gm-Gg: AZFdTZduwrZ3m5dLmfasv4L3i+OFysFif/WuXlh4LPuOAwVDwDakj6kixx1nEoYbLsD
	p0dtKeCc36Qja4JsepQmC1heyq+c6LywBQeYmcT8GBGWyFdn0ZtbLFZal/xpak4sR27WHqkNi4u
	f8iLJNxeYlvXdRrk6zAZ8rp6H5YDhH7IlCqSD0ADb3FsIvC4fJWxeyXoD/d8aKpn+gpehjt5ZbQ
	4gm6S7CPlq8vqWbV6Pl+y3oHrQh+Do5e7pG+SNcvsp1sGwK2JovlUkZV7euhL5y9Pw9yzFCtI56
	99WT8lCVXISQRRL3E/BbmKo5danHY10vnpCAARMKV5MA5awrvyi8PUiSi5vaiZea3WNXKvIcyhj
	fWsGBZ4a0SdalmS2v62micpt5eKfQnvPRODp0ZKLsDvgTagRe2BF3VqHQWdj2JGdhwon9P45u+G
	tuOO2UxSXGYvuwtL5iUjb/vKh7JWOyO/EtcaJOBwwYoJX+ijiKkWXCs1cOLlOsrWVtl14YC8LE0
	cV44GV1d7zOTfekeNUUU9yVIba1LTEhT+BRytxtRBZXDH1zHAHn9QVibx2LOeBSeF36jaN0LJbI
	SVMHeNR8+5kUxGgCtBTh14LV6UgowmP8b9fHVv9jRvJFIBxBYcMmqGkXO2VIlA+3YdVL2XuOHmH
	g
X-Received: by 2002:a05:600c:a307:b0:4bd:c9a2:a631 with SMTP id 5b1f17b1804b1-4bdc9a2abbdmr12073895e9.24.1797848836692;
        Mon, 21 Dec 2026 02:27:16 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm112754225e9.2.2026.12.21.02.27.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:27:16 -0800 (PST)
Message-ID: <c91a95313bcbfc6e4dfb172fe69d9e192ce4ab76.camel@linaro.org>
Subject: Re: [PATCH 2/5] power: supply: max17042_battery: Report cycle_count
 in full cycles
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 10:28:03 +0000
In-Reply-To: <20261221-b4-max17042-v1-2-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
	 <20261221-b4-max17042-v1-2-90ae61a26cc5@enser.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Erik,

On Mon, 2026-12-21 at 07:48 +0000, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
>=20
> The Cycles register (0x17) counts in percent of a full cycle: one full
> charge plus one full discharge adds 100 (1 % per LSB in the MAX17042
> and MAX17047 datasheets). The driver reports the raw register, but the
> cycle_count ABI is in whole cycles, so userspace reads a count 100
> times too high.
>=20
> On a Samsung Galaxy Tab S7+ (MAX77705 gauge, handled as a MAX17047),
> the register rose from 30 to 89 between 2026-11-02 and 2026-11-05, one
> LSB for every 2 % the state of charge moved. Over the same time, the
> gauge's own current, integrated, came to about 0.65 cycles of the
> 9385 mAh design capacity.
>=20
> Report the register divided by 100. A pack with less than one full
> cycle reads 0.
>=20
> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.
>=20
> Signed-off-by: Erik Peterson <emcp@enser.io>

Missing Fixes:

> ---
> =C2=A0drivers/power/supply/max17042_battery.c | 3 ++-
> =C2=A01 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/power/supply/max17042_battery.c b/drivers/power/supp=
ly/max17042_battery.c
> index 71f2e82833fb..3acf09b3e298 100644
> --- a/drivers/power/supply/max17042_battery.c
> +++ b/drivers/power/supply/max17042_battery.c
> @@ -310,7 +310,8 @@ static int max17042_get_property(struct power_supply =
*psy,
> =C2=A0=09=09if (ret < 0)
> =C2=A0=09=09=09return ret;
> =C2=A0
> -=09=09val->intval =3D data;
> +=09=09/* Cycles counts in percent of a full cycle. */
> +=09=09val->intval =3D data / 100;

For MAX77759, both your description and implementation also apply.

Cheers,
Andre'

> =C2=A0=09=09break;
> =C2=A0=09case POWER_SUPPLY_PROP_VOLTAGE_MAX:
> =C2=A0=09=09ret =3D regmap_read(map, MAX17042_MinMaxVolt, &data);
