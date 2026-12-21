Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862524;
	b=GzY5FlsUK7oIf0aiMpl4n6cJeT6cQ7WX0uLnrJEURYmyqQDsE3Tyz6kpjYvcfCIP0bXe
	 eu/6phfr9M6ks/SsYPZXdcOOeXvwo3KGFjkl9J0/s+Vc8F1WvzWUIz4kjY+VcuKYCszaT
	 tOtDxfheIuqENhiwzfQdGkRuzmQ2K7DufRZHiVXeK/aP62dMmplXuJGlflxhU47/GiaPO
	 WicCQW0LtdbM7ji1gVFufZOAy0NTJtN54DjTMaHW44AWcLffCE2UYtEUquM6mqtTfBUj9
	 cW96xgVi+trRVROtiCz27aRbi+muv3vy/9/1npz7K3l4AyUYU+gCGN1eDG//+MWHGNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862524;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q69DJYcYEHzkQ6/SS7hur/0/D5Nx8bLKKq9Jnrl/CBU=;
	b=Qgq2rzHHMmFpMybdmtcmomhtrzrLuSI7Snne/NrFkzzs447LUw7uXF+kcLmlsrb/1LTw
	 ITABsdRyI33dU/pc9HW8qkd97TliDtwPpO60xJ1GT+2jrpDs3Mr4rOoPGJdT6CPfk7n0/
	 0q1GbSmij5jpLW4Z4gSQyMdB9xjwX30VJwrFMH29sHWtw1TA1BCkoAG64Cyv2sbW18/61
	 FuL7qzDThrpgsn0ksIaIcWYI5ziUbtTUHL4lYhdNlD30NtWaFC1yDOPBKpA+dzItJKPls
	 yWQDS/YLFWgJYuD565sFIO3zwCJKeUMZGUbiIqg9GjDE74X8DZabGUYc1DweCI3TV0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyDASdYl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D38E2606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyDASdYl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 524CD1F000D9;
	Mon, 21 Dec 2026 14:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797862524;
	bh=Q69DJYcYEHzkQ6/SS7hur/0/D5Nx8bLKKq9Jnrl/CBU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PyDASdYlETiICXGcVX2AOjH2XJf+AEk5jRDi9OSbdDhg71xwXc+Fl41Gkh44uIb/I
	 1E2tdjgWNKsDTWpUUNui6zCbe1W3utiaoK1z0jmqmL5cCVqBPQ9eFUET8yJRhPf3mc
	 2sfwugldC5R7SIy/vp3jWrBxjm5lvBKmpgn1H3rzIuQ0r/VAYvk6GVi6bjewvsSqCE
	 UxatEzs50QWdBDY6iKkpEggmgja1OWGr1SFBCoQ23tCWSgcCbbzYKnE2cBkVf0P6eL
	 q+u50GEmZt4dTaIvP7C90M7hVzUDUpI7Vg2RZVO5yYXyO+r+MzT8Pg7a2xdVgcjlA+
	 PA9y7JeBRJDkQ==
Message-ID: <sashiko-outbox-281788@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/9] dt-bindings: display/msm: hdmi: Add Eliza HDMI
 TX
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-1-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
 <20261221-drm-msm-hdmi-eliza-v3-1-cc003c7f5175@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 14:15:23 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: display/msm: undocumented qcom,eliza-hdmi-phy in
  MDSS binding
- [Low] dt-bindings: display/msm: non-canonical property order in
  hdmi.yaml
- [Low] dt-bindings: display/msm: unused mdss_hdmi_out label in example
--

commit a091053dfef102c45af547fc92a0acc554e60990
Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

dt-bindings: display/msm: hdmi: Add Eliza HDMI TX

This patch adds the qcom,eliza-hdmi-tx compatible, VDD IO supply, OPP, and
power-domains properties to the Qualcomm HDMI TX binding, and updates the
Eliza MDSS binding to allow and illustrate HDMI TX and HDMI PHY child nodes.

> diff --git a/Documentation/devicetree/bindings/display/msm/hdmi.yaml b/Do=
cumentation/devicetree/bindings/display/msm/hdmi.yaml
> index 02d27ccad0247..9042d093469fd 100644
> --- a/Documentation/devicetree/bindings/display/msm/hdmi.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/hdmi.yaml

[ ... ]

> @@ -159,6 +180,44 @@ allOf:
>              - const: bus
>              - const: mnoc
>              - const: iface_mmss
> +        reg-names:
> +          minItems: 1
> +          items:
> +            - const: core_physical
> +            - const: qfprom_physical
> +            - const: hdcp_physical
> +
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - qcom,eliza-hdmi-tx
> +    then:
> +      properties:
> +        clocks:
> +          minItems: 6
> +          maxItems: 6
> +        clock-names:
> +          items:
> +            - const: iface
> +            - const: core
> +            - const: extp
> +            - const: phy_iface
> +            - const: pll
> +            - const: pixel_src
> +        reg:
> +          minItems: 2
> +          maxItems: 2
> +        reg-names:
> +          items:
> +            - const: core_physical
> +            - const: hdcp_physical

[Severity: Low]
Should reg and reg-names appear before clocks and clock-names here to match
the canonical DT schema property order?  The same applies to the reg-names
blocks added under the earlier allOf entries.

> diff --git a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mds=
s.yaml b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
> index bd4ba91a171f6..df2e8143fc1bb 100644
> --- a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml

[ ... ]

> @@ -405,6 +423,95 @@ examples:

[ ... ]

> +                port@1 {
> +                    reg =3D <1>;
> +
> +                    mdss_hdmi_out: endpoint {
> +                        remote-endpoint =3D <&hdmi_0_connector_in>;
> +                    };
> +                };

[Severity: Low]
Is the mdss_hdmi_out label needed here?  It is never referenced in this
example, which goes against writing-schema.rst and triggers the unused-labe=
ls
warning under scripts/dtc/dt-check-style --mode=3Dstrict.

[ ... ]

> +        mdss_hdmi_phy: phy@aea1000 {
> +            compatible =3D "qcom,eliza-hdmi-phy";
> +            reg =3D <0x0aea1000 0x1000>;

[Severity: Low]
Does adding qcom,eliza-hdmi-phy here and in patternProperties break
make dt_binding_check at this commit?  No binding schema defines
qcom,eliza-hdmi-phy yet, so dt-validate -m fails to match a schema for
phy@aea1000.

This is resolved later in the series by commit "dt-bindings: phy:
qcom,eliza-hdmi-phy: Add Eliza HDMI PHY", so moving the HDMI PHY additions =
in
qcom,eliza-mdss.yaml there (or ordering that patch first) would keep
dt_binding_check passing at each commit.

Separately, the commit message omits the HDMI PHY additions and the new
top-level operating-points-v2, opp-table, and power-domains properties added
to hdmi.yaml.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-drm-msm-hd=
mi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com?part=3D1
