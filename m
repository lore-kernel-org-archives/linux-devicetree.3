Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573832;
	b=hOkt+9V80hrdIVBRtzJSzztm5ORVKBiHRCzZugN3L3UCHl3bWTzDUxEUrqb9oV18s38v
	 n5TW5ivho4J3R5/RPt+iXwCpFPDc9cvmcntq3cC5CbxNSVdRv9Mt2KOQpha9aYqV+5/b4
	 hFfvQnLT6w4vmf4sxbjmOGWvBfIRe6hq4GwUfosLnY7dKjghtg8F8xZ0LermKwA9AQAr+
	 i2/pWxzSXA6QZo1h/z1G1sADTl9hSm0jHk2OUr7VNQGqyEzZeVPtljRoLis44uJqEekWH
	 z5KPWa5QFH58/qkylLHSvIZ3xW+PclPZqpOacEXoBwLd3cIVUqHENioHCtSnnC84n2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573832;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iRACuZvLr7Kx97TOZBvx4jYGKYpTg7360HFCWS7ji/g=;
	b=krBK3+LqKL9R4FC+C0T7TeX5CCPMMqx9HgHBXoZb39NcU/shLmHWSMXEcsw4X67zRqxh
	 aT3KjOixHZ9wkRgzU/RxxxXy7kR3+x9RueBdg9evsqKqN+fpfCPLZ6U3fQC6+ekaWMGUg
	 E5VMz2JR0mDZavBCPk1IAIKIuX+PSlZBrTMh2LK/PQ3bMORZY3oTWT7+3sl4QqNpSxGhy
	 dpSYMGtin6GDuL2yVSe8X80yeVYUDcv4eQ4MhxheZHaP3WadzhtmAhq/c73lSMc5bJUCV
	 Tm6Wdn31CkjBitgVPEbVfNRsA1roGFfNZmr8o9qKKuLB7BnwLdPAiPlnVwuZCHqCWQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqZF+BDr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46318606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 19:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqZF+BDr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A99941F000D9;
	Tue, 29 Dec 2026 19:50:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798573831;
	bh=iRACuZvLr7Kx97TOZBvx4jYGKYpTg7360HFCWS7ji/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gqZF+BDroHyHcToPXH9jgRLi3uBkm3CRmw/AaVFsi77UJKcB5bneWvDlOI2g7iyrw
	 lbjjpCBdwndQV1QNrbQyRBxVBLps+ksXD7z8ET5EyrnSguYYXk2x7/GyDfWBgk/5qt
	 j6oZh8r1/CwcYecYaUfDG3uTI0RfyDnVua0sumvPaBvlMAapAjqGI5roKaGvIu35ms
	 VwO+gv0Bpb8iUbiab18cVifD/tDbt32K1QMwDqEt88YqlTL7kIc4H1E2+f3KonscGh
	 ZdfIk0gTXXpuurr7fz+GBzGgksWKddJrk+cfWOXEZ2NVGz4aZoqDA3+WmMymLOXMhC
	 oznl/q3tHYwHQ==
Message-ID: <sashiko-outbox-292029@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/5] iio: backend: Add calibration source interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marcelo Schmitt" <marcelo.schmitt@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <c4c04ecb7ff46754a5265b0f74dc2b72ac363cd3.1798572990.git.marcelo.schmitt@analog.com>
References: <cover.1798572990.git.marcelo.schmitt@analog.com>
 <c4c04ecb7ff46754a5265b0f74dc2b72ac363cd3.1798572990.git.marcelo.schmitt@analog.com>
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
Date: Tue, 29 Dec 2026 19:50:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iio: backend: iio_backend_calibration_source_set() omits enum
  max check
--

commit b8ba49fdcd05df0bcf3284f2dfa3519c739b123a
Author: Marcelo Schmitt <marcelo.schmitt@analog.com>

iio: backend: Add calibration source interface

This commit adds enum iio_backend_calib_source and the
iio_backend_calibration_source_set() backend operation so front-end
drivers can restrict which digital interface error source is monitored
during calibration.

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
Should iio_backend_calibration_source_set() check whether source >=3D
IIO_BACKEND_CALIB_SOURCE_MAX and return -EINVAL?

All other enum-based wrappers in industrialio-backend.c (such as
iio_backend_filter_type_set()) validate the enum against its *_MAX sentinel.
Without this check, IIO_BACKEND_CALIB_SOURCE_MAX is unused and backends
without calibration_source_set return -EOPNOTSUPP instead of -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798572990.gi=
t.marcelo.schmitt@analog.com?part=3D1
