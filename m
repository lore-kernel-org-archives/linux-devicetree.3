Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639840;
	b=XtAnW79kAAI/hUqoSQtpMVJpQCYDYVxYEMV6B0m9ZiwdH76G4piefWzBrzTImMHVUMtj
	 YmE5OXmdEBL/WtWqxdZMmcFU9K6rVApHBZZUHn7czGoiK0Yh6j2va35O5ciDwZr0QfQpg
	 kBtrv369V+OD78yc5/v1BIZ7aukK4rC9Z4c5Oz4ojGNaAmxsDsWrkkkOjsUoN6qI5NRd/
	 t2OIMkVoZCV4fwix12mmO28Hv0sVG1bmQ3/6XSF5t4V8TMNvolHKrD6mpU26+6La6SBDi
	 PBnKSIDZeEzUE2wugju9EGuo5Vc/lbCqNr+wlLZJybPsbMuw4oHnENzOSIYlUguAu8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639840;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iQHSHHJsST5kVgt25rMnJznHZh7LyrP/CZn60+tYBsU=;
	b=wUAGVjQXs4U/vljtCKirzwqUeUHeehqER9llsY8dh8MZ195HVQBomxniak9ejj9+taqx
	 LmH0OEke/gw6t0RiNPVSIyi1UaGpXzs9xXnEh8D/Bqi2Mnwl9fBE8ggbnRppDzNlhew0e
	 IEOiUUjB/TCMZWJkdCnnTj4xB+ORw6z9mGWhc+dY0t+CJon9B981sHMVM0BAdiMU9EtAy
	 v1tnwx21egQ+2M61qDTp7DSun/hOOgz66d7NzVX8j4c0bpHxRVEZ94DBtF+TUuEbKTIbX
	 aaCWtQSeKIiprHDyYezwzg9pgJOfLKW7st4PtRmXCTYFRnjQPwWmRms4cC20QWoCaJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWjPcIYa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 922AE606A31F;
	Wed, 30 Dec 2026 14:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWjPcIYa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D99021F000D9;
	Wed, 30 Dec 2026 14:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798639840;
	bh=iQHSHHJsST5kVgt25rMnJznHZh7LyrP/CZn60+tYBsU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fWjPcIYa28za/nC68SonRHmbdrwcznYP7cTyoeWKoWea3MIT9Qbqi1y3GSJ2nsQCw
	 ms1QO8esCRuQbE6owWWxlI1T0cEfzfZL0toUoPcnP/RMOgQA9+pHnM/IBFDTEf83Dh
	 zwRyoU+ON9jGRGp95LmEjTm+Tl/XbDlNJtGxj0GGjrYjSNiBBXlHqsW/zYKTLvG4pe
	 sI61KogNu/B9QcWriqgzkJevEgn5samwn+vx+Gx4RQ7teL5mFyET+US0JBCcvUNERM
	 0VAR/QI1c9HpEc4c8V+iP6F6MTPQyFabASMgL7UW5WDl7SD4o/Qr0v3D1UKfHeU7tB
	 tKY0qL2LR3eLg==
Message-ID: <sashiko-outbox-292913@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] media: dt-bindings: Add OmniVision OV13B10 sensor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Illia Novikov" <illania22@gmail.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261230140407.72041-2-illania22@gmail.com>
References: <20261230140407.72041-1-illania22@gmail.com>
 <20261230140407.72041-2-illania22@gmail.com>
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
Date: Wed, 30 Dec 2026 14:10:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: media: ovti,ov13b10: deprecated and ignored
  clock-frequency
- [Low] dt-bindings: media: ovti,ov13b10: missing MAINTAINERS entry for
  new binding
--

commit e03b244afab54eb8149987816cbbba7beda7b616
Author: Illia Novikov <illania22@gmail.com>

media: dt-bindings: Add OmniVision OV13B10 sensor

This commit adds a Device Tree binding schema for the OmniVision OV13B10
13MP CMOS image sensor.

> diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yam=
l b/Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml
> new file mode 100644
> index 0000000000000..eb909f6af284d
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml
> @@ -0,0 +1,125 @@

[ ... ]

> +maintainers:
> +  - Arec Kao <arec.kao@intel.com>

[Severity: Low]
Should this patch also add
Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml to the
ov13b10 sensor driver entry in MAINTAINERS?  Without an F: entry there,
scripts/get_maintainer.pl will not route future binding patches to the
driver maintainer.

[ ... ]

> +  clocks:
> +    maxItems: 1
> +    description: External clock (XCLK/MCLK) input, 19.2 MHz.
> +
> +  clock-frequency:
> +    description: Frequency of the external clock in Hz.

[Severity: Medium]
Should clock-frequency be dropped from the schema and the example?

Commit aa1826696a55 ("dt-bindings: media: Deprecate clock-frequency
property for camera sensors") deprecated clock-frequency for camera
sensors in favour of assigned-clocks and assigned-clock-rates (or omitting
it for fixed-rate clocks).

In addition, ov13b10_get_pm_resources() uses devm_v4l2_sensor_clk_get(),
which calls __devm_v4l2_sensor_clk_get() with legacy =3D false and ignores
clock-frequency when setting the rate on OF nodes.

A DTS following this binding for a programmable clock generator would
leave the clock rate unconfigured and fail probe with -EINVAL when
clk_get_rate() does not match 19.2 MHz.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230140407.7204=
1-1-illania22@gmail.com?part=3D1
