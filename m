Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230577;
	b=FbF7OSLkLm67UHCK5IS6MSIGa5ot+QbYBc/qGOLwkWrTcrgNmvEGPIlCisPbmw9tyyWv
	 bJJMnEaS4e9XBbGYOJy9ECmCW4xO0D7aIrnAiH4MOoXgTWE9UgseFIyFV8K43/Ng7eEzW
	 4Z0trwBJIBCObUtPo+QBxbgPorAWzb2ZrH2sInrq2FauIHPGazgk+4r6Zpvp6Ib8+HeOx
	 z03uuSWvdllXUW8bUhWPwUR3n/9094ajAAXBWW/N6zTpnN1PUhzZiN53r0clWVkawmiDq
	 4jmNSHvAhAeVzoYD5xb96qrqJZC0nv+TRwe83NLXOuLdYjWWb5i8mRC8W9PjwEnxutA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230577;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=58FPGp9C5DbHOBPHSDsyKRuFOvIrAXeTBR2sqbZ8VRM=;
	b=x7xOV4PDGzPFSZeNBx4stfUETv0N+s1gqVrjRnX68YFR5NB0B3p/RqIO/AJFNj1uzCt7
	 L/PhDQBmoxiuhH0YvkRqBa9F81aDujX1mX4W9AfXKArpCoVLMD3oKnuU+jo5IrGlwJE1i
	 6tKiP+3k+EGmeBsUI4S/JIHcMWgy+9xK4j9Q9y7AaUdmimH8zVmrn3xzegC8N4sgyqcEL
	 NB2XlRhtAMFmfM1VvX+vhKE2SyhVGwGe0NzBiWRIgiKmgQ2FiFBA0kxC0bXWSfGK0vA8K
	 vyhm4d42DiUISccisi4CYX8B/z3rfmLZERaOSZoOkJ9ZHiG7eoy0gLjkOdG7PtNZ8/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4NZqhDd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19004606A6A8
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4NZqhDd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C48C61F01564;
	Mon, 14 Dec 2026 06:42:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230577;
	bh=58FPGp9C5DbHOBPHSDsyKRuFOvIrAXeTBR2sqbZ8VRM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j4NZqhDdWm4rUBIdNaQWsYCJ6rn/wRQ/urM3VltLRs77H6EIzUGYT6kQdwRrjCqFa
	 riC2rlE1dfXe8g5n6ghx8PjLDEN3w//0qufdGfIOASVIKT6OxG26R4QGcnrQG1j54H
	 denI6IAXm3L4M3jUv9UMfLyijS/6gn93lIAMbrquFdmuARpsMoUqpBv578YYd7HkAN
	 x3CvBuwVPCvpzwRxw/UjtfrkVBUsqmc/qd1HtZDePm5W9uzTSToD/dtV0xGSV6BAf3
	 VkxzNmbiU7jWIpLvbFDUb72y8StfiNX9oyp1QyzS6gYlCRX/9ULDyPsIsDoFLa41Ur
	 TSz8mF8rOPUBQ==
Message-ID: <sashiko-outbox-267919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/12] dt-bindings: mailbox: th1520: add definitions for
 channel ACK poll flags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Icenowy Zheng" <zhengxingda@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-mailbox-th1520-add-a210-v1-3-248d1d2eb083@iscas.ac.cn>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
 <20261214-mailbox-th1520-add-a210-v1-3-248d1d2eb083@iscas.ac.cn>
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
Date: Mon, 14 Dec 2026 06:42:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: mailbox: th1520: missing YAML reference and flag
  documentation
- [Low] dt-bindings: mailbox: th1520: missing MAINTAINERS entry for new
  header
--

commit f34e6b9bf2f34f011f1ca963e7787efe728c3951
Author: Icenowy Zheng <zhengxingda@iscas.ac.cn>

dt-bindings: mailbox: th1520: add definitions for channel ACK poll flags

This commit adds a new devicetree binding header for the T-Head TH1520
mailbox defining bitmask flags for remote and local ACK polling.

> diff --git a/include/dt-bindings/mailbox/thead,th1520-mbox.h b/include/dt=
-bindings/mailbox/thead,th1520-mbox.h
> new file mode 100644
> index 0000000000000..c193b1047532b
> --- /dev/null
> +++ b/include/dt-bindings/mailbox/thead,th1520-mbox.h

[Severity: Low]
Should this new header be added to the RISC-V THEAD SoC SUPPORT section in
MAINTAINERS?

That section explicitly lists thead,th1520-mbox.yaml, mailbox-th1520.c, and
the other TH1520 binding headers, so without an entry here
scripts/get_maintainer.pl will not route patches for this file to the TH1520
maintainers or linux-riscv@lists.infradead.org.

[ ... ]

> +/* Bit 0 represents whether ACK is polled by the remote */
> +#define TH1520_MBOX_REMOTE_POLL_ACK 1
> +
> +/* Bit 1 represents whether ACK is polled locally */
> +#define TH1520_MBOX_LOCAL_POLL_ACK 2

[Severity: Low]
Does Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml need
to reference this header and document these flags?

The schema currently describes the second #mbox-cells cell only as generic
channel flags, leaving the valid flag values, whether they can be combined,
the meaning of 0, and the default for the deprecated #mbox-cells =3D <1> fo=
rm
unspecified in the binding ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-mailbox-th=
1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn?part=3D3
