Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502598;
	b=bfqrP7oSRK3rOAZ43EWlDyNTVQJNQNgTbrScu8/TH8aChnmbhXmrmy0imuIVlt26Xiyx
	 ck468MMlsyH4PD6ZLFshp156XSmId0MXpiL8cNirrAOejSnu1IZZM66QvQpe7nQP7yRKh
	 HIYx3K6vHKosD4e9L/EXv+u6X9r9gky/TSw/TMytz72wOAVUthLacTFFbd/F3qVSC17Yp
	 E0Gc8k4CyqFgCAVqHHbJ3BvKMXnkENE867GY5uFowiYQy+8aV3ZO4m50Rk2KDCIt3AiI0
	 Q7RjaEJp/eJGnaqSSBdTrRRRmvipGC6MFf8Y5klXtIfNl6w0lir5VO9JamsowLiHfsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502598;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ip+2vPxDMaKe7XUIwoGIXxkuJ36o+4OeGwlrAhMzuUM=;
	b=ZmvvuK6tjV1jn69ZsmSRerTN/UxYVz/RDPYX+equIntQtKfkUJZaS0DpdyaDuBVjw7e5
	 rlmub4h5OdGejJlfW+20O78z9M7ApCXSCUhXGdJxr1y21dVv7Ezx/M0tdNl+Em4IDZWGj
	 BYQxODbxlpgqX572tlex7Ysry95Blc0i2/rD0cQT7xZpeTBluwWZotmQlAFTfcy0+msT2
	 /VJax1bUf01ctdTkxd+RyKI+hTMIK8UE6+4BYGX9wkjfNcwsuXLa3M1FE8ezUHsmEbiT6
	 KbeXGv0sBQWbXFETCGDAIMbir0JcVS2z9pdYGR61heuAgjeSs3/DvR2g987S2TyMzPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJ15DzZ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB39606A334
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJ15DzZ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33E561F00936;
	Thu, 17 Dec 2026 10:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502598;
	bh=Ip+2vPxDMaKe7XUIwoGIXxkuJ36o+4OeGwlrAhMzuUM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BJ15DzZ4l3gCI36HgU15OlO/DN4e5rQlYdbDCKBsEJqDj+tvlqr54KMGR9DlT7fiC
	 EC/5LqYjAHVI7rygGnxbrDPMpAP38olhO9ppeoKFMxsQrCiACkQPgKAlJ6qAlol5E0
	 ZciL2+RMdhoYcRdJuNsBwEgCudDPcA4W5A8tMglq+PRgHVaiux8hbT7ifAAuJTWUwY
	 Jl7reePxUUK2MgXdF287e3nW+N9GvjkkBzSGnziyGAgiyROxpfHS2gAI1O/y+VV/9e
	 TI2yWaGIY55Tih0U9487ucFO//1EwtMhMeLbR3cVWxwVNQAiQmzxukXIWLNyldhb7H
	 DFqrE24RcoWZw==
Message-ID: <sashiko-outbox-274968@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v27 8/8] arm64: dts: qcom: lemans: add interrupts to
 CTCU device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jie Gan" <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-8-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
 <20261217-enable-byte-cntr-for-ctcu-v27-8-a74e60dc9011@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 10:16:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] coresight: tmc_read() swallows byte-cntr errors as EOF
--

commit 62c5ae3d2b2d51170340a982cb1a0d54403f37dd
Author: Jie Gan <jie.gan@oss.qualcomm.com>

arm64: dts: qcom: lemans: add interrupts to CTCU device

This commit adds interrupts to the CTCU node in lemans.dtsi to enable
byte-cntr support for TMC ETR devices.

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
> +
>  			in-ports {
>  				#address-cells =3D <1>;
>  				#size-cells =3D <0>;

[Severity: Medium]
Does enabling byte-cntr here cause tmc_read() to swallow negative errors
as EOF?

Once these interrupts activate byte_cntr_sysfs_ops on lemans,
tmc_etr_get_sysfs_trace() propagates negative errors from
tmc_byte_cntr_get_data() back to tmc_read(), which discards them:

drivers/hwtracing/coresight/coresight-tmc-core.c:tmc_read() {
	...
	actual =3D tmc_get_sysfs_trace(drvdata, *ppos, len, &bufp);
	if (actual <=3D 0)
		return 0;
	...
}

When a signal interrupts wait_event_interruptible_timeout() in
tmc_byte_cntr_get_data(), -ERESTARTSYS is turned into 0.  Userspace
readers then see a clean EOF and silently drop subsequent trace data
instead of restarting the read or observing an error.

Returning actual when actual < 0 in tmc_read() (while clamping negative
len - pos differences to 0 in tmc_etb_get_sysfs_trace() and
tmc_etr_read_sysfs_buf()) would preserve these errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-enable-byt=
e-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com?part=3D8
