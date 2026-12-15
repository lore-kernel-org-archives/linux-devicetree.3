Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342391;
	b=qV4L85HPhPhGDT70GZAQF/EXuR/phYzbQsUARzwP+ZWEfwwD6Cu04hdX7AwbMFGK2pTJ
	 myv1CxQdDHFVPc54fA/4r0UFEGb3keffR3frfrL1tDvql4pJJEmkaQGf82s8Ovc0Bs58P
	 8OzAbLsZacasVhHiFnRthAmepp2AZ60tAKSyjLsnkOIVxeDcRszTyjcS9U3CpwPniBh1y
	 EyFc2w4kPI+eaIIY6/WJ7oYqUqvXJ/W0undma0s9/NVIt18r6W/KO0DgDYWvZEI6sWwF8
	 ZhnzbB/nNKpQER6KqscTf1CPorJ+8E5YzqSeL1WgA5ntF1Ne8xsuhgFGmqx2sS2nOfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342391;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vsF/HdtsBb3fK33fYaDb8vQuOLgnx+oL2A6G130N8CY=;
	b=QklNjNnhrXqZC3pSrdj6rHwrgpgjDyVTolUmjdUOjXlP0GE3njC024mc0o2nMH9ON1AA
	 QDQgvnJzq0gIRwwip+wLc1xJuYQSEXPXNSfWoIx1i/enrRtYezLpuZACeMijC0QeugiMt
	 16YWittIIHGy+wwKMl488tNaoI5Ta09yZZTQHWRTH4IgMy/4HM0Q3kV5SwXEcWwxw2sVt
	 W+PIczMb/w3AtXn87IRujF36TpcaN9WW5a00XTDZs4EOzEgYvA+yvZN1GEwT0faboiYu0
	 W6S/anXpxMNnTuqqY23ey6BPwHw2zuiiI+NTb0aq7BFD/3fQtIJjlanys577kbVS2PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+DH0hbu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08EAE606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+DH0hbu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A17F1F01564;
	Tue, 15 Dec 2026 13:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342390;
	bh=vsF/HdtsBb3fK33fYaDb8vQuOLgnx+oL2A6G130N8CY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R+DH0hbuLNkjyyns2vLd7iwTafOaso3u5Ec/K+Oo36HqLMuzrAGR6xhvaa9ivUcsT
	 9TNCwmjuMKYt6DLJ9Q0ZkDp6zTaIGh+eJS/tfMRtyhK115qX0pW5uBe8RFDI4cHB1Q
	 AzIS4kG4hUNT+e6hbHXiBYlrcyQj+iuQpdxF0AoPQY1lJmHQfZDT6mx4vGLwmPCcak
	 CAErvOCojWgzf9fQ+zfyj+/q76T+qfGUI6a2okSPXBXTAtDVFbI8okPs/oZyD21oAx
	 hQOkQNRgH2m9Xr/sPhllW/BXD2JrFtneqV6fJrvzVrWpWwHfJddOvIFlhGEY24uCST
	 iqLLRBJRDbGrA==
Message-ID: <sashiko-outbox-270717@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/23] media: mali-c720: Add register access helpers
 and hardware identification
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anthony McGivern" <anthony.mcgivern@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-4-b8bde344bd84@arm.com>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-4-b8bde344bd84@arm.com>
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
Date: Tue, 15 Dec 2026 13:46:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] media: mali-c720: inconsistent mali_c720_write_raw() signature
  and semantics
- [Low] media: mali-c720: redundant shift field duplicates
  field_get()/field_prep()
--

commit 1ee60e21cb1568a50eaf8d477de079959e5ee904
Author: Anthony McGivern <Anthony.McGivern@arm.com>

media: mali-c720: Add register access helpers and hardware identification

This commit adds register-field and indexed-group definitions, MMIO and
in-memory context register access helpers, and hardware identification
and register-map selection for the Mali-C720 ISP.

> diff --git a/drivers/media/platform/arm/mali-c720/mali-c720-register-acce=
ss.c b/drivers/media/platform/arm/mali-c720/mali-c720-register-access.c
> new file mode 100644
> index 0000000000000..a7df7761be8cd
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-c720/mali-c720-register-access.c
> @@ -0,0 +1,205 @@

[ ... ]

> +void mali_c720_write_raw(struct mali_c720 *mali_c720, const struct mali_=
c720_reg_field *field,
> +			 u32 val)
> +{
> +	mali_c720_write_reg_raw(mali_c720, field->offset, val);
> +}

[Severity: Low]
Should mali_c720_write_raw() take a u32 addr instead of a reg_field
pointer?

Every other raw accessor (mali_c720_read_raw(), mali_c720_ctx_read_raw(),
and mali_c720_ctx_write_raw()) takes a u32 addr, while this helper ignores
field->mask and field->shift and writes the full 32-bit word.  A caller
passing a sub-register field would silently overwrite sibling bitfields.

Exposing the u32 addr version directly (with mali_c720_reg_addr() at call
sites) would keep the raw API symmetric.

[ ... ]

> diff --git a/drivers/media/platform/arm/mali-c720/mali-c720-registers.h b=
/drivers/media/platform/arm/mali-c720/mali-c720-registers.h
> new file mode 100644
> index 0000000000000..c1697d19b2290
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-c720/mali-c720-registers.h
> @@ -0,0 +1,84 @@

[ ... ]

> +struct mali_c720_reg_field {
> +	u32 offset;
> +	u32 mask;
> +	u8 shift;
> +};

[Severity: Low]
Is the shift member needed in struct mali_c720_reg_field?

linux/bitfield.h provides runtime field_get() and field_prep() for
non-constant masks, and mali-c720-id.c already uses field_get() directly
on field->mask.

Storing a separate u8 shift pads every static descriptor from 8 to 12
bytes, duplicates bitfield packing in mali-c720-register-access.c, and
risks mask/shift mismatches as new hardware revisions are added.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-initial=
-upstream-candidate-v2-0-b8bde344bd84@arm.com?part=3D4
