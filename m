Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829486;
	b=Rf1ol6wA5Bz3LqvHMuMX+Gcug8aMn0BnjS1g3oR5AbSPWwdPbjbisYDXXffNNVpvemOF
	 IQ/44rhONCYYFZH7GZaC3dWlNUuk4zGM/tnKWtxDDgCtuBfbapCW71HZMKQEWv4jHgXnd
	 AuaGoxwcaQWpjTg9DwvmXJBzMHmgCGoyRtSs3TsAc5yhIswmesuldWFyOVHBOhtRTnINv
	 QqBP0/S56OC1FRm5r4vfGP4jzhNszMb5H0TFTFPbRquhAZ9iVL/BSwZ5dxisV5NmcB51Q
	 Dp5J6goXOwJU3pCWXNM7j3Z6Pf7QKqf0tsQmxzr2uXwPwfAw29N2RF4W4RJ2q8GDjlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829486;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eIWEQhp8A6uUkTmjV5vT0Q/ScH4IhoRAdQFgUmBe3fo=;
	b=khXERudV1lf4lQC8RQiV/bI2snZ+D5JlUILNE3GgpA6cHQBaxiPC8eNcKRDoWd6BoxkQ
	 RIYiStAM/7oMVgFG8xJOFg9/81BerXYPjLJb2uN9cZ2pMaXxCkFJtV3OYVBxA+DLvK1l+
	 28EJLu9avAoN8GSUygt5cQODF290Hn8FlmGQHaURftQRN+mUJU09CQkU9uURp2zp/FQY0
	 U6qy5AblkXXrwDQWRWRmFXld+Rlvc0r3vHES4fyJLT9NN99Zc+Zag+N3sXK8aZJYVNGip
	 sW2/ARf8plBfhPyIkMPJRWBkjrs3ZZ/Jlne7yMF81HpbNyTmLChM35cWKI+FMIYbuEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XV8V6ter;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CEC606A33D
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XV8V6ter
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D46E51F000D9;
	Mon, 21 Dec 2026 05:04:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797829486;
	bh=eIWEQhp8A6uUkTmjV5vT0Q/ScH4IhoRAdQFgUmBe3fo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XV8V6ter1zboNW67MYUnkjTi0vEqiyRmTxP9mOYZDVkAGKcU33n0UpbwHSQUWmDBu
	 kbsDgHY6My9mUc/2Rv83DYPgdf2jr7uunA4BPzCYPOr4hV86p3Y7FZZjXTdQ11IS7K
	 k9NCbNO34P8zsepI/ovS6KIBYuj3bi4FGiYNau1wfuTrjjdCV4Zf1RBLzPklJCSPF/
	 vadRZmK5Fgu4XyFi4TDcQea2XbFucAp2W2XTnJ/aykwkgn1MxZcrr+5EmLLkwNR6Nu
	 y1rC91kKYObpZ7IZBEV3cDyR9zjjwkAHnPa7wG629zPro0m9tINWCP5WuzskMySi0C
	 pYrd6i41NQtFg==
Message-ID: <sashiko-outbox-280947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akhilesh Patil" <akhilesh.patil@linux.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <f75ef280ee53306d084f19822934211c19e59518.1797825470.git.akhilesh.patil@linux.dev>
References: <cover.1797825470.git.akhilesh.patil@linux.dev>
 <f75ef280ee53306d084f19822934211c19e59518.1797825470.git.akhilesh.patil@linux.dev>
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
Date: Mon, 21 Dec 2026 05:04:45 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] iio: chemical: acd10: race and state bugs in serdev TX/RX
  handling
- [Medium] iio: chemical: acd10: missing SOF header sync in
  acd10_receive_buf()
- [Low] iio: chemical: acd10: unused ACD10_CMD_CAL entry lacks TX
  payload support
- [Low] iio: chemical: acd10: RX DATA_LEN not checked against command
  payload length
--

commit 9cb74da466e9877b8ffbd84e5f5d9ddc52bc2071
Author: Akhilesh Patil <akhilesh.patil@linux.dev>

iio: chemical: acd10: Add driver for ACD10 CO2 sensor

