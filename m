Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827079;
	b=YC/tj4qi67zDY++Upl56JCnRg6fNnEMhIP4GXBnVh4H3r3pSUPEWZiLaIs4dB6o3Tamz
	 5+YyER/kzhGvvg8payW85Z1HQylLEcUBHzMAS7d3bkdeqaHFuWCDPa+mohX8lV8vFs9y0
	 NTG+MCZPdKUG0St96At6SOR7Bncr2H229hQesaSRZ+BabpH3TWxxAX17RR62OGNyYrOHW
	 6ik4XAWEWgzp80uwYM4ymtJzF/cK/sjWF2734bZSL7CpUVl6+W5vODvQBNb3lJ5DBtftL
	 fn468a/GTh6yJkTyaRXc3ZEwUHvN7pa7ygMMIjlarTa5jjj39tIKhHUMUMUrubRb4IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827079;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P8L2Z1CiYU8e9+l8/NYOv2tmYR41RLUaTd4srILMhfc=;
	b=AvzG50cJgMW9FC3Qk42gqo/HuJ+Wm9ntCERf4k2CvpEjhYy0sE7PYeaJrlRDBnBfHnDv
	 JZudfgXdAmyIW9e9ufuwxt6mqJ5ScSCOB2xviAJGvZLfexG5cc2xnYhmlxna3NuYggkJX
	 L2UuR1yYpYH64Skk529ae5LuVIlmemWVcvUCZO16Ax+ZGWnUjOJE4jBv/jZ/7vhDwf5bf
	 Tevj5aXx1RSPieTVBgEwWttMC44jl3xgXKfUQ887xtwTc1kd9teDuNr1CMdgzmnxWFPWm
	 tjzOG1yaTXCeLJE9eXRC6uJJiJyYRBysm1QgroprajVONR0TtiiSYFFOqbIC9yFnnRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HW1vhr02;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B05606A338
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HW1vhr02
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D30C1F0092B;
	Wed,  9 Dec 2026 14:37:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827079;
	bh=P8L2Z1CiYU8e9+l8/NYOv2tmYR41RLUaTd4srILMhfc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HW1vhr02AOf4rwsSuZeTxkpvx8lfeiPmK47hyA+Vo7L7LedHFd9R2aAh6Vy5BN1XE
	 rVG3gZWrNVsYVjJY0/adlMzqCyPptBIUf+LLmXlA8jqD/NAkEMwZWW2z+FdXNI4Acl
	 9qAMDYCHZWomcLz+fw/lG12rr+Mf1kdALt24KjcccHH6Qr45ROIXmyqSO4DvFfvaoC
	 Dq5N84wfQNlCIYYshOIXpQNSF8s36F/NEhfhnnsr+i16g9acue0DCKS2Vmjon/hIkm
	 HzUgGgZsgbk25QJmuAF6rLKVCyl4egi72Q5gqlHGY1yff7zr5ksuvasPV+s0leZ/zy
	 t4E2pRjcSuRGQ==
Message-ID: <sashiko-outbox-258934@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v24 04/15] net: pcs: implement Firmware node
 support for PCS driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208134922.236684-5-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
 <20261208134922.236684-5-ansuelsmth@gmail.com>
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
Date: Wed, 09 Dec 2026 14:37:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: pcs: fwnode_phylink_pcs_count() swallows non-ENOENT
  parse errors
--

commit 733cf5c4c5dd97e661ab99891526bcdd8ce2c38d
Author: Christian Marangi <ansuelsmth@gmail.com>

net: pcs: implement Firmware node support for PCS driver

This commit adds firmware node provider and consumer helpers for phylink
PCS drivers, including fwnode_phylink_pcs_count() and
fwnode_phylink_pcs_parse() for parsing "pcs-handle" references.

> diff --git a/drivers/net/pcs/pcs.c b/drivers/net/pcs/pcs.c
> new file mode 100644
> index 0000000000000..a0b3681db54bf
> --- /dev/null
> +++ b/drivers/net/pcs/pcs.c

[ ... ]

> +unsigned int fwnode_phylink_pcs_count(struct fwnode_handle *fwnode)
> +{
> +	struct fwnode_reference_args out_args;
> +	unsigned int index =3D 0;
> +	int ret;
> +
> +	while (true) {
> +		ret =3D fwnode_property_get_reference_args(fwnode, "pcs-handle",
> +							 "#pcs-cells", 0, index,
> +							 &out_args);
> +		/* We expect to reach an -ENOENT error while counting */
> +		if (ret)
> +			break;
> +
> +		fwnode_handle_put(out_args.fwnode);
> +		index++;
> +	}
> +
> +	return index;
> +}
> +EXPORT_SYMBOL_GPL(fwnode_phylink_pcs_count);

[Severity: Medium]
Should fwnode_phylink_pcs_count() return int and propagate non-ENOENT
errors instead of breaking on any non-zero ret?

If a malformed "pcs-handle" entry (for example, missing #pcs-cells) causes
fwnode_property_get_reference_args() to return -EINVAL at index k, this
silently returns k.  fwnode_phylink_pcs_parse() then stops at num_pcs =3D k,
never reaching the failing entry to propagate the error.

When index 0 fails, returning 0 is also indistinguishable from an absent
"pcs-handle" property.  Returning int and propagating ret when
ret !=3D -ENOENT would match fwnode_phylink_pcs_parse() and helpers like
of_count_phandle_with_args().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208134922.2366=
84-1-ansuelsmth@gmail.com?part=3D4
