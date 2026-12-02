Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214806;
	b=EizXXKoEHDJQTPgJA5slCFwNymXW/W5+RtqcEEmmBjy6ZC1nV8c90e/StNnY7kiICPKH
	 cjCbGVgHNO6KCsvsDjZpVueenS2//WLe7gmEBGJtr6KEzuzhjSN/W7h5tTZxZREIc/rX1
	 LudwAGwUX0WxS5+Df8aIxvGx9d2EujHO4dXYw9+mxZHeMIw2xXRW/wiNVi9FCQFWwg+Cz
	 vA9wFHze8F577XtaAOSX+XGMfp/exH3ZoUZNQ0AUbzuKJCAL87dw/vt/o6AVkbZ4qYt0R
	 tcwkEmQuK3TmQN/oGzZsegzbmXBFm9YlMdgX4mx3HIap3BGrUx/XlH2mrB1YoWIJDIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214806;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=B2LcLH6dZcQ+AjEwV2J5LrjW4fdd7+1FW1HctIyEoGs=;
	b=B3wgjWjSg6I1uGJjdPyJtuRqmoCF5th7tuTCDxf893PT0Fdm1FfhNLLObdmWmgArvygK
	 tYiAqYktIZW5P1qHfmbSp2EgHKUUSj4akcPiFshLPCprEHjWZP/9nAaXjidtpiR45GPOT
	 LFlTPTLc7qWIZhwuV+xnT5P9ebWxpXXnGnG1Yo+Qew70lexpzVg3b+Gzl9Ln81E2uft2x
	 oQ464qQoY51KJhoUJYtMhcdpok9/fU5uIenXB/YsD5wN5b4ZVf16Fb+7mLqRnAWKjRoyG
	 LmJ0w+zkRIStq+v71QsuT7mH9gN5uCIr6a3CGRcG9pb+6EUzzb+zMEzBxWzqY6wW/zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iegF3DJM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283C3606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 12:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iegF3DJM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A844D1F00893;
	Wed,  2 Dec 2026 12:33:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796214805;
	bh=B2LcLH6dZcQ+AjEwV2J5LrjW4fdd7+1FW1HctIyEoGs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iegF3DJM7zq7iu4S8yVKhSCQ1SBMsu/q31H8myHj0nAGSnwVkD3BV+2cmFEmbyu1U
	 nzk71ekGOuQB4CjFfHPBP9mAlnsm3N3Bg7vSZwIwZRh/M28KiJT52KlFxHznoZfLq2
	 sMlTaGF/lL4czncViVRvrzBCJMFNmdEReu72YsI3ubnA9K9crXw4SrbQ5R7xPh1j4/
	 pgjVXoxSu6xlndWtBZFWB82Y261kUypZsZA9/TV0PXAFOriWcwICYJLSpdDGW++foH
	 JNLvRsyBjtCHVbqptVnU7oxqYhmMKHC0bQA8IV1xXLMog5MJyfXLmaeV/KIH7EcVP9
	 OstX5ygyDLdlQ==
Message-ID: <sashiko-outbox-245727@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akhilesh Patil" <akhilesh.patil@linux.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <8aad2c61de154bd9ffc82aa94747da6fa8333687.1796211342.git.akhilesh.patil@linux.dev>
References: <cover.1796211342.git.akhilesh.patil@linux.dev>
 <8aad2c61de154bd9ffc82aa94747da6fa8333687.1796211342.git.akhilesh.patil@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 12:33:25 +0000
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
- [Medium] iio: chemical: acd10: shared TX/RX buffer race in
  acd10_serdev_transfer()
--

commit 0d5d850b993452ce98f539b196f7b69e4ad1b6e8
Author: Akhilesh Patil <akhilesh.patil@linux.dev>

iio: chemical: acd10: Add driver for ACD10 CO2 sensor

This commit adds an IIO driver for the Aosong ASAIR ACD10 CO2 sensor
using the serdev UART interface.

> diff --git a/drivers/iio/chemical/acd10.c b/drivers/iio/chemical/acd10.c
> new file mode 100644
> index 0000000000000..a77dde636ea74
> --- /dev/null
> +++ b/drivers/iio/chemical/acd10.c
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
Can an interrupted or timed-out transfer leave drv_state->rx_expected_len
non-zero and allow acd10_receive_buf() to race on the shared drv_state->buf
during the next transfer?

At 1200 baud, a 9-byte response takes around 75 ms to arrive.  If
wait_for_completion_interruptible_timeout() is interrupted by a signal
(or times out) while the response is in flight, acd10_serdev_transfer()
returns without resetting drv_state->rx_expected_len:

CPU0                              kworker (tty flip buffer)
acd10_serdev_transfer()
  rx_expected_len =3D 9
  serdev_device_write(...)
  wait_for_completion...()
    -> -ERESTARTSYS

acd10_serdev_transfer()
  buf[0] =3D ACD10_FRAME_START
  ...
                                  acd10_receive_buf()
                                    buf[buf_idx++] =3D data[i++]
  buf[4] =3D acd10_get_checksum(buf)
  serdev_device_write(buf)        <-- sends corrupted TX frame

Because acd10_receive_buf() does not take drv_state->lock and shares
drv_state->buf with the transmit path, late bytes from the previous
response overwrite the outgoing frame or shift the receive buffer of subseq=
uent
transfers out of alignment.

In addition, in acd10_receive_buf(), if an unexpected byte arrives when
drv_state->rx_expected_len is already 0, the while loop does not run, but
the if (drv_state->rx_expected_len =3D=3D 0) check still calls
complete(&drv_state->buf_ready).  And in acd10_serdev_transfer(),
drv_state->rx_expected_len is armed before reinit_completion() and
serdev_device_write(), so a completion that fires before
reinit_completion() is lost.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796211342.gi=
t.akhilesh.patil@linux.dev?part=3D2
