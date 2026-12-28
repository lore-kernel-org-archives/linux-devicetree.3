Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436314;
	b=pTk4JU4yVtPAij7pt3m3wOaFfBV93CjI4X8+zzz26sbuUd5gSAnEUmCJnP3OSFsb83ON
	 ieJKEvooMhAPl5jjQkp/6wdL+BM4GchZpFMe2VQ97+IVLCHlCyCGkrJjErYS/cPeyj6Lj
	 gWvaaH5/3YBp1V4cASI5EomTXPKPDs2abBHZAvYP6qrbds9GHx7fwuh+Fbq6d7eigF4Yo
	 R/TF8ryAftw32rS2nCHPbUx8ILfI5AAQe8gMWzi4VJy7N4Tx/Ww/+tLbPbcvlNxeX+Py6
	 XFVKP7Iadv3SLHXvuro37vvg+0eQesjQ+dpD8Fqmgd3PVbrW/1XW9dqf8rqFCGgmEPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436314;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1XIlBDS7tk6IS81mNfpwl594k8Cfwmp2p1Cr9oazWow=;
	b=Sze+zI6SIp2lOLegkznCWLt/nlr3Wkm3BUSZX6p4pth838w6UMruHf8xHTLZW1JpMSQI
	 0G4Me/r0x5m8VseaISb7clykTxTZE9ZwLERw8fSYAiZgcODPXoTTq6ex07ApQrTEle0A7
	 aVPhs2QErtP3+CSyywMBCyP3agNozlg6/GRnpxKTZpNh9HKkd4FEHnehHgiZjPWzr/ySW
	 5bV2om4yI1+EIeBF3d7XZilaMniIyNv9H86/T29p8GM8pOA9eQlt3io8fMJhOT8ehPmlU
	 JtgbH3RyBSpX9KGfYcmHMRN0daQLTg+Nqmie7O5GfK6o9k16ao0Hnjhq7/rdag2Dsxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKrthLv+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042D8606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 05:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKrthLv+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAEE51F000D9;
	Mon, 28 Dec 2026 05:38:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798436313;
	bh=1XIlBDS7tk6IS81mNfpwl594k8Cfwmp2p1Cr9oazWow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kKrthLv+pctZb2k3fEDD48Q0VtUtZ+yIvV3CRn0aDIAmR5psgaq+3sYjU9y2362cG
	 Y425f3mM3fi8e2vJeFSThXzXQQVp80RGAXaJTS9YZ0ZAJ/afNgq+YTGe/JEHhswy/u
	 ZA/5oZzt9bOQp2fbXaHaVxryYxOR3tv5EYOPvfsKC6kUjqzSlD2JKFw96n52/e4IRt
	 oQoh7h0M7N4oji7WxhE0GjpmX0Eh4U0NcoucahpsjPY3tv8/1m1iHWDTo7EiqyD4lD
	 2t7PTLKFYNFC1U812/6q08BaGZPc33dgIaqqyN9N5fZc8bkY7C0gzEHzh3b8bPV8d5
	 6tGbpM1FHhMdw==
Message-ID: <sashiko-outbox-290004@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akhilesh Patil" <akhilesh.patil@linux.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <0d8f1a6f099fe67a513865cb16a75e7911515f69.1798434146.git.akhilesh.patil@linux.dev>
References: <cover.1798434146.git.akhilesh.patil@linux.dev>
 <0d8f1a6f099fe67a513865cb16a75e7911515f69.1798434146.git.akhilesh.patil@linux.dev>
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
Date: Mon, 28 Dec 2026 05:38:31 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] iio: acd10: unsynchronized TX/RX buffer and missing RX disarm
  on error
- [Medium] iio: acd10: spurious buf_ready completion on idle bytes in
  acd10_receive_buf()
- [Medium] iio: acd10: missing SOF framing sync in acd10_receive_buf()
- [Medium] iio: acd10: hardcoded SWREV length and weak DATA_LEN check
- [Low] iio: acd10: missing INDIO_DIRECT_MODE initialization in
  acd10_probe()
- [Low] iio: acd10: unused ACD10_CMD_CAL lacks TX payload handling
- [Low] iio: acd10: missing power-on delay after enabling vcc in
  acd10_probe()
