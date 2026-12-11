Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987157;
	b=1jGkWCv50uBM9hvk8GbXXZoHMhkE+ORmLtUuzRn9o4HibyKooG+yo0RDX2Eoc+kKxncs
	 7wai7yoCgj2Kem3qxT3RtmFG41DP0rwojpwZaczUXQsLFUNQzaCqRg5JpoN7eqIGiYlmX
	 KICH6CbR4IN0Sm953JIoQWfNTITpzlu/Ox703w8s00vQACE7O65w4AlGXK/3tqsEoawEC
	 XAqBJoZU0sz8CU0AEI+gmKmusWZTGvRyPp7sEeUdSl57IP6E/81fjUajiDisIVY3TPNnV
	 UjNq1K3fiJ3xOKjBt3oZIUchXTto3pPKH9+WJovsdfXr01cBdiLhpabASysKX475A+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987157;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Hflpa0SKxVbnw85TNQuav5NwJWek3Ji0RTS9b2e5MTU=;
	b=J1tCC8MWsl1wYBtnNMaf+eENgG8b/uXsWuR6giAclBoym9DzKouJdYn7Zk6LIQWeNDL4
	 xjfUeB1AqmQVjAffhBWDgo+VwqrFkOpqK8Cy6ohhpz7lXXS6VQtgsMB6585B+7OjzdqGE
	 BlzJycP2Z+Sy8FMqdEYvqzEvBU/QoZp7ao6qx6Sc0uidNajqzeAX1iKwDYYNbdFX2+Xqn
	 Clb38mHdGa9JrFZ6KRXOazqCb6voMJimaqdlVN7BjxzLqD28sQwfIcn7WPjscZjWqm/Rl
	 a+g7COizkN38fRagxH43EWY0MdEBh4f8EXRF+g94eWsXoPWX+VYAXVzZAl3Tucm8cRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cM1/XH7d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BAA606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cM1/XH7d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 255531F0092B;
	Fri, 11 Dec 2026 11:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987157;
	bh=Hflpa0SKxVbnw85TNQuav5NwJWek3Ji0RTS9b2e5MTU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cM1/XH7dJzcP7HGrhprZDySY1WAdvY4fmsRY9+zhBzCzwvlz/sHAJ5bCsWKll042U
	 Xv9+Kw2OyKmrj1dPJAohbH4whm+G+2nGtM0RXDlUMtFftatpRD+N0A+A2LNqzn3mrV
	 8BB2i+wBkfva4Yhmfur9YHVjfBYD0Fw/tc/+rNTQnPZC2zRCQHvMawM+0e96bXYavK
	 b+n0ssBkhOOPlf9d9PE+sIVMEBRZJ3TcSZnBDXaRYVdQFkFM0EyPmtSV+7V3HbS9G/
	 ZHJ39635PdelydNI6e4jCNfQ3/SjVT/9wukemcnn7ONCduR7SuWmPK18uURm9mBH86
	 FBjRiF0la42Yw==
Message-ID: <sashiko-outbox-263217@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v13 1/3] dt-bindings: net: Add Cortina CS7542
 network engine
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-b4-cs7542-ethernet-v13-1-025bff965171@gmail.com>
References: <20261210-b4-cs7542-ethernet-v13-0-025bff965171@gmail.com>
 <20261210-b4-cs7542-ethernet-v13-1-025bff965171@gmail.com>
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
Date: Fri, 11 Dec 2026 11:05:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: net: cortina,global-syscon ordered before standard
  properties
- [Low] dt-bindings: net: missing blank line before fixed-link child
  node in example
--

commit 2ae0197bb6fd4882e5ffad7d041e9b098254ad8a
Author: Fil Dunsky <filipp.dunsky@gmail.com>

dt-bindings: net: Add Cortina CS7542 network engine

This commit adds a Device Tree binding schema for the Cortina Systems
CS7542 network engine, describing its register windows, interrupts,
resets, reserved queue-manager memory, and GMAC ports.

Link: https://patch.msgid.link/179689732708.3148.2299114981460369238@kernel=
.org
Link: https://patch.msgid.link/20261208-cs7542-syscon-v7-0-94bc3b586968@gma=
il.com

> diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-etherne=
t.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
> new file mode 100644
> index 0000000000000..0626e7266cb7b
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
> @@ -0,0 +1,157 @@

[ ... ]

> +  cortina,global-syscon:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description: Global control syscon for network drive strength and st=
atus.
> +
> +  resets:

[Severity: Low]
Should cortina,global-syscon be moved after #size-cells in properties,
required, and examples?

DTS coding style places vendor-specific properties after standard
properties (resets, reset-names, memory-region, #address-cells, and
#size-cells).  Keeping cortina,global-syscon before resets in the example
fails scripts/dtc/dt-check-style --mode=3Dstrict (property-order).

[ ... ]

> +        ethernet-port@1 {
> +            reg =3D <1>;
> +            /* Fixed MAC-to-switch link; peer inserts RX/TX clock delays=
. */
> +            phy-mode =3D "rgmii-id";
> +            fixed-link {
> +                speed =3D <1000>;
> +                full-duplex;
> +            };
> +        };

[Severity: Low]
Should there be a blank line between phy-mode and the fixed-link child
node?  DTS coding style requires a blank line before child nodes, and
omitting it fails scripts/dtc/dt-check-style --mode=3Dstrict
(required-blank-lines).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-b4-cs7542-=
ethernet-v13-0-025bff965171@gmail.com?part=3D1
