Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196111;
	b=tyzw7m7JFjoZPGmogSrwEabI/X8F7FDzzXUfjbN/H+sP/nydrZcO9t8W/bQ+uIjWzqnh
	 jhJ9U17W5w/zYPTjY3jW9CCJhXDuHMa2yHqXjUzHeyjWTLyAo8V9m52YLrzUSNPfzkYKR
	 QCeoN85DRnyJITS64oA9tZvqeSlPzWripCT+9KWxVQntMBDUCXvszB5wxvwhKetWRDIlE
	 3yA5RLiB7XdCR1EltrlCXoIhzVHz1JkbGit/rlmBCsRxkpflttn3uxNUFNj7ay1YvCaNk
	 8LHG5xnHOBL4IaCDgHkVSeBY/3zivzy2Ajjw5QloVPNej6ZD1UhCDvp3EW6R3Hr0gMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196111;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jaR1ylNdSv9M5N9yhsBDgYFJnhAHEPDidyafrkB4ses=;
	b=Uf7F7ZpvrQ1YkGOWD3Pw6kN0GgMYth1Ow6ICX+K4MVAGBnZvZt3C8pC3xfo2ZWBr5Z8p
	 MVQt0FkauKh1cbCn1HjYovdHaRgCwTsU0GTlIGKbIzslRUPWJ1qen5WAoJ4J6Hp0fiG5C
	 o7nargx59wNwrXcj0DiE4s6byNzSWKY9UiUim9inve0VmJQKOx7tLe4T4ZbPbzl1agF9f
	 XxSnIUe8UnxOGfLPP9XxJo/MvGZ5cdstOSkygzP24gBxPkexBBMI4sNjPrSm/zDGuuQNE
	 wN1+4Uu5AOck/i18H0V+E1qQUkVovjEiazxqFfH+g+ZD8zgHdeQcFTyWnw1NCgfujwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUClankN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B25F0606A32F
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 07:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUClankN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0849B1F000C1;
	Wed,  2 Dec 2026 07:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796196111;
	bh=jaR1ylNdSv9M5N9yhsBDgYFJnhAHEPDidyafrkB4ses=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kUClankNE5AJmGk/Gkxyjra8Kv7A7jgJTMcJhLiyHJzyBmDz3+KV6+12MZO6BWNvz
	 46OBX1rguC6b0MkseThSOav7r/ztEISuDpyCBzIB6HQVk16jO6eDEG8AAju8bBdW+G
	 4iJg7T4AVszXUkNH9F2lIN1UrGRvz2OaD6ePQ4wwvHe9Hl27Q8hX46PoKxYBR7MtbQ
	 7lNn5WNmcWEphuHhennhR3BRSjyFijeD4F/Qe96WVqQYVtSOWbYIHWNPXCOValiyf/
	 d/ceWxDBJRT1BIqg3v2vHhI+Va9tTO/IpcgCWmEERZbBxz9A6RldX1V4NqXpFQxdjW
	 K71AIJIUJWlew==
Message-ID: <sashiko-outbox-245053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next 1/4] dt-bindings: net: add the Intel CE4100 GbE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: intel-wired-lan@lists.osuosl.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201-e1000-phylink-v1-1-21e6f1c816a0@telaak.dev>
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-1-21e6f1c816a0@telaak.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 07:21:50 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: net: intel,ce4100-gbe: missing rmii in phy-mode
  enum
- [Low] dt-bindings: net: intel,ce4100-gbe: overly restrictive mdio
  dependencies
--

commit 1c33a2ff8d643479894578bf432560e0535edc2b
Author: Joseph Telaak <joseph@telaak.dev>

dt-bindings: net: add the Intel CE4100 GbE

This commit adds a Device Tree binding schema for the Intel CE4100 family
Gigabit Ethernet PCI function (pci8086,2e6e).

> diff --git a/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml =
b/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
> new file mode 100644
> index 0000000000000..98b56e9bb516f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
> @@ -0,0 +1,90 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: pci8086,2e6e
> +
> +  reg:
> +    maxItems: 1
> +
> +  phy-mode:
> +    enum:
> +      - rgmii
> +      - rgmii-id
> +      - rgmii-rxid
> +      - rgmii-txid

[Severity: Low]
Should phy-mode also allow rmii?

The CE4100 MAC supports switching between RGMII and RMII via the
CE4100-specific E1000_CTL_AUX register, and the e1000 driver configures
E1000_CTL_AUX_RMII for the RTL8201N RMII PHY on CE4100 in
gbe_dhg_phy_setup():

drivers/net/ethernet/intel/e1000/e1000_hw.c:gbe_dhg_phy_setup() {
	...
	case e1000_phy_8201:
		/* Set RMII mode */
		ctrl_aux =3D er32(CTL_AUX);
		ctrl_aux |=3D E1000_CTL_AUX_RMII;
		ew32(CTL_AUX, ctrl_aux);
	...
}

Omitting rmii from the enum will cause dtbs_check failures on CE4100 boards
wired to an RMII PHY.

> +
> +  managed: false
> +
> +  mdio:
> +    $ref: mdio.yaml#
> +    unevaluatedProperties: false
> +
> +required:
> +  - compatible
> +  - reg
> +
> +dependencies:
> +  fixed-link: [ phy-mode ]
> +  phy-handle: [ phy-mode, mdio ]
> +  mdio: [ phy-handle ]

[Severity: Low]
Are the mutual dependencies between phy-handle and mdio too restrictive for
valid board topologies?

Requiring phy-handle and mdio to always appear together rejects boards where
the MAC uses fixed-link to a switch port while the switch itself sits on the
MAC's MDIO bus, or where phy-handle references a PHY on a separate MDIO
controller.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-e1000-phyl=
ink-v1-0-21e6f1c816a0@telaak.dev?part=3D1
