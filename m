Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636694;
	b=AFAHcP6aIJO2Eo9IbMYEjRx7fsTXKUI/yNOd2oWyBhPODW+4TNUjXUqh0CDx18MI200x
	 pGM/5qg/Lo2CdV0H/p1ZieTfZfUikNRgbOVtRlDC4vNMwIS0C6YpKvC9uK0cSvKNywQt/
	 Xi4IB0dGMciuymPl4RlJr4uNt5TsZrWwcefAgjy3WpS63Mm56jF199ioPYIQ92k1rIDgP
	 8f+PSNYxAXQkGH1xOAFhZ9tNBVQeC0IraNxRffIJgFKrsr9/bhDB1u5wHNLYSora08F+5
	 /B8ptj4q0cYriCOWx4otYkX6Oyzt91wXhpNY6FNpWVesAIwDPDLRsd60exW1umkenqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636694;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=zwWxqsQZXbisskYXFnZ4ONQKzCN2XgXdJdBdgCyLtRU=;
	b=te4HiJhE++crz/toODnna1UCg0lcd6+dRJm2wMpV/3IEWdXgPv7a4u3E+G/ubUyVnKvC
	 g6NDTwy/AmB0qb1atRnphFKZVQivPJq4aXAu9wWMhAN1whNYtTcsgvV2Oq8jQ/RWpesVa
	 RJDpebCqSEzXFs+Jp2ebY/zIW4i6hySByniTDz8qnKpah2+2nTvpzl1lVemMf+KTuf6a9
	 xY3CTfY5hxcDOcJiBkP2qQq2SH2Ya2ShLf8U5UXv9YEAsQvk8LunfVmO1B0rFmqPXB6Lq
	 YZHxUVuQS68EzTI2DfDE4fsYGNoFnb6+piY4SfGwMjtKvTh0CjHgH61Rexl4mr8p7NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+FA1BvE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215C9606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+FA1BvE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D26771F00936;
	Mon,  7 Dec 2026 09:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796636694;
	bh=zwWxqsQZXbisskYXFnZ4ONQKzCN2XgXdJdBdgCyLtRU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h+FA1BvEUdaU86nFtJ/SzBY1MqucVBPTpe8H8GlTZNVohlsbrovRhUY5y8CkwToTe
	 DwG8uDackl/Ut+ozZ+i+x8A3d8R1S+HgFdAWSq3Y+hKnBEO9TumXVkZWhewOvXdBrF
	 n2Ld0QFQCmoZ7XhpkcwJhceZpixXfR1901hV8ghHQo/mlVDMRUeOo1B9aY227WEhZ8
	 +/8w5djyHZ2XgNbtuWMQ3y2vfS0cbAuy+NIGxv21UMmsG9AeCJ7DBGG80XttN7PCBu
	 58CntuHGFO69o/D5YMvXfEr8dMh1V4BGn7iwkm8zL59CQjipGg+UKyC4vxaE34vZYw
	 N/UMkF0YyJOOA==
Message-ID: <sashiko-outbox-253722@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: power: supply: battery: Add a
 charging temperature range
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexey Charkov" <alchark@flipper.net>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-battery-charge-temp-range-v2-1-63894c48af54@flipper.net>
References: <20261207-battery-charge-temp-range-v2-0-63894c48af54@flipper.net>
 <20261207-battery-charge-temp-range-v2-1-63894c48af54@flipper.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:44:53 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: power: supply: charge-range-celsius fails open
  in chargers
--

commit 82301d24d5262f5f4f7608844db81866ca924dbd
Author: Alexey Charkov <alchark@flipper.net>

dt-bindings: power: supply: battery: Add a charging temperature range

This commit adds charge-range-celsius along with alert-temperature
charging current and voltage properties to the battery binding, and
redefines operating-range-celsius as the discharging temperature range.

> diff --git a/Documentation/devicetree/bindings/power/supply/battery.yaml =
b/Documentation/devicetree/bindings/power/supply/battery.yaml
> index 9575ee1491bb2..6c034609621fe 100644
> --- a/Documentation/devicetree/bindings/power/supply/battery.yaml
> +++ b/Documentation/devicetree/bindings/power/supply/battery.yaml
> @@ -111,11 +111,20 @@ properties:
>        for each of the battery capacity lookup table.
> =20
>    operating-range-celsius:
> -    description: operating temperature range of a battery
> +    description: operating temperature range of a battery, in which it c=
an be
> +      discharged. Charging may be further restricted by charge-range-cel=
sius.
>      items:
>        - description: minimum temperature at which battery can operate
>        - description: maximum temperature at which battery can operate
> =20
> +  charge-range-celsius:
> +    description: temperature range in which the battery can be charged, =
within
> +      operating-range-celsius. If absent, the battery can be charged in =
all of
> +      operating-range-celsius. Outside this range the battery is not cha=
rged.
> +    items:
> +      - description: minimum temperature at which battery can be charged
> +      - description: maximum temperature at which battery can be charged

[Severity: Medium]
Does redefining operating-range-celsius as the wider discharging range
and restricting charging with an optional charge-range-celsius fail open
on older kernels and existing charger drivers?

If a devicetree widens operating-range-celsius to the discharging range
(such as -30 to 50 C) and relies on charge-range-celsius (0 to 45 C) to
bound charging, any kernel or driver that ignores charge-range-celsius
will charge across the full discharging range.

In the current tree, smb347_get_battery_info() and
ab8500_chargalg_check_temp() still program hard charging cutoffs from
info->temp_min and info->temp_max (operating-range-celsius).  Charging
cells outside their rated range risks lithium plating or thermal damage.

power_supply_battery_info_get_prop() also exposes info->temp_min and
info->temp_max via sysfs temp_min and temp_max, which
Documentation/ABI/testing/sysfs-class-power defines as charging limits.

Adding a separate discharging range property while keeping
operating-range-celsius as the charging limit would fail closed instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-battery-ch=
arge-temp-range-v2-0-63894c48af54@flipper.net?part=3D1
