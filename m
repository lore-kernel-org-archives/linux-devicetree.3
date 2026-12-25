Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185070;
	b=vwjhRRKOIggtbCy2E+Y5wHNkSlV+ffpPr3MT6f5tTzYRkhXTDOpHPHM49WYP2UTB2PqI
	 y4fzzI8pl0G0VVF71aLWvy60Yk2TZZXptxz+qWCBZVuswTSqbAumKjRf7Xl5RhgLptOwx
	 OwHfrfeMTAe0Jxa9+FsakF/KW8SgZxeehqtEZgcc5Xms8thhUOMDRipQXdswtLg9L0Ro3
	 RL28fglnlE/Bl1xp3ghR7kECDRq5WHAGLPKzW69TigrviqpIqoSAf4eAEwd6RHH0oUGoE
	 qphTwadJJ+fCM30WB7LbEyGEG3Jz7T2PR81Sg7XK0ezSEE4H+NGdsDl/b0R4Cgzj9cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185070;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0gLN5jCPllRu7MJHebsoFbzlbBf/J+PKDJ+NLf96pHM=;
	b=evevG1XJfSdLA0ecBff4hcIGKGxpgjknHKC551AWTq/KunmYuTYzyZw4ijILzJvIfM5s
	 YpSyQdHDiu7T0X0N8jZVnMCuJIUo0qFdFKPIEVVgHQO5KZ1Y44huYnCMH1dYQ+Ll7bIpj
	 mu8t0Xh2dtpgBNIsrwFzZ7IN89SQsGU0DN2dznX6vKJTL+ahKIwC9RL7GFqP+h1rauiJ/
	 5mOXtFTOQN52fsOFhMUQCl8bhKWN44hxLL+OMPEs5IDjntWFWbFuRLBS99DjjnoeOwMdR
	 4KqWQnGkliclnCAeUUUqSouyjSvI8bHykITTzOVbWuhCRBCXG5CMwgj65VZ82IrH1wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kD5ulyV5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA26606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 07:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kD5ulyV5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7B871F000DB;
	Fri, 25 Dec 2026 07:51:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798185069;
	bh=0gLN5jCPllRu7MJHebsoFbzlbBf/J+PKDJ+NLf96pHM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kD5ulyV5TKUptxx1jwAVYy+aCjzbSMBy0xchEA/8cDCWGhK4KegNuOi5QjGYtRGG0
	 Juc68ua4LYeXiKs43B029vuQ9ElSCSHhDnxZo26Iyp6HbNwdkrzD0oIEqDZezur0Yt
	 B/m6VLmj/S0L/ICwkYvcc8JnQVBwS6jr5xOktTRPvhs9HBbmREFsR9b1rk7krunSil
	 vCWi+yFJmeqct3K3bnydqyT337l9VzzE221dxx5jv7PcV2jc4pO2dD5TCMmmAQesv7
	 Yhy4M1SW+toM+zHIh5GfU2VB9LSDs7NoDLqdLN6PiiMqdoehyMLeA3FaFMcCAwfAbY
	 Se8H9LoZwTaCg==
Message-ID: <sashiko-outbox-288012@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/7] EDAC/versalnet: Add bounds validation in
 rpmsg_cb()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shubhrajyoti Datta" <shubhrajyoti.datta@amd.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225065339.317471-3-shubhrajyoti.datta@amd.com>
References: <20261225065339.317471-1-shubhrajyoti.datta@amd.com>
 <20261225065339.317471-3-shubhrajyoti.datta@amd.com>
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
Date: Fri, 25 Dec 2026 07:51:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] EDAC/versalnet: msg_is_valid() lacks cross-fragment
  total/id/length checks
--

commit b67ea85ab9d01374cbc0823aaaf045d32e8f38c0
Author: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>

EDAC/versalnet: Add bounds validation in rpmsg_cb()

This commit adds msg_is_valid() to validate the RPMsg header length,
fragment offset, length, total register count, and minimum DDR error
size before rpmsg_cb() indexes mc_priv->regs[], and rejects messages
shorter than struct cdx_dword.

> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index 7a2c3a78665cd..9f74d1ab94460 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c

[ ... ]

> @@ -587,6 +589,49 @@ static const guid_t amd_versalnet_guid =3D GUID_INIT=
(0x82678888, 0xa556, 0x44f2,
>  						 0xb8, 0xb4, 0x45, 0x56, 0x2e,
>  						 0x8c, 0x5b, 0xec);
> =20
> +static bool msg_is_valid(struct rpmsg_device *rpdev, struct mc_priv *mc_=
priv,
> +			 const u32 *result, int len)
> +{
> +	u32 total, length, offset, error_id, expected;
> +
> +	if (len < ERROR_DATA * sizeof(u32)) {
> +		dev_warn_ratelimited(&rpdev->dev,
> +				     "Rejecting message shorter than header: %d bytes\n",
> +				     len);
> +		return false;
> +	}
> +
> +	total    =3D result[TOTAL_ERR_LENGTH];
> +	length   =3D result[MSG_ERR_LENGTH];
> +	offset   =3D result[MSG_ERR_OFFSET];
> +	error_id =3D result[ERROR_ID];
> +
> +	if (!offset)
> +		mc_priv->part_len =3D 0;
> +
> +	if (length > REG_MAX || offset > REG_MAX - length ||
> +	    offset + length > total || total > REG_MAX ||
> +	    offset !=3D mc_priv->part_len ||
> +	    len < (ERROR_DATA + length) * sizeof(u32)) {
> +		dev_warn_ratelimited(&rpdev->dev,
> +				     "Rejecting message: offset %u length %u total %u len %d\n",
> +				     offset, length, total, len);
> +		return false;
> +	}

[Severity: Medium]
Can continuation fragments from a different error message still be
spliced into mc_priv->regs[]?

msg_is_valid() checks offset against mc_priv->part_len, but does not
record or verify total and error_id from the initial fragment.  If the
tail of one split message and the head of the next are lost at the same
offset, rpmsg_cb() completes reassembly with mixed register data.

When dispatched as MC5_ERR_ID_UE, handle_error() can derive a bogus
physical address from the spliced registers and poison an unrelated page
via memory_failure().

msg_is_valid() also accepts length =3D=3D 0, which lets a zero-length
continuation with total =3D=3D mc_priv->part_len prematurely dispatch a
truncated report.

Saving the initial total and error_id in mc_priv when offset =3D=3D 0,
verifying continuation fragments match both, and rejecting length =3D=3D 0
would prevent splicing and truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225065339.3174=
71-1-shubhrajyoti.datta@amd.com?part=3D2
