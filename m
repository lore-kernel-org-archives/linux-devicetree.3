Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620698;
	b=0VXPEQ+OPunh7KTnb71g1MnCF87fCiOLcOLHrIi1sAaRv5sGJZQ+Q9sShNAHe3e44HLR
	 IPtju8gGBrpp7T0D/C8vTOdi4HFxp+7qCkJNogxocck2RE7VXkYuzOukOSNd2q9IGUvZ3
	 bu4z6GT1aOuNw2BEP0O+x3pg1d6p5whjpWlN/TZ8GDa8JAqPIQrzwUOFXRLaepyXHGuB8
	 /VXb+vSKYBBF7j7bgpjhNF2Gw1lw+3Zdhvr7JYkZzT+k7upkWXmVD8lMUmU9JQXWupccZ
	 CeGDCh8oTiHHiYq1lUylvp4GwRQIZc5Ppq+5Kl7N8RUQG05KHOQo1B0zgdl2U9xSwNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620698;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ngqY4rMTCpRY2YcgnOsE7BBhGfOsZUFy1C7/p4NiYy8=;
	b=hf3TBFzUX+5qA55VV2gV2jlQpK905Gtuysw6mxQkUfqAib08/6nYWM5feAc8fkI1vhON
	 6sH9XLmYMwkn0TvAdORQIl4gi5torav0nt5PXl7tz9r8Kz8jWlHAeJAbqNjyJRHDrXrV6
	 so8wvym60l4gBIX46UEojvwYWGwbdgPmEyN6j7EbA13fDR5S8z19K2lxsi299h05sS696
	 WnYRon827VzrCpi1GPm0kczDgy5nJJaShJT3caJ5mCEg/Brjzp9+B+6ynWSGRSZOWf2Jm
	 U1w+pFaS/gwRkRalEz71TeixYkWdYPqEQfBp0RJLdu/od1N5MoQn/U0Gz8azKPB0EUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3TjmQmb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD92606A337
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 05:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3TjmQmb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC2E51F00A11;
	Mon,  7 Dec 2026 05:18:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620698;
	bh=ngqY4rMTCpRY2YcgnOsE7BBhGfOsZUFy1C7/p4NiYy8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W3TjmQmbK3LDTWi6CSaoT5TRjmzgGr1qm2JXGtJzlC1x+SROne2ENRut7L9etqWDo
	 IT9ruPRopqErLiOoRQRjLS2I86epVETKtMnbwCccEaGf9GqAt7yZSvJys+2C97vAhH
	 Bd9Bwa675EdhTbKJvtErjLJ9XEcXsjowAresAZpptyZ6gX8Y/nfXSj5JmKyxItBR96
	 osAQbfvsiaowOmUI3OY7RuUgWlEuDaYzYPGzufaJk+TljhIgrSBATrqjQQWTuvmetr
	 T2Vtg3n4PKoug95PJsvaU2Y/fe86cjxlnPM4G3dwfSm+iZy8w2E8/8F8JeTJH2C09D
	 NhJYeNHhPrlzQ==
Message-ID: <sashiko-outbox-253335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/8] dt-bindings: display/msm: hdmi: Add Eliza HDMI
 TX
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-1-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-1-844fad3d958d@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:18:17 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: display/msm: non-canonical property order in HDMI
  binding
- [Low] dt-bindings: display/msm: incomplete HDMI graph and style issues
  in example
- [Low] dt-bindings: display/msm: commit message omits HDMI PHY and
  OPP/PD changes
--

commit 1fe4847bda37c7371389c24bf2c31e940f303b14
Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

> dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
>
> Qualcomm Eliza SoC comes with HDMI IP block, built on top of one
> previously present in MSM8998.  There are just a few differences in
> hardware, mostly about handling clock reparenting, but more notable the
> old binding looked incomplete, thus devices could not be considered
> compatible.  The QFPROM MMIO space is not really part of HDMI, thus do
> not include it in the new device support.
>
> Document also VDD IO supply, which is providing power to external 5V
> elements, like HPD pull ups.  This is not a suuply for internal HDMI
> elements, thus it is valid for older variants as well.
>
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