This commit adds a serdev-based IIO driver for the Aosong ACD10 CO2 gas
sensor over UART, supporting CO2 concentration reads as well as software
revision and instrument number queries.

> diff --git a/drivers/iio/chemical/acd10.c b/drivers/iio/chemical/acd10.c
> new file mode 100644
> index 0000000000000..4670a66ebea06
> --- /dev/null
> +++ b/drivers/iio/chemical/acd10.c
> @@ -0,0 +1,385 @@

[ ... ]

> +	[ACD10_CMD_CAL] =3D {
> +		.cmd_code =3D 0x03,
> +		.tx_frame_len =3D 7,
> +		.tx_data_len =3D 2,
> +		.rx_frame_len =3D 5,
> +	},

[Severity: Low]
As reported by Jonathan Cameron on v1 [1], should ACD10_CMD_CAL be
omitted until calibration is implemented?  Nothing calls it today, and
acd10_serdev_transfer() has no TX payload argument and only fills
buf[0..3] plus the checksum, leaving the two data bytes unpopulated.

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
Can acd10_serdev_transfer() race with acd10_receive_buf() on acd10->buf,
buf_idx, rx_expected_len, and buf_ready?

acd10_serdev_transfer() holds acd10->lock, while acd10_receive_buf()
runs in the tty workqueue with no driver lock.  Because acd10->buf is
shared for TX and RX and rx_expected_len is armed before
reinit_completion(), incoming bytes can corrupt TX or lose completions:

CPU0 (acd10_read_raw)              CPU1 (tty kworker)
acd10_serdev_transfer()
  acd10->rx_expected_len =3D 9
                                   acd10_receive_buf()
                                     writes into acd10->buf <-- corrupts TX
                                     rx_expected_len -> 0
                                     complete(&acd10->buf_ready)
  reinit_completion(&buf_ready)    <-- loses completion
  serdev_device_write(..., buf)
  wait_for_completion_...()        <-- times out (-ETIMEDOUT)

In addition, none of the write or wait error paths clear
rx_expected_len, so after a signal interruption or timeout at 1200 baud,
late bytes continue writing into acd10->buf during the next transfer.

When rx_expected_len is already 0, acd10_receive_buf() also still
enters the rx_expected_len =3D=3D 0 branch, resetting buf_idx and calling
complete(&acd10->buf_ready) spuriously.

Using a separate TX buffer, protecting RX state with a spinlock shared
with acd10_receive_buf(), calling reinit_completion() before arming
rx_expected_len, clearing rx_expected_len on error paths, and returning
early when rx_expected_len is 0 would address these races.

[ ... ]

> +	if (acd10->buf[ACD10_FRAME_DATA_LEN_IDX] > ACD10_FRAME_DATA_LEN_MAX)
> +		return -EIO;

[Severity: Low]
Should this check buf[ACD10_FRAME_DATA_LEN_IDX] against the command's
expected payload length (cmd_info[cmd].rx_frame_len - 5) rather than
only ACD10_FRAME_DATA_LEN_MAX?

rx_expected_len already fixes the read size, so checking only against 11
accepts mismatched lengths if the 8-bit checksum collides.  Alternatively,
framing dynamically from the length byte would also handle sensors that
send the datasheet's 11-byte SWREV payload noted in cmd_info[].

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

[Severity: Medium]
Should acd10_receive_buf() synchronize on the 0xFE 0xA6 start-of-frame
header before accumulating bytes into acd10->buf?

At 1200 baud a 9-byte CO2 response takes ~75 ms on the wire.  If a read
is interrupted mid-response and retried promptly, leftover bytes land at
buf[0] and shift the next frame, causing cascading -EIO errors across
back-to-back reads until the serial line goes idle.

Matching ACD10_FRAME_START and ACD10_FRAME_FIXED_CODE before storing the
frame (as pms7003_receive_buf() does) would let the receiver resync.

[1] https://lore.kernel.org/r/20261122192823.6a3430e6@jic23-hlaptop

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797825470.gi=
t.akhilesh.patil@linux.dev?part=3D2