--

commit 3722295cda1d991d9e3eecd34e57a1a7aab82edf
Author: Akhilesh Patil <akhilesh.patil@linux.dev>

iio: chemical: acd10: Add driver for ACD10 CO2 sensor

This commit adds an IIO serdev driver for the Aosong ACD10 CO2 sensor,
supporting CO2 concentration readings as well as software revision and
instrument number queries over UART.

> diff --git a/drivers/iio/chemical/acd10.c b/drivers/iio/chemical/acd10.c
> new file mode 100644
> index 0000000000000..4670a66ebea06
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
until calibration support is implemented?  It has no callers, and
acd10_serdev_transfer() never populates the 2-byte TX payload, so invoking =
it
would transmit stale bytes from acd10->buf[4..5].

> +	[ACD10_CMD_READ_SWREV] =3D {
> +		.cmd_code =3D 0x1E,
> +		.tx_frame_len =3D 5,
> +		.tx_data_len =3D 0,
> +		/*
> +		 * Note: datasheet says SW rev response is D1-D11 with D11 reserved.
> +		 * However, sensor actually sends only D1-D10 (10 bytes).
> +		 * Hence, rx_frame_len is 15 and not 16.
> +		 */
> +		.rx_frame_len =3D 15,
> +	},

[Severity: Medium]
Will hardcoding .rx_frame_len =3D 15 fail probe on datasheet-compliant sens=
ors?
If a sensor sends the documented 16-byte software revision frame (D1-D11),
acd10_receive_buf() stops at 15 bytes, checksum verification fails with -EIO
in acd10_get_sw_rev(), and the 16th byte remains unconsumed on the UART.

In addition, acd10_serdev_transfer() only checks buf[ACD10_FRAME_DATA_LEN_I=
DX]
against ACD10_FRAME_DATA_LEN_MAX instead of verifying the header payload
length for the issued command before acd10_read_raw() and
acd10_get_instrument_num() read fixed offsets.  Using the header's data len=
gth
byte bounded by per-command expected lengths (e.g. 10..11 for SWREV) handles
both revisions and validates response payloads.

[ ... ]

> +	/* Prepare transmit buffer along with checksum and send over serial */
> +	acd10->buf[ACD10_FRAME_START_IDX] =3D ACD10_FRAME_START;
> +	acd10->buf[ACD10_FRAME_FIXED_CODE_IDX] =3D ACD10_FRAME_FIXED_CODE;
> +	acd10->buf[ACD10_FRAME_DATA_LEN_IDX] =3D cmd_info[cmd].tx_data_len;
> +	acd10->buf[ACD10_FRAME_CMD_CODE_IDX] =3D cmd_info[cmd].cmd_code;
> +	acd10->buf[cmd_info[cmd].tx_frame_len - 1] =3D
> +		acd10_get_checksum(acd10->buf, cmd_info[cmd].tx_frame_len);
> +	acd10->buf_idx =3D 0;
> +	acd10->rx_expected_len =3D cmd_info[cmd].rx_frame_len;
> +	reinit_completion(&acd10->buf_ready);
> +
> +	ret =3D serdev_device_write(serdev, acd10->buf, cmd_info[cmd].tx_frame_=
len,
> +				  ACD10_SERDEV_TIMEOUT);
> +	if (ret < 0)
> +		return ret;
> +	if (ret !=3D cmd_info[cmd].tx_frame_len)
> +		return -EIO;
> +
> +	/* Wait till we receive expected number of bytes for sent cmd */
> +	ret =3D wait_for_completion_interruptible_timeout(&acd10->buf_ready,
> +							ACD10_SERDEV_TIMEOUT);
> +	if (ret < 0)
> +		return ret;
> +	if (!ret)
> +		return -ETIMEDOUT;

[Severity: High]
Can acd10_receive_buf() race with acd10_serdev_transfer() on the shared
acd10->buf and RX tracking fields?

acd10_serdev_transfer() holds acd10->lock, while acd10_receive_buf() runs
asynchronously from tty flush_to_ldisc() without any shared lock.  If an
unprivileged reader interrupts a world-readable in_concentration_co2_raw re=
ad
during the >110 ms 1200-baud transfer, the error path returns -ERESTARTSYS
without disarming rx_expected_len:

