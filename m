Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797082576;
	b=wvraAxaA3mMDWYYnSixLb0zRAXjsXZatf65WDqy/ejFt95gwhZ5K6YqTAbpjubgq30Tt
	 4BcIWWDAl5AzDlFwlnqNKsjZRUgZaRdIKaplgcB2PB78if07hTMgd52jch2E+0YhSB8C/
	 v5n3dzLnTx3gWR4ib282gin3INCwIELsg5PcQrE/A4NEm7lUaHjmRGTwALOzeWBj96Epu
	 PyZJF8c/co+fbCR8KWjWaVpSRnrxfrlpXQrIydbbDqxwP3+nH6IKUWJMULKzXzWNqw5/o
	 AVT+JNcJsNL7/ESVaYajlDVnxa+lPHWryni+y6fers/+MjVL1lC0VJyoTqS10tE66Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082576;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P2AAmwwfJ2otoD6cKkvkJx7pMoweec+Ina+1n1aA0lg=;
	b=KUfEFjZ7JYYGLTZ09e9+uFQx//s1roDf5cOXpkPVcHEiYk0rAYQ19cNSSsakRh/Ns7VR
	 bhzR/Cxp1prWFnTSAJu/9m6T2Kpgvo8z5SXjZPDLKuMyQ/xqZpfJTIMtEP65JmtBkRU5V
	 1p8HMoVR7NpYwadyPUUePkkYycOMFlbhrIVW7AhDB92LYFO2kcPvswSaQB3eA679jZf78
	 +qt2EyetP/5F/Tn0PSHc/ANsuQDZkR/IW8DquAecghH47chvPQ8xCFOvSOLaBv8xFFzl7
	 rsgz3/OpLt2KOfDnMv2nZHfYlJ2bYo9y7n35l6hAOSCwiHqqMRH457dZ2UQvFpdrKog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Toh3U87/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE848606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 13:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Toh3U87/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 364E61F00936;
	Sat, 12 Dec 2026 13:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082576;
	bh=P2AAmwwfJ2otoD6cKkvkJx7pMoweec+Ina+1n1aA0lg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Toh3U87/oKo5qm5I2cDkcl3Y8mF+i+rK3vvwhcajGrsAJhOAMtnY+EayCn1Rll+Cj
	 sWYJ0LjttjZfij9804ir9thqKo5TIj2DcBArcUeAQRo5ycfBxIyPO+uH/8J8tnkxsR
	 JlmoLW2130im2HoIWE/Hmqk3N5liUCHkpNAo3szCPGbAaFrajwAeRchYrXsDhvw0Uh
	 WEYCkt+LY7XmdHJDANhSNSLcehjRm9mBoZkWJBhpehhuFR4iy50yN5wWGdjcA1HatA
	 J9AbyfABUllOAJ+T2tg5Iy8m5GYIzcEUWAgxdWZZ6j/hyzpFJQevjsVVFHHE+Aogge
	 GEo3XYE8S6aXA==
Message-ID: <sashiko-outbox-265594@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] iio: imu: Add driver for QST QMI8658C
Reply-To: sashiko-reviews@lists.linux.dev
To: NanamiKite <nanami@yosoro.hk>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-qmi8658-v2-v2-2-05e7dc8d1a7d@yosoro.hk>
References: <20261212-qmi8658-v2-v2-0-05e7dc8d1a7d@yosoro.hk>
 <20261212-qmi8658-v2-v2-2-05e7dc8d1a7d@yosoro.hk>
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
Date: Sat, 12 Dec 2026 13:36:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iio: imu: qmi8658_read_raw_val() loses read-to-clear STATUS0
  bits on poll
- [Low] iio: imu: qmi8658: missing precious_table for read-to-clear
  STATUS0
--

commit 2d35b29c3e5cdb294556cfd1a3e151c7cbd4958a
Author: NanamiKite <nanami@yosoro.hk>

iio: imu: Add driver for QST QMI8658C

This commit adds an I2C IIO driver for the QST QMI8658C 6-axis IMU,
supporting direct-mode reads of accelerometer, gyroscope, and die
temperature channels along with scale, shared 6DOF ODR, and mount-matrix
configuration.

Link: https://www.qstcorp.com/upload/pdf/202210/13-52-27%20QMI8658C%20Datas=
heet%20Rev%20A%20%281%29.pdf # [1] datasheet

> diff --git a/drivers/iio/imu/qmi8658.c b/drivers/iio/imu/qmi8658.c
> new file mode 100644
> index 0000000000000..e7ad4a2e7740f
> --- /dev/null
> +++ b/drivers/iio/imu/qmi8658.c
> @@ -0,0 +1,636 @@

[ ... ]

> +static const struct regmap_config qmi8658_regmap_config =3D {
> +	.reg_bits =3D 8,
> +	.val_bits =3D 8,
> +	.max_register =3D QMI8658_REG_RESET,
> +	.cache_type =3D REGCACHE_MAPLE,
> +	.rd_table =3D &qmi8658_rd_table,
> +	.wr_table =3D &qmi8658_wr_table,
> +	.volatile_table =3D &qmi8658_volatile_table,
> +};

[Severity: Low]
Should qmi8658_regmap_config define a precious_table for
QMI8658_REG_STATUS0?

QMI8658_REG_STATUS0 is readable in qmi8658_rd_ranges and is read-to-clear,
so regmap debugfs dumps read it without data->lock and clear ADA and GDA.
Racing with the initial poll in qmi8658_read_raw_val() can delay readiness
or fail the first raw read with -ETIMEDOUT.

Marking QMI8658_REG_STATUS0 (and QMI8658_REG_STATUSINT if also
read-to-clear) in precious_table keeps debugfs from reading them.

[ ... ]

> +static int qmi8658_read_raw_val(struct qmi8658_data *data,
> +				const struct iio_chan_spec *chan, int *val)
> +{
> +	__le16 raw;
> +	int ret;
> +
> +	guard(mutex)(&data->lock);
> +
> +	if (!data->ready) {
> +		unsigned int status;
> +
> +		/*
> +		 * Wait once for both sensors to produce their first sample
> +		 * after probe; STATUS0 is read-to-clear, so hold data->lock
> +		 * and do not re-poll on subsequent reads.
> +		 */
> +		ret =3D regmap_read_poll_timeout(data->regmap, QMI8658_REG_STATUS0,
> +					       status,
> +					       (status & QMI8658_STATUS0_DATA_READY) =3D=3D
> +					       QMI8658_STATUS0_DATA_READY,
> +					       QMI8658_READY_POLL_US,
> +					       QMI8658_READY_TIMEOUT_US);
> +		if (ret)
> +			return ret;
> +
> +		data->ready =3D true;
> +	}

[Severity: Medium]
Can this poll lose read-to-clear STATUS0 bits when ADA and GDA assert in
different poll intervals?

regmap_read_poll_timeout() overwrites status on each iteration and checks
for both bits at once.  Because poll_timeout_us() sleeps as little as
2.5 ms for QMI8658_READY_POLL_US (10 ms), polls run faster than the sample
period at the default 224.2 Hz (4.46 ms) and lower ODRs.

If one sensor becomes ready first, a poll reads and clears its bit while
the other is still 0, then discards it before the next poll sees the
second bit.  This can hold data->lock for 500 ms, fail with -ETIMEDOUT,
and leave data->ready false so later reads stall again.

Accumulating observed bits across iterations (such as seen |=3D status)
would preserve ready bits cleared by earlier reads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-qmi8658-v2=
-v2-0-05e7dc8d1a7d@yosoro.hk?part=3D2
