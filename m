Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962829;
	b=QvUYMxywaaJ/gUHoIE+RpeRlLvsiwYiBaqRkRoH/rurJjQ/qhUtiCPwv3QoGpKrschxm
	 jA3uI1tKquqjlw1dQ5P8MBe2LNq1oirY6iJP71I0W7fwqm7nk6DMbkVe1v5+UXXw8B7sS
	 Wk4pDmYS7J4MmtviOJfCeAk2ukuECPSrBAhPKnimpfxAFsJR9aIP2X2wMj5LdLSQPS/QI
	 WNHlCPy/ohx0bIeGkLXSqdKJ/4kSKx0cF+OlcoclqIoI6LFATDrQFXJQTGD+0C1nTEy2O
	 KlNN3HquBMrMS1mj+ZKAGR5WH9OUWh/uRrC9dI6yHX23KJqDtwRel33dhV4jZq8uGow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962829;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YAIR0gu8bbmM7QEZeEOnc3tt7p1adZYLCI0HMlKUf58=;
	b=kZq29RIncl4nnFnlGWBQpqRYOe7dZ1GmLr20grIAGxan68yJG5x+KeXhfgYTBbqRamCm
	 FhX9QVELMX3u0ZJw4p5CIST1RfBiuNIUuQ92r4WF0JXajFVZWhvTZpYyj6HX49ljWzJlE
	 MKRJSPiaAHzlrK+yJqcphucY8fu5X/4RIus0yrDfmfB86+N4TEaUI7B9uY2SghaaHL6JO
	 6NDfBjC8jbR1emxnml06pvh5blFjI/Pupj8obS0cE9S79cmqyuEMU1xT/QCBOeZfGyTJc
	 Vca6IMi0mgbkhnmwRJCBqYZhLzWUTGnqJiFJ/9Wx+3WhIEiF77Nt9He3X6X/7UMi7Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5bfdkng;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98FDE606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 18:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5bfdkng
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EDFF1F000D9;
	Tue, 22 Dec 2026 18:07:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962829;
	bh=YAIR0gu8bbmM7QEZeEOnc3tt7p1adZYLCI0HMlKUf58=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G5bfdkng9AifgehVWMkrwgmjrEu5D6to0KthotUpfDAYnVM+V4Cmd1I9inTP/DTb9
	 M0RD6s+wrrToq94H0Bzn762PQ3fT86/TLsLNHw935NIVSrRnLgPonDfqU+oNV1K1Gk
	 eHGp0eOHz0k6ceU81rrEpN+4RtRWolM3uDsttisycJ6yYXKk0vKIHW8Iw21DWt46u0
	 PB1tdYj7Fuic5JiVw3DZ325WriaPmTvY87DuTUyY7MP1xOI55hq7Mz+KbjP/NDPOAk
	 eE61duTK4W4Yjcll2H6BKxcYJPbYudvCz9eXIeobzEuwQs+oVT41BiXWWCmMcXD64r
	 lgY0d/uBNcjOg==
Message-ID: <sashiko-outbox-284773@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/5] iio: backend: Add calibration source interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marcelo Schmitt" <marcelo.schmitt@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <0ad6aa8e48889c7d2892d39c00c5446d2bd6d7a5.1797961545.git.marcelo.schmitt@analog.com>
References: <cover.1797961545.git.marcelo.schmitt@analog.com>
 <0ad6aa8e48889c7d2892d39c00c5446d2bd6d7a5.1797961545.git.marcelo.schmitt@analog.com>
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
Date: Tue, 22 Dec 2026 18:07:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iio: backend: iio_backend_calibration_source_set() omits enum
  max check
--

commit f83a5116835487d64d068276f3f83489562b1b22
Author: Marcelo Schmitt <marcelo.schmitt@analog.com>

iio: backend: Add calibration source interface

This commit adds the iio_backend_calibration_source_set() operation and enum
iio_backend_calib_source so front-end drivers can select a specific error
source to monitor during interface calibration.

> diff --git a/drivers/iio/industrialio-backend.c b/drivers/iio/industriali=
o-backend.c
> index 7cc227818618a..aaf11cceb1451 100644
> --- a/drivers/iio/industrialio-backend.c
> +++ b/drivers/iio/industrialio-backend.c
> @@ -869,6 +869,34 @@ int iio_backend_interface_data_align(struct iio_back=
end *back, u32 timeout_us)
[ ... ]
> +int iio_backend_calibration_source_set(struct iio_backend *back,
> +				       enum iio_backend_calib_source source,
> +				       unsigned int lane)
> +{
> +	return iio_backend_op_call(back, calibration_source_set, source, lane);
> +}
> +EXPORT_SYMBOL_NS_GPL(iio_backend_calibration_source_set, "IIO_BACKEND");

[Severity: Low]
Should iio_backend_calibration_source_set() validate source against
IIO_BACKEND_CALIB_SOURCE_MAX and return -EINVAL if it is out of range?

All other enum-based wrappers in drivers/iio/industrialio-backend.c (such as
iio_backend_filter_type_set() and iio_backend_data_source_set()) perform
this *_MAX check, and without it IIO_BACKEND_CALIB_SOURCE_MAX is left
unused.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797961545.gi=
t.marcelo.schmitt@analog.com?part=3D1
