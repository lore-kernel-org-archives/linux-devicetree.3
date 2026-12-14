Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230400;
	b=xJeKoerxOFbwut4nCVJhLYNND249kf04synYowdSuivdC7U6KBndlsqwh4piWRDGSTcF
	 V52AMJnykXmg8q0cGYZ8bOBADeipW7ocT3Njb2t+N+6eDJNHZZgDtVwUfXIT4iOzWi5/a
	 FeCwuIsO+B4IxJAECsSaob2O4oyKGOtofBPl9UMKOj3qbJFgtHYy/SV/v0XxuFjsFaLiM
	 UJ4AJmT+uoqfTvugQITv3pKSOpwqX9o8gWvtMdUVELjthq5IeJ6LMrkOtvOb6Pv0hNYwM
	 I7K4IHeED/O2dwBAqJbZOodJ3xEXGwx7HDBmw9HsYd6Qm1dtf1w1/Bl2mdxd/Ctbj3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230400;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+UrFSmOXdbxzAr//IFk4uAK1y5xyS1TecxY2ZbUcNkU=;
	b=N0yfKf7mIutndbg/1F7zok5gwO1F+8M07hu+7wtb18j0o+LDig9jXLxqlxO75PM5vbOV
	 56/cmtOb3DWdUAj9C0Inbst+Nah7vlhvJCllIOqYMWrC0K4KhnAW0DM2IEfA+29vew8zG
	 GmBgPnsElKyP5loGRRcF5x6NyFkySu7ahVjEc8JBRULAA9Q9EMwvJaJlpKVdGRDS/pkMU
	 GNklcdpl6lYzsQfXuQgdxp8gxPaM5AhwNQyqdDCnGY/LmEZkEL0vqmCIHfuzSULnrjTLo
	 a2DrqEH2yBS7Oxd/Jefe+C4KCvf/ZntqxXdEkvTe3dJXmEMCWyZIc7bQEgOoZgYr1Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YqAC1Aoc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75199606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YqAC1Aoc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7AB61F00936;
	Mon, 14 Dec 2026 06:39:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230400;
	bh=+UrFSmOXdbxzAr//IFk4uAK1y5xyS1TecxY2ZbUcNkU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YqAC1AocWvEHFFNwjCHWdzEBqE1OSSR4PUHIsJVtlUHBj1rrO4i4gLuvqfo24YnzE
	 GTl3VZRYDyF82iOoEHBDoTge1BZ/rVj5MVQPgZi7yi9jO++TcWkUuw1TQrTRBXBeZj
	 b3KzmtVQS8cI1Wr736UBvXF4fO4NJ+KxUxjQzcoutThiemQMFvf2J5vuDhuSopQfGu
	 5EuxJDExRH16c3CDOxsmeMKDILTTkv2WmHL9DyhOU4uNJojTYub+DFfJ8R4t0nX8CU
	 V4yHZQ355KggBfQk/wZPT8q5WlXE8FyTc/0h7O0F35UTzQ3vntSZTC6Kb9Ye5cxUml
	 PT5Nx85O3JHlw==
Message-ID: <sashiko-outbox-267914@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/12] dt-bindings: mailbox: th1520: add compatibles for
 Zhihe A210 mailboxes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Icenowy Zheng" <zhengxingda@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-mailbox-th1520-add-a210-v1-4-248d1d2eb083@iscas.ac.cn>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
 <20261214-mailbox-th1520-add-a210-v1-4-248d1d2eb083@iscas.ac.cn>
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
Date: Mon, 14 Dec 2026 06:39:59 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: mailbox: unregistered zhihe vendor prefix in
  thead,th1520-mbox
- [Medium] dt-bindings: mailbox: 4-ICU reg/clocks schema conflicts with
  2-mbox A210
- [Low] dt-bindings: mailbox: missing TH1520 fallback or justification
  for A210
--

commit b7a845ac1c63e0c7829b1a356d96f6ef638cc9fa
Author: Icenowy Zheng <zhengxingda@iscas.ac.cn>

dt-bindings: mailbox: th1520: add compatibles for Zhihe A210 mailboxes

This commit adds the zhihe,a210-mbox-aon and zhihe,a210-mbox-ap compatible
strings to the T-head TH1520 mailbox devicetree binding.

> diff --git a/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.=
yaml b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
> index 3e160c9ace499..6c6ee3c93c07a 100644
> --- a/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
> +++ b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
> @@ -22,6 +22,8 @@ properties:
>        - thead,th1520-mbox-e902
>        - thead,th1520-mbox-c906
>        - thead,th1520-mbox-c910r
> +      - zhihe,a210-mbox-aon
> +      - zhihe,a210-mbox-ap

[Severity: Medium]
Does Documentation/devicetree/bindings/vendor-prefixes.yaml need a
^zhihe,.* entry before adding these compatibles?  Without it, make
dt_binding_check will reject zhihe,a210-mbox-aon and zhihe,a210-mbox-ap
as using an undocumented vendor prefix.

[Severity: Low]
Should zhihe,a210-mbox-aon and zhihe,a210-mbox-ap use a TH1520 fallback
compatible, or should the commit message explain why they are not
compatible?

The commit message says A210 has the same mailbox design as TH1520 and
the diff adds no property differences, so writing-bindings.rst expects
either a fallback compatible or an explanation of the incompatibility.

Also, since each compatible in this binding encodes the hardware mailbox
index that selects the 4K interrupt control page, neither the schema nor
the commit message states which index maps to zhihe,a210-mbox-aon versus
zhihe,a210-mbox-ap.

>
>    clocks:
>      items:

[Severity: Medium]
Can two-mailbox A210 devicetree nodes validate against the unconditional
four-entry clocks, clock-names, reg, and reg-names schema?

The commit message says Zhihe A210 has only two mailboxes, implying one
local mailbox and one remote ICU rather than three.  As written,
dtbs_check will reject two-mailbox A210 nodes unless per-compatible
constraints are added (or, if A210 actually has four, explain that).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-mailbox-th=
1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn?part=3D4
