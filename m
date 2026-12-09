Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796776293;
	b=W2ElwVIzpX90w/qgw2p5XbhpkKku670T8w6izSjvLesw2LFtkVoLcJapIHeGbQATZRFh
	 aX440WDPbI5MYArQUjTojopHVJHk2hoMy5WtlK4iWg5bTcqdO+rERzmqpcIDfw1X7BR7T
	 8B/uxRDltFQyXmRau28QLsOqfDPma3lThrxMkmfsiG08PFmU63us+rz0eP2Wr+8E2cvLW
	 OBN/BnCXu/m4S2M0Lvk9vrhQe11QeHAwFLlO3EULDePHx3SQZtYIz7EqXU3vNPhK92chC
	 6Rql1rl1IQZiC1YgoAMpqQB8SAWyFZzsae1KWrmasMGn+C3ke/+BhkZCYEFPNXeipSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776293;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JOu8H2hh5DbgIk9Arerr+Sb2OjDsVHd28oF/ynmhbtg=;
	b=lP0jhede8U7lvAfdVwKOE4ztKZ6sB9JQ1tX+ITxOmAG98jQP8apjMLqM/Iyq9s19LoSh
	 Cp9NN97ChyIUjnvWVDOnwJKfFkuxuCY+wGGzZcI0McmFovPWIdoxyQKCeR+3RAYrUH/OR
	 +2TKNAAWDhtJyB4rUHVV3IDZJNr6l3Z4dtqO5RCk2/QvlQuAVbfue0ssygUgYlXrveD6z
	 HyW7rmZb/ZvtI9XF2rcYQLhxWR74EUxavRLDdM9nL6dzyTmW4LbeZC4idUdaX9CotAQwt
	 DUJOlwu/W7/Vge4hvDmsDTDP/m8v6J2ozqzcDDI+bkw+y9zA2YQ9iAGhFxdyx988+Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7FVNBQs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC676606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 00:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7FVNBQs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96EC91F0092B;
	Wed,  9 Dec 2026 00:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796776292;
	bh=JOu8H2hh5DbgIk9Arerr+Sb2OjDsVHd28oF/ynmhbtg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H7FVNBQsaNteMYs+tVdGgsWJ3mX4ICJInA8DWR3O+GQ7pzjPjXlcbdRmBnR3P/SH5
	 U2P9xb5PYt2Pknu2udYtTN61jSZYolxbulT2EbMI4fzrXVqfqyf4jHfMPlmT/AnKZD
	 h8gkDIl49LuCulEZVsvSeQGH+v6kdT3l0Ys+U/zm8JpHsTpQ1WHeVgjOUqXxl1U9/5
	 mGagjCnmLRdxlRA/2K2tzOq0hCBFqWqfSUMlsJ6xyVIFrM/msnTSvty63zSY+IJNPs
	 FqyE5alA7Vo2KeUcAcI+A9RSOBQQyriUxTyn2IoLvBhJyN43HuDEZlMt3qFz8KbEg9
	 e9M7OkncxosSA==
Message-ID: <sashiko-outbox-257716@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 24/27] media: mali-vpu: handle firmware buffer
 parameters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-25-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-25-charvi.mehta@arm.com>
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
Date: Wed, 09 Dec 2026 00:31:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] media: mali-vpu: MVE_BUFFER_CODE_PARAM unhandled in
  mali_vpu_fw_get_buffer()
--

commit ae163291a6d8da2a3f7064b28ea40e15068a32f5
Author: Shobhit Pandey <shobhit.pandey@arm.com>

media: mali-vpu: handle firmware buffer parameters

This commit adds protocol definitions and parsing for firmware
buffer-parameter messages, handling colour-description and
DPB-held-frame notifications in the session message handler.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c b/dr=
ivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
> index a7c715244f0a7..671670f980b53 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
[ ... ]
> @@ -997,6 +1026,9 @@ int mali_vpu_fw_parse_msg(struct mali_vpu_fw *fw, st=
ruct mali_vpu_fw_msg *msg)
> =20
>  		fw->pending_response_count--;
>  		break;
> +	case MVE_BUFFER_CODE_PARAM:
> +		ret =3D  mali_vpu_convert_buffer_param(msg, &fw_msg.buffer_param, size=
);
> +		break;
>  	case MVE_RESPONSE_CODE_ERROR: {
>  		size_t message_offset =3D offsetof(struct mve_response_error, message);
>  		size_t message_size;

[Severity: High]
Should MVE_BUFFER_CODE_PARAM be handled in mali_vpu_fw_get_buffer() instead
of only on the control message ring in mali_vpu_fw_parse_msg()?

The protocol header specifies that struct mve_buffer_param records arrive on
the buffer channels (buf_in_mve and buf_out_mve), read by
mali_vpu_fw_get_buffer().  Because that switch only handles frame and
bitstream codes, MVE_BUFFER_CODE_PARAM maps to MALI_VPU_FW_CODE_UNKNOWN.

mali_vpu_session_handle_fw_msg() then returns -EPROTO, causing
mali_vpu_session_irq() to call mali_vpu_session_set_error() and terminate
the active decode session.

Adding MVE_BUFFER_CODE_PARAM to mali_vpu_fw_get_buffer() will also require
a buffer_param member in its local fw_msg union and handling
mali_vpu_convert_buffer_param() returning 1 on success rather than 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D24
