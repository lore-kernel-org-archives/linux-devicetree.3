Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963128;
	b=vIeOrSOBgiXbUioRpyHLyg6uIA5wTZNZEbY9bRAexG/LtubdsNjU3FDVMzpu1hdFCupH
	 wjcNlwuDCQ94+BmmZF28dKr2eL+/ho9CyhZhkNCtnXvs3EwuGhHIjJnyQ1RI2dQfL+PEp
	 pssJcraSuPiO6rIcqqXGnFKlfOJDx8+eAyLfc/BK9qgtq7qXYINm21KgPiNAdMoJ413x+
	 H9UQBISY4Lsi+ClxHSKk5370fPaIAyuXN1t8i2Sdj6aQUiHCoHt9cA/yk/cWa4rETp4ZW
	 TOc/rHh8p87oE2b5fCPyHI9GGk20ND85BujqA2S+jpsXK5JA8ml48gn/uxQJAMppHhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963128;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Mwefv/udmOr8p59t6YzwniWcfu31vQScsy2GxjhfPvo=;
	b=GFL2M2Zq/XARDGYGDdcSa/S+BqUtBV0YTTUMaURHgB44Pz9IeS4xU0Tlz98O0k97wYEx
	 EHdDELFO86X65UwlG9ISNjDU+pHnDTqdEd4K3mh4Rr5cd9OSDUaZ38W7VFgIPbru0yaMY
	 Fq6VCaD5tg+sAwPz1hgpHqvp7am/Gl0bd0bFED+M9WKGa/Dtc4GKFiQW0yADSLBUqxe95
	 ARt2ig3ePKPT7indvE5a5jicrOhopA3AJ0d+sAVOlSZLrYjCv7d0DhsIVn7o2VZI4UoKs
	 o39U/eZsHuDoRbm3jyk9/dgj67xA0r4Gswher7a0nITJOgWE7naeANpd/sqOj+QbtqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQEawAWx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6285B606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 04:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQEawAWx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 124E81F00A04;
	Fri, 11 Dec 2026 04:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796963128;
	bh=Mwefv/udmOr8p59t6YzwniWcfu31vQScsy2GxjhfPvo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DQEawAWxisWK7bp+32WwxwnVbqi00KUFVGGGEvaR9yb3A6/x0vv0EFHKE+6CxpdD6
	 IiP5bCBNP9Pp9Yb/XKmr8dl390aGjlGeJp/kbJ3mPhLTnKvs5h2OTU9ktLU1ti9hib
	 06n6u9Wsf/IkSfsgJc/rBQ+ZIC33iP15qIj3I5UGwm1MihrE+4Yyq1yNhLIuVCMMyb
	 2nakvDJzhH3cGBU1q5JGB90QFK7Ua7WTL1sR7KnJg4/hXcouVAHxtNWwH2vF1MfppW
	 SiLiPzFitkyh1KFRjTXpzS+WIjT7cs3lASu5BCi8c0OPVUWKfn2wGEt5lj2UOpY25E
	 7shAg5Z34aLTQ==
Message-ID: <sashiko-outbox-262571@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akhilesh Patil" <akhilesh.patil@linux.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <64775cd3c3b72d532c7029a840ecfbc652a6c162.1796958812.git.akhilesh.patil@linux.dev>
References: <cover.1796958811.git.akhilesh.patil@linux.dev>
 <64775cd3c3b72d532c7029a840ecfbc652a6c162.1796958812.git.akhilesh.patil@linux.dev>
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
Date: Fri, 11 Dec 2026 04:25:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] iio: chemical: acd10: race and buffer corruption in
  acd10_serdev_transfer()
- [Medium] iio: chemical: acd10: spurious or lost completion in
  acd10_receive_buf()
--

commit 7700d3fd31087fd8600bf7790767fa0a39044d13
Author: Akhilesh Patil <akhilesh.patil@linux.dev>

iio: chemical: acd10: Add driver for ACD10 CO2 sensor

This commit adds a serdev-based IIO driver for the Aosong ACD10 CO2 sensor
over UART, supporting CO2 concentration reads as well as software revision
and instrument number queries.

> diff --git a/drivers/iio/chemical/acd10.c b/drivers/iio/chemical/acd10.c
> new file mode 100644
> index 0000000000000..4f13c4e715a92
> --- /dev/null
> +++ b/drivers/iio/chemical/acd10.c
> @@ -0,0 +1,384 @@

