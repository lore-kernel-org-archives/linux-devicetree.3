Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721201;
	b=iIvsn1z6yZtO4c3CpdWPNTyI3dj0FRTHtkKR98dIWqyvY/RfYBNVmPky8V/RQy0ibrb0
	 9eA6uspyWBmW0C8j1R/qd6UfucqUydRJpneJMMlqgrAcFPUAwpde+A0pBpk7lhR8BIGv1
	 rkM41ak8HLMvlGTA0HX5Q8bi+Z7IrEGu6eqP2qexGACxwxr66Xfu/PlFbifjFgZlrT8eT
	 vLNt0CYaXOp++NyeXOhXJvytUoXiZWAuSHeOU5hXQgWdtS+0Z+q0kSl4EAND3D3gdVUFq
	 azZK3OgcGpyq3la2zT+pU7SOgCqlDeQsMMfL7I+eDabV2om5XaINNXo+UAABOmvEPrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721201;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f4e9hjCUnZkX1E52s6y8iVOymSTKQtDDzi3WtHr92yw=;
	b=lXWEwlJ0whKCGqrt2NWCzYmPaLiaudG1zMv6hlzuQUp8aDnMpa9fDgwk9eNLgmFSOez/
	 y3FGsV/PvMe5QjBw4gU+tNC6WEj2qB5pPdDRFn8JUToaa1uFH2/0m6S9fCHl+S4vaqlpo
	 t7PJk5eUsLGUrJdFLg3GOxn5ikKZ09An8Ol1uAg4A+vTJ2dwwhxxUzc+YOv8QcnZXjScG
	 kJIk7xIb1c8uIUvJvwQpOBVKJnZa5rYPCDAziBh/zZeY8KIWW5ZCZ+kOAlyM8WCA5U4b8
	 +d+WgF2pwXO+hLnGkJBs12G7B1dcBDPXExOUrlZZXYLGhtawnPdim3e6lbjgCjxgo+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJN8C0te;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F740606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 23:00:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJN8C0te
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23B671F000E7;
	Sat, 19 Dec 2026 23:00:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721201;
	bh=f4e9hjCUnZkX1E52s6y8iVOymSTKQtDDzi3WtHr92yw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cJN8C0tekkv6nuN05yw9KcyHaQ11J/03gcTUie1mV7m6tkVGZV6ht/q0jFreRypNZ
	 n+BNLnVf4SrkOuyJaX9Y8lF2C7djEkPjxf0EtNunjCq7cwrmIjveEaxLOcjlscoWG3
	 iKAq2ps2/rU8Asd/w8qCLDrWrRLBilfKzAE5bxmVmI4fNV534oFMiI99JcNWhVTeTg
	 kIfkpIAj7H7C6v5cepsJrnCW7w7p7Nm+OVjD3f/BY+19SKw2kGxY2vlmXD1hPQS8qb
	 DWqSn3MMOeFIK1kjntBxxJv2wFuLvZ2/gtPZ+6eBnbI/mbjP8b3kgNxABN9p8078nT
	 JQHHka9Rs/4cw==
Message-ID: <sashiko-outbox-279908@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v19 12/13] dpll: sit9531x: add support to get
 phase offset on the connected input
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ali Rouhi" <arouhi@sitime.com>
Cc: =?utf-8?b?ZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc=?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218225925.63198-13-arouhi@sitime.com>
References: <20261218225925.63198-1-arouhi@sitime.com>
 <20261218225925.63198-13-arouhi@sitime.com>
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
Date: Sat, 19 Dec 2026 23:00:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dpll: sit9531x: synchronous I2C bursts under dpll_lock and
  O(N^2) pin fanout
--

commit 6f84feae4b1fb9e6cdf84c8a28911fc4bbfee206
Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>

dpll: sit9531x: add support to get phase offset on the connected input

This commit implements phase_offset_get for sit9531x input pins by reading
the on-chip TDC through the PLL debug window when a pin message is built.
It also retries failed debug tap restores during polling, removal, and
probe failure.

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> index 24c1b82653837..b3dc9260b9053 100644
> --- a/drivers/dpll/sit9531x/dpll.c
> +++ b/drivers/dpll/sit9531x/dpll.c
> @@ -556,6 +556,114 @@ sit9531x_dpll_input_pin_prio_set(const struct dpll_=
pin *pin, void *pin_priv,
>  	return 0;
>  }
> =20
> +/*
> + * Report the loop's residual phase error, sampled with the loop closed.=
 The TDC
> + * compares against a signal the PLL drives, so a PLL driving no output =
returns
> + * -ENODATA.
> + */
> +static int
> +sit9531x_dpll_input_pin_phase_offset_get(const struct dpll_pin *pin,
> +					 void *pin_priv,
> +					 const struct dpll_device *dpll,
> +					 void *dpll_priv, s64 *phase_offset,
> +					 struct netlink_ext_ack *extack)
> +{

[ ... ]

> +	/*
> +	 * Read the monitors live: on loss of signal the device falls back
> +	 * without a request.
> +	 */
> +	rc =3D sit9531x_input_mon_fetch(sitdev);
> +	if (rc)
> +		goto out;
> +	if (!sit9531x_dpll_selection_active(sitdev, sitdpll, dpin->id)) {
> +		rc =3D -ENODATA;
> +		goto out;
> +	}
> +
> +	rc =3D sit9531x_chan_routed_ref_read(sitdev, sitdpll->id, &routed);
> +	if (!rc && routed =3D=3D dpin->id) {
> +		rc =3D sit9531x_phase_offset_read(sitdev, sitdpll->id, &offset);
> +		if (!rc)
> +			rc =3D sit9531x_chan_routed_ref_read(sitdev, sitdpll->id,
> +							   &routed);
> +		if (!rc && routed !=3D dpin->id)
> +			rc =3D -ENODATA;
> +	} else if (!rc) {
> +		rc =3D -ENODATA;
> +	}
> +	/*
> +	 * A reference lost during the sample can leave the routed reference
> +	 * unchanged while the PLL is in holdover; read the monitors again.
> +	 */
> +	if (!rc) {
> +		rc =3D sit9531x_input_mon_fetch(sitdev);
> +		if (!rc && dpin->id < sitdev->info->num_inputs &&
> +		    sit9531x_ref_state_get(sitdev, dpin->id)->los)
> +			rc =3D -ENODATA;
> +	}

[Severity: Medium]
Can running ~51 synchronous I2C transfers here under the global dpll_lock
stall unrelated DPLL devices and amplify into O(N^2) bus bursts?

The DPLL core holds dpll_lock across the entire pin dump in
dpll_nl_pin_get_dumpit(), while this callback also holds
sitdev->multiop_lock and blocks the INTRB IRQ thread.

Because all 4 PLLs share one struct dpll_pin per physical input, a
shared-reference switchover in sit9531x_dpll_changes_check() calls
dpll_pin_change_ntf() 4 times on that pin, sampling all 4 PLLs each time
(16 samples, ~816 I2C transfers under dpll_lock in one poll tick).

sit9531x_phase_offset_read() also re-reads static DIVN/XO2_GENERIC
registers via sit9531x_get_fvco() and re-reads DBG_WRITE_CODE right after
reading old_write_code, and on I2C errors runs up to three retrying
sit9531x_write_pll_close() loops with 1-2 ms sleeps under dpll_lock.

Would caching the phase offset outside dpll_lock (or caching Fvco,
combining the debug-window transfers, and deduplicating shared-pin
notifications) avoid stalling unrelated DPLL clients?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218225925.6319=
8-1-arouhi@sitime.com?part=3D12
