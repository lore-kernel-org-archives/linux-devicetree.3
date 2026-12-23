Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010001;
	b=cII78ongnk9Ovx05XMoKbYx0GE5dDus/Up+DB8NwNR/OxFSxDiRMWcqb+gdLYT94hEaJ
	 tnOnHgXJzo+jAkhnZVfq8nlWk5glBSgkCZy2Jn/+4P/w2ZFRDRjwQvUqEKtgCwKB+tX3m
	 VXHYmRI9kvsslAbiJIybf4VKNk7kK5wcBnHrfVgIwP2Vq2siTKmDjI0fEcDNBas/b+wlP
	 OX1430E+JB/zrFolFLeW4o/6+Xwa3utXwtjzv5trQ1KIVikQNXAz33kxss6B28JH8ohZS
	 ox0I+dp1mcorYKB/SOxFJPw8+mLsdpZNP9ADiVLoxcKmgQqlRdqcvT62o33xKkRS5ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010001;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gYbLkMeF0gEfaFg8e2vJloYXgMtxpbzbRMS8hIv2nU4=;
	b=Gv0xnzROooUgoiP0y52XcQ3k2Cu6gzlNz7NCKHMJ2j9vNWRmOunrDddvN6cFxqQQz5+m
	 GdygL3VsEPdjSZOk58v2ad15/+pBD1LF6OarR3u3wJ13rLnqkxvaSMLq3kXUQt2rFsEMA
	 9sHxMrQe6dZoiAcR1xI76YVF3FN991hDCpCEooPp+4lr3ozaYct6TPfrN3l2n3jdF5pGn
	 M5m9zDExWWkT0hrGyuGrCdsQd+AkbFF9ju3DIbDTpPrF0tfuOYnHtFic0baNXqJ6atHyF
	 OYaOD1TxGwIy//LhQUtQ7dmMzYmUwD6MJIZxl8XEimVNTVZGFhCABASLOtXlmAOYUJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFvwS8PH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95EA2606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 07:13:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFvwS8PH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C3671F000D9;
	Wed, 23 Dec 2026 07:13:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798010001;
	bh=gYbLkMeF0gEfaFg8e2vJloYXgMtxpbzbRMS8hIv2nU4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gFvwS8PHns0zS+/Cqt0YbDVWEg9rpL6BVlavRoW1vDJytViufpYHECP8e0UCPaxJ6
	 o2VopFqsT0aHDT5BgYBunEKZCpAFn421tGj20/+9ciB4Cj6NMJpFun52OHrhq96ATx
	 0D1WR+Kzf/e6ptUk7+9I1IGwStsN9lsblf3R3ZWwrNzuR7Vs2AIoA1omvlnzhj1p9c
	 ERjwjtzZyJNgi2eP0BO/uKyqy90lv5jmIaLibG0yRuAN07vthJifY1JYmffmRcZxCm
	 eimjmP/zHMI/EujgOP7eG2ZBd4rjbMjltWqbZuBqPKKx0Wp3JnpIGlfzIHu8Bw08DK
	 ogkTTjfCZ5BJg==
Message-ID: <sashiko-outbox-285700@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 net-next 3/5] dt-bindings: net: dsa: motorcomm:
 merge yt9224 into yt921x schema
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222071251.3430711-4-kyle.switch@motor-comm.com>
References: <20261222071251.3430711-1-kyle.switch@motor-comm.com>
 <20261222071251.3430711-4-kyle.switch@motor-comm.com>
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
Date: Wed, 23 Dec 2026 07:13:20 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: duplicate sw_phy4 label in motorcomm,yt921x.yaml
  examples
- [Low] dt-bindings: missing trailing newline at EOF in
  motorcomm,yt921x.yaml
- [Low] dt-bindings: commit message claims nonexistent yt9224 binding
  merge
--

commit c5c59804f6c31907237447a4975cc09847fa2540
Author: Kyle Switch <kyle.switch@motor-comm.com>

> dt-bindings: net: dsa: motorcomm: merge yt9224 into yt921x schema
>
> The Motorcomm YT9224 is a member of the YT922x Ethernet switch family,
> and its devicetree binding is structurally identical to the existing
> YT921x binding: both describe a DSA switch with internal PHYs on an
> internal MDIO bus, an optional external MDIO bus, and ethernet-ports
> with the same required properties.
>
> Merge the YT9224 binding into motorcomm,yt921x.yaml to avoid duplicated
> schema boilerplate:
>
> - Extend the compatible enum with "motorcomm,yt9224".
> - Update the title and description to cover both the YT921x and YT922x
>   families, including the YT9224 port layout (4 internal 2.5GbE PHYs on
>   Port 4-7 and 2 SerDes ports on Port 0 and 8).
> - Keep the YT9224 example as a second example in the merged schema.
>
> Signed-off-by: Kyle Switch <kyle.switch@motor-comm.com>

[Severity: Low]
Does the commit message match what this patch changes in the tree?  No
YT9224 binding or example exists prior to this commit, so this patch adds
motorcomm,yt9224 to motorcomm,yt921x.yaml rather than merging an existing
schema.

> diff --git a/Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.y=
aml b/Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml
> index 93ba5b181205b..cb34983c514e5 100644
> --- a/Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml
> +++ b/Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml

[ ... ]

> @@ -188,3 +195,94 @@ examples:
>              };
>          };
>      };
> +
> +  - |
> +    mdio {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;
> +
> +        switch@1d {
> +            compatible =3D "motorcomm,yt9224";
> +            /* default 0x1d, alternate 0x0 */
> +            reg =3D <0x1d>;
> +
> +            mdio {
> +                #address-cells =3D <1>;
> +                #size-cells =3D <0>;
> +
> +                sw_phy4: phy@4 {
> +                    reg =3D <0x4>;
> +                };

[Severity: Medium]
Does redefining the sw_phy4 label here break make dt_binding_check?

The motorcomm,yt9215 example earlier in this file already defines sw_phy4
on phy@4.  Because dt-extract-example combines all examples into one
.example.dts file, dtc fails with a duplicate_label error.

Renaming the labels in the YT9224 example (for example, yt9224_phy4
through yt9224_phy7) would avoid the collision.

[ ... ]

> +            };
> +        };
> +    };
> \ No newline at end of file

[Severity: Low]
Does the missing trailing newline at the end of the file cause yamllint
to fail during make dt_binding_check?  The relaxed preset in
Documentation/devicetree/bindings/.yamllint enforces
new-line-at-end-of-file as an error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222071251.3430=
711-1-kyle.switch@motor-comm.com?part=3D3
