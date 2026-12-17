Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482850;
	b=IaI0qBtWT9Mcegt/vAQhVbW8a4fnc4tGxGu8lELxL1MNGNe+ijfXBmSinmpKqvDUKfii
	 tQ9gw948RqNFG9NyONozgultkdJ+1hyyoxRQPn6WqbFGsonErByZ53SJfpiKmKvJKtCRd
	 5qb1xQQOgd6h60w1u3SKMRWm3evvqv5r2hhXcpP+soZ9ztsy70f9xRHZ/rZC9X92rqy6O
	 dlBzxhy0iTFC0ZVN0eFxCWqWHpr8pVFf2KkMkhl6t+esAKYoKghpfsJ6KQrcc8J33av6B
	 +zU9Els0CU+pCvR8uhvJzdYZm1AnEAQOp6ndBQqY+9LKd6lSTbyUi0SWBhORRyBDzjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482850;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XMMtoR5jVMxz28Cm6UPvKCRaHqGbTyw7RfIfJx+m5ns=;
	b=pxmMqIKMQkLuWM8hycxxcHAeuIwYUVQEANs9FIkooJzZNF09SnSn0natk3vweqqIcGQZ
	 KqVNe4dlpwjm4qeQAIjKAHcMA/SWVkwo5+9SyVd/cQTsCLzbGRjneOvhzL5p1/cJ6SZrS
	 5aA+Z3l7ohr6T0uWah371FHI4u2o2RG6J+sdn5Y/pHahYahTxn9BM+sVfFMsjSH5wEnjJ
	 WgylDB0yTF9jumTiwV6ENf4pGaOEYYtqTuk1WRwg8jXavCjQcVgpDnEDK45iWY7SFoIOS
	 zyMSg/5dTcSUMVqKfaT47D6SCzQotgH7WspODtsZnmjSxwp5sX4frc6xPLxCWYAlg4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yk8pmshP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18B5606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 04:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yk8pmshP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 343EE1F00936;
	Thu, 17 Dec 2026 04:47:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797482850;
	bh=XMMtoR5jVMxz28Cm6UPvKCRaHqGbTyw7RfIfJx+m5ns=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yk8pmshPO8fZby3ucoxpVTuhym/q9PSYezAPlLklOmQImKhG3HP7Zmb6cyi4scz8O
	 OzxLJNmRRE05ekdQumC9aL8rBAwu29FZlsGMyohjHlDjvBEV/Q0C71NKSN0OKfHufN
	 lthtS26rRsXNTR0w9Und/Gc7V3+/BCIa+1FIdQBhx2mAgcWLcwtkZ1pntyEhSu2fM3
	 s7YPXFASPaGGuSYD6sw/NU5jPsvbL/VjV0kjWbOINb3yS4yryQJR8QxHOwAfJ/5+/2
	 O0qH1mYvMolS7XDpEV0wU7zk6Z85Mx5j7uvk3yTYmM5Dp1yxAsqeaNTQEjtpSfWZQF
	 LvlDw3b192QzA==
Message-ID: <sashiko-outbox-274476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akhilesh Patil" <akhilesh.patil@linux.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <5f4aba345d31d288ca2ac26354c3cb0e228a4908.1797475662.git.akhilesh.patil@linux.dev>
References: <cover.1797475662.git.akhilesh.patil@linux.dev>
 <5f4aba345d31d288ca2ac26354c3cb0e228a4908.1797475662.git.akhilesh.patil@linux.dev>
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
Date: Thu, 17 Dec 2026 04:47:29 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] iio: chemical: acd10: race and buffer corruption in
  acd10_serdev_transfer()
- [Medium] iio: chemical: acd10: spurious complete() in
  acd10_receive_buf() when idle
- [Medium] iio: chemical: acd10: missing frame header sync in
  acd10_receive_buf()
- [Low] iio: chemical: acd10: unused ACD10_CMD_CAL with unsupported TX
  payload
--

commit 0a04ee3214d49c41c3f9244d0920d337ffa85987
Author: Akhilesh Patil <akhilesh.patil@linux.dev>

iio: chemical: acd10: Add driver for ACD10 CO2 sensor

This commit adds an IIO serdev driver for the Aosong ACD10 CO2 gas sensor,
supporting CO2 readings, software revision queries, and instrument number
reporting over UART.

> diff --git a/drivers/iio/chemical/acd10.c b/drivers/iio/chemical/acd10.c
> new file mode 100644
> index 0000000000000..8a290974d4d23
> --- /dev/null
> +++ b/drivers/iio/chemical/acd10.c

[ ... ]

> +	[ACD10_CMD_CAL] =3D {
> +		.cmd_code =3D 0x03,
> +		.tx_frame_len =3D 7,
> +		.tx_data_len =3D 2,
> +		.rx_frame_len =3D 5,
> +	},

[Severity: Low]
As reported by Jonathan Cameron on v1 [1], should ACD10_CMD_CAL be dropped
until calibration support is implemented?  Nothing references it, and
acd10_serdev_transfer() has no way to populate its two TX payload bytes, so
calling it would transmit stale bytes from drv_state->buf[4..5].

[ ... ]

