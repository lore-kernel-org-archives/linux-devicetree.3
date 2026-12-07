Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659186;
	b=n/zfOfR6Kh85W/heUzUyeoM8NDf893DwPxHmzCLK49fZbrhXSTh88y+IueyUbCdT/Tnf
	 uB8yiRpBf50bcNTzRqejBGYfKvRHZF3EKql/5lgLkuQREEM8getOznQYSyngnjM4ryEcM
	 tyEQFFOznA+562LkCHFim+yWAsDd0yM006lYmbtvYvpvd5gCUyA6nwvcr2qvprxmPr2pz
	 UHvT/zSlHNTLZiwKsmJQ76aQVJUqU+C4dOmhRon19c6a8xHZkGyHL0Wfrw/WieAeMrRwr
	 pZt5T4s+k0XITOPH8BCdbF0uu+DWML5ee2twf84NYEya/IPG/PY4C8kKMcTV9OzjPzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659186;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2urCuYuoj3cgRgjE96ULFbFwcnwTiOuHepexheupGio=;
	b=nkGmv6juw2pfbCyKDJS97oPD3ufk+XylmqbVO4uZE7ItGdnMM8WFoVFUq+F5xtMEc8On
	 H+yeIjDk2WliUVYW0VxXQBEG+BRDZ4At+6gpCbb/xkYNFtpOgSr/KuG4aZov6HTa5g3Ff
	 +Oai1ixJ2iWmDq5bfVYD5Eo5ob+/j6BA5syfmO0fxv/kNjvmFIfO5Diu9WYO3sYl8087c
	 ppSiuChC1UwPeilAazuiiG3cHZ6aBU2FJKbXG/gbEJ07iqSL/qFxbWztBKP19ML9lAtH3
	 o7cSzk+LMZ0aTWPyudeif15J1wMg2XmJgr+nc+7yD+65q7q+EcVMCp+bwIOKm5dzWSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqaplZYM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E5D606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqaplZYM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 170BE1F0093B;
	Mon,  7 Dec 2026 15:59:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659186;
	bh=2urCuYuoj3cgRgjE96ULFbFwcnwTiOuHepexheupGio=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DqaplZYMj4OaZrd3jsenHu1JCGEwY6TOmvwzChDaOmDzdHaXjzxVJONAUORMcGgQR
	 EeYaN2Cv1x8uM72cWvu6F8Oy+fdMAoNudAUAWKza/q66norKM2z1CVIOI34WX0tfks
	 uAerwOfs+0xtuy6zMTy2eYx31O4aW7dh2fuQqMIWSoKxE/YyaPPxF5wNrOEWN5HOdr
	 +SUriS2tknmWExWxVcMn/HbxLWh3ThKxaVcv9RtI8udFLbVW1+hY1vHX2YHrJO2ftu
	 11lvVGFNl1ydtjmJI4gOPhjTlwt8CBn5aZFxfZLN3Q0QUh9RjHmFc8a1gFmxID9LKF
	 KM4ga5/j2or4w==
Message-ID: <sashiko-outbox-254417@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] Documentation: ABI: testing: add ICT-1531x sysfs
 attribute for magnetic reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aurelie Fontaine" <aurelie.fontaine@tdk.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-iio-mag-ict1531x-v1-5-e64942d73e49@tdk.com>
References: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
 <20261207-iio-mag-ict1531x-v1-5-e64942d73e49@tdk.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:59:45 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] docs: iio: magnetic_reset ABI omits input format and
  misstates power mode
- [Low] docs: iio: outdated KernelVersion 6.18 in sysfs-bus-iio-ict1531x
- [Low] docs: iio: missing trailing newline at EOF in
  sysfs-bus-iio-ict1531x
- [Low] iio: ict1531x magnetic_reset ABI lacks rationale and in_magn_
  prefix
--

commit 6216ffe06112af6719ea34d6d8e9d1d85e2b4c11
Author: Aurelie Fontaine <aurelie.fontaine@tdk.com>

Documentation: ABI: testing: add ICT-1531x sysfs attribute for magnetic res=
et

This commit adds ABI documentation for the ICT-1531x magnetic_reset sysfs
attribute.

> diff --git a/Documentation/ABI/testing/sysfs-bus-iio-ict1531x b/Documenta=
tion/ABI/testing/sysfs-bus-iio-ict1531x
> new file mode 100644
> index 0000000000000..d70d15d5e3652
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-bus-iio-ict1531x
> @@ -0,0 +1,11 @@
> +What:		/sys/bus/iio/devices/iio:deviceX/magnetic_reset

[Severity: Low]
Should this attribute be scoped to the magnetometer channel type (with an
in_magn_ prefix via IIO_SHARED_BY_TYPE) rather than device scope?
ict1531x_channels exposes both IIO_TEMP and IIO_MAGN channels, and sibling
drivers like inv_icm42600_accel.c and hmc5843_core.c scope by channel type.

The commit message also does not explain why a custom userspace ABI is
needed instead of in-kernel recovery (like mmc35240, mmc5633, and mmc5983)
or a generic IIO interface.

Since commit "iio: magnetometer: ict1531x: add magnetic reset" already
runs the power-on reset in ict1531x_init_chip(), the changelog should also
explain how userspace detects FSR exceedance and the +/-1.2 mT limit.

> +KernelVersion:	6.18

[Severity: Low]
Should KernelVersion be updated or omitted?  The target tree is at 7.4-rc1,
so 6.18 is several releases out of date, and KernelVersion is optional per
Documentation/ABI/README.

> +Contact:	linux-iio@vger.kernel.org
> +Description:
> +		Magnetometer power mode. Setting this attribute will set the
> +		requested power mode to trigger a magnetic reset of the TMR
> +		sensor with a pulsed current.

[Severity: Medium]
Does this description mislead userspace about how to use magnetic_reset?

The "Magnetometer power mode" wording looks copied from in_accel_power_mode
in sysfs-bus-iio-inv_icm42600.  In commit "iio: magnetometer: ict1531x: add
magnetic reset", magnetic_reset is write-only and parses a boolean with
kstrtobool(), rejecting false values with -EINVAL.

Userspace following this description to write a mode string or 0 will get
-EINVAL, and reads will fail with -EACCES.  The description should state
that the attribute is write-only, accepts a truthy boolean (such as 1),
and returns the sensor to sleep (or pulsed mode when buffered).

> +		This mode should be used to get the output data which is
> +		within the datasheet's characteristics at power on and
> +		if FSR is exceeded. This mode should not be set over
> +		+/-1.2 mT in-situ environmental magnetic field.
> \ No newline at end of file

[Severity: Low]
The file is missing a trailing newline at end of file, which triggers a
checkpatch MISSING_EOF_NEWLINE warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-iio-mag-ic=
t1531x-v1-0-e64942d73e49@tdk.com?part=3D5
