Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342264;
	b=Gpa/xLK1crLjjVwefBm2uOo4CR7J/m0b1wNcebwigyJXfTMDfop4j+TDUB4S5ou156oF
	 xuvb8csyb3T7is+xLOn38W+BmmKZWp9oLh9ZtwGLkNRZiXJ9YAHdiwZc6/SeXlpGQrBUX
	 oCep7eM0DV7mMYpmyqDZwcQQPK8NAeGfROKcg/+3vFiy1K5UsceZTtUQ5/SEEL51yCi3d
	 VdA+3Vf+Bi9wkugo3ZTcGnOdlpNFcmRDpw2plF+J+fdKllqNh7LTSUvTs1/Ji6YB0xtlW
	 AZNdlHQB3z56IAKvBMH8NkmQFl6SznfGZiyNTE33rjOfSSP8SZ71GuM0P3diLUctE8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342264;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w51LPUm8MDEYHFXdzXP23mxIeKhpieNG0/4/TU4auCg=;
	b=nK4DaV+8v9FHdagg1p4hXS8GBRaaimVFvVJhrh1xF97buJMebRdGptIs+JKUMIj4iMW0
	 5RGnXS2BLOZ2kFV79kvRGvhoJDQlfd7keH1yQ5hFlMWykpnReriTI+1e67p7Z0bTAlKZR
	 iP+RXqIXSlOx9aHOYmlo3rdysK+6dkyRxmS+XyrO0+HDagwYADuJoWWNGy+qIZr2eIsJi
	 qZGliQNejc8Dh2YKaBYhFNbaQDpIxLpmOq1toc7tnr9PIZjIhcNQof1fo31+kt90RUZGp
	 jqPDPA5DM4Z6C+BwCaV7RKt8B9l1tdjyoeF7lxYNv4VVYxcUla29+QGM7se0KafeJfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FN0oGKq7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8FB4606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FN0oGKq7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F1351F00936;
	Tue, 15 Dec 2026 13:44:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342264;
	bh=w51LPUm8MDEYHFXdzXP23mxIeKhpieNG0/4/TU4auCg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FN0oGKq7VaowLSpKWDmev/6MLgjLaN5YSPWZMkIXH30mwDsxFdo3N5n6+qT+JoJ/+
	 D0+pTKfqrDDcRGXcVvyIlOWRIWOZD3s4Qo9b4ZzjqCktyYJdn1tiLAODgY3nET+/dR
	 BxSmMrvqhUZaUakKJvE5xRENTx2TDPhPahkG0jvBzwTYyVLxF7uWM+WMLeoVZvyfRt
	 Ey63RBnKYcfBzuirkABPXwMVWqELUPMVhq589WEfSO6qaRgq4D6jVIJi7E9cEc2IXh
	 qf3c3+LiQLxY9FKIMo0I7YYxD54YXCjINOCgJnfClHko04i+ACKQWWh/qmIEBb6acL
	 q641r1+XDc6lw==
Message-ID: <sashiko-outbox-270709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 16/23] media: uapi: Add statistics structs to
 mali-c720-config.h
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anthony McGivern" <anthony.mcgivern@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-16-b8bde344bd84@arm.com>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-16-b8bde344bd84@arm.com>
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
Date: Tue, 15 Dec 2026 13:44:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] media: uapi: subobject OOB and unchecked offset in
  mali_c720_awb_stats_tail()
- [Low] media: uapi: mutable MALI_C720_STATS_MAX sentinel exported in
  UAPI enum
--

commit 2b5a72cde656ffeeacc6e7af1c1c51b24de860f0
Author: Anthony McGivern <Anthony.McGivern@arm.com>

media: uapi: Add statistics structs to mali-c720-config.h

This commit adds the userspace API header defining the 3A color and
histogram statistics buffer structures and block types for the Mali-C720
ISP.

> diff --git a/include/uapi/linux/media/arm/mali-c720-config.h b/include/ua=
pi/linux/media/arm/mali-c720-config.h
> new file mode 100644
> index 0000000000000..e66fcb1127ee5
> --- /dev/null
> +++ b/include/uapi/linux/media/arm/mali-c720-config.h
> @@ -0,0 +1,185 @@

[ ... ]

> +struct mali_c720_awb_statistics {
> +	struct {
> +		__le16 avg_rg;
> +		__le16 avg_bg;
> +		__le32 num_pixels;
> +	} zones[MALI_C720_MAX_ZONES];
> +
> +	__u8 tail_reserved[sizeof(struct mali_c720_awb_statistics_tail)];
> +	struct mali_c720_awb_stats_nodes_used nodes_used;
> +} __attribute__((aligned(16)));
> +
> +static inline struct mali_c720_awb_statistics_tail *
> +mali_c720_awb_stats_tail(struct mali_c720_awb_statistics *stats)
> +{
> +	return (struct mali_c720_awb_statistics_tail *)
> +		(stats->zones + stats->nodes_used.nodes_used_horiz *
> +		 stats->nodes_used.nodes_used_vert);
> +}

[Severity: Medium]
Can mali_c720_awb_stats_tail() return a pointer that crosses out of the
stats->zones subobject or past the end of struct mali_c720_awb_statistics?

For a valid 32x32 grid (1024 zones), stats->zones + 1024 is one past the
end of zones[], and at 1023 zones only 8 bytes remain in zones[] before
the 16-byte tail crosses into tail_reserved.  Dereferencing it violates
subobject provenance and traps under _FORTIFY_SOURCE or object-size checks.

In addition, nodes_used_horiz and nodes_used_vert are __u8 fields whose
product can reach 65025 without any check against MALI_C720_MAX_ZONES
(1024), so a corrupted or untrusted statistics buffer silently yields an
out-of-bounds pointer well past tail_reserved.

Validating that the product does not exceed MALI_C720_MAX_ZONES and
computing the byte offset from (__u8 *)stats, or wrapping zones and
tail_reserved in a union, avoids both issues.

[ ... ]

> +enum mali_c720_stats_type {
> +	MALI_C720_STATS_NOOP,
> +	MALI_C720_STATS_HISTOGRAM_INP,
> +	MALI_C720_STATS_HISTOGRAM_HV,
> +	MALI_C720_STATS_HISTOGRAM_HV_IRIDIX,
> +	MALI_C720_STATS_COLOR_HV,
> +	MALI_C720_STATS_MAX,
> +};

[Severity: Low]
Should MALI_C720_STATS_MAX be kept driver-private instead of exported in
this UAPI enum?

Appending new statistics block types in future kernels will either change
the value of MALI_C720_STATS_MAX for userspace or make it inaccurate.

Userspace already discovers supported blocks via
V4L2_CID_MALI_C720_STATS_CAPABILITIES and v4l2_isp_block_header, and
other V4L2 ISP UAPI enums such as enum mali_c55_param_block_type omit a
_MAX sentinel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-initial=
-upstream-candidate-v2-0-b8bde344bd84@arm.com?part=3D16