CPU0 (acd10_serdev_transfer)      CPU1 (acd10_receive_buf)
----------------------------      ------------------------
serdev_device_write(...)
wait_for_completion...()
  returns -ERESTARTSYS
  (rx_expected_len still 9)
...next transfer...
acd10->buf[0..4] =3D TX frame
                                  acd10->buf[buf_idx++] =3D data[i]
                                    <-- overwrites TX frame in buf
serdev_device_write(acd10->buf)

Arming rx_expected_len before reinit_completion(&acd10->buf_ready) and
serdev_device_write() also lets incoming bytes complete buf_ready before
reinit_completion() clears it (causing -ETIMEDOUT), or advance buf_idx befo=
re
rx_expected_len is set so the buffer fills and stalls the transfer.  Using a
separate TX buffer, protecting RX state with a dedicated lock shared with
acd10_receive_buf(), calling reinit_completion() before arming rx_expected_=
len,
and disarming rx_expected_len on all error paths avoids these races.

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

[Severity: Medium]
Can a stray byte or leftover tail bytes from an aborted transfer misalign
subsequent frames here?

acd10_receive_buf() copies incoming bytes straight into buf[0] without
synchronizing on the 0xFE 0xA6 start-of-frame marker, and
acd10_serdev_transfer() does not drain stale bytes after a signal interrupt=
ion
or timeout.  Any leading stale byte shifts the next response in acd10->buf,
failing with -EIO while leaving the response's trailing bytes on the wire to
desynchronize later reads; hunting for 0xFE 0xA6 in acd10_receive_buf()
prevents cascading frame shifts.

> +	if (acd10->rx_expected_len =3D=3D 0) {
> +		acd10->buf_idx =3D 0;
> +		complete(&acd10->buf_ready);
> +	}

[Severity: Medium]
Can a stray or trailing UART byte arriving while rx_expected_len is 0 cause=
 a
spurious buf_ready completion?

When rx_expected_len is already 0, consume is 0, yet the check still resets
buf_idx and calls complete(&acd10->buf_ready):

CPU0 (acd10_serdev_transfer)      CPU1 (acd10_receive_buf)
----------------------------      ------------------------
                                  (idle byte, rx_expected_len =3D=3D 0)
                                  if (acd10->rx_expected_len =3D=3D 0)
acd10->rx_expected_len =3D 9
reinit_completion(&buf_ready)
serdev_device_write(...)
wait_for_completion...(&buf_ready)
                                  acd10->buf_idx =3D 0
                                  complete(&acd10->buf_ready)
                                    <-- premature wakeup

Returning early when rx_expected_len =3D=3D 0 under the RX lock prevents wa=
king
wait_for_completion_interruptible_timeout() before the real response arrive=
s.

[ ... ]

> +	indio_dev->name =3D "acd10";
> +	indio_dev->channels =3D acd10_channels;
> +	indio_dev->num_channels =3D ARRAY_SIZE(acd10_channels);
> +	indio_dev->info =3D &acd10_info;

[Severity: Low]
Should acd10_probe() set indio_dev->modes =3D INDIO_DIRECT_MODE before
registering the device?  struct iio_dev documents modes as a driver-initial=
ized
field, and leaving it zero omits direct mode.

[ ... ]

> +	ret =3D devm_regulator_get_enable(dev, "vcc");
> +	if (ret)
> +		return ret;

[ ... ]

> +	ret =3D acd10_get_sw_rev(indio_dev);
> +	if (ret)
> +		return ret;

[Severity: Low]
Does the sensor need a power-on startup delay (or retry) between
devm_regulator_get_enable() and acd10_get_sw_rev()?  On boards with a
switchable vcc-supply regulator, issuing the mandatory UART query immediate=
ly
after enabling power can miss the sensor MCU's UART-ready window and fail
acd10_probe() with -ETIMEDOUT.

[1] https://lore.kernel.org/r/20261122192823.6a3430e6@jic23-hlaptop

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798434146.gi=
t.akhilesh.patil@linux.dev?part=3D2