[ ... ]

> +static int acd10_serdev_transfer(struct acd10_state *drv_state, enum acd=
10_cmds cmd)
> +				 __must_hold(&drv_state->lock)
> +{
> +	struct serdev_device *serdev =3D drv_state->serdev;
> +	struct device *dev =3D &serdev->dev;
> +	int ret;
> +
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
Can acd10_receive_buf() race with acd10_serdev_transfer() and corrupt
drv_state->buf?

drv_state->lock only serializes process-context callers.  acd10_receive_buf=
()
runs asynchronously from the TTY flip-buffer workqueue without a shared lock
and writes into the same drv_state->buf used for TX.

rx_expected_len is armed before serdev_device_write() and is never cleared
when a write fails, times out, or is interrupted by a signal during a sysfs
read through acd10_read_raw().  Delayed response bytes from an aborted
transfer then overwrite drv_state->buf while the next transfer is building
or transmitting its command frame:

CPU0 (acd10_read_raw)             CPU1 (kworker / acd10_receive_buf)
acd10_serdev_transfer()
  rx_expected_len =3D 9
  serdev_device_write(...)
  wait_for_completion_...()
  <signal -> -ERESTARTSYS>
  (rx_expected_len still 9)
acd10_serdev_transfer()
  drv_state->buf[0..4] =3D tx_cmd   drv_state->buf[buf_idx++] =3D data[i++]
  serdev_device_write(buf, ...)     <-- overwrites TX frame in buf

In addition, updating buf_idx and rx_expected_len without a lock or ordering
lets acd10_receive_buf() advance buf_idx before rx_expected_len is updated.
If buf_idx + rx_expected_len exceeds sizeof(drv_state->buf), the copy loop
stops early without calling complete(), stalling the transfer until
-ETIMEDOUT.

Using separate TX and RX buffers, synchronizing rx_expected_len, buf_idx,
and the RX buffer with a spinlock, and clearing rx_expected_len to 0 on all
error, signal, and timeout paths would avoid these races.

[ ... ]

> +static size_t acd10_receive_buf(struct serdev_device *serdev,
> +				const u8 *data, size_t len)
> +{
> +	struct iio_dev *indio_dev =3D serdev_device_get_drvdata(serdev);
> +	struct acd10_state *drv_state =3D iio_priv(indio_dev);
> +	size_t consume =3D len;
> +	int i =3D 0;
> +
> +	while (drv_state->rx_expected_len && consume > 0 &&
> +	       drv_state->buf_idx < sizeof(drv_state->buf)) {
> +		drv_state->buf[drv_state->buf_idx++] =3D data[i++];
> +		consume -=3D 1;
> +		drv_state->rx_expected_len -=3D 1;
> +	}
> +
> +	if (drv_state->rx_expected_len =3D=3D 0) {
> +		drv_state->buf_idx =3D 0;
> +		complete(&drv_state->buf_ready);
> +	}
> +
> +	return len;
> +}

[Severity: Medium]
Does a stray or trailing UART byte trigger a spurious
complete(&drv_state->buf_ready) here?

When rx_expected_len is already 0 on entry (for example from idle line noise
or a trailing byte after a response), the loop does not run, yet the check
after it still resets buf_idx to 0 and calls complete(&drv_state->buf_ready=
).
If this overlaps with acd10_serdev_transfer() arming a new transfer, the
wait wakes immediately and validates stale or TX bytes in drv_state->buf:

CPU0 (acd10_serdev_transfer)      CPU1 (kworker / acd10_receive_buf)
                                  rx_expected_len =3D=3D 0 (skips loop)
rx_expected_len =3D rx_frame_len
reinit_completion(&buf_ready)
                                  buf_idx =3D 0
                                  complete(&buf_ready)  <-- premature wakeup
serdev_device_write(...)
wait_for_completion_...()
  returns immediately with stale buf

Conversely, because acd10_serdev_transfer() sets rx_expected_len before
calling reinit_completion(&drv_state->buf_ready), delayed bytes that finish
between those two lines have their completion cleared right away, causing
the wait to time out with -ETIMEDOUT.

Calling reinit_completion() before arming rx_expected_len under the RX lock,
and only calling complete() when rx_expected_len transitions from non-zero
to zero, would prevent both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796958811.gi=
t.akhilesh.patil@linux.dev?part=3D2