> +	/* Prepare transmit buffer along with checksum and send over serial */
> +	drv_state->buf[ACD10_FRAME_START_IDX] =3D ACD10_FRAME_START;
> +	drv_state->buf[ACD10_FRAME_FIXED_CODE_IDX] =3D ACD10_FRAME_FIXED_CODE;
> +	drv_state->buf[ACD10_FRAME_DATA_LEN_IDX] =3D cmd_info[cmd].tx_data_len;
> +	drv_state->buf[ACD10_FRAME_CMD_CODE_IDX] =3D cmd_info[cmd].cmd_code;
> +	drv_state->buf[cmd_info[cmd].tx_frame_len - 1] =3D
> +		acd10_get_checksum(drv_state->buf, cmd_info[cmd].tx_frame_len);
> +	drv_state->buf_idx =3D 0;
> +	drv_state->rx_expected_len =3D cmd_info[cmd].rx_frame_len;
> +	reinit_completion(&drv_state->buf_ready);
> +
> +	ret =3D serdev_device_write(serdev, drv_state->buf, cmd_info[cmd].tx_fr=
ame_len,
> +				  ACD10_SERDEV_TIMEOUT);
> +	if (ret < 0)
> +		return ret;
> +	if (ret !=3D cmd_info[cmd].tx_frame_len)
> +		return -EIO;
> +
> +	/* Wait till we receive expected number of bytes for sent cmd */
> +	ret =3D wait_for_completion_interruptible_timeout(&drv_state->buf_ready,
> +							ACD10_SERDEV_TIMEOUT);
> +	if (ret < 0)
> +		return ret;
> +	if (!ret)
> +		return -ETIMEDOUT;

[Severity: High]
Can acd10_serdev_transfer() race with acd10_receive_buf() and corrupt the
shared drv_state->buf and RX state?

drv_state->lock is held by acd10_serdev_transfer(), but acd10_receive_buf()
runs asynchronously from ttyport_receive_buf() without any driver lock.  In
addition, all four early error returns leave rx_expected_len non-zero, and
rx_expected_len is armed before reinit_completion() and before
serdev_device_write() finishes reading drv_state->buf.

CPU0 (acd10_serdev_transfer)    CPU1 (ttyport_receive_buf)
wait_for_completion_...()
  returns -ERESTARTSYS
  (rx_expected_len left > 0)
next acd10_serdev_transfer():
  fill TX frame in buf[]
                                acd10_receive_buf()
                                  buf[buf_idx++] =3D data[i]  <-- corrupts =
TX
  rx_expected_len =3D ...
  reinit_completion(&buf_ready)
  serdev_device_write(..., buf)

An unprivileged user reading the world-readable in_concentration_co2_raw
attribute can interrupt wait_for_completion_interruptible_timeout() with a
signal during the 1200-baud reply (~75-125 ms).  Delayed bytes then corrupt
the next transfer's TX frame or checksum, can race complete() against
reinit_completion() to lose wakeups, and can underflow the u8
rx_expected_len or saturate buf_idx so subsequent transfers time out.

Using a separate TX buffer, guarding the RX state and completion arming with
a dedicated inner lock shared with acd10_receive_buf(), calling
reinit_completion() before arming rx_expected_len, and resetting
rx_expected_len and buf_idx on all error paths would close these races.

[ ... ]

> +static size_t acd10_receive_buf(struct serdev_device *serdev,
> +				const u8 *data, size_t len)
> +{
> +	struct iio_dev *indio_dev =3D serdev_device_get_drvdata(serdev);
> +	struct acd10_state *acd10 =3D iio_priv(indio_dev);
> +	size_t consume;
> +
> +	consume =3D min3(len, acd10->rx_expected_len, sizeof(acd10->buf) - acd1=
0->buf_idx);
> +	for (unsigned int i =3D 0; i < consume; i++)
> +		acd10->buf[acd10->buf_idx++] =3D data[i];
> +
> +	acd10->rx_expected_len -=3D consume;
> +
> +	if (acd10->rx_expected_len =3D=3D 0) {
> +		acd10->buf_idx =3D 0;
> +		complete(&acd10->buf_ready);
> +	}

[Severity: Medium]
Can an idle or trailing RX byte trigger a spurious complete() on
acd10->buf_ready?

When rx_expected_len is already 0, consume evaluates to 0 and execution sti=
ll
enters the rx_expected_len =3D=3D 0 branch:

CPU0 (acd10_serdev_transfer)    CPU1 (acd10_receive_buf)
                                rx_expected_len =3D=3D 0 (stray byte)
                                consume =3D 0
                                enters if (rx_expected_len =3D=3D 0)
rx_expected_len =3D rx_frame_len
reinit_completion(&buf_ready)
serdev_device_write(...)
wait_for_completion_...()
                                buf_idx =3D 0
                                complete(&buf_ready)  <-- premature wakeup

acd10_serdev_transfer() then wakes with zero response bytes received while
rx_expected_len is still non-zero, validating stale or concurrently
overwritten drv_state->buf contents and returning -EIO or bad data.
Returning early under a shared lock when rx_expected_len =3D=3D 0 would pre=
vent
this.

> +
> +	return len;
> +}

[Severity: Medium]
Can an interrupted read or stray UART byte leave acd10_receive_buf()
persistently out of frame sync?

acd10_receive_buf() copies incoming bytes blindly without scanning for the
0xFE 0xA6 frame header (ACD10_FRAME_START, ACD10_FRAME_FIXED_CODE) and
always returns len, discarding surplus bytes.  If a read of
in_concentration_co2_raw is interrupted by a signal mid-response and
immediately retried, the remaining 1200-baud bytes land at the start of
acd10->buf and shift the new response.

acd10_serdev_transfer() then wakes early, rejects the shifted header with
-EIO, and leaves the tail of the new response in flight to shift the next
retry in a loop until the UART line goes idle.  Synchronizing on the frame
start sequence in acd10_receive_buf() would allow automatic recovery.

[1] https://lore.kernel.org/r/20261122192823.6a3430e6@jic23-hlaptop

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797475662.gi=
t.akhilesh.patil@linux.dev?part=3D2
