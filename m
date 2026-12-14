Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230483;
	b=q2rH3Ph+vU4eyFnEWFdsIsNbpxkOUqbRrMUaD3N3zwFadtFJkBZE6Jz0hTY0X8G2ORgX
	 24EB9T56hJRrnNjfusGDRcNFuGC15cKy3sF5Nxe29jizxlhncgcFyT9Se8g0pc8goY9mD
	 R32gisQUZdhV3jxX+rLorpcDgLEDv4/s6myUzF4hf1jqnl2Q1Sbmvxs2E02lvvdmToyQb
	 FfGBvHUiyIgnDfD+bLtafN1oEeM63DRutPU/n9rhQaMhE4A+sXBOZOub7Vg/Ta5rfigLy
	 uu90sp9MOoYfBRF2QmdlYDmE7Hksi/yNCO7KvOioLetK16x2WpeUXas8ze0N1AiBJTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230483;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9ZUGrJbxD6ql0PdNbyOup+UJFQgs1hQEL7SFWQa1igk=;
	b=aUzMHVmsY9aKzoHfMK8t3R+9kefaTYgfdROWw2LSzTEBIDPwQSvwesAU6DspQDJboNHW
	 B/ZEiOkv+M4BVFW1F50Q5NH8aBL1Mx60gBhkxbuIqfi7NixUnwZF0JEp8I/9LSUwvX5I1
	 XBB/712wK9/9Nh6NCIlEcU82VUOkCsp+0wEzg4T/pKuCEMMcw+ibR0z78W7Pr/O5bHjpB
	 /9tt4E8OwOywJFaBGNXrmk9p9hdMJfcom2JNohOIgK8yCvAxBcR9VcpsRYt+nGUfDw2ht
	 +J7kC2k9N1KieG8YdK18Qhw5kU+1rWmuNLP5VSPE5+HQdMaZGp8TGPiP5UD2rSob28g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IuVCY+Uf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE340606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IuVCY+Uf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EF351F00936;
	Mon, 14 Dec 2026 06:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230483;
	bh=9ZUGrJbxD6ql0PdNbyOup+UJFQgs1hQEL7SFWQa1igk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IuVCY+UfUAjPoQbDEZT47R7DqhsljshMSKTn+aXVOLMhLbiaWKvVRHWoa0BPTqmjW
	 SymgSVeeV8EGmukhqOMIm5cOkwDOyn/pKtx4wCUYvYHmVmwU2dLA63NQjAbc6xTGio
	 xo6f3RE02fWG2vdj2qNK7ppmQ47szuPyjnRhF+mxECEKjwVom2mwLO6e4mYD8A9ywH
	 oLgYtCoJgiCiGmYLu0lgK8DLg96cePClJtjwAJ8oudbv89R7IRY8cIL/FMG1geRwEB
	 pp9xMr8oXV50uSW2z9qm1sVh4pvnqEcy02USKE3t2ox0J15M6ctLb/PtuI71rfU4KO
	 zH+CUUcDkAWTw==
Message-ID: <sashiko-outbox-267917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/12] dt-bindings: mailbox: th1520: add a cell for
 channel flags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Icenowy Zheng" <zhengxingda@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-mailbox-th1520-add-a210-v1-2-248d1d2eb083@iscas.ac.cn>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
 <20261214-mailbox-th1520-add-a210-v1-2-248d1d2eb083@iscas.ac.cn>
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
Date: Mon, 14 Dec 2026 06:41:22 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: mailbox: th1520: #mbox-cells flags encoding
  undocumented in schema
- [Low] dt-bindings: mailbox: th1520: 2-cell migration breaks older
  kernels on new DTB
- [Low] dt-bindings: mailbox: th1520: deprecated 1-cell allowed for new
  compatibles
--

commit 7aadedb51a52be13798621d0760c67036344719b
Author: Icenowy Zheng <zhengxingda@iscas.ac.cn>

dt-bindings: mailbox: th1520: add a cell for channel flags

This commit deprecates #mbox-cells =3D <1> in favor of #mbox-cells =3D <2>
in the TH1520 mailbox binding so mailbox specifiers can carry per-channel
flags, and updates the example node accordingly.

> diff --git a/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.=
yaml b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
> index 2d548abe8fd6f..3e160c9ace499 100644
> --- a/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
> +++ b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
> @@ -55,9 +55,12 @@ properties:
>      maxItems: 1
> =20
>    '#mbox-cells':
> -    const: 1
> -    description:
> -      The one and only cell describes destination CPU ID.
> +    oneOf:
> +      - const: 1
> +        deprecated: true
> +        description: The one and only cell describes destination channel=
 ID.

[Severity: Low]
Should #mbox-cells =3D <1> be restricted to thead,th1520-mbox instead of
being allowed for all compatibles?

The compatibles added in commit "dt-bindings: mailbox: th1520: add
compatibles for other mboxes" have no legacy 1-cell DT users or default
flag semantics, so allowing const: 1 unconditionally lets them validate
with the deprecated format.

> +      - const: 2
> +        description: The destination channel ID and flags for the channe=
l.

[Severity: Low]
Should this binding document the valid flag bits, the meaning of zero,
and the default flags assumed for the deprecated 1-cell form?

Without a description or a reference to the constants header added later
in commit "dt-bindings: mailbox: th1520: add definitions for channel ACK
poll flags" (include/dt-bindings/mailbox/thead,th1520-mbox.h), DTS
authors cannot tell what values the flags cell accepts.

The first cell description also changes from "destination CPU ID" to
"destination channel ID" without explanation in the commit message.

[ ... ]

> @@ -88,6 +91,6 @@ examples:
>          clock-names =3D "clk-local", "clk-remote-icu0", "clk-remote-icu1=
",
>                        "clk-remote-icu2";
>          interrupts =3D <28>;
> -        #mbox-cells =3D <1>;
> +        #mbox-cells =3D <2>;

[Severity: Low]
Does migrating thead,th1520-mbox from #mbox-cells =3D <1> to <2> break
older kernels booted with an updated DTB?

Existing kernels check sp->args_count !=3D 1 in th1520_mbox_xlate() and
return -EINVAL for 2-cell specifiers, which would break AON mailbox
channel acquisition on updated DTBs.  Could an optional property carry the
polling configuration instead so older kernels keep working?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-mailbox-th=
1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn?part=3D2