[Severity: Low]
Should the commit message also cover the HDMI PHY and OPP/power-domain
changes in this patch?

The diff adds qcom,eliza-hdmi-phy to patternProperties and adds a
mdss_hdmi_phy example node in qcom,eliza-mdss.yaml, even though the
qcom,eliza-hdmi-phy binding is only introduced later in commit
"dt-bindings: display/msm: eliza-hdmi-phy: Add Eliza HDMI PHY".  That
leaves this commit referencing an undocumented compatible in its example;
the MDSS HDMI PHY update may belong in that patch or after it.

hdmi.yaml also adds top-level operating-points-v2, opp-table, and
power-domains properties for all HDMI TX compatibles without mentioning
them alongside vddio-supply in the changelog.

[ ... ]

> diff --git a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mds=
s.yaml b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
> index bd4ba91a171f6..089bc139c3955 100644
> --- a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml

[ ... ]

> @@ -405,6 +415,90 @@ examples:
>              vdds-supply =3D <&vreg_l2b>;
>          };
> =20
> +        hdmi@aea0000 {
> +            compatible =3D "qcom,eliza-hdmi-tx";
> +            reg =3D <0x0aea0000 0x1000>,
> +                  <0x0aee0000 0x1000>;
> +            reg-names =3D "core_physical",
> +                        "hdcp_physical";
> +
> +            interrupts-extended =3D <&mdss 8>;
> +
> +            clocks =3D <&disp_cc_mdss_hdmi_ahbm_clk>,
> +                     <&disp_cc_mdss_hdmi_app_clk>,
> +                     <&disp_cc_mdss_hdmi_pclk_clk>,
> +                     <&disp_cc_mdss_hdmi_intf_clk>,
> +                     <&mdss_hdmi_phy>,
> +                     <&disp_cc_mdss_hdmi_pclk_clk_src>;
> +            clock-names =3D "iface",
> +                          "core",
> +                          "extp",
> +                          "phy_iface",
> +                          "pll",
> +                          "pixel_src";

[Severity: Low]
Should these properties follow the canonical DT property order (compatible,
reg, clocks, clock-names, interrupts, power-domains)?  Here
interrupts-extended appears before clocks and clock-names instead of after
clock-names and before power-domains.

The new qcom,eliza-hdmi-tx conditional block in hdmi.yaml similarly lists
clocks and clock-names before reg and reg-names.

[ ... ]

> +            ports {
> +                #address-cells =3D <1>;
> +                #size-cells =3D <0>;
> +
> +                port@0 {
> +                    reg =3D <0>;
> +
> +                    mdss_hdmi_in: endpoint {
> +                        remote-endpoint =3D <&dpu_intf4_out>;
> +                    };
> +                };
> +
> +                port@1 {
> +                    reg =3D <1>;
> +
> +                    mdss_hdmi_out: endpoint {
> +                        remote-endpoint =3D <&hdmi_0_connector_in>;
> +                    };
> +                };
> +            };
> +
> +            mdss_hdmi_opp_table: opp-table {

[Severity: Low]
Should mdss_mdp in this example also add port@3 with dpu_intf4_out pointing
to &mdss_hdmi_in?  Right now mdss_mdp stops at port@2, leaving the internal
OF graph incomplete compared to the DSI and DP endpoints in the same
example.

Both mdss_hdmi_in and mdss_hdmi_out are also unreferenced in the example,
which triggers the unused-labels check in scripts/dtc/dt-check-style
--mode=3Dstrict.

In addition, the unaddressed child node ports appears before opp-table,
which violates alphabetical ordering in
Documentation/devicetree/bindings/dts-coding-style.rst and triggers the
child-name-order check under strict mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-drm-msm-hd=
mi-eliza-v2-0-844fad3d958d@oss.qualcomm.com?part=3D1
