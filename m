Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399208;
	b=hdy54UFVhK1KwZrTAfsyKEOK2Afb7f/iCfB9igY7PMagJzGWTlAQyJWM9l0RzUouqlpB
	 fMF9CzMHpJDMsJRDUteMKKzTa1MQMsDZgwroXJ5fkPCXdUxKExs0BuHdF1xP8+B3WozGh
	 TE6LLGA7j0UppTq4iP9I+xoLe0p3v5Cmf9GIei3voMyZlJAG7f37SDK/h5V96tJm7nRag
	 2trBYNzYGEFCJEZHmYwGGwbVlxclD6XZ1FU4rF/jjnOjYbmndoZl4PYKcTzVQhaRi1D5O
	 jDYCpb12RM56LQwnOTwCpxl+5+mM8LkMMJvwrGC9lLBVl9aTk//emF4IeogqhuAi6mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399208;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KVibY1ptZvF4rdOVArUm/ZElkFF/Jq378Y79Ox781to=;
	b=ll7qqKHb7EQJFBorFvtupAK1tLIKaq8nxn/lArhFfWhfiGb+UId1+vLyJKmiiYZpJuas
	 LYy7f+HrVLYv+TWwTUtP1IJdvQHAihyHXIWRwm3+5ofVeWEUvyxqoa61FP/p00UPCsGPJ
	 ensXxrrOu2rWnf3vygR75NhQ9UXFx/fohZDZvWwrWePNEJBAJ7169gOJO7fySbATmSk0Z
	 EZ0HXQddtKK8xpMUKzeXnrh4NcvbEDUWmVOhqQ8rK5gHzMCzmwa9sLNUxmVcgsUg7idil
	 lnAoI7BRSovsXNjafDVquuZKE21jMAJuL+BH/mh/5kmx+ACoh7UVuqfTmF8EVfOyujw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEq7Z0tS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C989606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEq7Z0tS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63D3B1F01576;
	Wed, 16 Dec 2026 05:33:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399207;
	bh=KVibY1ptZvF4rdOVArUm/ZElkFF/Jq378Y79Ox781to=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VEq7Z0tS1JnBLF3cXtDX1cE4GM5GMjyE/mxIruIlDnxjx2SlE+lU5wq4Yvp1XA8LI
	 BUKtS0HAOx973XPVaQuZj3+ZAh/E6HEx0FMECo51tOoi4C6Ko8pDnje0i1bxw0ewYm
	 VNfTFcd0iKFlXO+ko+L2aOq6yKEAJJnJB+sZ6/yZe68VcHuQRydoNg3xQ7i7V3+cZ2
	 HDR8EEzT4DR/S847RAsyrnM6xC4+Zp6dTj7Xe5oLi4lvWL25Hm6JsH5BbKirgS3gTw
	 f0vS/9gH9EcLx1Tq3bioTfTHw62bYmrYV/PXpKx39aRgKXR6zLntNQ+oBwKlXf0gF2
	 9Hx2I4N3Hm2Vw==
Message-ID: <sashiko-outbox-272170@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v26 8/8] arm64: dts: qcom: lemans: add interrupts to
 CTCU device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jie Gan" <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-8-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
 <20261216-enable-byte-cntr-for-ctcu-v26-8-56c63b2edb47@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 05:33:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] coresight: tmc_read() swallows byte-cntr errors as EOF
--

commit e257dc827184386bd31d61e99cc0615ed5e12bbc
Author: Jie Gan <jie.gan@oss.qualcomm.com>

arm64: dts: qcom: lemans: add interrupts to CTCU device

This commit adds two SPI interrupts to the ctcu@4001000 node in lemans.dtsi
to enable byte-cntr support for the TMC ETR devices.

> diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/q=
com/lemans.dtsi
> index 4e1755a7f2cdc..0f2c4879b4f8c 100644
> --- a/arch/arm64/boot/dts/qcom/lemans.dtsi
> +++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
> @@ -1771,6 +1771,9 @@ ctcu@4001000 {
>  			clocks =3D <&aoss_qmp>;
>  			clock-names =3D "apb";
> =20
> +			interrupts =3D <GIC_SPI 270 IRQ_TYPE_EDGE_RISING>,
> +				     <GIC_SPI 262 IRQ_TYPE_EDGE_RISING>;

[Severity: Medium]
Now that adding these interrupts enables the CTCU byte-cntr read path, does
tmc_read() silently turn byte-cntr errors into EOF?

On read(), tmc_read() calls tmc_get_sysfs_trace() ->
tmc_etr_get_sysfs_trace() -> tmc_byte_cntr_get_data().  If a signal wakes
wait_event_interruptible_timeout() there, -ERESTARTSYS is propagated back
to tmc_read():

drivers/hwtracing/coresight/coresight-tmc-core.c:tmc_read() {
	...
	actual =3D tmc_get_sysfs_trace(drvdata, *ppos, len, &bufp);
	if (actual <=3D 0)
		return 0;
	...
}

Because tmc_read() returns 0 for any non-positive value, userspace sees a
clean EOF and stops early, silently dropping subsequent trace data instead
of restarting the syscall or observing the error.

Propagating actual < 0 in tmc_read() (while clamping negative len - pos
results to 0 in tmc_etb_get_sysfs_trace() and tmc_etr_read_sysfs_buf())
would let signals and errors reach userspace.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-enable-byt=
e-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com?part=3D8
